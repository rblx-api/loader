local httpService = game:GetService("HttpService")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local lighting = game:GetService("Lighting")
local stats = game:GetService("Stats")
local tweenService = game:GetService("TweenService")
local v1 = game:GetService("Workspace")
local coreGui = game:GetService("CoreGui")
local virtualInputManager = game:GetService("VirtualInputManager")
local replicatedStorage = game:GetService("ReplicatedStorage")
local uglyHubLoaded = getgenv().UglyHub_Loaded and not getgenv().UglyHub_RELOAD

local f1, f2, f3, f4, f5, f6, f7, f8, f9, f10, v2, v3, localPlayer, camera, v4, v5, f11,
  uglyHub, f12, f13, input, aimbot, circle, circle2, f14, v6, index, v7, connect, f15, connect2,
  visual, v8, v9, v10, f16, connect3, movement, misc

if uglyHubLoaded then
  return getgenv().UglyHub
else
  v3 = tostring(os.clock()) .. "_" .. tostring(math.random(99999999))

  local v11 = getgenv()
  v11.UglyHub_Session = v3

  localPlayer = players.LocalPlayer

  local function f17()
    local camera2 = v1:FindFirstChildOfClass("Camera")

    if camera2 then
      return camera2
    end

    return workspace.CurrentCamera
  end

  camera = f17()

  local v12, v13 = pcall(loadstring, [[
--==============================================================================
--  UGLY HUB  |  AZURA UI  v4.0.1  "ULTRAVIOLET"          by sxlnxcy
--
--  Arsenal DNA, rebuilt as an engine:
--    * LIVE THEMING  - 6 base themes + 10 accents, repainted instantly
--    * animated per-character gradient text, page transitions, hover lift
--    * magnetic edge snapping, maximize, free resize, UI scale, FPS sparkline
--    * fuzzy search with ctrl+F, match count, clear, tab auto-jump
--    * right click any row -> context menu (reset / copy flag / copy value)
--    * tooltips, modal dialogs, rich notifications with actions + hover pause
--    * presets, JSON config, export/import string, autosave, per-flag registry
--    * 16 elements: toggle slider dropdown button input keybind colorpicker
--      segment stepper progress checkboxes radio textbox paragraph label divider
--    * every icon is DRAWN from frames (no font glyphs -> no [] boxes)
--    * connection tracking + full teardown: nothing leaks after Unload
--==============================================================================

local Azura = {}
Azura.Version = "4.0.1"
Azura.Build = "ultraviolet-fix1"

local TS  = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RUN = game:GetService("RunService")
local PLR = game:GetService("Players").LocalPlayer
local CAM = workspace.CurrentCamera

--============================= PALETTE ENGINE =================================
Azura.Accents = {
    Red    = {Color3.fromRGB(200, 35, 35),  Color3.fromRGB(255, 118, 108)},
    Rose   = {Color3.fromRGB(226, 66, 116), Color3.fromRGB(255, 140, 176)},
    Orange = {Color3.fromRGB(240, 132, 52), Color3.fromRGB(255, 190, 118)},
    Gold   = {Color3.fromRGB(224, 184, 68), Color3.fromRGB(255, 224, 140)},
    Green  = {Color3.fromRGB(52, 196, 122), Color3.fromRGB(126, 236, 176)},
    Cyan   = {Color3.fromRGB(44, 196, 210), Color3.fromRGB(130, 236, 240)},
    Blue   = {Color3.fromRGB(62, 128, 250), Color3.fromRGB(132, 180, 255)},
    Purple = {Color3.fromRGB(126, 96, 255), Color3.fromRGB(178, 146, 255)},
    Pink   = {Color3.fromRGB(232, 92, 184), Color3.fromRGB(255, 156, 220)},
    Mono   = {Color3.fromRGB(255, 255, 255),Color3.fromRGB(255, 255, 255)},
}
Azura.AccentOrder = {"Red", "Rose", "Orange", "Gold", "Green", "Cyan", "Blue", "Purple", "Pink", "Mono"}

Azura.Themes = {
    Dark = {BG = {9, 10, 13}, SURFACE = {9, 10, 13}, PANEL = {14, 16, 20}, CARD = {14, 16, 20},
            HOVER = {28, 30, 35}, TOP = {9, 10, 13}, BORDER = {38, 40, 45},
            PRI = {229, 231, 235}, SEC = {139, 146, 160}, MUTED = {113, 119, 134}, ALPHA = 0},
    Carbon = {BG = {10, 10, 11},  SURFACE = {16, 16, 18}, PANEL = {22, 22, 25}, CARD = {28, 28, 32},
            HOVER = {36, 36, 41}, TOP = {22, 22, 25},    BORDER = {50, 50, 56},
            PRI = {240, 240, 244}, SEC = {150, 150, 158}, MUTED = {104, 104, 112}, ALPHA = 0},
    Midnight = {BG = {6, 7, 12},  SURFACE = {10, 12, 19}, PANEL = {14, 17, 26}, CARD = {20, 24, 35},
            HOVER = {27, 32, 45}, TOP = {16, 20, 30},    BORDER = {34, 41, 58},
            PRI = {238, 242, 252}, SEC = {146, 155, 178}, MUTED = {98, 106, 128}, ALPHA = 0},
    Violet = {BG = {9, 7, 14},    SURFACE = {15, 11, 23}, PANEL = {21, 16, 32},  CARD = {28, 21, 42},
            HOVER = {37, 28, 54}, TOP = {22, 17, 34},    BORDER = {54, 41, 76},
            PRI = {243, 238, 252}, SEC = {160, 148, 182}, MUTED = {108, 98, 128}, ALPHA = 0},
    Glass = {BG = {10, 11, 16},   SURFACE = {20, 22, 30}, PANEL = {28, 30, 40},  CARD = {34, 37, 48},
            HOVER = {44, 48, 62}, TOP = {30, 33, 44},    BORDER = {74, 80, 100},
            PRI = {245, 247, 255}, SEC = {176, 182, 200}, MUTED = {126, 132, 150}, ALPHA = 0.28},
    Light = {BG = {233, 236, 243},SURFACE = {255, 255, 255}, PANEL = {243, 245, 250}, CARD = {250, 251, 254},
            HOVER = {238, 241, 249}, TOP = {246, 248, 252}, BORDER = {210, 215, 226},
            PRI = {22, 24, 30},   SEC = {92, 96, 110},    MUTED = {140, 145, 160}, ALPHA = 0, LIGHT = true},
}
Azura.ThemeOrder = {"Dark", "Carbon", "Midnight", "Violet", "Glass", "Light"}

local function shade(c, f)
    return Color3.fromRGB(
        math.clamp(math.floor(c.R * 255 * f), 0, 255),
        math.clamp(math.floor(c.G * 255 * f), 0, 255),
        math.clamp(math.floor(c.B * 255 * f), 0, 255))
end

local function lerpColor(a, b, t)
    return Color3.fromRGB(
        math.floor(a.R * 255 + (b.R - a.R) * 255 * t),
        math.floor(a.G * 255 + (b.G - a.G) * 255 * t),
        math.floor(a.B * 255 + (b.B - a.B) * 255 * t))
end

local function buildPalette(themeName, accentName)
    local th = Azura.Themes[themeName] or Azura.Themes.Dark
    local a  = Azura.Accents[accentName] or Azura.Accents.Red
    local function c(t) return Color3.fromRGB(t[1], t[2], t[3]) end
    return {
        THEME = themeName, ACCENT_NAME = accentName,
        BG = c(th.BG), SURFACE = c(th.SURFACE), PANEL = c(th.PANEL), CARD = c(th.CARD),
        CARD_HOVER = c(th.HOVER), GRADIENT_TOP = c(th.TOP), BORDER = c(th.BORDER),
        TEXT_PRI = c(th.PRI), TEXT_SEC = c(th.SEC), TEXT_MUTED = c(th.MUTED),
        ACCENT = a[1], ACCENT_DIM = shade(a[1], 0.5), ACCENT_DEEP = shade(a[1], 0.3),
        ACCENT_GLOW = a[2], ACCENT_FADE = lerpColor(c(th.CARD), a[1], 0.22),
        ALPHA = th.ALPHA or 0, LIGHT = th.LIGHT and true or false,
        SUCCESS = Color3.fromRGB(50, 200, 80), WARN = Color3.fromRGB(240, 186, 76),
        DANGER = Color3.fromRGB(238, 84, 96), WHITE = Color3.fromRGB(255, 255, 255),
    }
end

Azura.Palette = buildPalette

--================================ PRIMITIVES ==================================
local function new(class, props, parent)
    local o = Instance.new(class)
    if props then
        for k, v in pairs(props) do
            o[k] = v
        end
    end
    if parent then o.Parent = parent end
    return o
end

local function corner(o, r)
    return new("UICorner", {CornerRadius = UDim.new(0, r or 6)}, o)
end

local function stroke(o, color, thickness, transparency)
    return new("UIStroke", {
        Color = color, Thickness = thickness or 1, Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, o)
end

local function pad(o, top, right, bottom, left)
    return new("UIPadding", {
        PaddingTop = UDim.new(0, top or 0), PaddingRight = UDim.new(0, right or 0),
        PaddingBottom = UDim.new(0, bottom or 0), PaddingLeft = UDim.new(0, left or 0),
    }, o)
end

local function vlist(o, gap)
    return new("UIListLayout", {
        Padding = UDim.new(0, gap or 0), SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Vertical,
    }, o)
end

local function hlist(o, gap)
    return new("UIListLayout", {
        Padding = UDim.new(0, gap or 0), SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Horizontal,
    }, o)
end

local function grad(o, c1, c2, rot)
    return new("UIGradient", {Color = ColorSequence.new(c1, c2), Rotation = rot or 0}, o)
end

local function tw(o, props, time, style, dir)
    local t = TS:Create(o, TweenInfo.new(time or 0.18, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local function hover(obj, on, off, time)
    obj.MouseEnter:Connect(function() tw(obj, on, time or 0.12) end)
    obj.MouseLeave:Connect(function() tw(obj, off, time or 0.14) end)
end

local function safeParent()
    local ok, hui = pcall(function()
        if gethui then return gethui() end
        return game:GetService("CoreGui")
    end)
    if ok and hui then return hui end
    local ok2, pg = pcall(function() return PLR:WaitForChild("PlayerGui", 5) end)
    return (ok2 and pg) or PLR.PlayerGui
end

local function hex(c)
    return string.format("#%02X%02X%02X",
        math.clamp(math.floor(c.R * 255 + 0.5), 0, 255),
        math.clamp(math.floor(c.G * 255 + 0.5), 0, 255),
        math.clamp(math.floor(c.B * 255 + 0.5), 0, 255))
end

local function fromHex(s)
    s = tostring(s):gsub("#", "")
    if #s == 3 then s = s:sub(1, 1):rep(2) .. s:sub(2, 2):rep(2) .. s:sub(3, 3):rep(2) end
    if #s ~= 6 or s:find("%X") then return nil end
    return Color3.fromRGB(tonumber(s:sub(1, 2), 16), tonumber(s:sub(3, 4), 16), tonumber(s:sub(5, 6), 16))
end

-- fuzzy subsequence match, returns true + score (lower is better)
local function fuzzy(text, query)
    if query == "" then return true, 0 end
    local t, score, ti = string.lower(text), 0, 0
    for i = 1, #query do
        local ch = query:sub(i, i)
        if ch ~= " " then
            local found = string.find(t, ch, ti + 1, true)
            if not found then return false, math.huge end
            score = score + (found - ti)
            ti = found
        end
    end
    return true, score
end
Azura.Fuzzy = fuzzy

--============================= ANIMATED TEXT ==================================
local animEntries = {}

local function registerAnim(holder, chars, T, speed, tint, c1, c2)
    local entry = {
        holder = holder, chars = chars,
        c1 = c1 or T.ACCENT, c2 = c2 or T.ACCENT_GLOW,
        speed = speed or 0.55, phase = math.random() * 6,
        tint = (tint ~= false),
    }
    table.insert(animEntries, entry)
    return entry
end

local function retintAnims(T)
    for _, e in ipairs(animEntries) do
        if e.tint then e.c1, e.c2 = T.ACCENT, T.ACCENT_GLOW end
    end
end

task.spawn(function()
    while true do
        local base = tick()
        for i = #animEntries, 1, -1 do
            local e = animEntries[i]
            if not e.holder.Parent then
                table.remove(animEntries, i)
            elseif not e.frozen and not Azura._perf then
                local n = #e.chars
                if n > 0 then
                    local offset = (base * e.speed + e.phase) % 1
                    for idx, lbl in ipairs(e.chars) do
                        local t = ((idx - 1) / n + offset) % 1
                        lbl.TextColor3 = lerpColor(e.c1, e.c2, 0.5 + 0.5 * math.sin(t * math.pi * 2))
                    end
                end
            end
        end
        task.wait(Azura._perf and 0.2 or 0.03)
    end
end)

local function animatedLabel(parent, text, charW, charH, textSize, font, T, speed, tint)
    local holder = new("Frame", {
        Size = UDim2.new(0, #text * charW, 0, charH),
        BackgroundTransparency = 1, ClipsDescendants = false,
    }, parent)
    local chars = {}
    for i = 1, #text do
        local lbl = new("TextLabel", {
            Size = UDim2.new(0, charW + 1, 0, charH),
            Position = UDim2.new(0, (i - 1) * charW, 0.5, -charH / 2),
            BackgroundTransparency = 1, Text = text:sub(i, i), TextColor3 = T.TEXT_SEC,
            Font = font or Enum.Font.GothamBold, TextSize = textSize or 12,
            TextXAlignment = Enum.TextXAlignment.Center,
        }, holder)
        table.insert(chars, lbl)
    end
    registerAnim(holder, chars, T, speed, tint)
    return holder, chars
end

local function staticize(chars, color)
    for _, c in ipairs(chars) do c.TextColor3 = color end
end

--================================= ICONS ======================================
local function rect(p, x, y, w, h, color, rot, r)
    local f = new("Frame", {
        Size = UDim2.fromOffset(w, h), Position = UDim2.fromOffset(x, y),
        AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = color,
        BorderSizePixel = 0, Rotation = rot or 0,
    }, p)
    if r and r > 0 then corner(f, r) end
    return f
end

local function ring(p, x, y, size, thickness, color)
    local f = new("Frame", {
        Size = UDim2.fromOffset(size, size), Position = UDim2.fromOffset(x, y),
        AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, BorderSizePixel = 0,
    }, p)
    corner(f, 999)
    stroke(f, color, thickness or 1.4, 0)
    return f
end

local ICONS = {}
local function defIcon(name, fn) ICONS[name] = fn end

defIcon("grid", function(p, c, u)
    rect(p, 5*u, 5*u, 6*u, 6*u, c, 0, 1.6*u)
    rect(p, 11*u, 5*u, 6*u, 6*u, c, 0, 1.6*u)
    rect(p, 5*u, 11*u, 6*u, 6*u, c, 0, 1.6*u)
    rect(p, 11*u, 11*u, 6*u, 6*u, c, 0, 1.6*u)
end)
defIcon("home", function(p, c, u)
    rect(p, 5.1*u, 5.4*u, 7*u, 1.3*u, c, -38, 0.65*u)
    rect(p, 10.9*u, 5.4*u, 7*u, 1.3*u, c, 38, 0.65*u)
    rect(p, 3.1*u, 10.2*u, 1.3*u, 6.6*u, c, 0, 0.65*u)
    rect(p, 12.9*u, 10.2*u, 1.3*u, 6.6*u, c, 0, 0.65*u)
    rect(p, 8*u, 13.3*u, 11.1*u, 1.3*u, c, 0, 0.65*u)
    rect(p, 6.4*u, 11.2*u, 1.2*u, 4.2*u, c, 0, 0.5*u)
    rect(p, 9.6*u, 11.2*u, 1.2*u, 4.2*u, c, 0, 0.5*u)
    rect(p, 8*u, 9.4*u, 4.4*u, 1.2*u, c, 0, 0.5*u)
end)
defIcon("motion", function(p, c, u)
    rect(p, 8*u, 4.6*u, 11*u, 1.5*u, c, 0, 0.75*u)
    rect(p, 6.6*u, 8*u, 8.2*u, 1.5*u, c, 0, 0.75*u)
    rect(p, 5.4*u, 11.4*u, 5.6*u, 1.5*u, c, 0, 0.75*u)
end)
defIcon("eye", function(p, c, u)
    rect(p, 5*u, 5.8*u, 7*u, 1.3*u, c, -28, 0.65*u)
    rect(p, 11*u, 5.8*u, 7*u, 1.3*u, c, 28, 0.65*u)
    rect(p, 5*u, 10.2*u, 7*u, 1.3*u, c, 28, 0.65*u)
    rect(p, 11*u, 10.2*u, 7*u, 1.3*u, c, -28, 0.65*u)
    ring(p, 8*u, 8*u, 4.8*u, 1.3*u, c)
end)
defIcon("aim", function(p, c, u)
    ring(p, 8*u, 8*u, 9.6*u, 1.4*u, c)
    rect(p, 8*u, 2*u, 1.5*u, 3.4*u, c, 0, 0.7*u)
    rect(p, 8*u, 14*u, 1.5*u, 3.4*u, c, 0, 0.7*u)
    rect(p, 2*u, 8*u, 3.4*u, 1.5*u, c, 0, 0.7*u)
    rect(p, 14*u, 8*u, 3.4*u, 1.5*u, c, 0, 0.7*u)
end)
defIcon("dots", function(p, c, u)
    for _, x in ipairs({5, 8, 11}) do
        for _, y in ipairs({5, 8, 11}) do
            rect(p, x*u, y*u, 2.2*u, 2.2*u, c, 0, 999)
        end
    end
end)
defIcon("user", function(p, c, u)
    ring(p, 8*u, 5.6*u, 5.6*u, 1.4*u, c)
    rect(p, 8*u, 12.2*u, 9.4*u, 4.4*u, c, 0, 2.2*u)
end)
defIcon("bolt", function(p, c, u)
    rect(p, 6.8*u, 5.3*u, 1.35*u, 6.6*u, c, 34, 0.65*u)
    rect(p, 8*u, 8*u, 6.8*u, 1.3*u, c, 0, 0.65*u)
    rect(p, 9.2*u, 10.7*u, 1.35*u, 6.6*u, c, 34, 0.65*u)
end)
defIcon("key", function(p, c, u)
    ring(p, 5.6*u, 8*u, 6.4*u, 1.4*u, c)
    rect(p, 11.4*u, 8*u, 6.6*u, 1.5*u, c, 0, 0.7*u)
    rect(p, 12.6*u, 10.4*u, 1.5*u, 3*u, c, 0, 0.7*u)
end)
defIcon("flag", function(p, c, u)
    rect(p, 4.4*u, 8*u, 1.5*u, 12*u, c, 0, 0.7*u)
    rect(p, 9.4*u, 5.2*u, 9.4*u, 5.4*u, c, 0, 1.2*u)
end)
defIcon("gear", function(p, c, u)
    ring(p, 8*u, 8*u, 8.6*u, 1.3*u, c)
    ring(p, 8*u, 8*u, 3.6*u, 1.25*u, c)
    rect(p, 8*u, 2.1*u, 1.5*u, 2.3*u, c, 0, 0.6*u)
    rect(p, 8*u, 13.9*u, 1.5*u, 2.3*u, c, 0, 0.6*u)
    rect(p, 2.1*u, 8*u, 2.3*u, 1.5*u, c, 0, 0.6*u)
    rect(p, 13.9*u, 8*u, 2.3*u, 1.5*u, c, 0, 0.6*u)
    rect(p, 3.8*u, 3.8*u, 1.4*u, 2.2*u, c, -45, 0.6*u)
    rect(p, 12.2*u, 3.8*u, 1.4*u, 2.2*u, c, 45, 0.6*u)
    rect(p, 3.8*u, 12.2*u, 1.4*u, 2.2*u, c, 45, 0.6*u)
    rect(p, 12.2*u, 12.2*u, 1.4*u, 2.2*u, c, -45, 0.6*u)
end)
defIcon("shield", function(p, c, u)
    rect(p, 8*u, 9.4*u, 10*u, 8.6*u, c, 0, 2.4*u)
    rect(p, 8*u, 5.4*u, 7*u, 1.5*u, c, 0, 0.7*u)
end)
defIcon("layers", function(p, c, u)
    rect(p, 8*u, 4.6*u, 11*u, 1.5*u, c, 0, 0.75*u)
    rect(p, 8*u, 8*u, 11*u, 1.5*u, c, 0, 0.75*u)
    rect(p, 8*u, 11.4*u, 11*u, 1.5*u, c, 0, 0.75*u)
end)
defIcon("sparkle", function(p, c, u)
    rect(p, 8*u, 8*u, 3*u, 12*u, c, 0, 1.4*u)
    rect(p, 8*u, 8*u, 12*u, 3*u, c, 0, 1.4*u)
    rect(p, 8*u, 8*u, 2.2*u, 2.2*u, c, 45, 999)
end)
defIcon("sun", function(p, c, u)
    ring(p, 8*u, 8*u, 6.4*u, 1.5*u, c)
    rect(p, 8*u, 2*u, 1.5*u, 2.6*u, c, 0, 0.7*u)
    rect(p, 8*u, 14*u, 1.5*u, 2.6*u, c, 0, 0.7*u)
    rect(p, 2*u, 8*u, 2.6*u, 1.5*u, c, 0, 0.7*u)
    rect(p, 14*u, 8*u, 2.6*u, 1.5*u, c, 0, 0.7*u)
end)
defIcon("moon", function(p, c, u)
    ring(p, 8.4*u, 8*u, 9.6*u, 1.5*u, c)
    rect(p, 11*u, 5.4*u, 6.4*u, 6.4*u, c, 0, 999)
end)
defIcon("clock", function(p, c, u)
    ring(p, 8*u, 8*u, 11*u, 1.5*u, c)
    rect(p, 8*u, 5.6*u, 1.4*u, 3.4*u, c, 0, 0.7*u)
    rect(p, 9.6*u, 8*u, 3.4*u, 1.4*u, c, 0, 0.7*u)
end)
defIcon("wifi", function(p, c, u)
    for i = 1, 3 do
        local w = 2 + i * 3
        rect(p, 8*u, (4.4 + i * 2.4)*u, w*u, 1.4*u, c, 0, 0.7*u)
    end
    rect(p, 8*u, 12.4*u, 1.8*u, 1.8*u, c, 0, 999)
end)
defIcon("code", function(p, c, u)
    rect(p, 5.4*u, 8*u, 5*u, 1.5*u, c, 45, 0.7*u)
    rect(p, 3.4*u, 8*u, 5*u, 1.5*u, c, -45, 0.7*u)
    rect(p, 10.6*u, 8*u, 5*u, 1.5*u, c, -45, 0.7*u)
    rect(p, 12.6*u, 8*u, 5*u, 1.5*u, c, 45, 0.7*u)
end)
defIcon("star", function(p, c, u)
    rect(p, 8*u, 8*u, 3.4*u, 3.4*u, c, 45, 0.8*u)
    rect(p, 8*u, 5.6*u, 1.6*u, 1.6*u, c, 0, 999)
end)
defIcon("crosshair", function(p, c, u)
    ring(p, 8*u, 8*u, 9.6*u, 1.3*u, c)
    rect(p, 8*u, 2.1*u, 1.3*u, 3.2*u, c, 0, 0.6*u)
    rect(p, 8*u, 13.9*u, 1.3*u, 3.2*u, c, 0, 0.6*u)
    rect(p, 2.1*u, 8*u, 3.2*u, 1.3*u, c, 0, 0.6*u)
    rect(p, 13.9*u, 8*u, 3.2*u, 1.3*u, c, 0, 0.6*u)
    ring(p, 8*u, 8*u, 2.4*u, 1.1*u, c)
end)
defIcon("minus", function(p, c, u)
    rect(p, 8*u, 8*u, 9*u, 1.6*u, c, 0, 0.8*u)
end)
defIcon("plus", function(p, c, u)
    rect(p, 8*u, 8*u, 9*u, 1.6*u, c, 0, 0.8*u)
    rect(p, 8*u, 8*u, 1.6*u, 9*u, c, 0, 0.8*u)
end)

local function makeIcon(parent, name, size, color)
    local holder = new("Frame", {
        Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
    }, parent)
    if type(name) == "string" and name:find("rbxassetid") then
        new("ImageLabel", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = name,
            ImageColor3 = color, ScaleType = Enum.ScaleType.Fit,
        }, holder)
        return holder
    end
    local fn = ICONS[name] or ICONS.grid
    fn(holder, color, size / 16)
    return holder
end

local function setIconColor(holder, color)
    for _, d in ipairs(holder:GetDescendants()) do
        if d:IsA("Frame") then d.BackgroundColor3 = color end
        if d:IsA("ImageLabel") then d.ImageColor3 = color end
        if d:IsA("UIStroke") then d.Color = color end
    end
end

local function makeChevron(parent, size, color)
    local holder = new("Frame", {
        Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
    }, parent)
    local u = size / 16
    rect(holder, 5*u, 7*u, 7*u, 1.5*u, color, 45, 0.7*u)
    rect(holder, 11*u, 7*u, 7*u, 1.5*u, color, -45, 0.7*u)
    return holder
end

local function makeGlyph(kind, parent, size, color)
    local holder = new("Frame", {
        Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        ZIndex = (parent and parent.ZIndex or 1) + 1,
    }, parent)
    local u = size / 16
    local t = math.max(2, math.floor(size * 0.24 + 0.5))
    local len = math.max(6, math.floor(size * 0.68 + 0.5))
    if kind == "minus" then
        rect(holder, size/2, size/2, len, t, color, 0, 1)
    elseif kind == "plus" then
        rect(holder, size/2, size/2, len, t, color, 0, 1)
        rect(holder, size/2, size/2, t, len, color, 0, 1)
    elseif kind == "cross" then
        rect(holder, size/2, size/2, size * 0.65, t, color, 45, 1)
        rect(holder, size/2, size/2, size * 0.65, t, color, -45, 1)
    elseif kind == "check" then
        rect(holder, 4.6*u, 9.2*u, 4.6*u, 1.5*u, color, 45, 0.7*u)
        rect(holder, 9.8*u, 6.6*u, 9.4*u, 1.5*u, color, -45, 0.7*u)
    elseif kind == "search" then
        ring(holder, size * 0.42, size * 0.42, size * 0.55, 1.4, color)
        rect(holder, size * 0.75, size * 0.75, size * 0.34, 1.4, color, 45, 0)
    elseif kind == "chevron" then
        rect(holder, 5*u, 7*u, 7*u, 1.5*u, color, 45, 0.7*u)
        rect(holder, 11*u, 7*u, 7*u, 1.5*u, color, -45, 0.7*u)
    elseif kind == "caret" then
        rect(holder, 5*u, 10*u, 7*u, 1.5*u, color, -45, 0.7*u)
        rect(holder, 11*u, 10*u, 7*u, 1.5*u, color, 45, 0.7*u)
    end
    return holder
end

--================================ TOOLTIPS ====================================
local function makeTooltip(scr, T)
    local tip = new("Frame", {
        Size = UDim2.fromOffset(0, 22), BackgroundColor3 = T.PANEL,
        BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 90,
    }, scr)
    corner(tip, 5)
    local bs = stroke(tip, T.BORDER, 1, 0.4)
    local lbl = new("TextLabel", {
        Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 8, 0, 0),
        BackgroundTransparency = 1, Text = "", TextColor3 = T.TEXT_PRI, TextSize = 10,
        Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 91,
    }, tip)
    local shown = false
    local Tooltip = {}
    function Tooltip:Show(text, anchorX, anchorY)
        lbl.Text = text
        local w = math.min(280, #text * 5.4 + 18)
        local vp = CAM and CAM.ViewportSize or nil
        local vw = (vp and vp.X and vp.X > 0) and vp.X or 1280
        local vh = (vp and vp.Y and vp.Y > 0) and vp.Y or 720
        anchorX = math.clamp(anchorX, 8, math.max(8, vw - w - 8))
        anchorY = math.clamp(anchorY, 8, math.max(8, vh - 30))
        tip.Size = UDim2.fromOffset(w, 22)
        tip.Position = UDim2.fromOffset(anchorX, anchorY)
        if not shown then
            shown = true
            tip.Visible = true
            tip.Position = UDim2.fromOffset(anchorX, anchorY + 4)
            tw(tip, {BackgroundTransparency = 0.05, Position = UDim2.fromOffset(anchorX, anchorY)}, 0.14)
            tw(bs, {Transparency = 0.15}, 0.14)
        end
    end
    function Tooltip:Hide()
        if not shown then return end
        shown = false
        tw(tip, {BackgroundTransparency = 1}, 0.12)
        tw(bs, {Transparency = 1}, 0.12)
        task.delay(0.13, function() if not shown then tip.Visible = false end end)
    end
    function Tooltip:Repaint(T2)
        tip.BackgroundColor3 = T2.PANEL
        bs.Color = T2.BORDER
        lbl.TextColor3 = T2.TEXT_PRI
    end
    function Tooltip:Destroy() tip:Destroy() end
    return Tooltip
end

local function attachTip(obj, text, tooltip)
    if not tooltip or not text or text == "" then return end
    obj.MouseEnter:Connect(function()
        tooltip:Show(text, obj.AbsolutePosition.X, obj.AbsolutePosition.Y + obj.AbsoluteSize.Y + 6)
    end)
    obj.MouseLeave:Connect(function() tooltip:Hide() end)
end

--============================== NOTIFICATIONS =================================
local notifHolder
local notifActive = {}
local notifKills = {}
local MAX_TOASTS = 4

local function viewportWidth()
    local vp = CAM and CAM.ViewportSize or nil
    if vp and vp.X and vp.X > 0 then return vp.X end
    return 1280
end

-- never wider than the screen: a fixed 300px toast on a small viewport used to get cut off
local function notifWidth()
    return math.clamp(viewportWidth() - 24, 200, 300)
end

local function getNotifHolder()
    local w = notifWidth()
    if notifHolder and notifHolder.Parent then
        notifHolder.Size = UDim2.new(0, w, 1, -24)
        return notifHolder
    end
    local scr = new("ScreenGui", {
        Name = "UglyHubNotifications", ResetOnSpawn = false, IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999999,
    }, safeParent())
    local holder = new("Frame", {
        Name = "Holder", Size = UDim2.new(0, w, 1, -24), Position = UDim2.new(1, -12, 0, 12),
        AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1,
    }, scr)
    vlist(holder, 8)
    notifHolder = holder
    return holder
end

local function mouseOver(obj)
    local lp = UIS:GetMouseLocation()
    local ap, sz = obj.AbsolutePosition, obj.AbsoluteSize
    return lp.X >= ap.X and lp.X <= ap.X + sz.X and lp.Y >= ap.Y and lp.Y <= ap.Y + sz.Y
end

function Azura:Notify(cfg)
    cfg = cfg or {}
    local T = cfg.Theme or Azura._theme or buildPalette("Dark", "Red")
    local holder = getNotifHolder()
    local W = notifWidth()

    local card = new("Frame", {
        Name = "Toast", Size = UDim2.new(1, 0, 0, 0), BackgroundColor3 = T.SURFACE,
        BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true,
    }, holder)
    corner(card, 8)
    local cardStroke = stroke(card, T.ACCENT_DIM, 1, 0.35)

    local textX = 13
    local iconHolder
    if cfg.Icon then
        iconHolder = makeIcon(card, cfg.Icon, 13, T.ACCENT)
        iconHolder.Position = UDim2.new(0, 24, 0, 18)
        textX = 36
    end

    new("TextLabel", {
        Size = UDim2.new(1, -textX - 14, 0, 14), Position = UDim2.new(0, textX, 0, 10),
        BackgroundTransparency = 1, Text = cfg.Title or "Notification", TextColor3 = T.TEXT_PRI,
        TextSize = 12, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, card)

    local body = new("TextLabel", {
        Size = UDim2.new(1, -textX - 16, 0, 0), Position = UDim2.new(0, textX, 0, 26),
        BackgroundTransparency = 1, Text = cfg.Content or "", TextColor3 = T.TEXT_SEC, TextSize = 11,
        Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true,
        AutomaticSize = Enum.AutomaticSize.Y,
    }, card)

    local prog = new("Frame", {
        Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 1, -2),
        BackgroundColor3 = T.ACCENT, BorderSizePixel = 0,
    }, card)
    grad(prog, T.ACCENT, T.ACCENT_GLOW, 0)

    local lines = math.max(1, math.ceil(#(cfg.Content or "") / 38))
    local actionY = 28 + lines * 13
    local actions = cfg.Actions or {}
    local count = #actions
    local widths, total = {}, 0
    for i, act in ipairs(actions) do
        widths[i] = math.min(130, #(act.Text or "OK") * 6 + 22)
        total = total + widths[i]
    end
    if count > 0 then total = total + (count - 1) * 6 end
    local ax = (W - total) / 2
    for i, act in ipairs(actions) do
        local b = new("TextButton", {
            Size = UDim2.fromOffset(widths[i], 22), Position = UDim2.fromOffset(ax, actionY),
            BackgroundColor3 = T.PANEL, BackgroundTransparency = T.ALPHA, Text = "",
            AutoButtonColor = false, BorderSizePixel = 0,
        }, card)
        corner(b, 5)
        stroke(b, T.BORDER, 1, 0.5)
        new("TextLabel", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = act.Text or "OK",
            TextColor3 = T.TEXT_PRI, TextSize = 10, Font = Enum.Font.GothamBold,
        }, b)
        hover(b, {BackgroundColor3 = T.CARD_HOVER}, {BackgroundColor3 = T.PANEL})
        b.MouseButton1Click:Connect(function()
            pcall(act.Callback or function() end)
            if act.Close ~= false then card:Destroy() end
        end)
        ax = ax + widths[i] + 6
    end
    local listH = count > 0 and 28 or 0

    local targetH = 28
    local labels = {}
    for _, d in ipairs(card:GetDescendants()) do
        if d:IsA("TextLabel") or d:IsA("TextButton") then
            d.TextTransparency = 1
            table.insert(labels, d)
        end
    end
    task.defer(function()
        local h = math.clamp(28 + body.TextBounds.Y + 12 + listH, 58, 200)
        targetH = h
        if perf then
            card.Size = UDim2.new(1, 0, 0, h)
            card.BackgroundTransparency = T.ALPHA
            for _, l in ipairs(labels) do l.TextTransparency = 0 end
        else
            tw(card, {Size = UDim2.new(1, 0, 0, h), BackgroundTransparency = T.ALPHA}, 0.3, Enum.EasingStyle.Quart)
            for _, l in ipairs(labels) do tw(l, {TextTransparency = 0}, 0.24) end
        end
    end)

    local dead = false
    local function kill()
        if dead then return end
        dead = true
        notifKills[card] = nil
        for i, c in ipairs(notifActive) do
            if c == card then
                table.remove(notifActive, i)
                break
            end
        end
        for _, d in ipairs(card:GetDescendants()) do
            if d:IsA("TextLabel") or d:IsA("TextButton") then tw(d, {TextTransparency = 1}, 0.14) end
            if d:IsA("Frame") then tw(d, {BackgroundTransparency = 1}, 0.14) end
        end
        -- collapse the card instead of sliding it: the list layout closes the gap
        tw(card, {Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1}, 0.2, Enum.EasingStyle.Quart)
            .Completed:Connect(function() card:Destroy() end)
    end
    notifKills[card] = kill
    table.insert(notifActive, card)
    while #notifActive > MAX_TOASTS do
        local oldest = table.remove(notifActive, 1)
        local fn = oldest and notifKills[oldest]
        if fn then pcall(fn) elseif oldest then pcall(function() oldest:Destroy() end) end
    end

    if cfg.Duration == 0 or cfg.Sticky then
        prog.Visible = false
    else
        local duration = cfg.Duration or 4
        task.spawn(function()
            local elapsed = 0
            local steps = math.max(10, math.floor(duration * 25))
            local dt = duration / steps
            for i = 1, steps do
                if dead or not card.Parent then return end
                while mouseOver(card) and card.Parent do
                    task.wait(0.08)
                end
                elapsed = elapsed + dt
                prog.Size = UDim2.new(math.clamp(1 - elapsed / duration, 0, 1), 0, 0, 2)
                task.wait(dt)
            end
            kill()
        end)
    end

    -- close on right click
    card.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton2 then kill() end
    end)
    return card
end

function Azura:CoreNotify(title, text, duration)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = title or "STRIKE RIVALS", Text = text or "", Duration = duration or 4,
        })
    end)
end

--============================= CUSTOM SCROLLBAR ===============================
-- returns bar, update(), repaint(T)
local function pageWindowHeight(page)
    local wh = 0
    pcall(function() wh = page.AbsoluteWindowSize.Y end)
    if not wh or wh <= 0 then pcall(function() wh = page.AbsoluteSize.Y end) end
    if not wh or wh <= 0 then wh = 400 end
    return wh
end

local function attachScrollbar(page, T, track)
    local function on(sig, fn)
        local c = sig:Connect(fn)
        if track then track(c) end
        return c
    end
    local bar = new("TextButton", {
        Size = UDim2.new(0, 6, 0, 0), Position = UDim2.new(1, -8, 0, 4),
        BackgroundColor3 = T.ACCENT, BackgroundTransparency = 0.1, BorderSizePixel = 0,
        Text = "", AutoButtonColor = false, Visible = false, ZIndex = 20,
    }, page)
    corner(bar, 3)

    local dragging, dragStart, canvasStart = false, 0, 0
    on(bar.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = UIS:GetMouseLocation().Y
            canvasStart = page.CanvasPosition.Y
        end
    end)
    on(UIS.InputChanged, function(input)
        if not dragging or input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
        if not page.Parent then return end
        local ch, wh = page.CanvasSize.Y.Offset, pageWindowHeight(page)
        if ch <= wh then return end
        local sbH = math.max((wh / ch) * wh, 22)
        local delta = UIS:GetMouseLocation().Y - dragStart
        local canvasDelta = delta / math.max(1, (wh - sbH)) * (ch - wh)
        page.CanvasPosition = Vector2.new(0, math.clamp(canvasStart + canvasDelta, 0, ch - wh))
    end)
    on(UIS.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    bar.MouseEnter:Connect(function() bar.Size = UDim2.new(0, 9, 0, bar.Size.Y.Offset) end)
    bar.MouseLeave:Connect(function() bar.Size = UDim2.new(0, 6, 0, bar.Size.Y.Offset) end)

    local function update()
        if not page.Parent then return end
        local ch, wh = page.CanvasSize.Y.Offset, pageWindowHeight(page)
        if ch <= wh then
            bar.Visible = false
            return
        end
        bar.Visible = true
        local sbH = math.max((wh / ch) * wh, 26)
        local sbY = (page.CanvasPosition.Y / math.max(1, ch - wh)) * (wh - sbH)
        bar.Size = UDim2.new(0, bar.Size.X.Offset, 0, sbH)
        bar.Position = UDim2.new(1, -8, 0, sbY + 4)
    end

    local function repaint(T2) bar.BackgroundColor3 = T2.ACCENT end
    return bar, update, repaint
end

--================================== WINDOW ====================================
function Azura:CreateWindow(cfg)
    cfg = cfg or {}
    local T = buildPalette(cfg.Theme or "Dark", cfg.Accent or "Red")
    Azura._theme = T

    local title    = cfg.Title or "STRIKE RIVALS"
    local subtitle = cfg.SubTitle or cfg.Author or "by sxlnxcy"
    local width    = (cfg.Size and cfg.Size.X and cfg.Size.X.Offset) or 520
    local height   = (cfg.Size and cfg.Size.Y and cfg.Size.Y.Offset) or 470
    local HEADER, SIDEBAR = 56, 184
    local menuKey  = cfg.MenuKey or "RightShift"

    -- never build a window bigger than the screen it has to live on
    do
        local vp = CAM and CAM.ViewportSize or nil
        if vp and vp.X and vp.X > 0 and vp.Y and vp.Y > 0 then
            width = math.min(width, math.max(360, vp.X - 24))
            height = math.min(height, math.max(280, vp.Y - 24))
        end
    end

    --=========================== CONNECTION TRACKING ====================
    local conns = {}
    local function track(c)
        table.insert(conns, c)
        return c
    end
    local function on(signal, fn) return track(signal:Connect(fn)) end

    --=========================== ROOT / SCREEN GUI ======================
    local scr = new("ScreenGui", {
        Name = "UglyHub_" .. tostring(title):gsub("%s+", ""),
        ResetOnSpawn = false, IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999999,
    }, cfg.Parent or safeParent())

    local root = new("Frame", {
        Name = "UglyRoot", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        Active = false,
    }, scr)

    local pos = cfg.Position or UDim2.fromScale(0.5, 0.5)

    local glow = new("Frame", {
        Size = UDim2.new(0, width + 12, 0, height + 12), Position = pos,
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = T.ACCENT_DIM, BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 0,
    }, root)
    corner(glow, 12)

    local shadow = new("Frame", {
        Size = UDim2.new(0, width + 4, 0, height + 5), Position = pos,
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 0,
    }, root)
    corner(shadow, 10)

    local main = new("Frame", {
        Name = "Main", Size = UDim2.new(0, width, 0, height), Position = pos,
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = T.BG, BackgroundTransparency = T.ALPHA, BorderSizePixel = 0,
        ClipsDescendants = true, ZIndex = 2,
    }, root)
    local uiscale = new("UIScale", {Scale = cfg.Scale or 0.60}, main)
    corner(main, 8)
    local mainStroke = stroke(main, T.ACCENT_DIM, 1.5, 0.3)

    --============================= REPAINTS =============================
    local repaints = {}
    local function R(fn)
        table.insert(repaints, fn)
        pcall(fn, T)
        return fn
    end

    --============================== HEADER ==============================
    local header = new("Frame", {
        Name = "Header", Size = UDim2.new(1, 0, 0, HEADER), BackgroundColor3 = T.GRADIENT_TOP,
        BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 3,
    }, main)
    corner(header, 8)
    new("Frame", {
        Size = UDim2.new(1, 0, 0, 18), Position = UDim2.new(0, 0, 1, -18),
        BackgroundColor3 = T.GRADIENT_TOP, BackgroundTransparency = T.ALPHA, BorderSizePixel = 0,
    }, header)
    local headerGrad = grad(header, T.GRADIENT_TOP, T.PANEL, 90)

    -- animated sheen that sweeps across the header
    local sheen = new("Frame", {
        Size = UDim2.new(0, 70, 1, 0), Position = UDim2.new(0, -90, 0, 0),
        BackgroundColor3 = T.WHITE, BackgroundTransparency = 0.93, BorderSizePixel = 0, ZIndex = 3,
    }, header)
    grad(sheen, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0)
    sheen.UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.86), NumberSequenceKeypoint.new(1, 1),
    })

    local titleHolder = new("Frame", {
        Size = UDim2.new(1, -204, 1, 0), Position = UDim2.new(0, 12, 0, 0),
        BackgroundTransparency = 1, ZIndex = 4,
    }, header)
    local titleChars
    titleHolder, titleChars = animatedLabel(titleHolder, title, 10, 22, 15, Enum.Font.GothamBlack, T, 0.5)
    titleHolder.Position = UDim2.new(0, 0, 0.5, -11)

    local subLbl = new("TextLabel", {
        Size = UDim2.new(1, -204, 0, 10), Position = UDim2.new(0, 13, 0, 27),
        BackgroundTransparency = 1, Text = subtitle, TextColor3 = T.TEXT_MUTED, TextSize = 9,
        Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4,
    }, header)

    local function chip(text, w, xOff, y)
        local c = new("Frame", {
            Size = UDim2.new(0, w, 0, 16), Position = UDim2.new(1, xOff, 0, y or 12),
            AnchorPoint = Vector2.new(1, 0),   -- right edge at (width + xOff): never clipped
            BackgroundColor3 = T.SURFACE, BackgroundTransparency = 0.2 + T.ALPHA, BorderSizePixel = 0, ZIndex = 4,
        }, header)
        corner(c, 4)
        local l = new("TextLabel", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = text,
            TextColor3 = T.TEXT_MUTED, TextSize = 9, Font = Enum.Font.GothamBold, ZIndex = 5,
        }, c)
        return c, l
    end

    local keyChip, keyChipLbl = chip(string.upper(menuKey), 56, -88, 12)
    local clockChip, clockChipLbl = chip("--:--", 42, -150, 12)

    local function winButton(glyph, xOff, hoverColor)
        local b = new("TextButton", {
            Size = UDim2.fromOffset(22, 22), Position = UDim2.new(1, xOff, 0, 9),
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = T.SURFACE, BackgroundTransparency = 0.2 + T.ALPHA, BorderSizePixel = 0,
            Text = "", AutoButtonColor = false, ZIndex = 4,
        }, header)
        corner(b, 5)
        local g = makeGlyph(glyph, b, 11, T.TEXT_SEC)
        g.Position = UDim2.fromOffset(11, 11)
        hover(b, {BackgroundColor3 = hoverColor, BackgroundTransparency = 0.1}, {BackgroundColor3 = T.SURFACE, BackgroundTransparency = 0.2 + T.ALPHA})
        return b, g
    end
    local closeBtn, closeGlyph = winButton("cross", -8, T.ACCENT_DIM)
    local maxBtn, maxGlyph = winButton("plus", -34, T.PANEL)
    local minBtn, minGlyph = winButton("minus", -60, T.PANEL)

    --============================== SEARCH ==============================
    local searchHolder = new("Frame", {
        Size = UDim2.new(1, -10, 0, 30), Position = UDim2.new(0, 5, 0, HEADER + 4),
        BackgroundColor3 = T.SURFACE, BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 3,
    }, main)
    corner(searchHolder, 6)
    local searchStroke = stroke(searchHolder, T.BORDER, 0.5, 0.6)
    local searchGlow = new("Frame", {
        Size = UDim2.new(1, 6, 1, 6), Position = UDim2.new(0, -3, 0, -3),
        BackgroundColor3 = T.ACCENT, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2,
    }, searchHolder)
    corner(searchGlow, 9)

    local searchGlyph = makeGlyph("search", searchHolder, 12, T.TEXT_MUTED)
    searchGlyph.Position = UDim2.new(0, 15, 0.5, 0)

    local searchBox = new("TextBox", {
        Size = UDim2.new(1, -84, 1, 0), Position = UDim2.new(0, 27, 0, 0), BackgroundTransparency = 1,
        Text = "", TextColor3 = T.TEXT_PRI, PlaceholderText = "Search settings...  (ctrl+F)",
        PlaceholderColor3 = T.TEXT_MUTED, Font = Enum.Font.Gotham, TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false,
    }, searchHolder)

    local searchCount = new("TextLabel", {
        Size = UDim2.new(0, 30, 1, 0), Position = UDim2.new(1, -54, 0, 0), BackgroundTransparency = 1,
        Text = "", TextColor3 = T.TEXT_MUTED, TextSize = 9, Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Right, Visible = false,
    }, searchHolder)

    local searchClear = new("TextButton", {
        Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(1, -24, 0.5, -9), BackgroundTransparency = 1,
        Text = "", Visible = false, AutoButtonColor = false,
    }, searchHolder)
    local clearGlyph = makeGlyph("cross", searchClear, 8, T.TEXT_MUTED)
    clearGlyph.Position = UDim2.new(0.5, 0, 0.5, 0)

    --============================== SIDEBAR =============================
    local sidebar = new("Frame", {
        Size = UDim2.new(0, SIDEBAR, 1, -(HEADER + 46)), Position = UDim2.new(0, 5, 0, HEADER + 40),
        BackgroundColor3 = T.SURFACE, BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 3,
    }, main)
    corner(sidebar, 6)
    local sidebarStroke = stroke(sidebar, T.BORDER, 1, 0.5)

    local tabHolder = new("ScrollingFrame", {
        Size = UDim2.new(1, -6, 1, -62), Position = UDim2.new(0, 3, 0, 4), BackgroundTransparency = 1,
        BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 4,
    }, sidebar)
    vlist(tabHolder, 4)

    -- footer: ping + fps sparkline
    local pingLbl = new("TextLabel", {
        Size = UDim2.new(0, 60, 0, 12), Position = UDim2.new(0, 6, 1, -60), BackgroundTransparency = 1,
        Text = "PING", TextColor3 = T.TEXT_MUTED, TextSize = 9, Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4,
    }, sidebar)
    local pingValue = new("TextLabel", {
        Size = UDim2.new(0, 60, 0, 12), Position = UDim2.new(1, -66, 1, -60), BackgroundTransparency = 1,
        Text = "--", TextColor3 = T.TEXT_MUTED, TextSize = 9, Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 4,
    }, sidebar)
    local fpsChip = new("Frame", {
        Size = UDim2.new(1, -6, 0, 34), Position = UDim2.new(0, 3, 1, -46),
        BackgroundColor3 = T.CARD, BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 4,
    }, sidebar)
    corner(fpsChip, 5)
    local fpsLbl = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 13), Position = UDim2.new(0, 0, 0, 2), BackgroundTransparency = 1,
        Text = "FPS --", TextColor3 = T.ACCENT, TextSize = 11, Font = Enum.Font.GothamBold, ZIndex = 5,
    }, fpsChip)
    local sparkHolder = new("Frame", {
        Size = UDim2.new(1, -14, 0, 12), Position = UDim2.new(0, 7, 0, 18), BackgroundTransparency = 1, ZIndex = 5,
    }, fpsChip)
    local sparkBars = {}
    for i = 1, 24 do
        local b = new("Frame", {
            Size = UDim2.new(0, 3, 0, 2), Position = UDim2.fromOffset((i - 1) * 5, 10),
            BackgroundColor3 = T.ACCENT, BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = 6,
        }, sparkHolder)
        corner(b, 1)
        sparkBars[i] = b
    end

    --=============================== PAGES ==============================
    local pageHolder = new("Frame", {
        Size = UDim2.new(1, -(SIDEBAR + 15), 1, -(HEADER + 46)), Position = UDim2.new(0, SIDEBAR + 10, 0, HEADER + 40),
        BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 3,
    }, main)

    --=========================== DRAG / RESIZE ==========================
    local dragging, dragActive, dragInput, dragStart, dragFrom = false, false, nil, Vector2.new(0, 0), nil
    local resizing, resizeStart, resizeFrom, resizeMode = false, Vector2.new(0, 0), nil, nil
    local maxed, prevGeom = false, nil
    local function geom()
        return {size = main.Size, pos = main.Position}
    end
    local function applyGeom(size, position, time)
        prevGeom = nil
        local props = {Size = size, Position = position}
        if time then
            tw(main, props, time, Enum.EasingStyle.Quart)
        else
            main.Size, main.Position = size, position
        end
        local function sync()
            glow.Size = UDim2.new(0, main.Size.X.Offset + 12, 0, main.Size.Y.Offset + 12)
            glow.Position = main.Position - UDim2.fromOffset(6, 6)
            shadow.Size = UDim2.new(0, main.Size.X.Offset + 4, 0, main.Size.Y.Offset + 5)
            shadow.Position = main.Position - UDim2.fromOffset(2, -1)
            if syncHandles then syncHandles() end
        end
        sync()
        if time then
            local frames = 0
            local c
            c = RUN.RenderStepped:Connect(function()
                frames = frames + 1
                sync()
                if frames > time * 60 + 4 then
                    if c then c:Disconnect() end
                end
            end)
            track(c)
        end
    end

    on(header.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragActive = false
            dragInput = input
            dragStart = Vector2.new(input.Position.X, input.Position.Y)
            dragFrom = (main.AbsolutePosition - root.AbsolutePosition) + main.AbsoluteSize * 0.5
        end
    end)
    on(UIS.InputChanged, function(input)
        local isMove = (input.UserInputType == Enum.UserInputType.MouseMovement)
            or (input.UserInputType == Enum.UserInputType.Touch and input == dragInput)
        if not isMove then return end
        if dragging and dragFrom then
            local delta = Vector2.new(input.Position.X - dragStart.X, input.Position.Y - dragStart.Y)
            if not dragActive then
                if delta.Magnitude < 6 then return end
                dragActive = true
            end
            local vp, sz = CAM.ViewportSize, main.AbsoluteSize
            local halfX, halfY = sz.X * 0.5, sz.Y * 0.5
            local cx = math.clamp(dragFrom.X + delta.X, halfX + 4, math.max(halfX + 4, vp.X - halfX - 4))
            local cy = math.clamp(dragFrom.Y + delta.Y, halfY + 4, math.max(halfY + 4, vp.Y - halfY - 4))
            main.Position = UDim2.fromOffset(cx, cy)
            if syncHandles then syncHandles() end
        elseif resizing and resizeFrom and input.UserInputType == Enum.UserInputType.MouseMovement then
            local m = UIS:GetMouseLocation()
            local delta = Vector2.new(m.X - resizeStart.X, m.Y - resizeStart.Y)
            local vp = CAM.ViewportSize
            local nw, nh = resizeFrom.X, resizeFrom.Y
            if resizeMode ~= "h" then nw = math.clamp(resizeFrom.X + delta.X, 420, vp.X) end
            if resizeMode ~= "v" then nh = math.clamp(resizeFrom.Y + delta.Y, 340, vp.Y) end
            applyGeom(UDim2.fromOffset(nw, nh), main.Position)
        end
    end)
    on(UIS.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or (input.UserInputType == Enum.UserInputType.Touch and input == dragInput) then
            dragging, dragActive, dragInput = false, false, nil
            resizing, resizeMode = false, nil
        end
    end)

    -- handles live in root: main clips its descendants, so children at the very
    -- edge of the window were invisible before
    local resizeHandles = {}
    local function resizeHandle(name, size, ox, oy, mode)
        local h = new("TextButton", {
            Name = name, Size = size, BackgroundColor3 = T.ACCENT_DEEP, BorderSizePixel = 0,
            Text = "", AutoButtonColor = false, ZIndex = 40, AnchorPoint = Vector2.new(0.5, 0.5),
        }, root)
        corner(h, 2)
        on(h.InputBegan, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                resizing, resizeMode = true, mode
                local m = UIS:GetMouseLocation()
                resizeStart = Vector2.new(m.X, m.Y)
                resizeFrom = main.AbsoluteSize
            end
        end)
        table.insert(resizeHandles, {handle = h, ox = ox, oy = oy, mode = mode})
        return h
    end
    local rv = resizeHandle("ResizeV", UDim2.new(0, 3, 0, 30), 4, -52, "w")
    local rh = resizeHandle("ResizeH", UDim2.new(0, 30, 0, 3), -52, 4, "h")
    local rc = resizeHandle("ResizeC", UDim2.new(0, 10, 0, 10), 6, 6, "both")
    corner(rc, 3)

    local function syncHandles()
        local ap, as = main.AbsolutePosition, main.AbsoluteSize
        for _, h in ipairs(resizeHandles) do
            if h.mode == "w" then
                h.handle.Position = UDim2.fromOffset(ap.X + as.X + 4, ap.Y + as.Y * 0.5)
            elseif h.mode == "h" then
                h.handle.Position = UDim2.fromOffset(ap.X + as.X * 0.5, ap.Y + as.Y + 4)
            else
                h.handle.Position = UDim2.fromOffset(ap.X + as.X + 2, ap.Y + as.Y + 2)
            end
        end
    end

    --============================ WINDOW OBJECT =========================
    local Window = {}
    Window._cancelDrag = function() dragging, dragActive, dragInput = false, false, nil end
    Window.Gui = scr
    Window.Root = root
    Window.Main = main
    Window.Header = header
    Window.Content = pageHolder
    Window.SideBar = tabHolder
    Window.Theme = T
    Window.Tabs = {}
    Window.CurrentTab = nil
    Window.Flags = {}
    Window.Visible = true
    Window.MenuKey = menuKey
    Window.Version = Azura.Version
    _G.UglyHubFlags = Window.Flags

    local entries, setters, registry, elementList = {}, {}, {}, {}
    Window._entries = entries        -- every searchable row
    Window._registry = registry      -- flag -> element
    local tooltip = makeTooltip(root, T)
    R(function(T2) tooltip:Repaint(T2) end)

    local unloadHooks = {}
    local perf = false
    Azura._perf = false

    local function setVisible(state)
        Window.Visible = state and true or false
        scr.Enabled = Window.Visible
    end

    function Window:_registerElement(e)
        table.insert(elementList, e)
        if e.flag then
            registry[e.flag] = e
            setters[e.flag] = e.set
        end
        e.window = Window
        return e
    end

    function Window:GetElement(flag) return registry[flag] end
    function Window:GetFlag(flag) return Window.Flags[flag] end
    function Window:SetFlag(flag, v)
        local e = registry[flag]
        if e and e.set then e.set(v) return true end
        return false
    end
    function Window:AllElements() return elementList end
    function Window:ResetAll(silent)
        for _, e in ipairs(elementList) do
            if e.reset then pcall(e.reset, silent) end
        end
        if not silent then
            Window:Notify({Title = "Settings reset", Content = tostring(#elementList) .. " elements back to default", Icon = "shield", Duration = 2.4})
        end
    end
    function Window:RegisterFlag(flag, setter)
        if flag then setters[flag] = setter end
    end
    function Window:OnUnload(fn) table.insert(unloadHooks, fn) end

    function Window:SetTheme(name)
        if not Azura.Themes[name] then return false end
        T = buildPalette(name, T.ACCENT_NAME)
        Window.Theme = T
        Azura._theme = T
        retintAnims(T)
        for _, fn in ipairs(repaints) do pcall(fn, T) end
        return true
    end
    function Window:SetAccent(name)
        if not Azura.Accents[name] then return false end
        T = buildPalette(T.THEME, name)
        Window.Theme = T
        Azura._theme = T
        retintAnims(T)
        for _, fn in ipairs(repaints) do pcall(fn, T) end
        return true
    end
    function Window:GetTheme() return T.THEME, T.ACCENT_NAME end
    function Window:SetScale(s)
        uiscale.Scale = math.clamp(tonumber(s) or 0.60, 0.6, 1.5)
        if main.Position.X.Scale == 0 and main.Position.Y.Scale == 0 then
            local vp = CAM.ViewportSize
            local sw = main.Size.X.Offset * uiscale.Scale
            local sh = main.Size.Y.Offset * uiscale.Scale
            local cx = math.clamp(main.Position.X.Offset, sw * 0.5, math.max(sw * 0.5, vp.X - sw * 0.5))
            local cy = math.clamp(main.Position.Y.Offset, sh * 0.5, math.max(sh * 0.5, vp.Y - sh * 0.5))
            main.Position = UDim2.fromOffset(cx, cy)
        end
        if syncHandles then task.defer(syncHandles) end
    end
    function Window:GetScale() return uiscale.Scale end

    --============================= MIN / MAX ============================
    local restoreHeight = height
    function Window:Minimize(state)
        if maxed then Window:Maximize(false) end
        state = (state == nil) and (main.Size.Y.Offset > HEADER) or state
        local ms = main.AbsoluteSize
        local sc = (uiscale.Scale > 0) and uiscale.Scale or 1
        if state then
            restoreHeight = ms.Y / sc
            applyGeom(UDim2.fromOffset(ms.X / sc, HEADER), main.Position, 0.2)
        else
            applyGeom(UDim2.fromOffset(ms.X / sc, restoreHeight), main.Position, 0.2)
        end
    end

    function Window:Maximize(state)
        state = (state == nil) and (not maxed) or state
        maxed = state and true or false
        if maxed then
            prevGeom = geom()
            local vp = CAM.ViewportSize
            local s = uiscale.Scale
            applyGeom(UDim2.fromOffset((vp.X - 16) / s, (vp.Y - 16) / s), UDim2.fromScale(0.5, 0.5), 0.24)
        else
            if prevGeom then
                applyGeom(prevGeom.size, prevGeom.pos, 0.24)
            else
                applyGeom(UDim2.fromOffset(width, height), UDim2.fromScale(0.5, 0.5), 0.24)
            end
        end
    end

    function Window:SetTitle(t)
        title = t
        for i = 1, #titleChars do
            local ch = t:sub(i, i)
            titleChars[i].Text = (ch ~= "" and ch) or " "
        end
    end
    function Window:SetSubtitle(t) subtitle = t; subLbl.Text = t end
    function Window:SetMenuKey(k)
        Window.MenuKey = k
        keyChipLbl.Text = string.upper(tostring(k))
    end
    function Window:SetPerformanceMode(on)
        perf = on and true or false
        Azura._perf = perf
        sheen.Visible = not perf
        for _, b in ipairs(sparkBars) do b.Visible = not perf end
        return perf
    end
    function Window:SetVisible(s) setVisible(s) end
    function Window:Toggle() setVisible(not Window.Visible) end

    -- v4.0.0 shipped these three buttons unconnected: clicking them did nothing
    on(minBtn.MouseButton1Click, function() Window:Minimize() end)
    on(maxBtn.MouseButton1Click, function() Window:Maximize() end)
    on(closeBtn.MouseButton1Click, function()
        for _, d in ipairs({glow, shadow}) do tw(d, {BackgroundTransparency = 1}, 0.12) end
        tw(main, {Size = UDim2.new(0, main.Size.X.Offset, 0, 0), BackgroundTransparency = 1}, 0.18)
            .Completed:Connect(function() Window:Destroy() end)
    end)
    Window.Buttons = {close = closeBtn, minimize = minBtn, maximize = maxBtn}

    --============================= CONTEXT MENU =========================
    local ctxMenu
    local function closeContext()
        if ctxMenu then
            local m = ctxMenu
            ctxMenu = nil
            tw(m, {BackgroundTransparency = 1}, 0.08)
            task.delay(0.09, function() m:Destroy() end)
        end
    end

    local function openContext(entry, mx, my)
        closeContext()
        local items = {}
        if entry.reset then
            table.insert(items, {text = "Reset to default", act = function() entry.reset() end})
        end
        if entry.flag then
            table.insert(items, {text = "Copy flag name", act = function()
                pcall(function() setclipboard(entry.flag) end)
                Window:Notify({Title = "Copied", Content = entry.flag, Duration = 1.6, Icon = "flag"})
            end})
        end
        if entry.get then
            table.insert(items, {text = "Copy value", act = function()
                local v = entry.get()
                local s = type(v) == "table" and table.concat(v, ", ") or tostring(v)
                pcall(function() setclipboard(s) end)
                Window:Notify({Title = "Copied", Content = s, Duration = 1.6, Icon = "code"})
            end})
        end
        table.insert(items, {text = "Close", act = function() end})
        if #items == 0 then return end

        local h = #items * 24 + 8
        local menu = new("Frame", {
            Size = UDim2.fromOffset(156, h), Position = UDim2.fromOffset(mx, my),
            BackgroundColor3 = T.PANEL, BackgroundTransparency = T.ALPHA + 0.02, BorderSizePixel = 0, ZIndex = 70,
        }, root)
        corner(menu, 6)
        local ms = stroke(menu, T.BORDER, 1, 0.3)
        ctxMenu = menu

        for i, item in ipairs(items) do
            local b = new("TextButton", {
                Size = UDim2.new(1, -8, 0, 22), Position = UDim2.fromOffset(4, 4 + (i - 1) * 24),
                BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 71,
            }, menu)
            corner(b, 4)
            new("TextLabel", {
                Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 9, 0, 0), BackgroundTransparency = 1,
                Text = item.text, TextColor3 = T.TEXT_SEC, TextSize = 10, Font = Enum.Font.Gotham,
                TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 72,
            }, b)
            hover(b, {BackgroundColor3 = T.CARD_HOVER, BackgroundTransparency = 0}, {BackgroundTransparency = 1})
            on(b.MouseButton1Click, function()
                pcall(item.act)
                closeContext()
            end)
        end
        local vp = CAM.ViewportSize
        local s = uiscale.Scale
        local fx = math.clamp(mx, 0, vp.X - 160 * s)
        local fy = math.clamp(my, 0, vp.Y - (h + 4) * s)
        menu.Position = UDim2.fromOffset(fx, fy)
        tw(ms, {Transparency = 0.3}, 0.1)
    end
    Window._openContext = openContext

    --=============================== DIALOG =============================
    function Window:Dialog(cfgD)
        cfgD = cfgD or {}
        local overlay = new("Frame", {
            Size = UDim2.fromScale(1, 1), BackgroundColor3 = T.BG, BackgroundTransparency = 0.45,
            BorderSizePixel = 0, ZIndex = 80,
        }, root)
        local cardScale = new("UIScale", {Scale = 0.94}, overlay)
        local dlgW = 320
        local vp = CAM and CAM.ViewportSize or nil
        if vp and vp.X and vp.X > 0 then dlgW = math.min(320, math.max(220, vp.X - 32)) end
        local card = new("Frame", {
            Size = UDim2.fromOffset(dlgW, 150), Position = UDim2.new(0.5, -dlgW / 2, 0.5, -75),
            BackgroundColor3 = T.SURFACE, BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 81,
        }, overlay)
        corner(card, 9)
        local cs = stroke(card, T.ACCENT_DIM, 1.2, 0.25)
        local bar = new("Frame", {Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = T.ACCENT, BorderSizePixel = 0, ZIndex = 82}, card)
        grad(bar, T.ACCENT, T.ACCENT_GLOW, 90)

        new("TextLabel", {
            Size = UDim2.new(1, -30, 0, 16), Position = UDim2.new(0, 16, 0, 12), BackgroundTransparency = 1,
            Text = cfgD.Title or "Confirm", TextColor3 = T.TEXT_PRI, TextSize = 13,
            Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 82,
        }, card)
        local body = new("TextLabel", {
            Size = UDim2.new(1, -32, 0, 54), Position = UDim2.new(0, 16, 0, 34), BackgroundTransparency = 1,
            Text = cfgD.Content or "", TextColor3 = T.TEXT_SEC, TextSize = 11, Font = Enum.Font.Gotham,
            TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true, ZIndex = 82,
        }, card)

        local buttons = cfgD.Buttons or {
            {Text = "Cancel", Callback = function() end},
            {Text = "Confirm", Filled = true, Callback = function() end},
        }
        local Dialog = {}
        local total, widths = 0, {}
        for i, b in ipairs(buttons) do
            widths[i] = math.max(78, #(b.Text or "OK") * 6 + 26)
            total = total + widths[i]
        end
        total = total + (#buttons - 1) * 8
        local x = dlgW - 16 - total
        for i, b in ipairs(buttons) do
            local btn = new("TextButton", {
                Size = UDim2.fromOffset(widths[i], 28), Position = UDim2.fromOffset(x, 104),
                BackgroundColor3 = b.Filled and T.ACCENT or T.PANEL, BackgroundTransparency = b.Filled and 0 or T.ALPHA,
                Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 82,
            }, card)
            corner(btn, 6)
            if not b.Filled then stroke(btn, T.BORDER, 1, 0.4) end
            new("TextLabel", {
                Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = b.Text or "OK",
                TextColor3 = b.Filled and Color3.fromRGB(255, 255, 255) or T.TEXT_PRI, TextSize = 11,
                Font = Enum.Font.GothamBold, ZIndex = 83,
            }, btn)
            hover(btn,
                {BackgroundColor3 = b.Filled and T.ACCENT_GLOW or T.CARD_HOVER},
                {BackgroundColor3 = b.Filled and T.ACCENT or T.PANEL})
            on(btn.MouseButton1Click, function()
                pcall(b.Callback or function() end)
                if b.Close ~= false then Dialog:Close() end
            end)
            x = x + widths[i] + 8
        end

        function Dialog:SetContent(t) body.Text = t end
        function Dialog:Close()
            tw(cardScale, {Scale = 0.94}, 0.12)
            tw(overlay, {BackgroundTransparency = 1}, 0.14)
            for _, d in ipairs(card:GetDescendants()) do
                if d:IsA("TextLabel") then tw(d, {TextTransparency = 1}, 0.12) end
                if d:IsA("Frame") or d:IsA("TextButton") then tw(d, {BackgroundTransparency = 1}, 0.12) end
            end
            task.delay(0.16, function() overlay:Destroy() end)
        end
        task.defer(function()
            tw(cardScale, {Scale = 1}, 0.22, Enum.EasingStyle.Back)
            tw(overlay, {BackgroundTransparency = 0.55}, 0.2)
        end)
        return Dialog
    end

    --=========================== CONFIG / PRESETS =======================
    local HS = game:GetService("HttpService")
    local function encode()
        local ok, s = pcall(function() return HS:JSONEncode(Window.Flags) end)
        return ok and s or nil
    end
    local configFile = cfg.ConfigFile or "UglyHub_Config.json"

    function Window:ExportString()
        local s = encode()
        if not s then return "" end
        pcall(function() setclipboard(s) end)
        return s
    end
    local function applyLoadedFlags(data)
        Window._loadingConfig = true
        local ordered = {}
        for flag, value in pairs(data) do
            if flag ~= "StrikePortESPOn" then
                table.insert(ordered, {flag = flag, value = value})
            end
        end
        if data["StrikePortESPOn"] ~= nil then
            table.insert(ordered, {flag = "StrikePortESPOn", value = data["StrikePortESPOn"]})
        end
        for _, item in ipairs(ordered) do
            if setters[item.flag] then pcall(setters[item.flag], item.value) end
        end
        Window._loadingConfig = false
    end
    function Window:ImportString(s)
        local ok, data = pcall(function() return HS:JSONDecode(s) end)
        if not ok or type(data) ~= "table" then return false end
        applyLoadedFlags(data)
        if Window._scheduleAutosave then Window._scheduleAutosave() end
        Window:Notify({Title = "Imported", Content = "settings applied from string", Icon = "code", Duration = 2})
        return true
    end
    function Window:SaveConfig(filename)
        filename = filename or configFile
        if not writefile then return false end
        local s = encode()
        if not s then return false end
        local ok = pcall(function() writefile(filename, s) end)
        return ok
    end
    function Window:LoadConfig(filename)
        filename = filename or configFile
        if not (isfile and readfile) then return false end
        local ok, data = pcall(function()
            if not isfile(filename) then return nil end
            return HS:JSONDecode(readfile(filename))
        end)
        if not ok or type(data) ~= "table" then return false end
        Window._lastLoaded = data
        applyLoadedFlags(data)
        return true
    end
    function Window:SavePreset(name, notify)
        name = tostring(name or "preset"):gsub("[^%w_%-]", "")
        if name == "" then return false end
        local ok = Window:SaveConfig("UglyHub_" .. name .. ".json")
        if ok and notify then
            Window:Notify({Title = "Preset saved", Content = name, Icon = "flag", Duration = 2})
        end
        return ok
    end
    function Window:LoadPreset(name)
        name = tostring(name or "preset"):gsub("[^%w_%-]", "")
        local ok = Window:LoadConfig("UglyHub_" .. name .. ".json")
        if ok then
            Window:Notify({Title = "Preset loaded", Content = name, Icon = "layers", Duration = 2})
        end
        return ok
    end
    function Window:ListPresets()
        local out = {}
        if not (listfiles and isfile) then return out end
        pcall(function()
            for _, f in ipairs(listfiles()) do
                local name = tostring(f):match("UglyHub_(.-)%.json$")
                if name and name ~= "Config" then table.insert(out, name) end
            end
        end)
        return out
    end

    local autosaveTimer
    if cfg.AutoSave and writefile then
        Window._scheduleAutosave = function()
            if autosaveTimer then pcall(task.cancel, autosaveTimer) end
            autosaveTimer = task.delay(1.2, function()
                autosaveTimer = nil
                if not Window.Unloaded then pcall(function() Window:SaveConfig() end) end
            end)
        end
    end

    function Window:Reset()
        Window:ResetAll()
    end

    function Window:Notify(c)
        c = c or {}
        c.Theme = c.Theme or T
        return Azura:Notify(c)
    end
    function Window:Toast(title, content, duration)
        return Window:Notify({Title = title, Content = content, Duration = duration or 3, Icon = "bolt"})
    end

    --============================= KEY SHORTCUTS ========================
    on(UIS.InputBegan, function(input, gpe)
        if gpe then return end
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        local k = input.KeyCode
        if k.Name == Window.MenuKey then
            Window:Toggle()
        elseif k == Enum.KeyCode.Escape then
            closeContext()
        elseif k == Enum.KeyCode.S and UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
            local ok = Window:SaveConfig()
            Window:Notify({Title = ok and "Config saved" or "Save failed", Content = configFile, Duration = 2, Icon = "gear"})
        end
    end)

    --============================== WINDOW LOOP =========================
    local frameCount, fpsClock, fpsValue, sparkIdx = 0, os.clock(), 0, 0
    local sparkData = {}
    for i = 1, 24 do sparkData[i] = 40 end
    local pulseClock = 0

    on(RUN.RenderStepped, function()
        frameCount = frameCount + 1
        local now = os.clock()
        if now - fpsClock >= 0.5 then
            fpsValue = math.clamp(math.floor(frameCount / (now - fpsClock) + 0.5), 0, 999)
            fpsLbl.Text = "FPS " .. tostring(fpsValue)
            fpsClock, frameCount = now, 0
            if not perf then
                table.remove(sparkData, 1)
                table.insert(sparkData, fpsValue)
                for i, b in ipairs(sparkBars) do
                    local v = math.clamp(sparkData[i] / 120, 0.08, 1)
                    b.Size = UDim2.new(0, 3, 0, math.max(2, math.floor(12 * v)))
                    b.Position = UDim2.fromOffset((i - 1) * 5, 12 - math.max(2, math.floor(12 * v)))
                    b.BackgroundTransparency = 0.75 - 0.5 * v
                end
            end
        end
        if now - pulseClock >= 0.05 then
            pulseClock = now
            local s = (math.sin(now * 3) + 1) / 2
            local col = lerpColor(T.ACCENT_DEEP, T.ACCENT, s)
            for _, h in ipairs(resizeHandles) do
                if h.Parent then h.BackgroundColor3 = col end
            end
            if searchBox:IsFocused() then
                searchGlow.BackgroundTransparency = 1 - (0.5 + 0.4 * math.sin(now * 4))
            end
            if Window.CurrentTab and Window.CurrentTab._scrollUpdate then Window.CurrentTab._scrollUpdate() end
        end
        if now - (Window._clockAt or 0) >= 1 then
            Window._clockAt = now
            if clockChipLbl then clockChipLbl.Text = os.date("%H:%M") end
        end
    end)

    --=============================== ANCHORS ============================
    local tabsIndex = {}

    R(function(T2)
        local dim = T2.ALPHA
        main.BackgroundColor3 = T2.BG
        main.BackgroundTransparency = dim
        mainStroke.Color = T2.ACCENT_DIM
        header.BackgroundColor3 = T2.GRADIENT_TOP
        header.BackgroundTransparency = dim
        headerGrad.Color = ColorSequence.new(T2.GRADIENT_TOP, T2.PANEL)
        searchHolder.BackgroundColor3 = T2.SURFACE
        searchHolder.BackgroundTransparency = dim
        searchStroke.Color = T2.BORDER
        setIconColor(searchGlyph, T2.TEXT_MUTED)
        searchBox.TextColor3 = T2.TEXT_PRI
        searchBox.PlaceholderColor3 = T2.TEXT_MUTED
        searchCount.TextColor3 = T2.TEXT_MUTED
        setIconColor(clearGlyph, T2.TEXT_MUTED)
        searchGlow.BackgroundColor3 = T2.ACCENT
        subLbl.TextColor3 = T2.TEXT_MUTED
        sidebar.BackgroundColor3 = T2.SURFACE
        sidebar.BackgroundTransparency = dim
        sidebarStroke.Color = T2.BORDER
        fpsChip.BackgroundColor3 = T2.CARD
        fpsChip.BackgroundTransparency = dim
        fpsLbl.TextColor3 = T2.ACCENT
        pingLbl.TextColor3 = T2.TEXT_MUTED
        pingValue.TextColor3 = T2.TEXT_MUTED
        for _, b in ipairs(sparkBars) do b.BackgroundColor3 = T2.ACCENT end
        keyChipLbl.TextColor3 = T2.TEXT_MUTED
        clockChipLbl.TextColor3 = T2.TEXT_MUTED
        setIconColor(closeGlyph, T2.TEXT_SEC)
        setIconColor(maxGlyph, T2.TEXT_SEC)
        setIconColor(minGlyph, T2.TEXT_SEC)
        glow.BackgroundColor3 = T2.ACCENT_DIM
        if perf then for _, h in ipairs(resizeHandles) do h.BackgroundColor3 = T2.ACCENT_DEEP end end
    end)

    task.defer(function()
        syncHandles()
        tw(glow, {BackgroundTransparency = 0.93}, 0.5)
        tw(shadow, {BackgroundTransparency = 0.55}, 0.5)
    end)
    task.spawn(function()
        while not perf and scr.Parent do
            tw(sheen, {Position = UDim2.new(0, width + 40, 0, 0)}, 2.6, Enum.EasingStyle.Sine)
            task.wait(2.6)
            sheen.Position = UDim2.new(0, -90, 0, 0)
            task.wait(4.5)
        end
    end)
    task.spawn(function()
        while not perf and scr.Parent do
            local text = "--"
            pcall(function()
                local p = PLR:GetNetworkPing()
                if type(p) == "number" and p > 0 then text = tostring(math.floor(p * 1000 + 0.5)) .. "ms" end
            end)
            if pingValue.Parent then pingValue.Text = text end
            task.wait(2)
        end
    end)

    --================================= SEARCH ===========================
    local noResults = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, 40), BackgroundTransparency = 1,
        Text = "", TextColor3 = T.TEXT_MUTED, TextSize = 11, Font = Enum.Font.Gotham,
        TextWrapped = true, Visible = false, ZIndex = 15,
    }, pageHolder)

    local function refreshSearch(q)
        q = tostring(q or "")
        local matches = 0
        local empty = (q == "")
        for _, e in ipairs(entries) do
            local hit = empty or (fuzzy(e.search, string.lower(q)))
            e.row.Visible = hit
            if hit then matches = matches + 1 end
        end
        for _, t in ipairs(Window.Tabs) do t:_refreshSearch() end
        searchCount.Visible = not empty
        searchClear.Visible = not empty
        searchCount.Text = tostring(matches)
        noResults.Visible = (not empty) and matches == 0
        if not empty and matches == 0 then
            noResults.Text = 'no settings match "' .. q .. '"'
        end
        if not empty then
            for _, t in ipairs(Window.Tabs) do
                if t._visibleCount > 0 then
                    t:Select()
                    break
                end
            end
        end
    end

    on(searchBox:GetPropertyChangedSignal("Text"), function() refreshSearch(searchBox.Text) end)
    on(searchBox.Focused, function()
        tw(searchHolder, {BackgroundColor3 = T.PANEL, Size = UDim2.new(1, -10, 0, 34)}, 0.12)
        tw(searchStroke, {Transparency = 0, Color = T.ACCENT}, 0.18)
        setIconColor(searchGlyph, T.ACCENT)
    end)
    on(searchBox.FocusLost, function()
        tw(searchStroke, {Transparency = 0.6, Color = T.BORDER}, 0.18)
        searchGlow.BackgroundTransparency = 1
        if searchBox.Text == "" then
            tw(searchHolder, {BackgroundColor3 = T.SURFACE, Size = UDim2.new(1, -10, 0, 30)}, 0.12)
            setIconColor(searchGlyph, T.TEXT_MUTED)
        end
    end)
    on(searchClear.MouseButton1Click, function()
        searchBox.Text = ""
        searchBox:ReleaseFocus()
    end)

    --================================= TAB ==============================
    function Window:Tab(cfg2)
        cfg2 = cfg2 or {}
        local tabTitle = cfg2.Title or "Tab"

        local container = new("Frame", {
            Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = T.CARD,
            BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 4,
        }, tabHolder)
        corner(container, 6)

        local indicator = new("Frame", {
            Size = UDim2.new(0, 3, 0, 20), Position = UDim2.new(0, 0, 0.5, -10),
            BackgroundColor3 = T.ACCENT, BorderSizePixel = 0, Visible = false, ZIndex = 6,
        }, container)
        corner(indicator, 2)

        local iconHolder
        local labelX = 14
        if cfg2.Icon then
            iconHolder = makeIcon(container, cfg2.Icon, 12, T.TEXT_MUTED)
            iconHolder.Position = UDim2.new(0, 16, 0.5, 0)
            labelX = 28
        end

        local labelHolder = new("Frame", {
            Size = UDim2.new(1, -labelX - 12, 1, 0), Position = UDim2.new(0, labelX, 0, 0),
            BackgroundTransparency = 1, ZIndex = 5,
        }, container)
        local holder, chars = animatedLabel(labelHolder, tabTitle, 7, 20, 11, Enum.Font.GothamBold, T, 0.5)
        holder.Position = UDim2.new(0, 0, 0.5, -10)
        staticize(chars, T.TEXT_SEC)

        local badge = new("Frame", {
            Size = UDim2.new(0, 18, 0, 14), Position = UDim2.new(1, -26, 0.5, 5),
            BackgroundColor3 = T.ACCENT, BorderSizePixel = 0, Visible = false, ZIndex = 6,
        }, container)
        corner(badge, 4)
        local badgeLbl = new("TextLabel", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", TextColor3 = T.WHITE,
            TextSize = 9, Font = Enum.Font.GothamBold, ZIndex = 7,
        }, badge)

        local btn = new("TextButton", {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "",
            AutoButtonColor = false, ZIndex = 8,
        }, container)

        local page = new("ScrollingFrame", {
            Name = tabTitle .. "_Page", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
            BorderSizePixel = 0, ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y,
            CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            Visible = false, ZIndex = 3,
        }, pageHolder)
        vlist(page, 10)
        pad(page, 2, 10, 16, 0)
        local _, scrollUpdate, scrollRepaint = attachScrollbar(page, T, track)

        local Tab = {}
        Tab.Button = btn
        Tab.Container = container
        Tab.Content = page
        Tab.Title = tabTitle
        Tab.Sections = {}
        Tab.Icon = cfg2.Icon
        Tab._indicator = indicator
        Tab._chars = chars
        Tab._animHolder = holder
        Tab._entries = {}
        Tab._visibleCount = 0
        Tab._scrollUpdate = scrollUpdate
        Tab._scrollRepaint = scrollRepaint

        function Tab:_refreshSearch()
            local visible = 0
            for _, e in ipairs(Tab._entries) do
                if e.row.Visible then visible = visible + 1 end
            end
            Tab._visibleCount = visible
            for _, s in ipairs(Tab.Sections) do s:_refreshSearch() end
        end

        function Tab:Frozen(state)
            for _, e in ipairs(animEntries) do
                if e.holder == holder then
                    e.frozen = state and true or false
                    if state then staticize(chars, T.TEXT_SEC) end
                    return
                end
            end
        end

        function Tab:Select()
            for _, t in ipairs(Window.Tabs) do
                if t ~= Tab then
                    t.Content.Visible = false
                    t._indicator.Visible = false
                    t.Container.BackgroundColor3 = T.CARD
                    t.Container.BackgroundTransparency = T.ALPHA
                    t:Frozen(true)
                    if t.IconHolder then setIconColor(t.IconHolder, T.TEXT_MUTED) end
                end
            end
            page.Visible = true
            indicator.Visible = true
            container.BackgroundColor3 = T.CARD_HOVER
            if iconHolder then setIconColor(iconHolder, T.ACCENT) end
            Tab:Frozen(false)
            Window.CurrentTab = Tab
            if not perf then
                page.Position = UDim2.fromOffset(14, 0)
                tw(page, {Position = UDim2.fromOffset(0, 0)}, 0.22, Enum.EasingStyle.Quart)
            else
                page.Position = UDim2.fromOffset(0, 0)
            end
        end

        function Tab:Badge(text)
            if text == nil or text == "" then
                badge.Visible = false
            else
                badge.Visible = true
                badgeLbl.Text = tostring(text)
                badge.Size = UDim2.new(0, math.max(18, #tostring(text) * 6 + 12), 0, 14)
                badge.Position = UDim2.new(1, -(math.max(18, #tostring(text) * 6 + 12) + 8), 0.5, -7)
            end
        end

        function Tab:SetTitle(t)
            Tab.Title = t
            for i = 1, #chars do
                local ch = t:sub(i, i)
                chars[i].Text = (ch ~= "" and ch) or " "
            end
        end

        on(btn.MouseEnter, function()
            if Window.CurrentTab ~= Tab then
                tw(container, {BackgroundColor3 = T.CARD_HOVER}, 0.12)
                if iconHolder then setIconColor(iconHolder, T.TEXT_PRI) end
            end
        end)
        on(btn.MouseLeave, function()
            if Window.CurrentTab ~= Tab then
                tw(container, {BackgroundColor3 = T.CARD, BackgroundTransparency = T.ALPHA}, 0.14)
                if iconHolder then setIconColor(iconHolder, T.TEXT_MUTED) end
            end
        end)
        on(btn.MouseButton1Click, function() Tab:Select() end)
        attachTip(container, cfg2.Tip, tooltip)

        Tab.IconHolder = iconHolder
        for _, e in ipairs(animEntries) do
            if e.holder == holder then e.frozen = true end
        end
        table.insert(Window.Tabs, Tab)
        tabsIndex[tabTitle] = Tab

        R(function(T2)
            container.BackgroundColor3 = (Window.CurrentTab == Tab) and T2.CARD_HOVER or T2.CARD
            container.BackgroundTransparency = T2.ALPHA
            indicator.BackgroundColor3 = T2.ACCENT
            badge.BackgroundColor3 = T2.ACCENT
            badgeLbl.TextColor3 = T2.WHITE
            if Window.CurrentTab ~= Tab then staticize(chars, T2.TEXT_SEC) end
        end)
        R(scrollRepaint)

        --============================ SECTION ==========================
        function Tab:Section(cfg3)
            cfg3 = cfg3 or {}
            local secTitle = cfg3.Title or "Section"
            local grouped = (cfg3.Grouped ~= false)
            local opened = cfg3.Opened
            if opened == nil then opened = true end

            local Section = {}
            Section.Tab = Tab
            Section.Title = secTitle
            Section.Grouped = grouped
            Section.Opened = opened
            Section.Rows = {}
            Section.Visible = true

            local body, header, chev, card
            local headH = (tostring(secTitle) == "") and 8 or 28
            if grouped then
                card = new("Frame", {
                    Size = UDim2.new(1, 0, 0, headH), BackgroundColor3 = Color3.fromRGB(15, 17, 23),
                    BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 3,
                }, page)
                corner(card, 14)
                local cs = stroke(card, Color3.fromRGB(255, 255, 255), 1, 0.78)
                Section.Frame = card

                header = new("TextButton", {
                    Size = UDim2.new(1, 0, 0, headH), BackgroundColor3 = T.CARD,
                    BackgroundTransparency = 1, BorderSizePixel = 0, Text = "",
                    AutoButtonColor = false, ZIndex = 5,
                }, card)
                local tick = new("Frame", {
                    Size = UDim2.fromOffset(2, 13), Position = UDim2.new(0, 11, 0.5, 0),
                    AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = T.ACCENT, BorderSizePixel = 0, ZIndex = 6,
                }, header)
                corner(tick, 2)
                local spacedSecTitle = string.upper(secTitle):gsub("(.)", "%1 "):gsub("%s+$", "")
                new("TextLabel", {
                    Size = UDim2.new(1, -40, 1, 0), Position = UDim2.new(0, 14, 0, 4), BackgroundTransparency = 1,
                    Text = spacedSecTitle, TextColor3 = Color3.fromRGB(172, 180, 196), TextSize = 11, Font = Enum.Font.GothamBold,
                    TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6,
                }, header)
                chev = makeChevron(header, 10, T.TEXT_MUTED)
                chev.Position = UDim2.new(1, -16, 0.5, 0)
                if not opened then chev.Rotation = -90 end
                tick.Visible=false
                chev.Visible=cfg3.Collapsible==true
                if headH < 28 then
                    chev.Visible = false
                    tick.Visible = false
                    for _, d in ipairs(header:GetChildren()) do
                        if d:IsA("TextLabel") then d.Visible = false end
                    end
                end

                body = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 0), Position = UDim2.new(0, 0, 0, headH), BackgroundTransparency = 1,
                    Visible = opened, ZIndex = 4,
                }, card)
                vlist(body, 2)
                pad(body, 0, 0, 6, 0)
                local count = 0
                local function sizeCard()
                    local contentHeight, visibleRows = 0, 0
                    for _, child in ipairs(body:GetChildren()) do
                        if child:IsA("GuiObject") and child.Visible then
                            contentHeight = contentHeight + child.Size.Y.Offset
                            visibleRows = visibleRows + 1
                        end
                    end
                    contentHeight = contentHeight + math.max(0, visibleRows - 1) * 2 + 6
                    body.Size = UDim2.new(1, 0, 0, contentHeight)
                    card.Size = UDim2.new(1, 0, 0, opened and (headH + contentHeight) or headH)
                end
                on(body.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), sizeCard)
                Section._sizeCard = sizeCard
                Section._makeRow = function(h)
                    count = count + 1
                    local slot = new("Frame", {
                        Size = UDim2.new(1, 0, 0, h), BackgroundTransparency = 1, ZIndex = 4,
                    }, body)
                    local r = new("Frame", {
                        Size = UDim2.new(1, 0, 0, h), Position = UDim2.new(0, 0, 0, 0),
                        BackgroundColor3 = T.CARD, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 4,
                    }, slot)
                    on(slot:GetPropertyChangedSignal("Visible"), sizeCard)
                    on(slot:GetPropertyChangedSignal("Size"), sizeCard)
                    task.defer(sizeCard)
                    return r, slot
                end
                on(header.MouseButton1Click, function()
                    if not cfg3.Collapsible then return end
                    opened = not opened
                    Section.Opened = opened
                    body.Visible = opened
                    tw(chev, {Rotation = opened and 0 or -90}, 0.16, Enum.EasingStyle.Quart)
                    sizeCard()
                end)
                R(function(T2)
                    card.BackgroundColor3 = T2.LIGHT and T2.CARD or Color3.fromRGB(15, 17, 23)
                    card.BackgroundTransparency = T2.ALPHA
                    cs.Color = T2.LIGHT and T2.BORDER or Color3.fromRGB(255, 255, 255)
                    cs.Transparency = T2.LIGHT and 0.3 or 0.78
                    tick.BackgroundColor3 = T2.ACCENT
                    setIconColor(chev, T2.TEXT_MUTED)
                end)
            else
                local wrap = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1, ZIndex = 4,
                }, page)
                vlist(wrap, 5)
                Section.Frame = wrap

                local labelRow = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, ZIndex = 4,
                }, wrap)
                new("Frame", {
                    Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 13), BackgroundColor3 = T.BORDER,
                    BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 4,
                }, labelRow)
                local secLbl = new("TextLabel", {
                    Size = UDim2.new(1, -20, 0, 14), Position = UDim2.new(0, 2, 0, 3), BackgroundTransparency = 1,
                    Text = string.upper(secTitle), TextColor3 = T.ACCENT, TextSize = 9,
                    Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5,
                }, labelRow)
                if cfg3.Icon then
                    local ic = makeIcon(labelRow, cfg3.Icon, 10, T.ACCENT)
                    ic.Position = UDim2.new(0, 8, 0, 10)
                    secLbl.Position = UDim2.new(0, 18, 0, 3)
                end
                Section._labelRow = labelRow

                body = wrap
                Section._makeRow = function(h)
                    local r = new("Frame", {
                        Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = T.CARD,
                        BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 4,
                    }, body)
                    corner(r, 6)
                    local rs = stroke(r, T.BORDER, 0.5, 0.5)
                    R(function(T2)
                        r.BackgroundColor3 = T2.CARD
                        r.BackgroundTransparency = T2.ALPHA
                        rs.Color = T2.BORDER
                    end)
                    return r, r
                end
                R(function(T2)
                    secLbl.TextColor3 = T2.ACCENT
                end)
            end

            Section.Body = body

            function Section:_refreshSearch()
                local searching = searchBox.Text ~= ""
                local visible = 0
                for _, entry in ipairs(Section.Rows) do
                    if entry.row.Visible then visible = visible + 1 end
                end
                Section._visibleCount = visible
                if not grouped then
                    Section._labelRow.Visible = (not searching) or visible > 0
                    Section.Body.Visible = visible > 0
                else
                    Section.Frame.Visible = visible > 0
                end
            end

            function Section:Open()
                if not grouped then return end
                opened = true
                Section.Opened = true
                body.Visible = true
                tw(chev, {Rotation = 0}, 0.16)
                Section._sizeCard()
            end
            function Section:Collapse()
                if not grouped then return end
                opened = false
                Section.Opened = false
                body.Visible = false
                tw(chev, {Rotation = -90}, 0.16)
                Section._sizeCard()
            end
            function Section:SetOpen(v)
                if v then self:Open() else self:Collapse() end
            end
            function Section:SetTitle(t)
                Section.Title = t
                if grouped then
                    for _, d in ipairs(header:GetChildren()) do
                        if d:IsA("TextLabel") then d.Text = t end
                    end
                else
                    for _, d in ipairs(Section._labelRow:GetChildren()) do
                        if d:IsA("TextLabel") then d.Text = string.upper(t) end
                    end
                end
            end

            -- row factory: layout + search registry + right click menu
            local function buildRow(height, title, meta)
                local r, slot = Section._makeRow(height)
                local entry = {
                    row = slot, target = r, title = title, section = Section, tab = Tab,
                    search = string.lower(tostring(title or "") .. " " .. tostring(meta and meta.extra or "")
                        .. " " .. tostring(meta and meta.flag or "")),
                }
                if meta then
                    for k, v in pairs(meta) do entry[k] = v end
                end
                table.insert(entries, entry)
                table.insert(Tab._entries, entry)
                table.insert(Section.Rows, entry)
                if not grouped then
                    hover(r, {BackgroundColor3 = T.CARD_HOVER}, {BackgroundColor3 = T.CARD})
                end
                attachTip(slot, meta and meta.tip, tooltip)
                if entry.reset or entry.flag or entry.get then
                    on(slot.InputBegan, function(input)
                        if input.UserInputType == Enum.UserInputType.MouseButton2 then
                            local m = UIS:GetMouseLocation()
                            openContext(entry, m.X, m.Y)
                        end
                    end)
                end
                return r, entry
            end
            Section._buildRow = buildRow

            local function rowLabel(r, text, y, x, rightReserve)
                local leftX = x or 12
                return new("TextLabel", {
                    Size = rightReserve and UDim2.new(1, -(leftX + rightReserve), 0, 18) or UDim2.new(0, 0, 0, 18),
                    AutomaticSize = rightReserve and Enum.AutomaticSize.None or Enum.AutomaticSize.X,
                    Position = UDim2.new(0, leftX, 0, y), BackgroundTransparency = 1, Text = text,
                    TextColor3 = Color3.fromRGB(241, 245, 249), TextSize = 13, Font = Enum.Font.GothamMedium,
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6,
                    SizeConstraint = Enum.SizeConstraint.RelativeXY,
                }, r)
            end

            local function rowDesc(r, text, y, x)
                local d = new("TextLabel", {
                    Size = UDim2.new(1, -78, 0, 14), Position = UDim2.new(0, x or 12, 0, y),
                    BackgroundTransparency = 1, Text = text, TextColor3 = T.TEXT_MUTED, TextSize = 11,
                    Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6,
                }, r)
                R(function(T2) d.TextColor3 = T2.TEXT_MUTED end)
                return d
            end

            local function iconSlot(r, icon, y)
                if not icon then return 12 end
                local ic = makeIcon(r, icon, 13, T.TEXT_MUTED)
                ic.Position = UDim2.new(0, 18, 0, (y or 11) + 8)
                R(function(T2) setIconColor(ic, T2.TEXT_MUTED) end)
                return 32
            end

            local function reg(entry, setter, getter, resetter, default)
                entry.set = setter
                entry.get = getter
                entry.reset = resetter
                entry.default = default
                Window:_registerElement(entry)
                return entry
            end

            --========================== TOGGLE ==========================
            function Section:Toggle(cfg4)
                cfg4 = cfg4 or {}
                local desc = cfg4.Desc or ""
                local state = cfg4.Default and true or false
                local cb = cfg4.Callback or function() end
                local h = desc ~= "" and 46 or 36

                local r, entry = buildRow(h, cfg4.Title or "Toggle", {flag = cfg4.Flag, extra = desc})
                local x = iconSlot(r, cfg4.Icon, desc ~= "" and 6 or 9)
                local lbl = rowLabel(r, cfg4.Title or "Toggle", desc ~= "" and 6 or 9, x, 62)
                if desc ~= "" then rowDesc(r, desc, 25, x) end

                local halo = new("Frame", {
                    Size = UDim2.fromOffset(46, 28), Position = UDim2.new(1, -55, 0.5, -14),
                    BackgroundColor3 = T.ACCENT, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5,
                }, r)
                corner(halo, 14)

                local track = new("TextButton", {
                    Size = UDim2.new(0, 40, 0, 22), Position = UDim2.new(1, -52, 0.5, -11),
                    BackgroundColor3 = state and T.ACCENT or Color3.fromRGB(38, 42, 52), BorderSizePixel = 0, Text = "",
                    AutoButtonColor = false, ZIndex = 6,
                }, r)
                corner(track, 11)
                local trackStroke = stroke(track, Color3.fromRGB(255, 255, 255), 1, state and 1 or 0.78)
                local knob = new("Frame", {
                    Size = UDim2.new(0, 16, 0, 16), BackgroundColor3 = Color3.fromRGB(165, 173, 189), BorderSizePixel = 0, ZIndex = 7,
                    Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
                }, track)
                corner(knob, 999)

                local Toggle = {}
                local function paint(instant)
                    local on = state
                    knob.BackgroundColor3 = on and T.BG or Color3.fromRGB(165, 173, 189)
                    track.BackgroundColor3 = on and T.ACCENT or Color3.fromRGB(38, 42, 52)
                    trackStroke.Transparency = on and 1 or 0.78
                    if perf or instant then
                        knob.Position = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
                        halo.BackgroundTransparency = on and 0.74 or 1
                    else
                        tw(knob, {Position = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)}, 0.18, Enum.EasingStyle.Back)
                        halo.BackgroundTransparency = on and 0.74 or 1
                    end
                end
                local function set(v, silent, instant)
                    state = v and true or false
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = state end
                    if Window._scheduleAutosave and not silent then Window._scheduleAutosave() end
                    paint(instant)
                    if not silent then pcall(cb, state) end
                end
                entry.set = function(v) set(v) end
                entry.get = function() return state end
                entry.reset = function(silent) set(cfg4.Default and true or false, silent, true) end
                entry.default = state
                reg(entry, entry.set, entry.get, entry.reset)
                function Toggle:Set(v) set(v) end
                function Toggle:Get() return state end
                function Toggle:SetValue(v) set(v, true, true) end
                function Toggle:Reset() entry.reset() end
                Toggle.Row = r
                on(track.MouseButton1Click, function() set(not state) end)
                R(function(T2)
                    track.BackgroundColor3 = state and T2.ACCENT or Color3.fromRGB(38, 42, 52)
                    halo.BackgroundColor3 = T2.ACCENT
                    knob.BackgroundColor3 = state and T2.BG or Color3.fromRGB(165, 173, 189)
                    trackStroke.Transparency = state and 1 or 0.78
                end)
                set(state, true, true)
                return Toggle
            end

            --========================== SLIDER ==========================
            function Section:Slider(cfg4)
                cfg4 = cfg4 or {}
                local min = (cfg4.Value and cfg4.Value.Min) or cfg4.Min or 0
                local max = (cfg4.Value and cfg4.Value.Max) or cfg4.Max or 100
                local value = (cfg4.Value and cfg4.Value.Default) or cfg4.Default or min
                local step = cfg4.Step or 1
                local suffix = cfg4.Suffix or ""
                local cb = cfg4.Callback or function() end

                local r, entry = buildRow(52, cfg4.Title or "Slider", {flag = cfg4.Flag, extra = tostring(min) .. " " .. tostring(max)})
                local x = iconSlot(r, cfg4.Icon, 7)
                local lbl = rowLabel(r, (cfg4.Title or "Slider") .. ": " .. tostring(value) .. suffix, 7, x, 62)
                local percent = new("TextLabel", {
                    Size = UDim2.new(0, 48, 0, 14), Position = UDim2.new(1, -58, 0, 9), BackgroundTransparency = 1,
                    Text = "", TextColor3 = T.TEXT_SEC, TextSize = 11, Font = Enum.Font.GothamBold,
                    TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6,
                }, r)

                local track = new("Frame", {
                    Size = UDim2.new(1, -24, 0, 6), Position = UDim2.new(0, 12, 0, 34),
                    BackgroundColor3 = T.PANEL, BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 6,
                }, r)
                corner(track, 3)
                local fill = new("Frame", {
                    Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = T.ACCENT, BorderSizePixel = 0, ZIndex = 7,
                }, track)
                corner(fill, 3)
                local thumb = new("Frame", {
                    Size = UDim2.fromOffset(13, 13), AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    BackgroundColor3 = T.WHITE, BorderSizePixel = 0, ZIndex = 9,
                }, track)
                corner(thumb, 7)

                -- tick marks
                if step > 0 and (max - min) / step <= 24 and (max - min) / step > 1 then
                    local n = math.floor((max - min) / step)
                    for i = 0, n do
                        local t = new("Frame", {
                            Size = UDim2.fromOffset(1, 4), Position = UDim2.new((i * step) / (max - min), 0, 0.5, -2),
                            BackgroundColor3 = T.BORDER, BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 5,
                        }, track)
                        R(function(T2) t.BackgroundColor3 = T2.BORDER end)
                    end
                end

                local hit = new("TextButton", {
                    Size = UDim2.new(1, -24, 0, 26), Position = UDim2.new(0, 12, 0, 23),
                    BackgroundTransparency = 1, Text = "", ZIndex = 10,
                }, r)

                local Slider = {}
                local sliding = false

                local function fmt(v)
                    if step % 1 ~= 0 then return string.format("%.2f", v) end
                    return tostring(math.floor(v + 0.5))
                end
                local function paint()
                    local rel = (max - min == 0) and 0 or math.clamp((value - min) / (max - min), 0, 1)
                    fill.Size = UDim2.new(rel, 0, 1, 0)
                    thumb.Position = UDim2.new(rel, 0, 0.5, 0)
                    lbl.Text = (cfg4.Title or "Slider") .. ": " .. fmt(value) .. suffix
                    percent.Text = tostring(math.floor(rel * 100 + 0.5)) .. "%"
                end
                local function set(v, silent)
                    v = math.clamp(tonumber(v) or min, min, max)
                    if step > 0 then
                        v = math.floor((v - min) / step + 0.5) * step + min
                        v = math.clamp(v, min, max)
                    end
                    value = v
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = v end
                    if Window._scheduleAutosave and not silent then Window._scheduleAutosave() end
                    paint()
                    if not silent then pcall(cb, v) end
                end
                local function fromX(px)
                    local rel = math.clamp((px - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
                    set(min + (max - min) * rel)
                end

                on(hit.InputBegan, function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 then
                        sliding = true
                        fromX(input.Position.X)
                        tw(thumb, {Size = UDim2.fromOffset(16, 16)}, 0.1)
                    end
                end)
                on(UIS.InputChanged, function(input)
                    if sliding and input.UserInputType == Enum.UserInputType.MouseMovement then fromX(input.Position.X) end
                end)
                on(UIS.InputEnded, function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 and sliding then
                        sliding = false
                        paint()
                        tw(thumb, {Size = UDim2.fromOffset(13, 13)}, 0.12)
                    end
                end)

                entry.set = function(v) set(v) end
                entry.get = function() return value end
                entry.reset = function(silent) set((cfg4.Value and cfg4.Value.Default) or cfg4.Default or min, silent) end
                reg(entry, entry.set, entry.get, entry.reset)
                function Slider:Set(v) set(v) end
                function Slider:Get() return value end
                function Slider:SetValue(v) set(v, true) end
                function Slider:Reset() entry.reset() end
                Slider.Row = r
                R(function(T2)
                    track.BackgroundColor3 = T2.PANEL
                    fill.BackgroundColor3 = T2.ACCENT
                    thumb.BackgroundColor3 = T2.WHITE
                    percent.TextColor3 = T2.TEXT_SEC
                end)
                set(value, true)
                return Slider
            end

            --======================== DROPDOWN ==========================
            function Section:Dropdown(cfg4)
                cfg4 = cfg4 or {}
                local options = cfg4.Values or cfg4.Options or {"Option 1", "Option 2"}
                local multi = cfg4.Multi and true or false
                local selected
                if multi then
                    selected = cfg4.Default or cfg4.Value or {}
                    if type(selected) ~= "table" then selected = {selected} end
                else
                    selected = cfg4.Default or cfg4.Value or options[1]
                end
                local cb = cfg4.Callback or function() end
                local maxVisible = math.min(#options, 8)
                local listH = maxVisible * 28 + 4
                local scrolls = #options > maxVisible

                local r, entry = buildRow(36, cfg4.Title or "Dropdown", {flag = cfg4.Flag, extra = table.concat(options, " ")})
                on(r:GetPropertyChangedSignal("Size"), function()
                    if r.Parent and r.Parent:IsA("Frame") and r.Parent ~= body then
                        r.Parent.Size = r.Size
                        if Section.Grouped then Section._sizeCard() end
                    end
                end)
                local x = iconSlot(r, cfg4.Icon, 9)
                rowLabel(r, cfg4.Title or "Dropdown", 9, x, 132)
                local selectBox = new("Frame", {
                    Size = UDim2.fromOffset(112, 26), Position = UDim2.new(1, -124, 0, 5),
                    BackgroundColor3 = Color3.fromRGB(10, 12, 16), BorderSizePixel = 0, ZIndex = 6,
                }, r)
                corner(selectBox, 6)
                local selectStroke = stroke(selectBox, Color3.fromRGB(255, 255, 255), 1, 0.74)
                local valueLbl = new("TextLabel", {
                    Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(9, 0),
                    BackgroundTransparency = 1,
                    Text = "", TextColor3 = Color3.fromRGB(241, 245, 249), TextSize = 12, Font = Enum.Font.GothamMedium,
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
                }, selectBox)
                local chev = makeChevron(selectBox, 9, Color3.fromRGB(241, 245, 249))
                chev.Position = UDim2.new(1, -12, 0.5, 0)

                local holder = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = T.CARD, BackgroundTransparency = 1,
                    BorderSizePixel = 0, ZIndex = 7, ClipsDescendants = true,
                }, r)
                corner(holder, 5)
                hover(holder, {BackgroundTransparency = 1}, {BackgroundTransparency = 1})

                local head = new("TextButton", {
                    Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, Text = "",
                    AutoButtonColor = false, ZIndex = 9,
                }, holder)

                local listWrap = new("Frame", {
                    Size = UDim2.new(1, -24, 0, listH - 2), Position = UDim2.new(0, 12, 0, 37),
                    BackgroundColor3 = Color3.fromRGB(10, 11, 15), BorderSizePixel = 0,
                    Visible = false, ClipsDescendants = true, ZIndex = 8,
                }, holder)
                corner(listWrap, 8)
                local listWrapStroke = stroke(listWrap, Color3.fromRGB(255, 255, 255), 1, 0.80)
                R(function(T2) listWrap.BackgroundColor3 = T2.LIGHT and T2.PANEL or Color3.fromRGB(10, 11, 15); listWrapStroke.Color = T2.LIGHT and T2.BORDER or Color3.fromRGB(255, 255, 255) end)

                local listParent = listWrap
                if scrolls then
                    listParent = new("ScrollingFrame", {
                        Size = UDim2.fromScale(1, 1), Position = UDim2.fromOffset(0, 0),
                        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
                        ScrollBarImageColor3 = T.ACCENT, CanvasSize = UDim2.new(0, 0, 0, #options * 28),
                        ScrollingDirection = Enum.ScrollingDirection.Y, ClipsDescendants = true, ZIndex = 8,
                    }, listWrap)
                    R(function(T2) listParent.ScrollBarImageColor3 = T2.ACCENT end)
                end

                local open = false
                local opts = {}

                local function text()
                    if multi then
                        valueLbl.Text = (#selected == 0) and "None" or table.concat(selected, ", ")
                        valueLbl.TextColor3 = (#selected == 0) and T.TEXT_MUTED or Color3.fromRGB(241, 245, 249)
                    else
                        valueLbl.Text = tostring(selected)
                        valueLbl.TextColor3 = Color3.fromRGB(241, 245, 249)
                    end
                end
                local function picked(v)
                    if multi then
                        for _, s in ipairs(selected) do
                            if s == v then return true end
                        end
                        return false
                    end
                    return selected == v
                end
                local function refresh()
                    for _, o in ipairs(opts) do
                        local on = picked(o.value)
                        o.lbl.TextColor3 = on and T.ACCENT or T.TEXT_SEC
                        o.check.Visible = on
                        o.row.BackgroundColor3 = on and T.ACCENT_FADE or Color3.fromRGB(10, 11, 15)
                    end
                end
                local function sizeRows(h)
                    holder.Size = UDim2.new(1, 0, 0, h)
                    r.Size = UDim2.new(1, 0, 0, h)
                    if Section.Grouped then Section._sizeCard() end
                end
                local function expand()
                    open = true
                    listWrap.Visible = true
                    tw(chev, {Rotation = 180}, 0.16, Enum.EasingStyle.Quart)
                    sizeRows(38 + listH)
                end
                local function close()
                    open = false
                    listWrap.Visible = false
                    tw(chev, {Rotation = 0}, 0.16, Enum.EasingStyle.Quart)
                    sizeRows(36)
                end

                for i, opt in ipairs(options) do
                    local row = new("TextButton", {
                        Size = UDim2.new(1, 0, 0, 28),
                        Position = UDim2.fromOffset(0, (i - 1) * 28),
                        BackgroundColor3 = Color3.fromRGB(10, 11, 15), BackgroundTransparency = 0, Text = "",
                        AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 8,
                    }, listParent)
                    local lbl = new("TextLabel", {
                        Size = UDim2.new(1, -36, 1, 0), Position = UDim2.new(0, 11, 0, 0), BackgroundTransparency = 1,
                        Text = tostring(opt), TextColor3 = T.TEXT_SEC, TextSize = 12, Font = Enum.Font.GothamMedium,
                        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 9,
                    }, row)
                    local check = makeGlyph("check", row, 9, T.ACCENT)
                    check.Position = UDim2.new(1, -14, 0.5, 0)
                    check.Visible = false
                    table.insert(opts, {row = row, lbl = lbl, check = check, value = opt})
                    hover(row, {BackgroundColor3 = T.CARD_HOVER}, {BackgroundColor3 = T.PANEL})
                    on(row.MouseButton1Click, function()
                        if multi then
                            local idx
                            for i2, s in ipairs(selected) do
                                if s == opt then idx = i2 end
                            end
                            if idx then table.remove(selected, idx) else table.insert(selected, opt) end
                        else
                            selected = opt
                            close()
                        end
                        text()
                        refresh()
                        if cfg4.Flag then Window.Flags[cfg4.Flag] = selected end
                        if Window._scheduleAutosave then Window._scheduleAutosave() end
                        pcall(cb, selected)
                    end)
                    R(function(T2)
                        row.BackgroundColor3 = picked(opt) and T2.ACCENT_FADE or Color3.fromRGB(10, 11, 15)
                        row.BackgroundTransparency = T2.ALPHA
                        lbl.TextColor3 = picked(opt) and T2.ACCENT or T2.TEXT_SEC
                        setIconColor(check, T2.ACCENT)
                    end)
                end
                refresh()
                text()
                if cfg4.Flag then Window.Flags[cfg4.Flag] = selected end

                on(head.MouseButton1Click, function()
                    if open then close() else expand() end
                    if open and scrolls then listParent.CanvasPosition = Vector2.new(0, 0) end
                end)

                local Dropdown = {}
                local function apply(v)
                    selected = v
                    if multi then
                        if type(v) ~= "table" then selected = {v} end
                    elseif type(v) == "table" then
                        selected = v[1]
                    end
                    text()
                    refresh()
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = selected end
                end
                entry.set = function(v) apply(v); pcall(cb, selected) end
                entry.get = function() return selected end
                entry.reset = function() apply(cfg4.Default or cfg4.Value or (multi and {} or options[1])) end
                reg(entry, entry.set, entry.get, entry.reset)
                function Dropdown:Set(v) entry.set(v) end
                function Dropdown:Get() return selected end
                function Dropdown:SetValue(v) apply(v) end
                function Dropdown:Reset() entry.reset() end
                function Dropdown:Open()
                    if not open then expand() end
                end
                function Dropdown:Close() close() end
                function Dropdown:IsOpen() return open end
                Dropdown.Row = r
                R(function(T2)
                    holder.BackgroundColor3 = T2.CARD
                    holder.BackgroundTransparency = 1
                    valueLbl.TextColor3 = (multi and #selected == 0) and T2.TEXT_MUTED or Color3.fromRGB(229, 231, 235)
                    setIconColor(chev, Color3.fromRGB(229, 231, 235))
                    selectStroke.Color = Color3.fromRGB(255, 255, 255)
                end)
                return Dropdown
            end

            --========================= BUTTON ===========================
            function Section:Button(cfg4)
                cfg4 = cfg4 or {}
                local filled = cfg4.Filled and true or false
                local cb = cfg4.Callback or function() end

                local r, entry = buildRow(38, cfg4.Title or "Button", {extra = cfg4.Desc})
                local btnHalo = filled and new("Frame", {
                    Size = UDim2.new(1, -18, 0, 34), Position = UDim2.new(0, 9, 0, 2),
                    BackgroundColor3 = T.ACCENT, BackgroundTransparency = 0.78, BorderSizePixel = 0, ZIndex = 5,
                }, r) or nil
                if btnHalo then corner(btnHalo, 9) end
                local b = new("TextButton", {
                    Size = UDim2.new(1, -24, 0, 28), Position = UDim2.new(0, 12, 0, 5),
                    BackgroundColor3 = filled and T.ACCENT or Color3.fromRGB(22, 25, 32), BackgroundTransparency = 0,
                    BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 6,
                }, r)
                corner(b, 8)
                local bs = filled and nil or stroke(b, Color3.fromRGB(255, 255, 255), 1, 0.72)
                local label = new("TextLabel", {
                    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = cfg4.Title or "Button",
                    TextColor3 = filled and T.BG or Color3.fromRGB(241, 245, 249), TextSize = 13, Font = Enum.Font.GothamBold, ZIndex = 7,
                }, b)
                if cfg4.Desc then
                    label.Size = UDim2.new(1, 0, 0, 14)
                    label.Position = UDim2.new(0, 0, 0, -6)
                    new("TextLabel", {
                        Size = UDim2.new(1, 0, 0, 10), Position = UDim2.new(0, 0, 0, 22), BackgroundTransparency = 1,
                        Text = cfg4.Desc, TextColor3 = filled and T.WHITE or T.TEXT_MUTED, TextSize = 9,
                        Font = Enum.Font.Gotham, ZIndex = 7,
                    }, b)
                end
                if cfg4.Icon then
                    local ic = makeIcon(b, cfg4.Icon, 11, filled and T.WHITE or T.TEXT_SEC)
                    ic.Position = UDim2.new(0.5, -#(cfg4.Title or "Button") * 3.1 - 11, 0.5, cfg4.Desc and -6 or 0)
                end

                local rippleHolder = new("Frame", {
                    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 6,
                }, b)
                corner(rippleHolder, 6)

                local function ripple()
                    if perf then return end
                    local m = UIS:GetMouseLocation()
                    local ap = b.AbsolutePosition
                    local rp = new("Frame", {
                        Size = UDim2.fromOffset(6, 6),
                        Position = UDim2.fromOffset(m.X - ap.X, m.Y - ap.Y),
                        AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = filled and T.WHITE or T.ACCENT,
                        BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = 6,
                    }, rippleHolder)
                    corner(rp, 999)
                    tw(rp, {Size = UDim2.fromOffset(190, 190), BackgroundTransparency = 1}, 0.45, Enum.EasingStyle.Quart)
                    task.delay(0.47, function() rp:Destroy() end)
                end

                hover(b,
                    {BackgroundColor3 = filled and T.ACCENT_GLOW or Color3.fromRGB(28, 31, 38)},
                    {BackgroundColor3 = filled and T.ACCENT or Color3.fromRGB(20, 22, 27)})
                on(b.MouseButton1Click, function()
                    ripple()
                    pcall(cb)
                end)

                entry.get = function() return label.Text end
                entry.set = function(v) label.Text = tostring(v) end
                Window:_registerElement(entry)

                local Button = {}
                Button.Button = b
                Button.Row = r
                function Button:SetText(t) label.Text = t end
                function Button:GetText() return label.Text end
                function Button:SetEnabled(on)
                    b.Active = on and true or false
                    label.TextTransparency = on and 0 or 0.5
                end
                function Button:Click() pcall(cb) end
                R(function(T2)
                    b.BackgroundColor3 = filled and T2.ACCENT or Color3.fromRGB(20, 22, 27)
                    b.BackgroundTransparency = 0
                    label.TextColor3 = filled and T2.BG or Color3.fromRGB(229, 231, 235)
                    if btnHalo then btnHalo.BackgroundColor3 = T2.ACCENT end
                    if bs then bs.Color = Color3.fromRGB(255, 255, 255) end
                end)
                return Button
            end

            --====================== INPUT / TEXTBOX =====================
            local function makeInput(cfg4, height, boxY, boxH, alias)
                cfg4 = cfg4 or {}
                local cb = cfg4.Callback or function() end
                local r, entry = buildRow(height, cfg4.Title or "Input", {flag = cfg4.Flag, extra = cfg4.Placeholder})
                local x = iconSlot(r, cfg4.Icon, 7)
                rowLabel(r, cfg4.Title or "Input", 7, x)

                local box = new("TextBox", {
                    Size = UDim2.new(1, -24, 0, boxH), Position = UDim2.new(0, 12, 0, boxY),
                    BackgroundColor3 = T.PANEL, BackgroundTransparency = T.ALPHA, Text = cfg4.Value or "",
                    PlaceholderText = cfg4.Placeholder or "Type...", PlaceholderColor3 = T.TEXT_MUTED,
                    TextColor3 = T.TEXT_PRI, TextSize = 10, Font = Enum.Font.Gotham,
                    TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false,
                    BorderSizePixel = 0, ZIndex = 6,
                }, r)
                corner(box, 5)
                local bs = stroke(box, T.BORDER, 1, 0.5)
                pad(box, 0, 24, 0, 8)

                local clearBtn = new("TextButton", {
                    Size = UDim2.fromOffset(14, 14), Position = UDim2.new(1, -30, 0, boxY + (boxH - 14) / 2),
                    BackgroundTransparency = 1, Text = "", Visible = false, AutoButtonColor = false, ZIndex = 7,
                }, r)
                local cg = makeGlyph("cross", clearBtn, 7, T.TEXT_MUTED)
                cg.Position = UDim2.fromScale(0.5, 0.5)
                local function syncClear()
                    clearBtn.Visible = box.Text ~= "" and box.Text ~= (cfg4.Value or "")
                end
                on(box:GetPropertyChangedSignal("Text"), syncClear)
                on(clearBtn.MouseButton1Click, function()
                    box.Text = ""
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = "" end
                    if Window._scheduleAutosave then Window._scheduleAutosave() end
                end)

                on(box.Focused, function()
                    bs.Color = T.ACCENT
                    bs.Transparency = 0.1
                end)
                on(box.FocusLost, function(enter)
                    bs.Color = T.BORDER
                    bs.Transparency = 0.5
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = box.Text end
                    if Window._scheduleAutosave then Window._scheduleAutosave() end
                    if enter then pcall(cb, box.Text) end
                end)

                local Input = {}
                local function set(t, silent)
                    box.Text = tostring(t or "")
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = box.Text end
                    syncClear()
                    if not silent then pcall(cb, box.Text) end
                end
                entry.set = function(t) set(t) end
                entry.get = function() return box.Text end
                entry.reset = function(silent) set(cfg4.Value or "", silent) end
                reg(entry, entry.set, entry.get, entry.reset, cfg4.Value)
                function Input:Set(t) set(t) end
                function Input:Get() return box.Text end
                function Input:SetValue(t) set(t, true) end
                function Input:Reset() entry.reset() end
                function Input:Focus() box:CaptureFocus() end
                Input.Box = box
                Input.Row = r
                syncClear()
                R(function(T2)
                    box.BackgroundColor3 = T2.PANEL
                    box.BackgroundTransparency = T2.ALPHA
                    box.TextColor3 = T2.TEXT_PRI
                    box.PlaceholderColor3 = T2.TEXT_MUTED
                    bs.Color = T2.BORDER
                    setIconColor(cg, T2.TEXT_MUTED)
                end)
                return Input
            end

            function Section:Input(cfg4) return makeInput(cfg4, 56, 25, 24) end
            function Section:Textbox(cfg4) return makeInput(cfg4, 56, 25, 24) end

            --======================== KEYBIND ===========================
            function Section:Keybind(cfg4)
                cfg4 = cfg4 or {}
                local key = cfg4.Value or cfg4.Default or "F"
                local mode = cfg4.Mode or (cfg4.Pressed and "Hold" or "Toggle")
                local cb = cfg4.Callback or function() end
                local onPressed = cfg4.Pressed or function() end
                local onReleased = cfg4.Released or function() end

                local r, entry = buildRow(36, cfg4.Title or "Keybind", {flag = cfg4.Flag, extra = mode})
                local x = iconSlot(r, cfg4.Icon, 9)
                rowLabel(r, cfg4.Title or "Keybind", 9, x, 104)

                local b = new("TextButton", {
                    Size = UDim2.new(0, 82, 0, 26), Position = UDim2.new(1, -94, 0.5, -13),
                    BackgroundColor3 = Color3.fromRGB(16, 18, 24), BackgroundTransparency = 0, Text = tostring(key),
                    TextColor3 = Color3.fromRGB(241, 245, 249), TextSize = 12, Font = Enum.Font.Code,
                    AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 6,
                }, r)
                corner(b, 6)
                local bs = stroke(b, Color3.fromRGB(255, 255, 255), 1, 0.72)

                local listening, holdConn, releaseConn = false, nil, nil
                local held = false

                local function paint()
                    local active = listening or held
                    b.BackgroundColor3 = listening and T.CARD_HOVER or (held and T.ACCENT_FADE or T.PANEL)
                    b.TextColor3 = active and T.ACCENT or T.TEXT_SEC
                    bs.Color = active and T.ACCENT or T.BORDER
                    bs.Transparency = active and 0.1 or 0.5
                end
                local function stopListen()
                    listening = false
                    if holdConn then holdConn:Disconnect() ; holdConn = nil end
                    b.Text = tostring(key)
                    paint()
                end
                local function commit(k)
                    key = k
                    b.Text = tostring(key)
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = key end
                    if Window._scheduleAutosave then Window._scheduleAutosave() end
                    pcall(cb, key)
                end

                on(b.MouseButton1Click, function()
                    if listening then stopListen() return end
                    listening = true
                    b.Text = "..."
                    paint()
                    holdConn = UIS.InputBegan:Connect(function(input, gpe)
                        if gpe then return end
                        local isKey = input.UserInputType == Enum.UserInputType.Keyboard
                        local isMouse = input.UserInputType == Enum.UserInputType.MouseButton
                        if not (isKey or isMouse) then return end
                        if input.KeyCode == Enum.KeyCode.Escape then
                            stopListen()
                        elseif input.KeyCode == Enum.KeyCode.Backspace then
                            commit("None")
                            stopListen()
                        else
                            commit(input.KeyCode.Name)
                            stopListen()
                        end
                    end)
                    track(holdConn)
                end)

                if mode == "Hold" then
                    releaseConn = UIS.InputEnded:Connect(function(input)
                        if not input.KeyCode then return end
                        if input.KeyCode.Name == tostring(key) and held then
                            held = false
                            paint()
                            pcall(onReleased)
                        end
                    end)
                    track(releaseConn)
                end

                local triggerConn = UIS.InputBegan:Connect(function(input, gpe)
                    if gpe or listening or tostring(key) == "None" then return end
                    if not input.KeyCode or input.KeyCode.Name ~= tostring(key) then return end
                    if mode == "Hold" then
                        if not held then
                            held = true
                            paint()
                            pcall(onPressed)
                        end
                    else
                        held = true
                        paint()
                        pcall(onPressed)
                        task.delay(0.14, function()
                            held = false
                            paint()
                        end)
                    end
                end)
                track(triggerConn)

                local Keybind = {}
                local function set(k, silent)
                    key = k
                    b.Text = tostring(key)
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = key end
                    if not silent then pcall(cb, key) end
                    paint()
                end
                entry.set = function(k) set(k) end
                entry.get = function() return key end
                entry.reset = function(silent) set(cfg4.Default or cfg4.Value or "F", silent) end
                reg(entry, entry.set, entry.get, entry.reset, key)
                function Keybind:Set(k) set(k) end
                function Keybind:Get() return key end
                function Keybind:SetValue(k) set(k, true) end
                function Keybind:Reset() entry.reset() end
                function Keybind:IsListening() return listening end
                Keybind.Row = r
                R(function(T2)
                    bs.Color = (listening or held) and T2.ACCENT or T2.BORDER
                    b.TextColor3 = (listening or held) and T2.ACCENT or T2.TEXT_SEC
                end)
                paint()
                return Keybind
            end

            --======================= COLORPICKER ========================
            function Section:Colorpicker(cfg4)
                cfg4 = cfg4 or {}
                local color = cfg4.Default or T.ACCENT
                local cb = cfg4.Callback or function() end
                local presets = cfg4.Colors or {
                    Color3.fromRGB(255, 60, 60),  Color3.fromRGB(255, 130, 60), Color3.fromRGB(250, 205, 70),
                    Color3.fromRGB(150, 230, 90), Color3.fromRGB(60, 210, 140), Color3.fromRGB(50, 205, 220),
                    Color3.fromRGB(70, 140, 255), Color3.fromRGB(126, 96, 255), Color3.fromRGB(190, 100, 255),
                    Color3.fromRGB(245, 100, 190),Color3.fromRGB(255, 255, 255), Color3.fromRGB(140, 146, 165),
                }
                local openH = 178

                local r, entry = buildRow(36, cfg4.Title or "Color", {flag = cfg4.Flag, extra = "hex rgb"})
                local x = iconSlot(r, cfg4.Icon, 9)
                rowLabel(r, cfg4.Title or "Color", 9, x, 132)
                local hexLbl = new("TextLabel", {
                    Size = UDim2.new(0, 60, 0, 14), Position = UDim2.new(1, -66, 0, 11),
                    AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1,
                    Text = hex(color), TextColor3 = T.TEXT_SEC, TextSize = 11, Font = Enum.Font.GothamBold,
                    TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6,
                }, r)
                local swatch = new("TextButton", {
                    Size = UDim2.new(0, 46, 0, 20), Position = UDim2.new(1, -58, 0.5, -10),
                    BackgroundColor3 = color, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 6,
                }, r)
                corner(swatch, 6)
                local ss = stroke(swatch, T.WHITE, 1, 0.65)

                local panel = new("Frame", {
                    Size = UDim2.new(1, -24, 0, openH), Position = UDim2.new(0, 12, 0, 38),
                    BackgroundTransparency = 1, Visible = false, ZIndex = 6,
                }, r)

                local sv = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = color, BorderSizePixel = 0, ZIndex = 7,
                }, panel)
                corner(sv, 5)
                local svWhite = new("Frame", {
                    Size = UDim2.fromScale(1, 1), BackgroundColor3 = T.WHITE, BorderSizePixel = 0, ZIndex = 8,
                }, sv)
                corner(svWhite, 5)
                local svWhiteGrad = grad(svWhite, T.WHITE, T.WHITE, 0)
                svWhiteGrad.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1),
                })
                local svBlack = new("Frame", {
                    Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(0, 0, 0), BorderSizePixel = 0, ZIndex = 9,
                }, sv)
                corner(svBlack, 5)
                local svBlackGrad = grad(svBlack, Color3.fromRGB(0, 0, 0), Color3.fromRGB(0, 0, 0), 90)
                svBlackGrad.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0),
                })
                local svHit = new("TextButton", {
                    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 11,
                }, sv)
                local svCursor = new("Frame", {
                    Size = UDim2.fromOffset(11, 11), AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 12,
                }, sv)
                corner(svCursor, 6)
                stroke(svCursor, T.WHITE, 1.6, 0)

                local hueBar = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 0, 64),
                    BackgroundColor3 = T.WHITE, BorderSizePixel = 0, ZIndex = 7,
                }, panel)
                corner(hueBar, 6)
                local hueGrad = new("UIGradient", {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
                        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
                        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
                    }),
                }, hueBar)
                local hueHit = new("TextButton", {
                    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 11,
                }, hueBar)
                local hueCursor = new("Frame", {
                    Size = UDim2.fromOffset(5, 16), AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = T.WHITE,
                    BorderSizePixel = 0, ZIndex = 12,
                }, hueBar)
                corner(hueCursor, 2)
                stroke(hueCursor, T.BORDER, 1, 0.2)

                local hexBox = new("TextBox", {
                    Size = UDim2.fromOffset(88, 22), Position = UDim2.new(0, 0, 0, 84),
                    BackgroundColor3 = T.PANEL, BackgroundTransparency = T.ALPHA, Text = hex(color),
                    TextColor3 = T.TEXT_PRI, TextSize = 10, Font = Enum.Font.GothamBold, ClearTextOnFocus = false,
                    BorderSizePixel = 0, ZIndex = 7,
                }, panel)
                corner(hexBox, 5)
                local hbs = stroke(hexBox, T.BORDER, 1, 0.5)

                local grid = new("Frame", {
                    Size = UDim2.new(1, -100, 0, 48), Position = UDim2.new(0, 100, 0, 84),
                    BackgroundTransparency = 1, ZIndex = 7,
                }, panel)
                new("UIGridLayout", {
                    CellSize = UDim2.new(0.1666, -4, 0, 20), CellPadding = UDim2.fromOffset(4, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }, grid)

                local chips = {}
                local h, s, v = Color3.toHSV(color)
                local function paint()
                    sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                    svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
                    hueCursor.Position = UDim2.new(h, 0, 0.5, 0)
                    swatch.BackgroundColor3 = color
                    hexLbl.Text = hex(color)
                    hexBox.Text = hex(color)
                    for _, c in ipairs(chips) do
                        local on = (math.abs(c.color.R - color.R) < 0.01 and math.abs(c.color.G - color.G) < 0.01
                                    and math.abs(c.color.B - color.B) < 0.01)
                        c.s.Transparency = on and 0 or 0.7
                        c.s.Color = on and T.WHITE or T.BORDER
                    end
                end
                local function commit(newColor, silent)
                    color = newColor
                    h, s, v = Color3.toHSV(color)
                    if cfg4.Flag then
                        Window.Flags[cfg4.Flag] = {R = color.R, G = color.G, B = color.B}
                    end
                    if Window._scheduleAutosave and not silent then Window._scheduleAutosave() end
                    paint()
                    if not silent then pcall(cb, color) end
                end

                for i, c in ipairs(presets) do
                    local chip = new("TextButton", {
                        Name = "Swatch", BackgroundColor3 = c, BorderSizePixel = 0, Text = "",
                        AutoButtonColor = false, LayoutOrder = i, ZIndex = 8,
                    }, grid)
                    corner(chip, 4)
                    local cs = stroke(chip, T.BORDER, 1, 0.7)
                    table.insert(chips, {color = c, s = cs})
                    on(chip.MouseButton1Click, function() commit(c) end)
                end

                local function svFromPoint(px, py)
                    local ap, as = sv.AbsolutePosition, sv.AbsoluteSize
                    local ns = math.clamp((px - ap.X) / math.max(1, as.X), 0, 1)
                    local nv = 1 - math.clamp((py - ap.Y) / math.max(1, as.Y), 0, 1)
                    commit(Color3.fromHSV(h, ns, nv))
                end
                local svDrag = false
                on(svHit.InputBegan, function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 then
                        svDrag = true
                        svFromPoint(input.Position.X, input.Position.Y)
                    end
                end)
                local hueDrag = false
                local function hueFromPoint(px)
                    local ap, as = hueBar.AbsolutePosition, hueBar.AbsoluteSize
                    commit(Color3.fromHSV(math.clamp((px - ap.X) / math.max(1, as.X), 0, 1), s, v))
                end
                on(hueHit.InputBegan, function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 then
                        hueDrag = true
                        hueFromPoint(input.Position.X)
                    end
                end)
                on(UIS.InputChanged, function(input)
                    if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
                    if svDrag then svFromPoint(input.Position.X, input.Position.Y) end
                    if hueDrag then hueFromPoint(input.Position.X) end
                end)
                on(UIS.InputEnded, function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 then
                        svDrag, hueDrag = false, false
                    end
                end)
                on(hexBox.FocusLost, function()
                    local c = fromHex(hexBox.Text)
                    if c then commit(c) else hexBox.Text = hex(color) end
                end)

                local open = false
                local function sizeOpen(state)
                    open = state
                    panel.Visible = state
                    local newH = state and (42 + openH + 8) or 36
                    if perf then
                        r.Size = UDim2.new(1, 0, 0, newH)
                    else
                        tw(r, {Size = UDim2.new(1, 0, 0, newH)}, 0.2, Enum.EasingStyle.Quart)
                    end
                    if Section.Grouped then Section._sizeCard() end
                end
                on(swatch.MouseButton1Click, function() sizeOpen(not open) end)

                local Colorpicker = {}
                local function set(c, silent)
                    if type(c) == "table" then c = Color3.fromRGB((c.R or 0) * 255, (c.G or 0) * 255, (c.B or 0) * 255) end
                    commit(c, silent)
                end
                entry.set = function(c) set(c) end
                entry.get = function() return color end
                entry.reset = function(silent) set(cfg4.Default or T.ACCENT, silent) end
                reg(entry, entry.set, entry.get, entry.reset)
                function Colorpicker:Set(c) set(c) end
                function Colorpicker:Get() return color end
                function Colorpicker:SetValue(c) set(c, true) end
                function Colorpicker:Reset() entry.reset() end
                function Colorpicker:GetHex() return hex(color) end
                function Colorpicker:Open() sizeOpen(true) end
                function Colorpicker:Close() sizeOpen(false) end
                Colorpicker.Row = r
                R(function(T2)
                    ss.Color = T2.WHITE
                    hexLbl.TextColor3 = T2.TEXT_MUTED
                    hexBox.BackgroundColor3 = T2.PANEL
                    hexBox.BackgroundTransparency = T2.ALPHA
                    hexBox.TextColor3 = T2.TEXT_PRI
                    hbs.Color = T2.BORDER
                    hueCursor.BackgroundColor3 = T2.WHITE
                    for _, c in ipairs(chips) do
                        if c.s.Transparency > 0.4 then c.s.Color = T2.BORDER end
                    end
                end)
                paint()
                if cfg4.Flag then
                    Window.Flags[cfg4.Flag] = {R = color.R, G = color.G, B = color.B}
                end
                return Colorpicker
            end

            --========================= SEGMENT ==========================
            function Section:Segment(cfg4)
                cfg4 = cfg4 or {}
                local values = cfg4.Values or cfg4.Options or {"On", "Off"}
                local index = 1
                if cfg4.Default then
                    for i, v in ipairs(values) do
                        if v == cfg4.Default then index = i end
                    end
                end
                local cb = cfg4.Callback or function() end

                local r, entry = buildRow(38, cfg4.Title or "Segment", {flag = cfg4.Flag, extra = table.concat(values, " ")})
                local x = iconSlot(r, cfg4.Icon)
                rowLabel(r, cfg4.Title or "Segment", 11, x)

                local cellW = math.min(64, math.floor((132 - (#values - 1) * 2) / #values))
                local cw = cellW * #values + (#values - 1) * 2
                local control = new("Frame", {
                    Size = UDim2.fromOffset(cw, 26), Position = UDim2.new(1, -(cw + 12), 0.5, -13),
                    BackgroundColor3 = T.PANEL, BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 6,
                }, r)
                corner(control, 6)
                local indicator = new("Frame", {
                    Size = UDim2.fromOffset(cellW, 22), Position = UDim2.fromOffset(index == 1 and 2 or (2 + (index - 1) * (cellW + 2)), 2),
                    BackgroundColor3 = T.ACCENT, BorderSizePixel = 0, ZIndex = 7,
                }, control)
                corner(indicator, 5)
                local grad1 = grad(indicator, T.ACCENT, T.ACCENT_GLOW, 0)

                local cells = {}
                for i, v in ipairs(values) do
                    local cell = new("TextButton", {
                        Size = UDim2.fromOffset(cellW, 26), Position = UDim2.fromOffset(2 + (i - 1) * (cellW + 2), 0),
                        BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 9,
                    }, control)
                    local lbl = new("TextLabel", {
                        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = tostring(v),
                        TextColor3 = T.TEXT_SEC, TextSize = 10, Font = Enum.Font.GothamBold, ZIndex = 10,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }, cell)
                    table.insert(cells, {lbl = lbl, value = v, index = i})
                    on(cell.MouseButton1Click, function()
                        index = i
                        for _, c in ipairs(cells) do
                            c.lbl.TextColor3 = (c.index == index) and T.WHITE or T.TEXT_SEC
                        end
                        if perf then
                            indicator.Position = UDim2.fromOffset(2 + (index - 1) * (cellW + 2), 2)
                        else
                            tw(indicator, {Position = UDim2.fromOffset(2 + (index - 1) * (cellW + 2), 2)}, 0.18, Enum.EasingStyle.Quart)
                        end
                        if cfg4.Flag then Window.Flags[cfg4.Flag] = values[index] end
                        if Window._scheduleAutosave then Window._scheduleAutosave() end
                        pcall(cb, values[index])
                    end)
                end
                for _, c in ipairs(cells) do
                    c.lbl.TextColor3 = (c.index == index) and T.WHITE or T.TEXT_SEC
                end

                local Segment = {}
                local function set(v, silent)
                    for i, val in ipairs(values) do
                        if val == v or i == v then index = i end
                    end
                    indicator.Position = UDim2.fromOffset(2 + (index - 1) * (cellW + 2), 2)
                    for _, c in ipairs(cells) do
                        c.lbl.TextColor3 = (c.index == index) and T.WHITE or T.TEXT_SEC
                    end
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = values[index] end
                    if not silent then pcall(cb, values[index]) end
                end
                entry.set = function(v) set(v) end
                entry.get = function() return values[index] end
                entry.reset = function(silent) set(cfg4.Default or values[1], silent) end
                reg(entry, entry.set, entry.get, entry.reset)
                function Segment:Set(v) set(v) end
                function Segment:Get() return values[index] end
                function Segment:SetValue(v) set(v, true) end
                function Segment:Reset() entry.reset() end
                function Segment:GetIndex() return index end
                Segment.Row = r
                R(function(T2)
                    control.BackgroundColor3 = T2.PANEL
                    control.BackgroundTransparency = T2.ALPHA
                    indicator.BackgroundColor3 = T2.ACCENT
                    grad1.Color = ColorSequence.new(T2.ACCENT, T2.ACCENT_GLOW)
                    for _, c in ipairs(cells) do
                        c.lbl.TextColor3 = (c.index == index) and T2.WHITE or T2.TEXT_SEC
                    end
                end)
                return Segment
            end

            --========================= STEPPER ==========================
            function Section:Stepper(cfg4)
                cfg4 = cfg4 or {}
                local min = cfg4.Min or 0
                local max = cfg4.Max or 100
                local step = cfg4.Step or 1
                local decimals = cfg4.Decimals
                local function fmt(v)
                    if decimals then return string.format("%." .. tostring(decimals) .. "f", v) end
                    return tostring(v)
                end
                local value = math.clamp(cfg4.Default or min, min, max)
                local cb = cfg4.Callback or function() end

                local r, entry = buildRow(38, cfg4.Title or "Number", {flag = cfg4.Flag, extra = "number"})
                local x = iconSlot(r, cfg4.Icon, 10)
                rowLabel(r, cfg4.Title or "Number", 10, x, 144)

                local function mkBtn(glyph, xOff)
                    local b = new("TextButton", {
                        Size = UDim2.fromOffset(28, 26), Position = UDim2.new(1, xOff, 0.5, 0),
                        AnchorPoint = Vector2.new(1, 0.5),
                        BackgroundColor3 = Color3.fromRGB(20, 23, 30), BackgroundTransparency = 0, Text = "",
                        AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 6,
                    }, r)
                    corner(b, 6)
                    local st = stroke(b, Color3.fromRGB(255, 255, 255), 1, 0.74)
                    local sym = (glyph == "minus") and "-" or "+"
                    new("TextLabel", {
                        Size = UDim2.fromScale(1, 1),
                        Position = UDim2.fromOffset(0, -1),
                        BackgroundTransparency = 1,
                        Text = sym,
                        TextColor3 = Color3.fromRGB(241, 245, 249),
                        TextSize = 18,
                        Font = Enum.Font.GothamBold,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        ZIndex = 7,
                    }, b)
                    hover(b, {BackgroundColor3 = Color3.fromRGB(30, 34, 44)}, {BackgroundColor3 = Color3.fromRGB(20, 23, 30)})
                    return b, st
                end
                local minus, ms = mkBtn("minus", -108)
                local plus, ps = mkBtn("plus", -12)
                local box = new("TextBox", {
                    Size = UDim2.fromOffset(54, 26), Position = UDim2.new(1, -46, 0.5, 0),
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = Color3.fromRGB(10, 12, 16), BackgroundTransparency = 0, Text = fmt(value),
                    TextColor3 = Color3.fromRGB(241, 245, 249), TextSize = 12, Font = Enum.Font.GothamBold,
                    ClearTextOnFocus = false, BorderSizePixel = 0, ZIndex = 6,
                }, r)
                corner(box, 6)
                local bs = stroke(box, Color3.fromRGB(255, 255, 255), 1, 0.74)

                local Stepper = {}
                local function set(v, silent)
                    v = math.clamp(tonumber(v) or min, min, max)
                    if step > 0 then v = math.floor((v - min) / step + 0.5) * step + min end
                    v = math.clamp(v, min, max)
                    if decimals then v = tonumber(string.format("%." .. tostring(decimals) .. "f", v)) or v end
                    value = v
                    box.Text = fmt(v)
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = v end
                    if Window._scheduleAutosave and not silent then Window._scheduleAutosave() end
                    if not silent then pcall(cb, v) end
                end
                on(minus.MouseButton1Click, function() set(value - step) end)
                on(plus.MouseButton1Click, function() set(value + step) end)
                on(box.FocusLost, function(enter)
                    local v = tonumber(box.Text)
                    if v then set(v) else box.Text = fmt(value) end
                end)
                entry.set = function(v) set(v) end
                entry.get = function() return value end
                entry.reset = function(silent) set(cfg4.Default or min, silent) end
                reg(entry, entry.set, entry.get, entry.reset)
                if cfg4.Flag then Window.Flags[cfg4.Flag] = value end
                function Stepper:Set(v) set(v) end
                function Stepper:Get() return value end
                function Stepper:SetValue(v) set(v, true) end
                function Stepper:Reset() entry.reset() end
                Stepper.Row = r
                R(function(T2)
                    box.BackgroundColor3 = T2.PANEL
                    box.BackgroundTransparency = T2.ALPHA
                    box.TextColor3 = T2.TEXT_PRI
                    bs.Color = T2.BORDER
                    ms.Color = T2.BORDER
                    ps.Color = T2.BORDER
                end)
                return Stepper
            end

            --======================== PROGRESS ==========================
            function Section:Progress(cfg4)
                cfg4 = cfg4 or {}
                local min = cfg4.Min or 0
                local max = cfg4.Max or 100
                local value = cfg4.Default or min
                local suffix = cfg4.Suffix or ""

                local r, entry = buildRow(36, cfg4.Title or "Progress", {extra = "bar"})
                local lbl = rowLabel(r, cfg4.Title or "Progress", 6, 12)
                local percent = new("TextLabel", {
                    Size = UDim2.new(0, 60, 0, 12), Position = UDim2.new(1, -72, 0, 7), BackgroundTransparency = 1,
                    Text = "", TextColor3 = T.TEXT_MUTED, TextSize = 9, Font = Enum.Font.GothamBold,
                    TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6,
                }, r)
                local track = new("Frame", {
                    Size = UDim2.new(1, -24, 0, 5), Position = UDim2.new(0, 12, 0, 24),
                    BackgroundColor3 = T.PANEL, BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 6,
                }, r)
                corner(track, 3)
                local fill = new("Frame", {
                    Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = T.ACCENT, BorderSizePixel = 0, ZIndex = 7,
                }, track)
                corner(fill, 3)
                local fg = grad(fill, T.ACCENT, T.ACCENT_GLOW, 0)

                local Progress = {}
                local function paint(instant)
                    local rel = (max - min == 0) and 0 or math.clamp((value - min) / (max - min), 0, 1)
                    local size = UDim2.new(rel, 0, 1, 0)
                    if perf or instant then
                        fill.Size = size
                    else
                        tw(fill, {Size = size}, 0.22, Enum.EasingStyle.Quart)
                    end
                    percent.Text = tostring(math.floor(rel * 100 + 0.5)) .. "%" .. suffix
                    lbl.Text = (cfg4.Title or "Progress") .. (cfg4.ShowValue and ("  " .. tostring(value)) or "")
                end
                function Progress:Set(v, inst)
                    value = math.clamp(tonumber(v) or 0, min, max)
                    paint(inst)
                    pcall(cfg4.Callback or function() end, value)
                end
                function Progress:Get() return value end
                function Progress:SetLabel(t) cfg4.Title = t; paint(true) end
                Progress.Row = r
                R(function(T2)
                    track.BackgroundColor3 = T2.PANEL
                    track.BackgroundTransparency = T2.ALPHA
                    fill.BackgroundColor3 = T2.ACCENT
                    fg.Color = ColorSequence.new(T2.ACCENT, T2.ACCENT_GLOW)
                    percent.TextColor3 = T2.TEXT_MUTED
                end)
                paint(true)
                return Progress
            end

            --==================== CHECKBOXES / RADIO ====================
            local function makeChooser(cfg4, single)
                cfg4 = cfg4 or {}
                local options = cfg4.Values or cfg4.Options or {"Option 1", "Option 2"}
                local cb = cfg4.Callback or function() end
                local selected
                if single then
                    selected = cfg4.Default or cfg4.Value or options[1]
                else
                    selected = cfg4.Default or cfg4.Value or {}
                    if type(selected) ~= "table" then selected = {selected} end
                end

                local headH = 22
                local rowH = #options * 24 + headH + 6
                local r, entry = buildRow(rowH, cfg4.Title or "Options", {flag = cfg4.Flag, extra = table.concat(options, " ")})
                rowLabel(r, cfg4.Title or "Options", 6, 12)

                local rows = {}
                local function isOn(v)
                    if single then return selected == v end
                    for _, s in ipairs(selected) do
                        if s == v then return true end
                    end
                    return false
                end
                local function refresh()
                    for _, o in ipairs(rows) do
                        local on = isOn(o.value)
                        o.box.BackgroundColor3 = on and T.ACCENT or T.PANEL
                        o.box.BackgroundTransparency = on and 0 or T.ALPHA
                        o.mark.Visible = on
                        setIconColor(o.mark, T.BG)
                        o.lbl.TextColor3 = on and T.TEXT_PRI or T.TEXT_SEC
                    end
                end
                local function set(v, silent)
                    if single then
                        selected = v
                    else
                        selected = v or {}
                        if type(selected) ~= "table" then selected = {selected} end
                    end
                    refresh()
                    if cfg4.Flag then Window.Flags[cfg4.Flag] = selected end
                    if Window._scheduleAutosave and not silent then Window._scheduleAutosave() end
                    if not silent then pcall(cb, selected) end
                end
                for i, opt in ipairs(options) do
                    local y = headH + (i - 1) * 24
                    local row = new("TextButton", {
                        Size = UDim2.new(1, -20, 0, 22), Position = UDim2.fromOffset(12, y),
                        BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 6,
                    }, r)
                    local box = new("Frame", {
                        Size = UDim2.fromOffset(14, 14), Position = UDim2.fromOffset(0, 4),
                        BackgroundColor3 = T.PANEL, BackgroundTransparency = T.ALPHA, BorderSizePixel = 0, ZIndex = 7,
                    }, row)
                    corner(box, single and 7 or 4)
                    local mark = makeGlyph("check", box, 8, T.WHITE)
                    mark.Position = UDim2.fromOffset(7, 7)
                    mark.Visible = false
                    local lbl = new("TextLabel", {
                        Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(22, 0), BackgroundTransparency = 1,
                        Text = tostring(opt), TextColor3 = T.TEXT_SEC, TextSize = 10, Font = Enum.Font.Gotham,
                        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7,
                    }, row)
                    table.insert(rows, {value = opt, box = box, mark = mark, lbl = lbl, row = row})
                    hover(row, {BackgroundTransparency = 0, BackgroundColor3 = T.CARD_HOVER}, {BackgroundTransparency = 1})
                    on(row.MouseButton1Click, function()
                        if single then
                            set(opt)
                        else
                            local idx
                            for i2, s in ipairs(selected) do
                                if s == opt then idx = i2 end
                            end
                            if idx then table.remove(selected, idx) else table.insert(selected, opt) end
                            refresh()
                            if cfg4.Flag then Window.Flags[cfg4.Flag] = selected end
                            if Window._scheduleAutosave then Window._scheduleAutosave() end
                            pcall(cb, selected)
                        end
                    end)
                end

                local Chooser = {}
                entry.set = function(v) set(v) end
                entry.get = function() return selected end
                entry.reset = function(silent) set(cfg4.Default or cfg4.Value or (single and options[1] or {}), silent) end
                reg(entry, entry.set, entry.get, entry.reset)
                function Chooser:Set(v) set(v) end
                function Chooser:Get() return selected end
                function Chooser:SetValue(v) set(v, true) end
                function Chooser:Reset() entry.reset() end
                function Chooser:IsOn(v) return isOn(v) end
                function Chooser:Toggle(v)
                    if single then
                        set(v)
                    else
                        local idx
                        for i, s in ipairs(selected) do
                            if s == v then idx = i end
                        end
                        if idx then table.remove(selected, idx) else table.insert(selected, v) end
                        refresh()
                    end
                end
                Chooser.Row = r
                R(function(T2)
                    for _, o in ipairs(rows) do
                        local on = isOn(o.value)
                        o.box.BackgroundColor3 = on and T2.ACCENT or T2.PANEL
                        o.box.BackgroundTransparency = on and 0 or T2.ALPHA
                        o.lbl.TextColor3 = on and T2.TEXT_PRI or T2.TEXT_SEC
                        setIconColor(o.mark, T2.BG)
                    end
                end)
                refresh()
                if cfg4.Flag then Window.Flags[cfg4.Flag] = selected end
                return Chooser
            end

            function Section:Checkboxes(cfg4) return makeChooser(cfg4, false) end
            function Section:Radio(cfg4) return makeChooser(cfg4, true) end

            --======================= CREDITS CARD =======================
            function Section:Credits(cfg4)
                cfg4 = cfg4 or {}
                local r = buildRow(148, cfg4.Title or "STRIKE RIVALS", {extra = "credits"})
                local avatar = new("ImageLabel", {
                    Name = "StrikeCreditsImage", Size = UDim2.fromOffset(80, 80),
                    Position = UDim2.fromOffset(12, 12), BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                    BorderSizePixel = 0, Image = cfg4.Image or "", ScaleType = Enum.ScaleType.Fit,
                    ZIndex = 6,
                }, r)
                corner(avatar, 12)
                stroke(avatar, Color3.fromRGB(255, 255, 255), 1, 0.5)
                local tag = new("TextLabel", {
                    Size = UDim2.new(1, -116, 0, 20), Position = UDim2.fromOffset(104, 22),
                    BackgroundTransparency = 1, Text = "CREDITS", TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 6,
                }, r)
                local title = new("TextLabel", {
                    Size = UDim2.new(1, -116, 0, 36), Position = UDim2.fromOffset(104, 46),
                    BackgroundTransparency = 1, Text = cfg4.Title or "STRIKE RIVALS",
                    TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBold, TextSize = 24,
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    ZIndex = 6,
                }, r)
                local discord = new("TextButton", {
                    Size = UDim2.new(1, -24, 0, 34), Position = UDim2.fromOffset(12, 104),
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0), BorderSizePixel = 0,
                    AutoButtonColor = true, Text = "Discord - P5kc4YGhPQ",
                    TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.GothamBold,
                    TextSize = 14, ZIndex = 7,
                }, r)
                corner(discord, 8)
                stroke(discord, Color3.fromRGB(255, 255, 255), 1, 0.25)
                on(discord.MouseButton1Click, function()
                    local copied = false
                    if type(setclipboard) == "function" then
                        copied = pcall(setclipboard, "https://discord.gg/P5kc4YGhPQ")
                    end
                    Window:Notify({Title = "Discord", Content = copied and "Invite copied" or "discord.gg/P5kc4YGhPQ", Duration = 3})
                end)
                R(function(T2)
                    r.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    r.BackgroundTransparency = 0
                    avatar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    avatar.ImageColor3 = Color3.fromRGB(255, 255, 255)
                    discord.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    tag.TextColor3 = Color3.fromRGB(255, 255, 255)
                    title.TextColor3 = Color3.fromRGB(255, 255, 255)
                end)
                return r
            end

            --======================= PARAGRAPH ==========================
            function Section:Paragraph(cfg4)
                cfg4 = cfg4 or {}
                local desc = cfg4.Desc or ""
                if desc == "" and (cfg4.Title or "") == "" then
                    return new("Frame", {Size = UDim2.new(1, 0, 0, 8), BackgroundTransparency = 1}, page)
                end
                local lines = math.max(1, math.ceil(#desc / 40))
                local hgt = (desc == "") and 34 or (24 + lines * 12)

                local r = buildRow(hgt, cfg4.Title or "Info", {extra = desc})
                local x = iconSlot(r, cfg4.Icon, 6)
                rowLabel(r, cfg4.Title or "Info", 6, x)
                if desc ~= "" then
                    local d = new("TextLabel", {
                        Size = UDim2.new(1, -20 - (x - 12), 0, lines * 12), Position = UDim2.new(0, x, 0, 22),
                        BackgroundTransparency = 1, Text = desc, TextColor3 = T.TEXT_MUTED, TextSize = 9,
                        Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, ZIndex = 6,
                    }, r)
                    R(function(T2) d.TextColor3 = T2.TEXT_MUTED end)
                end
                return r
            end

            function Section:Label(text, desc)
                local hasText = (text ~= nil and tostring(text) ~= "") or (desc ~= nil and tostring(desc) ~= "")
                if not hasText then
                    return new("Frame", {Size = UDim2.new(1, 0, 0, 8), BackgroundTransparency = 1}, page)
                end
                local r = buildRow(desc and 34 or 22, text or "")
                local l = new("TextLabel", {
                    Size = UDim2.new(1, -20, 0, 12), Position = UDim2.new(0, 12, 0, 5), BackgroundTransparency = 1,
                    Text = text or "", TextColor3 = T.TEXT_SEC, TextSize = 9, Font = Enum.Font.GothamBold,
                    TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6,
                }, r)
                R(function(T2) l.TextColor3 = T2.TEXT_SEC end)
                if desc then
                    local d = new("TextLabel", {
                        Size = UDim2.new(1, -20, 0, 12), Position = UDim2.new(0, 12, 0, 18), BackgroundTransparency = 1,
                        Text = desc, TextColor3 = T.TEXT_MUTED, TextSize = 9, Font = Enum.Font.Gotham,
                        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6,
                    }, r)
                    R(function(T2) d.TextColor3 = T2.TEXT_MUTED end)
                end
                return r
            end

            function Section:Divider()
                if grouped then
                    local r = buildRow(9, "divider")
                    r.BackgroundTransparency = 1
                    return r
                end
                local line = new("Frame", {
                    Size = UDim2.new(1, -8, 0, 1), BackgroundColor3 = T.BORDER,
                    BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 4,
                }, page)
                R(function(T2) line.BackgroundColor3 = T2.BORDER end)
                local entry = {row = line, title = "divider", search = "divider", section = Section, tab = Tab}
                table.insert(entries, entry)
                table.insert(Tab._entries, entry)
                table.insert(Section.Rows, entry)
                return line
            end

            table.insert(Tab.Sections, Section)
            return Section
        end

        if #Window.Tabs == 1 then Tab:Select() end
        return Tab
    end

    function Window:SelectTab(name)
        if type(name) == "number" then
            local t = Window.Tabs[name]
            if t then t:Select() return true end
        elseif tabsIndex[name] then
            tabsIndex[name]:Select()
            return true
        end
        return false
    end

    function Window:Destroy()
        if Window.Unloaded then return end
        Window.Unloaded = true
        for _, fn in ipairs(unloadHooks) do pcall(fn) end
        for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
        conns = {}
        pcall(function() tooltip:Destroy() end)
        if notifHolder then
            for _, n in ipairs(notifHolder:GetChildren()) do
                if n:IsA("Frame") then n:Destroy() end
            end
        end
        for flag in pairs(registry) do registry[flag] = nil end
        pcall(function() scr:Destroy() end)
        if _G.UglyHubWindow == Window then
            _G.UglyHubWindow = nil
            _G.UglyHubFlags = nil
            _G.UglyHubCleanup = nil
        end
    end
    function Window:Unload() Window:Destroy() end
    function Window:IsLoaded() return not Window.Unloaded and scr.Parent ~= nil end

    _G.UglyHubWindow = Window
    _G.UglyHubCleanup = function() Window:Destroy() end
    -- STRIKE RIVALS presentation: native Roblox adaptation of strike-ui.html.
    -- Existing controls, callbacks, config flags and gameplay engines are retained.
    (function()
        local C = Color3.fromRGB
        local white, ink, muted = C(255,255,255), C(9,10,13), C(113,119,134)
        local specularGlow = true
        main.Name = 'STRIKE_RIVALS_ControlPanel'
        main.UICorner.CornerRadius = UDim.new(0,22)
        mainStroke.Thickness = 1.4
        mainStroke.Transparency = 0.24
        glow.Visible=false
        shadow.Visible=false
        for _,grip in ipairs(resizeHandles) do grip.handle.BackgroundTransparency=1; grip.handle.Visible=false; grip.handle.Active=false end
        local topSheen, topBloom
        local function syncEdgeGlow()
            local showGlow = Window.Visible and (not perf) and specularGlow
            mainStroke.Transparency = showGlow and 0.22 or 0.78
            if topSheen then topSheen.Visible = showGlow end
            if topBloom then topBloom.Visible = showGlow end
        end
        header.Size = UDim2.new(1,0,0,50)
        header.BackgroundTransparency = 1
        sidebar.BackgroundTransparency = 1
        for _, child in ipairs(header:GetChildren()) do
            if child:IsA('GuiObject') then child.Visible = false end
        end
        searchHolder.Visible = false
        sidebarStroke.Transparency = 1
        sidebar.UICorner.CornerRadius = UDim.new(0,0)
        pingLbl.Visible, pingValue.Visible, fpsChip.Visible = false, false, false
        tabHolder.UIListLayout.Padding = UDim.new(0,6)
        local function text(parent, value, x,y,w,h,size,color,font)
            return new('TextLabel', {Position=UDim2.fromOffset(x,y), Size=UDim2.fromOffset(w,h),
                BackgroundTransparency=1, Text=value, TextColor3=color or white, TextSize=size or 12,
                Font=font or Enum.Font.Gotham, TextXAlignment=Enum.TextXAlignment.Left,
                TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=6}, parent)
        end
        local function box(parent,x,y,w,h,color,r)
            local b = new('Frame',{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
                BackgroundColor3=color or ink,BorderSizePixel=0,ZIndex=5},parent)
            if r then corner(b,r) end
            return b
        end
        local brandGlow = box(header,16,7,36,36,white,10)
        brandGlow.BackgroundTransparency = 0.80
        brandGlow.ZIndex = 4
        local brand = box(header,18,9,32,32,C(26,29,38),8)
        local brandGrad = grad(brand,C(48,54,70),C(18,20,27),90)
        local brandStroke = stroke(brand,white,1.2,0.38)
        local diamond = new('Frame',{Size=UDim2.fromOffset(14,14),Position=UDim2.fromOffset(16,16),
            AnchorPoint=Vector2.new(0.5,0.5),Rotation=45,BackgroundTransparency=1,ZIndex=6},brand)
        stroke(diamond,white,1.5,0)
        box(brand,13.5,13.5,5,5,white,999)
        local brandTitle = text(header,'STRIKE RIVALS',61,5,260,25,23,white,Enum.Font.Oswald)
        local brandSub = text(header,'C O N T R O L   P A N E L',61,32,310,12,9,muted,Enum.Font.GothamBold)
        local headerRule = new('Frame',{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,-1),
            BackgroundColor3=white,BackgroundTransparency=0.84,BorderSizePixel=0,ZIndex=6},header)
        topSheen = new('Frame',{Size=UDim2.new(1,0,0,2),BackgroundColor3=white,
            BackgroundTransparency=0.04,BorderSizePixel=0,ZIndex=8},header)
        local g = grad(topSheen,white,white,0)
        g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)})
        topBloom = new('Frame',{Size=UDim2.new(0.9,0,0,18),Position=UDim2.new(0.05,0,0,0),
            BackgroundColor3=white,BackgroundTransparency=0.80,BorderSizePixel=0,ZIndex=4},header)
        local gBloom = grad(topBloom,white,white,90)
        gBloom.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0.48),NumberSequenceKeypoint.new(1,1)})
        local function action(label,x,width,filled,callback)
            local b=new('TextButton',{Size=UDim2.fromOffset(width,32),Position=UDim2.new(1,x,0,9),
                BackgroundColor3=filled and white or C(24,27,36),BorderSizePixel=0,Text=label,
                TextColor3=filled and ink or C(241,245,249),TextSize=12,Font=Enum.Font.GothamBold,
                AutoButtonColor=false,ZIndex=8},header)
            corner(b,8)
            stroke(b,white,1,filled and 1 or 0.62)
            on(b.MouseButton1Click,callback)
            hover(b,{BackgroundColor3=filled and white or C(36,40,52)},{BackgroundColor3=filled and white or C(24,27,36)})
            return b
        end
        function Window:Minimize(state)
            if state==nil then state=self.Visible end
            self:SetVisible(not state)
        end
        local minimize = action('',-48,32,false,function() if Window._cancelDrag then Window._cancelDrag() end; Window:Minimize(true) end)
        minimize.Name='STRIKE_Minimize'
        on(minimize.InputBegan,function() if Window._cancelDrag then Window._cancelDrag() end end)
        local minGlyph=new('Frame',{Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(12,3),
            AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=C(241,245,249),BorderSizePixel=0,ZIndex=9},minimize)
        corner(minGlyph,1)
        Window.Buttons.close=nil
        Window.Buttons.minimize=minimize
        local sideFoot = new('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,-24,0,126),
            Position=UDim2.new(0,12,1,-138),ZIndex=5},sidebar)
        local footLine=box(sideFoot,0,0,148,1,white)
        footLine.Size=UDim2.new(1,0,0,1)
        footLine.BackgroundTransparency=0.84
        local footBrand=text(sideFoot,'STRIKE RIVALS',0,9,148,20,15,white,Enum.Font.GothamBlack)
        footBrand.Size=UDim2.new(1,0,0,20)
        footBrand.TextXAlignment=Enum.TextXAlignment.Center
        local avatarWrap=new('Frame',{Size=UDim2.fromOffset(52,52),Position=UDim2.new(0.5,0,0,35),
            AnchorPoint=Vector2.new(0.5,0),BackgroundColor3=C(26,30,38),BorderSizePixel=0,ZIndex=6},sideFoot)
        corner(avatarWrap,999)
        local avatarStroke=stroke(avatarWrap,white,2,0.08)
        local avatarImg=new('ImageLabel',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
            Image=(PLR and ('rbxthumb://type=AvatarHeadShot&id='..tostring(PLR.UserId)..'&w=150&h=150') or ''),
            ScaleType=Enum.ScaleType.Crop,ZIndex=7},avatarWrap)
        corner(avatarImg,999)
        if PLR then
            task.spawn(function()
                local ok,url=pcall(function()
                    return game:GetService('Players'):GetUserThumbnailAsync(PLR.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150)
                end)
                if ok and type(url)=='string' and url~='' then avatarImg.Image=url end
            end)
        end
        local playerName='Player'
        if PLR then
            local dn,un=PLR.DisplayName,PLR.Name
            if dn and dn~='' and un and un~='' and dn~=un then
                playerName=dn..' (@'..un..')'
            elseif un and un~='' then
                playerName=un
            elseif dn and dn~='' then
                playerName=dn
            end
        end
        local themeStatus=text(sideFoot,playerName,0,93,148,18,14,C(226,232,240),Enum.Font.GothamBold)
        themeStatus.Size=UDim2.new(1,0,0,18)
        themeStatus.TextXAlignment=Enum.TextXAlignment.Center
        local titleLabel=text(main,'MAIN',188,60,406,28,28,white,Enum.Font.Oswald)
        local description=text(main,'',188,90,406,0,11,C(139,146,160))
        description.Visible=false
        local subtabs=new('Frame',{Size=UDim2.fromOffset(406,34),Position=UDim2.fromOffset(188,92),
            BackgroundColor3=C(10,12,17),BorderSizePixel=0,ZIndex=5},main)
        corner(subtabs,11)
        stroke(subtabs,white,1,0.74)
        local footer=new('Frame',{Size=UDim2.new(1,0,0,0),Position=UDim2.new(0,0,1,0),
            BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=5},main)
        local footerLine=new('Frame',{Size=UDim2.new(1,0,0,1),BackgroundColor3=white,
            BackgroundTransparency=0.88,BorderSizePixel=0,Visible=false,ZIndex=6},footer)
        local footerBrand=text(footer,'',18,9,0,16,10,muted,Enum.Font.GothamBold)
        footerBrand.Visible=false
        local shortcuts=text(footer,'',0,9,0,16,10,C(148,156,172))
        shortcuts.Visible=false
        local preview=new('Frame',{BackgroundTransparency=1,Size=UDim2.fromOffset(204,438),
            Position=UDim2.new(1,-204,0,50),ZIndex=5},main)
        local previewRule=new('Frame',{Size=UDim2.new(0,1,1,0),BackgroundColor3=white,
            BackgroundTransparency=0.88,BorderSizePixel=0,ZIndex=5},preview)
        local previewCard=box(preview,12,12,180,386,C(14,16,22),12)
        stroke(previewCard,white,1,0.78)
        text(previewCard,'V I S U A L   P R E V I E W',12,13,120,14,9,C(156,163,175),Enum.Font.GothamBold)
        local live=box(previewCard,134,11,34,17,C(23,32,29),6)
        live.Position=UDim2.new(1,-46,0,11)
        stroke(live,C(99,216,160),1,0.70)
        local liveLabel=text(live,'LIVE',6,2,27,13,8,C(99,216,160),Enum.Font.Code)
        local stage=new('Frame',{Position=UDim2.fromOffset(12,36),Size=UDim2.new(1,-24,1,-88),
            BackgroundColor3=C(7,8,10),BorderSizePixel=0,ZIndex=5,ClipsDescendants=true},previewCard)
        corner(stage,10)
        stroke(stage,white,1,0.93)
        local stageInner=new('Frame',{Name='StrikeStageInner',Size=UDim2.fromOffset(164,236),
            Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
            BackgroundTransparency=1,ZIndex=6},stage)
        new('UIScale',{Scale=0.92},stageInner)
        local pvTimer=text(stageInner,'2.6s',16,2,132,12,9,C(135,166,255),Enum.Font.Code)
        pvTimer.TextXAlignment=Enum.TextXAlignment.Center
        pvTimer.Visible=false
        local tag=text(stageInner,'STRIKE RIVALS',16,13,132,14,9,C(226,232,240),Enum.Font.Code)
        tag.TextXAlignment=Enum.TextXAlignment.Center
        local health=box(stageInner,40,28,84,3,C(27,34,31),2)
        local healthFill=box(health,0,0,69,3,C(52,196,122),2)
        health.Visible=false
        local frame=box(stageInner,38,34,88,172,ink)
        frame.BackgroundTransparency=1
        frame.ZIndex=8
        local frameStroke=stroke(frame,white,1.3,0.06)
        local pvGhost=new('Frame',{Name='StrikePreviewGhost',Size=UDim2.fromOffset(44,108),
            Position=UDim2.fromOffset(72,62),BackgroundColor3=C(190,100,255),BackgroundTransparency=0.84,
            BorderSizePixel=0,Visible=false,ZIndex=5},stageInner)
        corner(pvGhost,8)
        stroke(pvGhost,C(190,100,255),1,0.45)
        -- Tapered bot silhouette matching Image 2 SVG proportions + vertical gradient shading
        local figure=new('Frame',{Name='StrikePreviewFigure',Size=UDim2.fromScale(1,1),
            BackgroundTransparency=1,ZIndex=6},stageInner)
        local figureParts={}
        local figureOutlines={}
        local function line(parent,x1,y1,x2,y2,color,thickness,alpha)
            local dx,dy=x2-x1,y2-y1
            return new('Frame',{Position=UDim2.fromOffset((x1+x2)/2,(y1+y2)/2),
                Size=UDim2.fromOffset(math.sqrt(dx*dx+dy*dy),thickness or 1),
                AnchorPoint=Vector2.new(0.5,0.5),Rotation=math.deg(math.atan2(dy,dx)),
                BackgroundColor3=color,BackgroundTransparency=alpha or 0,
                BorderSizePixel=0,ZIndex=7},parent)
        end
        local function mapX(x) return x*0.78 - 3.8 end
        local function mapY(y) return y*0.78 + 3 end
        local function polygon(rawPts,outline)
            local pts={}
            for _,p in ipairs(rawPts) do table.insert(pts,{mapX(p[1]), mapY(p[2])}) end
            local top,bottom=math.huge,-math.huge
            for _,p in ipairs(pts) do top=math.min(top,p[2]); bottom=math.max(bottom,p[2]) end
            for y=math.floor(top),math.ceil(bottom)-1 do
                local crossings={}
                local scan=y+0.5
                for i,p in ipairs(pts) do
                    local q=pts[i % #pts+1]
                    if (p[2]<=scan and q[2]>scan) or (q[2]<=scan and p[2]>scan) then
                        table.insert(crossings,p[1]+(scan-p[2])*(q[1]-p[1])/(q[2]-p[2]))
                    end
                end
                table.sort(crossings)
                for i=1,#crossings-1,2 do
                    local t=math.clamp((y-40)/161,0,1)
                    local seg=new('Frame',{Position=UDim2.fromOffset(crossings[i],y),
                        Size=UDim2.fromOffset(math.max(1,crossings[i+1]-crossings[i]),1),
                        BackgroundColor3=lerpColor(C(75,82,98),C(30,33,40),t),BorderSizePixel=0,ZIndex=6},figure)
                    table.insert(figureParts,{seg=seg,t=t})
                end
            end
            for i,p in ipairs(pts) do
                local q=pts[i % #pts+1]
                local edge=line(figure,p[1],p[2],q[1],q[2],outline,1,0.18)
                table.insert(figureOutlines,edge)
            end
        end
        -- Head, torso, left arm, right arm, left leg, right leg mapped cleanly from SVG
        polygon({{102,48},{118,48},{123,55},{125,73},{120,82},{114,86},{106,86},{100,82},{95,73},{97,55}},C(113,119,134))
        polygon({{83,96},{98,89},{122,89},{137,96},{132,166},{88,166}},C(100,107,122))
        polygon({{82,97},{67,107},{62,160},{74,162},{82,120}},C(94,100,114))
        polygon({{138,97},{153,107},{158,160},{146,162},{138,120}},C(94,100,114))
        polygon({{88,167},{108,167},{104,254},{85,254}},C(94,100,114))
        polygon({{112,167},{132,167},{135,254},{116,254}},C(94,100,114))
        local pvAvatar=box(stageInner,122,34,24,24,C(20,22,29),999)
        pvAvatar.ZIndex=9
        pvAvatar.Visible=false
        local pvAvatarStroke=stroke(pvAvatar,white,1.4,0)
        box(pvAvatar,8,5,8,8,C(148,163,184),999).ZIndex=10
        box(pvAvatar,5,14,14,5,C(148,163,184),999).ZIndex=10
        local pvTracer=new('Frame',{Position=UDim2.fromOffset(82,184),Size=UDim2.fromOffset(1.3,104),
            AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=white,BackgroundTransparency=0.22,
            BorderSizePixel=0,Visible=false,ZIndex=7},stageInner)
        local skeleton=new('Frame',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=8},stageInner)
        skeleton.Visible=false
        local headRing=box(stageInner,73,45,18,18,ink,999)
        headRing.BackgroundTransparency=1
        headRing.ZIndex=9
        local headRingStroke=stroke(headRing,white,1.5,0.05)
        local fovRing=box(stageInner,62,80,40,40,ink,999)
        fovRing.BackgroundTransparency=1
        fovRing.ZIndex=8
        local fovStroke=stroke(fovRing,white,1,0.35)
        local dist=text(stageInner,'24 studs',16,214,132,14,9,C(134,146,165),Enum.Font.Code)
        dist.TextXAlignment=Enum.TextXAlignment.Center
        local pvTitle=text(previewCard,'Preview your setup',12,0,164,16,12,white,Enum.Font.GothamBold)
        pvTitle.Position=UDim2.new(0,12,1,-44)
        local previewDesc=text(previewCard,'Reacts to Style & Visuals controls.',12,0,164,22,10,C(139,146,160))
        previewDesc.Position=UDim2.new(0,12,1,-27)
        previewDesc.TextWrapped=true
        previewDesc.TextTruncate=Enum.TextTruncate.None
        local vpDock=CAM and CAM.ViewportSize or Vector2.new(1280,720)
        local dockPosition=UDim2.fromOffset(18,math.max(96,math.floor(vpDock.Y*0.44)-27))
        local dockMoved=false
        local dock=new('TextButton',{Name='STRIKE_FloatingOpen',Size=UDim2.fromOffset(146,54),
            Position=dockPosition,Text='',
            BackgroundColor3=white,TextColor3=white,TextSize=12,
            Font=Enum.Font.GothamBold,BorderSizePixel=0,Visible=false,
            AutoButtonColor=false,ZIndex=15},root)
        corner(dock,16)
        local dockGrad=new('UIGradient',{
            Color=ColorSequence.new({
                ColorSequenceKeypoint.new(0,C(142,148,160)),
                ColorSequenceKeypoint.new(0.45,C(56,60,70)),
                ColorSequenceKeypoint.new(1,C(20,22,28))
            }),
            Rotation=90,
        },dock)
        stroke(dock,C(235,240,250),1.6,0.12)
        local dockShine=new('Frame',{Size=UDim2.new(0.76,0,0,1),Position=UDim2.new(0.12,0,0,1),
            BackgroundColor3=white,BackgroundTransparency=0.45,BorderSizePixel=0,ZIndex=16},dock)
        local dockTitle=new('TextLabel',{Position=UDim2.fromOffset(0,8),Size=UDim2.new(1,0,0,22),
            BackgroundTransparency=1,Text='STRIKE',TextColor3=white,TextSize=18,
            Font=Enum.Font.GothamBlack,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=17},dock)
        local dockSub=new('TextLabel',{Position=UDim2.fromOffset(0,31),Size=UDim2.new(1,0,0,14),
            BackgroundTransparency=1,Text='TAP TO OPEN',TextColor3=C(226,232,240),TextSize=10,
            Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=17},dock)
        local dockDragging,dockDragStart,dockStartPos=false,nil,nil
        on(dock.InputBegan,function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1
                or input.UserInputType==Enum.UserInputType.Touch then
                dockDragging=true
                dockMoved=false
                dockDragStart=input.Position
                dockStartPos=dock.Position
            end
        end)
        on(UIS.InputChanged,function(input)
            if not dockDragging then return end
            if input.UserInputType~=Enum.UserInputType.MouseMovement
                and input.UserInputType~=Enum.UserInputType.Touch then return end
            local delta=input.Position-dockDragStart
            if delta.Magnitude>5 then dockMoved=true end
            local vp=CAM and CAM.ViewportSize or Vector2.new(1280,720)
            local x=math.clamp(dockStartPos.X.Offset+delta.X,4,math.max(4,vp.X-dock.AbsoluteSize.X-4))
            local y=math.clamp(dockStartPos.Y.Offset+delta.Y,4,math.max(4,vp.Y-dock.AbsoluteSize.Y-4))
            dockPosition=UDim2.fromOffset(x,y)
            dock.Position=dockPosition
        end)
        on(UIS.InputEnded,function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1
                or input.UserInputType==Enum.UserInputType.Touch then
                dockDragging=false
            end
        end)
        setVisible=function(state)
            if Window._cancelDrag then Window._cancelDrag() end
            Window.Visible=state and true or false
            scr.Enabled=true
            for _,grip in ipairs(resizeHandles) do grip.handle.Visible=false; grip.handle.Active=false end
            main.Visible=Window.Visible
            glow.Visible=false
            shadow.Visible=false
            syncEdgeGlow()
            dock.Position=dockPosition
            dock.Visible=not Window.Visible
            if not Window.Visible then tooltip:Hide() end
        end
        on(dock.MouseButton1Click,function() if not dockMoved then Window:SetVisible(true) end end)
        local descriptors={
            Main={'Appearance',''},
            Aim={'Aimbot & Filters',''},
            Visuals={'Skins & Layers',''},
            Misc={'Movement',''},
            Config={'Settings',''}
        }
        local sets={
            Main={{'Style',{'Appearance'}}},
            Aim={{'Overview',{'Aimbot'}},{'Filters',{'Target Filters'}},{'Visuals',{'Visuals'}}},
            Visuals={{'Layers',{'ESP CONFIGURATION'}},{'Options',{'Options'}}},
            Misc={{'Movement',{'Movement'}}},
            Config={{'Config',{'Config'}}}
        }
        local previewWanted=true
        local compact=false
        local tabButtons={}
        local selectedSub={}
        local function layout()
            local w,h=main.Size.X.Offset,main.Size.Y.Offset
            compact=w<740
            local side=compact and 0 or 172
            local showPreview=(not compact) and previewWanted and h>=420
            local right=showPreview and 204 or 0
            local left=side+16
            local centerW=math.max(220, w-side-right-32)
            sidebar.Position=UDim2.fromOffset(0,50)
            sidebar.Size=compact and UDim2.new(1,0,0,50) or UDim2.new(0,172,1,-56)
            tabHolder.Position=UDim2.fromOffset(12,10)
            tabHolder.Size=compact and UDim2.new(1,-24,1,-10) or UDim2.new(1,-24,1,-142)
            tabHolder.ScrollingDirection=compact and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
            tabHolder.AutomaticCanvasSize=compact and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
            tabHolder.UIListLayout.FillDirection=compact and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
            sideFoot.Visible=not compact
            local top=compact and 108 or 60
            local offset=70
            description.Visible=false
            subtabs.Visible=true
            titleLabel.Position=UDim2.fromOffset(left,top)
            titleLabel.Size=UDim2.fromOffset(centerW,28)
            subtabs.Position=UDim2.fromOffset(left,top+32)
            subtabs.Size=UDim2.fromOffset(centerW,34)
            pageHolder.Position=UDim2.fromOffset(left,top+offset)
            pageHolder.Size=UDim2.new(0,centerW,1,-(top+offset+14))
            preview.Size=UDim2.new(0,204,1,-56)
            preview.Position=UDim2.new(1,-204,0,50)
            preview.Visible=showPreview
            previewCard.Size=UDim2.new(1,-24,1,-22)
            brandSub.Visible=w>=440
            brandTitle.Size=UDim2.fromOffset(math.max(90,w-140),26)
            footer.Visible=false
            footerBrand.Visible=false
            shortcuts.Visible=false
            for _,tab in ipairs(Window.Tabs) do
                tab.Container.Size=compact and UDim2.fromOffset(82,36) or UDim2.new(1,0,0,50)
                if tab._strikeSub then tab._strikeSub.Visible=not compact end
                if tab._strikeTitle then
                    tab._strikeTitle.Position=UDim2.fromOffset(compact and 8 or 38,compact and 8 or 8)
                    tab._strikeTitle.Size=UDim2.fromOffset(compact and 66 or 98,18)
                end
                if tab.IconHolder then tab.IconHolder.Visible=not compact end
            end
        end
        local function matchesSection(secTitle, filter)
            if not filter then return true end
            if type(filter) == 'table' then
                for _, name in ipairs(filter) do
                    if secTitle == name then return true end
                end
                return false
            end
            return secTitle == filter
        end
        local function setSection(tab,key)
            selectedSub[tab.Title]=key
            for _,sec in ipairs(tab.Sections) do
                sec.Frame.Visible=matchesSection(sec.Title,key)
            end
            tab.Content.CanvasPosition=Vector2.new(0,0)
            local activeAccent=(Window.Theme and Window.Theme.ACCENT_NAME=='Mono') and white or (Window.Theme and Window.Theme.ACCENT or white)
            local topGloss=lerpColor(activeAccent,white,0.58)
            for _,b in ipairs(tabButtons) do
                local active=b:GetAttribute('SubLabel')==(type(key)=='table' and table.concat(key,',') or tostring(key))
                b.BackgroundColor3=active and white or C(12,14,20)
                b.BackgroundTransparency=active and 0 or 1
                b.TextColor3=active and ink or C(168,176,192)
                local sb=b:FindFirstChildOfClass('UIStroke')
                if sb then
                    sb.Color=active and topGloss or white
                    sb.Transparency=active and 0.15 or 1
                end
                local sg=b:FindFirstChildOfClass('UIGradient')
                if sg then
                    sg.Enabled=active
                    sg.Color=ColorSequence.new(topGloss,activeAccent)
                end
            end
        end
        local function syncTab(tab)
            titleLabel.Text=string.upper(tab.Title)
            description.Text=''
            for _,b in ipairs(tabButtons) do b:Destroy() end
            tabButtons={}
            local options=sets[tab.Title] or {{'Overview',nil}}
            subtabs.Visible=#options>0
            if #options==0 then
                selectedSub[tab.Title]=nil
                layout()
                return
            end
            for i,opt in ipairs(options) do
                local b=new('TextButton',{Size=UDim2.new(1/#options,-8,1,-8),
                    Position=UDim2.new((i-1)/#options,4,0,4),BackgroundColor3=white,
                    BorderSizePixel=0,Text=opt[1],TextSize=12,Font=Enum.Font.GothamBold,
                    TextColor3=ink,AutoButtonColor=false,ZIndex=6},subtabs)
                corner(b,8)
                stroke(b,white,1,1)
                grad(b,white,C(216,222,235),90)
                b:SetAttribute('SubLabel',type(opt[2])=='table' and table.concat(opt[2],',') or tostring(opt[2]))
                table.insert(tabButtons,b)
                on(b.MouseButton1Click,function() setSection(tab,opt[2]) end)
            end
            setSection(tab,selectedSub[tab.Title] or options[1][2])
            layout()
        end
        local oldTab=Window.Tab
        function Window:Tab(tabCfg)
            local tab=oldTab(self,tabCfg)
            tab.Container.UICorner.CornerRadius=UDim.new(0,12)
            local tabStroke=stroke(tab.Container,white,1,1)
            tab._strikeBorder=tabStroke
            tab._indicator.Visible=false
            local subText=descriptors[tab.Title] and descriptors[tab.Title][1] or ''
            tab._animHolder.Visible=false
            tab._strikeTitle=text(tab.Container,tab.Title,38,8,98,18,14,C(176,184,198),Enum.Font.GothamBold)
            tab._strikeSub=text(tab.Container,subText,38,28,98,14,11,C(130,138,154),Enum.Font.Gotham)
            if tab.IconHolder then tab.IconHolder.Visible=false end
            local navIcon=makeIcon(tab.Container,tab.Icon or 'grid',16,C(156,163,175))
            navIcon.Position=UDim2.fromOffset(20,25)
            navIcon.ZIndex=6
            tab.IconHolder=navIcon
            local navGlow=new('Frame',{Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(0,0),
                BackgroundColor3=white,BackgroundTransparency=0.92,BorderSizePixel=0,Visible=false,ZIndex=3},tab.Container)
            corner(navGlow,12)
            grad(navGlow,white,C(120,128,144),90)
            local navPill=new('Frame',{Size=UDim2.fromOffset(3,22),Position=UDim2.new(0,4,0.5,-11),
                BackgroundColor3=white,BorderSizePixel=0,Visible=false,ZIndex=7},tab.Container)
            corner(navPill,2)
            tab._strikeGlow=navGlow
            tab._strikePill=navPill
            for _,e in ipairs(animEntries) do
                if e.holder==tab._animHolder then e.frozen=true; e.tint=false end
            end
            tab._animHolder.Position=UDim2.new(0,0,0,7)
            local select=tab.Select
            function tab:Select()
                select(self)
                local activeAccent=(Window.Theme and Window.Theme.ACCENT_NAME=='Mono') and white or (Window.Theme and Window.Theme.ACCENT or white)
                for _,other in ipairs(Window.Tabs) do
                    other._indicator.Visible=false
                    other:Frozen(true)
                    if other._strikeTitle then other._strikeTitle.TextColor3=other==tab and white or C(139,146,160) end
                    if other._strikeGlow then
                        other._strikeGlow.BackgroundColor3=activeAccent
                        other._strikeGlow.Visible=other==tab
                    end
                    if other._strikePill then
                        other._strikePill.BackgroundColor3=activeAccent
                        other._strikePill.Visible=other==tab
                    end
                    if other.IconHolder then setIconColor(other.IconHolder,other==tab and white or C(139,146,160)) end
                    staticize(other._chars,other==tab and white or C(139,146,160))
                    other.Container.BackgroundTransparency=other==tab and 0 or 1
                    if other._strikeBorder then
                        other._strikeBorder.Color=activeAccent
                        other._strikeBorder.Transparency=other==tab and 0.45 or 1
                    end
                end
                tabStroke.Transparency=0.45
                tab.Content.Position=UDim2.fromOffset(0,0)
                syncTab(tab)
            end
            local section=tab.Section
            function tab:Section(sectionCfg)
                local cfg3={}
                for k,v in pairs(sectionCfg or {}) do cfg3[k]=v end
                cfg3.Grouped=true
                cfg3.Opened=true
                local s=section(self,cfg3)
                s.Frame.UICorner.CornerRadius=UDim.new(0,14)
                s.Frame.Visible=matchesSection(s.Title,selectedSub[tab.Title])
                return s
            end
            layout()
            if #Window.Tabs==1 then tab:Select() end
            return tab
        end
        local function value(tabTitle,name,default)
            for _,e in ipairs(elementList) do
                if e.tab and e.tab.Title==tabTitle and e.title==name and e.get then
                    local ok,v=pcall(e.get)
                    if ok and v~=nil then return v end
                end
            end
            return default
        end
        local elapsed=0
        on(RUN.Heartbeat,function(dt)
            elapsed=elapsed+dt
            if elapsed<0.15 then return end
            elapsed=0
            if not Window.Visible or not preview.Visible then return end
            local master=_G._StrikeESPOn==true
            local boxCol=value('Visuals','Box Color',white)
            local activeSkin=_G._StrikeDisplaySkin or 'Off'
            local skinCol=(_G._StrikeSkinColors and _G._StrikeSkinColors[activeSkin]) or C(52,58,72)
            local topCol=(activeSkin ~= 'Off') and skinCol or C(75,82,98)
            local botCol=C(30,33,40)
            local edgeCol=(master and _G._StrikeAuraESP==true) and white or ((activeSkin ~= 'Off') and skinCol or C(108,115,130))
            for _,part in ipairs(figureParts) do part.seg.BackgroundColor3=lerpColor(topCol,botCol,part.t) end
            for _,edge in ipairs(figureOutlines) do edge.BackgroundColor3=edgeCol end
            tag.Text=(activeSkin ~= 'Off') and activeSkin or 'STRIKE RIVALS'
            tag.TextColor3=(activeSkin ~= 'Off') and skinCol or C(226,232,240)
            local previewIdle=(not _G._StrikeEspTouched)
            frame.Visible=previewIdle or (master and _G._StrikeBoxedESP==true)
            pvTimer.Visible=master and _G._StrikeRagdollCountdown==true
            pvGhost.Visible=master and _G._StrikeAntiTPESP==true
            pvAvatar.Visible=master and _G._StrikeAvatarESP==true
            pvTracer.Visible=master and _G._StrikeShowTracker==true
            pvTracer.BackgroundColor3=boxCol
            pvAvatarStroke.Color=boxCol
            health.Visible=false
            tag.Visible=true
            skeleton.Visible=false
            dist.Visible=true
            local tp=value('Aim','Target Part','Head')
            if tp=='Chest' then
                headRing.Position=UDim2.fromOffset(73,84)
            elseif tp=='Foot' then
                headRing.Position=UDim2.fromOffset(63,182)
            else
                headRing.Position=UDim2.fromOffset(73,45)
            end
            headRing.Visible=value('Aim','Draw Lock Target',true)
            fovRing.Visible=value('Aim','Draw FOV Circle',true)
            frameStroke.Color=boxCol
            headRingStroke.Color=boxCol
            fovStroke.Color=value('Aim','FOV Color',white)
            local radius=math.clamp((tonumber(value('Aim','FOV',150)) or 150)/7.5,11,34)
            fovRing.Size=UDim2.fromOffset(radius*2,radius*2)
            fovRing.Position=UDim2.fromOffset(82-radius,101-radius)
        end)
        on(main:GetPropertyChangedSignal('Size'),layout)
        on(UIS.InputBegan,function(input,processed)
            if processed or UIS:GetFocusedTextBox() then return end
            if input.KeyCode==Enum.KeyCode.Insert then previewWanted=not previewWanted; layout() end
            if input.KeyCode==Enum.KeyCode.Escape then Window:SetVisible(false) end
        end)
        local oldKey=Window.SetMenuKey
        function Window:SetMenuKey(key)
            oldKey(self,key)
            shortcuts.Text=tostring(self.MenuKey)..' menu   ·   Insert preview   ·   Esc close'
        end
        local oldPerf=Window.SetPerformanceMode
        function Window:SetPerformanceMode(state)
            local result=oldPerf(self,state)
            sheen.Visible=false
            topSheen.Visible=(not result) and specularGlow
            topBloom.Visible=(not result) and specularGlow
            syncEdgeGlow()
            return result
        end
        function Window:SetSpecularGlow(state)
            specularGlow = state and true or false
            syncEdgeGlow()
            return specularGlow
        end
        function Window:TogglePreview()
            previewWanted = not previewWanted
            layout()
            return previewWanted
        end
        R(function(T2)
            local accentCol=T2.ACCENT_NAME=='Mono' and white or T2.ACCENT
            main.BackgroundColor3=T2.BG
            mainStroke.Color=accentCol
            brandGlow.BackgroundColor3=accentCol
            brandStroke.Color=accentCol
            brandGrad.Color=ColorSequence.new(lerpColor(accentCol,C(48,54,70),0.72),C(18,20,27))
            topSheen.BackgroundColor3=lerpColor(accentCol,white,0.65)
            topBloom.BackgroundColor3=lerpColor(accentCol,white,0.45)
            header.BackgroundTransparency=1
            sidebar.BackgroundTransparency=1
            footer.BackgroundTransparency=1
            sheen.Visible=false
            for _,other in ipairs(Window.Tabs) do
                local isActive=other==Window.CurrentTab
                other.Container.BackgroundTransparency=isActive and 0 or 1
                if other._strikeGlow then
                    other._strikeGlow.BackgroundColor3=accentCol
                    other._strikeGlow.Visible=isActive
                end
                if other._strikePill then
                    other._strikePill.BackgroundColor3=accentCol
                    other._strikePill.Visible=isActive
                end
                if other._strikeBorder then
                    other._strikeBorder.Color=accentCol
                    other._strikeBorder.Transparency=isActive and 0.45 or 1
                end
            end
            if Window.CurrentTab then
                local activeSub=selectedSub[Window.CurrentTab.Title]
                if activeSub~=nil then setSection(Window.CurrentTab,activeSub) end
            end
        end)
        layout()
        syncEdgeGlow()
        Window.StrikePreview=preview
        Window.StrikeLayoutVersion='2.0'
    end)()
    return Window
end

--================================= ALIASES ====================================
Azura.Create = Azura.CreateWindow
Azura.new = Azura.CreateWindow
Azura.CreateTab = function(win, cfg2) return win:Tab(cfg2) end

_G.AzuraUI = Azura      -- lets a second script grab the loaded library
_G.UglyAzura = Azura

return Azura
]])

  v4 = nil

  if v12 then
    local v14, v15 = pcall(v13)

    if v14 then
      v4 = v15
    end
  end

  if v4 then
    getgenv().UglyHub_Azura = v4
  end

  assert(
    v4 and type(v4.CreateWindow) == "function",
    "STRIKE RIVALS: failed to init embedded Azura UI engine"
  )

  v5 = {}
  v5.Version = "2.0.0"
  v5.UI = v4

  getgenv().UglyHub = v5

  local g = _G
  g.UglyHubFlags = _G.UglyHubFlags or {}

  function f11(p1, ...)
    local v16, v17 = pcall(p1, ...)
    return v16 and v17 or nil
  end

  uglyHub = getgenv().UglyHub

  if uglyHub then
    if uglyHub.__win then
      pcall(function() uglyHub.__win:Destroy() end)
    end

    if uglyHub.__kill then
      for index2, value in ipairs(uglyHub.__kill) do
        pcall(value)
      end
    end
  end

  pcall(function()
    local v18 = {}
    local v19, v20 = pcall(function() return gethui and gethui() end)

    if v19 and v20 then
      table.insert(v18, v20)
    end

    local v21 = game
    table.insert(v18, v21:GetService("CoreGui"))

    local v22, playerGui = pcall(function()
      return players.LocalPlayer:FindFirstChild("PlayerGui")
    end)

    if not (v22 and playerGui) then
      playerGui = players.LocalPlayer.PlayerGui
    end

    table.insert(v18, playerGui)
    local v23 = {}

    for index3, value2 in ipairs(v18) do
      if value2 and not v23[value2] then
        local getChildren = value2.GetChildren
        v23[value2] = true

        for index4, value3 in ipairs(getChildren(value2)) do
          local v24 = value3

          if v24:IsA("ScreenGui") and tostring(v24.Name):match("^UglyHub_UglyHub$") then
            pcall(function() v24:Destroy() end)
          end
          if v24:IsA("ScreenGui") then
            for _, label in ipairs(v24:GetChildren()) do
              if label:IsA("TextLabel") and label.Text:match("^%[STRIKE RIVALS%]")
                and label.Text:find("attempt to call a nil value", 1, true)
                and label.BackgroundColor3 == Color3.fromRGB(220, 0, 0) then
                pcall(function() v24:Destroy() end)
                break
              end
            end
          end
        end
      end
    end
  end)

  function v5:Lerp(p2, p3)
    local v25 = math.clamp(p3, 0, 1)
    local v26 = math.floor(self.R * 255 + (p2.R - self.R) * 255 * v25)
    local v27 = math.floor(self.G * 255 + (p2.G - self.G) * 255 * v25)
    return Color3.fromRGB(v26, v27, math.floor(self.B * 255 + (p2.B - self.B) * 255 * v25))
  end

  v5.Color3 = Color3
  v5.ColorSequence = ColorSequence

  function f1(p4)
    function p4:EditOpenButton()
      local v28, v29 = pcall(function()
        if gethui then
          return gethui()
        end

        return coreGui
      end)

      local playerGui2 = v28 and v29
        or f11(function() return PLR:WaitForChild("PlayerGui", 5) end) and PLR.PlayerGui
        or PLR.PlayerGui

      local uglyHubEditToggle = playerGui2:FindFirstChild("UglyHubEditToggle")

      if not uglyHubEditToggle then
        uglyHubEditToggle = Instance.new("ScreenGui")
        uglyHubEditToggle.Name = "UglyHubEditToggle"
        uglyHubEditToggle.ResetOnSpawn = false
        uglyHubEditToggle.IgnoreGuiInset = true
        uglyHubEditToggle.DisplayOrder = 999
        uglyHubEditToggle.Parent = playerGui2
      end

      local toggle = uglyHubEditToggle:FindFirstChild("Toggle")

      if not toggle then
        toggle = Instance.new("TextButton")
        toggle.Name = "Toggle"
        toggle.Parent = uglyHubEditToggle
      end

      toggle.Size = UDim2.fromOffset(30, 30)
      toggle.Position = UDim2.new(1, -40, 0, 90)
      toggle.BackgroundColor3 = Color3.fromRGB(24, 24, 29)
      toggle.Text = "≡"
      toggle.TextSize = 16
      toggle.Font = Enum.Font.GothamBold
      toggle.TextColor3 = Color3.fromRGB(235, 235, 240)
      toggle.BorderSizePixel = 0
      toggle.BackgroundTransparency = 0.2
      toggle.AutoButtonColor = false
      toggle.ZIndex = 6

      if not toggle:FindFirstChild("Corner") then
        local uiCorner = Instance.new("UICorner")
        uiCorner.CornerRadius = UDim.new(0, 6)
        uiCorner.Parent = toggle
      end

      if not toggle:FindFirstChild("Stroke") then
        local uiStroke = Instance.new("UIStroke")
        uiStroke.Color = Color3.fromRGB(255, 255, 255)
        uiStroke.Thickness = 1
        uiStroke.Transparency = 0.55
        uiStroke.Parent = toggle
      end

      for index5, value4 in ipairs(uglyHubEditToggle:GetChildren()) do
        if value4 ~= toggle then
          value4:Destroy()
        end
      end

      if not toggle:GetAttribute("Hooked") then
        toggle:SetAttribute("Hooked", true)
        toggle.MouseButton1Click:Connect(function() p4:SetVisible(not p4.Visible) end)
      end

      return toggle
    end

    function p4.IsLoaded()
      return not p4.Unloaded and p4.Gui.Parent ~= nil
    end

    function p4:Config()
      local configFile = (self or {}).ConfigFile or "UglyHub"
      local v30 = {}
      local v31

      function v30.CreateConfig(p5)
        local gsub = tostring(p5):gsub("[^%w_%-]", "")

        if gsub == "" then
          return false
        end

        v31 = gsub
        return true
      end

      function v30:Set()
        v31 = self
      end

      function v30.DeleteConfig(p6)
        local v32 = p6
        v32 = tostring(v32 or v31)

        if not v32 or v32 == "" then
          return false
        end

        return f11(function()
          return (pcall(function() delfile(configFile .. v32 .. ".json") end))
        end) or false
      end

      function v30.AllConfigs()
        local v33 = {}

        pcall(function()
          if not listfiles then
            return
          end

          for index6, value5 in ipairs(listfiles("")) do
            local match = tostring(value5):match((configFile .. "(.+)%.json$"):gsub("%-", "%%-"))

            if match then
              table.insert(v33, match)
            end
          end
        end)

        return v33
      end

      function v30.Save(p7)
        return p4:SaveConfig(configFile .. tostring(p7 or v31 or "default") .. ".json")
      end

      function v30.Load(p8)
        local v34 = tostring(p8 or v31 or "default")
        local loadConfig = p4:LoadConfig(configFile .. v34 .. ".json")

        if loadConfig then
          v31 = v34
        end

        return loadConfig
      end

      return v30
    end

    return p4
  end

  function f12(p9, p10, p11)
    local v35, f18, connect4, disconnect, set

    if not p9 then
      return p9
    elseif type(p9) ~= "table" then
      return p9
    elseif p9.__enhanced then
      return p9
    else
      p9.__enhanced = true
      p9._cfg = p10 or {}
      p9._kind = p11 or "element"

      v35 = {}

      function f18(p12, ...)
        for i = #v35, 1, -1 do
          local v36 = v35[p12]

          if v36 and v36[i] then
            pcall(v36[i], ...)
          end
        end
      end

      function p9:Connect(p13)
        v35[self] = v35[self] or {}
        local v37 = v35[self]
        table.insert(v37, p13)

        return {
          Disconnect = function()
            local v38 = #v37 - -1

            while true do
              v38 = -1 + v38

              if not (v38 >= 1 or false) then
                break
              end

              local v39 = v38

              if v37[v39] == p13 then
                table.remove(v37, v39)
              end
            end
          end,
        }
      end

      function p9:Disconnect()
        v35[self] = {}
      end

      function p9.OnChanged(p14)
        return p9:Connect("change", p14)
      end

      function p9.GetState()
        if p9.Get then
          local v40, v41 = pcall(function() return p9:Get() end)
          return v40 and v41 or nil
        end

        return nil
      end

      function p9.SetStateEnabled(p15)
        local row = p9.Row

        if row then
          row.Active = p15 and true or false
          row.Visible = p15
        end

        if p9.Button then
          p9.Button.Active = p15
        end

        return p9
      end

      function p9:SetDesc()
        local row2 = p9.Row

        if row2 then
          for index7, value6 in ipairs(pcall(function() return row2:GetDescendants() end) or {}) do
            if value6:IsA("TextLabel") and value6.TextSize <= 9 and #value6.Text > 0 then
              value6.Text = tostring(self)
              break
            end
          end
        end

        return p9
      end

      function p9:SetValue()
        p9:Set(self)
        return p9
      end

      function p9.SetValues(...)
        local v42 = { ... }

        if #v42 == 1 then
          p9:Set(v42[1])
        else
          p9:Set(v42)
        end

        return p9
      end

      function p9.Refresh()
        local callback = p10 and p10.Callback

        if type(callback) == "function" then
          pcall(callback, p9:GetState(), p9)
        end

        return p9
      end

      if p11 == "Toggle" and userInputService then
        connect4 = userInputService.InputBegan:Connect(function(input2, p16)
          if p16 then
            return
          end

          if input2.KeyCode and p10.Key and tostring(input2.KeyCode) == tostring(p10.Key) then
            p9:Set(not (p9:GetState() == true))
            f18("key", p9:GetState())
          end
        end)

        if p9.Disconnect then
          disconnect = p9.Disconnect

          function p9.Disconnect(...)
            pcall(function() connect4:Disconnect() end)
            return disconnect(...)
          end
        end
      end

      set = p9.Set

      if set then
        function p9:Set(p17)
          if not pcall(set, self, p17) then
            set(p17)
          end

          f18("change", p17, p9)
          return p9
        end
      end

      return p9
    end
  end

  function f13(p18)
    if p18.__hardened then
      return p18
    end

    p18.__hardened = true

    for key, value7 in pairs({
      Toggle = { enh = true, kinds = { "Toggle" } },
      Slider = { enh = true },
      Dropdown = { enh = true },
      Button = { enh = true },
      Input = { enh = true },
      Textbox = { enh = true },
      Keybind = { enh = true },
      Colorpicker = { enh = true },
      Segment = { enh = true },
      Stepper = { enh = true },
      Progress = { enh = true, kinds = { "Progress", "SetLabel" } },
      Checkboxes = { enh = true, kinds = { "Checkboxes", "SetValue" } },
      Radio = { enh = true, kinds = { "Radio", "SetValue" } },
      Paragraph = { enh = true },
      Label = { enh = true },
    }) do
      local v43 = key
      local v44 = value7
      local v45 = p18[v43]

      if v45 then
        if v43 == "Paragraph" then
          function p18:Paragraph(p19)
            local v46 = v45(self, p19)

            if type(v46) == "table" then
              return f12(v46, p19, "Paragraph")
            end

            if not v46 or not v46.IsA then
              return v46
            end

            local v47 = {
              Frame = v46,
              _kind = "Paragraph",
              _cfg = p19 or {},
              __enhanced = true,
            }

            local f19

            function f19()
              local getDescendants = v46:GetDescendants()
              local v48 = #getDescendants - -1

              while true do
                v48 = -1 + v48

                if not (1 <= v48 or false) then
                  break
                end

                local v49 = getDescendants[v48]

                if v49:IsA("TextLabel") and v49.TextSize <= 9 then
                  return v49
                end
              end

              return v46:FindFirstChildOfClass("TextLabel")
            end

            function v47:SetDesc(p20)
              local v50 = f19()

              if v50 then
                v50.Text = tostring(p20)
              end

              return v47
            end

            function v47:SetValue(p21)
              return v47:SetDesc(p21)
            end

            function v47:Set(p22)
              return v47:SetDesc(p22)
            end

            function v47:Get()
              return f19() and f19().Text
            end

            function v47:GetState()
              return v46.Visible
            end

            function v47.SetStateEnabled(p23, visible)
              pcall(function() v46.Visible = visible end)
              return v47
            end

            function v47:Connect()
              local v51 = {}

              function v51.Disconnect()
              end

              return v51
            end

            function v47:Disconnect()
            end

            return v47
          end
        elseif v43 == "Label" then
          function p18.Label(p24, p25)
            if type(p25) == "string" then
              return v45(p24, p25)
            else
              local v52 = p25 or {}
              local v53 = v45(p24, v52.Title, v52.Desc)

              if type(v53) == "table" then
                return f12(v53, v52, "Label")
              end

              return v53
            end
          end
        else
          p18[v43] = function(p26, p27)
            local v54 = v45(p26, p27)

            if v44.enh then
              v54 = f12(v54, p27, v43)
            end

            return v54
          end
        end
      end
    end

    p18.Toggles = p18.Toggle
    p18.Options = p18.Dropdown
    p18.Group = p18.Section or p18

    local frame = p18.Frame

    function p18.Tag(p28)
      local v55 = p28 or {}

      local frame2 = Instance.new("Frame")
      frame2.Size = UDim2.new(0, 0, 0, 18)
      frame2.BackgroundColor3 = v55.Color or Color3.fromRGB(24, 24, 29)
      frame2.BorderSizePixel = 0
      frame2.AutomaticSize = Enum.AutomaticSize.X
      frame2.Parent = frame

      local uiCorner2 = Instance.new("UICorner")
      uiCorner2.CornerRadius = UDim.new(0, 5)
      uiCorner2.Parent = frame2

      local textLabel = Instance.new("TextLabel")
      textLabel.Size = UDim2.new(1, -14, 1, 0)
      textLabel.Position = UDim2.new(0, 7, 0, 0)
      textLabel.BackgroundTransparency = 1
      textLabel.Text = tostring(v55.Title or v55.Text or "")
      textLabel.TextColor3 = v55.TextColor or Color3.fromRGB(245, 245, 250)
      textLabel.TextSize = 9
      textLabel.Font = Enum.Font.GothamBold
      textLabel.TextXAlignment = Enum.TextXAlignment.Left
      textLabel.Parent = frame2

      local v56 = {}

      function v56:Set(p29)
        textLabel.Text = tostring(p29)
      end

      function v56:Get()
        return textLabel.Text
      end

      return v56
    end

    function p18:Space()
      local frame3 = Instance.new("Frame")
      frame3.Size = UDim2.new(1, 0, 0, self or 8)
      frame3.BackgroundTransparency = 1
      frame3.Parent = frame

      return frame3
    end

    return p18
  end

  v5.Input = {}

  input = v5.Input

  function input:IsKeyDown()
    if type(self) == "string" then
      return userInputService:IsKeyDown(Enum.KeyCode[self])
    end

    return userInputService:IsKeyDown(self)
  end

  function input.GetMouseLocation()
    return userInputService:GetMouseLocation()
  end

  function input.KeyNames()
    local v57 = {}

    for index8, value8 in ipairs({
      "E", "F", "C", "V", "X", "Z", "Q", "T", "G", "R", "LeftShift", "LeftControl", "LeftAlt",
    }) do
      table.insert(v57, value8)
    end

    return v57
  end

  v5.Aimbot = {}

  aimbot = v5.Aimbot
  aimbot.Enabled = true
  aimbot.Silent = false
  aimbot.Rage = false
  aimbot.FOV = 150
  aimbot.SilentFovRadiusValue = 200
  aimbot.TargetPart = "Head"
  aimbot.Smoothness = 0.75
  aimbot.YOffset = 0
  aimbot.TeamCheck = false
  aimbot.VisCheck = true
  aimbot.AutoSwitch = true
  aimbot.DrawFOV = true
  aimbot.DrawTarget = true
  aimbot.Key = Enum.KeyCode.E
  aimbot.Hold = false
  aimbot.AutoClick = true
  aimbot.ClickDelay = 0.18
  aimbot._target = nil
  aimbot._locked = nil
  aimbot._silentTarget = nil
  aimbot._hooks = {}

  circle = nil
  circle2 = nil

  if Drawing then
    circle = Drawing.new("Circle")
    local v58 = circle
    local v59 = circle
    local v60 = circle
    circle.Thickness = 1
    v58.NumSides = 60
    v59.Filled = false
    v60.Transparency = 1
    circle.Color = Color3.fromRGB(255, 255, 255)
    circle2 = Drawing.new("Circle")
    local v61 = circle2
    local v62 = circle2
    local v63 = circle2
    circle2.Thickness = 2.5
    v61.NumSides = 32
    v62.Filled = false
    v63.Transparency = 1
    circle2.Color = (v5 and v5.Visual and v5.Visual.BoxColor) or _G._StrikeAccent or Color3.fromRGB(255, 255, 255)
  end

  function f2(p30, p31)
    if not aimbot.VisCheck then
      return true
    else
      local getCamera = aimbot:GetCamera()
      local position = getCamera.CFrame.Position

      local raycastParams = RaycastParams.new()
      raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
      raycastParams.FilterDescendantsInstances = { localPlayer.Character, getCamera }

      local raycast = v1:Raycast(
        position, (p31 - position).Unit * (p31 - position).Magnitude, raycastParams
      )

      if raycast and raycast.Instance then
        return raycast.Instance:IsDescendantOf(p30)
      end

      return true
    end
  end

  function aimbot:GetCamera()
    if camera and camera.Parent then
      return camera
    end

    camera = v1:FindFirstChildOfClass("Camera") or workspace.CurrentCamera
    return camera
  end

  function aimbot:WorldToViewportPoint(p32)
    return self:GetCamera():WorldToViewportPoint(p32)
  end

  function aimbot:Raycast(p33, p34, p35)
    local raycastParams2 = RaycastParams.new()
    raycastParams2.FilterType = Enum.RaycastFilterType.Blacklist

    raycastParams2.FilterDescendantsInstances = p35
      or { localPlayer.Character, self:GetCamera() }

    return v1:Raycast(p33, p34, raycastParams2), raycastParams2
  end

  function aimbot.RaycastParams(p36, p37, p38)
    local raycastParams3 = RaycastParams.new()
    raycastParams3.FilterType = p38 or Enum.RaycastFilterType.Blacklist
    raycastParams3.FilterDescendantsInstances = p37 or {}

    return raycastParams3
  end

  function aimbot:GetPartBoundsInRadius(p39, p40)
    return v1:GetPartBoundsInRadius(p39, p40)
  end

  function aimbot:GetPlayers()
    return players:GetPlayers()
  end

  function aimbot:GetPlayerFromCharacter(p41)
    if p41 and p41.Parent and players:GetPlayerFromCharacter(p41.Parent) then
      return players:GetPlayerFromCharacter(p41.Parent)
    else
      local parent = p41

      while parent do
        local getPlayerFromCharacter = parent.Parent and parent.Parent:IsA("Model")
            and players:GetPlayerFromCharacter(parent.Parent)
          or nil

        if getPlayerFromCharacter then
          return getPlayerFromCharacter
        end

        parent = parent.Parent
      end

      return nil
    end
  end

  function f3(p42)
    local tp = aimbot.TargetPart or "Head"
    if tp == "Chest" then
      return p42:FindFirstChild("UpperTorso") or p42:FindFirstChild("Torso")
        or p42:FindFirstChild("HumanoidRootPart") or p42.PrimaryPart
        or p42:FindFirstChild("Head")
    elseif tp == "Foot" then
      return p42:FindFirstChild("LeftFoot") or p42:FindFirstChild("RightFoot")
        or p42:FindFirstChild("Left Leg") or p42:FindFirstChild("Right Leg")
        or p42:FindFirstChild("LowerTorso") or p42:FindFirstChild("HumanoidRootPart")
        or p42.PrimaryPart
    end
    return p42:FindFirstChild("Head") or p42:FindFirstChild("UpperTorso")
      or p42:FindFirstChild("HumanoidRootPart") or p42.PrimaryPart
  end

  function f14(p43)
    if not p43 then
      return false
    else
      local humanoid = p43:FindFirstChildOfClass("Humanoid")
      return humanoid and humanoid.Health > 0
    end
  end

  function f4(p44)
    if p44 == localPlayer then
      return false
    end

    if aimbot.TeamCheck and p44.Team and p44.Team == localPlayer.Team then
      return false
    end

    return true
  end

  function aimbot:GetClosest()
    local getCamera2 = aimbot:GetCamera()
    local v64 = getCamera2.ViewportSize / 2
    local huge = math.huge
    local v65, v66

    for index9, value9 in ipairs(players:GetPlayers()) do
      if f4(value9) then
        local character = value9.Character
        local v67 = nil

        if character then
          v67 = f3(character)
        end

        if v67 and f14(character) then
          local v68 = v67.Position + Vector3.new(0, aimbot.YOffset, 0)
          local v69, v70 = getCamera2:WorldToViewportPoint(v68)

          if v70 then
            if (Vector2.new(v69.X, v69.Y) - v64).Magnitude <= aimbot.FOV then
              if f2(character, v68) then
                local magnitude = (v67.Position - getCamera2.CFrame.Position).Magnitude

                if magnitude < huge then
                  v66 = value9
                  huge = magnitude
                  v65 = v69
                end
              end
            end
          end
        end
      end
    end

    return v66, v65, huge
  end

  function aimbot:AimKeyPressed()
    return not aimbot.Hold or aimbot.Hold and input.IsKeyDown(aimbot.Key)
  end

  function aimbot.Lock(p45, p46)
    if not p46 then
      return false
    end

    aimbot._target = p46
    aimbot._locked = p46
    aimbot.Hold = true

    return true
  end

  function aimbot.Unlock(p47)
    aimbot._target = nil
    aimbot._locked = nil
    aimbot.Hold = false
  end

  function aimbot.SilentTarget(p48, silentTarget)
    aimbot._silentTarget = silentTarget
  end

  function aimbot:GetAimHit()
    if aimbot._silentTarget then
      local character2 = aimbot._silentTarget.Character
      local v71 = character2 and f3(character2)

      if v71 then
        local getCamera3 = aimbot:GetCamera()

        return CFrame.lookAt(
          getCamera3.CFrame.Position, v71.Position + Vector3.new(0, aimbot.YOffset, 0)
        )
      end

      return nil
    end

    return nil
  end

  function aimbot.Shoot(p49)
    local character3 = localPlayer.Character
    local tool

    if character3 then
      tool = character3:FindFirstChildOfClass("Tool")
    end

    if not tool then
      return false
    else
      local getAimHit = aimbot:GetAimHit()

      if getAimHit then
        aimbot._shootHit = getAimHit
      end

      pcall(function()
        if tool:FindFirstChildOfClass("Humanoid") then
          return
        end

        tool:Activate()
      end)

      return true
    end
  end

  if not getgenv().UglyHub_SilentHooked then
    local v72 = getgenv()
    v72.UglyHub_SilentHooked = true

    local v73
    v73, v6 = pcall(function() return localPlayer:GetMouse() end)

    if v73 and v6 and getrawmetatable then
      local v74 = pcall(function() return getrawmetatable(v6) end)

      if type(v74) == "table" then
        index = v74.__index

        v74.__index = newcclosure(function(p50, p51)
          local uglyHub2 = getgenv().UglyHub
          local aimbot2 = uglyHub2 and uglyHub2.aimbot

          if p51 == "Hit" and aimbot2 and aimbot2._silentTarget and aimbot2.Silent then
            local getAimHit2 = aimbot2:GetAimHit()

            if getAimHit2 then
              return getAimHit2
            end

            if type(index) == "function" then
              return index(p50, p51)
            end

            return index[p51]
          end

          if type(index) == "function" then
            return index(p50, p51)
          end

          return index[p51]
        end)
      end
    end
  end

  v7 = 0
  connect = nil

  function f5(p52)
    if aimbot._watchChar == p52 then
      return
    else
      f15()
      aimbot._watchChar = p52
      local humanoid2 = p52 and p52:FindFirstChildOfClass("Humanoid")

      if not humanoid2 then
        return
      end

      connect = humanoid2.Died:Connect(function()
        if getgenv().UglyHub_Session ~= v3 then
          return
        end

        aimbot._target = nil
        aimbot._locked = nil

        f15()
      end)

      return
    end
  end

  function f15()
    if connect then
      connect:Disconnect()
      connect = nil
    end

    aimbot._watchChar = nil
  end

  function f6()
    return (pcall(function()
      if typeof(mouse1press) == "function" and typeof(mouse1release) == "function" then
        mouse1press()
        task.wait(0.03)
        mouse1release()
        return
      elseif typeof(mouse1click) == "function" then
        mouse1click()
        return
      else
        local v75, v76 = pcall(function() return virtualInputManager end)

        if v75 and v76 then
          local v77 = pcall(function() return localPlayer:GetMouse() end)
          local y = 0
          local x = 0

          if v77 then
            x = v77.X
            y = v77.Y
          end

          v76:SendMouseButtonEvent(x, y, 0, true)
          task.wait(0.03)
          v76:SendMouseButtonEvent(x, y, 0, false)
        end

        return
      end
    end))
  end

  connect2 = nil

  connect2 = runService.RenderStepped:Connect(function()
    if getgenv().UglyHub_Session ~= v3 then
      return
    elseif not aimbot.Enabled then
      if circle then
        circle.Visible = false
      end

      if circle2 then
        circle2.Visible = false
      end

      f15()
      return
    else
      local getCamera4 = aimbot:GetCamera()

      if aimbot.DrawFOV and circle and not (v5.__win and v5.__win.Visible) then
        circle.Position = getCamera4.ViewportSize / 2
        circle.Radius = aimbot.FOV
        circle.Visible = true
      elseif circle then
        circle.Visible = false
      end

      if (aimbot.Rage or aimbot:AimKeyPressed()) and aimbot.Enabled then
        local target = aimbot._target
        local v78 = false

        if target then
          local character4 = target.Character
          local v79 = character4 and f3(character4)

          if v79 and f14(character4) and f4(target) then
            local v80 = v79.Position + Vector3.new(0, aimbot.YOffset, 0)
            local v81, v82 = getCamera4:WorldToViewportPoint(v80)

            if v82 and f2(character4, v80) then
              v78 = true
            elseif v82 and aimbot.Rage then
              v78 = true
            end
          end
        end

        if not v78 then
          if aimbot.AutoSwitch or not target then
            target = aimbot:GetClosest()
          else
            target = nil
          end

          aimbot._target = target
        end

        if target then
          local character5 = target.Character

          local v83 = character5
          v83 = character5 and f3(character5)

          f5(character5)

          if v83 then
            local vector = Vector3.new(0, aimbot.YOffset, 0)
            local v84 = v83.Position + vector
            local cframe = CFrame.lookAt(getCamera4.CFrame.Position, v84)

            if aimbot.Rage then
              getCamera4.CFrame = cframe
            else
              getCamera4.CFrame = getCamera4.CFrame:Lerp(cframe, aimbot.Smoothness)
            end

            if aimbot.DrawTarget and circle2 and not (v5.__win and v5.__win.Visible) then
              local worldToViewportPoint = getCamera4:WorldToViewportPoint(v84)

              if worldToViewportPoint.Z > 0 then
                circle2.Position = Vector2.new(worldToViewportPoint.X, worldToViewportPoint.Y)
                circle2.Radius = math.clamp(400 / worldToViewportPoint.Z, 6, 30)
                circle2.Visible = true
                local espVis = v5 and v5.Visual
                local espColor = (espVis and espVis.UseTeamColor and target and target.Team and target.Team.TeamColor and target.Team.TeamColor.Color)
                    or (espVis and espVis.BoxColor)
                    or _G._StrikeAccent
                    or Color3.fromRGB(255, 255, 255)
                circle2.Color = espColor
              end
            end

            if aimbot.Rage and aimbot.AutoClick and f14(character5) then
              local worldToViewportPoint2 = getCamera4:WorldToViewportPoint(v84)
              local v85 = getCamera4.ViewportSize / 2

              if (worldToViewportPoint2.Z > 0
                    and (Vector2.new(worldToViewportPoint2.X, worldToViewportPoint2.Y) - v85).Magnitude
                  or math.huge)
                <= aimbot.FOV * 0.22 + 4 then
                local v86 = os.clock()

                if v86 - v7 >= aimbot.ClickDelay then
                  v7 = v86
                  task.spawn(f6)
                end
              end
            end
          end
        end
      else
        aimbot._target = nil
        f15()

        if circle2 then
          circle2.Visible = false
        end
      end

      if v5.__win and v5.__win.Visible and circle2 then circle2.Visible=false end

      if aimbot.Rage then
        aimbot.Hold = true
      end

      return
    end
  end)

  aimbot.Loop = connect2

  userInputService.InputBegan:Connect(function(input3, p53)
    if getgenv().UglyHub_Session ~= v3 then
      return
    end

    if p53 then
      return
    end

    if input3.KeyCode == aimbot.Key and aimbot.Enabled then
      aimbot.Hold = true
      aimbot._target = aimbot:GetClosest()
    end
  end)

  userInputService.InputEnded:Connect(function(input4)
    if getgenv().UglyHub_Session ~= v3 then
      return
    end

    if input4.KeyCode == aimbot.Key then
      aimbot.Hold = false
      aimbot._target = nil
    end
  end)

  v5.Visual = {}

  visual = v5.Visual
  visual.Enabled = true
  visual.Box = true
  visual.Name = true
  visual.Healthbar = true
  visual.Healthtext = true
  visual.Distance = true
  visual.Weapon = true
  visual.Tracer = true
  -- Roblox standard world scale: one stud = 0.28 metres.
  visual.TracerMaxMeters = 500
  visual.TracerMaxStuds = 500 / 0.28
  visual.Skeleton = false
  visual.Circular = false
  visual.MaxDist = 5000
  visual.BoxColor = Color3.fromRGB(255, 255, 255)
  visual.UseTeamColor = false
  visual.TeamCheck = false

  function f7(player)
    local v87 = { Player = player, Drawing = {} }

    for index10, value10 in ipairs({
      "box", "name", "healthbar", "hpbg", "healthtext", "distance", "weapon", "tracer",
      "circle",
    }) do
      local drawing = v87.Drawing

      drawing[value10] = Drawing.new(value10 == "box" and "Square"
        or value10 == "tracer" and "Line" or value10 == "circle" and "Circle" or "Text")

      v87.Drawing[value10].Visible = false
    end

    v87.Drawing.box.Thickness = 1
    v87.Drawing.box.Filled = false
    v87.Drawing.tracer.Thickness = 1
    v87.Drawing.circle.NumSides = 40
    v87.Drawing.circle.Thickness = 2
    v87.Drawing.circle.Filled = false

    for index11, value11 in ipairs({ "name", "healthtext", "distance", "weapon" }) do
      v87.Drawing[value11].Size = 12
      v87.Drawing[value11].Center = true
      v87.Drawing[value11].Outline = true
      v87.Drawing[value11].Font = 2
    end

    v87.Drawing.name.YAlignment = "Center"
    v87.skeletonLines = {}
    v87.skel = {}

    local count = 0

    while true do
      count = 1 + count

      if not (count <= 10) then
        break
      end

      local line = Drawing.new("Line")
      line.Thickness = 1
      line.Visible = false

      v87.skeletonLines[count] = line
    end

    return v87
  end

  v8 = {}

  v9 = {
    { "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" },
    { "Torso", "Left Leg" }, { "Torso", "Right Leg" }, { "Torso", "HumanoidRootPart" },
  }

  function f8(p54, p55)
    return p54:FindFirstChild(p55)
  end

  v10 = {
    { "Head", "UpperTorso" }, { "UpperTorso", "LeftUpperArm" },
    { "UpperTorso", "RightUpperArm" }, { "UpperTorso", "LowerTorso" },
    { "LowerTorso", "LeftUpperLeg" }, { "LowerTorso", "RightUpperLeg" },
    { "Head", "LowerTorso" },
  }

  function f16(p56)
    if visual.UseTeamColor and p56.Team and p56.Team.TeamColor then
      return p56.Team.TeamColor.Color
    end

    return visual.BoxColor
  end

  function f9(p57, p58)
    local v88 = camera
    local character6 = p57.Character
    local humanoid3 = character6 and character6:FindFirstChildOfClass("Humanoid")

    if not f14(character6) then
      for key2, value12 in pairs(p58.Drawing) do
        value12.Visible = false
      end

      for index12, value13 in ipairs(p58.skeletonLines) do
        value13.Visible = false
      end

      return
    else
      local v89 = f3(character6)

      if not v89 then
        return
      else
        local position2 = v89.Position
        local magnitude2 = (position2 - v88.CFrame.Position).Magnitude

        if magnitude2 > visual.MaxDist then
          for key3, value14 in pairs(p58.Drawing) do
            value14.Visible = false
          end

          for index13, value15 in ipairs(p58.skeletonLines) do
            value15.Visible = false
          end

          return
        else
          local head = character6:FindFirstChild("Head")
          local position3 = head and head.Position

          local v90 = position3
          v90 = position3 or position2 + Vector3.new(0, 3, 0)

          local worldToViewportPoint3 = v88:WorldToViewportPoint(position2)
          local worldToViewportPoint4 = v88:WorldToViewportPoint(v90)

          if not (worldToViewportPoint3.Z > 0 and worldToViewportPoint4.Z > 0) then
            for key4, value16 in pairs(p58.Drawing) do
              value16.Visible = false
            end

            for index14, value17 in ipairs(p58.skeletonLines) do
              value17.Visible = false
            end

            return
          else
            local v91 = math.abs(worldToViewportPoint4.Y - worldToViewportPoint3.Y)
            local v92 = math.clamp(v91 * 0.6, 8, 400)
            local v93 = worldToViewportPoint3.X - v92 / 2
            local v94 = math.min(worldToViewportPoint4.Y, worldToViewportPoint3.Y)
            local v95 = f16(p57)

            if visual.TeamCheck and p57.Team and p57.Team == localPlayer.Team then
              for key5, value18 in pairs(p58.Drawing) do
                value18.Visible = false
              end

              for index15, value19 in ipairs(p58.skeletonLines) do
                value19.Visible = false
              end

              return
            else
              if visual.Box then
                local vector2 = Vector2.new(v93, v94)

                p58.Drawing.box.Position = vector2
                p58.Drawing.box.Size = Vector2.new(v92, v91)
                p58.Drawing.box.Color = v95
                p58.Drawing.box.Visible = true
              end

              if visual.Name then
                p58.Drawing.name.Position = Vector2.new(v93 + v92 / 2, v94 - 13)
                p58.Drawing.name.Text = p57.Name

                local name = p58.Drawing.name
                name.Color = visual.UseTeamColor and v95 or Color3.fromRGB(255, 255, 255)

                p58.Drawing.name.Visible = true
              end

              local health = humanoid3.Health
              local v96 = math.clamp(health / humanoid3.MaxHealth, 0, 1)

              if visual.Healthbar then
                local vector3 = Vector2.new(v93, v94 - 4)

                p58.Drawing.hpbg.From = vector3
                p58.Drawing.hpbg.To = Vector2.new(v93 + v92, v94 - 4)
                p58.Drawing.hpbg.Color = Color3.fromRGB(0, 0, 0)
                p58.Drawing.hpbg.Thickness = 3

                local hpbg = p58.Drawing.hpbg
                hpbg.Visible = true

                local color = v96 > 0.5 and Color3.fromRGB(60, 220, 90)
                  or v96 > 0.25 and Color3.fromRGB(245, 190, 60) or Color3.fromRGB(235, 60, 60)

                p58.Drawing.healthbar.From = Vector2.new(v93, v94 - 4)
                p58.Drawing.healthbar.To = Vector2.new(v93 + v92 * v96, v94 - 4)
                p58.Drawing.healthbar.Color = color
                p58.Drawing.healthbar.Thickness = 2.5
                p58.Drawing.healthbar.Visible = true
              end

              if visual.Healthtext then
                p58.Drawing.healthtext.Position = Vector2.new(v93 + v92 / 2, v94 + v91 - 16)
                local text = tostring(math.floor(health))
                p58.Drawing.healthtext.Text = text

                local healthtext = p58.Drawing.healthtext

                healthtext.Color = v96 > 0.5 and Color3.fromRGB(60, 220, 90)
                  or v96 > 0.25 and Color3.fromRGB(245, 190, 60) or Color3.fromRGB(235, 60, 60)

                p58.Drawing.healthtext.Visible = true
              end

              if visual.Distance then
                p58.Drawing.distance.Position = Vector2.new(v93 + v92 / 2, v94 + v91 + 2)
                local v97 = tostring(math.floor(magnitude2))

                p58.Drawing.distance.Text = v97 .. " studs"
                p58.Drawing.distance.Color = Color3.fromRGB(255, 255, 255)
                p58.Drawing.distance.Visible = true
              end

              local tool2 = character6:FindFirstChildOfClass("Tool")

              if visual.Weapon then
                p58.Drawing.weapon.Position = Vector2.new(v93 + v92 / 2, v94 + v91 + 14)

                local weapon = p58.Drawing.weapon
                weapon.Text = tool2 and tool2.Name or "None"

                p58.Drawing.weapon.Color = Color3.fromRGB(190, 190, 200)
                p58.Drawing.weapon.Visible = true
              end

              local localRootForTracer = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
              local tracerOrigin = localRootForTracer and localRootForTracer.Position or v88.CFrame.Position
              local tracerInRange = (position2 - tracerOrigin).Magnitude <= visual.TracerMaxStuds
              p58.Drawing.tracer.Visible = false
              if visual.Tracer and tracerInRange then
                p58.Drawing.tracer.From = Vector2.new(
                  v88.ViewportSize.X / 2, v88.ViewportSize.Y
                )

                p58.Drawing.tracer.To = Vector2.new(
                  worldToViewportPoint3.X, worldToViewportPoint3.Y
                )

                p58.Drawing.tracer.Color = v95
                p58.Drawing.tracer.Transparency = 0.7
                p58.Drawing.tracer.Visible = true
              end

              if visual.Circular then
                p58.Drawing.circle.Position = Vector2.new(
                  worldToViewportPoint3.X, worldToViewportPoint3.Y
                )

                p58.Drawing.circle.Radius = math.clamp(v91 * 0.75, 10, 80)
                p58.Drawing.circle.Color = v95
                p58.Drawing.circle.Visible = true
              end

              for index16, value20 in ipairs(p58.skeletonLines) do
                value20.Visible = false
              end

              if visual.Skeleton then
                local v98 = character6:FindFirstChild("Torso") ~= nil and v9 or v10
                local count2 = 0
                local skeletonLines = p58.skeletonLines

                for index17, value21 in ipairs(v98) do
                  local v99 = f8(character6, value21[1])
                  local v100 = f8(character6, value21[2])

                  if v99 and v100 then
                    local worldToViewportPoint5 = v88:WorldToViewportPoint(v99.Position)
                    local worldToViewportPoint6 = v88:WorldToViewportPoint(v100.Position)

                    if worldToViewportPoint5.Z > 0 and worldToViewportPoint6.Z > 0 then
                      count2 = count2 + 1
                      local v101 = skeletonLines[count2]

                      if v101 then
                        v101.From = Vector2.new(
                          worldToViewportPoint5.X, worldToViewportPoint5.Y
                        )

                        v101.To = Vector2.new(worldToViewportPoint6.X, worldToViewportPoint6.Y)
                        v101.Color = v95
                        v101.Visible = true
                      end
                    end
                  end
                end
              end

              return
            end
          end
        end
      end
    end
  end

  function visual.add_box(p59, p60)
    return visual.Box
  end

  function visual.add_name(p61, p62)
    return visual.Name
  end

  function visual.add_healthbar(p63, p64)
    return visual.Healthbar
  end

  function visual.add_healthtext(p65, p66)
    return visual.Healthtext
  end

  function visual.add_distance(p67, p68)
    return visual.Distance
  end

  function visual.add_weapon(p69, p70)
    return visual.Weapon
  end

  function visual.add_tracer(p71, p72)
    return visual.Tracer
  end

  function visual.add_skeleton(p73, p74)
    return visual.Skeleton
  end

  function visual.add_circulartarget(p75, p76)
    return visual.Circular
  end

  connect3 = nil

  connect3 = runService.RenderStepped:Connect(function()
    if getgenv().UglyHub_Session ~= v3 then
      return
    elseif not visual.Enabled or (v5.__win and v5.__win.Visible) then
      for key6, value22 in pairs(v8) do
        for key7, value23 in pairs(value22.Drawing) do
          value23.Visible = false
        end

        for index18, value24 in ipairs(value22.skeletonLines) do
          value24.Visible = false
        end
      end

      return
    else
      for index19, value25 in ipairs(players:GetPlayers()) do
        if value25 ~= localPlayer then
          local v102 = v8[value25]

          if not v102 then
            v102 = f7(value25)
            v8[value25] = v102
          end

          f9(value25, v102)
        end
      end

      return
    end
  end)

  players.PlayerRemoving:Connect(function(player2)
    if getgenv().UglyHub_Session ~= v3 then
      return
    else
      local v103 = v8[player2]

      if v103 then
        for key8, value26 in pairs(v103.Drawing) do
          local v104 = value26
          pcall(function() v104:Remove() end)
        end

        for index20, value27 in ipairs(v103.skeletonLines) do
          local v105 = value27
          pcall(function() v105:Remove() end)
        end

        v8[player2] = nil
      end

      return
    end
  end)

  v5.Movement = {}

  movement = v5.Movement
  movement.Enabled = false
  movement.Speed = 16
  movement._hold = 0

  function movement:AdjustSpeed(p77)
    movement.Speed = math.clamp(tonumber(p77) or 16, 1, 500)
    if movement.Enabled then
      local character7 = localPlayer.Character
      local humanoid4 = character7 and character7:FindFirstChildOfClass("Humanoid")

      if humanoid4 then
        humanoid4.WalkSpeed = movement.Speed
      end
    end

    return movement.Speed
  end

  function movement:Space(p78)
    local character8 = localPlayer.Character

    if not character8 then
      return
    else
      local humanoidRootPart = character8:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart then
        humanoidRootPart.Velocity = Vector3.new(
          humanoidRootPart.Velocity.X, p78 or 1000, humanoidRootPart.Velocity.Z
        )
      end

      return
    end
  end

  movement.AutoJump = false

  task.spawn(function()
    while true do
      if getgenv().UglyHub_Session ~= v3 then
        return
      end

      if movement.Enabled then
        local humanoid5 = nil
        local character9 = localPlayer.Character

        if character9 then
          humanoid5 = character9:FindFirstChildOfClass("Humanoid")
        end

        if humanoid5 then
          humanoid5.WalkSpeed = movement.Speed
        end
      end

      if movement.AutoJump and userInputService:IsKeyDown(Enum.KeyCode.Space) then
        movement:Space()
      end

      task.wait(0.1)
    end
  end)

  v5.Misc = {}

  misc = v5.Misc

  function misc.Wait(p79)
    task.wait(p79 or 0)
  end

  function misc:Play(p80, p81)
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://" .. tostring(self)
    sound.Volume = p81 or 0.5
    sound.Parent = p80 or v1
    sound:Play()

    return sound
  end

  function misc.GetNetworkPing()
    return f11(function() return stats.Network:GetPing() end) or 0
  end

  function misc.Copy(p82)
    return f11(function() setclipboard(tostring(p82)) end) ~= nil
  end

  function misc:Kick(p83)
    local v106 = p83
    v106 = v106 or "Kicked by STRIKE RIVALS"

    if not self or self == localPlayer then
      pcall(function() players.LocalPlayer:Kick(v106) end)
      return true
    end

    return f11(function()
      for index21, value28 in ipairs(replicatedStorage:GetDescendants()) do
        if (value28:IsA("RemoteEvent") or value28:IsA("RemoteFunction")) and tostring(value28.Name):lower():find("kick") then
          if value28:IsA("RemoteEvent") then
            value28:FireServer(self, v106)
          else
            value28:InvokeServer(self, v106)
          end

          return true
        end
      end

      return false
    end) or false
  end

  misc.CivActive = false
  misc.CivTimer = 0

  task.spawn(function()
    while true do
      task.wait(60)

      if getgenv().UglyHub_Session ~= v3 then
        return
      elseif misc.CivActive then
        local character10 = localPlayer.Character
        local humanoidRootPart2 = nil

        if character10 then
          humanoidRootPart2 = character10:FindFirstChild("HumanoidRootPart")
        end

        if humanoidRootPart2 then
          humanoidRootPart2.CFrame = humanoidRootPart2.CFrame
            * CFrame.Angles(0, math.rad(30), 0)
        end
      end
    end
  end)

  v5.aimbot = aimbot
  v5.esp = visual

  function f10(p84)
    local v107 = p84
    v107 = f1(v107)

    local setMenuKey = v107.SetMenuKey

    function v107:SetMenuKey(p85)
      local v108 = typeof(p85) == "EnumItem"
      local name2

      if v108 and p85.Name then
        name2 = p85.Name
      else
        name2 = tostring(p85):gsub("Enum%.KeyCode%.", "")
      end

      if name2 == "None" then
        name2 = "RightShift"
      end

      if setMenuKey then
        setMenuKey(self, name2)
      end

      self.MenuKey = name2
      return v107
    end

    local tab = v107.Tab

    function v107:Tab(p86)
      local v109 = tab(self, p86)
      local section = v109.Section

      function v109:Section(p87)
        return f13((section(self, p87)))
      end

      return v109
    end

    return v107
  end

  function v5:CreateWindow(p88)
    return f10((v4:CreateWindow(p88)))
  end


  visual.Enabled=false -- The new ESP replaces the removed legacy drawing layer.
  -- Modules extracted from message.txt: cosmetics, ESP, timer and Anti TP.
  local strikePort={destroyed=false,instances={}}
  local function strikePortModule(name,callback)
    local ok,err=pcall(callback)
    if not ok then warn('[STRIKE RIVALS '..name..'] '..tostring(err)) end
  end

  strikePortModule('Skins',function()
    local PlayersSvc = game:GetService("Players")
    		local MarketplaceSvc = game:GetService("MarketplaceService")
    		local InsertSvc = game:GetService("InsertService")
    		local lp = localPlayer
    		if _G._StrikeCosmeticsRuntime and _G._StrikeCosmeticsRuntime.Destroy then
    			pcall(_G._StrikeCosmeticsRuntime.Destroy)
    		end
    		local function safeDestroySkinObj(obj)
    			if obj then
    				pcall(function()
    					obj:Destroy()
    				end)
    			end
    		end
    		_G.StrikeDisplaySkinState = _G.StrikeDisplaySkinState or { _skinApplyToken = 0, displaySkin = "Off", customSkinEnabled = false }
    		local S = _G.StrikeDisplaySkinState
    		if type(_G._StrikeDisplaySkin) == "string" and _G._StrikeDisplaySkin ~= "" and _G._StrikeDisplaySkin ~= "None" then
    			S.displaySkin = _G._StrikeDisplaySkin
    			S.customSkinEnabled = S.displaySkin ~= "Off"
    		elseif _G._StrikeCustomSkin == true and type(_G._StrikeSkinColor) == "string" and _G._StrikeSkinColor ~= "" then
    			S.displaySkin = _G._StrikeSkinColor
    			S.customSkinEnabled = true
    		else
    			S.displaySkin = "Off"
    			S.customSkinEnabled = false
    		end
    		local StrikeDisplaySkin = {}
    		local STRIKE_DISPLAY_SKIN_ORDER = {
    			"Off", "PURPLE", "BLUE", "RED", "BLACK", "GREEN", "WHITE",
    			"BLEED 1", "BLEED 2", "BLEED 3", "BLEED 4", "BLEED 5", "BRUJO", "NAVIDAD",
    		}
    		local STRIKE_DISPLAY_SKIN_SETS = {
    			NAVIDAD = { accessories = { 92378521480641 }, clothing = { 11752836582, 11372689045 }, color = Color3.fromRGB(220, 48, 56) },
    			["BLEED 1"] = { accessories = { 306969564 },       shirtTemplate = "rbxassetid://10632503795",   pantsTemplate = "rbxassetid://123161592384863", headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
    			["BLEED 2"] = { accessories = { 1744060292 },      shirtTemplate = "rbxassetid://11526718530",   pantsTemplate = "rbxassetid://93710523210027",  headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
    			["BLEED 3"] = { accessories = { 112564966849233 }, shirtTemplate = "rbxassetid://11849088376",   pantsTemplate = "rbxassetid://16534673928",     headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
    			["BLEED 4"] = { accessories = { 10159600649 },     shirtTemplate = "rbxassetid://9683332638",    pantsTemplate = "rbxassetid://93182020184041",  headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
    			["BLEED 5"] = { accessories = { 8349240186 },      shirtTemplate = "rbxassetid://11926549070",   pantsTemplate = "rbxassetid://13189494471",     headMesh = "rbxassetid://16673245747", headTexture = nil,                       color = Color3.new(1, 1, 1) },
    			BRUJO   = { accessories = { 76067749357172 }, clothing = { 103269443513306, 88270342307378 }, color = Color3.fromRGB(132, 74, 210) },
    			PURPLE = { hats = "1744060292,439945661,1125510,1029025", hair = "", headless = true, accessories = { 1744060292, 439945661, 1125510, 1029025, 11748356, 8465506143, 11444217173 }, clothing = { 7424637509, 7689651773 }, color = Color3.fromRGB(200, 200, 200) },
    			BLUE   = { hats = "74891470", hair = "16630147,6346833550,6594911228,6594919952,6823338112,7097747842", headless = true, accessories = { 74891470, 16630147, 6346833550, 6594911228, 6594919952, 6823338112, 7097747842 }, clothing = { 18423061209, 18423154566 }, color = Color3.fromRGB(55, 145, 255) },
    			RED    = { hats = "215718515,439945661", hair = "7183785281", headless = true, accessories = { 215718515, 439945661, 7183785281 }, clothing = { 15998365201, 7689651773 }, color = Color3.fromRGB(235, 62, 72) },
    			BLACK  = { hats = "10159600649,439946249,17798262442,92482095662016", hair = "139101716417676", headless = true, accessories = { 10159600649, 439946249, 17798262442, 92482095662016, 139101716417676, 12490213797 }, clothing = { 18766106994, 13925390578 }, color = Color3.fromRGB(24, 24, 30) },
    			GREEN  = { hats = "553970961,1744060292", hair = "93268856876777", headless = true, accessories = { 553970961, 1744060292, 93268856876777 }, clothing = { 9478068776, 6348682339 }, color = Color3.fromRGB(62, 210, 112) },
    			WHITE  = { hats = "74891470,215718515,439945661,1016143686,1744060292,10159600649,89012651581593,88365652378427", hair = "126447390530523", headless = true, accessories = { 74891470, 215718515, 439945661, 1016143686, 1744060292, 10159600649, 89012651581593, 126447390530523 }, clothing = { 88032876921227, 108259950755140 }, color = Color3.fromRGB(238, 238, 244) },
    		}
    		local STRIKE_DISPLAY_ASSET_PROPERTIES = {
    			[1744060292]="HatAccessory",[439945661]="HatAccessory",[1125510]="HatAccessory",[1029025]="HatAccessory",[8465506143]="HatAccessory",[74891470]="HatAccessory",[215718515]="HatAccessory",[10159600649]="HatAccessory",[439946249]="HatAccessory",[17798262442]="HatAccessory",[92482095662016]="HatAccessory",[553970961]="HatAccessory",[1016143686]="HatAccessory",[89012651581593]="HatAccessory",[88365652378427]="HatAccessory",
    			[16630147]="HairAccessory",[6346833550]="HairAccessory",[6594911228]="HairAccessory",[6594919952]="HairAccessory",[6823338112]="HairAccessory",[7097747842]="HairAccessory",[7183785281]="HairAccessory",[139101716417676]="HairAccessory",[93268856876777]="HairAccessory",[126447390530523]="HairAccessory",
    			[11748356]="FaceAccessory",[12490213797]="FaceAccessory",[11444217173]="NeckAccessory",
    			[7424637509]="Shirt",[18423061209]="Shirt",[15998365201]="Shirt",[18766106994]="Shirt",[9478068776]="Shirt",[88032876921227]="Shirt",
    			[7689651773]="Pants",[18423154566]="Pants",[13925390578]="Pants",[6348682339]="Pants",[108259950755140]="Pants",
    		}
    		local STRIKE_ASSET_TYPE_TO_PROP = {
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
    			if STRIKE_DISPLAY_ASSET_PROPERTIES[numId] then return STRIKE_DISPLAY_ASSET_PROPERTIES[numId] end
    			local ok, info = pcall(function()
    				return MarketplaceSvc:GetProductInfo(numId, Enum.InfoType.Asset)
    			end)
    			local prop = ok and info and STRIKE_ASSET_TYPE_TO_PROP[tonumber(info.AssetTypeId)]
    			if prop then STRIKE_DISPLAY_ASSET_PROPERTIES[numId] = prop end
    			return prop
    		end
    		_G._StrikeSkinSets = STRIKE_DISPLAY_SKIN_SETS
    		_G._StrikeSkinSetOrder = { "PURPLE", "BLUE", "RED", "BLACK", "GREEN", "WHITE", "BLEED 1", "BLEED 2", "BLEED 3", "BLEED 4", "BLEED 5", "BRUJO", "NAVIDAD" }
    		_G._StrikeSkinColors = {}
    		for setName, setInfo in pairs(STRIKE_DISPLAY_SKIN_SETS) do
    			_G._StrikeSkinColors[setName] = setInfo.color or Color3.fromRGB(220, 220, 230)
    		end
    		_G._StrikeKnownSkinAssetProperties = STRIKE_DISPLAY_ASSET_PROPERTIES
    		local origDesc = setmetatable({}, { __mode = "k" })
    		local origOutfits = setmetatable({}, { __mode = "k" })
    		local function isSkinItem(c)
    			return c:IsA("Accessory") or c:IsA("Accoutrement") or c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic")
    		end
    		local function attachAcc(ch, hum, acc)
    			local handle = acc:FindFirstChild("Handle", true)
    			pcall(function() hum:AddAccessory(acc) end)
    			if not acc.Parent then acc.Parent = ch end
    			if not handle or not handle:IsA("BasePart") then return acc.Parent == ch end
    			local hAtt = handle:FindFirstChildWhichIsA("Attachment")
    			if not hAtt then return acc.Parent == ch end
    			local tAtt
    			for _, d in ipairs(ch:GetDescendants()) do
    				if d:IsA("Attachment") and d.Name == hAtt.Name and not d:IsDescendantOf(acc) then
    					tAtt = d
    					break
    				end
    			end
    			if tAtt and tAtt.Parent and tAtt.Parent:IsA("BasePart") then
    				handle.Anchored = false
    				handle.CanCollide = false
    				handle.CanTouch = false
    				handle.CanQuery = false
    				handle.Massless = true
    				handle.CFrame = tAtt.Parent.CFrame * tAtt.CFrame * hAtt.CFrame:Inverse()
    				if not handle:FindFirstChild("StrikeAccessoryWeld") then
    					local w = Instance.new("WeldConstraint", handle)
    					w.Name = "StrikeAccessoryWeld"
    					w.Part0 = tAtt.Parent
    					w.Part1 = handle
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
    			head.Transparency = tr
    			head.LocalTransparencyModifier = tr
    			for _, c in ipairs(head:GetChildren()) do
    				if c:IsA("Decal") or c:IsA("Texture") then
    					c.Transparency = tr
    				end
    			end
    		end
    		local function addAsset(ch, hum, assetId)
    			assetId = tonumber(assetId)
    			if not assetId then return false end
    			for _, c in ipairs(ch:GetChildren()) do
    				local sid
    				pcall(function() sid = tonumber(c.SourceAssetId) end)
    				if sid == assetId or tonumber(c:GetAttribute("StrikeSkinAssetId")) == assetId then
    					return true
    				end
    			end
    			local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(assetId)) end)
    			if not ok or type(objs) ~= "table" or #objs == 0 then
    				local loaded
    				pcall(function() loaded = InsertSvc:LoadAsset(assetId) end)
    				objs = loaded and { loaded } or {}
    			end
    			local added = false
    			for _, root in ipairs(objs) do
    				local list = {}
    				if root:IsA("Accessory") or root:IsA("Shirt") or root:IsA("Pants") or root:IsA("ShirtGraphic") then
    					list[#list + 1] = root
    				end
    				for _, d in ipairs(root:GetDescendants()) do
    					if d:IsA("Accessory") or d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic") then
    						list[#list + 1] = d
    					end
    				end
    				for _, src in ipairs(list) do
    					local cl = src:Clone()
    					cl:SetAttribute("StrikeCompleteSkin", true)
    					cl:SetAttribute("StrikeSkinAssetId", assetId)
    					if cl:IsA("Accessory") then
    						if attachAcc(ch, hum, cl) then added = true end
    					else
    						for _, old in ipairs(ch:GetChildren()) do
    							if old.ClassName == cl.ClassName and old:GetAttribute("StrikeCompleteSkin") then
    								old:Destroy()
    							end
    						end
    						cl.Parent = ch
    						added = true
    					end
    				end
    				safeDestroySkinObj(root)
    			end
    			return added
    		end
    		local function markAndColor(ch, setData)
    			local setLookup = {}
    			for _, id in ipairs(setData.accessories or {}) do setLookup[id] = true end
    			for _, id in ipairs(setData.clothing or {}) do setLookup[id] = true end
    			for _, c in ipairs(ch:GetChildren()) do
    				if isSkinItem(c) then
    					local id
    					pcall(function() id = tonumber(c.SourceAssetId) end)
    					if id and setLookup[id] then
    						c:SetAttribute("StrikeCompleteSkin", true)
    					end
    				end
    			end
    			for _, d in ipairs(ch:GetDescendants()) do
    				if d:IsA("BasePart") then
    					local p = d
    					while p and p ~= ch do
    						if p:GetAttribute("StrikeCompleteSkin") then
    							if setData.color then d.Color = setData.color end
    							break
    						end
    						p = p.Parent
    					end
    				end
    			end
    		end
    		local descClearProps = {
    			"HatAccessory", "HairAccessory", "FaceAccessory", "NeckAccessory",
    			"ShouldersAccessory", "FrontAccessory", "BackAccessory", "WaistAccessory",
    			"ShirtAccessory", "PantsAccessory", "JacketAccessory", "SweaterAccessory",
    			"ShortsAccessory", "TShirtAccessory", "DressSkirtAccessory",
    		}
    		local function buildSetDescription(setName)
    			local setData = STRIKE_DISPLAY_SKIN_SETS[setName]
    			if not setData then return nil end
    			local desc
    			pcall(function()
    				local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
    				if hum then desc = hum:GetAppliedDescription():Clone() end
    			end)
    			if not desc then
    				pcall(function() desc = PlayersSvc:GetHumanoidDescriptionFromUserId(lp.UserId) end)
    			end
    			if not desc then desc = Instance.new("HumanoidDescription") end
    			for _, prop in ipairs(descClearProps) do
    				pcall(function() desc[prop] = "" end)
    			end
    			pcall(function()
    				desc.Shirt = 0
    				desc.Pants = 0
    				desc.GraphicTShirt = 0
    				desc.HatAccessory = setData.hats or ""
    				desc.HairAccessory = setData.hair or ""
    			end)
    			for _, list in ipairs({ setData.accessories or {}, setData.clothing or {} }) do
    				for _, id in ipairs(list) do
    					local prop = resolveAssetProp(id)
    					if prop == "Shirt" or prop == "Pants" or prop == "GraphicTShirt" then
    						desc[prop] = tonumber(id)
    					elseif prop then
    						local old = tostring(desc[prop] or "")
    						if not old:find(tostring(id), 1, true) then
    							desc[prop] = old == "" and tostring(id) or (old .. "," .. tostring(id))
    						end
    					end
    				end
    			end
    			return desc
    		end
    		_G._StrikeBuildSetDescription = buildSetDescription
    		function StrikeDisplaySkin.apply(token)
    			token = token or S._skinApplyToken
    			local ch, setName = lp.Character, S.displaySkin
    			if token ~= S._skinApplyToken or not ch or setName == "Off" or not S.customSkinEnabled then
    				return
    			end
    			local hum = ch:FindFirstChildOfClass("Humanoid")
    			local setData = STRIKE_DISPLAY_SKIN_SETS[setName]
    			if not hum or not setData then return end
    			if not origDesc[ch] then
    				pcall(function() origDesc[ch] = hum:GetAppliedDescription():Clone() end)
    			end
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
    			if hMesh and head:GetAttribute("StrikeOrigHeadMesh") ~= nil then
    				hMesh.MeshId = head:GetAttribute("StrikeOrigHeadMesh")
    				hMesh.TextureId = head:GetAttribute("StrikeOrigHeadTex") or ""
    			end
    			for _, c in ipairs(ch:GetChildren()) do
    				if c:IsA("Accessory") or c:IsA("Accoutrement") then
    					pcall(function() c:Destroy() end)
    				end
    			end
    			local desc = buildSetDescription(setName) or Instance.new("HumanoidDescription")
    			applyDesc(hum, desc)
    			task.wait(0.18)
    			if token ~= S._skinApplyToken then
    				desc:Destroy()
    				return
    			end
    			for _, id in ipairs(setData.accessories or {}) do addAsset(ch, hum, id) end
    			for _, id in ipairs(setData.clothing or {}) do addAsset(ch, hum, id) end
    			task.wait(0.35)
    			if token ~= S._skinApplyToken then
    				desc:Destroy()
    				return
    			end
    			local srcModel
    			pcall(function()
    				srcModel = PlayersSvc:CreateHumanoidModelFromDescriptionAsync(desc, Enum.HumanoidRigType.R15)
    			end)
    			if srcModel then
    				for _, c in ipairs(srcModel:GetChildren()) do
    					if c:IsA("Accessory") then
    						local cl = c:Clone()
    						cl:SetAttribute("StrikeCompleteSkin", true)
    						attachAcc(ch, hum, cl)
    					elseif c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic") then
    						for _, cur in ipairs(ch:GetChildren()) do
    							if cur.ClassName == c.ClassName then safeDestroySkinObj(cur) end
    						end
    						local cl = c:Clone()
    						cl:SetAttribute("StrikeCompleteSkin", true)
    						cl.Parent = ch
    					end
    				end
    				srcModel:Destroy()
    			end
    			desc:Destroy()
    			markAndColor(ch, setData)
    			if setData.shirtTemplate then
    				for _, item in ipairs(ch:GetChildren()) do
    					if item:IsA("Shirt") or item:IsA("Pants") then item:Destroy() end
    				end
    				local sh = Instance.new("Shirt", ch)
    				sh.ShirtTemplate = setData.shirtTemplate
    				sh:SetAttribute("StrikeCompleteSkin", true)
    				local pn = Instance.new("Pants", ch)
    				pn.PantsTemplate = setData.pantsTemplate
    				pn:SetAttribute("StrikeCompleteSkin", true)
    			end
    			if setData.headMesh and hMesh then
    				if head:GetAttribute("StrikeOrigHeadMesh") == nil then
    					head:SetAttribute("StrikeOrigHeadMesh", hMesh.MeshId)
    					head:SetAttribute("StrikeOrigHeadTex", hMesh.TextureId)
    				end
    				hMesh.MeshId = setData.headMesh
    				hMesh.TextureId = setData.headTexture or ""
    			end
    			setHeadless(ch, setData.headless == true or _G._VlonEStandaloneHeadless == true)
    		end
    		function StrikeDisplaySkin.off()
    			local ch = lp.Character
    			if not ch then return end
    			local hum = ch:FindFirstChildOfClass("Humanoid")
    			local head = ch:FindFirstChild("Head")
    			local hMesh = head and head:FindFirstChildOfClass("SpecialMesh")
    			if hMesh and head:GetAttribute("StrikeOrigHeadMesh") ~= nil then
    				hMesh.MeshId = head:GetAttribute("StrikeOrigHeadMesh")
    				hMesh.TextureId = head:GetAttribute("StrikeOrigHeadTex") or ""
    				head:SetAttribute("StrikeOrigHeadMesh", nil)
    				head:SetAttribute("StrikeOrigHeadTex", nil)
    			end
    			for _, c in ipairs(ch:GetChildren()) do
    				if c:GetAttribute("StrikeCompleteSkin") then safeDestroySkinObj(c) end
    			end
    			if hum and origDesc[ch] then
    				applyDesc(hum, origDesc[ch]:Clone())
    				task.wait(0.2)
    			end
    			if origOutfits[ch] then
    				for _, c in ipairs(ch:GetChildren()) do
    					if isSkinItem(c) then safeDestroySkinObj(c) end
    				end
    				for _, cl in ipairs(origOutfits[ch]) do
    					local cp = cl:Clone()
    					if cp:IsA("Accessory") and hum then
    						attachAcc(ch, hum, cp)
    					else
    						cp.Parent = ch
    					end
    				end
    			end
    			setHeadless(ch, _G._VlonEStandaloneHeadless == true)
    		end
    		function StrikeDisplaySkin.setSkin(name, save)
    			S._skinApplyToken = S._skinApplyToken + 1
    			local tok = S._skinApplyToken
    			local resolved = table.find(STRIKE_DISPLAY_SKIN_ORDER, name) and name or "Off"
    			S.displaySkin = resolved
    			_G._StrikeDisplaySkin = resolved
    			if resolved == "Off" then
    				S.customSkinEnabled = false
    				_G._StrikeCustomSkin = false
    				_G._StrikeCustomSkinStatus = "OFF"
    				task.spawn(function() pcall(StrikeDisplaySkin.off) end)
    			else
    				S.customSkinEnabled = true
    				_G._StrikeCustomSkin = true
    				_G._StrikeSkinColor = resolved
    				_G._StrikeCustomSkinStatus = "APPLIED"
    				task.spawn(function() pcall(StrikeDisplaySkin.apply, tok) end)
    			end
    			if _G.StrikeDisplaySkinSelectorRefresh then
    				pcall(_G.StrikeDisplaySkinSelectorRefresh, resolved)
    			end
    			if save then
    				if _G.KRIXSaveNowInstant then pcall(_G.KRIXSaveNowInstant) end
    				if _G.KRIXSaveNow then pcall(_G.KRIXSaveNow) end
    			end
    		end
    		local charConn = lp.CharacterAdded:Connect(function(ch)
    			task.wait(0.4)
    			origDesc[ch] = nil
    			origOutfits[ch] = nil
    			if S.customSkinEnabled and S.displaySkin ~= "Off" then
    				task.spawn(StrikeDisplaySkin.apply)
    			end
    		end)
    		_G.StrikeDisplaySkin = StrikeDisplaySkin
    		_G._StrikeSetCustomSkin = function(arg)
    			if type(arg) == "string" then
    				StrikeDisplaySkin.setSkin(arg == "None" and "Off" or arg, false)
    			elseif arg == true then
    				local target = (_G._StrikeDisplaySkin and _G._StrikeDisplaySkin ~= "Off" and _G._StrikeDisplaySkin ~= "None") and _G._StrikeDisplaySkin or (_G._StrikeSkinColor or "PURPLE")
    				StrikeDisplaySkin.setSkin(target, false)
    			else
    				StrikeDisplaySkin.setSkin("Off", false)
    			end
    		end
    		_G._StrikeCosmeticsRuntime = { Destroy = function()
    			S._skinApplyToken = S._skinApplyToken + 1
    			S.customSkinEnabled = false
    			if charConn then
    				pcall(function() charConn:Disconnect() end)
    				charConn = nil
    			end
    			_G._StrikeCosmeticsRuntime = nil
    		end }
    		if S.customSkinEnabled and S.displaySkin ~= "Off" then
    			task.defer(function()
    				StrikeDisplaySkin.setSkin(S.displaySkin, false)
    			end)
    		else
    			_G._StrikeCustomSkinStatus = "OFF"
    		end
  end)

  strikePortModule('ESP',function()

    local Players3,RunService3,LocalPlayer3=players,runService,localPlayer
    local destroyed=false
    local function disconnect(c) if c then pcall(function() c:Disconnect() end) end end
    local function mountScreenGui(gui)
     gui.ResetOnSpawn=false
     gui.IgnoreGuiInset=true
     local parent=localPlayer:WaitForChild('PlayerGui')
     pcall(function() if gethui then parent=gethui() end end)
     gui.Parent=parent
    end
    local function keepInstance(obj) table.insert(strikePort.instances,obj) end
    if _G._StrikeVisualESPRuntime and type(_G._StrikeVisualESPRuntime.Destroy) == "function" then
        pcall(_G._StrikeVisualESPRuntime.Destroy)
    end
    if _G._StrikeAvatarESPRuntime and type(_G._StrikeAvatarESPRuntime.Destroy) == "function" then
        pcall(_G._StrikeAvatarESPRuntime.Destroy)
    end
    local visualGui = Instance.new("ScreenGui")
    visualGui.Name = "StrikeRuntime3ESP"
    visualGui.DisplayOrder = 999900
    mountScreenGui(visualGui)
    keepInstance(visualGui)
    local visualEntries = {}
    local visualRuntime = { connections = {} }
    local function removeVisual(player)
        local entry = visualEntries[player]
        if not entry then
            return
        end
        for _, object in pairs(entry) do
            if typeof(object) == "Instance" then
                pcall(function()
                    object:Destroy()
                end)
            end
        end
        visualEntries[player] = nil
    end
    local function makeVisual(player)
        if player == LocalPlayer3 then
            return nil
        end
        removeVisual(player)
        local accent = visual.BoxColor or _G._StrikeAccent or Color3.fromRGB(255, 255, 255)
        local box = Instance.new("Frame")
        box.Name = "Box_" .. player.Name
        box.BackgroundTransparency = 1
        box.BorderSizePixel = 0
        box.Visible = false
        box.ZIndex = 30
        box.Parent = visualGui
        local stroke = Instance.new("UIStroke")
        stroke.Color = accent
        stroke.Thickness = 2
        stroke.Parent = box
        local tracer = Instance.new("Frame")
        tracer.Name = "Tracer_" .. player.Name
        tracer.AnchorPoint = Vector2.new(0.5, 0.5)
        tracer.BackgroundColor3 = accent
        tracer.BorderSizePixel = 0
        tracer.Visible = false
        tracer.ZIndex = 29
        tracer.Parent = visualGui
        local entry = { box = box, stroke = stroke, tracer = tracer, character = nil, highlight = nil, avatar = nil }
        visualEntries[player] = entry
        return entry
    end
    local function ensureCharacterVisuals(player, entry, character)
            local myRoot=localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
            if root and myRoot and (root.Position-myRoot.Position).Magnitude>(visual.MaxDist or 5000) then
                aura,boxed,tracker,avatarEnabled=false,false,false,false
            end
        if entry.character == character and entry.highlight and entry.highlight.Parent and entry.avatar and entry.avatar.Parent then
            return
        end
        if entry.highlight then
            entry.highlight:Destroy()
        end
        if entry.avatar then
            entry.avatar:Destroy()
        end
        entry.character = character
        entry.highlight = nil
        entry.avatar = nil
        if not character then
            return
        end
        local highlight = Instance.new("Highlight")
        highlight.Name = "StrikeRuntime3Highlight"
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.FillTransparency = 0.55
        highlight.OutlineTransparency = 0
        highlight.Adornee = character
        highlight.Parent = character
        entry.highlight = highlight
        local head = character:FindFirstChild("Head")
        if head then
            local avatar = Instance.new("BillboardGui")
            avatar.Name = "StrikeRuntime3Avatar"
            avatar.Size = UDim2.fromOffset(48, 48)
            avatar.StudsOffset = Vector3.new(3.2, 2.2, 0)
            avatar.AlwaysOnTop = true
            avatar.LightInfluence = 0
            avatar.Adornee = head
            avatar.Parent = head
            local image = Instance.new("ImageLabel")
            image.Size = UDim2.fromScale(1, 1)
            image.BackgroundTransparency = 1
            image.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(player.UserId) .. "&w=150&h=150"
            image.Parent = avatar
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(1, 0)
            corner.Parent = image
            local avatarStroke = Instance.new("UIStroke")
            avatarStroke.Thickness = 2
            avatarStroke.Parent = image
            entry.avatar = avatar
            entry.avatarStroke = avatarStroke
        end
    end
    local function updateVisual(player, entry, camera)
        local aura = _G._StrikeAuraESP == true
        local boxed = _G._StrikeBoxedESP == true
        local tracker = _G._StrikeShowTracker == true
        local avatarEnabled = _G._StrikeAvatarESP == true
        local character = player.Character
            if visual.TeamCheck and player.Team and player.Team==localPlayer.Team then
                aura,boxed,tracker,avatarEnabled=false,false,false,false
            end
        local root = character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso"))
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        ensureCharacterVisuals(player, entry, character)
        local accent = (visual.UseTeamColor and player.Team and player.Team.TeamColor and player.Team.TeamColor.Color) or visual.BoxColor or _G._StrikeAccent or Color3.fromRGB(255, 255, 255)
        entry.stroke.Color = accent
        entry.tracer.BackgroundColor3 = accent
        if entry.highlight then
            entry.highlight.FillColor = accent
            entry.highlight.OutlineColor = accent
            entry.highlight.Enabled = aura and root ~= nil and humanoid ~= nil and humanoid.Health > 0
        end
        if entry.avatar then
            entry.avatar.Enabled = avatarEnabled and root ~= nil and humanoid ~= nil and humanoid.Health > 0
            if entry.avatarStroke then
                entry.avatarStroke.Color = accent
            end
        end
        if not root or not humanoid or humanoid.Health <= 0 or not (boxed or tracker) then
            entry.box.Visible = false
            entry.tracer.Visible = false
            return
        end
        local viewport = camera.ViewportSize
        local point, onScreen = camera:WorldToViewportPoint(root.Position)
        onScreen = onScreen and point.Z > 0
        if onScreen then
            local top = camera:WorldToViewportPoint(root.Position + Vector3.new(0, 3.5, 0))
            local bottom = camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3.5, 0))
            local height = math.max(20, math.abs(bottom.Y - top.Y))
            local width = height * 0.58
            entry.box.Size = UDim2.fromOffset(width, height)
            entry.box.Position = UDim2.fromOffset(point.X - width * 0.5, top.Y)
            entry.box.Visible = boxed
            local localRootForTracer = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
            local tracerOrigin = localRootForTracer and localRootForTracer.Position or camera.CFrame.Position
            local tracerInRange = (root.Position - tracerOrigin).Magnitude <= visual.TracerMaxStuds
            if tracker and tracerInRange then
                local from = Vector2.new(viewport.X * 0.5, viewport.Y - 4)
                local to = Vector2.new(point.X, point.Y)
                local delta = to - from
                entry.tracer.Size = UDim2.fromOffset(delta.Magnitude, 2)
                entry.tracer.Position = UDim2.fromOffset((from.X + to.X) * 0.5, (from.Y + to.Y) * 0.5)
                entry.tracer.Rotation = math.deg(math.atan2(delta.Y, delta.X))
                entry.tracer.Visible = true
            else
                entry.tracer.Visible = false
            end
        else
            entry.box.Visible = false
            entry.tracer.Visible = false
        end
    end
    for _, player in ipairs(Players3:GetPlayers()) do
        if player ~= LocalPlayer3 then
            makeVisual(player)
        end
    end
    local antiTpState
    if _G._StrikeAntiTPESP == nil then
        antiTpState = _G._StrikeAntiTpESP == true
    else
        antiTpState = _G._StrikeAntiTPESP == true
    end
    _G._StrikeAntiTPESP = antiTpState
    _G._StrikeAntiTpESP = antiTpState
    local antiTpLastUpper = antiTpState
    local antiTpLastLower = antiTpState
    visualRuntime.connections[#visualRuntime.connections + 1] = Players3.PlayerAdded:Connect(makeVisual)
    visualRuntime.connections[#visualRuntime.connections + 1] = Players3.PlayerRemoving:Connect(removeVisual)
    visualRuntime.connections[#visualRuntime.connections + 1] = RunService3.RenderStepped:Connect(function()
        if destroyed then
            return
        end
        local antiTpUpper = _G._StrikeAntiTPESP == true
        local antiTpLower = _G._StrikeAntiTpESP == true
        if antiTpUpper ~= antiTpLastUpper then
            antiTpState = antiTpUpper
        elseif antiTpLower ~= antiTpLastLower then
            antiTpState = antiTpLower
        end
        _G._StrikeAntiTPESP = antiTpState
        _G._StrikeAntiTpESP = antiTpState
        antiTpLastUpper = antiTpState
        antiTpLastLower = antiTpState
        visualGui.Enabled=not (v5.__win and v5.__win.Visible)
            local camera = workspace.CurrentCamera
        if not camera then
            return
        end
        for _, player in ipairs(Players3:GetPlayers()) do
            if player ~= LocalPlayer3 then
                local entry = visualEntries[player] or makeVisual(player)
                if entry then
                    pcall(updateVisual, player, entry, camera)
                end
            end
        end
    end)
    _G._AdaptESPSetEnabled = function(enabled)
        _G._StrikeAuraESP = enabled == true
        _G._AdaptESPEnabled = enabled == true
    end
    _G._StrikeSetAvatarESP = function(enabled)
        _G._StrikeAvatarESP = enabled == true
    end
    visualRuntime.Destroy = function()
        for _, connection in ipairs(visualRuntime.connections) do
            disconnect(connection)
        end
        visualRuntime.connections = {}
        for player in pairs(visualEntries) do
            removeVisual(player)
        end
        pcall(function()
            visualGui:Destroy()
        end)
        if _G._StrikeVisualESPRuntime == visualRuntime then
            _G._StrikeVisualESPRuntime = nil
        end
    end
    _G._StrikeVisualESPRuntime = visualRuntime
    _G._StrikeAvatarESPRuntime = visualRuntime
  end)

  strikePortModule('Timer',function()
    local RunService=runService
    local v94 = localPlayer
    			if _G._StrikeRagdollCDRuntime and _G._StrikeRagdollCDRuntime.Destroy then
    				pcall(_G._StrikeRagdollCDRuntime.Destroy)
    			end
    			local tbl24 = {}
    			local function fn33(arg, arg2)
    				local connection = arg:Connect(arg2)
    				tbl24[#tbl24 + 1] = connection
    				return connection
    			end
    			local n32 = 2.6
    			local v95 = nil
    			local function fn34()
    				return _G._StrikeAccent or _G._AdaptESPColor or Color3.fromRGB(135, 166, 255)
    			end
    			local function fn35(arg)
    				if not arg then
    					return
    				end
    				local head = arg:FindFirstChild("Head") or arg:WaitForChild("Head", 5)
    				if not head then
    					return
    				end
    				local raVeRagdollBB = head:FindFirstChild("RaVeRagdollBB")
    				if raVeRagdollBB then
    					raVeRagdollBB:Destroy()
    				end
    				local billboardGui = Instance.new("BillboardGui", head)
    				billboardGui.Name = "RaVeRagdollBB"
    				billboardGui.Size = UDim2.new(0, 120, 0, 44)
    				billboardGui.StudsOffset = Vector3.new(0, 4.4, 0)
    				billboardGui.AlwaysOnTop = true
    				billboardGui.ResetOnSpawn = false
    				billboardGui.LightInfluence = 0
    				local textLabel = Instance.new("TextLabel", billboardGui)
    				textLabel.Size = UDim2.new(1, 0, 1, 0)
    				textLabel.BackgroundTransparency = 1
    				textLabel.Text = ""
    				textLabel.Font = Enum.Font.GothamBlack
    				textLabel.TextScaled = true
    				textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    				textLabel.TextStrokeTransparency = 0
    				textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    				local uiGradient = Instance.new("UIGradient", textLabel)
    				uiGradient.Name = "CDTint"
    				uiGradient.Color = ColorSequence.new(fn34())
    				v95 = textLabel
    			end
    			if v94.Character then
    				fn35(v94.Character)
    			end
    			fn33(v94.CharacterAdded, function(arg)
    				task.wait(0.3)
    				pcall(function()
    					fn35(arg)
    				end)
    			end)
    			_G._StrikeRefreshRagdollCDColor = function()
    				if v95 and v95.Parent then
    					local cdTint = v95:FindFirstChild("CDTint")
    					if cdTint then
    						cdTint.Color = ColorSequence.new(fn34())
    					end
    				end
    			end
    			local function fn36(arg)
    				if not arg then
    					return false
    				end
    				for _, descendant in ipairs(arg:GetDescendants()) do
    					if descendant:IsA("BasePart") and descendant.Anchored and (descendant.Name == "HumanoidRootPart" or descendant.Transparency == 1) then
    						return true
    					end
    				end
    				return false
    			end
    			local function fn37(arg)
    				if not arg then
    					return false
    				end
    				local state = arg:GetState()
    				return arg.PlatformStand or state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown
    			end
    			local function fn38(arg, arg2)
    				if fn37(arg2) then
    					return true
    				end
    				for _, v96 in ipairs({ arg, arg2 }) do
    					for _, v97 in ipairs({ "Ragdoll", "Ragdolled", "IsRagdolled", "Stun", "Stunned" }) do
    						local attribute = v96:GetAttribute(v97)
    						if attribute == true or type(attribute) == "number" and attribute > 0 then
    							return true
    						end
    						local v98 = v96:FindFirstChild(v97, true)
    						if v98 and v98:IsA("BoolValue") and v98.Value then
    							return true
    						end
    						local isNumberValue
    						if v98 then
    							isNumberValue = v98:IsA("NumberValue") or v98:IsA("IntValue")
    						else
    							isNumberValue = v98
    						end
    						isNumberValue = isNumberValue and v98.Value > 0
    						if isNumberValue then
    							return true
    						end
    					end
    				end
    				local attribute = v94:GetAttribute("RagdollEndTime")
    				if attribute and attribute - workspace:GetServerTimeNow() > 0 then
    					return true
    				end
    				return false
    			end
    			local ragdollStartedAt = nil
    			local ragdollConnection = fn33(RunService.Heartbeat, function()
    			    if not v95 or not v95.Parent then
    			        return
    			    end
        if _G._StrikeRagdollCountdown ~= true or (v5.__win and v5.__win.Visible) then
            v95.Text = ""
            ragdollStartedAt = nil
            return
        end
    			    local character = v94.Character
    			    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    			    if not character or not humanoid then
    			        v95.Text = ""
    			        ragdollStartedAt = nil
    			        return
    			    end
    			    local ragdolled = fn36(character) or fn38(character, humanoid)
    			    if ragdolled then
    			        ragdollStartedAt = ragdollStartedAt or tick()
    			        local endTime = v94:GetAttribute("RagdollEndTime")
    			        local remaining
    			        if type(endTime) == "number" then
    			            remaining = math.max(0, endTime - workspace:GetServerTimeNow())
    			        else
    			            remaining = math.max(0, n32 - (tick() - ragdollStartedAt))
    			        end
    			        v95.Text = string.format("%.1fs", remaining)
    			    else
    			        ragdollStartedAt = nil
    			        v95.Text = ""
    			    end
    			end)
    			_G._StrikeRagdollCDRuntime = { Destroy = function()
    			    for _, connection in ipairs(tbl24) do
    			        pcall(function()
    			            connection:Disconnect()
    			        end)
    			    end
    			    tbl24 = {}
    			    if v95 and v95.Parent then
    			        pcall(function()
    			            v95.Parent:Destroy()
    			        end)
    			    end
    			    _G._StrikeRagdollCDRuntime = nil
    			end }
  end)

  strikePortModule('Anti TP',function()
    local Players2 = game:GetService("Players")
    				local RunService = game:GetService("RunService")
    				if _G._StrikeAntiTpEspRuntime and _G._StrikeAntiTpEspRuntime.Destroy then
    					pcall(_G._StrikeAntiTpEspRuntime.Destroy)
    				end
    				local strikeAntiTpEsp = {
    					Settings = {
    						Color = Color3.fromRGB(190, 100, 255),
    						MaxDistance = 300,
    						MaxAcceptedSpeed = 300,
    						GhostShowDistance = 6,
    						GhostHideDistance = 3,
    					},
    					Connections = {},
    					Ghosts = {},
    				}
    				_G._StrikeAntiTpEsp = strikeAntiTpEsp
    				local function fn33()
    					return _G._StrikeAntiTpESP == true and not (v5.__win and v5.__win.Visible)
    				end
    				local function fn34(arg)
    					table.insert(strikeAntiTpEsp.Connections, arg)
    					return arg
    				end
    				local function fn35(arg)
    					return typeof(arg) == "Vector3" and arg.X == arg.X and arg.Y == arg.Y and arg.Z == arg.Z and math.abs(arg.X) < 1000000 and math.abs(arg.Y) < 1000000 and math.abs(arg.Z) < 1000000
    				end
    				local strikeAntiTpGhosts = workspace:FindFirstChild("StrikeAntiTpGhosts")
    				if strikeAntiTpGhosts then
    					strikeAntiTpGhosts:Destroy()
    				end
    				local folder = Instance.new("Folder")
    				folder.Name = "StrikeAntiTpGhosts"
    				folder.Parent = workspace
    				setmetatable({}, { __mode = "k" })
    				local function getAccentColor()
    					return typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or strikeAntiTpEsp.Settings.Color
    				end
    				strikeAntiTpEsp.Settings.Color = getAccentColor()
    				local function removeGhost(player)
    				    local state = strikeAntiTpEsp.Ghosts[player]
    				    if state and state.marker then
    				        state.marker:Destroy()
    				    end
    				    strikeAntiTpEsp.Ghosts[player] = nil
    				end
    				local function getState(player)
    				    local state = strikeAntiTpEsp.Ghosts[player]
    				    if state then
    				        return state
    				    end
    				    local marker = Instance.new("Part")
    				    marker.Name = "AntiTP_" .. player.Name
    				    marker.Size = Vector3.new(2, 5, 1)
    				    marker.Anchored = true
    				    marker.CanCollide = false
    				    marker.CanQuery = false
    				    marker.CanTouch = false
    				    marker.Material = Enum.Material.Neon
    				    marker.Color = getAccentColor()
    				    marker.Transparency = 1
    				    marker.Parent = folder
    				    state = { marker = marker, lastPosition = nil, lastTime = os.clock(), expires = 0 }
    				    strikeAntiTpEsp.Ghosts[player] = state
    				    return state
    				end
    				local function refreshAntiTpColor(newColor)
    				    local col = typeof(newColor) == "Color3" and newColor or getAccentColor()
    				    strikeAntiTpEsp.Settings.Color = col
    				    for _, state in pairs(strikeAntiTpEsp.Ghosts) do
    				        if state and state.marker and state.marker.Parent then
    				            state.marker.Color = col
    				        end
    				    end
    				end
    				_G._StrikeRefreshAntiTpColor = refreshAntiTpColor
    				fn34(Players2.PlayerRemoving:Connect(removeGhost))
    				for _, player in ipairs(Players2:GetPlayers()) do
    				    if player ~= Players2.LocalPlayer then
    				        getState(player)
    				    end
    				end
    				fn34(RunService.Heartbeat:Connect(function()
    				    local localCharacter = Players2.LocalPlayer.Character
    				    local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")
    				    local now = os.clock()
    				    local currentAccent = getAccentColor()
    				    for _, player in ipairs(Players2:GetPlayers()) do
    				        if player ~= Players2.LocalPlayer then
    				            local state = getState(player)
    				            if state.marker.Color ~= currentAccent then
    				                state.marker.Color = currentAccent
    				            end
    				            local character = player.Character
    				            local root = character and character:FindFirstChild("HumanoidRootPart")
    				            if root then
    				                local position = root.Position
    				                if state.lastPosition then
    				                    local dt = math.max(now - state.lastTime, 1 / 240)
    				                    local distance = (position - state.lastPosition).Magnitude
    				                    local speed = distance / dt
    				                    if fn33() and speed > strikeAntiTpEsp.Settings.MaxAcceptedSpeed and distance > strikeAntiTpEsp.Settings.GhostShowDistance then
    				                        state.marker.CFrame = CFrame.new(state.lastPosition)
    				                        state.marker.Transparency = 0.55
    				                        state.expires = now + 1.5
    				                    end
    				                end
    				                state.lastPosition = position
    				                state.lastTime = now
    				                local farAway = localRoot and (state.marker.Position - localRoot.Position).Magnitude > strikeAntiTpEsp.Settings.MaxDistance
    				                if not fn33() or now > state.expires or farAway then
    				                    state.marker.Transparency = 1
    				                end
    				            else
    				                state.marker.Transparency = 1
    				                state.lastPosition = nil
    				                state.lastTime = now
    				            end
    				        end
    				    end
    				end))
    				_G._StrikeAntiTpEspRuntime = { Destroy = function()
    				    if _G._StrikeRefreshAntiTpColor == refreshAntiTpColor then
    				        _G._StrikeRefreshAntiTpColor = nil
    				    end
    				    for _, connection in ipairs(strikeAntiTpEsp.Connections) do
    				        pcall(function()
    				            connection:Disconnect()
    				        end)
    				    end
    				    strikeAntiTpEsp.Connections = {}
    				    for player in pairs(strikeAntiTpEsp.Ghosts) do
    				        removeGhost(player)
    				    end
    				    pcall(function()
    				        folder:Destroy()
    				    end)
    				    _G._StrikeAntiTpEspRuntime = nil
    				end }
  end)

  function strikePort:Destroy()
    if self.destroyed then return end
    self.destroyed=true
    for _,name in ipairs({'_StrikeCosmeticsRuntime','_StrikeVisualESPRuntime','_StrikeAvatarESPRuntime','_StrikeRagdollCDRuntime','_StrikeAntiTpEspRuntime'}) do
      local module=_G[name]
      if module and type(module.Destroy)=='function' then pcall(module.Destroy) end
    end
    for _,object in ipairs(self.instances) do pcall(function() object:Destroy() end) end
    self.instances={}
    if _G.StrikeDisplaySkin and _G.StrikeDisplaySkin.off then pcall(_G.StrikeDisplaySkin.off) end
  end

  function v5.BuildHub(p89)
    local v110 = p89 or {}

    local window = v5:CreateWindow({
      Title = v110.Title or "STRIKE RIVALS",
      SubTitle = v110.SubTitle or "CONTROL PANEL",
      Accent = v110.Accent or "Mono",
      Theme = v110.Theme or "Dark",
      Size = UDim2.fromOffset(814, 494),
      Scale = 0.60,
      ConfigFile = "UglyHub_UglyHub.json",
      AutoSave = true,
    })

    local mainTab = window:Tab({ Title = "Main", Icon = "home" })

    local appearanceSection = mainTab:Section({ Title = "Appearance" })
    appearanceSection:Toggle({
      Title = "Specular Glow",
      Flag = "StrikeSpecularGlow",
      Default = true,
      Callback = function(v) window:SetSpecularGlow(v) end,
    })
    appearanceSection:Dropdown({
      Title = "Theme Preset",
      Flag = "StrikeTheme",
      Values = { "Dark", "Carbon", "Midnight", "Violet", "Glass", "Light" },
      Value = "Dark",
      Callback = function(v) window:SetTheme(v) end,
    })
    appearanceSection:Dropdown({
      Title = "Accent Preset",
      Flag = "StrikeAccent",
      Values = { "Mono", "Cyan", "Blue", "Red", "Rose", "Orange", "Gold", "Green", "Purple", "Pink" },
      Value = "Mono",
      Callback = function(v) window:SetAccent(v) end,
    })

    local aimTab = window:Tab({ Title = "Aim", Icon = "crosshair" })

    local aimbotSection = aimTab:Section({ Title = "Aimbot" })

    aimbotSection:Toggle({
      Title = "Aimbot",
      Flag = "StrikeAimbot",
      Desc = "hold aim key to lock",
      Default = true,
      Callback = function(value32) aimbot.Enabled = value32 end,
    }):Set(true)

    aimbotSection:Dropdown({
      Title = "Target Part",
      Flag = "StrikeAimTargetPart",
      Values = { "Head", "Chest", "Foot" },
      Value = "Head",
      Callback = function(valueTarget) aimbot.TargetPart = valueTarget end,
    })

    aimbotSection:Toggle({
      Title = "Silent Aim",
      Flag = "StrikeAimSilent",
      Desc = "redirect mouse.Hit (tool-based)",
      Callback = function(value33) aimbot.Silent = value33 end,
    })

    aimbotSection:Toggle({
      Title = "Rage Mode",
      Flag = "StrikeAimRage",
      Desc = "instant snap, no smooth",
      Callback = function(value34) aimbot.Rage = value34 end,
    })

    aimbotSection:Toggle({
      Title = "Auto Click on Head",
      Flag = "StrikeAimAutoClick",
      Desc = "fire when locked on head (rage)",
      Default = true,
      Callback = function(value35) aimbot.AutoClick = value35 end,
    }):Set(true)

    aimbotSection:Slider({
      Title = "Click Delay",
      Flag = "StrikeAimClickDelay",
      Value = { Min = 0.05, Max = 0.6, Default = 0.18 },
      Step = 0.01,
      Callback = function(value36) aimbot.ClickDelay = value36 end,
    })

    aimbotSection:Slider({
      Title = "FOV",
      Flag = "StrikeAimFOV",
      Value = { Min = 10, Max = 500, Default = 150 },
      Step = 1,
      Callback = function(value37) aimbot.FOV = value37 end,
    })

    aimbotSection:Slider({
      Title = "Silent FOV",
      Flag = "StrikeSilentFOV",
      Value = { Min = 10, Max = 1000, Default = 200 },
      Step = 5,
      Callback = function(value38) aimbot.SilentFovRadiusValue = value38 end,
    })

    aimbotSection:Slider({
      Title = "Smoothness",
      Flag = "StrikeAimSmoothness",
      Value = { Min = 0.05, Max = 1, Default = 0.75 },
      Step = 0.05,
      Callback = function(value39) aimbot.Smoothness = value39 end,
    })

    aimbotSection:Slider({
      Title = "Y-Offset",
      Flag = "StrikeAimYOffset",
      Value = { Min = -3, Max = 3, Default = 0 },
      Step = 0.1,
      Callback = function(value40) aimbot.YOffset = value40 end,
    })

    aimbotSection:Dropdown({
      Title = "Aim Key",
      Flag = "StrikeAimKey",
      Values = input.KeyNames(),
      Value = "E",
      Callback = function(value41) aimbot.Key = Enum.KeyCode[value41] end,
    })

    local targetFiltersSection = aimTab:Section({ Title = "Target Filters" })

    targetFiltersSection:Toggle({
      Title = "Visibility Check",
      Flag = "StrikeAimVisCheck",
      Default = true,
      Callback = function(value42) aimbot.VisCheck = value42 end,
    })

    targetFiltersSection:Toggle({
      Title = "Team Check",
      Flag = "StrikeAimTeamCheck",
      Callback = function(value43) aimbot.TeamCheck = value43 end,
    })

    targetFiltersSection:Toggle({
      Title = "Auto Switch",
      Flag = "StrikeAimAutoSwitch",
      Default = true,
      Callback = function(value44) aimbot.AutoSwitch = value44 end,
    })

    local visualsSection = aimTab:Section({ Title = "Visuals" })

    visualsSection:Toggle({
      Title = "Draw FOV Circle",
      Flag = "StrikeAimDrawFOV",
      Default = true,
      Callback = function(value45) aimbot.DrawFOV = value45 end,
    })

    visualsSection:Toggle({
      Title = "Draw Lock Target",
      Flag = "StrikeAimDrawTarget",
      Default = true,
      Callback = function(value46) aimbot.DrawTarget = value46 end,
    })

    visualsSection:Colorpicker({
      Title = "FOV Color",
      Flag = "StrikeAimFOVColor",
      Default = Color3.fromRGB(255, 255, 255),
      Callback = function(value47)
        if circle then
          circle.Color = value47
        end
      end,
    })

    local visualsTab = window:Tab({ Title = "Visuals", Icon = "eye" })

    -- Restore the Layers subtab, retaining Options at its side.
    local espSection=visualsTab:Section({Title='ESP CONFIGURATION'})
    local skinOrder={'Off','PURPLE','BLUE','RED','BLACK','GREEN','WHITE','BLEED 1','BLEED 2','BLEED 3','BLEED 4','BLEED 5','BRUJO','NAVIDAD'}
    local savedSkin=_G._StrikeDisplaySkin or 'Off'
    if not table.find(skinOrder,savedSkin) then savedSkin='Off' end
    local skinDropdown=espSection:Dropdown({Title='SKINS',Flag='StrikeDisplaySkin',Values=skinOrder,Value=savedSkin,
      Callback=function(name)
        if _G.StrikeDisplaySkin then _G.StrikeDisplaySkin.setSkin(name,false) end
      end})
    local skinRow=skinDropdown.Row
    for _,child in ipairs(skinRow:GetChildren()) do if child:IsA('GuiObject') then child.Visible=false end end
    local function skinLabel(value,x,w,align)
      local label=Instance.new('TextLabel')
      label.Size=UDim2.new(0,w,1,0);label.Position=UDim2.fromOffset(x,0)
      label.BackgroundTransparency=1;label.Text=value;label.Font=Enum.Font.GothamMedium;label.TextSize=13
      label.TextColor3=Color3.fromRGB(241,245,249);label.TextXAlignment=align or Enum.TextXAlignment.Left
      label.ZIndex=7;label.Parent=skinRow;return label
    end
    skinLabel('SKINS',12,88)
    local selectedSkin=skinLabel(savedSkin,0,104,Enum.TextXAlignment.Center)
    selectedSkin.Position=UDim2.new(1,-134,0,0)
    local arrowConnections={}
    local function skinArrow(symbol,offset,dir)
      local button=Instance.new('TextButton')
      button.Size=UDim2.new(0,22,1,0);button.Position=UDim2.new(1,offset,0,0)
      button.BackgroundTransparency=1;button.Text=symbol;button.TextSize=16
      button.Font=Enum.Font.GothamBold;button.TextColor3=Color3.fromRGB(203,213,225)
      button.ZIndex=8;button.Parent=skinRow
      table.insert(arrowConnections,button.MouseButton1Click:Connect(function()
        local index=table.find(skinOrder,skinDropdown:Get()) or 1
        local name=skinOrder[((index-1+dir)%#skinOrder)+1]
        skinDropdown:Set(name)
        selectedSkin.Text=name
        if window._scheduleAutosave then window._scheduleAutosave() end
      end))
    end
    skinArrow('<',-156,-1);skinArrow('>',-28,1)
    _G.StrikeDisplaySkinSelectorRefresh=function(name) selectedSkin.Text=name end
    window:OnUnload(function()
      for _,connection in ipairs(arrowConnections) do connection:Disconnect() end
      _G.StrikeDisplaySkinSelectorRefresh=nil
      strikePort:Destroy()
    end)
    local names={'Aura','Box','Tracker','Avatar','Timer','Anti TP'}
    local keys={Aura='_StrikeAuraESP',Box='_StrikeBoxedESP',Tracker='_StrikeShowTracker',Avatar='_StrikeAvatarESP',Timer='_StrikeRagdollCountdown',['Anti TP']='_StrikeAntiTPESP'}
    local selected={}
    for name in string.gmatch(_G._StrikeESPSelection or '', '[^,]+') do if keys[name] then table.insert(selected,name) end end
    local masterOn=_G._StrikeESPOn==true
    local function applyESP()
      local pick={}
      for _,name in ipairs(selected) do pick[name]=true end
      _G._StrikeESPOn=masterOn
      _G._StrikeESPSelection=table.concat(selected,',')
      for _,name in ipairs(names) do _G[keys[name]]=masterOn and pick[name]==true end
      _G._StrikeAntiTpESP=_G._StrikeAntiTPESP
      if type(_G._AdaptESPSetEnabled) == "function" then _G._AdaptESPSetEnabled(_G._StrikeAuraESP) end
      if type(_G._StrikeSetAvatarESP) == "function" then _G._StrikeSetAvatarESP(_G._StrikeAvatarESP) end
    end
    local typesControl
    local refreshEspCards
    local masterControl=espSection:Toggle({Title='ESP',Flag='StrikePortESPOn',Default=masterOn,
      Callback=function(value)
        _G._StrikeEspTouched=true
        masterOn=value
        if (not window._loadingConfig) and value and #selected==0 then
          selected={'Box'}
          if typesControl then typesControl:Set(selected) end
          window.Flags.StrikePortESPTypes=selected
        end
        applyESP()
        if refreshEspCards then refreshEspCards() end
      end})
    typesControl=espSection:Checkboxes({Title='ESP Type',Flag='StrikePortESPTypes',Values=names,Value=selected,
      Callback=function(values)
        _G._StrikeEspTouched=true
        selected=values or {}
        if (not window._loadingConfig) and #selected>0 and not masterOn then
          masterOn=true
          masterControl:Set(true)
        end
        applyESP()
        if refreshEspCards then refreshEspCards() end
      end})
    -- ESP options: readable two-column cards inside centerW.
    typesControl.Row.Size=UDim2.new(1,0,0,146)
    if typesControl.Row.Parent and typesControl.Row.Parent:IsA('Frame') then
      typesControl.Row.Parent.Size=UDim2.new(1,0,0,147)
    end
    refreshEspCards = function()
      local pick={}
      for _,name in ipairs(selected) do pick[name]=true end
      for _,child in ipairs(typesControl.Row:GetChildren()) do
        if child:IsA('TextButton') then
          local lbl=child:FindFirstChildOfClass('TextLabel')
          local isOn=lbl and pick[lbl.Text]==true
          child.BackgroundColor3=isOn and Color3.fromRGB(22,25,34) or Color3.fromRGB(11,13,18)
          local st=child:FindFirstChildOfClass('UIStroke')
          if st then
            st.Color=isOn and Color3.fromRGB(255,255,255) or Color3.fromRGB(110,118,136)
            st.Transparency=isOn and 0.45 or 0.72
          end
        end
      end
    end
    for _,child in ipairs(typesControl.Row:GetChildren()) do
      if child:IsA('TextLabel') then
        child.Visible=false
      elseif child:IsA('TextButton') then
        local index=0
        for _,candidate in ipairs(typesControl.Row:GetChildren()) do
          if candidate:IsA('TextButton') then
            index=index+1
            if candidate==child then break end
          end
        end
        local column=(index-1)%2
        local line=math.floor((index-1)/2)
        child.Size=UDim2.new(0.5,-16,0,38)
        child.Position=UDim2.new(column*0.5,12,0,10+line*44)
        child.BackgroundColor3=Color3.fromRGB(11,13,18)
        child.BackgroundTransparency=0
        local boxFrame=child:FindFirstChildOfClass('Frame')
        if boxFrame then
          boxFrame.Size=UDim2.fromOffset(16,16)
          boxFrame.Position=UDim2.fromOffset(10,11)
        end
        local lbl=child:FindFirstChildOfClass('TextLabel')
        if lbl then
          lbl.Position=UDim2.fromOffset(34,0)
          lbl.Size=UDim2.new(1,-40,1,0)
          lbl.TextSize=12
          lbl.Font=Enum.Font.GothamMedium
        end
        local cardCorner=child:FindFirstChildOfClass('UICorner') or Instance.new('UICorner')
        cardCorner.CornerRadius=UDim.new(0,11)
        cardCorner.Parent=child
        local cardStroke=child:FindFirstChildOfClass('UIStroke') or Instance.new('UIStroke')
        cardStroke.Color=Color3.fromRGB(110,118,136)
        cardStroke.Thickness=1
        cardStroke.Transparency=0.72
        cardStroke.Parent=child
        child.MouseButton1Click:Connect(function() task.defer(refreshEspCards) end)
      end
    end
    task.defer(refreshEspCards)
    applyESP()

    local optionsSection = visualsTab:Section({ Title = "Options" })

    optionsSection:Slider({
      Title = "Max Distance",
      Flag = "StrikeMaxDist",
      Value = { Min = 100, Max = 20000, Default = 5000 },
      Step = 50,
      Callback = function(value58) visual.MaxDist = value58 end,
    })

    optionsSection:Colorpicker({
      Title = "Box Color",
      Flag = "StrikeBoxColor",
      Default = Color3.fromRGB(255, 255, 255),
      Callback = function(value59) visual.BoxColor = value59 end,
    })

    optionsSection:Toggle({
      Title = "Team Color",
      Flag = "StrikeUseTeamColor",
      Callback = function(value60) visual.UseTeamColor = value60 end,
    })

    optionsSection:Toggle({
      Title = "Team Check",
      Flag = "StrikeTeamCheck",
      Callback = function(value61) visual.TeamCheck = value61 end,
    })

    local miscTab = window:Tab({ Title = "Misc", Icon = "bolt" })

    local movementSection = miscTab:Section({ Title = "Movement" })

    movementSection:Toggle({
      Title = "Walkspeed",
      Flag = "StrikeWalkspeedOn",
      Desc = "AdjustSpeed loop",
      Callback = function(value63)
        movement.Enabled = value63
        local character = localPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if humanoid then
          humanoid.WalkSpeed = value63 and movement.Speed or 16
        end
      end,
    })

    movementSection:Slider({
      Title = "Speed",
      Flag = "StrikeWalkspeedValue",
      Value = { Min = 1, Max = 500, Default = 16 },
      Step = 1,
      Callback = function(value64) movement:AdjustSpeed(value64) end,
    })

    local configTab = window:Tab({ Title = "Config", Icon = "gear" })
    local configSection = configTab:Section({ Title = "Config" })

    configSection:Button({
      Title = "RESET ALL CONFIG",
      Callback = function()
        window:ResetAll()
        masterControl:Set(false)
        typesControl:Set({})
        skinDropdown:Set("Off")
        selected = {}
        masterOn = false
        _G._StrikeEspTouched = false
        applyESP()
        if refreshEspCards then refreshEspCards() end
        if _G.StrikeDisplaySkinSelectorRefresh then
          pcall(_G.StrikeDisplaySkinSelectorRefresh, "Off")
        end
        movement.Enabled = false
        movement:AdjustSpeed(16)
        local ch = localPlayer.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if hum then
          hum.WalkSpeed = 16
        end
        window:SetScale(0.60)
        window:SaveConfig("UglyHub_UglyHub.json")
      end,
    })

    local uiSizeControl = configSection:Stepper({
      Title = "UI Size",
      Flag = "StrikeUISize",
      Min = 0.6,
      Max = 1.5,
      Step = 0.05,
      Default = 0.60,
      Decimals = 2,
      Callback = function(v)
        window:SetScale(v)
      end,
    })

    configSection:Credits({
      Title = "STRIKE RIVALS",
      Image = "rbxassetid://81881338560719",
    })

    window:LoadConfig("UglyHub_UglyHub.json")
    -- Start at the requested size even when an older config saved 0.75.
    uiSizeControl:Set(0.60)
    if _G.StrikeDisplaySkinSelectorRefresh then
      pcall(_G.StrikeDisplaySkinSelectorRefresh, skinDropdown:Get())
    end
    applyESP()
    if refreshEspCards then refreshEspCards() end

    window:Notify({
      Title = "STRIKE RIVALS Loaded",
      Content = "STRIKE RIVALS control panel ready",
      Duration = 4,
      Icon = "shield",
    })

    v5.__win = window

    v5.__kill = {
      function()
        if connect2 then
          connect2:Disconnect()
        end
      end,
      function()
        if connect3 then
          connect3:Disconnect()
        end
      end,
      function()
        if circle then
          pcall(function() circle:Remove() end)
        end

        if circle2 then
          pcall(function() circle2:Remove() end)
        end
      end,
    }

    window:OnUnload(function()
      for index23, value68 in ipairs(v5.__kill or {}) do
        pcall(value68)
      end
    end)

    return window, v5
  end

  if not getgenv().UglyHub_Silent then
    local v114, v115 = pcall(v5.BuildHub, getgenv().UglyHubBuild or {})

    if v114 then
      getgenv().UglyHub_Loaded = true
      getgenv().UglyHub_RELOAD = nil
    else
      v2 = tostring(v115)

      local v116 = getgenv()
      v116.UglyHubLastError = v2

      warn("[STRIKE RIVALS] build failed: " .. v2)

      -- Build failures are logged to the console; no full-width red error banner.

    end
  end

  return v5
end