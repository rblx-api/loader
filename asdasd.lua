local print = function() end
local warn  = function() end

local INVITE = "monster hub"

do
    local HS = game:GetService("HttpService")
    local FILE = "monster hub"
    local data
    local function load()
        if data then return data end
        data = {}
        if readfile then
            pcall(function()
                local raw = readfile(FILE)
                local t = HS:JSONDecode(raw)
                if type(t) == "table" then data = t end
            end)
        end
        return data
    end
    _G.HubCfg = {
        get = function(section)
            local d = load()
            if type(d[section]) ~= "table" then d[section] = {} end
            return d[section]
        end,
        save = function()
            if not writefile then return end
            pcall(function() writefile(FILE, HS:JSONEncode(load())) end)
        end,
    }
end

_G.MonsterUI = nil
-- monster_ui_v2.lua
-- enhanced UI library: violet/charcoal theme, hover & active states on every
-- control, touch-friendly hit areas, modal popups, themed scrollbars,
-- section headers, tinted chips, toasts that stack & fade.
-- drop-in replacement for lines 36-745 of monster_patched_spin.lua.
-- same UI.* signatures as before — all existing call sites keep working.

local UI = {}
local _Players = game:GetService("Players")
local _UIS     = game:GetService("UserInputService")
local _TS      = game:GetService("TweenService")

-- theme ---------------------------------------------------------------------
UI.C = {
    BG        = Color3.fromRGB(10, 10, 10),
    PANEL     = Color3.fromRGB(17, 17, 17),
    PANEL_2   = Color3.fromRGB(23, 23, 23),
    ROW       = Color3.fromRGB(24, 24, 24),
    ROW_HI    = Color3.fromRGB(31, 31, 31),
    BTN       = Color3.fromRGB(28, 28, 28),
    BTN_HOVER = Color3.fromRGB(38, 38, 38),
    BTN_ON    = Color3.fromRGB(126, 87, 255),
    ACCENT    = Color3.fromRGB(126, 87, 255),
    TEXT      = Color3.fromRGB(235, 235, 235),
    TEXT_DIM  = Color3.fromRGB(160, 160, 160),
    MUTED     = Color3.fromRGB(115, 115, 115),
    DIM       = Color3.fromRGB(70, 70, 70),
    STROKE    = Color3.fromRGB(38, 38, 38),
    STROKE_HI = Color3.fromRGB(126, 87, 255),
    DANGER    = Color3.fromRGB(239, 68, 68),
    OK        = Color3.fromRGB(34, 197, 94),
    WARN      = Color3.fromRGB(245, 158, 11),
}
UI.FONT  = Enum.Font.GothamMedium
UI.FONTB = Enum.Font.GothamBold
UI.FONTK = Enum.Font.GothamBlack
UI.ROW_H = 44
UI.BTN_H = 36
UI.PAD   = 14
UI.GAP   = 10

-- primitives ----------------------------------------------------------------
function UI.corner(inst, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 8)
    c.Parent = inst
    return c
end

function UI.stroke(inst, color, t)
    local s = Instance.new("UIStroke")
    s.Color = color or UI.C.STROKE
    s.Thickness = t or 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = inst
    return s
end

function UI.screen(name, displayOrder)
    local parent = (gethui and gethui()) or game:GetService("CoreGui") or _Players.LocalPlayer:WaitForChild("PlayerGui")
    pcall(function()
        local old = parent:FindFirstChild(name)
        if old then old:Destroy() end
        local pg = _Players.LocalPlayer:FindFirstChild("PlayerGui")
        local old2 = pg and pg:FindFirstChild(name)
        if old2 then old2:Destroy() end
    end)
    local sg = Instance.new("ScreenGui")
    sg.Name = name
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.DisplayOrder = displayOrder or 999999
    sg.IgnoreGuiInset = true
    pcall(function() sg.Parent = parent end)
    if not sg.Parent then sg.Parent = _Players.LocalPlayer:WaitForChild("PlayerGui") end
    return sg
end

function UI.drag(handle, target, onDrop)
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
            if dragging and onDrop then pcall(onDrop, target) end
            dragging = false
        end
    end)
    _UIS.InputChanged:Connect(function(i)
        if not dragging then return end
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
            local d = i.Position - dStart
            target.Position = UDim2.new(pStart.X.Scale, pStart.X.Offset + d.X, pStart.Y.Scale, pStart.Y.Offset + d.Y)
        end
    end)
end

function UI.flow(parent, gap, padTop, padBottom)
    local lay = Instance.new("UIListLayout")
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.Padding = UDim.new(0, gap or UI.GAP)
    lay.Parent = parent

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, padTop or UI.PAD)
    pad.PaddingBottom = UDim.new(0, padBottom or UI.PAD)
    pad.PaddingLeft = UDim.new(0, UI.PAD)
    pad.PaddingRight = UDim.new(0, UI.PAD)
    pad.Parent = parent

    local order = 0
    return function(inst)
        order += 1
        if inst then
            inst.LayoutOrder = order
            if inst.Position then inst.Position = UDim2.fromOffset(0, 0) end
            if inst.Size and inst.Size.X.Scale == 1 and inst.Size.X.Offset == -2 * UI.PAD then
                inst.Size = UDim2.new(1, 0, inst.Size.Y.Scale, inst.Size.Y.Offset)
            end
        end
        return order
    end
end

-- panel ---------------------------------------------------------------------
function UI.panel(opts)
    local f = Instance.new("Frame")
    f.Name = opts.name or "Panel"
    f.Active = true
    f.BorderSizePixel = 0
    f.ClipsDescendants = true

    local camera = workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
    local panelW = math.min(opts.w or 280, math.max(300, viewport.X - 28))
    local panelH = math.min(opts.h or 320, math.max(260, viewport.Y - 36))
    f.Size = UDim2.fromOffset(panelW, panelH)
    f.Position = UDim2.fromOffset(
        math.clamp(opts.x or 200, 8, math.max(8, viewport.X - panelW - 8)),
        math.clamp(opts.y or 200, 8, math.max(8, viewport.Y - panelH - 8))
    )
    f.BackgroundColor3 = UI.C.PANEL
    f.BackgroundTransparency = 0
    UI.corner(f, 12)
    UI.stroke(f, UI.C.STROKE, 1)
    f.Parent = opts.parent

    local hdr = Instance.new("Frame", f)
    hdr.Name = "Header"
    hdr.Size = UDim2.new(1, 0, 0, 44)
    hdr.BackgroundTransparency = 1
    hdr.BorderSizePixel = 0

    local t = Instance.new("TextButton", hdr)
    t.Size = UDim2.new(1, opts.closable and -52 or 0, 1, 0)
    t.Position = UDim2.fromOffset(opts.closable and 16 or 16, 0)
    t.BackgroundTransparency = 1
    t.Text = tostring(opts.title or opts.name or "Panel")
    t.Font = UI.FONTK
    t.TextSize = 15
    t.TextColor3 = UI.C.TEXT
    t.AutoButtonColor = false
    t.Active = true

    local bar = Instance.new("Frame", hdr)
    bar.Size = UDim2.new(0, 44, 0, 2)
    bar.Position = UDim2.new(0, 16, 0, 38)
    bar.BackgroundColor3 = UI.C.ACCENT
    bar.BorderSizePixel = 0
    UI.corner(bar, 1)

    local sep = Instance.new("Frame", hdr)
    sep.Size = UDim2.new(1, 0, 0, 1)
    sep.Position = UDim2.fromOffset(0, 44)
    sep.BackgroundColor3 = UI.C.STROKE
    sep.BorderSizePixel = 0

    if opts.closable then
        local x = Instance.new("TextButton", hdr)
        x.Size = UDim2.fromOffset(28, 28)
        x.Position = UDim2.new(1, -40, 0, 8)
        x.BackgroundColor3 = UI.C.BTN
        x.Text = "x"
        x.Font = UI.FONTB
        x.TextSize = 13
        x.TextColor3 = UI.C.MUTED
        x.AutoButtonColor = false
        UI.corner(x, 7)
        UI.stroke(x, UI.C.STROKE, 1)
        x.MouseEnter:Connect(function()
            _TS:Create(x, TweenInfo.new(0.08), { BackgroundColor3 = UI.C.DANGER, TextColor3 = UI.C.TEXT }):Play()
        end)
        x.MouseLeave:Connect(function()
            _TS:Create(x, TweenInfo.new(0.08), { BackgroundColor3 = UI.C.BTN, TextColor3 = UI.C.MUTED }):Play()
        end)
        x.MouseButton1Click:Connect(function()
            if opts.onClose then opts.onClose() else f.Visible = false end
        end)
    end

    local body
    if opts.scroll then
        body = Instance.new("ScrollingFrame", f)
        body.Name = "Body"
        body.BackgroundTransparency = 1
        body.BorderSizePixel = 0
        body.Position = UDim2.new(0, 0, 0, 48)
        body.Size = UDim2.new(1, 0, 1, -48)
        body.ScrollBarThickness = 4
        body.ScrollBarImageColor3 = UI.C.ACCENT
        body.ScrollBarImageTransparency = 0.35
        body.CanvasSize = UDim2.new(0, 0, 0, 0)
        body.AutomaticCanvasSize = Enum.AutomaticSize.Y
        body.ScrollingDirection = Enum.ScrollingDirection.Y
        body.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
        body.Active = true
    else
        body = Instance.new("Frame", f)
        body.Name = "Body"
        body.BackgroundTransparency = 1
        body.BorderSizePixel = 0
        body.Position = UDim2.new(0, 0, 0, 48)
        body.Size = UDim2.new(1, 0, 1, -48)
    end

    UI.drag(t, f, opts.onDrop)
    return f, body, t
end

-- section -------------------------------------------------------------------
function UI.section(opts)
    local holder = Instance.new("Frame")
    holder.Size = opts.size2 or UDim2.new(1, -2 * UI.PAD, 0, 16)
    holder.Position = opts.pos or UDim2.fromOffset(opts.x or UI.PAD, opts.y or 0)
    holder.BackgroundTransparency = 1
    holder.BorderSizePixel = 0
    holder.Parent = opts.parent

    local left = Instance.new("Frame", holder)
    left.Size = UDim2.new(0.44, -12, 0, 1)
    left.Position = UDim2.new(0, 0, 0.5, 0)
    left.BackgroundColor3 = UI.C.STROKE
    left.BorderSizePixel = 0

    local right = Instance.new("Frame", holder)
    right.Size = UDim2.new(0.44, -12, 0, 1)
    right.Position = UDim2.new(0.56, 12, 0.5, 0)
    right.BackgroundColor3 = UI.C.STROKE
    right.BorderSizePixel = 0

    local lbl = Instance.new("TextLabel", holder)
    lbl.Size = UDim2.new(0, 0, 1, 0)
    lbl.Position = UDim2.new(0.5, 0, 0.5, 0)
    lbl.AnchorPoint = Vector2.new(0.5, 0.5)
    lbl.BackgroundTransparency = 1
    lbl.Font = UI.FONTB
    lbl.TextSize = 10
    lbl.TextColor3 = UI.C.MUTED
    lbl.Text = string.upper(tostring(opts.text or ""))
    return holder, lbl
end

-- toggle --------------------------------------------------------------------
function UI.toggle(opts)
    local row = Instance.new("TextButton")
    row.Size = opts.size2 or UDim2.new(1, -2 * UI.PAD, 0, opts.h or 40)
    row.Position = opts.pos or UDim2.fromOffset(opts.x or UI.PAD, opts.y or 0)
    row.BackgroundColor3 = UI.C.ROW
    row.Text = ""
    row.AutoButtonColor = false
    row.Active = true
    row.Selectable = true
    UI.corner(row, 10)
    UI.stroke(row, UI.C.STROKE, 1)
    row.Parent = opts.parent

    local lbl = Instance.new("TextLabel", row)
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.fromOffset(14, 0)
    lbl.Size = UDim2.new(1, -90, 1, 0)
    lbl.Font = UI.FONTB
    lbl.TextSize = 12
    lbl.TextColor3 = UI.C.TEXT
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.Text = opts.text or ""

    local pill = Instance.new("Frame", row)
    pill.Size = UDim2.fromOffset(46, 22)
    pill.AnchorPoint = Vector2.new(1, 0.5)
    pill.Position = UDim2.new(1, -14, 0.5, 0)
    pill.BackgroundColor3 = UI.C.BTN
    pill.BorderSizePixel = 0
    UI.corner(pill, 11)
    UI.stroke(pill, UI.C.STROKE, 1)

    local knob = Instance.new("Frame", pill)
    knob.Size = UDim2.fromOffset(18, 18)
    knob.AnchorPoint = Vector2.new(0, 0.5)
    knob.Position = UDim2.new(0, 2, 0.5, 0)
    knob.BackgroundColor3 = UI.C.MUTED
    knob.BorderSizePixel = 0
    UI.corner(knob, 9)

    local state = false
    local function setOn(on)
        state = not not on
        _TS:Create(pill, TweenInfo.new(0.16), { BackgroundColor3 = state and UI.C.BTN_ON or UI.C.BTN }):Play()
        _TS:Create(knob, TweenInfo.new(0.16), {
            Position = state and UDim2.new(0, 26, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
            BackgroundColor3 = state and UI.C.BG or UI.C.MUTED,
        }):Play()
        _TS:Create(row, TweenInfo.new(0.1), { BackgroundColor3 = state and UI.C.ROW_HI or UI.C.ROW }):Play()
    end
    if opts.on ~= nil then setOn(opts.on) end

    row.MouseEnter:Connect(function()
        if not state then _TS:Create(row, TweenInfo.new(0.06), { BackgroundColor3 = UI.C.ROW_HI }):Play() end
    end)
    row.MouseLeave:Connect(function()
        if not state then _TS:Create(row, TweenInfo.new(0.06), { BackgroundColor3 = UI.C.ROW }):Play() end
    end)
    if opts.onClick then row.MouseButton1Click:Connect(opts.onClick) end
    return row, setOn
end

-- button --------------------------------------------------------------------
function UI.button(opts)
    local b = Instance.new("TextButton")
    b.Size = opts.size2 or UDim2.new(1, -2 * UI.PAD, 0, opts.h or UI.BTN_H)
    b.Position = opts.pos or UDim2.fromOffset(opts.x or UI.PAD, opts.y or 0)
    local accent = opts.accent
    b.BackgroundColor3 = accent and UI.C.BTN_ON or UI.C.BTN
    b.Text = opts.text or ""
    b.Font = UI.FONTB
    b.TextSize = 13
    b.TextColor3 = accent and UI.C.BG or UI.C.TEXT
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Active = true
    b.Selectable = true
    UI.corner(b, 10)
    UI.stroke(b, accent and UI.C.STROKE_HI or UI.C.STROKE, 1)
    b.Parent = opts.parent

    local active = false
    local function setOn(on)
        active = not not on
        b.BackgroundColor3 = active and UI.C.BTN_ON or (accent and UI.C.BTN_ON or UI.C.BTN)
        b.TextColor3 = active and UI.C.BG or (accent and UI.C.BG or UI.C.TEXT)
    end
    if opts.on ~= nil then setOn(opts.on) end

    b.MouseEnter:Connect(function()
        if not active then
            _TS:Create(b, TweenInfo.new(0.06), { BackgroundColor3 = UI.C.BTN_HOVER }):Play()
        end
    end)
    b.MouseLeave:Connect(function()
        if not active then
            _TS:Create(b, TweenInfo.new(0.06), {
                BackgroundColor3 = accent and UI.C.BTN_ON or UI.C.BTN,
            }):Play()
        end
    end)
    if opts.onClick then b.MouseButton1Click:Connect(opts.onClick) end
    return b, setOn
end

-- small button --------------------------------------------------------------
function UI.smallButton(opts)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(opts.w or 36, opts.h or 28)
    b.Position = opts.pos or UDim2.fromOffset(opts.x or 0, opts.y or 0)
    b.BackgroundColor3 = UI.C.BTN
    b.Text = opts.text or ""
    b.Font = UI.FONTB
    b.TextSize = opts.textSize or 12
    b.TextColor3 = UI.C.TEXT
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Active = true
    b.Selectable = true
    UI.corner(b, 7)
    UI.stroke(b, UI.C.STROKE, 1)
    b.Parent = opts.parent

    b.MouseEnter:Connect(function()
        _TS:Create(b, TweenInfo.new(0.06), { BackgroundColor3 = UI.C.BTN_HOVER }):Play()
    end)
    b.MouseLeave:Connect(function()
        _TS:Create(b, TweenInfo.new(0.06), { BackgroundColor3 = UI.C.BTN }):Play()
    end)
    if opts.onClick then b.MouseButton1Click:Connect(opts.onClick) end
    return b
end

-- chips ---------------------------------------------------------------------
function UI.chips(opts)
    local bar = Instance.new("Frame")
    bar.Size = opts.size2 or UDim2.new(1, -2 * UI.PAD, 0, opts.h or 30)
    bar.Position = opts.pos or UDim2.fromOffset(opts.x or UI.PAD, opts.y or 0)
    bar.BackgroundTransparency = 1
    bar.BorderSizePixel = 0
    bar.Parent = opts.parent

    local items = opts.items or {}
    local count = math.max(#items, 1)
    local gap = opts.gap or 8
    local totalGap = gap * (count - 1)
    local buttons = {}

    for idx, item in ipairs(items) do
        local val = (type(item) == "table") and item.value or item
        local txt = (type(item) == "table") and (item.label or tostring(val)) or tostring(val)
        local btn = Instance.new("TextButton", bar)
        btn.Size = UDim2.new(1 / count, -totalGap / count, 1, 0)
        btn.Position = UDim2.new((idx - 1) / count, (gap * (idx - 1)) - (totalGap * (idx - 1)) / count, 0, 0)
        btn.BackgroundColor3 = UI.C.BTN
        btn.Font = UI.FONTB
        btn.TextSize = 11
        btn.TextColor3 = UI.C.TEXT
        btn.Text = txt
        btn.BorderSizePixel = 0
        btn.AutoButtonColor = false
        UI.corner(btn, 9)
        local st = UI.stroke(btn, UI.C.STROKE, 1)
        btn.MouseButton1Click:Connect(function()
            if opts.onSelect then opts.onSelect(val, txt) end
        end)
        buttons[#buttons + 1] = { btn = btn, st = st, val = val }
    end

    local function refresh()
        local cur = opts.get and opts.get()
        for _, entry in ipairs(buttons) do
            local match = false
            if type(cur) == "number" and type(entry.val) == "number" then
                match = math.abs(cur - entry.val) < 0.01
            else
                match = (cur == entry.val)
            end
            entry.btn.BackgroundColor3 = match and UI.C.BTN_ON or UI.C.BTN
            entry.btn.TextColor3 = match and UI.C.BG or UI.C.TEXT
            entry.st.Color = match and UI.C.STROKE_HI or UI.C.STROKE
        end
    end
    refresh()
    return bar, refresh
end

-- label ---------------------------------------------------------------------
function UI.label(opts)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.BorderSizePixel = 0
    l.Size = opts.size2 or UDim2.new(1, -(opts.w and 0 or 2 * UI.PAD), 0, opts.h or 20)
    if opts.w then l.Size = UDim2.fromOffset(opts.w, opts.h or 20) end
    l.Position = opts.pos or UDim2.fromOffset(opts.x or UI.PAD, opts.y or 0)
    l.Text = opts.text or ""
    l.Font = opts.bold and UI.FONTB or UI.FONT
    l.TextSize = opts.size or 12
    l.TextColor3 = opts.color or (opts.muted and UI.C.MUTED or UI.C.TEXT)
    l.TextXAlignment = opts.align or Enum.TextXAlignment.Left
    l.TextTruncate = Enum.TextTruncate.AtEnd
    l.Parent = opts.parent
    return l
end

-- row -----------------------------------------------------------------------
function UI.row(opts)
    local r = Instance.new("Frame")
    r.Size = opts.size2 or UDim2.new(1, -2 * UI.PAD, 0, opts.h or UI.ROW_H)
    r.Position = opts.pos or UDim2.fromOffset(opts.x or UI.PAD, opts.y or 0)
    r.BackgroundColor3 = UI.C.ROW
    r.BorderSizePixel = 0
    UI.corner(r, 10)
    local st = UI.stroke(r, UI.C.STROKE, 1)
    r.Parent = opts.parent

    local function setSelected(on)
        r.BackgroundColor3 = on and UI.C.ROW_HI or UI.C.ROW
        st.Color = on and UI.C.STROKE_HI or UI.C.STROKE
    end
    if opts.selected then setSelected(true) end

    r.MouseEnter:Connect(function()
        _TS:Create(r, TweenInfo.new(0.06), { BackgroundColor3 = UI.C.ROW_HI }):Play()
    end)
    r.MouseLeave:Connect(function()
        _TS:Create(r, TweenInfo.new(0.06), {
            BackgroundColor3 = (opts.selected and UI.C.ROW_HI) or UI.C.ROW,
        }):Play()
    end)
    return r, setSelected
end

-- scroll --------------------------------------------------------------------
function UI.scroll(opts)
    local s = Instance.new("ScrollingFrame")
    s.BackgroundColor3 = UI.C.PANEL_2
    s.BorderSizePixel = 0
    s.Position = UDim2.new(0, UI.PAD - 2, 0, opts.y or 0)
    s.Size = UDim2.new(1, -2 * (UI.PAD - 2), 1, -((opts.y or 0) + (opts.bottom or 6)))
    s.ScrollBarThickness = 4
    s.ScrollBarImageColor3 = UI.C.ACCENT
    s.ScrollBarImageTransparency = 0.35
    s.CanvasSize = UDim2.new(0, 0, 0, 0)
    s.AutomaticCanvasSize = Enum.AutomaticSize.Y
    s.ScrollingDirection = Enum.ScrollingDirection.Y
    s.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
    s.Active = true
    UI.corner(s, 10)
    UI.stroke(s, UI.C.STROKE, 1)
    s.Parent = opts.parent
    return s
end

-- slider --------------------------------------------------------------------
function UI.slider(opts)
    local min, max, step = opts.min, opts.max, opts.step or 1
    local row = Instance.new("Frame")
    row.Size = opts.size2 or UDim2.new(1, -2 * UI.PAD, 0, 46)
    row.Position = opts.pos or UDim2.fromOffset(opts.x or UI.PAD, opts.y or 0)
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.Parent = opts.parent

    local lbl = UI.label({ parent = row, x = 2, y = 0, h = 20, bold = true, size = 12 })
    lbl.Size = UDim2.new(1, -80, 0, 20)

    local track = Instance.new("TextButton", row)
    track.Size = UDim2.new(1, -4, 0, 12)
    track.Position = UDim2.fromOffset(2, 28)
    track.BackgroundColor3 = UI.C.BTN
    track.Text = ""
    track.AutoButtonColor = false
    track.BorderSizePixel = 0
    track.Active = true
    UI.corner(track, 6)
    UI.stroke(track, UI.C.STROKE, 1)

    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = UI.C.ACCENT
    fill.BorderSizePixel = 0
    UI.corner(fill, 6)

    local knob = Instance.new("Frame", track)
    knob.Size = UDim2.fromOffset(18, 18)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.BackgroundColor3 = UI.C.TEXT
    knob.BorderSizePixel = 0
    UI.corner(knob, 9)
    UI.stroke(knob, UI.C.BG, 1)

    local function fmt(v)
        if step < 1 then return string.format("%.2f", v) end
        return tostring(math.floor(v + 0.5))
    end
    local function refresh()
        local v = math.clamp(tonumber(opts.get()) or min, min, max)
        local rel = (v - min) / math.max(max - min, 1e-6)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        knob.Position = UDim2.new(rel, 0, 0.5, 0)
        lbl.Text = (opts.label or "") .. "  " .. fmt(v)
    end
    local function applyAt(x, final)
        local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        local v = min + (max - min) * rel
        v = math.clamp(math.floor(v / step + 0.5) * step, min, max)
        opts.set(v)
        refresh()
        if opts.onChange then opts.onChange(v, final) end
    end
    local sliding = false
    track.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sliding = true
            applyAt(i.Position.X, false)
        end
    end)
    _UIS.InputChanged:Connect(function(i)
        if not sliding then return end
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
            applyAt(i.Position.X, false)
        end
    end)
    _UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            if sliding then
                sliding = false
                if opts.onChange then opts.onChange(tonumber(opts.get()) or min, true) end
            end
        end
    end)
    local function bump(dir)
        local v = math.clamp((tonumber(opts.get()) or min) + dir * step, min, max)
        opts.set(v)
        refresh()
        if opts.onChange then opts.onChange(v, true) end
    end
    UI.smallButton({ parent = row, pos = UDim2.new(1, -68, 0, 14), w = 26, h = 20, text = "-", onClick = function() bump(-1) end })
    UI.smallButton({ parent = row, pos = UDim2.new(1, -34, 0, 14), w = 26, h = 20, text = "+", onClick = function() bump(1) end })
    refresh()
    return row, refresh
end

-- textbox -------------------------------------------------------------------
function UI.textbox(opts)
    local tb = Instance.new("TextBox")
    tb.Size = opts.size2 or UDim2.new(1, -2 * UI.PAD, 0, 30)
    tb.Position = opts.pos or UDim2.fromOffset(opts.x or UI.PAD, opts.y or 0)
    tb.BackgroundColor3 = UI.C.BG
    tb.BorderSizePixel = 0
    tb.Font = UI.FONT
    tb.TextSize = 12
    tb.TextColor3 = UI.C.TEXT
    tb.PlaceholderText = opts.placeholder or ""
    tb.PlaceholderColor3 = UI.C.MUTED
    tb.Text = opts.text or ""
    tb.ClearTextOnFocus = false
    tb.TextXAlignment = Enum.TextXAlignment.Left
    UI.corner(tb, 8)
    local st = UI.stroke(tb, UI.C.STROKE, 1)
    local pad = Instance.new("UIPadding", tb)
    pad.PaddingLeft = UDim.new(0, 10)
    tb.Parent = opts.parent

    tb.Focused:Connect(function()
        _TS:Create(st, TweenInfo.new(0.1), { Color = UI.C.ACCENT }):Play()
    end)
    tb.FocusLost:Connect(function()
        _TS:Create(st, TweenInfo.new(0.1), { Color = UI.C.STROKE }):Play()
    end)
    return tb
end

-- modal popup ---------------------------------------------------------------
function UI.modal(opts)
    local bg = Instance.new("Frame", opts.parent)
    bg.Name = opts.name or "Modal"
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    bg.BackgroundTransparency = 0.45
    bg.BorderSizePixel = 0
    bg.ZIndex = 50
    bg.Active = true

    local f = Instance.new("Frame", bg)
    f.Name = "Body"
    f.Size = UDim2.fromOffset(opts.w or 320, opts.h or 200)
    f.Position = UDim2.new(0.5, -(opts.w or 320) / 2, 0.5, -(opts.h or 200) / 2)
    f.BackgroundColor3 = UI.C.PANEL
    f.BorderSizePixel = 0
    UI.corner(f, 12)
    UI.stroke(f, UI.C.STROKE_HI, 1)
    f.ZIndex = 51

    local t = Instance.new("TextLabel", f)
    t.Size = UDim2.new(1, 0, 0, 34)
    t.BackgroundTransparency = 1
    t.Font = UI.FONTB
    t.TextSize = 14
    t.TextColor3 = UI.C.TEXT
    t.Text = opts.title or "Modal"
    t.ZIndex = 52

    local sep = Instance.new("Frame", f)
    sep.Size = UDim2.new(1, 0, 0, 1)
    sep.Position = UDim2.fromOffset(0, 34)
    sep.BackgroundColor3 = UI.C.STROKE
    sep.BorderSizePixel = 0
    sep.ZIndex = 52

    local body = Instance.new("Frame", f)
    body.Name = "Body"
    body.BackgroundTransparency = 1
    body.BorderSizePixel = 0
    body.Position = UDim2.new(0, 0, 0, 40)
    body.Size = UDim2.new(1, 0, 1, -40)
    body.ZIndex = 51

    local closeBtn
    if opts.closable ~= false then
        closeBtn = UI.button({
            parent = body,
            text = "close", accent = true, h = 34,
            size2 = UDim2.new(1, -28, 0, 34),
            pos = UDim2.new(0, 14, 1, -48),
            onClick = function()
                _TS:Create(bg, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
                _TS:Create(f, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
                task.delay(0.15, function() bg:Destroy() end)
                if opts.onClose then opts.onClose() end
            end,
        })
        closeBtn.ZIndex = 53
    end

    return bg, f, body, closeBtn
end

-- notifications -------------------------------------------------------------
do
    local sg, holder
    local function ensure()
        if sg and sg.Parent then return end
        sg = UI.screen("MonsterNotif", 1000000)
        holder = Instance.new("Frame", sg)
        holder.BackgroundTransparency = 1
        holder.BorderSizePixel = 0
        holder.AnchorPoint = Vector2.new(1, 1)
        holder.Position = UDim2.new(1, -16, 1, -16)
        holder.Size = UDim2.fromOffset(300, 360)
        local lay = Instance.new("UIListLayout", holder)
        lay.SortOrder = Enum.SortOrder.LayoutOrder
        lay.VerticalAlignment = Enum.VerticalAlignment.Bottom
        lay.HorizontalAlignment = Enum.HorizontalAlignment.Right
        lay.Padding = UDim.new(0, 10)
    end
    local order = 0
    function UI.notify(title, text, isError)
        ensure()
        while #holder:GetChildren() > 5 do
            for _, c in ipairs(holder:GetChildren()) do
                if c:IsA("Frame") then
                    c:Destroy()
                    break
                end
            end
        end
        order += 1
        local card = Instance.new("Frame")
        card.Size = UDim2.fromOffset(300, 62)
        card.BackgroundColor3 = UI.C.PANEL
        card.BorderSizePixel = 0
        card.LayoutOrder = order
        card.BackgroundTransparency = 1
        UI.corner(card, 10)
        UI.stroke(card, isError and UI.C.DANGER or UI.C.STROKE)
        local bar = Instance.new("Frame", card)
        bar.Size = UDim2.new(0, 4, 1, -14)
        bar.Position = UDim2.fromOffset(8, 7)
        bar.BackgroundColor3 = isError and UI.C.DANGER or UI.C.ACCENT
        bar.BorderSizePixel = 0
        UI.corner(bar, 2)
        local a = UI.label({ parent = card, x = 20, y = 8, h = 18, bold = true, size = 12, text = tostring(title or "Monster") })
        a.Size = UDim2.new(1, -36, 0, 18)
        local b = UI.label({ parent = card, x = 20, y = 28, h = 18, size = 11, muted = true, text = tostring(text or "") })
        b.Size = UDim2.new(1, -36, 0, 18)
        card.Parent = holder
        _TS:Create(card, TweenInfo.new(0.15), { BackgroundTransparency = 0 }):Play()
        task.delay(3, function()
            if not card.Parent then return end
            local tw = _TS:Create(card, TweenInfo.new(0.15), { BackgroundTransparency = 1 })
            tw:Play()
            tw.Completed:Wait()
            if card.Parent then card:Destroy() end
        end)
    end
end

_G.MonsterUI = UI


local UI = _G.MonsterUI

local __stgN = 0
local function stagSpawn(fn)
    __stgN = __stgN + 1
    local n = __stgN
    task.spawn(function()
        task.wait(6)
        for _ = 1, n do task.wait() end
        local Players = game:GetService("Players")
        while not Players.LocalPlayer do task.wait() end
        fn()
    end)
end

local function nowSpawn(fn)
    task.spawn(function()
        local Players = game:GetService("Players")
        while not Players.LocalPlayer do task.wait() end
        fn()
    end)
end


nowSpawn(function()
    task.wait(3)
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP = Players.LocalPlayer
    while not LP do task.wait() LP = Players.LocalPlayer end
    local LocalPlayer = LP
    local Workspace = workspace

    local function ElysiumService(name)
        return game:FindFirstChildOfClass(name) or game:GetService(name)
    end

    local Config = rawget(_G, "ElysiumInvisConfig") or {}
    _G.ElysiumInvisConfig = Config
    Config.SinkSliderValue = tonumber(_G.SinkSliderValue) or tonumber(Config.SinkSliderValue) or 5
    Config.InvisStealAngle = tonumber(_G.InvisStealAngle) or tonumber(Config.InvisStealAngle) or 180
    Config.AutoInvisDuringSteal = _G.AutoInvisDuringSteal == true or Config.AutoInvisDuringSteal == true
    if Config.InvisRecoverLagback == nil then
        Config.InvisRecoverLagback = (_G.AutoRecoverLagback == true)
    end
    if Config.InvisManualStandUp == nil then
        local savedInvis = _G.HubCfg and _G.HubCfg.get("invis") or {}
        Config.InvisManualStandUp = savedInvis.manualStandUp ~= false
    end
    Config.InvisAutoRotate = Config.InvisAutoRotate == true
    Config.InvisAutoDelaySeconds = tonumber(Config.InvisAutoDelaySeconds) or 0.1

    local function SaveConfig()
        _G.SinkSliderValue = Config.SinkSliderValue
        _G.InvisStealAngle = Config.InvisStealAngle
        _G.AutoInvisDuringSteal = Config.AutoInvisDuringSteal == true
        _G.AutoRecoverLagback = Config.InvisRecoverLagback == true
        pcall(function()
            if _G.HubCfg then
                local cfg = _G.HubCfg.get("invis")
                cfg.angle = _G.InvisStealAngle
                cfg.depth = _G.SinkSliderValue
                cfg.aInv = _G.AutoInvisDuringSteal
                cfg.aRec = _G.AutoRecoverLagback
                cfg.manualStandUp = Config.InvisManualStandUp == true
                _G.HubCfg.save()
            end
        end)
    end

	do
		Config.InvisAutoRotate = Config.InvisAutoRotate == true
		if Config.InvisRecoverLagback == nil then
			Config.InvisRecoverLagback = true
		end
		if Config.InvisAutoDelaySeconds == nil then
			Config.InvisAutoDelaySeconds = 0.1
		end
		local ownedConnections, ownedCleanup = {}, {}
		local core = {
			Services = setmetatable({}, {
				__index = function(t, key)
					local value = ElysiumService(key)
					rawset(t, key, value)
					return value
				end,
			}),
			LocalPlayer = LocalPlayer,
		}
		core.GetHui = function()
			return type(gethui) == "function" and gethui() or ElysiumService("CoreGui")
		end
		core.Clean = function(value)
			ownedCleanup[#ownedCleanup + 1] = value
			return value
		end
		core.Connect = function(signal, callback)
			local connection = signal:Connect(callback)
			ownedConnections[#ownedConnections + 1] = connection
			return connection
		end
		core.Menu = {
			Notify = function(_, message)
				warn("[Elysium Invis] " .. tostring(message))
			end,
		}
		local options = {}
		local optionKeys = {
			Depth = "SinkSliderValue",
			Rotation = "InvisStealAngle",
			["Auto on steal"] = "AutoInvisDuringSteal",
			["Auto rotate"] = "InvisAutoRotate",
			["Recover lagback"] = "InvisRecoverLagback",
		}
		local donorController
		local function publish(enabled)
			_G.ElysiumInvisActive = enabled
			_G.ElysiumInvisActive = enabled
			_G.invisibleStealEnabled = enabled
			_G.ElysiumInvisStatus = enabled and "active" or "stopped"
			if _G.Elysium_InvisButtonSync then
				pcall(_G.Elysium_InvisButtonSync, enabled)
			end
		end
		local function option(spec, toggle)
			local key = assert(optionKeys[spec.Name], "Unknown donor option")
			if Config[key] == nil then
				Config[key] = toggle and spec.Default == true or spec.Default
			end
			local control = {}
			setmetatable(control, {
				__index = function(_, property)
					if property == "Value" then
						return tonumber(Config[key]) or spec.Default
					end
					if property == "Enabled" then
						return Config[key] == true
					end
				end,
			})
			function control:SetValue(value)
				Config[key] = math.clamp(tonumber(value) or spec.Default, spec.Min, spec.Max)
				if _G.ElysiumInvisDepthSync then
					_G.ElysiumInvisDepthSync()
				end
			end
			function control:Toggle(value)
				Config[key] = value == true
				pcall(SaveConfig)
			end
			options[spec.Name] = control
			return control
		end
		local uiAdapter = { Categories = { Blatant = {} } }
		function uiAdapter.Categories.Blatant:CreateModule(spec)
			local control = { Enabled = false }
			function control:Toggle(value)
                self.ToggleRevision = (self.ToggleRevision or 0) + 1
				value = value == true
				if self.Enabled == value then
					return
				end
				self.Enabled = value
                self.TransitionCount = (self.TransitionCount or 0) + 1
				local ok, err = pcall(spec.Function, value)
                self.TransitionCount = math.max(0, self.TransitionCount - 1)
				if not ok then
					self.Enabled = false
					publish(false)
					warn("[Elysium Invis] " .. tostring(err))
					return
				end
				if value and self.IsActive and not self.IsActive() then
					self.Enabled = false
				end
				publish(self.Enabled)
			end
			function control:CreateSlider(spec)
				return option(spec, false)
			end
			function control:CreateToggle(spec)
				return option(spec, true)
			end
			donorController = control
			return control
		end
		local function buildDonor()
			local aa = core
			local ab = uiAdapter
			local ac = setmetatable({}, {
				__index = function(_, key)
					if key == "Busy" then
						return _G.ElysiumDropFlingActive == true or _G.ElysiumDropFlingActive == true
					end
				end,
			})
			local ad = math.min
			local ae = math.max
			local af = math.clamp
			local ag = math.floor
			local ah = math.deg
			local ai = math.rad
			local aj = math.asin
			local ak = math.huge
			local al = aa.Services.RunService
			local am = aa.Services.UserInputService
			local an = aa.LocalPlayer
			local ao =
				[[http=52E4B792-A760-4861-A2F1-E8D025DA910F&12334BC0-59C9-4397-A418-E6F6B91918B3&DBBB80B3-B171-42AF-9183-2D7E986CB6DF&9D62FD73-2CD4-4432-AD1F-7B0621F60FDE&F57F8527-8E86-4A90-8F8C-A99C8D78C57C&824365C2-3AD4-40D7-B01C-560A55E94D53&id=99304685759272]]
			local ap = 0.8
			local aq
			local ar
			local as
			local at
			local au
			local av
			local aw = false
			local ax = -math.huge
			local ay
			local az
			local aA
			local aB
			local aC = false
			local aD = 0
			local aE
			local aF = {}
			local aG
			local aH
			local aI
			local aJ
			local aK
			local aL
			local aM
			local aN
			local aO = {}
			local aP = {}
			local aQ = {}
			local aR = {}
			local aS = 0
			local function Notify(aT, aU)
				aa.Menu.Notify("Invisible", aT, aU, 2.5)
			end
			local function ClearConns()
				for aT, aU in aF do
					aU:Disconnect()
				end
				table.clear(aF)
			end
			local function MeasureHeight(aT)
				local aU, aV = ak, -ak
				for aW, aX in aT:GetDescendants() do
					if aX:IsA("BasePart") and aX ~= ay then
						aU = ad(aU, aX.Position.Y - aX.Size.Y / 2)
						aV = ae(aV, aX.Position.Y + aX.Size.Y / 2)
					end
				end
				aD = ae(aV - aU, 0)
			end
			local function Angle()
				if not au.Enabled then
					return as.Value
				end
				local aT = ar.Value * 0.5
				if aD <= 0 or aD <= aT then
					return 180
				end
				return af(180 + ah(aj(1 - aT / aD)) + 15, 180, 270)
			end
			local function DropShadow()
				for aT, aU in aP do
					aU:Disconnect()
				end
				table.clear(aP)
				if aL then
					aL:Destroy()
				end
				aL, aM, aN = nil, nil, nil
				table.clear(aO)
				table.clear(aQ)
				table.clear(aR)
			end
			local function StopPose()
				DropShadow()
				if aK then
					aK:Disconnect()
					aK = nil
				end
				if aI then
					aI:Stop(0)
					aI:Destroy()
					aI = nil
				end
				if aH then
					aH:Destroy()
					aH = nil
				end
				aJ = nil
			end
			local function AntiDie(aT)
				aB = aT.BreakJointsOnDeath
				aC = true
				aT.BreakJointsOnDeath = false
				aT:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
				aF[#aF + 1] = aT:GetPropertyChangedSignal("Health"):Connect(function()
					if aT.Health <= 0 then
						aT.Health = aT.MaxHealth
					end
				end)
			end
			local function RemoveDoubleRig(aT)
				local aU = aT:FindFirstChild("DoubleRig")
				if aU then
					aU:Destroy()
				end
				aF[#aF + 1] = aT.ChildAdded:Connect(function(aV)
					if aV.Name == "DoubleRig" then
						task.defer(aV.Destroy, aV)
					end
				end)
			end
			local function Swap(aT, aU)
				local aV = Instance.new("Model")
				aT.Parent = aV
				local aW, aX = pcall(aU)
				aT.Parent = workspace
				aV:Destroy()
				if not aW then
					warn("invisible swap failed:", aX)
				end
				return aW
			end
			local function Rebind(aT, aU, aV)
				if not aU then
					return
				end
				for aW, aX in aT:GetDescendants() do
					if aX:IsA("Motor6D") or aX:IsA("Weld") then
						if aX.Part0 == aU then
							aX.Part0 = aV
						end
						if aX.Part1 == aU then
							aX.Part1 = aV
						end
					elseif aX:IsA("Constraint") then
						local aY = aX.Attachment0
						local aZ = aX.Attachment1
						local a_ = if aY and aY.Parent == aU then aV:FindFirstChild(aY.Name) else nil
						local a0 = if aZ and aZ.Parent == aU then aV:FindFirstChild(aZ.Name) else nil
						if a_ and a_:IsA("Attachment") then
							aX.Attachment0 = a_
						end
						if a0 and a0:IsA("Attachment") then
							aX.Attachment1 = a0
						end
					end
				end
			end
			local function DoClone(aT, aU)
				local aV = (aT:FindFirstChild("HumanoidRootPart"))
				if not aV then
					return false
				end
				aA = aU.HipHeight
				az = aV
				local aW = aV.AssemblyLinearVelocity
				local aX = Swap(aT, function()
					local aX = aV:Clone()
					for aY, aZ in aX:GetDescendants() do
						if aZ:IsA("WeldConstraint") or aZ:IsA("JointInstance") then
							aZ:Destroy()
						end
					end
					aX.Parent = aT
					aV.Parent = workspace.CurrentCamera
					aX.CFrame = aV.CFrame
					aT.PrimaryPart = aX
					Rebind(aT, aV, aX)
					ay = aX
				end)
				if ay then
					ay.AssemblyLinearVelocity = aW
				end
				return aX and ay ~= nil and aV.Parent ~= nil
			end
			local function RevertClone()
				local aT = an.Character
				local aU, aV = az, ay
				az, ay = nil, nil
				if not aT then
					if aV then
						aV:Destroy()
					end
					return
				end
				if not aU or not aU.Parent then
					if aV then
						aV:Destroy()
						Notify("Lost the real root, respawn to fix", "Warning")
					end
					if aT.Parent ~= workspace then
						aT.Parent = workspace
					end
					return
				end
				local aW = if aV and aV.Parent then aV.CFrame else aU.CFrame
				local aX = if aV and aV.Parent then aV.AssemblyLinearVelocity else Vector3.zero
				Swap(aT, function()
					aU.Parent = aT
					aT.PrimaryPart = aU
					Rebind(aT, aV, aU)
					aU.CFrame = aW
					aU.CanCollide = true
				end)
				aU.AssemblyLinearVelocity = aX
				if aV then
					aV:Destroy()
				end
				local aY = aT:FindFirstChildOfClass("Humanoid")
				if aY then
					if aA then
						aY.HipHeight = aA
					end
					if aB ~= nil then
						aY.BreakJointsOnDeath = aB
					end
					if aC then
						aY:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
					end
				end
				aB, aC = nil, false
			end
			local function Hold(aT)
				if aT.Length > 0 then
					aT.TimePosition = ap
				end
				aT:Play(0, 1, 0)
				task.spawn(function()
					local aU = os.clock()
					while aT.Length <= 0 and os.clock() - aU < 5 do
						task.wait()
					end
					if aT == aI then
						aT.TimePosition = ap
						aT:AdjustSpeed(0)
					end
				end)
			end
			local function PlayPose(aT)
				local aU = aT:FindFirstChildOfClass("Animator")
				if not aU then
					return
				end
				if aJ ~= aU then
					StopPose()
					local aV = Instance.new("Animation")
					aV.AnimationId = ao
					local aW = aU:LoadAnimation(aV)
					aW.Priority = Enum.AnimationPriority.Action4
					aW.Looped = true
					aH, aI, aJ = aV, aW, aU
					aK = aW.Stopped:Connect(function()
						if aW == aI then
							Hold(aW)
						end
					end)
				end
				local aV = aI
				if not aV.IsPlaying then
					Hold(aV)
				end
			end
			local function Hide(aT)
				local aU, aV = az, aT.PrimaryPart
				if not aU or not aV then
					return
				end
				aU.CFrame = (aV.CFrame - Vector3.new(0, ar.Value * 0.5, 0)) * CFrame.Angles(ai(Angle()), 0, 0)
				aU.AssemblyLinearVelocity = aV.AssemblyLinearVelocity
				aU.CanCollide = false
			end
			local function BuildShadow(aT, aU)
				local aV = Instance.new("Model")
				local aW = {}
				local function PartFor(aX)
					local aY = aW[aX.Name]
					if aY then
						return aY
					end
					local aZ = Instance.new("Part")
					aZ.Name = aX.Name
					aZ.Size = aX.Size
					aZ.CFrame = aX.CFrame
					aZ.Transparency = 1
					aZ.CanCollide = false
					aZ.CanQuery = false
					aZ.CanTouch = false
					aZ.Massless = true
					aZ.Anchored = aX.Name == "HumanoidRootPart"
					aZ.Parent = aV
					aW[aX.Name] = aZ
					return aZ
				end
				local function AttachmentFor(aX)
					local aY = PartFor(aX.Parent)
					local aZ = aY:FindFirstChild(aX.Name)
					if aZ and aZ:IsA("Attachment") then
						return aZ
					end
					local a_ = Instance.new("Attachment")
					a_.Name = aX.Name
					a_.CFrame = aX.CFrame
					a_.Parent = aY
					return a_
				end
				for aX, aY in aT:GetDescendants() do
					local aZ
					if
						aY:IsA("AnimationConstraint")
						and aY.IsKinematic
						and aY.Attachment0
						and aY.Attachment1
						and aY.Attachment1.Parent
						and aY.Attachment1.Parent.Parent == aT
					then
						aZ = Instance.new("AnimationConstraint")
						aZ.Attachment0 = AttachmentFor(aY.Attachment0)
						aZ.Attachment1 = AttachmentFor(aY.Attachment1)
						aZ.IsKinematic = true
						aZ.Parent = aZ.Attachment1.Parent
					elseif aY:IsA("Motor6D") and aY.Part0 and aY.Part1 and aY.Part1.Parent == aT then
						aZ = Instance.new("Motor6D")
						aZ.Part0 = PartFor(aY.Part0)
						aZ.Part1 = PartFor(aY.Part1)
						aZ.C0, aZ.C1 = aY.C0, aY.C1
						aZ.Parent = aZ.Part1
					end
					if aZ then
						aZ.Name = aY.Name
						aO[#aO + 1] = { aY, aZ }
					end
				end
				local aX = Instance.new("AnimationController")
				aX.Parent = aV
				local aY = Instance.new("Animator")
				aY.Parent = aX
				aV.PrimaryPart = aW.HumanoidRootPart
				local aZ = Instance.new("WorldModel")
				aV.Parent = aZ
				aZ.Parent = aa.GetHui()
				aL, aM = aZ, aY
				aN = aU:FindFirstChildOfClass("Animator")
			end
			local function SyncShadow()
				local aT, aU = aM, aN
				if not aT or not aU then
					return
				end
				aS += 1
				for aV, aW in aU:GetPlayingAnimationTracks() do
					local aX = aW.Animation
					if aW == aI or not aX or aX.AnimationId == "" then
						continue
					end
					local aY = aQ[aW]
					if not aY then
						local aZ = Instance.new("Animation")
						aZ.AnimationId = aX.AnimationId
						local a_ = aT:LoadAnimation(aZ)
						aZ:Destroy()
						a_.Priority = aW.Priority
						a_.Looped = aW.Looped
						a_:Play(0, aW.WeightCurrent, aW.Speed)
						aQ[aW] = a_
						aY = a_
					end
					local aZ = aY
					aR[aW] = aS
					aZ:AdjustWeight(aW.WeightCurrent, 0)
					aZ:AdjustSpeed(aW.Speed)
					aZ.TimePosition = aW.TimePosition
				end
				for aV, aW in aQ do
					if aR[aV] ~= aS then
						aW:Stop(0)
						aW:Destroy()
						aQ[aV] = nil
						aR[aV] = nil
					end
				end
			end
			local function CopyShadow()
				for aT, aU in aO do
					aU[1].Transform = aU[2].Transform
				end
			end
			local function Recover(aT, aU)
				Notify("Lagback detected, following it", "Warning")
				aU.CFrame = aU.CFrame.Rotation + aT.Position + Vector3.new(0, ar.Value * 0.5, 0)
				aU.AssemblyLinearVelocity = Vector3.zero
				aT.AssemblyLinearVelocity = Vector3.zero
			end
			local function StartLoop()
				local aT = false
				aF[#aF + 1] = am.InputBegan:Connect(function(aU, aV)
					if not aV and aU.KeyCode == Enum.KeyCode.Space then
						aT = true
					end
				end)
				aF[#aF + 1] = am.InputEnded:Connect(function(aU)
					if aU.KeyCode == Enum.KeyCode.Space then
						aT = false
					end
				end)
				aF[#aF + 1] = al.Heartbeat:Connect(function()
					if not aT then
						return
					end
					local aU = an.Character
					local aV = aU and aU:FindFirstChildOfClass("Humanoid")
					local aW = aU and aU.PrimaryPart
					if aV and aW and aV.Health > 0 then
						local aX = aW.AssemblyLinearVelocity
						local jumpImpulse = math.max(tonumber(aV.JumpPower) or 0, 70)
						aW.AssemblyLinearVelocity = Vector3.new(aX.X, jumpImpulse, aX.Z)
					end
				end)
				local aU = 5
				local aV = os.clock()
				aE = nil
				aF[#aF + 1] = al.PreSimulation:Connect(function()
					local aW = an.Character
					local aX = aW and aW:FindFirstChildOfClass("Humanoid")
					local aY = az
					local aZ = aW and aW.PrimaryPart
					if not aX or aX.Health <= 0 or not aY or not aZ then
						return
					end
					local a_ = os.clock()
					local a0 = a_ - aV
					aV = a_
					if aU > 0 then
						aU -= 1
						aE = nil
					elseif ac.Busy or a0 > 0.15 or a_ - ax < 1 then
						aE = nil
					elseif aE and av.Enabled then
						local a2 = 3 + aY.AssemblyLinearVelocity.Magnitude * a0 + 98.1 * a0 * a0
						if (aY.Position - aE).Magnitude > a2 then
							Recover(aY, aZ)
							aU = 5
						end
					end
					if ay then
						ay.CanCollide = false
					end
					local a2 = Angle()
					if au.Enabled then
						local a3 = ag(0.5 + a2)
						if as.Value ~= a3 then
							as:SetValue(a3)
						end
					end
					aY.CFrame = (aZ.CFrame - Vector3.new(0, ar.Value * 0.5, 0)) * CFrame.Angles(ai(a2), 0, 0)
					aY.AssemblyLinearVelocity = aZ.AssemblyLinearVelocity
					aY.CanCollide = false
					aE = aY.Position
				end)
			end
			function aG()
                if _G.ElysiumExtrasFlashPaused then return end
				if aw then
					return
				end
				local aT = an.Character
				local aU = aT and aT:FindFirstChildOfClass("Humanoid")
				if not aT or not aU or aU.Health <= 0 then
					return
				end
				aw = true
				ClearConns()
				AntiDie(aU)
				RemoveDoubleRig(aT)
				MeasureHeight(aT)
				if not DoClone(aT, aU) then
					aw = false
					ClearConns()
					RevertClone()
					return
				end
				Hide(aT)
				PlayPose(aU)
				StartLoop()
				task.wait(0.05)
				if not aw then
					return
				end
				if not aL or aN ~= aU:FindFirstChildOfClass("Animator") then
					DropShadow()
					BuildShadow(aT, aU)
					aP[#aP + 1] = al.PreAnimation:Connect(SyncShadow)
					aP[#aP + 1] = al.PreSimulation:Connect(CopyShadow)
				end
			end
			local function TurnOff()
				StopPose()
				local aT = aw or az ~= nil or ay ~= nil
				aw = false
				ClearConns()
				if not aT then
					return
				end
				RevertClone()
				local aU = an.Character
				if aU and aU.Parent ~= workspace then
					aU.Parent = workspace
				end
				for aV, aW in workspace.CurrentCamera:GetChildren() do
					if not (aW:IsA("BasePart") and aW.Name == "HumanoidRootPart") then
						continue
					end
					if aU and not aU:FindFirstChild("HumanoidRootPart") then
						aW.Parent = aU
						aU.PrimaryPart = aW
						aW.CanCollide = true
					else
						aW:Destroy()
					end
				end
				local aV = aU and aU:FindFirstChildOfClass("Humanoid")
				if aV then
					aV:ChangeState(Enum.HumanoidStateType.GettingUp)
				end
			end
			aq = ab.Categories.Blatant:CreateModule({
				Name = "Invisible",
				Fresh = true,
				Tooltip = "Hides you from o⁠ther players",
				Function = function(aT)
					if aT then
						aG()
					else
						TurnOff()
					end
				end,
			})
			ar = aq:CreateSlider({ Name = "Depth", Min = 0.5, Max = 10, Default = 5, Step = 0.1 })
			as = aq:CreateSlider({ Name = "Rotation", Min = 180, Max = 360, Default = 180 })
			at = aq:CreateToggle({ Name = "Auto on steal", Tooltip = "Turns on while stealing" })
			au = aq:CreateToggle({ Name = "Auto rotate", Tooltip = "Picks the best tilt" })
			av = aq:CreateToggle({
				Tooltip = "Moves you to where a lagback put you and stays hidden",
				Default = true,
				Name = "Recover lagback",
			})
			aa.Connect(an.CharacterAdded, function()
				ClearConns()
				StopPose()
				for aT, aU in workspace.CurrentCamera:GetChildren() do
					if aU:IsA("BasePart") and aU.Name == "HumanoidRootPart" then
						aU:Destroy()
					end
				end
				if az then
					az:Destroy()
				end
				if ay then
					ay:Destroy()
				end
				az, ay, aw = nil, nil, false
				if aq.Enabled then
					aq:Toggle(false)
				end
			end)
			aa.Connect(an.CharacterRemoving, function(aT)
				if not (aw or az or ay) then
					return
				end
				StopPose()
				ClearConns()
				if az then
					az.Parent = aT
				end
				if ay then
					ay:Destroy()
				end
				az, ay, aw = nil, nil, false
			end)
			aa.Connect(an:GetAttributeChangedSignal("Stealing"), function()
				ax = os.clock()
				if not an:GetAttribute("Stealing") then
					if aq.Enabled then
						aq:Toggle(false)
					end
					return
				end
				if not at.Enabled or aq.Enabled then
					return
				end
				task.wait(math.clamp(tonumber(Config.InvisAutoDelaySeconds) or 0.1, 0, 3))
				local pausedUntil = os.clock() + 20
				while (_G.ElysiumExtrasFlashPaused or _G.ElysiumMovementLeaseActive)
					and an:GetAttribute("Stealing") and os.clock() < pausedUntil do
					task.wait(0.1)
				end
				if at.Enabled and an:GetAttribute("Stealing") and not aq.Enabled then
					aq:Toggle(true)
				end
			end)
			aa.Clean(StopPose)
			aq.GetRealRoot = function()
				return az
			end
			aq.GetVisibleRoot = function()
				return ay
			end
			aq.IsActive = function()
				return aw
			end
			aq.RefreshShadow = function()
				if aw then
					DropShadow()
					local char = an.Character
					local hum = char and char:FindFirstChildOfClass("Humanoid")
					if char and hum then
						BuildShadow(char, hum)
						aP[#aP + 1] = al.PreAnimation:Connect(SyncShadow)
						aP[#aP + 1] = al.PreSimulation:Connect(CopyShadow)
					end
				end
			end
			return aq
		end
		local controller = buildDonor()
        local movementLeases, movementEpoch = 0, 0
        local resumeInvis, movementCharacter = false, nil
        local function acquireMovement()
            if movementLeases == 0 and not _G.ElysiumMovementLeaseActive then
                movementCharacter = LocalPlayer.Character
                resumeInvis = controller.Enabled == true
            end
            movementLeases = movementLeases + 1
            movementEpoch = movementEpoch + 1
            _G.ElysiumMovementLeaseActive = true
            _G.ElysiumExtrasFlashPaused = true
            if controller.Enabled or controller.IsActive() then controller:Toggle(false) end
            local released = false
            return function()
                if released then return end
                released = true
                movementLeases = math.max(0, movementLeases - 1)
                if movementLeases > 0 then return end
                local epoch = movementEpoch
                _G.ElysiumFlashTeleportSafeUntil = os.clock() + 0.5
                task.delay(0.5, function()
                    if movementLeases > 0 or movementEpoch ~= epoch then return end
                    _G.ElysiumMovementLeaseActive = false
                    _G.ElysiumExtrasFlashPaused = false
                    local shouldResume = resumeInvis
                        or (Config.AutoInvisDuringSteal == true and LocalPlayer:GetAttribute("Stealing") == true)
                    resumeInvis = false
                    if shouldResume and not controller.Enabled and LocalPlayer.Character == movementCharacter
                        and not _G.Elysium_IsResetting then
                        controller:Toggle(true)
                    end
                end)
            end
        end
        _G.ElysiumExtrasAcquireMovement = acquireMovement
        _G.ElysiumExtrasAcquireFlash = acquireMovement
		function _G.ElysiumInvisDepthSync()
			Config.SinkSliderValue = math.clamp(tonumber(Config.SinkSliderValue) or 5, 0.5, 10)
			Config.InvisStealAngle = math.clamp(tonumber(Config.InvisStealAngle) or 180, 180, 360)
			_G.ElysiumInvisDepth = Config.SinkSliderValue
			_G.ElysiumInvisDepth = Config.SinkSliderValue
			_G.SinkSliderValue = Config.SinkSliderValue
			_G.ElysiumInvisAngle = Config.InvisStealAngle
			_G.ElysiumInvisAngle = Config.InvisStealAngle
			_G.InvisStealAngle = Config.InvisStealAngle
			_G.ElysiumInvisAuto = Config.AutoInvisDuringSteal == true
			_G.ElysiumInvisAuto = _G.ElysiumInvisAuto
			_G.AutoInvisDuringSteal = _G.ElysiumInvisAuto
		end
		_G.ElysiumInvisDepthSync()
		_G.ElysiumInvisStart = function()
			controller:Toggle(true)
			return controller.Enabled
		end
		_G.ElysiumInvisStop = function()
			controller:Toggle(false)
		end
		_G.ElysiumSetInvisManual = function(value)
			controller:Toggle(value == true)
			return controller.Enabled == (value == true)
		end
		_G.ElysiumPrepareMovementReset = function()
			if type(_G.ElysiumReleaseAutoBuyFollow) == "function" then
				pcall(_G.ElysiumReleaseAutoBuyFollow)
			end
			controller:Toggle(false)
		end
		local _spinLock = false
		_G.ElysiumInvisToggle = function()
			if _spinLock then return end
			controller:Toggle(not controller.Enabled)
			if not controller.Enabled then return end
			_spinLock = true
			task.delay(1.2, function()
				if not controller.Enabled then
					_spinLock = false
					return
				end
				local root = controller.GetRealRoot and controller.GetRealRoot()
				if root and root:IsA("BasePart") then
					local startCf = root.CFrame
					root.CFrame = startCf * CFrame.Angles(0, math.rad(360), 0)
					task.delay(0.001, function()
						if root and root.Parent then
							root.CFrame = startCf
						end
						_spinLock = false
					end)
				else
					_spinLock = false
				end
			end)
		end
		_G.ElysiumToggleInvisibleSteal = _G.ElysiumInvisToggle
		_G.ElysiumDisableInvisibleSteal = _G.ElysiumInvisStop
		_G.ElysiumGetInvisRealRoot = controller.GetRealRoot
		_G.ElysiumGetInvisVisibleRoot = controller.GetVisibleRoot
		_G.ElysiumGetInvisPhysicalRoot = function(expected)
			if expected and expected ~= LocalPlayer.Character then
				return nil
			end
			return controller.GetRealRoot()
		end
		_G.Elysium_SetInvisBtnSync = function(fn)
			_G.Elysium_InvisButtonSync = fn
			if type(fn) == "function" then
				fn(controller.Enabled)
			end
		end
		_G.ElysiumInvisIsEnabled = function()
			return controller.Enabled
		end
		_G.ElysiumInvisSync = function()
			_G.ElysiumInvisDepthSync()
		end
		if Config.AutoInvisDuringSteal and LocalPlayer:GetAttribute("Stealing") then
			task.defer(function()
				controller:Toggle(true)
			end)
		end
        local function waitUntilStanding(character, humanoid, revision, carrying)
            local stableSince
            while LocalPlayer.Character == character and humanoid.Health > 0
                and controller.ToggleRevision == revision do
                if _G.ElysiumExtrasFlashPaused or _G.ElysiumMovementLeaseActive
                    or _G.Elysium_IsResetting or _G.__elysiumResetBusy
                    or (_G.ElysiumIsTeleporting and _G.ElysiumIsTeleporting())
                    or (carrying and LocalPlayer:GetAttribute("Stealing") ~= true) then
                    return false
                end
                local root = character:FindFirstChild("HumanoidRootPart")
                local state = humanoid:GetState()
                local upright = state == Enum.HumanoidStateType.Running
                    or state == Enum.HumanoidStateType.RunningNoPhysics
                local standing = root and not root.Anchored and not humanoid.PlatformStand
                    and not humanoid.Sit and upright
                    and humanoid.FloorMaterial ~= Enum.Material.Air
                    and root.CFrame.UpVector.Y > 0.9
                    and math.abs(root.AssemblyLinearVelocity.Y) < 3
                    and (tonumber(LocalPlayer:GetAttribute("RagdollEndTime")) or 0) <= workspace:GetServerTimeNow()
                if standing then
                    stableSince = stableSince or os.clock()
                    if os.clock() - stableSince >= 0.2 then return true end
                else
                    stableSince = nil
                end
                RunService.Heartbeat:Wait()
            end
            return false
        end
        local nextInvisRestart, invisRestartBusy
        local function restartInvisIfDue(now)
            if invisRestartBusy then return end
            -- Manual mode keeps the invis state latched until He toggles it off.
            if Config.InvisManualStandUp == true then
                nextInvisRestart = nil
                return
            end
            if (controller.TransitionCount or 0) > 0 then
                nextInvisRestart = nil
                return
            end
            if not controller.Enabled then
                nextInvisRestart = nil
                return
            end
            if not controller.IsActive() then
                nextInvisRestart = nil
                return
            end
            if not nextInvisRestart then
                nextInvisRestart = now + 0.8
                return
            end
            if now < nextInvisRestart then return end
            if _G.ElysiumExtrasFlashPaused or _G.ElysiumMovementLeaseActive
                or _G.Elysium_IsResetting or _G.__elysiumResetBusy
                or (_G.ElysiumIsTeleporting and _G.ElysiumIsTeleporting()) then return end
            local character = LocalPlayer.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if not humanoid or humanoid.Health <= 0 or humanoid.PlatformStand
                or (tonumber(LocalPlayer:GetAttribute("RagdollEndTime")) or 0) > workspace:GetServerTimeNow() then return end
            invisRestartBusy = true
            nextInvisRestart = now + 0.8
            local ok, err = pcall(function()
                local carrying = LocalPlayer:GetAttribute("Stealing") == true
                controller:Toggle(false)
                local revision = controller.ToggleRevision
                _G.ElysiumInvisStatus = "waiting_standing"
                if waitUntilStanding(character, humanoid, revision, carrying) then
                    controller:Toggle(true)
                end
                if not controller.Enabled and controller.ToggleRevision == revision then
                    _G.ElysiumInvisStatus = "stopped"
                end
            end)
            nextInvisRestart = controller.Enabled and (os.clock() + 0.8) or nil
            invisRestartBusy = false
            if not ok then warn("[Elysium Invis restart] " .. tostring(err)) end
        end
		core.Connect(RunService.Heartbeat, function()
			_G.ElysiumInvisAutoHeartbeat = os.clock()
			if _G.Elysium_IsResetting or _G.__elysiumResetBusy then
				controller:Toggle(false)
                nextInvisRestart = nil
                return
			end
            restartInvisIfDue(os.clock())
		end)
	end

    _G.toggleInvisibleSteal = function()
        if _G.ElysiumInvisToggle then
            return _G.ElysiumInvisToggle()
        end
    end
    _G._forceInvisToggle = _G.toggleInvisibleSteal
    if type(_G.ElysiumSetInvisManual) ~= "function" then
        _G.ElysiumSetInvisManual = function(v)
            if v then
                if _G.ElysiumInvisStart then _G.ElysiumInvisStart() end
            else
                if _G.ElysiumInvisStop then _G.ElysiumInvisStop() end
            end
        end
    end

    local UI = _G.MonsterUI
    if UI then
        local panelW, panelH = 290, 300
        local cam = workspace.CurrentCamera
        local vpX = cam and cam.ViewportSize.X or 1280
        local initX = _G.InvisPanelX or math.max(16, math.floor(vpX - panelW - 24))
        local initY = _G.InvisPanelY or 110
        local refreshUI
        local _, body = UI.panel({
            name = "MONSTER INVIS",
            title = "MONSTER INVIS",
            w = panelW,
            h = panelH,
            x = initX,
            y = initY,
            closable = true,
            parent = UI.screen("MonsterInvisElysium", 999998),
            onDrop = function(f)
                _G.InvisPanelX = math.floor(f.Position.X.Offset)
                _G.InvisPanelY = math.floor(f.Position.Y.Offset)
                SaveConfig()
            end,
        })
        local add = UI.flow(body, 6, 4, 8)
        add(UI.section({ parent = body, text = "ELYSIUM INVIS" }))

        local manualRow, setManualOn = UI.toggle({
            parent = body,
            text = "MANUAL INVIS",
            on = (_G.ElysiumInvisIsEnabled and _G.ElysiumInvisIsEnabled()) or false,
            onClick = function()
                if _G.ElysiumInvisToggle then _G.ElysiumInvisToggle() end
                if refreshUI then refreshUI() end
            end,
        })
        add(manualRow)

        local autoInvRow, setAutoInvOn = UI.toggle({
            parent = body,
            text = "AUTO INVIS",
            on = Config.AutoInvisDuringSteal == true,
            onClick = function()
                Config.AutoInvisDuringSteal = not Config.AutoInvisDuringSteal
                _G.AutoInvisDuringSteal = Config.AutoInvisDuringSteal
                if _G.ElysiumInvisDepthSync then _G.ElysiumInvisDepthSync() end
                SaveConfig()
                if refreshUI then refreshUI() end
            end,
        })
        add(autoInvRow)

        local autoRecRow, setAutoRecOn = UI.toggle({
            parent = body,
            text = "AUTO RECOVER",
            on = Config.InvisRecoverLagback ~= false,
            onClick = function()
                Config.InvisRecoverLagback = not (Config.InvisRecoverLagback ~= false)
                _G.AutoRecoverLagback = Config.InvisRecoverLagback
                if _G.ElysiumInvisDepthSync then _G.ElysiumInvisDepthSync() end
                SaveConfig()
                if refreshUI then refreshUI() end
            end,
        })
        add(autoRecRow)

        add(UI.section({ parent = body, text = "DEPTH / ANGLE" }))
        local rotRow, refreshRot = UI.slider({
            parent = body,
            label = "ROTATION",
            min = 180,
            max = 360,
            step = 5,
            get = function() return Config.InvisStealAngle end,
            set = function(v)
                Config.InvisStealAngle = v
                _G.InvisStealAngle = v
            end,
            onChange = function(_, final)
                if final then
                    if _G.ElysiumInvisDepthSync then _G.ElysiumInvisDepthSync() end
                    SaveConfig()
                end
            end,
        })
        add(rotRow)
        local depthRow, refreshDepth = UI.slider({
            parent = body,
            label = "DEPTH",
            min = 0.5,
            max = 10,
            step = 0.5,
            get = function() return Config.SinkSliderValue end,
            set = function(v)
                Config.SinkSliderValue = v
                _G.SinkSliderValue = v
            end,
            onChange = function(_, final)
                if final then
                    if _G.ElysiumInvisDepthSync then _G.ElysiumInvisDepthSync() end
                    SaveConfig()
                end
            end,
        })
        add(depthRow)

        refreshUI = function()
            local on = (_G.ElysiumInvisIsEnabled and _G.ElysiumInvisIsEnabled()) or _G.invisibleStealEnabled
            if setManualOn then setManualOn(not not on) end
            if setAutoInvOn then setAutoInvOn(Config.AutoInvisDuringSteal == true) end
            if setAutoRecOn then setAutoRecOn(Config.InvisRecoverLagback ~= false) end
            if refreshRot then refreshRot() end
            if refreshDepth then refreshDepth() end
        end
        if _G.Elysium_SetInvisBtnSync then
            _G.Elysium_SetInvisBtnSync(function()
                if refreshUI then refreshUI() end
            end)
        end
        refreshUI()
    end

-- STUB: original WalkSpeed pattern block was truncated / incomplete in source.
-- Provides minimal definitions so the rest of the script can load.
_G.WS = _G.WS or { enabled = false, gen = 0 }
local WS = _G.WS
local function setWalkSpeedEnabled(on)
    on = on == true
    if WS.enabled == on then return end
    WS.enabled = on
    WS.gen = WS.gen + 1
    local myGen = WS.gen
    if not on then
        local c = game:GetService("Players").LocalPlayer.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum.WalkSpeed = 16 end) end
        return
    end
    task.spawn(function()
        local LP = game:GetService("Players").LocalPlayer
        while WS.enabled and myGen == WS.gen do
            if _G.FlingActive then
                task.wait(0.1)
            else
                local c = LP.Character
                local hum = c and c:FindFirstChildOfClass("Humanoid")
                if not hum or not hum.Parent or hum.Health <= 0 then
                    task.wait(0.15)
                else
                    local high = math.clamp(tonumber(_G.MonsterWSValue) or 40, 15, 40)
                    local t0 = tick()
                    while WS.enabled and myGen == WS.gen and hum.Parent and hum.Health > 0 and (tick() - t0) < 1 do
                        high = math.clamp(tonumber(_G.MonsterWSValue) or 40, 15, 40)
                        if hum.WalkSpeed ~= high then
                            pcall(function() hum.WalkSpeed = high end)
                        end
                        task.wait()
                    end
                    if not (WS.enabled and myGen == WS.gen) then break end
                    t0 = tick()
                    while WS.enabled and myGen == WS.gen and hum.Parent and hum.Health > 0 and (tick() - t0) < 0.25 do
                        if hum.WalkSpeed ~= 23 then
                            pcall(function() hum.WalkSpeed = 23 end)
                        end
                        task.wait()
                    end
                end
            end
        end
        if myGen == WS.gen then
            local c = LP.Character
            local hum = c and c:FindFirstChildOfClass("Humanoid")
            if hum then pcall(function() hum.WalkSpeed = 16 end) end
        end
    end)
end


    local function setWalkSpeedValue(v)
        v = math.clamp(math.floor((tonumber(v) or 24) + 0.5), 15, 28)
        _G.MonsterWSValue = v
        return v
    end
    
    setWalkSpeedValue(_G.MonsterWSValue)

    local function removeFolders()
        local pf = workspace:FindFirstChild(LP.Name)
        if not pf then return end
        local dr = pf:FindFirstChild("DoubleRig")
        if dr then
            local rr = dr:FindFirstChild("HumanoidRootPart") or dr:FindFirstChildWhichIsA("BasePart")
            if rr and ghostEnabled then createServerGhost(rr.Position) end
            dr:Destroy()
        end
        local cs = pf:FindFirstChild("Constraints")
        if cs then cs:Destroy() end
        folderConns[#folderConns + 1] = pf.ChildAdded:Connect(function(child)
            if child.Name == "DoubleRig" then
                task.defer(function()
                    if not child or not child.Parent then return end
                    local rr = child:FindFirstChild("HumanoidRootPart") or child:FindFirstChildWhichIsA("BasePart")
                    if rr and ghostEnabled then createServerGhost(rr.Position) end
                    child:Destroy()
                end)
            elseif child.Name == "Constraints" then
                child:Destroy()
            end
        end)
    end

    if not _G._xenFixRig then
        local _rigBusy = false
        local _R = {
            {"Root","HumanoidRootPart","LowerTorso"},{"Waist","LowerTorso","UpperTorso"},
            {"Neck","UpperTorso","Head"},
            {"LeftShoulder","UpperTorso","LeftUpperArm"},{"LeftElbow","LeftUpperArm","LeftLowerArm"},
            {"LeftWrist","LeftLowerArm","LeftHand"},
            {"RightShoulder","UpperTorso","RightUpperArm"},{"RightElbow","RightUpperArm","RightLowerArm"},
            {"RightWrist","RightLowerArm","RightHand"},
            {"LeftHip","LowerTorso","LeftUpperLeg"},{"LeftKnee","LeftUpperLeg","LeftLowerLeg"},
            {"LeftAnkle","LeftLowerLeg","LeftFoot"},
            {"RightHip","LowerTorso","RightUpperLeg"},{"RightKnee","RightUpperLeg","RightLowerLeg"},
            {"RightAnkle","RightLowerLeg","RightFoot"},
        }
        local function _fix()
            local _ch = LP.Character
            if not _ch then return end
            local _h = _ch:FindFirstChildOfClass("Humanoid")
            if not _h or _h.RigType ~= Enum.HumanoidRigType.R15 or _h.Health <= 0 then return end
            for _, j in ipairs(_R) do
                local p, c = _ch:FindFirstChild(j[2]), _ch:FindFirstChild(j[3])
                if p and c then
                    local have = false
                    for _, d in ipairs(c:GetChildren()) do
                        if d:IsA("Motor6D") and d.Name == j[1] then have = true break end
                    end
                    if not have then
                        local a0 = p:FindFirstChild(j[1] .. "RigAttachment")
                        local a1 = c:FindFirstChild(j[1] .. "RigAttachment")
                        if a0 and a1 then
                            for _, d in ipairs(c:GetChildren()) do
                                if d:IsA("AnimationConstraint") and d.Name == j[1] then
                                    pcall(function() d.Enabled = false end)
                                end
                            end
                            pcall(function()
                                local m = Instance.new("Motor6D")
                                m.Name, m.Part0, m.Part1, m.C0, m.C1 = j[1], p, c, a0.CFrame, a1.CFrame
                                m.Parent = c
                            end)
                        end
                    end
                end
            end
        end
        _G._xenFixRig = function()
            if _rigBusy then return false end
            _rigBusy = true
            local ok = pcall(_fix)
            _rigBusy = false
            return ok
        end
    end

    local function invisClone()
        local c = LP.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return false end
        hip = hum.HipHeight
        oldRoot = c:FindFirstChild("HumanoidRootPart")
        if not oldRoot or not oldRoot.Parent then return false end
        for _, x in pairs(oldRoot:GetChildren()) do
            if x:IsA("Attachment") and (x.Name:find("Beam") or x.Name:find("Attach")) then x:Destroy() end
        end
        for _, x in pairs(oldRoot:GetChildren()) do
            if x:IsA("Beam") then x:Destroy() end
        end
        local tmp = Instance.new("Model"); tmp.Parent = game
        c.Parent = tmp
        cloneRoot = oldRoot:Clone(); cloneRoot.Parent = c
        oldRoot.Parent = workspace.CurrentCamera
        cloneRoot.CFrame = oldRoot.CFrame; c.PrimaryPart = cloneRoot
        c.Parent = workspace
        for _, v in pairs(c:GetDescendants()) do
            if v:IsA("Weld") or v:IsA("Motor6D") then
                if v.Part0 == oldRoot then v.Part0 = cloneRoot end
                if v.Part1 == oldRoot then v.Part1 = cloneRoot end
            end
        end
        tmp:Destroy()
        task.defer(function() if _G._xenFixRig then _G._xenFixRig() end end)
        return true
    end

    local function invisRevert()
        local c = LP.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        if not oldRoot or not oldRoot:IsDescendantOf(workspace) or not hum or hum.Health <= 0 then return end
        local tmp = Instance.new("Model"); tmp.Parent = game
        c.Parent = tmp
        oldRoot.Parent = c; c.PrimaryPart = oldRoot
        c.Parent = workspace; oldRoot.CanCollide = true
        for _, v in pairs(c:GetDescendants()) do
            if v:IsA("Weld") or v:IsA("Motor6D") then
                if v.Part0 == cloneRoot then v.Part0 = oldRoot end
                if v.Part1 == cloneRoot then v.Part1 = oldRoot end
            end
        end
        tmp:Destroy()
        if cloneRoot then
            local p = cloneRoot.CFrame
            cloneRoot:Destroy(); cloneRoot = nil
            oldRoot.CFrame = p
        end
        oldRoot = nil
        if hip then hum.HipHeight = hip end
        task.defer(function() if _G._xenFixRig then _G._xenFixRig() end end)
        clearAllGhosts()
    end

    local function animationTrickery()
        local c = LP.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return end
        local a = Instance.new("Animation")
        a.AnimationId = "http://www.roblox.com/asset/?id=18537363391"
        local animator = hum:FindFirstChildOfClass("Animator") or Instance.new("Animator", hum)
        local tr = animator:LoadAnimation(a)
        tr.Priority = Enum.AnimationPriority.Action4
        tr:Play(0, 1, 0); a:Destroy()
        tracks[#tracks + 1] = tr
        tr.Stopped:Connect(function() if animPlaying then animationTrickery() end end)
        task.defer(function()
            tr.TimePosition = 0.7
            task.delay(0.3, function() pcall(function() tr:AdjustSpeed(math.huge) end) end)
        end)
    end

    local invisCooldown = 0

    local function invisTurnOff()
        clearAllGhosts()
        if not animPlaying then return end
        animPlaying = false; _G.invisibleStealEnabled = false
        for _, t in pairs(tracks) do pcall(function() t:Stop(0) end) end
        tracks = {}
        if conn then conn:Disconnect(); conn = nil end
        for _, x in ipairs(folderConns) do pcall(function() x:Disconnect() end) end
        folderConns = {}
        invisRevert(); clearAllGhosts()
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                local animator = hum:FindFirstChildOfClass("Animator")
                if animator then
                    for _, t in ipairs(animator:GetPlayingAnimationTracks()) do
                        if t.Priority == Enum.AnimationPriority.Action4
                        or t.Priority == Enum.AnimationPriority.Action3 then t:Stop(0) end
                    end
                end
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                task.defer(function()
                    if hum and hum.Parent then hum:ChangeState(Enum.HumanoidStateType.Running) end
                end)
            end)
        end

        if _G.WS and _G.WS.enabled and _G.MonsterWSEnabled then _G.setWalkSpeedEnabled(false) end
        invisCooldown = tick()
        if refreshUI then refreshUI() end
    end

    local function invisTurnOn()
        if animPlaying then return end
        local c = LP.Character
        if not c or not c:FindFirstChildOfClass("Humanoid") then return end
        animPlaying = true; _G.invisibleStealEnabled = true
        tracks = {}; removeFolders()
        if not invisClone() then
            animPlaying = false; _G.invisibleStealEnabled = false
            if refreshUI then refreshUI() end
            return
        end
        task.wait(0.05); animationTrickery()
        task.delay(1, function()
            if _G.invisibleStealEnabled and _G.MonsterWSEnabled and not (_G.WS and _G.WS.enabled) then
                if _G.setWalkSpeedEnabled then _G.setWalkSpeedEnabled(false) end
                task.wait(0.02)
                if _G.setWalkSpeedEnabled then _G.setWalkSpeedEnabled(true) end
            end
        end)
        local lastSetPosition, skipFrames = nil, 5
        conn = RunService.RenderStepped:Connect(function()
            local ch = LP.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if not hum or hum.Health <= 0 or not oldRoot then return end
            local root = ch.PrimaryPart or ch:FindFirstChild("HumanoidRootPart")
            if not root then return end

            if skipFrames > 0 then
                skipFrames = skipFrames - 30; lastSetPosition = nil
            elseif lastSetPosition and ghostEnabled then
                local cur = oldRoot.Position
                if (cur - lastSetPosition).Magnitude > 6
                   and not _G.RecoveryInProgress and LP:GetAttribute("Stealing") then
                    lastSetPosition = nil
                    createServerGhost(cur)
                    if _G.AutoRecoverLagback and not Config.InvisManualStandUp and _G._forceInvisToggle then
                        _G.RecoveryInProgress = true
                        task.spawn(function()
                            pcall(_G._forceInvisToggle); task.wait(0.6)
                            if LP:GetAttribute("Stealing") then pcall(_G._forceInvisToggle) end
                            _G.RecoveryInProgress = false
                        end)
                    end
                end
            end
            if cloneRoot then cloneRoot.CanCollide = true end
            if oldRoot and oldRoot.Parent then
                for _, x in pairs(oldRoot:GetChildren()) do
                    if x:IsA("Attachment") or x:IsA("Beam") then x:Destroy() end
                end
                                                local sink = (tonumber(_G.SinkSliderValue) or 8) * 0.5
                -- Keeps the root completely intact without flipping it upside down
                                oldRoot.CFrame = root.CFrame + Vector3.new(0, sink, 0)
                oldRoot.AssemblyLinearVelocity = root.AssemblyLinearVelocity
                oldRoot.CanCollide = false
                lastSetPosition = oldRoot.Position
            end
        end)
        if refreshUI then refreshUI() end
    end

    _G.toggleInvisibleSteal = function()
        if _G.ElysiumInvisToggle then return _G.ElysiumInvisToggle() end
        if (tick() - invisCooldown) < 0.3 then return end
        if animPlaying then invisTurnOff() else invisTurnOn() end
    end

    _G._forceInvisToggle = function()
        if _G.ElysiumInvisToggle then return _G.ElysiumInvisToggle() end
        if animPlaying then invisTurnOff() else invisTurnOn() end
    end

    local function setupDeathListener()
        local ch = LP.Character
        local h = ch and ch:FindFirstChildOfClass("Humanoid")
        if h then
            h.Died:Connect(function()
                clearErrorOrb(); clearAllGhosts(); lagbackCallCount = 1
            end)
        end
    end
    setupDeathListener()

    LP.CharacterAdded:Connect(function(newChar)
        task.wait(0.2)
        clearErrorOrb(); clearAllGhosts(); lagbackCallCount = 1
        pcall(function()
            for _, x in pairs(workspace.CurrentCamera:GetChildren()) do
                if x:IsA("BasePart") and x.Name == "HumanoidRootPart" then x:Destroy() end
            end
        end)
        if oldRoot   then pcall(function() oldRoot:Destroy() end);   oldRoot = nil end
        if cloneRoot then pcall(function() cloneRoot:Destroy() end); cloneRoot = nil end
        animPlaying = false; _G.invisibleStealEnabled = false
        if conn then conn:Disconnect(); conn = nil end
        setupDeathListener()
        if refreshUI then refreshUI() end
        task.wait(0.2)
        local cam = workspace.CurrentCamera
        local h = newChar and newChar:FindFirstChildOfClass("Humanoid")
        if cam and h then cam.CameraSubject = h; cam.CameraType = Enum.CameraType.Custom end
    end)

    task.spawn(function()
        local wasStealing, autoEnabled = false, false
        task.wait(1)
        while task.wait(0.15) do
            if not _G.AutoInvisDuringSteal then
                wasStealing = false; autoEnabled = false
            else
                local isStealing = LP:GetAttribute("Stealing")
                if isStealing and not wasStealing and not _G.invisibleStealEnabled then

                    task.spawn(function()
                        task.wait(0.5)
                        if LP:GetAttribute("Stealing") and not _G.invisibleStealEnabled then
                            pcall(_G._forceInvisToggle); autoEnabled = true
                        end
                    end)
                end
                if not isStealing and autoEnabled and _G.invisibleStealEnabled then
                    task.wait(0.3)
                    if not LP:GetAttribute("Stealing") then
                        pcall(_G._forceInvisToggle); autoEnabled = false
                    end
                end
                wasStealing = isStealing
            end
        end
    end)

    local guiParent = (gethui and gethui()) or game:GetService("CoreGui") or PG
    pcall(function()
        local old = guiParent:FindFirstChild("InvisStealUI")
        if old then old:Destroy() end
    end)
    local sg = Instance.new("ScreenGui")
    sg.Name = "InvisStealUI"; sg.ResetOnSpawn = false; sg.DisplayOrder = 131
    if _G.ElysiumInvisToggle then sg.Enabled = false end -- Elysium owns invis UI
    pcall(function() sg.Parent = guiParent end)
    if not sg.Parent then sg.Parent = PG end

    local f, body = UI.panel({
        name = "Panel", title = "MONSTER INVIS", w = 206, h = 36 + 312 + 8,
        x = tonumber(_G.InvisPanelX) or 14, y = tonumber(_G.InvisPanelY) or 400,
        parent = sg,
        onDrop = function(fr)
            _G.InvisPanelX = fr.AbsolutePosition.X
            _G.InvisPanelY = fr.AbsolutePosition.Y
            saveCfg()
        end,
    })

    local ups = {}
    local function mkBtn(y, label, get, set)
        local b, setOn
        local function up()
            local on = get()
            b.Text = label .. (on and ": ON" or ": OFF")
            setOn(on)
        end
        b, setOn = UI.button({ parent = body, y = y, onClick = function() set(); up(); saveCfg() end })
        up(); ups[#ups + 1] = up
    end

    local function mkRow(y, label, min, max, step, get, set)
        local _, refresh = UI.slider({ parent = body, y = y, label = label, min = min, max = max, step = step,
            get = get, set = set,
            onChange = function(v, final) if final then saveCfg() end end })
        return refresh
    end

    mkBtn(0,  "INVIS",       function() return (_G.ElysiumInvisIsEnabled and _G.ElysiumInvisIsEnabled()) or animPlaying end,
                             function() if _G.ElysiumInvisToggle then _G.ElysiumInvisToggle() else _G.toggleInvisibleSteal() end end)
        local refreshWs = mkRow(210, "WalkSpeed", 15, 29,  1,
                             function()
                                 _G.MonsterWSEnabled = not (_G.WS and _G.WS.enabled)
                                 _G.setWalkSpeedEnabled(_G.MonsterWSEnabled)
                             end)
    mkBtn(60, "AUTO INVIS",  function() return _G.AutoInvisDuringSteal end,
                             function() _G.AutoInvisDuringSteal = not _G.AutoInvisDuringSteal end)
    mkBtn(90, "AUTO RECOVER", function() return _G.AutoRecoverLagback end,
                             function() _G.AutoRecoverLagback = not _G.AutoRecoverLagback end)

    refreshUI = function() for _, u in ipairs(ups) do pcall(u) end end

    local refreshAngleBtns, refreshWsBtns
    local refreshRot = mkRow(122, "Rotation",  0,  360, 5,
        function() return _G.InvisStealAngle end,
        function(v) _G.InvisStealAngle = v; if _G.ElysiumInvisConfig then _G.ElysiumInvisConfig.InvisStealAngle = v end; if _G.ElysiumInvisDepthSync then pcall(_G.ElysiumInvisDepthSync) end; if refreshAngleBtns then refreshAngleBtns() end end)
    mkRow(166, "Depth",     0,  100,  0.1, function() return _G.SinkSliderValue end, function(v) _G.SinkSliderValue = v; if _G.ElysiumInvisConfig then _G.ElysiumInvisConfig.SinkSliderValue = v end; if _G.ElysiumInvisDepthSync then pcall(_G.ElysiumInvisDepthSync) end end)
    local refreshWs = mkRow(210, "WalkSpeed", 15, 29,  1,
        function() return _G.MonsterWSValue end,
        function(v) _G.setWalkSpeedValue(v); if refreshWsBtns then refreshWsBtns() end end)

    do
        local b180, b220
        refreshAngleBtns = function()
            local a = tonumber(_G.InvisStealAngle) or 180
            if b180 then
                local on = math.abs(a - 180) < 0.5
                b180.BackgroundColor3 = on and UI.C.BTN_ON or UI.C.BTN
                b180.TextColor3 = on and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
            end
            if b220 then
                local on = math.abs(a - 220) < 0.5
                b220.BackgroundColor3 = on and UI.C.BTN_ON or UI.C.BTN
                b220.TextColor3 = on and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
            end
        end
        local function mkAngleBtn(x, deg, label)
            return UI.smallButton({ parent = body, x = x, y = 256, w = 91, h = 24, text = label, textSize = 11,
                onClick = function()
                    _G.InvisStealAngle = deg
                    if refreshRot then refreshRot() end
                    refreshAngleBtns(); saveCfg()
                end })
        end
        b180 = mkAngleBtn(8, 180, "180\u{00B0}")
        b220 = mkAngleBtn(107, 220, "220\u{00B0}")
        refreshAngleBtns(); ups[#ups + 1] = refreshAngleBtns
    end

    do
        local b20, b27
        refreshWsBtns = function()
            local w = tonumber(_G.MonsterWSValue) or 20
            if b20 then
                local on = math.abs(w - 20) < 0.5
                b20.BackgroundColor3 = on and UI.C.BTN_ON or UI.C.BTN
                b20.TextColor3 = on and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
            end
            if b27 then
                local on = math.abs(w - 27) < 0.5
                b27.BackgroundColor3 = on and UI.C.BTN_ON or UI.C.BTN
                b27.TextColor3 = on and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
            end
        end
        local function mkWsBtn(x, val, label)
            return UI.smallButton({ parent = body, x = x, y = 286, w = 91, h = 24, text = label, textSize = 11,
                onClick = function()
                    _G.setWalkSpeedValue(val)
                    if refreshWs then refreshWs() end
                    refreshWsBtns(); saveCfg()
                end })
        end
        b20 = mkWsBtn(8, 20, "20")
                b27 = mkWsBtn(107, 27, "27")
        refreshWsBtns(); ups[#ups + 1] = refreshWsBtns
    end

    if _G.MonsterWSEnabled then
        task.defer(function() _G.setWalkSpeedEnabled(true) end)
    else
        refreshUI()
    end
end)

nowSpawn(function()
    task.wait(4)
local okXR, errXR = pcall(function()
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer

    if type(_G.setXRay) == "function" then
        warn("[XRAY] un autre X-Ray est deja actif -> celui-ci ne s applique pas (anti-cumul)")
        return
    end

    _G.XRayEnabled = true
    if _G.XRayAlpha == nil then
        local saved
        pcall(function()
            if _G.HubCfg then saved = tonumber(_G.HubCfg.get("carpet").xrayAlpha) end
        end)
        _G.XRayAlpha = math.clamp(saved or 0.60, 0, 1)
    end

    local origT = setmetatable({}, { __mode = "k" })
    local conns = {}
    local loopId = 0

    local function setTargetTransparency(instance, alpha, id)
        if not instance then return end
        if id and id ~= loopId then return end

        local function apply(obj)

            local laser = _G.__laser
            if laser and laser.IsLaserObject and laser.IsLaserObject(obj) then
                local plot = laser.GetPlotFromObject and laser.GetPlotFromObject(obj)
                if plot and laser.IsPlotBaseOpen and laser.IsPlotBaseOpen(plot) then
                    if laser.SaveLaserOriginal then laser.SaveLaserOriginal(obj) end
                    if laser.HideLaserObject then laser.HideLaserObject(obj) end
                end
                return
            end
            if obj:IsA("BasePart") then
                if origT[obj] == nil then
                    if obj.Transparency == alpha then origT[obj] = 0
                    else origT[obj] = obj.Transparency end
                end
                local o = origT[obj]
                if o < 1 then
                    local target = o + (1 - o) * alpha
                    if math.abs(obj.Transparency - target) > 0.01 then obj.Transparency = target end
                end
            elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
                if origT[obj] == nil then
                    local t, b = obj.TextTransparency, obj.BackgroundTransparency
                    if t == alpha then t = 0 end
                    if b == alpha then b = 0 end
                    origT[obj] = { text = t, bg = b }
                end
                local o = origT[obj]
                if o.text < 1 then
                    local tt = o.text + (1 - o.text) * alpha
                    if math.abs(obj.TextTransparency - tt) > 0.01 then obj.TextTransparency = tt end
                end
                if o.bg < 1 then
                    local tb = o.bg + (1 - o.bg) * alpha
                    if math.abs(obj.BackgroundTransparency - tb) > 0.01 then obj.BackgroundTransparency = tb end
                end
            elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
                if origT[obj] == nil then
                    if obj.BackgroundTransparency == alpha then origT[obj] = 0
                    else origT[obj] = obj.BackgroundTransparency end
                end
                local o = origT[obj]
                if o < 1 then
                    local target = o + (1 - o) * alpha
                    if math.abs(obj.BackgroundTransparency - target) > 0.01 then obj.BackgroundTransparency = target end
                end
            elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
                if origT[obj] == nil then
                    local i, b = obj.ImageTransparency, obj.BackgroundTransparency
                    if i == alpha then i = 0 end
                    if b == alpha then b = 0 end
                    origT[obj] = { img = i, bg = b }
                end
                local o = origT[obj]
                if o.img < 1 then
                    local ti = o.img + (1 - o.img) * alpha
                    if math.abs(obj.ImageTransparency - ti) > 0.01 then obj.ImageTransparency = ti end
                end
                if o.bg < 1 then
                    local tb = o.bg + (1 - o.bg) * alpha
                    if math.abs(obj.BackgroundTransparency - tb) > 0.01 then obj.BackgroundTransparency = tb end
                end
            end
        end

        apply(instance)
        local desc = instance:GetDescendants()
        for i, child in ipairs(desc) do
            apply(child)
            if i % 300 == 0 then
                task.wait()
                if id and id ~= loopId then return end
            end
        end
    end

    local XRAY_FOLDERS = { "Base", "PlotSign", "FriendPanel", "Cash",
                           "Decorations", "Skin", "Unlock", "Purchases" }

    local function trackSubtree(root, alpha, id)
        if not root then return end
        if id ~= loopId then return end
        setTargetTransparency(root, alpha, id)
        if id ~= loopId then return end
        conns[#conns + 1] = root.DescendantAdded:Connect(function(obj)
            if id ~= loopId then return end
            setTargetTransparency(obj, alpha, id)
        end)
    end

    local function processPlot(plot, alpha, id)
        if not plot then return end
        if id ~= loopId then return end
        for _, fname in ipairs(XRAY_FOLDERS) do
            if id ~= loopId then return end
            trackSubtree(plot:FindFirstChild(fname), alpha, id)
        end
        if id ~= loopId then return end
        conns[#conns + 1] = plot.ChildAdded:Connect(function(child)
            if id ~= loopId then return end
            for _, fname in ipairs(XRAY_FOLDERS) do
                if child.Name == fname then trackSubtree(child, alpha, id); break end
            end
        end)

        local podiums = plot:FindFirstChild("AnimalPodiums")
        if podiums then
            local function processPodium(podium)
                for _, child in ipairs(podium:GetChildren()) do
                    if child.Name == "Claim" then
                        trackSubtree(child, alpha, id)
                    elseif child.Name == "Base" then
                        trackSubtree(child:FindFirstChild("Decorations"), alpha, id)
                    elseif child:IsA("Model") and child.Name ~= "Decorations" then
                        trackSubtree(child, alpha, id)
                    end
                end
            end
            for _, podium in ipairs(podiums:GetChildren()) do processPodium(podium) end
            conns[#conns + 1] = podiums.ChildAdded:Connect(function(podium)
                if id ~= loopId then return end
                task.wait(0.1)
                if id ~= loopId then return end
                processPodium(podium)
            end)
        end
    end

    local function applyAllPlots(alpha, id)
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return end
        for _, plot in ipairs(plots:GetChildren()) do
            if id ~= loopId then return end
            processPlot(plot, alpha, id)

        end
        conns[#conns + 1] = plots.ChildAdded:Connect(function(plot)
            if id ~= loopId then return end
            task.wait(0.2)
            processPlot(plot, alpha, id)
        end)
    end

    local function setXRay(enabled)
        _G.XRayEnabled = enabled

        for _, c in ipairs(conns) do
            if typeof(c) == "RBXScriptConnection" then c:Disconnect() end
        end
        conns = {}

        loopId = loopId + 1
        local id = loopId

        if enabled then
            local alpha = math.clamp(tonumber(_G.XRayAlpha) or 0.60, 0, 1)
            task.spawn(function()
                while id == loopId and not workspace:FindFirstChild("Plots") do
                    task.wait()
                end
                if id ~= loopId then return end
                pcall(applyAllPlots, alpha, id)
            end)
        else

            local snap = origT
            origT = setmetatable({}, { __mode = "k" })
            for obj, o in pairs(snap) do
                pcall(function()
                    if obj:IsA("BasePart") then
                        obj.Transparency = o
                    elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
                        obj.TextTransparency = o.text
                        obj.BackgroundTransparency = o.bg
                    elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
                        obj.BackgroundTransparency = o
                    elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
                        obj.ImageTransparency = o.img
                        obj.BackgroundTransparency = o.bg
                    end
                end)
            end

            local fps = _G.OriginalTransparency
            if type(fps) == "table" then
                for part, data in pairs(fps) do
                    if part and part.Parent and typeof(data) == "table" and data.trans then
                        pcall(function() part.Transparency = data.trans end)
                    end
                end
            end
            local laser = _G.__laser
            if laser and laser.RefreshAllPlotLasers then
                pcall(laser.RefreshAllPlotLasers)
            end
        end
    end
    _G.setXRay = setXRay
    _G.toggleXRay = function() setXRay(not _G.XRayEnabled) end

    local _xrReapplyPending = false
    Players.PlayerAdded:Connect(function()
        if not _G.XRayEnabled then return end
        if _xrReapplyPending then return end
        _xrReapplyPending = true
        task.spawn(function()
            task.wait(0.5)
            _xrReapplyPending = false
            if _G.XRayEnabled then pcall(setXRay, true) end
        end)
    end)

    task.spawn(function() setXRay(true) end)
end)

if not okXR then
    warn("[XRAY] BLOC EN ERREUR: " .. tostring(errXR))
    pcall(UI.notify, "X-RAY", "ERREUR: " .. tostring(errXR), true)
end
end)

nowSpawn(function()
    task.wait(4)
local okIJ, errIJ = pcall(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UIS        = game:GetService("UserInputService")
    local LP         = Players.LocalPlayer

    _G.InfiniteJumpEnabled = true
    local lastJump, conn = 0, nil

    local function setInfiniteJump(en)
        _G.InfiniteJumpEnabled = en
        if conn then conn:Disconnect(); conn = nil end
        if not en then return end
        conn = RunService.Heartbeat:Connect(function()
            if not _G.InfiniteJumpEnabled then return end
            if not UIS:IsKeyDown(Enum.KeyCode.Space) then return end
            local now = tick()
            if now - lastJump < 0.1 then return end
            local c = LP.Character
            if not c then return end
            local hrp = c:FindFirstChild("HumanoidRootPart")
            local hum = c:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum or hum.Health <= 0 then return end
            lastJump = now
            hrp.AssemblyLinearVelocity =
                Vector3.new(hrp.AssemblyLinearVelocity.X, 70, hrp.AssemblyLinearVelocity.Z)
        end)
    end
    _G.setInfiniteJump = setInfiniteJump

    setInfiniteJump(true)
end)

if not okIJ then warn("[INFJUMP] BLOC EN ERREUR: " .. tostring(errIJ)) end
end)

nowSpawn(function()
local okAR, errAR = pcall(function()
    local Players           = game:GetService("Players")
    local RunService        = game:GetService("RunService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Workspace         = workspace
    local player            = Players.LocalPlayer
    while not player do task.wait(); player = Players.LocalPlayer end

    local Config = { AntiRagdoll = false }
    local function setToggle() end
    local function saveConfig() end

    do
        local antiRagdollConnections = {}
        local antiRagdollCharacter, antiRagdollHumanoid, antiRagdollRootPart, antiRagdollAnimator
        local lastVelocity = Vector3.new(0, 0, 0)
        local velocityChangeThreshold = 40
        local velocityMagnitudeThreshold = 25
        local maxVelocity = 15

        local function isFlyingCarpetActive()
            if not antiRagdollCharacter then return false end
            local tool = antiRagdollCharacter:FindFirstChildWhichIsA("Tool")
            if not tool then return false end
            local hrp = antiRagdollCharacter:FindFirstChild("HumanoidRootPart")
            if hrp then
                for _, obj in ipairs(hrp:GetChildren()) do
                    if obj:IsA("BodyVelocity") or obj:IsA("BodyPosition") or obj:IsA("BodyGyro") then
                        return true
                    end
                end
            end
            return false
        end

        local function isRagdolled()
            if not antiRagdollHumanoid then return false end
            local state = antiRagdollHumanoid:GetState()
            return state == Enum.HumanoidStateType.Physics
                or state == Enum.HumanoidStateType.Ragdoll
                or state == Enum.HumanoidStateType.FallingDown
                or state == Enum.HumanoidStateType.GettingUp
        end

        local function enableAntiRagdollControls()
            pcall(function()
                local PlayerModule = player:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 10)
                require(PlayerModule):GetControls():Enable()
            end)
        end

        local function cleanupRagdoll()
            if not antiRagdollCharacter then return end
            local carpetEquipped = isFlyingCarpetActive()

            local function processChildren(parent)
                for _, obj in ipairs(parent:GetChildren()) do
                    if obj:IsA("BallSocketConstraint") or obj:IsA("NoCollisionConstraint") or obj:IsA("HingeConstraint")
                        or (obj:IsA("Attachment") and (obj.Name == "A" or obj.Name == "B")) then
                        obj:Destroy()
                    elseif obj:IsA("BodyVelocity") or obj:IsA("BodyPosition") or obj:IsA("BodyGyro") then
                        if not carpetEquipped then obj:Destroy() end
                    elseif obj:IsA("Motor6D") then
                        obj.Enabled = true
                    elseif obj:IsA("BasePart") then
                        for _, child in ipairs(obj:GetChildren()) do
                            if child:IsA("BallSocketConstraint") or child:IsA("NoCollisionConstraint") or child:IsA("HingeConstraint") or child:IsA("Motor6D") then
                                if child:IsA("Motor6D") then
                                    child.Enabled = true
                                else
                                    child:Destroy()
                                end
                            elseif child:IsA("Attachment") and (child.Name == "A" or child.Name == "B") then
                                child:Destroy()
                            end
                        end
                    end
                end
            end

            pcall(function() processChildren(antiRagdollCharacter) end)

            if antiRagdollAnimator then
                for _, track in pairs(antiRagdollAnimator:GetPlayingAnimationTracks()) do
                    local animName = track.Animation and track.Animation.Name:lower() or ""
                    if animName:find("rag") or animName:find("fall") or animName:find("hurt") or animName:find("down") then
                        track:Stop(0)
                    end
                end
            end
        end

        local function setupAntiRagdollCharacter(char)
            antiRagdollCharacter = char
            antiRagdollHumanoid = char:WaitForChild("Humanoid", 10)
            antiRagdollRootPart = char:WaitForChild("HumanoidRootPart", 10)
            antiRagdollAnimator = antiRagdollHumanoid and antiRagdollHumanoid:WaitForChild("Animator", 10)
            lastVelocity = Vector3.new(0, 0, 0)
        end

        local function clearAntiRagdollConnections()
            for _, c in pairs(antiRagdollConnections) do
                pcall(function() c:Disconnect() end)
            end
            antiRagdollConnections = {}
        end

        local function setupAntiRagdollConnections()
            clearAntiRagdollConnections()
            if not antiRagdollHumanoid or not antiRagdollRootPart then return end

            table.insert(antiRagdollConnections, antiRagdollHumanoid.StateChanged:Connect(function()
                if (_G.AntiRagdollEnabled or _G.antiKnockbackEnabled) and isRagdolled() then
                    if not isFlyingCarpetActive() then
                        antiRagdollHumanoid:ChangeState(Enum.HumanoidStateType.Running)
                    end
                    cleanupRagdoll()
                    pcall(function() Workspace.CurrentCamera.CameraSubject = antiRagdollHumanoid end)
                    enableAntiRagdollControls()
                end
            end))

            pcall(function()
                local impulse
                if _G.MonsterGetRemote then
                    impulse = _G.MonsterGetRemote("RemoteEvent", "CombatService/ApplyImpulse")
                end
                if not impulse then
                    local pkgs = ReplicatedStorage:FindFirstChild("Packages")
                    local net  = pkgs and pkgs:FindFirstChild("Net")
                    impulse = net and net:FindFirstChild("RE/CombatService/ApplyImpulse")
                end
                if impulse then
                    table.insert(antiRagdollConnections, impulse.OnClientEvent:Connect(function()
                        if (_G.AntiRagdollEnabled or _G.antiKnockbackEnabled) and isRagdolled() then
                            antiRagdollRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                        end
                    end))
                end
            end)

            table.insert(antiRagdollConnections, antiRagdollCharacter.DescendantAdded:Connect(function()
                if (_G.AntiRagdollEnabled or _G.antiKnockbackEnabled) and isRagdolled() then
                    cleanupRagdoll()
                end
            end))

            table.insert(antiRagdollConnections, RunService.Heartbeat:Connect(function()
                if (_G.AntiRagdollEnabled or _G.antiKnockbackEnabled) and isRagdolled() then

                    if _G.MonsterStealHold then return end
                    if antiRagdollRootPart.AssemblyLinearVelocity.Magnitude > 60 then
                        lastVelocity = antiRagdollRootPart.AssemblyLinearVelocity
                        return
                    end
                    cleanupRagdoll()
                    local velocity = antiRagdollRootPart.AssemblyLinearVelocity
                    if (velocity - lastVelocity).Magnitude > velocityChangeThreshold
                        and velocity.Magnitude > velocityMagnitudeThreshold then
                        antiRagdollRootPart.AssemblyLinearVelocity = velocity.Unit * math.min(velocity.Magnitude, maxVelocity)
                    end
                    lastVelocity = velocity
                end
            end))

            enableAntiRagdollControls()
            cleanupRagdoll()
        end

        local function startAntiRagdoll()
            _G.AntiRagdollEnabled = true
            _G.antiKnockbackEnabled = true
            Config.AntiRagdoll = true; setToggle("Anti Ragdoll", true); saveConfig()
            if player.Character then
                setupAntiRagdollCharacter(player.Character)
                setupAntiRagdollConnections()
            end
        end

        local function stopAntiRagdoll()
            _G.AntiRagdollEnabled = false
            _G.antiKnockbackEnabled = false
            Config.AntiRagdoll = false; setToggle("Anti Ragdoll", false); saveConfig()
            clearAntiRagdollConnections()
        end

        _G.toggleAntiRagdoll = function(enabled)
            if enabled then startAntiRagdoll() else stopAntiRagdoll() end
        end
        _G.enableAntiKnockback = function() startAntiRagdoll() end
        _G.disableAntiKnockback = function() stopAntiRagdoll() end

        player.CharacterAdded:Connect(function(char)
            clearAntiRagdollConnections()
            antiRagdollCharacter = nil; antiRagdollHumanoid = nil; antiRagdollRootPart = nil; antiRagdollAnimator = nil
            local humanoid = char:WaitForChild("Humanoid", 10)
            local rootPart = char:WaitForChild("HumanoidRootPart", 10)
            if not humanoid or not rootPart then return end
            task.wait(0.2)
            setupAntiRagdollCharacter(char)
            if _G.AntiRagdollEnabled or _G.antiKnockbackEnabled then
                setupAntiRagdollConnections()
            end
        end)

        if player.Character then
            setupAntiRagdollCharacter(player.Character)
            if _G.AntiRagdollEnabled or _G.antiKnockbackEnabled then
                setupAntiRagdollConnections()
            end
        end
    end

    if _G.toggleAntiRagdoll then _G.toggleAntiRagdoll(true) end
end)

if not okAR then warn("[ANTIRAGDOLL] BLOC EN ERREUR: " .. tostring(errAR)) end
end)

nowSpawn(function()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    if not LocalPlayer then return end

    local NO_COLLIDE_GROUP = "PlayerNoCollision"

    local function applyChar(char)
        local hrp = char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart", 10)
        if not hrp then return end
        local function setPart(part)
            if part:IsA("BasePart") and part.Name ~= "__HITBOX" then
                pcall(function() part.CollisionGroup = NO_COLLIDE_GROUP end)
            end
        end
        for _, part in ipairs(char:GetDescendants()) do setPart(part) end
        char.DescendantAdded:Connect(setPart)
    end

    if LocalPlayer.Character then task.spawn(applyChar, LocalPlayer.Character) end
    LocalPlayer.CharacterAdded:Connect(applyChar)
end)

nowSpawn(function()

    local antiGummy = true
    local antiGummyRespawnGraceUntil = 0

    Player.CharacterAdded:Connect(function(char)
        local hum = char:WaitForChild("Humanoid", 5)
        if not hum then return end
        antiGummyRespawnGraceUntil = tick() + 1.5
    end)

    local function clearGummyToolBlockState(char)
        for _, inst in ipairs({ Player, char }) do
            if inst then
                if inst:GetAttribute("BlockTools") ~= nil and inst:GetAttribute("BlockTools") ~= false then
                    inst:SetAttribute("BlockTools", false)
                end
                if inst:GetAttribute("Web") ~= nil and inst:GetAttribute("Web") ~= false then
                    inst:SetAttribute("Web", false)
                end
            end
        end
        if char and char:GetAttribute("BackpackReady") == false then
            char:SetAttribute("BackpackReady", true)
        end
    end

    local function deleteGummyBears()
        for _, obj in ipairs(Workspace:GetChildren()) do
            if obj.Name == "GummyBear" then
                pcall(function() obj:Destroy() end)
            end
        end
    end

    Workspace.ChildAdded:Connect(function(child)
        if antiGummy and child.Name == "GummyBear" then
            pcall(function() child:Destroy() end)
        end
    end)

    task.spawn(function()
        while task.wait(0.1) do
            if not antiGummy then continue end
            local char = Player.Character
            if not char then continue end
            local hum = char:FindFirstChildOfClass("Humanoid")
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hum or not hrp then continue end
            if tick() >= antiGummyRespawnGraceUntil then
                clearGummyToolBlockState(char)
            end
        end
    end)

    deleteGummyBears()

    _G.AntiGummy = {
        set = function(on)
            antiGummy = on and true or false
            if antiGummy then deleteGummyBears() end
        end,
    }
end)
if not okAG then warn("[ANTI-GUMMY] BLOC EN ERREUR: " .. tostring(errAG)) end
stagSpawn(function()
    _G.CleanErrorGUIs = true
    local GS
    if cloneref then
        pcall(function() GS = cloneref(game:GetService("GuiService")) end)
    end
    GS = GS or game:GetService("GuiService")
    task.spawn(function()
        while true do
            if _G.CleanErrorGUIs then pcall(function() GS:ClearError() end) end
            task.wait(1)
        end
    end)
end)

nowSpawn(function()
local okCC, errCC = pcall(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UIS        = game:GetService("UserInputService")
    local LP         = Players.LocalPlayer
    local PG         = LP:WaitForChild("PlayerGui")
    local guiParent  = (gethui and gethui()) or game:GetService("CoreGui") or PG

    local SPEED_BOOST_TOOL_NAMES = {
        ["Flying Carpet"] = true, ["Carpet"] = true, ["Cloud"] = true,
        ["Witch's Broom"] = true, ["Cupid's Wings"] = true, ["Santa's Sleigh"] = true,
        ["Magic Carpet"] = true, ["Waverider"] = true,
    }

    local carpetOn, carpetConn, toolConn = false, nil, nil
    local refreshUI

    local function preferredTool()
        local t = _G.MonsterCarpetTool
        if type(t) == "string" and t ~= "" then return t end
        return "Flying Carpet"
    end

    local function isSpeedBoostTool(tool)
        if not tool or not tool:IsA("Tool") then return false end
        if SPEED_BOOST_TOOL_NAMES[tool.Name] then return true end
        return tool.Name == preferredTool()
    end

    local function getEquippedTool(char)
        if not char then return nil end
        return char:FindFirstChildWhichIsA("Tool")
    end

    local function equipSpeedBoostToolOnce(c, hum)
        if not c or not hum then return nil end
        local bp = LP:FindFirstChild("Backpack")
        local pref = preferredTool()
        if c:FindFirstChild(pref) then return pref end
        local tb = bp and bp:FindFirstChild(pref)
        if tb then pcall(function() hum:EquipTool(tb) end); return pref end
        for name in pairs(SPEED_BOOST_TOOL_NAMES) do
            if c:FindFirstChild(name) then return name end
            local t = bp and bp:FindFirstChild(name)
            if t then pcall(function() hum:EquipTool(t) end); return name end
        end
        return nil
    end

    local function isCarpetSpeedBlocked()
        if _G._isTpMoving then return true end
        if _G.MonsterStealHold then return true end
        if LP:GetAttribute("Stealing") then return true end
        return false
    end
    _G.isCarpetSpeedBlocked = isCarpetSpeedBlocked

    local setCarpetSpeed
    setCarpetSpeed = function(en)
        if en and isCarpetSpeedBlocked() then return end
        carpetOn = en
        _G.MonsterCarpetSpeedEnabled = carpetOn
        local carpetCfg = _G.HubCfg and _G.HubCfg.get("carpet")
        if carpetCfg then carpetCfg.enabled = carpetOn; pcall(_G.HubCfg.save) end
        if refreshUI then refreshUI() end
        if carpetConn then carpetConn:Disconnect(); carpetConn = nil end
        if not en then return end

        local c = LP.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        if c and hum then equipSpeedBoostToolOnce(c, hum) end

        carpetConn = RunService.Heartbeat:Connect(function()
            local ch = LP.Character
            if not ch then return end
            local hrp = ch:FindFirstChild("HumanoidRootPart")
            if isCarpetSpeedBlocked() then
                if hrp then
                    hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
                end
                return
            end
            local hm = ch:FindFirstChildOfClass("Humanoid")
            if not hm or not hrp then return end
            local equipped = getEquippedTool(ch)

            if equipped and not isSpeedBoostTool(equipped) then
                hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
                setCarpetSpeed(false)
                return
            end
            
                            if equipped and isSpeedBoostTool(equipped) then
                local md = hm.MoveDirection
                local vy = hrp.AssemblyLinearVelocity.Y
                
                -- Preserve vertical momentum: the old +/-40 clamp cancelled Infinite Jump.
                -- Only damp extreme downward fall speed; upward jump impulses pass through.
                if vy < -65 then vy = -65 end
                
                if md.Magnitude > 0 then
                    -- CHANGE THESE TWO NUMBERS TO YOUR LIKING
                    local normalSpeed = 65 -- Normal Carpet Speed
                    local tpSpeed = 130   -- TP/Sprint Carpet Speed
                    
                    local speed = normalSpeed
                    -- If you hold LeftShift, it uses the fast TP speed
                    if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then
                        speed = tpSpeed
                    end
                    
                    -- THE JIGGLE EFFECT (Left/Right strafing)
                    local rightVector = hrp.CFrame.RightVector
                    local jiggleForce = math.sin(tick() * 15) * 15 
                    
                                        local forward = hrp.CFrame.LookVector
                    local newVel = (forward * speed) + (rightVector * jiggleForce)
                    hrp.AssemblyLinearVelocity = Vector3.new(newVel.X, vy, newVel.Z)
                else
                    hrp.AssemblyLinearVelocity = Vector3.new(0, vy, 0)
                end
            end
        end)
    end
    _G.setCarpetSpeed = setCarpetSpeed
    _G.toggleCarpetSpeed = function() setCarpetSpeed(not carpetOn) end

    local function stopFromToolSwitch(char)
        if not carpetOn or not char then return end
        local equipped = getEquippedTool(char)
        if equipped and not isSpeedBoostTool(equipped) then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0) end
            setCarpetSpeed(false)
        end
    end

    local function bindToolWatch(char)
        if toolConn then pcall(function() toolConn:Disconnect() end); toolConn = nil end
        if not char then return end
        toolConn = char.ChildAdded:Connect(function(child)
            if child:IsA("Tool") then
                task.defer(function() stopFromToolSwitch(char) end)
            end
        end)
    end

    LP.CharacterAdded:Connect(function(char)
        bindToolWatch(char)
        if carpetOn then
            task.defer(function()
                local hum = char:WaitForChild("Humanoid", 10)
                if hum and carpetOn then equipSpeedBoostToolOnce(char, hum) end
            end)
        end
    end)
    if LP.Character then bindToolWatch(LP.Character) end

    local function removeFloatPlatform()
        if floatConn then floatConn:Disconnect(); floatConn = nil end
        if floatPart then pcall(function() floatPart:Destroy() end); floatPart = nil end
    end

    local function createFloatPlatform()
        removeFloatPlatform()
        local c = LP.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local p = Instance.new("Part")
        p.Size = Vector3.new(7, 1, 7)
        p.Anchored = true; p.CanCollide = true
        p.CanTouch = false; p.CanQuery = false
        p.Transparency = 1; p.CastShadow = false
        p.CFrame = CFrame.new(hrp.Position - Vector3.new(0, 3.35, 0))
        p.Parent = workspace
        floatPart = p
        floatConn = RunService.Heartbeat:Connect(function()
            if not floatOn then return end
            local ch = LP.Character
            local h = ch and ch:FindFirstChild("HumanoidRootPart")
            if h and floatPart then
                floatPart.CFrame = CFrame.new(h.Position - Vector3.new(0, 3.35, 0))
            end
        end)
    end

    local function setFloat(on)
        if on and LP:GetAttribute("Stealing") then
            if refreshUI then refreshUI() end
            return
        end
        floatOn = on
        _G.MonsterFloatEnabled = floatOn
        if _G.HubCfg then
            local cfg = _G.HubCfg.get("carpet")
            cfg.floatEnabled = floatOn
            pcall(_G.HubCfg.save)
        end
        if on then createFloatPlatform() else removeFloatPlatform() end
        if refreshUI then refreshUI() end
    end
    _G.setFloat = setFloat
    _G.toggleFloat = function() setFloat(not floatOn) end

    LP:GetAttributeChangedSignal("Stealing"):Connect(function()
        if floatOn and LP:GetAttribute("Stealing") then setFloat(false) end
    end)

    LP.CharacterAdded:Connect(function()
        task.wait(0.5)
        if floatOn then removeFloatPlatform(); createFloatPlatform() end
    end)

    local kbCfg = _G.HubCfg.get("carpet")
    if kbCfg.floatEnabled == true then task.defer(function() setFloat(true) end) end
    local savedCarpetEnabled = kbCfg.enabled
    if savedCarpetEnabled == true then task.defer(function() setCarpetSpeed(true) end) end
    local panelFrame
    local binds = {
        { id = "carpet", label = "Carpet Speed",
          key = (type(_G.MonsterCarpetSpeedKeyName) == "string" and _G.MonsterCarpetSpeedKeyName) or "Q",
          run = function() setCarpetSpeed(not carpetOn) end },
        { id = "float",  label = "Float", key = "Z",
          run = function() setFloat(not floatOn) end },
        { id = "reset",  label = "Fling Up", key = "X",
          run = function() if _G.FlingUp then task.spawn(_G.FlingUp) end end },
        { id = "invis",  label = "Invisible Steal", key = "U",
          run = function() if _G.toggleInvisibleSteal then pcall(_G.toggleInvisibleSteal) end end },
        { id = "walkspeed", label = "WalkSpeed", key = "H",
          run = function()
              if _G.setWalkSpeedEnabled then
                  _G.MonsterWSEnabled = not _G.MonsterWSEnabled
                  _G.setWalkSpeedEnabled(_G.MonsterWSEnabled)
              end
          end },
        { id = "drop",   label = "Drop Brainrot", key = "G",
          run = function() if _G.MonsterDropBrainrot then pcall(_G.MonsterDropBrainrot) end end },
        { id = "faceaway", label = "Face Away", key = "F",
          run = function() if _G.MonsterToggleFaceAway then pcall(_G.MonsterToggleFaceAway) end end },
        { id = "kick",   label = "Kick", key = "Y",
          run = function() if _G.MonsterKick then pcall(_G.MonsterKick) end end },
        { id = "autobuy", label = "Auto Buy", key = "K",
          run = function() if _G.MonsterToggleAutoBuy then pcall(_G.MonsterToggleAutoBuy) end end },
        { id = "joinqueue", label = "Join Queue", key = "J",
          run = function()
              if _G.MonsterToggleJoinQueue then pcall(_G.MonsterToggleJoinQueue) end
              if _G.MonsterRefreshJoinQueueBtn then pcall(_G.MonsterRefreshJoinQueueBtn) end
          end },
                        { id = "clonetp", label = "Clone TP", key = "B",
          run = function()
              _G.MonsterSetTPMode("clone")
              if _G.MonsterStartSideTP then task.spawn(_G.MonsterStartSideTP) end
          end },
        { id = "flashtp", label = "Flash TP", key = "T",
          run = function()
              task.spawn(function()
                  local Players = game:GetService("Players")
                  local LP = Players.LocalPlayer
                  local char = LP.Character
                  local hum = char and char:FindFirstChildOfClass("Humanoid")
                  if not char or not hum then return end
                  
                  local TOOL_NAME = _G.MonsterFlashTPTool or "Flash Teleport"
                  local tool = char:FindFirstChild(TOOL_NAME)
                      or (LP:FindFirstChild("Backpack") and LP.Backpack:FindFirstChild(TOOL_NAME))
                  if not tool or not tool:IsA("Tool") then return end
                  
                  -- If the tool isn't equipped, equip it and WAIT for it to load
                  if tool.Parent ~= char then
                      pcall(function() hum:EquipTool(tool) end)
                      task.wait(0.3) -- Increased wait time to ensure it equips
                  end
                  
                  -- Activate once; repeated activation can consume a second charge.
                  pcall(function() tool:Activate() end)
              end)
          end },
        { id = "menu",   label = "Main Menu", key = "LeftControl",
          run = function() if panelFrame then panelFrame.Visible = not panelFrame.Visible end end },
    }
    local panelX, panelY = 240, 120

    do
        for _, b in ipairs(binds) do
            if type(kbCfg[b.id]) == "string" and #kbCfg[b.id] > 0 then b.key = kbCfg[b.id] end
        end
        if tonumber(kbCfg.x) then panelX = tonumber(kbCfg.x) end
        if tonumber(kbCfg.y) then panelY = tonumber(kbCfg.y) end
        if tonumber(kbCfg.buyRange) then
            local r = math.clamp(math.floor(tonumber(kbCfg.buyRange)), 5, 150)
            _G.MonsterAutoBuyFireRange = r
            _G.MonsterAutoBuyRange     = r
        end
    end
    
    local function saveKb()
        kbCfg.x = panelX; kbCfg.y = panelY
        for _, b in ipairs(binds) do kbCfg[b.id] = b.key end
        _G.HubCfg.save()
    end

    local capturing = nil

    local VK_XBUTTON1, VK_XBUTTON2 = 0x05, 0x06
    local function _norm(s)
        if type(s) ~= "string" or s == "" then return nil end
        if string.find(s, ":", 1, true) then return s end
        return "Key:" .. s
    end
    local function _bindPretty(s)
        local n = _norm(s); if not n then return "NONE" end
        local kind, name = string.match(n, "^([^:]+):(.+)$")
        if kind == "Mouse" then
            local map = { MouseButton1="MB1", MouseButton2="MB2", MouseButton3="MB3", MouseButton4="MB4", XButton1="MB4", MouseButton5="MB5", XButton2="MB5" }
            return map[name] or name
        end
        return name or n
    end
    local function _isMouseBtn(input)
        local nm = input.UserInputType and input.UserInputType.Name
        return nm == "MouseButton1" or nm == "MouseButton2" or nm == "MouseButton3" or nm == "MouseButton4" or nm == "MouseButton5"
    end
    local function _inputMatches(input, bind)
        bind = _norm(bind); if not bind then return false end
        local kind, name = string.match(bind, "^([^:]+):(.+)$")
        if kind == "Key" then
            return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == name
        elseif kind == "Mouse" then
            return input.UserInputType.Name == name
        end
        return false
    end
    local function _vkDown(vk)
        for _, fn in ipairs({ iskeydown, iskeypressed }) do
            if typeof(fn) == "function" then local ok, r = pcall(fn, vk); if ok and r then return true end end
        end
        if typeof(getkeystate) == "function" then
            local ok, r = pcall(getkeystate, vk)
            if ok then
                if r == true then return true end
                if type(r) == "number" and (r < 0 or (bit32 and bit32.band(r, 0x8000) ~= 0)) then return true end
            end
        end
        return false
    end
    local function _sideDown(side)
        local name = "MouseButton" .. tostring(side)
        local ok, uit = pcall(function() return Enum.UserInputType[name] end)
        if ok and uit then local ok2, p = pcall(function() return UIS:IsMouseButtonPressed(uit) end); if ok2 and p then return true end end
        local okk, kc = pcall(function() return Enum.KeyCode[name] end)
        if okk and kc then
            local ok2, p = pcall(function() return UIS:IsKeyDown(kc) end); if ok2 and p then return true end
            if typeof(iskeydown) == "function" then local ok3, p3 = pcall(iskeydown, kc); if ok3 and p3 then return true end end
        end
        return _vkDown(side == 5 and VK_XBUTTON2 or VK_XBUTTON1)
    end
    local function _bindIsSide(bind, side)
        bind = _norm(bind); if not bind then return false end
        local want = "Mouse:MouseButton" .. tostring(side)
        if bind == want then return true end
        if side == 4 and (bind == "Mouse:XButton1" or bind == "Mouse:MB4") then return true end
        if side == 5 and (bind == "Mouse:XButton2" or bind == "Mouse:MB5") then return true end
        return false
    end

    local function _onSide(side)
        if capturing then
            local b = capturing; capturing = nil
            b.key = "Mouse:MouseButton" .. tostring(side); saveKb()
            if b.refresh then b.refresh() end
            return
        end
        for _, b in ipairs(binds) do
            if _bindIsSide(b.key, side) then b.run(); return end
        end
    end

    UIS.InputBegan:Connect(function(input, gameProcessed)
        if capturing then
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local b = capturing; capturing = nil
                local nm = input.KeyCode.Name
                if nm ~= "Escape" then b.key = "Key:" .. nm; saveKb() end
                if b.refresh then b.refresh() end
            elseif _isMouseBtn(input) and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                local b = capturing; capturing = nil
                b.key = "Mouse:" .. input.UserInputType.Name; saveKb()
                if b.refresh then b.refresh() end
            end
            return
        end

        for _, b in ipairs(binds) do
            if not (_bindIsSide(b.key, 4) or _bindIsSide(b.key, 5)) and _inputMatches(input, b.key) then
                if b.id ~= "reset" and b.id ~= "menu" and gameProcessed then return end
                b.run()
                return
            end
        end
    end)

    do
        local prev4, prev5 = false, false
        game:GetService("RunService").Heartbeat:Connect(function()
            local need = capturing ~= nil
            if not need then
                for _, b in ipairs(binds) do
                    if _bindIsSide(b.key, 4) or _bindIsSide(b.key, 5) then need = true; break end
                end
            end
            if not need then prev4, prev5 = false, false; return end
            local d4, d5 = _sideDown(4), _sideDown(5)
            if d4 and not prev4 then _onSide(4) end
            if d5 and not prev5 then _onSide(5) end
            prev4, prev5 = d4, d5
        end)
    end

    pcall(function()
        local old = guiParent:FindFirstChild("CarpetCloneUI")
        if old then old:Destroy() end
    end)
    local sg = Instance.new("ScreenGui")
    sg.Name = "CarpetCloneUI"; sg.ResetOnSpawn = false; sg.DisplayOrder = 129
    pcall(function() sg.Parent = guiParent end)
    if not sg.Parent then sg.Parent = PG end

    local ROWH = 36
    local ay = #binds * ROWH + 6
    local f, body = UI.panel({
        name = "Panel", title = "MONSTER KEYBINDS", w = 280,
        h = 36 + ay + 3 * 44 + 6,
        x = panelX, y = panelY, parent = sg,
        onDrop = function(fr)
            panelX, panelY = fr.AbsolutePosition.X, fr.AbsolutePosition.Y
            saveKb()
        end,
    })
    panelFrame = f
    _G.MonsterOpenKeybinds = function()
        if panelFrame and panelFrame.Parent then panelFrame.Visible = true end
    end
    f.Visible = false

    do
        local gearGui = Instance.new("ScreenGui")
        gearGui.Name = "MonsterGearIcon"; gearGui.ResetOnSpawn = false
        gearGui.IgnoreGuiInset = true; gearGui.DisplayOrder = 130
        pcall(function() gearGui.Parent = guiParent end)
        if not gearGui.Parent then gearGui.Parent = PG end
        local gear = UI.smallButton({ parent = gearGui, w = 34, h = 34, text = "\u{2699}", textSize = 20,
            onClick = function()
                if panelFrame then panelFrame.Visible = not panelFrame.Visible end
            end })
        gear.Position = UDim2.new(1, -44, 0, 10)
        gear.BackgroundTransparency = 1
        gear.TextTransparency = 1
        gear.AutoButtonColor = false
        for _, c in ipairs(gear:GetChildren()) do
            if c:IsA("UIStroke") then c:Destroy() end
        end
    end

    for i, b in ipairs(binds) do
        local y = (i - 1) * ROWH
        local row = UI.row({ parent = body, y = y, h = 32 })
        UI.label({ parent = row, x = 10, y = 0, w = 145, h = 32, text = b.label, size = 12 })

        local kb = UI.smallButton({ parent = row, pos = UDim2.new(1, -94, 0, 3), w = 84, h = 26, textSize = 12 })

        b.refresh = function()
            kb.Text = _bindPretty(b.key)
            local on = (b.id == "carpet" and carpetOn) or (b.id == "float" and floatOn)
                or (b.id == "faceaway" and _G.MonsterFaceAwayOn == true)
            kb.BackgroundColor3 = on and UI.C.BTN_ON or UI.C.BTN
            kb.TextColor3 = on and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
        end
        b.refresh()

        kb.MouseButton1Click:Connect(function()
            if capturing and capturing.refresh then capturing.refresh() end
            capturing = b
            kb.Text = "..."
            kb.BackgroundColor3 = UI.C.ACCENT2
        end)
    end

    UI.slider({ parent = body, y = ay, label = "FOV", min = 50, max = 120, step = 5,
        get = function() return tonumber(_G.MonsterFOV) or 70 end,
        set = function(v) if _G.setFOV then _G.setFOV(v) end end,
        onChange = function(v, final) if final then saveKb() end end })

    do
        local AB_MIN, AB_MAX = 5, 150
        local R0 = tonumber(kbCfg.buyRange)
        if not R0 then R0 = 60 end
        R0 = math.clamp(math.floor(R0), AB_MIN, AB_MAX)

        local function apply(v, persist)
            v = math.clamp(math.floor(v + 0.5), AB_MIN, AB_MAX)
            _G.MonsterAutoBuyFireRange = v
            _G.MonsterAutoBuyRange     = v
            if persist then kbCfg.buyRange = v; pcall(_G.HubCfg.save) end
        end
        apply(R0, false)

        UI.slider({ parent = body, y = ay + 44, label = "Buy Range (studs)", min = AB_MIN, max = AB_MAX, step = 1,
            get = function() return tonumber(_G.MonsterAutoBuyFireRange) or R0 end,
            set = function(v) apply(v, false) end,
            onChange = function(v, final) if final then apply(v, true) end end })
    end

    do
        local XR_MIN, XR_MAX = 0, 100
        local a0 = tonumber(kbCfg.xrayAlpha)
        if not a0 then a0 = tonumber(_G.XRayAlpha) or 0.60 end
        local P0 = math.clamp(math.floor(a0 * 100 + 0.5), XR_MIN, XR_MAX)

        local reapplyPending = false
        local function scheduleReapply()
            if reapplyPending then return end
            reapplyPending = true
            task.delay(0.12, function()
                reapplyPending = false
                if type(_G.setXRay) == "function" and _G.XRayEnabled then
                    pcall(_G.setXRay, true)
                end
            end)
        end

        local function apply(p, persist)
            p = math.clamp(math.floor(p + 0.5), XR_MIN, XR_MAX)
            _G.XRayAlpha = p / 100
            scheduleReapply()
            if persist then kbCfg.xrayAlpha = _G.XRayAlpha; pcall(_G.HubCfg.save) end
        end

        _G.XRayAlpha = P0 / 100
        scheduleReapply()

        UI.slider({ parent = body, y = ay + 88, label = "X-Ray %", min = XR_MIN, max = XR_MAX, step = 1,
            get = function() return math.floor((tonumber(_G.XRayAlpha) or 0.60) * 100 + 0.5) end,
            set = function(p) apply(p, false) end,
            onChange = function(p, final) if final then apply(p, true) end end })
    end

    refreshUI = function()
        for _, b in ipairs(binds) do if b.refresh then pcall(b.refresh) end end
    end

end)

if not okCC then warn("[CARPET/CLONE] BLOC EN ERREUR: " .. tostring(errCC)) end
end)

stagSpawn(function()
local okZ, errZ = pcall(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP         = Players.LocalPlayer

    _G.UnlockZoom = true

    local _zoomLast = 0
    RunService.RenderStepped:Connect(function()
        if not _G.UnlockZoom then return end

        local now = os.clock()
        if now - _zoomLast < 0.4 then return end
        _zoomLast = now
        pcall(function()
            if LP.CameraMaxZoomDistance ~= 128 then
                LP.CameraMaxZoomDistance = 128
            end
            if LP.CameraMinZoomDistance > 0.5 then
                LP.CameraMinZoomDistance = 0.5
            end
            if LP.DevCameraOcclusionMode ~= Enum.DevCameraOcclusionMode.Invisicam then
                LP.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
            end
        end)
    end)
end)

if not okZ then warn("[ZOOM] BLOC EN ERREUR: " .. tostring(errZ)) end
end)

nowSpawn(function()
    task.wait(4)
local okAK, errAK = pcall(function()
    local Players         = game:GetService("Players")
    local TeleportService = game:GetService("TeleportService")
    local HS              = game:GetService("HttpService")
    local LP              = Players.LocalPlayer
    local PG              = LP:WaitForChild("PlayerGui")
    local guiParent       = (gethui and gethui()) or game:GetService("CoreGui") or PG

    local cfg = _G.HubCfg.get("autokick")
    if _G.AutoKickOnSteal == nil then _G.AutoKickOnSteal = true end
    if _G.AutoKickKeyword == nil then _G.AutoKickKeyword = "you stole" end
    if _G.MonsterPrivateCode == nil then _G.MonsterPrivateCode = "" end

    _G.MonsterKickAfterBuy = true
    local panelX, panelY = 240, 300
    do
        if type(cfg.on) == "boolean" then _G.AutoKickOnSteal = cfg.on end
        if tonumber(cfg.x) then panelX = tonumber(cfg.x) end
        if tonumber(cfg.y) then panelY = tonumber(cfg.y) end
        if type(cfg.psCode) == "string" then _G.MonsterPrivateCode = cfg.psCode end
    end
    local function saveCfg()
        cfg.on = _G.AutoKickOnSteal; cfg.x = panelX; cfg.y = panelY
        cfg.psCode = _G.MonsterPrivateCode
        _G.HubCfg.save()
    end

    local fired = false
    local function doKick()
        if fired then return end
        fired = true

        local code = _G.MonsterPrivateCode
        if type(code) == "string" and code ~= "" then
            task.delay(0.2, function()
                pcall(function()
                    game:GetService("ExperienceService"):LaunchExperience({
                        placeId = game.PlaceId,
                        linkCode = code,
                    })
                end)
            end)
            return
        end
        pcall(function() game:Shutdown() end)
        pcall(function() LP:Kick("\nAuto Kick") end)
    end

    _G.MonsterDoAutoKick = doKick

    local function check(txt)
        if not _G.AutoKickOnSteal then return end
        if type(txt) ~= "string" or txt == "" then return end
        local kw = tostring(_G.AutoKickKeyword or "you stole")
        if string.find(string.lower(txt), kw, 1, true) then doKick() end
    end

    local hooked = setmetatable({}, { __mode = "k" })
    local function hookObj(obj)
        if hooked[obj] then return end
        hooked[obj] = true
        check(obj.Text)
        obj:GetPropertyChangedSignal("Text"):Connect(function() check(obj.Text) end)
    end

    local function isText(o)
        return o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox")
    end

    local function watchRoot(root)
        for _, obj in ipairs(root:GetDescendants()) do
            if isText(obj) then hookObj(obj) end
        end
        root.DescendantAdded:Connect(function(desc)
            if isText(desc) then hookObj(desc) end
        end)
    end

    for _, g in ipairs(PG:GetChildren()) do pcall(watchRoot, g) end
    PG.ChildAdded:Connect(function(g) pcall(watchRoot, g) end)

    local function rejoin()
        local jobId = game.JobId
        task.spawn(function()
            if not jobId or jobId == "" then return end
            for _ = 1, 4 do
                local ok = pcall(function()
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, jobId, LP)
                end)
                if ok then break end
                task.wait(1.5)
            end
        end)
    end
    _G.Rejoin = rejoin

    pcall(function()
        local old = guiParent:FindFirstChild("AutoKickUI")
        if old then old:Destroy() end
    end)
    local sg = Instance.new("ScreenGui")
    sg.Name = "AutoKickUI"; sg.ResetOnSpawn = false; sg.DisplayOrder = 131
    pcall(function() sg.Parent = guiParent end)
    if not sg.Parent then sg.Parent = PG end

    local f, body = UI.panel({
        name = "Panel", title = "MONSTER UTILITY", w = 180, h = 160,
        x = panelX, y = panelY, parent = sg,
        onDrop = function(fr)
            panelX, panelY = fr.AbsolutePosition.X, fr.AbsolutePosition.Y
            saveCfg()
        end,
    })

    local b, setOnAK = UI.button({ parent = body, y = 0 })
    b.Size = UDim2.new(1, -44, 0, UI.BTN_H)
    local function refresh()
        b.Text = "AUTO KICK" .. (_G.AutoKickOnSteal and ": ON" or ": OFF")
        setOnAK(_G.AutoKickOnSteal)
    end
    b.MouseButton1Click:Connect(function()
        _G.AutoKickOnSteal = not _G.AutoKickOnSteal
        refresh(); saveCfg()
    end)
    refresh()

    local rb
    rb = UI.button({ parent = body, y = 30, text = "REJOIN", onClick = function()
        rb.Text = "REJOIN..."
        rejoin()
    end })

    local jq, setOnJQ = UI.button({ parent = body, y = 60, text = "JOIN QUEUE: OFF" })
    local function refreshJQ()
        local on = _G.MonsterJoinQueueEnabled == true
        jq.Text = "JOIN QUEUE" .. (on and ": ON" or ": OFF")
        setOnJQ(on)
    end
    refreshJQ()
    _G.MonsterRefreshJoinQueueBtn = refreshJQ
    jq.MouseButton1Click:Connect(function()
        if _G.MonsterToggleJoinQueue then pcall(_G.MonsterToggleJoinQueue) end
        refreshJQ()
    end)

    local jqTok = 0
    _G.MonsterJoinQueueStatus = function(text, isError)
        jqTok = jqTok + 1
        local myTok = jqTok
        jq.Text = tostring(text)
        task.delay(2.5, function()
            if jqTok == myTok then refreshJQ() end
        end)
    end

    local kb = UI.button({ parent = body, y = 90, text = "KICK", onClick = function()
        pcall(function() LP:Kick("\nMonster") end)
    end })
    kb.Size = UDim2.new(0.5, -UI.PAD - 2, 0, UI.BTN_H)
    kb.TextColor3 = UI.C.DANGER
    kb.BackgroundColor3 = UI.C.BG

    local AJ_FILE = "EXEC_AJ_SCRIPT.txt"
    local function ajLoad()
        if readfile then
            local ok, src = pcall(readfile, AJ_FILE)
            if ok and type(src) == "string" and src:match("%S") then return src end
        end
        return ""
    end
    local function ajSave(src)
        if not writefile then return false end
        return pcall(writefile, AJ_FILE, src)
    end
    local ajScript = ajLoad()
    local ajBusy, ajActive = false, false
    local aj
    aj = UI.button({ parent = body, y = 90, text = "AJ", onClick = function()
        if ajBusy or ajActive then return end
        ajBusy = true
        aj.Text = "LOADING..."
        task.spawn(function()
            local ok, err = pcall(function()
                if type(ajScript) ~= "string" or not ajScript:match("%S") then
                    error("no saved script (gear -> AJ SCRIPT)")
                end
                local chunk, cerr = loadstring(ajScript)
                if not chunk then error(cerr or "compile error") end
                chunk()
            end)
            ajBusy = false
            if ok then
                ajActive = true
                aj.Text = "AJ: ACTIVE"
                aj.BackgroundColor3 = UI.C.BTN_ON
                aj.TextColor3 = Color3.fromRGB(0, 0, 0)
            else
                aj.Text = "AJ: RETRY"
                aj.BackgroundColor3 = UI.C.DANGER
                UI.notify("AJ", tostring(err), true)
                task.delay(1.5, function()
                    if not ajActive and aj.Parent then
                        aj.Text = "AJ"; aj.BackgroundColor3 = UI.C.BTN
                    end
                end)
            end
        end)
    end })
    aj.Size = UDim2.new(0.5, -UI.PAD - 2, 0, UI.BTN_H)
    aj.Position = UDim2.new(0.5, 2, 0, 90)

    local pop = Instance.new("Frame", f)
    pop.Size = UDim2.fromOffset(180, 196)
    pop.Position = UDim2.fromOffset(0, 164)
    pop.BackgroundColor3 = UI.C.PANEL
    pop.BorderSizePixel = 0; pop.Active = true; pop.Visible = false
    UI.corner(pop, 10); UI.stroke(pop)

    local pt = UI.label({ parent = pop, x = 0, y = 4, h = 20, bold = true, size = 11,
        text = "PRIVATE SERVER CODE", align = Enum.TextXAlignment.Center })
    pt.Size = UDim2.new(1, 0, 0, 20)

    local tb = Instance.new("TextBox", pop)
    tb.Size = UDim2.fromOffset(134, 24); tb.Position = UDim2.fromOffset(8, 26)
    tb.BackgroundColor3 = UI.C.BG
    tb.TextColor3 = UI.C.TEXT; tb.BorderSizePixel = 0
    tb.Font = UI.FONT; tb.TextSize = 11
    tb.ClearTextOnFocus = false
    tb.TextXAlignment = Enum.TextXAlignment.Left
    tb.PlaceholderText = "A219012DJF"
    tb.PlaceholderColor3 = UI.C.MUTED
    tb.Text = _G.MonsterPrivateCode or ""
    UI.corner(tb, 6); UI.stroke(tb)
    do
        local p = Instance.new("UIPadding", tb)
        p.PaddingLeft = UDim.new(0, 6); p.PaddingRight = UDim.new(0, 6)
    end

    local reveal = false
    local dots = Instance.new("TextLabel", pop)
    dots.Size = tb.Size; dots.Position = tb.Position
    dots.BackgroundTransparency = 1
    dots.Font = tb.Font; dots.TextSize = tb.TextSize
    dots.TextColor3 = tb.TextColor3
    dots.TextXAlignment = Enum.TextXAlignment.Left
    dots.Text = ""
    do
        local p = Instance.new("UIPadding", dots)
        p.PaddingLeft = UDim.new(0, 6); p.PaddingRight = UDim.new(0, 6)
    end

    local function renderMask()
        local has = #tb.Text > 0
        if reveal or not has then
            tb.TextTransparency = 0
            dots.Visible = false
        else
            tb.TextTransparency = 1
            dots.Visible = true
            dots.Text = string.rep("\u{2022}", #tb.Text)
        end
    end
    tb:GetPropertyChangedSignal("Text"):Connect(renderMask)
    renderMask()

    local eye = UI.smallButton({ parent = pop, x = 146, y = 26, w = 26, h = 24, text = "\u{1F441}", textSize = 13 })
    eye.MouseButton1Click:Connect(function()
        reveal = not reveal
        eye.BackgroundColor3 = reveal and UI.C.BTN_ON or UI.C.BTN
        eye.TextColor3 = reveal and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
        renderMask()
    end)

    tb.FocusLost:Connect(function()
        _G.MonsterPrivateCode = tb.Text
        saveCfg()
    end)

    local sep = Instance.new("Frame", pop)
    sep.Size = UDim2.new(1, -16, 0, 1); sep.Position = UDim2.fromOffset(8, 58)
    sep.BackgroundColor3 = UI.C.STROKE; sep.BorderSizePixel = 0

    local at = UI.label({ parent = pop, x = 0, y = 62, h = 20, bold = true, size = 11,
        text = "AJ SCRIPT", align = Enum.TextXAlignment.Center })
    at.Size = UDim2.new(1, 0, 0, 20)

    local ajBox = UI.textbox({ parent = pop, x = 8, y = 84, h = 72, placeholder = "paste your script / key here...",
        text = ajScript })
    ajBox.Size = UDim2.fromOffset(164, 72)
    ajBox.MultiLine = true; ajBox.TextWrapped = true
    ajBox.TextYAlignment = Enum.TextYAlignment.Top
    ajBox.Font = Enum.Font.Code; ajBox.TextSize = 10
    do
        local p = ajBox:FindFirstChildOfClass("UIPadding")
        if p then p.PaddingTop = UDim.new(0, 5); p.PaddingRight = UDim.new(0, 6) end
    end

    UI.smallButton({ parent = pop, x = 8, y = 162, w = 164, h = 24, text = "SAVE", textSize = 11,
        onClick = function()
            local src = tostring(ajBox.Text or "")
            if not src:match("%S") then
                UI.notify("AJ", "script is empty", true)
                return
            end
            if ajSave(src) then
                ajScript = src
                UI.notify("AJ", "saved")
            else
                UI.notify("AJ", "save error", true)
            end
        end })

    UI.smallButton({ parent = body, x = 148, y = 0, w = 24, h = UI.BTN_H, text = "⚙️", textSize = 14,
        onClick = function() pop.Visible = not pop.Visible end })
end)

if not okAK then warn("[AUTOKICK] BLOC EN ERREUR: " .. tostring(errAK)) end
end)

nowSpawn(function()
    task.wait(4)
local okJQ, errJQ = pcall(function()
    local TeleportService = game:GetService("TeleportService")
    local Players         = game:GetService("Players")
    local hasES, ExperienceService = pcall(function() return game:GetService("ExperienceService") end)
    if not hasES then ExperienceService = nil end

    local MAX_ATTEMPTS = 5
    local RETRY_DELAY  = 3
    local MIN_INTERVAL = 3
    local RAW_INTERVAL = 2

    local enabled = false
    local hooked  = false
    local bypass  = false
    local launchGen = 0
    local activeJobId = nil
    local lastAttemptAt = 0
    local lastRawAt = 0
    local oldNamecall
    local oldTeleportToPlaceInstance

    local function setStatus(text, isError)
        if type(_G.MonsterJoinQueueStatus) == "function" then
            pcall(_G.MonsterJoinQueueStatus, tostring(text), isError and true or false)
        end
    end

    local function cleanJobId(jobId)
        jobId = tostring(jobId or "")
        return (jobId:gsub("[%s\"'{}%[%]]", ""))
    end

    local function shouldDropRaw()
        if os.clock() - lastRawAt < RAW_INTERVAL then return true end
        lastRawAt = os.clock()
        return false
    end

    local function rawTeleport(placeId, jobId)
        bypass = true
        local ok, err = pcall(function()
            if oldTeleportToPlaceInstance then
                oldTeleportToPlaceInstance(TeleportService, placeId, jobId, Players.LocalPlayer)
            else
                TeleportService:TeleportToPlaceInstance(placeId, jobId, Players.LocalPlayer)
            end
        end)
        bypass = false
        return ok, err
    end

    local function attemptOnce(placeId, jobId)
        if ExperienceService then
            return pcall(function()
                return ExperienceService:LaunchExperience({ placeId = placeId, gameInstanceId = jobId })
            end)
        end
        return rawTeleport(placeId, jobId)
    end

    local function launch(placeId, jobId)
        placeId = tonumber(placeId)
        jobId = cleanJobId(jobId)
        if not placeId or placeId == 0 then placeId = game.PlaceId end
        if jobId == "" then setStatus("No JobId given", true); return false end

        if jobId == activeJobId then return true end
        activeJobId = jobId
        launchGen = launchGen + 1
        local myGen = launchGen
        task.spawn(function()
            for attempt = 1, MAX_ATTEMPTS do
                if launchGen ~= myGen then return end
                local cool = MIN_INTERVAL - (os.clock() - lastAttemptAt)
                if cool > 0 then task.wait(cool) end
                if launchGen ~= myGen then return end
                lastAttemptAt = os.clock()
                setStatus(("Launching... (%d/%d)"):format(attempt, MAX_ATTEMPTS), false)
                local ok, err = attemptOnce(placeId, jobId)
                if ok then setStatus("Queued / launching", false); return end
                warn("[JoinQueue] attempt " .. attempt .. " failed: " .. tostring(err))
                setStatus(tostring(err), true)
                task.wait(RETRY_DELAY)
            end
            if launchGen ~= myGen then return end
            setStatus("Gave up, waiting next id", true)
            activeJobId = nil
        end)
        return true
    end

    TeleportService.TeleportInitFailed:Connect(function(_, result, message)
        warn("[JoinQueue] teleport failed: " .. tostring(result) .. " - " .. tostring(message))
        setStatus(tostring(result) .. ": " .. tostring(message), true)
    end)

    local function installHook()
        if hooked then return end
        hooked = true
        if hookfunction then
            oldTeleportToPlaceInstance = hookfunction(
                TeleportService.TeleportToPlaceInstance,
                newcclosure(function(self, placeId, jobId, ...)

                    if enabled and not bypass then launch(placeId, jobId); return end
                    return oldTeleportToPlaceInstance(self, placeId, jobId, ...)
                end)
            )
        end
        if hookmetamethod and getnamecallmethod then
            oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
                local method = getnamecallmethod()
                if enabled and not bypass and self == TeleportService
                    and (method == "TeleportToPlaceInstance" or method == "TeleportAsync") then
                    local args = { ... }
                    if method == "TeleportToPlaceInstance" then
                        launch(args[1], args[2]); return
                    end
                    local options = args[3]
                    local jobId = options and options.ServerInstanceId
                    if jobId and jobId ~= "" then launch(args[1], jobId); return end
                end
                return oldNamecall(self, ...)
            end))
        end
    end

    _G.MonsterJoinQueueEnabled = false
    local function setEnabled(state)
        enabled = state and true or false
        _G.MonsterJoinQueueEnabled = enabled
        if enabled then

            installHook()
        else
            launchGen = launchGen + 1; activeJobId = nil
        end
    end
    _G.MonsterSetJoinQueue = setEnabled
    _G.MonsterToggleJoinQueue = function()
       setEnabled(not enabled); return enabled end

end)
if not okJQ then warn("[JOINQUEUE] BLOC EN ERREUR: " .. tostring(errJQ)) end
end)

stagSpawn(function()
local okUL, errUL = pcall(function()
    local Players = game:GetService("Players")
    local LP      = Players.LocalPlayer

    if _G.AutoUnlockOnSteal == nil then _G.AutoUnlockOnSteal = true end

    local function getUnlockHRP()
        local c = LP.Character
        if not c then return end
        return c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso")
    end

    local function smartInteract(number)
        local hrp = getUnlockHRP()
        if not hrp then return end
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return end
        local closestPlot, minDistance = nil, 40
        for _, plot in pairs(plots:GetChildren()) do
            local ok, plotPos = pcall(function()
                if plot:IsA("Model") then
                    return plot.PrimaryPart and plot.PrimaryPart.Position or plot:GetPivot().Position
                else
                    return plot.Position
                end
            end)
            if ok and plotPos then
                local dist = (hrp.Position - plotPos).Magnitude
                if dist < minDistance then
                    closestPlot = plot; minDistance = dist
                end
            end
        end
        if closestPlot and closestPlot:FindFirstChild("Unlock") then
            local items = {}
            for _, item in pairs(closestPlot.Unlock:GetChildren()) do
                local pos = item:IsA("Model") and item:GetPivot().Position or item.Position
                table.insert(items, { Obj = item, Y = pos.Y })
            end
            table.sort(items, function(a, b) return a.Y < b.Y end)
            if items[number] then
                for _, pr in pairs(items[number].Obj:GetDescendants()) do
                    if pr:IsA("ProximityPrompt") then
                        pcall(function() fireproximityprompt(pr) end)
                    end
                end
            end
        end
    end

    local function getCurrentUnlockFloor()
        local hrp = getUnlockHRP()
        if not hrp then return 1 end
        return (hrp.Position.Y < 12) and 1 or 2
    end

    LP:GetAttributeChangedSignal("Stealing"):Connect(function()
        if not _G.AutoUnlockOnSteal then return end
        if LP:GetAttribute("Stealing") ~= true then return end
        local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local floor = getCurrentUnlockFloor()
        task.spawn(function()
            task.wait(0.1)
            pcall(smartInteract, floor)
        end)
    end)
end)

if not okUL then warn("[AUTOUNLOCK] BLOC EN ERREUR: " .. tostring(errUL)) end
end)

stagSpawn(function()
local okESP, errESP = pcall(function()

    if _G.SubspaceMineESP == nil then _G.SubspaceMineESP = true end
    local mineData = {}

    local function refreshMineESP()
        local tools = workspace:FindFirstChild("ToolsAdds")
        if not tools then return end
        local current = {}
        for _, obj in ipairs(tools:GetChildren()) do
            if obj:IsA("BasePart") and obj.Name:match("SubspaceTripmine") then
                current[obj] = true
                if not mineData[obj] then
                    local owner = obj.Name:match("SubspaceTripmine(.+)") or "Unknown"
                    local sel = Instance.new("SelectionBox", obj)
                    sel.Color3 = Color3.fromRGB(220, 220, 220)
                    sel.LineThickness = 0.05
                    local bb = Instance.new("BillboardGui", obj)
                    bb.Size = UDim2.new(0, 250, 0, 50)
                    bb.StudsOffset = Vector3.new(0, 2.5, 0)
                    bb.AlwaysOnTop = false
                    local lbl = Instance.new("TextLabel", bb)
                    lbl.Size = UDim2.new(1, 0, 1, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = owner .. "'s Subspace Mine"
                    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
                    lbl.TextStrokeTransparency = 0
                    lbl.Font = Enum.Font.GothamBold
                    lbl.TextSize = 16
                    mineData[obj] = { sel = sel, bb = bb }
                end
            end
        end

        for obj, d in pairs(mineData) do
            if not current[obj] or not obj.Parent then
                pcall(function() d.sel:Destroy() end)
                pcall(function() d.bb:Destroy() end)
                mineData[obj] = nil
            end
        end
    end

    local function clearMineESP()
        for obj, d in pairs(mineData) do
            pcall(function() d.sel:Destroy() end)
            pcall(function() d.bb:Destroy() end)
            mineData[obj] = nil
        end
    end

    if _G.TimerESP == nil then _G.TimerESP = true end
    local TIMER_COLOR = Color3.fromRGB(255, 215, 0)

    local function clearTimerESP()
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return end
        for _, plot in ipairs(plots:GetChildren()) do
            for _, desc in ipairs(plot:GetDescendants()) do
                if desc.Name == "TimerESP" and desc:IsA("BillboardGui") then
                    pcall(function() desc:Destroy() end)
                end
            end
        end
    end
    _G.clearTimerESP = clearTimerESP

    local function refreshTimerESP()
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return end
        for _, plot in ipairs(plots:GetChildren()) do

            local found, minY = {}, math.huge
            for _, g in ipairs(plot:GetDescendants()) do
                if g:IsA("BillboardGui") and g:FindFirstChild("RemainingTime") then
                    local base = g.Adornee or g.Parent
                    if base and base:IsA("BasePart") then
                        found[#found + 1] = { g = g, base = base, y = base.Position.Y }
                        if base.Position.Y < minY then minY = base.Position.Y end
                    end
                end
            end
            for _, item in ipairs(found) do
                local base, g = item.base, item.g
                local existing = base:FindFirstChild("TimerESP")
                if item.y <= minY + 4 then
                    local rt = g:FindFirstChild("RemainingTime")
                    if rt then
                        if not existing then
                            local bb = Instance.new("BillboardGui")
                            bb.Name = "TimerESP"
                            bb.Adornee = base
                            bb.Size = UDim2.new(0, 98, 0, 26)
                            bb.AlwaysOnTop = true
                            bb.StudsOffsetWorldSpace = Vector3.new(0, 1.6, 0)
                            local lbl = Instance.new("TextLabel", bb)
                            lbl.Size = UDim2.new(1, 0, 1, 0)
                            lbl.BackgroundTransparency = 1
                            lbl.Text = rt.Text
                            lbl.Font = Enum.Font.GothamBold
                            lbl.TextSize = 15

                            lbl.TextColor3 = TIMER_COLOR
                            lbl.TextStrokeTransparency = 0
                            lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                            bb.Parent = base
                        else
                            local l = existing:FindFirstChildOfClass("TextLabel")
                            if l then
                                l.Text = rt.Text

                                if l.TextColor3 ~= TIMER_COLOR then
                                    l.TextColor3 = TIMER_COLOR
                                    l.TextStrokeTransparency = 0
                                end
                            end
                        end
                    end
                elseif existing then
                    pcall(function() existing:Destroy() end)
                end
            end
        end
    end

    task.spawn(function()
        while true do

            if not (_G._isTpMoving or _G.MonsterStealHold) then
                if _G.TimerESP then pcall(refreshTimerESP) else pcall(clearTimerESP) end
                if _G.SubspaceMineESP then pcall(refreshMineESP) else pcall(clearMineESP) end
            end
            task.wait(6)
        end
    end)
end)

if not okESP then warn("[ESP] BLOC EN ERREUR: " .. tostring(errESP)) end
end)

nowSpawn(function()
local okRS, errRS = pcall(function()
    local Players = game:GetService("Players")
    local LP      = Players.LocalPlayer
    local PG      = LP:WaitForChild("PlayerGui")

    local RUN = game:GetService("RunService")
    local RESET_TOKEN = "randomstring"
    local resetRemote, flooding = nil, false

    pcall(function() Players.RespawnTime = 0 end)

    local function resolveByName(name)
        if type(name) ~= "string" or name == "" then return nil end
        local Net = _G.Net
        if not Net then return nil end
        local ok, r = pcall(function() return Net:RemoteEvent(name) end)
        if ok and typeof(r) == "Instance" and r:IsA("RemoteEvent") then return r end
        return nil
    end
    local function looksLikeResetName(s)
        if type(s) ~= "string" then return false end
        local low = s:lower()
        return (low:find("activ") or low:find("reset") or low:find("respawn")
            or low:find("ragdoll") or low:find("balloon")) ~= nil
    end
    local function isResetRemote(v)
        return typeof(v) == "Instance" and v:IsA("RemoteEvent")
            and type(v.Name) == "string" and v.Name:match("^RE/%x") ~= nil
    end
    local function sourceName(f)
        local dd = debug or {}
        local src
        if dd.info then local ok, s = pcall(dd.info, f, "s"); if ok and type(s) == "string" then src = s end end
        if (not src) and dd.getinfo then local ok, info = pcall(dd.getinfo, f); if ok and type(info) == "table" then src = info.short_src or info.source end end
        if not src then
            local env; pcall(function() env = getfenv(f) end)
            if type(env) == "table" then local s2; pcall(function() s2 = env.script end); if typeof(s2) == "Instance" then src = s2.Name end end
        end
        if type(src) == "string" then return src:match("[%.>/\\]([%w_ ]+)$") or src end
        return nil
    end
    local function isToolCtrl(name)
        if type(name) ~= "string" then return false end
        return name == "ToolActivationController" or name:find("ToolActiv") ~= nil
            or name:find("Activation") ~= nil or name:find("ToolController") ~= nil
    end
    local function nameShaped(s)
        return type(s) == "string" and #s >= 2 and #s <= 60 and s:match("^[%w_/]+$") ~= nil
    end

    local _lastScan = -1e9
    local function findResetRemote(force)
        local ov = resolveByName(_G.monsterResetRemoteName)
        if ov then _G.monsterResetRemoteFoundName = _G.monsterResetRemoteName; return ov end
        if not getgc then return nil end
        if (not force) and (os.clock() - _lastScan) < 5 then return nil end
        _lastScan = os.clock()
        local dd = debug or {}
        local getconsts, getups = dd.getconstants, dd.getupvalues
        local directRemote
        local nameSet = {}
        pcall(function()
            local gc = getgc(true)
            for i = 1, #gc do
                local f = gc[i]
                if type(f) == "function" and (not iscclosure or not iscclosure(f)) then
                    local src = sourceName(f)
                    if isToolCtrl(src) then
                        if getconsts then
                            local cs; pcall(function() cs = getconsts(f) end)
                            if type(cs) == "table" then
                                for _, c in pairs(cs) do
                                    if nameShaped(c) and looksLikeResetName(c) then nameSet[c] = true end
                                end
                            end
                        end
                        if getups and not directRemote then
                            local ups; pcall(function() ups = getups(f) end)
                            if type(ups) == "table" then
                                for _, u in pairs(ups) do
                                    if isResetRemote(u) then directRemote = u; break end
                                    if type(u) == "table" then
                                        local n = 0
                                        for _, vv in pairs(u) do
                                            if isResetRemote(vv) then directRemote = vv; break end
                                            n = n + 1; if n >= 200 then break end
                                        end
                                        if directRemote then break end
                                    end
                                end
                            end
                        end
                    end
                end
                if (i % 2000) == 0 then RUN.Heartbeat:Wait() end
            end
        end)
        if directRemote then _G.monsterResetRemoteFoundName = directRemote.Name; return directRemote end
        local tryNames = {}
        for nm in pairs(nameSet) do tryNames[#tryNames + 1] = nm end
        table.sort(tryNames)
        for _, nm in ipairs(tryNames) do
            local r = resolveByName(nm)
            if r then _G.monsterResetRemoteFoundName = nm; return r end
        end
        return nil
    end

    task.spawn(function()

        local tries = 0
        while not resetRemote do
            local r = findResetRemote(true)
            if r then resetRemote = r; break end
            tries = tries + 1
            task.wait(tries < 8 and 3 or 30)
        end
    end)

    local function voidDropReset(oldChar)
        local t0 = os.clock()
        local destroyY = tonumber(workspace.FallenPartsDestroyHeight) or -500
        while LP.Character == oldChar and (os.clock() - t0) < 6 do
            local h = oldChar and oldChar:FindFirstChild("HumanoidRootPart")
            if not h or not h.Parent then break end
            pcall(function()
                h.Anchored = false
                h.CFrame = CFrame.new(h.Position.X, destroyY - 60, h.Position.Z)
                h.AssemblyLinearVelocity = Vector3.new(0, -400, 0)
            end)
            task.wait()
        end
    end

    local function instantReset()
        if flooding then return end
        local plr = LP
        if not plr then return end
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        flooding = true
        _G.monsterResetAt = os.clock()
        local prevAD = _G.AntiDieDisabled
        _G.AntiDieDisabled = true
        pcall(function() hum.BreakJointsOnDeath = true end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true) end)
        pcall(function() hum.Health = 0 end)
        task.spawn(function()
            local added = false
            local ac
            ac = plr.CharacterAdded:Connect(function()
                added = true
                if ac then ac:Disconnect() ac = nil end
            end)
            local t0 = os.clock()
            while not added and os.clock() - t0 < 5 do task.wait(0.05) end
            if ac then ac:Disconnect() ac = nil end
            _G.AntiDieDisabled = prevAD
            flooding = false
        end)
    end
    _G.InstantReset = instantReset
    _G.monsterInstaReset = instantReset

    if _G.ResetFlingsUp == nil then _G.ResetFlingsUp = false end
    local FLING_POWER   = 99999999
    local FLING_SUSTAIN = 0.15
    local function flingUp()
        local RS = game:GetService("RunService")
        local char = LP.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")

        local hrp  = char and (char.PrimaryPart or char:FindFirstChild("HumanoidRootPart"))
        if not hrp or not hum or hum.Health <= 0 then return end

        _G.FlingActive = true

        pcall(function()
            hum.Sit = false
            hum.PlatformStand = true
            if hrp.Anchored then hrp.Anchored = false end
        end)

        local up = Vector3.new(0, FLING_POWER, 0)
        local t0 = os.clock()
        while os.clock() - t0 < FLING_SUSTAIN do
            char = LP.Character
            hum  = char and char:FindFirstChildOfClass("Humanoid")
            hrp  = char and (char.PrimaryPart or char:FindFirstChild("HumanoidRootPart"))
            if not hrp or not hum or hum.Health <= 0 then break end
            if hrp.Anchored then hrp.Anchored = false end
            hrp.AssemblyLinearVelocity = up
            hrp.Velocity = up
            RS.Heartbeat:Wait()
        end

        pcall(function()
            if hum and hum.Parent then
                hum.PlatformStand = false
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end)
        _G.FlingActive = false
    end
    _G.FlingUp = flingUp

    local be = Instance.new("BindableEvent")
    be.Event:Connect(function()
        if _G.ResetFlingsUp then
            pcall(flingUp)
        else
            pcall(instantReset)
        end
    end)
    task.spawn(function()
        for _ = 1, 12 do
            local ok = pcall(function()
                game:GetService("StarterGui"):SetCore("ResetButtonCallback", be)
            end)
            if ok then break end
            task.wait(1)
        end
    end)

    local lastBalloonResetTime = 0
    local function executeReset(isBalloon)
        if isBalloon then
            if tick() - lastBalloonResetTime < 20 then return end
            lastBalloonResetTime = tick()
        end
        instantReset()
    end
    _G.executeReset = executeReset

    if _G.AutoResetBalloon == nil then _G.AutoResetBalloon = true end
    do
        local cfg = _G.HubCfg.get("reset")
        if type(cfg.balloon) == "boolean" then _G.AutoResetBalloon = cfg.balloon end
    end
    _G.setAutoResetBalloon = function(on)
        _G.AutoResetBalloon = on and true or false
        local cfg = _G.HubCfg.get("reset")
        cfg.balloon = _G.AutoResetBalloon
        _G.HubCfg.save()
    end
    task.spawn(function()
        while true do
            task.wait(6)
            if _G.AutoResetBalloon and not (_G._isTpMoving or _G.MonsterStealHold) then
                pcall(function()
                    for _, g in ipairs(PG:GetDescendants()) do
                        if g:IsA("TextLabel") or g:IsA("TextButton") then
                            local t = g.Text
                            if t and string.find(t, 'ran "balloon" on you', 1, true) then
                                executeReset(true)
                                break
                            end
                        end
                    end
                end)
            end
        end
    end)
end)

if not okRS then warn("[RESET] BLOC EN ERREUR: " .. tostring(errRS)) end
end)

stagSpawn(function()
local okLB, errLB = pcall(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP         = Players.LocalPlayer

    local BEAM_NAME  = "PlotBeam"
    local ATT0_NAME  = "PlotBeamAttach_Player"
    local ATT1_NAME  = "PlotBeamAttach_Plot"
    local BEAM_COLOR = Color3.fromRGB(255, 255, 255)

    if _G.LineToBase == nil then _G.LineToBase = true end

    local plotBeam, plotAtt0, plotAtt1

    local beamAnchor, lastPlotPos

    local function _anchorHolder()
        local h = workspace:FindFirstChild("MonsterBeamHolder")
        if not h or not h:IsA("Folder") then
            if h then pcall(function() h:Destroy() end) end
            h = Instance.new("Folder")
            h.Name = "MonsterBeamHolder"
            h.Parent = workspace
        end
        return h
    end
    local function ensureAnchor()
        if beamAnchor and beamAnchor.Parent then return beamAnchor end
        if beamAnchor then pcall(function() beamAnchor:Destroy() end) end
        local p = Instance.new("Part")
        p.Name = "PlotBeamAnchor"; p.Anchored = true
        p.CanCollide = false; p.CanQuery = false; p.CanTouch = false
        p.Transparency = 1; p.CastShadow = false; p.Size = Vector3.new(1, 1, 1)
        p.Parent = _anchorHolder()
        beamAnchor = p
        return p
    end

    local function applyStyle(beam)
        if not beam then return end
        beam.FaceCamera    = true
        beam.LightEmission = 1
        beam.Color         = ColorSequence.new(BEAM_COLOR)
        beam.Transparency  = NumberSequence.new(0)
        beam.Width0        = 0.45
        beam.Width1        = 0.45
        beam.TextureMode   = Enum.TextureMode.Wrap
        beam.TextureSpeed  = 0
        beam.Enabled       = true
    end

    local function destroyBeam()
        if plotBeam then pcall(function() plotBeam:Destroy() end) end
        local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local old = hrp:FindFirstChild("PlotBeamGlow")
            if old then pcall(function() old:Destroy() end) end
        end
        if plotAtt0 then pcall(function() plotAtt0:Destroy() end) end
        if plotAtt1 then pcall(function() plotAtt1:Destroy() end) end
        if beamAnchor then pcall(function() beamAnchor:Destroy() end) end
        plotBeam, plotAtt0, plotAtt1, beamAnchor, lastPlotPos = nil, nil, nil, nil, nil
    end

    local _myPlotCache, _myPlotCacheT = nil, 0
    local function _scanMyPlot()
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return nil end
        for _, plot in ipairs(plots:GetChildren()) do
            local sign = plot:FindFirstChild("PlotSign")
            if sign then
                local yb = sign:FindFirstChild("YourBase")
                if yb and yb:IsA("BillboardGui") and yb.Enabled then return plot end
                local sg = sign:FindFirstChildWhichIsA("SurfaceGui", true)
                if sg then
                    local label = sg:FindFirstChildWhichIsA("TextLabel", true)
                    if label and label.Text then
                        local t = label.Text:lower()
                        if t:find(LP.DisplayName:lower(), 1, true)
                           or t:find(LP.Name:lower(), 1, true) then
                            return plot
                        end
                    end
                end
            end
        end
        return nil
    end

    local function findMyPlot()
        if _myPlotCache and _myPlotCache.Parent and (os.clock() - _myPlotCacheT) < 1.5 then
            return _myPlotCache
        end
        _myPlotCache = _scanMyPlot()
        _myPlotCacheT = os.clock()
        return _myPlotCache
    end

    _G.MonsterFindMyPlot = findMyPlot

    local function getAnchorPart(plot)
        if not plot then return nil end
        local sign = plot:FindFirstChild("PlotSign")
        if sign then
            if sign:IsA("BasePart") then return sign end
            local part = sign:FindFirstChildWhichIsA("BasePart", true)
            if part then return part end
        end
        local main = plot:FindFirstChild("MainRootPart")
        if main and main:IsA("BasePart") then return main end
        return plot:FindFirstChildWhichIsA("BasePart")
    end

    local function ensureBeam(hrp, plotPos)
        if not hrp or not hrp.Parent or not plotPos then return end
        ensureAnchor()
        beamAnchor.Position = plotPos

        if not plotAtt0 or not plotAtt0.Parent or plotAtt0.Parent ~= hrp then
            if plotAtt0 then pcall(function() plotAtt0:Destroy() end) end
            plotAtt0 = Instance.new("Attachment")
            plotAtt0.Name = ATT0_NAME
            plotAtt0.Parent = hrp
        end

        if not plotAtt1 or not plotAtt1.Parent or plotAtt1.Parent ~= beamAnchor then
            if plotAtt1 then pcall(function() plotAtt1:Destroy() end) end
            plotAtt1 = Instance.new("Attachment")
            plotAtt1.Name = ATT1_NAME
            plotAtt1.Position = Vector3.new(0, 4, 0)
            plotAtt1.Parent = beamAnchor
        end

        if not plotBeam or not plotBeam.Parent then
            if plotBeam then pcall(function() plotBeam:Destroy() end) end
            local oldGlow = hrp:FindFirstChild("PlotBeamGlow")
            if oldGlow then pcall(function() oldGlow:Destroy() end) end
            plotBeam = Instance.new("Beam")
            plotBeam.Name = BEAM_NAME
            applyStyle(plotBeam)
            plotBeam.Parent = hrp
        end
        plotBeam.Attachment0 = plotAtt0
        plotBeam.Attachment1 = plotAtt1
    end

    local check = 10
    RunService.Heartbeat:Connect(function()
        if not _G.LineToBase then
            if plotBeam or plotAtt0 or plotAtt1 or beamAnchor then destroyBeam() end
            return
        end

        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then

            if plotBeam then pcall(function() plotBeam:Destroy() end); plotBeam = nil end
            if plotAtt0 then pcall(function() plotAtt0:Destroy() end); plotAtt0 = nil end
            return
        end

        check = check + 1
        if check >= 10 then
            check = 0
            local myPlot = findMyPlot()
            if myPlot then
                local plotPart = getAnchorPart(myPlot)
                if plotPart and plotPart.Parent then
                    lastPlotPos = plotPart.Position
                end
            end
        end

        if lastPlotPos then
            pcall(ensureBeam, hrp, lastPlotPos)
        end
    end)

    LP.CharacterAdded:Connect(function()
        plotBeam, plotAtt0 = nil, nil
        check = 10
    end)

    _G.toggleLineToBase = function(on)
        _G.LineToBase = (on == nil) and (not _G.LineToBase) or (on and true or false)
        if not _G.LineToBase then destroyBeam() end
    end
end)

if not okLB then warn("[LINETOBASE] BLOC EN ERREUR: " .. tostring(errLB)) end
end)

nowSpawn(function()
local okER, errER = pcall(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local Lighting    = game:GetService("Lighting")
    local LocalPlayer = Players.LocalPlayer

    if _G.EffetsRemover == nil then _G.EffetsRemover = true end

    local AB = {
        running              = false,
        connections          = {},
        originalMoveFunction = nil,
        controlsProtected    = false,

        badLightingNames = { Blue = true, DiscoEffect = true, BeeBlur = true, ColorCorrection = true },

        killClasses = {
            BlurEffect            = true,
            BloomEffect           = true,
            SunRaysEffect         = true,
            ColorCorrectionEffect = true,
            DepthOfFieldEffect    = true,
        },
    }

    AB.nuke = function(obj)
        if not obj or not obj.Parent then return end
        if AB.badLightingNames[obj.Name] then
            pcall(function() obj:Destroy() end)
            return
        end
        if AB.killClasses[obj.ClassName] then
            pcall(function() obj.Enabled = false end)
        end
    end

    AB.disconnectAll = function()
        for _, conn in ipairs(AB.connections) do
            if typeof(conn) == "RBXScriptConnection" then conn:Disconnect() end
        end
        AB.connections = {}
    end

    AB.protectControls = function()
        if AB.controlsProtected then return end

        task.spawn(function()
            local ps = LocalPlayer:WaitForChild("PlayerScripts", 60)
            local pm = ps and ps:WaitForChild("PlayerModule", 60)
            if not pm then return end
            local Controls
            for _ = 1, 300 do
                local ok, c = pcall(function() return require(pm):GetControls() end)
                if ok and c and type(c.moveFunction) == "function" then Controls = c break end
                task.wait(0.1)
            end
            if not Controls or AB.controlsProtected then return end

            if not AB.originalMoveFunction then AB.originalMoveFunction = Controls.moveFunction end
            local function protectedMoveFunction(self, moveVector, relativeToCamera)
                if AB.originalMoveFunction then AB.originalMoveFunction(self, moveVector, relativeToCamera) end
            end

            table.insert(AB.connections, RunService.Heartbeat:Connect(function()
                if not AB.running or not _G.EffetsRemover then return end
                if _G._isTpMoving then return end
                if Controls.moveFunction ~= protectedMoveFunction then
                    Controls.moveFunction = protectedMoveFunction
                end
            end))
            Controls.moveFunction = protectedMoveFunction
            AB.controlsProtected = true
        end)
    end

    AB.restoreControls = function()
        if not AB.controlsProtected then return end
        pcall(function()
            local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
            local PlayerModule = PlayerScripts and PlayerScripts:FindFirstChild("PlayerModule")
            if not PlayerModule then return end
            local Controls = require(PlayerModule):GetControls()
            if Controls and AB.originalMoveFunction then
                Controls.moveFunction = AB.originalMoveFunction
                AB.controlsProtected = false
            end
        end)
    end

    AB.blockBuzzingSound = function()
        pcall(function()
            local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
            local beeScript = PlayerScripts and PlayerScripts:FindFirstChild("Bee", true)
            if beeScript then
                local buzzing = beeScript:FindFirstChild("Buzzing")
                if buzzing and buzzing:IsA("Sound") then
                    buzzing:Stop()
                    buzzing.Volume = 0
                end
            end
        end)
    end

    AB.Enable = function()
        if AB.running then return end
        AB.running = true
        _G.EffetsRemover = true

        for _, inst in ipairs(Lighting:GetDescendants()) do AB.nuke(inst) end

        table.insert(AB.connections, Lighting.DescendantAdded:Connect(function(obj)
            if not AB.running or not _G.EffetsRemover then return end
            AB.nuke(obj)
        end))
        AB.protectControls()

        table.insert(AB.connections, RunService.Heartbeat:Connect(function()
            if not AB.running or not _G.EffetsRemover then return end
            AB.blockBuzzingSound()
        end))
    end

    AB.Disable = function()
        if not AB.running then return end
        AB.running = false
        _G.EffetsRemover = false
        AB.restoreControls()
        AB.disconnectAll()
    end

    _G.ANTI_BEE_DISCO = AB

    _G.setEffetsRemover = function(on)
        if on then AB.Enable() else AB.Disable() end
    end

    if _G.EffetsRemover then AB.Enable() end
end)

if not okER then warn("[ANTIBEEDISCO] BLOC EN ERREUR: " .. tostring(errER)) end
end)

nowSpawn(function()
local okAC, errAC = pcall(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UIS        = game:GetService("UserInputService")
    local LP         = Players.LocalPlayer
    local PG         = LP:WaitForChild("PlayerGui")
    local guiParent  = (gethui and gethui()) or game:GetService("CoreGui") or PG

    local MINV, MAXV, DEFV = 50, 120, 70
    local cfg = _G.HubCfg.get("actions")
    if _G.MonsterFOV        == nil then _G.MonsterFOV        = DEFV end
    if _G.MonsterFOVEnabled == nil then _G.MonsterFOVEnabled = true end
    local panelX, panelY = 240, 470
    do
        if tonumber(cfg.fov) then _G.MonsterFOV = math.clamp(tonumber(cfg.fov), MINV, MAXV) end
        if tonumber(cfg.x)   then panelX = tonumber(cfg.x) end
        if tonumber(cfg.y)   then panelY = tonumber(cfg.y) end
    end
    local function saveCfg()
        cfg.fov = _G.MonsterFOV
        cfg.x = panelX; cfg.y = panelY
        _G.HubCfg.save()
    end

    local function setFOVValue(v)
        v = math.clamp(math.floor((tonumber(v) or DEFV) + 0.5), MINV, MAXV)
        _G.MonsterFOV = v
        pcall(function()
            cfg.fov = v
            local visualCfg = _G.HubCfg.get("visual")
            visualCfg.fov = v
            _G.HubCfg.save()
        end)
        return v
    end
    _G.setFOV = setFOVValue
    setFOVValue(_G.MonsterFOV)

    RunService.RenderStepped:Connect(function()
        if not _G.MonsterFOVEnabled then return end
        local cam = workspace.CurrentCamera
        if cam then
            local target = tonumber(_G.MonsterFOV) or DEFV
            if math.abs(cam.FieldOfView - target) > 0.01 then
                cam.FieldOfView = target
            end
        end
    end)

end)

if not okAC then warn("[ACTIONS] BLOC EN ERREUR: " .. tostring(errAC)) end
end)

stagSpawn(function()
local okESP2, errESP2 = pcall(function()
    local Players    = game:GetService("Players")
    local LP         = Players.LocalPlayer
    local guiParent  = (gethui and gethui()) or game:GetService("CoreGui")

    local cfg = _G.HubCfg.get("esp")
    if _G.MonsterPlayerESP    == nil then _G.MonsterPlayerESP    = true end
    if _G.MonsterBaseOwnerESP == nil then _G.MonsterBaseOwnerESP = true end
    do
        if type(cfg.player) == "boolean" then _G.MonsterPlayerESP    = cfg.player end
        if type(cfg.owner)  == "boolean" then _G.MonsterBaseOwnerESP = cfg.owner end
    end
    local function saveCfg()
        cfg.player = _G.MonsterPlayerESP
        cfg.owner  = _G.MonsterBaseOwnerESP
        _G.HubCfg.save()
    end

    local function getPlotAtPosition(pos)
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return nil end
        local closestPlot, minDistance = nil, math.huge
        for _, plot in ipairs(plots:GetChildren()) do
            local plotPos
            if plot:IsA("Model") then
                plotPos = plot.PrimaryPart and plot.PrimaryPart.Position or plot:GetPivot().Position
            else
                plotPos = plot.Position
            end
            if plotPos then
                local distH = math.sqrt((pos.X - plotPos.X)^2 + (pos.Z - plotPos.Z)^2)
                if distH < minDistance then minDistance = distH; closestPlot = plot end
            end
        end
        if closestPlot and minDistance < 72 then return closestPlot end
        return nil
    end

    local function getPlotOwner(plot)
        if not plot then return nil end
        local sign = plot:FindFirstChild("PlotSign")
        local textLabel = sign
            and sign:FindFirstChild("SurfaceGui")
            and sign.SurfaceGui:FindFirstChild("Frame")
            and sign.SurfaceGui.Frame:FindFirstChild("TextLabel")
        if textLabel then
            local baseText = textLabel.Text
            local nickname = (baseText and baseText:match("^(.-)'")) or baseText
            if nickname and nickname ~= "" then
                for _, p in ipairs(Players:GetPlayers()) do
                    if (p.DisplayName == nickname) or (p.Name == nickname) then return p end
                end
            end
        end
        return nil
    end

    local playerBillboards = {}
    local DANGER_TOOLS = { ["Boogie Bomb"]=true, ["Medusa's Head"]=true, ["Body Swap Potion"]=true,
        ["Laser Cape"]=true, ["Rainbowrath Sword"]=true, ["Gummy Bear"]=true }
    local function getHeldTool(p)
        local c = p.Character; if not c then return nil end
        for _, o in ipairs(c:GetChildren()) do if o:IsA("Tool") then return o.Name end end
        return nil
    end
    local function makePlayerBillboard(plr)
        local bb = Instance.new("BillboardGui")
        bb.Name = "PlayerESP_" .. tostring(plr.UserId); bb.Size = UDim2.new(0, 170, 0, 48)
        bb.StudsOffsetWorldSpace = Vector3.new(0, 2.8, 0); bb.AlwaysOnTop = true
        bb.LightInfluence = 0; bb.ResetOnSpawn = false
        local nameLbl = Instance.new("TextLabel", bb); nameLbl.Size = UDim2.new(1, 0, 0, 18)
        nameLbl.BackgroundTransparency = 1; nameLbl.Font = Enum.Font.GothamBold; nameLbl.TextSize = 14
        nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255); nameLbl.TextStrokeTransparency = 0.4
        nameLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); nameLbl.Text = plr.Name
        local toolLbl = Instance.new("TextLabel", bb); toolLbl.Name = "ToolLabel"
        toolLbl.Size = UDim2.new(1, 0, 0, 13); toolLbl.Position = UDim2.new(0, 0, 0, 18)
        toolLbl.BackgroundTransparency = 1; toolLbl.Font = Enum.Font.GothamMedium; toolLbl.TextSize = 11
        toolLbl.TextColor3 = Color3.fromRGB(100, 220, 255); toolLbl.TextStrokeTransparency = 0.4
        toolLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); toolLbl.Text = getHeldTool(plr) or ""
        local stealLbl = Instance.new("TextLabel", bb); stealLbl.Name = "StealLabel"
        stealLbl.Size = UDim2.new(1, 0, 0, 13); stealLbl.Position = UDim2.new(0, 0, 0, 31)
        stealLbl.BackgroundTransparency = 1; stealLbl.Font = Enum.Font.GothamBold; stealLbl.TextSize = 11
        stealLbl.TextColor3 = Color3.fromRGB(255, 60, 60); stealLbl.TextStrokeTransparency = 0.4
        stealLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); stealLbl.Text = ""
        return bb, nameLbl
    end
    local function createOrRefreshPlayerESP(plr)
        if plr == LP then return end
        local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local hum = plr.Character:FindFirstChild("Humanoid")
        if hum then hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end
        local uid = plr.UserId; local entry = playerBillboards[uid]
        if not entry or not entry.bb or not entry.bb.Parent then
            if entry and entry.bb then pcall(function() entry.bb:Destroy() end) end
            local bb, nameLbl = makePlayerBillboard(plr)
            bb.Adornee = hrp; bb.Parent = hrp
            playerBillboards[uid] = { bb = bb, nameLbl = nameLbl, player = plr }
        elseif entry.bb.Adornee ~= hrp then
            entry.bb.Adornee = hrp; entry.bb.Parent = hrp
        end
    end
    local function clearPlayerESP()
        for uid, entry in pairs(playerBillboards) do
            if entry.bb then pcall(entry.bb.Destroy, entry.bb) end
            playerBillboards[uid] = nil
        end
    end
    _G.setPlayerESP = function(on)
        _G.MonsterPlayerESP = on and true or false
        if not _G.MonsterPlayerESP then clearPlayerESP() end
        saveCfg()
    end

    task.spawn(function()
        while true do
            task.wait(6)
            if _G._isTpMoving or _G.MonsterStealHold then continue end
            if _G.MonsterPlayerESP then
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LP then pcall(createOrRefreshPlayerESP, plr) end
                end
                for _, entry in pairs(playerBillboards) do
                    if entry.bb and entry.bb.Parent then
                        pcall(function()
                            local tl = entry.bb:FindFirstChild("ToolLabel")
                            if tl then
                                local ht = getHeldTool(entry.player)
                                tl.Text = ht or ""
                                if entry.nameLbl then
                                    entry.nameLbl.TextColor3 = (ht and DANGER_TOOLS[ht])
                                        and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(255, 255, 255)
                                end
                            end
                        end)
                        pcall(function()
                            local sl = entry.bb:FindFirstChild("StealLabel")
                            if sl then
                                sl.Text = entry.player:GetAttribute("Stealing") and "Stealing..." or ""
                            end
                        end)
                    end
                end
            else
                clearPlayerESP()
            end
        end
    end)

    local entries = {}
    local function destroyEntry(e)
        if not e then return end
        if e.hl then pcall(function() e.hl:Destroy() end) end
        if e.bb then pcall(function() e.bb:Destroy() end) end
    end
    local function clearAllOwner()
        for uid, e in pairs(entries) do destroyEntry(e); entries[uid] = nil end
    end
    local function makeTag()
        local bb = Instance.new("BillboardGui")
        bb.Name = "BaseOwnerTag"; bb.Size = UDim2.new(0, 160, 0, 34)
        bb.StudsOffsetWorldSpace = Vector3.new(0, 3.6, 0); bb.AlwaysOnTop = true; bb.LightInfluence = 0
        local lbl = Instance.new("TextLabel", bb)
        lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBlack; lbl.TextSize = 18
        lbl.TextColor3 = Color3.fromRGB(255, 60, 60)
        lbl.TextStrokeTransparency = 0; lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        lbl.Text = "BASE OWNER"
        return bb
    end
    local function setOwnerTarget(plr)
        for uid, e in pairs(entries) do
            if not plr or uid ~= plr.UserId then destroyEntry(e); entries[uid] = nil end
        end
        if not plr or not plr.Character then return end
        local uid = plr.UserId
        local e = entries[uid]; if not e then e = {}; entries[uid] = e end
        if not e.hl or not e.hl.Parent then
            if e.hl then pcall(function() e.hl:Destroy() end) end
            local hl = Instance.new("Highlight")
            hl.Name = "BaseOwnerESP"
            hl.FillColor = Color3.fromRGB(255, 0, 0); hl.FillTransparency = 0.6
            hl.OutlineColor = Color3.fromRGB(255, 0, 0); hl.OutlineTransparency = 0
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            hl.Parent = guiParent
            e.hl = hl
        end
        if e.hl.Adornee ~= plr.Character then e.hl.Adornee = plr.Character end
        if not e.bb or not e.bb.Parent then
            if e.bb then pcall(function() e.bb:Destroy() end) end
            e.bb = makeTag(); e.bb.Parent = guiParent
        end
        local head = plr.Character:FindFirstChild("Head") or plr.Character:FindFirstChild("HumanoidRootPart")
        if head and e.bb.Adornee ~= head then e.bb.Adornee = head end
    end
    local function refreshOwner()
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then setOwnerTarget(nil); return end
        local plot = getPlotAtPosition(hrp.Position)
        local owner = plot and getPlotOwner(plot)
        if owner == LP then owner = nil end
        setOwnerTarget(owner)
    end
    _G.setBaseOwnerESP = function(on)
        _G.MonsterBaseOwnerESP = on and true or false
        if _G.MonsterBaseOwnerESP then pcall(refreshOwner) else clearAllOwner() end
        saveCfg()
    end
    _G.clearBaseOwnerESP = clearAllOwner

    task.spawn(function()
        while true do
            task.wait(6)
            if _G.MonsterBaseOwnerESP and not (_G._isTpMoving or _G.MonsterStealHold) then pcall(refreshOwner)
            elseif next(entries) then clearAllOwner() end
        end
    end)
end)

if not okESP2 then warn("[ESP2] BLOC EN ERREUR: " .. tostring(errESP2)) end
end)

nowSpawn(function()
    task.wait(4)
    local okWMU, errWMU = pcall(function()
    local Players    = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local Stats       = game:GetService("Stats")
    local LP          = Players.LocalPlayer
    local PG          = LP:WaitForChild("PlayerGui")

    local gui = Instance.new("ScreenGui")
    gui.Name = "MonsterWatermark"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    gui.DisplayOrder = 999998
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    gui.Parent = PG

    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0)
    frame.Position = UDim2.new(0.5, 0, 0, 6)
    frame.Size = UDim2.new(0, 190, 0, 24)
    frame.BackgroundColor3 = UI.C.PANEL
    frame.BackgroundTransparency = 0.15
    frame.BorderSizePixel = 0
    frame.Parent = gui
    UI.corner(frame, 8)
    UI.stroke(frame).Transparency = 0.35
    local accent = Instance.new("Frame", frame)
    accent.Size = UDim2.new(0, 3, 1, -8); accent.Position = UDim2.fromOffset(5, 4)
    accent.BackgroundColor3 = UI.C.ACCENT; accent.BorderSizePixel = 0
    UI.corner(accent, 2)

    local label = UI.label({ parent = frame, bold = true, size = 12,
        align = Enum.TextXAlignment.Center, text = "FPS: --  |  PING: --" })
    label.Size = UDim2.new(1, -18, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.TextStrokeTransparency = 0.4
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)

    local _fCount, _fAccum, _fps = 0, 0, 0
    RunService.RenderStepped:Connect(function(dt)
        _fCount = _fCount + 1; _fAccum = _fAccum + dt
        if _fAccum >= 0.5 then _fps = math.floor(_fCount / _fAccum + 0.5); _fCount = 0; _fAccum = 0 end
    end)
    task.spawn(function()
        while frame.Parent do
            local ping = 0
            pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5) end)
            local s = string.format("FPS: %d  |  PING: %dms", _fps, ping)
            if label.Text ~= s then label.Text = s end
            task.wait(0.5)
        end
    end)
    end)
    if not okWMU then warn("[WATERMARK FPS/PING] BLOC EN ERREUR: " .. tostring(errWMU)) end
end)

nowSpawn(function()
    task.wait(4)
    local okBT, errBT = pcall(function()
    local Players   = game:GetService("Players")
    local Workspace = game:GetService("Workspace")
    local LP        = Players.LocalPlayer
    local PG        = LP:WaitForChild("PlayerGui")

    local gui = Instance.new("ScreenGui")
    gui.Name = "MonsterBaseTimer"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    gui.DisplayOrder = 999998
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    gui.Parent = PG

    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0)
    frame.Position = UDim2.new(0.5, 0, 0, 54)
    frame.Size = UDim2.new(0, 120, 0, 52)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.Visible = false
    frame.Parent = gui

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.Font = UI.FONTK
    label.TextSize = 38
    label.TextColor3 = UI.C.TEXT
    label.TextStrokeTransparency = 0.5
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Text = "--"
    label.Parent = frame

    local function nearestPlot(pos)
        local plots = Workspace:FindFirstChild("Plots")
        if not plots then return nil end
        local best, bestD = nil,90 * 90
        for _, plot in ipairs(plots:GetChildren()) do
            local pp
            if plot:IsA("Model") then
                pp = plot.PrimaryPart and plot.PrimaryPart.Position or plot:GetPivot().Position
            elseif plot:IsA("BasePart") then
                pp = plot.Position
            end
            if pp then
                local dx, dz = pos.X - pp.X, pos.Z - pp.Z
                local d2 = dx * dx + dz * dz
                if d2 < bestD then bestD = d2; best = plot end
            end
        end
        return best
    end

    local function plotTimerText(plot)
        local bestY, bestTxt = math.huge, nil
        for _, g in ipairs(plot:GetDescendants()) do
            if g:IsA("BillboardGui") then
                local rt = g:FindFirstChild("RemainingTime")
                if rt then
                    local base = g.Adornee or g.Parent
                    local y = (base and base:IsA("BasePart")) and base.Position.Y or math.huge
                    if y < bestY then bestY = y; bestTxt = rt.Text end
                end
            end
        end
        return bestTxt
    end

    task.spawn(function()
        while gui.Parent do
            task.wait(0.5)

            if not _G._isTpMoving then
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local plot = hrp and nearestPlot(hrp.Position)
                local txt = plot and plotTimerText(plot)
                if txt and txt ~= "" then
                    if label.Text ~= txt then label.Text = txt end
                    if not frame.Visible then frame.Visible = true end
                elseif frame.Visible then
                    frame.Visible = false
                end
            end
        end
    end)
    end)
    if not okBT then warn("[BASE TIMER] BLOC EN ERREUR: " .. tostring(errBT)) end
end)

if _G.AntiDieDisabled == nil then _G.AntiDieDisabled = false end
nowSpawn(function()
local okAD, errAD = pcall(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP         = Players.LocalPlayer

    local _conn, _diedConn, _hbConn
    local function _harden(hum)
        pcall(function() hum.BreakJointsOnDeath = false end)
        pcall(function() hum.RequiresNeck = false end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false) end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false) end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false) end)
    end
    local function _revive(hum)
        pcall(function() hum.Health = hum.MaxHealth end)
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
    end
    local function _bind()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        _harden(hum)
        if _conn then pcall(function() _conn:Disconnect() end) end
        if _diedConn then pcall(function() _diedConn:Disconnect() end) end
        if _hbConn then pcall(function() _hbConn:Disconnect() end) end
        _conn = hum:GetPropertyChangedSignal("Health"):Connect(function()
            if _G.AntiDieDisabled then return end
            if hum.Health <= 0 then _revive(hum) end
        end)
        _diedConn = hum.Died:Connect(function()
            if _G.AntiDieDisabled then return end
            _revive(hum)
        end)
        local _lastHarden = 0
        _hbConn = RunService.Heartbeat:Connect(function()
            if _G.AntiDieDisabled or not hum or not hum.Parent then return end
            local now = os.clock()
            if now - _lastHarden >= 0.5 then _lastHarden = now; _harden(hum) end
            if hum.Health <= 0 then _revive(hum) end

            if _G.MonsterTPHealLock and hum.Health < hum.MaxHealth then
                pcall(function() hum.Health = hum.MaxHealth end)
            end
            local state = hum:GetState()
            if state == Enum.HumanoidStateType.Dead or state == Enum.HumanoidStateType.Ragdoll
               or state == Enum.HumanoidStateType.FallingDown then
                pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
            end
        end)
    end
    _bind()
    LP.CharacterAdded:Connect(function(char)
        local hum = char:WaitForChild("Humanoid", 5)
        if hum then _harden(hum) end
        task.wait(0.1)
        _bind()
    end)
end)
if not okAD then warn("[ANTI-DIE] BLOC EN ERREUR: " .. tostring(errAD)) end
end)

stagSpawn(function()
local okDK, errDK = pcall(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP         = Players.LocalPlayer

    local _wfConns, _wfActive = {}, false
    local function stopWalkFling()
        _wfActive = false
        for _, c in ipairs(_wfConns) do
            if typeof(c) == "RBXScriptConnection" then c:Disconnect() end
        end
        _wfConns = {}
    end
    local function startWalkFling()
        _wfActive = true
        local ch = LP.Character; if not ch then return end
        local rr = ch:FindFirstChild("HumanoidRootPart")

        for _, o in pairs(workspace.CurrentCamera:GetChildren()) do
            if o.Name == "HumanoidRootPart" then rr = o; break end
        end
        if not rr then return end
        table.insert(_wfConns, RunService.Stepped:Connect(function()
            if not _wfActive then return end
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    for _, pt in ipairs(p.Character:GetChildren()) do
                        if pt:IsA("BasePart") then pt.CanCollide = false end
                    end
                end
            end
        end))
        local co = coroutine.create(function()
            if _G.invisibleStealEnabled then rr.CFrame = rr.CFrame * CFrame.new(0, 3, 0) end
            while _wfActive do
                RunService.Heartbeat:Wait(); if not rr or not rr.Parent then break end
                local v = rr.Velocity; rr.Velocity = v * 10000 + Vector3.new(0, 10000, 0)
                RunService.RenderStepped:Wait(); if rr then rr.Velocity = v end
                RunService.Stepped:Wait(); if rr then rr.Velocity = v + Vector3.new(0, 0.1, 0) end
            end
        end)
        coroutine.resume(co); table.insert(_wfConns, co)
    end

    _G.MonsterDropBrainrot = function()
        if _wfActive then return end
        startWalkFling()
        task.delay(0.4, stopWalkFling)
    end

    _G.MonsterKick = function()
        pcall(function() game:Shutdown() end)
        pcall(function() LP:Kick("") end)
    end
end)
if not okDK then warn("[DROP/KICK] BLOC EN ERREUR: " .. tostring(errDK)) end
end)

nowSpawn(function()
    task.wait(4)
local okAB, errAB = pcall(function()
    local Players            = game:GetService("Players")
    local RunService         = game:GetService("RunService")
    local ReplicatedStorage  = game:GetService("ReplicatedStorage")
    local Workspace          = workspace
    local LocalPlayer        = Players.LocalPlayer
    if _G.MonsterAutoBuyRange == nil then _G.MonsterAutoBuyRange = 60 end
    if _G.MonsterAutoBuyFireRange == nil then _G.MonsterAutoBuyFireRange = 150 end

    local Config = setmetatable({
        AutoBuyEnabled = false, AutoGrabSpeed = 17, AutoKickOnSteal = false, TpSettings = {},
    }, { __index = function(_, k)
        if k == "AutoBuyRange" then return tonumber(_G.MonsterAutoBuyRange) or 60 end
        return nil
    end })
    local function saveConfig() end
    local function setToggle() end
    local function ShowNotification() end
    local SharedState = { ConveyorAnimals = {} }
    local function LPH_NO_VIRTUALIZE(fn) return fn end

    local function kickPlayer()
        if _G.MonsterDoAutoKick then pcall(_G.MonsterDoAutoKick)
        elseif _G.MonsterKick then pcall(_G.MonsterKick) end
    end
    local CarpetState = nil
    local function setCarpetSpeed() end
    local AnimalsData, AnimalsShared, NumberUtils

    local toggleAutoBuy

    local function _initAutoBuyScope()
    local autoBuyActive = false

    pcall(function()
        local e = Workspace:FindFirstChild("XiAutoBuyRing")
        if e then e:Destroy() end
    end)

    toggleAutoBuy = function(on)
        if on ~= nil then
            autoBuyActive = on
        else
            autoBuyActive = not autoBuyActive
        end
        Config.AutoBuyEnabled = autoBuyActive
        pcall(saveConfig)
        pcall(setToggle, "Auto Buy", autoBuyActive)

        if not autoBuyActive then
            pcall(function() local e = Workspace:FindFirstChild("XiAutoBuyRing"); if e then e:Destroy() end end)
        end
        pcall(ShowNotification, "AUTO BUY", autoBuyActive and "ENABLED" or "DISABLED")
        if _G.AutoBuyOnToggle then
            pcall(_G.AutoBuyOnToggle, autoBuyActive)
        end
    end

    local RARITY_WORDS = {
        common = true, uncommon = true, rare = true, epic = true,
        legendary = true, secret = true, divine = true, rainbow = true,
        cursed = true, gold = true, diamond = true,
    }

    local function getBrainrotName(model)
        if not model then return "Brainrot", "" end
        local nameFound, genFound = "", ""
        for _, bb in ipairs(model:GetDescendants()) do
            if bb:IsA("BillboardGui") then
                for _, lbl in ipairs(bb:GetDescendants()) do
                    if lbl:IsA("TextLabel") and lbl.Text and lbl.Text ~= "" then
                        local t = lbl.Text:match("^%s*(.-)%s*$")
                        local tl = t:lower()
                        if RARITY_WORDS[tl] then continue end
                        if t:match("^%$[%d%.]+[KkMmBb]?/s$") then
                            if genFound == "" then genFound = t end
                            continue
                        end
                        if t:match("^%$[%d%.]+[KkMmBb]?$") then continue end
                        if t:match("^[%d%.]+[KkMmBb]?$") then continue end
                        if nameFound == "" and #t > 1 then nameFound = t end
                    end
                end
            end
        end
        if nameFound == "" then
            pcall(function()
                local info = AnimalsData[model.Name]
                if info and info.DisplayName then
                    nameFound = info.DisplayName
                    local gv = AnimalsShared:GetGeneration(model.Name, nil, nil, nil)
                    local gt = "$" .. NumberUtils:ToString(gv) .. "/s"
                    genFound = gt
                end
            end)
        end
        if nameFound == "" then nameFound = model.Name ~= "" and model.Name or "Brainrot" end
        return nameFound, genFound
    end

    local function scanConveyor()

        local results = {}
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if not (obj:IsA("ProximityPrompt") and obj.Enabled) then continue end
            local txt = obj.ActionText or ""
            if not (txt == "Purchase" or txt:lower():find("purchase") or txt:lower():find("comprar")) then continue end
            local part = obj.Parent
            if not part then continue end
            local realPart = (part:IsA("Attachment") and part.Parent) or part
            if not (realPart and realPart:IsA("BasePart")) then continue end
            results[#results + 1] = { prompt = obj, part = realPart, model = realPart.Parent }
        end
        return results
    end

    SharedState.ConveyorAnimals = {}
    local function refreshConveyor()
        local ok, found = pcall(scanConveyor)
        if ok and found then
            SharedState.ConveyorAnimals = found
        end
    end

    _G.refreshConveyor = refreshConveyor

    local purchaseRemote = nil
    local function resolvePurchaseRemote()
        if purchaseRemote and purchaseRemote.Parent then return purchaseRemote end
        pcall(function()
            local net = ReplicatedStorage:FindFirstChild("Packages") and ReplicatedStorage.Packages:FindFirstChild("Net")
            if not net then return end
            local kws = {"buy", "purchase", "animal", "shop", "acquire", "conveyor"}
            for _, v in ipairs(net:GetChildren()) do
                local nl = (v.Name or ""):lower()
                for _, kw in ipairs(kws) do
                    if nl:find(kw) then
                        purchaseRemote = v
                        return
                    end
                end
            end
        end)
        return purchaseRemote
    end

    local _lastPurchaseFire = setmetatable({}, {__mode = "k"})
    local _purchaseInFlight = setmetatable({}, {__mode = "k"})
    local PURCHASE_MIN_INTERVAL = 0.03

    local function firePurchaseNatural(prompt)
        if not prompt or not prompt.Parent or not prompt.Enabled then return end
        local now = os.clock()
        local last = _lastPurchaseFire[prompt]
        if last and (now - last) < PURCHASE_MIN_INTERVAL then return end
        _lastPurchaseFire[prompt] = now
        pcall(function()
            if fireproximityprompt then fireproximityprompt(prompt) end
        end)

        if _G.MonsterAutoBuyFireRemote then
            if _purchaseInFlight[prompt] then return end
            _purchaseInFlight[prompt] = true
            task.spawn(function()
                local remote = resolvePurchaseRemote()
                if remote then
                    pcall(function()
                        if remote:IsA("RemoteFunction") then
                            remote:InvokeServer(prompt.Parent)
                        elseif remote:IsA("RemoteEvent") then
                            remote:FireServer(prompt.Parent)
                        end
                    end)
                end
                _purchaseInFlight[prompt] = nil
            end)
        end
    end

    local carpetLockConn = nil
    local _abReturning = false
    local FLY_GEAR_NAMES = { "Flying Carpet", "Carpet", "Cloud", "Witch's Broom", "Cupid's Wings", "Santa's Sleigh", "Magic Carpet", "Waverider" }
    local function isCarpetTool(t)
        if not (t and t:IsA("Tool")) then return false end
        local carpetName = (Config.TpSettings and Config.TpSettings.Tool) or ""
        if carpetName ~= "" and t.Name == carpetName then return true end
        local nm = t.Name or ""
        for _, n in ipairs(FLY_GEAR_NAMES) do if nm == n then return true end end
        local nl = nm:lower()
        return nl:find("carpet") ~= nil or nl:find("broom") ~= nil or nl:find("glider") ~= nil or nl:find("wings") ~= nil
    end
    local function unequipCarpet()

        pcall(function()
            local char = LocalPlayer.Character
            local bp = LocalPlayer:FindFirstChild("Backpack")
            if not char or not bp then return end
            for _, t in ipairs(char:GetChildren()) do
                if isCarpetTool(t) then t.Parent = bp end
            end
        end)
    end
    local function equipFlyGear()

        pcall(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not char or not hum then return end
            for _, t in ipairs(char:GetChildren()) do if isCarpetTool(t) then return end end
            local bp = LocalPlayer:FindFirstChild("Backpack")
            if bp then
                for _, t in ipairs(bp:GetChildren()) do
                    if isCarpetTool(t) then hum:EquipTool(t); return end
                end
            end
        end)
    end

    local function keepFlyGearIfIdle()

        if _G.MonsterAutoBuyKeepCarpet == false then return end
        pcall(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not char or not hum then return end
            for _, t in ipairs(char:GetChildren()) do
                if t:IsA("Tool") then return end
            end
            local bp = LocalPlayer:FindFirstChild("Backpack")
            if bp then
                for _, t in ipairs(bp:GetChildren()) do
                    if isCarpetTool(t) then hum:EquipTool(t); return end
                end
            end
        end)
    end
    local function startCarpetLock()
        if carpetLockConn then carpetLockConn:Disconnect(); carpetLockConn = nil end

        if _G.MonsterAutoBuyKeepCarpet == false then return end
        equipFlyGear()
    end

    local function stopCarpetLock()
        if carpetLockConn then carpetLockConn:Disconnect(); carpetLockConn = nil end
    end

    local HOVER_HEIGHT = 6.0
    local BUY_INTERVAL = 0.03
    local DETECT_RADIUS = 17
    local lockedTarget = nil
    local lockedPart = nil
    local lockedModel = nil
    local _lockedBuyFired = false
    local _abTopOff = 2
    local _lastAbove = nil
    local _lastTargetTime = 0

    local function partAlive()
        return lockedPart and lockedPart.Parent and lockedModel and lockedModel.Parent
    end

    local function promptAlive()
        return lockedTarget and lockedTarget.prompt and lockedTarget.prompt.Parent and lockedTarget.prompt.Enabled
    end

    local bodyPos = nil
    local function ensureBodyPos(hrp)

        local speed = math.clamp(Config.AutoGrabSpeed or 17, 5, 100)

        local P = 8000 + speed * 300
        local mass = hrp.AssemblyMass
        if not mass or mass <= 0 then mass = 14 end
        local D = 2 * math.sqrt(P * mass)

        local maxF = mass * 60000
        if bodyPos and bodyPos.Parent == hrp then
            bodyPos.MaxForce = Vector3.new(maxF, maxF, maxF)
            bodyPos.P = P
            bodyPos.D = D
            return bodyPos
        end
        if bodyPos then bodyPos:Destroy() end
        local bp = Instance.new("BodyPosition")
        bp.MaxForce = Vector3.new(maxF, maxF, maxF)
        bp.P = P
        bp.D = D
        bp.Position = hrp.Position
        bp.Parent = hrp
        bodyPos = bp
        return bp
    end

    local function destroyBodyPos()
        if bodyPos then bodyPos:Destroy(); bodyPos = nil end
    end

    local RETURN_SPEED = 220
    RunService.PreSimulation:Connect(LPH_NO_VIRTUALIZE(function()
        if not autoBuyActive then
            destroyBodyPos()
            _abReturning = false
            return
        end
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp then destroyBodyPos(); return end

        if hrp.Anchored then hrp.Anchored = false end
        if hum then
            if hum.PlatformStand then hum.PlatformStand = false end
            local st = hum:GetState()
            if st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Physics then
                pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
            end
        end
        if not partAlive() then

            if _lastAbove and (os.clock() - _lastTargetTime) < 0.7 then
                local bp = ensureBodyPos(hrp)
                bp.Position = _lastAbove
                local lv = hrp.AssemblyLinearVelocity
                if lv.Magnitude > 250 then hrp.AssemblyLinearVelocity = lv.Unit * 250 end
            else
                destroyBodyPos()
            end
            _abReturning = false
            return
        end

        local above = Vector3.new(lockedPart.Position.X, lockedPart.Position.Y + _abTopOff + HOVER_HEIGHT, lockedPart.Position.Z)
        _lastAbove = above
        _lastTargetTime = os.clock()
        local dist = (hrp.Position - above).Magnitude

        if _abReturning then
            if dist < 10 then _abReturning = false end
        elseif dist > 30 then
            _abReturning = true
        end
        if _abReturning then

            destroyBodyPos()
            equipFlyGear()
            local d = above - hrp.Position
            if d.Magnitude > 0.1 then hrp.AssemblyLinearVelocity = d.Unit * RETURN_SPEED end
            hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        else

            local bp = ensureBodyPos(hrp)
            bp.Position = above
            local lv = hrp.AssemblyLinearVelocity
            if lv.Magnitude > 250 then hrp.AssemblyLinearVelocity = lv.Unit * 250 end
        end
    end))

    task.spawn(LPH_NO_VIRTUALIZE(function()
        while true do
            if not autoBuyActive then task.wait(0.05); continue end

            if promptAlive() then firePurchaseNatural(lockedTarget.prompt); _lockedBuyFired = true end
            RunService.Heartbeat:Wait()
        end
    end))

    local _lastConveyorScan = 0
    task.spawn(function()
        while true do
            task.wait(0.1)
            if not autoBuyActive then
                lockedTarget = nil
                lockedPart = nil
                lockedModel = nil
                _lockedBuyFired = false
                stopCarpetLock()
                destroyBodyPos()
                continue
            end

            keepFlyGearIfIdle()
            if lockedPart or lockedModel then
                if partAlive() then
                    continue
                end

                pcall(refreshConveyor)
                _lastConveyorScan = os.clock()
                lockedTarget = nil
                lockedPart = nil
                lockedModel = nil
                _lockedBuyFired = false

            end

            if os.clock() - _lastConveyorScan > 0.35 then
                _lastConveyorScan = os.clock()
                pcall(refreshConveyor)
            end
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then continue end
            local radius = Config.AutoBuyRange or DETECT_RADIUS
            local best, bestDist = nil, math.huge
            for _, entry in ipairs(SharedState.ConveyorAnimals) do
                if entry.prompt and entry.prompt.Parent and entry.prompt.Enabled and entry.part and entry.part.Parent then
                    local d = (hrp.Position - entry.part.Position).Magnitude
                    if d <= radius and d < bestDist then
                        bestDist = d
                        best = entry
                    end
                end
            end
            if best then
                lockedTarget = best
                lockedPart = best.part
                lockedModel = best.model or best.part.Parent
                _lockedBuyFired = false

                _abTopOff = math.max(lockedPart.Size.Y * 0.5, 3)
                pcall(function()
                    local m = lockedPart
                    for _ = 1, 6 do
                        if m and m:IsA("Model") then break end
                        m = m and m.Parent
                    end
                    if m and m:IsA("Model") then
                        local cf, size = m:GetBoundingBox()
                        local off = (cf.Position.Y + size.Y * 0.5) - lockedPart.Position.Y
                        if off > _abTopOff then _abTopOff = off end
                    end
                end)
                if _abTopOff > 14 then _abTopOff = 14 end
                ShowNotification("AUTO BUY", "Locked")
                startCarpetLock()
            end
        end
    end)

    _G.AutoBuyOnToggle = function(active)
        if active then
            if _G.refreshConveyor then pcall(_G.refreshConveyor) end

            if CarpetState and CarpetState.enabled then pcall(setCarpetSpeed, false) end
            startCarpetLock()
        else
            stopCarpetLock()
            destroyBodyPos()
        end
    end
    end
    _initAutoBuyScope()

    _G.MonsterToggleAutoBuy = function() if toggleAutoBuy then pcall(toggleAutoBuy) end end
    _G.MonsterSetAutoBuy    = function(on) if toggleAutoBuy then pcall(toggleAutoBuy, on) end end
    local _origOnToggle = _G.AutoBuyOnToggle
    _G.AutoBuyOnToggle = function(active)
        _G.MonsterAutoBuy = active and true or false
        if _origOnToggle then pcall(_origOnToggle, active) end
    end
end)
if not okAB then warn("[AUTOBUY] BLOC EN ERREUR: " .. tostring(errAB)) end
end)

nowSpawn(function()
    task.wait(4)
local okFL, errFL = pcall(function()
    local Players          = game:GetService("Players")
    local RunService       = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local TweenService     = game:GetService("TweenService")

    local localPlayer = Players.LocalPlayer
    local playerGui   = localPlayer:WaitForChild("PlayerGui", 30)
    if not playerGui then return end

    if _G._FlasherLoaded then return end
    _G._FlasherLoaded = true

    local TOGGLE_KEY   = nil
    local UI_KEY       = Enum.KeyCode.RightShift
    local TURN_SPEED   = 0
    local CLICK_RADIUS = 120

    local cfg    = _G.HubCfg.get("flasher")
    local panelX = tonumber(cfg.panelX) or 460
    local panelY = tonumber(cfg.panelY) or 120
    local function saveCfg()
        cfg.panelX = panelX; cfg.panelY = panelY
        _G.HubCfg.save()
    end

    local enabled          = false
    local selectedPlayer   = nil
    local useNearest       = false
    local useBaseOwner     = true
    local clickFaceTarget  = nil
    local clickFaceEnabled = false
    local searchText       = ""
    local rowButtons       = {}

    local ROW      = UI.C.ROW
    local GREEN    = UI.C.BTN_ON
    local ACCENT   = Color3.fromRGB(88, 140, 255)

    local function getPlotAtPosition(pos)
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return nil end
        local best, bestDist = nil, math.huge
        for _, plot in ipairs(plots:GetChildren()) do
            local pp
            if plot:IsA("Model") then
                pp = (plot.PrimaryPart and plot.PrimaryPart.Position) or plot:GetPivot().Position
            else
                pp = plot.Position
            end
            if pp then
                local d = math.sqrt((pos.X - pp.X)^2 + (pos.Z - pp.Z)^2)
                if d < bestDist then bestDist = d; best = plot end
            end
        end
        return (best and bestDist < 72) and best or nil
    end

    local function getPlotOwner(plot)
        if not plot then return nil end
        local sign = plot:FindFirstChild("PlotSign")
        local lbl  = sign
            and sign:FindFirstChild("SurfaceGui")
            and sign.SurfaceGui:FindFirstChild("Frame")
            and sign.SurfaceGui.Frame:FindFirstChild("TextLabel")
        if lbl then
            local nick = (lbl.Text and lbl.Text:match("^(.-)'")) or lbl.Text
            if nick and nick ~= "" then
                for _, p in ipairs(Players:GetPlayers()) do
                    if p.DisplayName == nick or p.Name == nick then return p end
                end
            end
        end
        return nil
    end

    local function resolveBaseOwner()
        local char = localPlayer.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then return nil end
        local owner = getPlotOwner(getPlotAtPosition(hrp.Position))
        return (owner ~= localPlayer) and owner or nil
    end

    local function getRoot(player)
        local c = player and player.Character
        return c and c:FindFirstChild("HumanoidRootPart")
    end

    local function findNearest(myRoot)
        local closest, closestDist = nil, math.huge
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= localPlayer then
                local root = getRoot(player)
                if root then
                    local dist = (root.Position - myRoot.Position).Magnitude
                    if dist < closestDist then closest, closestDist = player, dist end
                end
            end
        end
        return closest
    end

    local guiParent = (gethui and gethui()) or game:GetService("CoreGui") or playerGui
    pcall(function()
        local old = guiParent:FindFirstChild("FlasherUI")
        if old then old:Destroy() end
    end)
    local gui = Instance.new("ScreenGui")
    gui.Name = "FlasherUI"; gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; gui.DisplayOrder = 131
    pcall(function() gui.Parent = guiParent end)
    if not gui.Parent then gui.Parent = playerGui end

    local main, body = UI.panel({
        name = "Main", title = "MONSTER FACE AWAY", w = 210, h = 132,
        x = panelX, y = panelY, parent = gui,
        onDrop = function(fr)
            panelX, panelY = fr.AbsolutePosition.X, fr.AbsolutePosition.Y
            saveCfg()
        end,
    })

    local updateStatus, refreshHighlight, rebuildList, updateHighlight, pulseHighlight

    local ups = {}
    local function mkToggle(y, label, get, set)
        local b, setOn
        local function up()
            local on = get()
            b.Text = label .. (on and ": ON" or ": OFF")
            setOn(on)
        end
        b, setOn = UI.button({ parent = body, y = y, onClick = function() set(); up() end })
        up(); ups[#ups + 1] = up
        return b
    end
    local function refreshToggles() for _, u in ipairs(ups) do pcall(u) end end

    local function setEnabled(state)
        enabled = state
        _G.MonsterFaceAwayOn = enabled
        local char = localPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = not enabled end
        refreshToggles()
        if updateStatus then updateStatus() end
    end

    _G.MonsterToggleFaceAway = function() setEnabled(not enabled) end

    local function setClickFace(state)
        clickFaceEnabled = state
        if not state then
            clickFaceTarget = nil
            if refreshHighlight then refreshHighlight() end
            if updateStatus then updateStatus() end
        end
        refreshToggles()
    end

    mkToggle(0, "Face Away",
        function() return enabled end,
        function() setEnabled(not enabled) end)

    mkToggle(30, "BASE OWNER",
        function() return useBaseOwner end,
        function()
            clickFaceTarget = nil
            useBaseOwner = true; useNearest = false; selectedPlayer = nil
            refreshToggles()
            if refreshHighlight then refreshHighlight() end
            if updateStatus then updateStatus() end
        end)

    mkToggle(60, "NEAREST",
        function() return useNearest end,
        function()
            clickFaceTarget = nil
            useBaseOwner = false; useNearest = true; selectedPlayer = nil
            refreshToggles()
            if refreshHighlight then refreshHighlight() end
            if updateStatus then updateStatus() end
        end)

    function updateStatus() end

    function refreshHighlight()
        for key, button in pairs(rowButtons) do
            local sel = (not useNearest and not useBaseOwner and not clickFaceTarget
                and key == selectedPlayer)
            button.BackgroundColor3 = sel and GREEN or ROW
        end
    end

    function rebuildList()
        refreshHighlight()
    end

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == TOGGLE_KEY then setEnabled(not enabled)
        elseif input.KeyCode == UI_KEY  then main.Visible = not main.Visible end
    end)

    Players.PlayerAdded:Connect(function() task.defer(rebuildList) end)
    Players.PlayerRemoving:Connect(function(player)
        if player == selectedPlayer then selectedPlayer = nil; useBaseOwner = true end
        if player == clickFaceTarget then clickFaceTarget = nil end
        task.defer(rebuildList); task.defer(updateStatus)
    end)

    localPlayer.CharacterAdded:Connect(function()
        task.wait(0.2); setEnabled(enabled)
    end)

    local CLICK_COLOR = Color3.fromRGB(255, 170, 60)
    local targetHighlight = Instance.new("Highlight")
    targetHighlight.Name                = "FlasherTargetHighlight"
    targetHighlight.FillTransparency    = 0.6
    targetHighlight.OutlineTransparency = 0
    targetHighlight.DepthMode           = Enum.HighlightDepthMode.AlwaysOnTop
    targetHighlight.Enabled             = false
    targetHighlight.Parent              = gui

    function updateHighlight(targetPlayer)
        local char = targetPlayer and targetPlayer.Character
        if char and (enabled or clickFaceTarget) then
            local color = (targetPlayer == clickFaceTarget) and CLICK_COLOR or ACCENT
            if targetHighlight.Adornee ~= char then targetHighlight.Adornee = char end
            targetHighlight.FillColor    = color
            targetHighlight.OutlineColor = color
            targetHighlight.Enabled      = true
        else
            targetHighlight.Enabled = false
            targetHighlight.Adornee = nil
        end
    end

    function pulseHighlight()
        targetHighlight.FillTransparency = 0.05
        TweenService:Create(targetHighlight,
            TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { FillTransparency = 0.6 }):Play()
    end

    local function playerAtCursor()
        local camera = workspace.CurrentCamera
        if not camera then return nil end
        local mousePos = UserInputService:GetMouseLocation()
        local best, bestDist = nil, CLICK_RADIUS
        for _, player in ipairs(Players:GetPlayers()) do
            local char = player ~= localPlayer and player.Character
            if char then
                for _, partName in ipairs({ "HumanoidRootPart", "Head" }) do
                    local part = char:FindFirstChild(partName)
                    if part then
                        local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
                        if onScreen then
                            local d = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                            if d < bestDist then best, bestDist = player, d end
                        end
                    end
                end
            end
        end
        return best
    end

    local function resolveTarget(myRoot)
        if clickFaceTarget and clickFaceTarget.Parent then return clickFaceTarget end
        if useBaseOwner then return resolveBaseOwner() end
        if not useNearest then return selectedPlayer end
        return findNearest(myRoot)
    end

    local function flasherStep(dt)
        local myRoot = getRoot(localPlayer)
        local target = myRoot and resolveTarget(myRoot) or clickFaceTarget
        updateHighlight(target)
        if not enabled or not myRoot then return end

        local char = localPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum and hum.AutoRotate then hum.AutoRotate = false end

        local targetRoot = getRoot(target)
        if not targetRoot then return end

        local flat = Vector3.new(
            targetRoot.Position.X - myRoot.Position.X,
            0,
            targetRoot.Position.Z - myRoot.Position.Z
        )
        if flat.Magnitude < 0.05 then return end

        local goal = CFrame.lookAt(myRoot.Position, myRoot.Position - flat.Unit)
        if TURN_SPEED <= 0 then
            myRoot.CFrame = goal
        else
            myRoot.CFrame = myRoot.CFrame:Lerp(goal, 1 - math.exp(-TURN_SPEED * dt))
        end

        local av = myRoot.AssemblyAngularVelocity
        if av.Y ~= 0 then
            myRoot.AssemblyAngularVelocity = Vector3.new(av.X, 0, av.Z)
        end
    end

    RunService.RenderStepped:Connect(flasherStep)
    RunService.Heartbeat:Connect(flasherStep)

    rebuildList()
    updateStatus()
    setEnabled(false)
end)
if not okFL then warn("[FLASHER] BLOC EN ERREUR: " .. tostring(errFL)) end
end)

local print = function() end
local warn  = function() end
_G.MonsterInvisAuto = false
_G.MonsterAutoKickOnSteal = false
_G.MonsterAutoBuy = false
if _G.MonsterStealMode == nil then _G.MonsterStealMode = "priority" end

if not game:IsLoaded() then game.Loaded:Wait() end

_G.MonsterPriVersion = _G.MonsterPriVersion or 0
if type(_G.MonsterPriorityDefault) ~= "table" then _G.MonsterPriorityDefault = {} end
if type(_G.SHARED_PRIORITY_ITEMS) ~= "table" then _G.SHARED_PRIORITY_ITEMS = {} end

_G.MonsterMutVersion = _G.MonsterMutVersion or 0
if type(_G.MonsterMutationDefault) ~= "table" then
    _G.MonsterMutationDefault = {
        "Crystal", "Phantom", "Cyber", "Rainbow", "Divine", "Cursed",
        "Radioactive", "Yinyang", "Galaxy", "Lava", "Candy", "Bloodrot",
        "Diamond", "Gold", "Normal",
    }
end
if type(_G.SHARED_MUTATION_ITEMS) ~= "table" then
    _G.SHARED_MUTATION_ITEMS = {}
    for i = 1, #_G.MonsterMutationDefault do _G.SHARED_MUTATION_ITEMS[i] = _G.MonsterMutationDefault[i] end
end

if LPH_OBFUSCATED == nil then
    local env = getfenv()
    env["LPH_NO_" .. "VIRTUALIZE"] = function(...) return ... end
    env["LPH_JIT_" .. "MAX"]       = function(...) return ... end
end

do
    local _HS = game:GetService("HttpService")
    local _TS = game:GetService("TeleportService")
    local fileData, tpData
    if readfile then
        pcall(function()
            local raw = readfile("MonsterTP.json")
            if type(raw) == "string" and #raw > 0 then fileData = _HS:JSONDecode(raw) end
        end)
    end
    pcall(function()
        local td = _TS:GetLocalPlayerTeleportData()
        if td and td.SideTP then tpData = td.SideTP end
    end)
    local merged = {}
    if type(tpData) == "table" then for k, v in pairs(tpData) do merged[k] = v end end
    if type(fileData) == "table" then for k, v in pairs(fileData) do merged[k] = v end end

    local SCHEMA = {
        { k = "tpVelocity",      g = "TPVelocity",        t = "number",  seed = 80,   min = 40,   max = 1000 },
        { k = "climbSpeed",      g = "MonsterClimb",        t = "number",  seed = 160,  min = 100,  max = 250 },
        { k = "cframeSpeed",     g = "MonsterCFrameSpeed",  t = "number",  seed = 450,  min = 100,  max = 900 },
        { k = "walkSpeed",       g = "MonsterWalkSpeed",    t = "number",  seed = 20,   min = 16,   max = 27 },
        { k = "landingDelay",    g = "LandingDelay",      t = "number",  seed = 0.1,  min = 0.05, max = 0.75 },
        { k = "closeSpeed",      g = "MonsterCloseSpeed",   t = "number",  seed = 80,   min = 20,   max = 400 },

        { k = "holdRelease",     g = "StealHoldReleaseStuds", t = "number", seed = 13, min = 0,   max = 60 },
        { k = "tpDelay",         g = "_stp_tpDelay",      t = "number",  seed = 0,    min = 0,    max = 10 },
        { k = "tpMode",          g = "MonsterTPMode",       t = "string",  seed = "flash" },
        { k = "autoTp",          g = "MonsterAutoTP",       t = "boolean", seed = true },
        { k = "tpKey",           g = "_stp_tpKeyName",    t = "string",  seed = "Key:T" },
        { k = "nearestKey",      g = "MonsterNearestKey",   t = "string",  seed = "Key:N" },
        { k = "prioritySoundID", g = "MonsterPrioritySoundID", t = "string", seed = "" },
        { k = "carpetTool",      g = "MonsterCarpetTool",   t = "string",  seed = "Flying Carpet" },

        { k = "invisAuto",       g = "MonsterInvisAuto",    t = "boolean", ro = true },
        { k = "invisDepth",      g = "MonsterInvisDepth",   t = "number",  ro = true, min = 0, max = 10 },
        { k = "invisAngle",      g = "MonsterInvisAngle",   t = "number",  ro = true, min = 0, max = 360 },
        { k = "autoBuy",         g = "MonsterAutoBuy",      t = "boolean", ro = true },
        { k = "autoBuyRange",    g = "MonsterAutoBuyRange", t = "number",  ro = true, min = 5, max = 40 },
        { k = "autoKickOnSteal", g = "MonsterAutoKickOnSteal", t = "boolean", ro = true },
        { k = "resetKey",        g = "MonsterResetKeyName", t = "string",  ro = true },
        { k = "cloneKey",        g = "MonsterCloneKeyName", t = "string",  ro = true },
        { k = "carpetSpeedKey",  g = "MonsterCarpetSpeedKeyName", t = "string", ro = true },
    }
    _G.MonsterCfgSchema = SCHEMA
    _G.MonsterCfg = merged

    local seedFile = (type(fileData) == "table") and fileData or {}
    local dirty = false
    for _, e in ipairs(SCHEMA) do
        local v = merged[e.k]
        if type(v) == e.t then
            if e.t == "number" and e.min then v = math.clamp(v, e.min, e.max) end
            _G[e.g] = v
        elseif e.seed ~= nil then

            _G[e.g] = e.seed
            merged[e.k] = e.seed
            seedFile[e.k] = e.seed
            dirty = true
        end
    end
    -- TP pace is locked, ignores the saved value
    _G.TPVelocity = 80
    merged.tpVelocity = 80
    seedFile.tpVelocity = 80
    dirty = true

    -- TP pace is locked, ignores the saved value
    _G.TPVelocity = 80
    merged.tpVelocity = 80
    seedFile.tpVelocity = 80
    dirty = true

    if dirty and writefile then
        pcall(function() writefile("MonsterTP.json", _HS:JSONEncode(seedFile)) end)
    end

    _G.MonsterStealMode = "priority"
    _G._stealUserOff = false

    if type(merged.priorityList) == "table" then
        local clean = {}
        for _, v in ipairs(merged.priorityList) do
            if type(v) == "string" and v ~= "" then clean[#clean + 1] = v end
        end
        if #clean > 0 then
            local L = _G.SHARED_PRIORITY_ITEMS
            table.clear(L)
            for i = 1, #clean do L[i] = clean[i] end
            _G.MonsterPriVersion = _G.MonsterPriVersion + 1
        end
    end

    if type(merged.priorityDefault) == "table" then
        local d = {}
        for _, v in ipairs(merged.priorityDefault) do
            if type(v) == "string" and v ~= "" then d[#d + 1] = v end
        end
        if #d > 0 then _G.MonsterPriorityDefault = d end
    end

    if type(merged.mutationList) == "table" then
        local clean = {}
        for _, v in ipairs(merged.mutationList) do
            if type(v) == "string" and v ~= "" then clean[#clean + 1] = v end
        end
        if #clean > 0 then
            local L = _G.SHARED_MUTATION_ITEMS
            table.clear(L)
            for i = 1, #clean do L[i] = clean[i] end
            _G.MonsterMutVersion = _G.MonsterMutVersion + 1
        end
    end
    if type(merged.mutationDefault) == "table" then
        local d = {}
        for _, v in ipairs(merged.mutationDefault) do
            if type(v) == "string" and v ~= "" then d[#d + 1] = v end
        end
        if #d > 0 then _G.MonsterMutationDefault = d end
    end

    if type(merged.panelX) == "number" then _G._stp_panelX = merged.panelX end
    if type(merged.panelY) == "number" then _G._stp_panelY = merged.panelY end
    if type(merged.panelPos) == "table" then _G._stp_pos = merged.panelPos end

end

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS        = game:GetService("UserInputService")
local RS         = game:GetService("ReplicatedStorage")

local LP = Players.LocalPlayer

if not _G.MonsterUI then
    local UI = {}
    local _Players = game:GetService("Players")
    local _UIS = game:GetService("UserInputService")
    local _TS = game:GetService("TweenService")
    local _RS = game:GetService("RunService")

    UI.C = {
        BG      = Color3.fromRGB(0, 0, 0),
        PANEL   = Color3.fromRGB(8, 8, 8),
        ROW     = Color3.fromRGB(16, 16, 16),
        ROW_HI  = Color3.fromRGB(28, 28, 28),
        BTN     = Color3.fromRGB(22, 22, 22),
        BTN_ON  = Color3.fromRGB(255, 255, 255),
        ACCENT  = Color3.fromRGB(255, 255, 255),
        ACCENT2 = Color3.fromRGB(180, 180, 180),
        TRACK   = Color3.fromRGB(30, 30, 30),
        TEXT    = Color3.fromRGB(245, 245, 245),
        MUTED   = Color3.fromRGB(140, 140, 140),
        DANGER  = Color3.fromRGB(220, 50, 60),
        STROKE  = Color3.fromRGB(45, 45, 45),
    }
    UI.FONT  = Enum.Font.GothamMedium
    UI.FONTB = Enum.Font.GothamBold
    UI.FONTK = Enum.Font.GothamBlack
    UI.ROW_H = 44
    UI.BTN_H = 26
    UI.PAD   = 8

    function UI.corner(inst, r)
        local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, r or 8); c.Parent = inst; return c
    end
    function UI.stroke(inst, color, t)
        local s = Instance.new("UIStroke"); s.Color = color or UI.C.STROKE; s.Thickness = t or 1
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Parent = inst; return s
    end

    function UI.screen(name, displayOrder)
        local parent = (gethui and gethui()) or game:GetService("CoreGui") or _Players.LocalPlayer:WaitForChild("PlayerGui")
        pcall(function()
            local old = parent:FindFirstChild(name); if old then old:Destroy() end
            local pg = _Players.LocalPlayer:FindFirstChild("PlayerGui")
            local old2 = pg and pg:FindFirstChild(name); if old2 then old2:Destroy() end
        end)
        local sg = Instance.new("ScreenGui")
        sg.Name = name; sg.ResetOnSpawn = false
        sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        sg.DisplayOrder = displayOrder or 999999
        sg.IgnoreGuiInset = true
        pcall(function() sg.Parent = parent end)
        if not sg.Parent then sg.Parent = _Players.LocalPlayer:WaitForChild("PlayerGui") end
        return sg
    end

    function UI.drag(handle, target, onDrop)
        local dragging, dStart, pStart
        handle.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                dragging = true; dStart = i.Position; pStart = target.Position
            end
        end)
        handle.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                if dragging and onDrop then pcall(onDrop, target) end
                dragging = false
            end
        end)
        _UIS.InputChanged:Connect(function(i)
            if not dragging then return end
            if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
                local d = i.Position - dStart
                target.Position = UDim2.new(pStart.X.Scale, pStart.X.Offset + d.X, pStart.Y.Scale, pStart.Y.Offset + d.Y)
            end
        end)
    end


    _G.MonsterUI = UI
end
local UI = _G.MonsterUI

local _BLOCKING_MACHINE_TYPES = {
    Fuse     = true,
    Duel     = true,
    Trade    = true,
    Crafting = true,
}
local function _MonsterIsFusing(animalData)
    if type(animalData) ~= "table" then return false end
    local m = animalData.Machine
    if type(m) ~= "table" then return false end
    return _BLOCKING_MACHINE_TYPES[m.Type] == true
end

do
local _nf=game:GetService("ReplicatedStorage"):WaitForChild("Packages"):WaitForChild("Net")
local _xnNetMod
local function _xnGetNet()
if _xnNetMod then return _xnNetMod end
local ok,mod=pcall(require,_nf)
if ok and type(mod)=="table" then _xnNetMod=mod end
return _xnNetMod
end
local _xnGetUps=debug.getupvalues or getupvalues
local _XNGUID="^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$"
local _xnSecret
local function _xnFindSecret()
local Net=_xnGetNet()
if not Net or not _xnGetUps then return nil end
local seen,found={},nil
local job=game.JobId
local function walk(t,depth)
if depth>4 or found or seen[t] then return end
seen[t]=true
for _,v in pairs(t) do
if found then return end
local tv=typeof(v)
if tv=="string" and #v==36 and v~=job and v:match(_XNGUID) then
found=v
return
elseif tv=="table" then
walk(v,depth+1)
elseif tv=="function" then
local ok,u=pcall(_xnGetUps,v)
if ok and type(u)=="table" then walk(u,depth+1) end
end
end
end
for _,k in ipairs({"RemoteEvent","RemoteFunction","UnreliableRemoteEvent"}) do
local f=rawget(Net,k)
if type(f)=="function" then
local ok,u=pcall(_xnGetUps,f)
if ok and type(u)=="table" then walk(u,0) end
end
if found then break end
end
return found
end
local function _xnEncode(name)
local job=game.JobId
local out,idx={},1
for i=1,#name do
local ch=name:byte(i)
if ch==0x2F then
out[#out+1]="/"
else
local s=job:byte(((idx-1)%36)+1)%95
out[#out+1]=string.char(((ch-0x20+s)%95)+0x20)
idx=idx+1
end
end
return table.concat(out)
end
local _xnSha256 do
local bit=bit32
local band,bor,bxor,bnot,rrotate,rshift,lshift=bit.band,bit.bor,bit.bxor,bit.bnot,bit.rrotate,bit.rshift,bit.lshift
local K={
0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}
local function m32(x) return band(x,0xFFFFFFFF) end
local function _bin(msg)
local h={0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19}
local len=#msg
msg=msg.."\128"
while #msg%64~=56 do msg=msg.."\0" end
local bl=len*8
local lb={}
for i=8,1,-1 do lb[i]=string.char(bl%256) bl=math.floor(bl/256) end
msg=msg..table.concat(lb)
for cs=1,#msg,64 do
local w={}
for i=0,15 do
local a,b,c,d=string.byte(msg,cs+i*4,cs+i*4+3)
w[i]=bor(lshift(a,24),lshift(b,16),lshift(c,8),d)
end
for i=16,63 do
local x=w[i-15]
local s0=bxor(rrotate(x,7),rrotate(x,18),rshift(x,3))
local y=w[i-2]
local s1=bxor(rrotate(y,17),rrotate(y,19),rshift(y,10))
w[i]=m32(w[i-16]+s0+w[i-7]+s1)
end
local a,b,c,d,e,f,g,hh=h[1],h[2],h[3],h[4],h[5],h[6],h[7],h[8]
for i=0,63 do
local S1=bxor(rrotate(e,6),rrotate(e,11),rrotate(e,25))
local ch=bxor(band(e,f),band(bnot(e),g))
local t1=m32(hh+S1+ch+K[i+1]+w[i])
local S0=bxor(rrotate(a,2),rrotate(a,13),rrotate(a,22))
local maj=bxor(band(a,b),band(a,c),band(b,c))
local t2=m32(S0+maj)
hh=g g=f f=e e=m32(d+t1) d=c c=b b=a a=m32(t1+t2)
end
h[1]=m32(h[1]+a) h[2]=m32(h[2]+b) h[3]=m32(h[3]+c) h[4]=m32(h[4]+d)
h[5]=m32(h[5]+e) h[6]=m32(h[6]+f) h[7]=m32(h[7]+g) h[8]=m32(h[8]+hh)
end
local out={}
for i=1,8 do
local x=h[i]
out[i]=string.char(band(rshift(x,24),255),band(rshift(x,16),255),band(rshift(x,8),255),band(x,255))
end
return table.concat(out)
end
local _memo={}
_xnSha256=function(s)
local c=_memo[s]
if c then return c end
local ok,b=pcall(_bin,s)
if not ok or type(b)~="string" then return nil end
local hex=(b:gsub(".",function(ch) return string.format("%02x",string.byte(ch)) end))
_memo[s]=hex
return hex
end
end
local function _xnHash(name)
if not _xnSecret then return nil end
return _xnSha256(_xnEncode(name).._xnSecret..game.JobId)
end
_xnSecret=_xnFindSecret()
local _xnCache={}
local function _get(name,kind)
kind=(kind=="RemoteFunction" and "RemoteFunction")or(kind=="UnreliableRemoteEvent" and "UnreliableRemoteEvent")or"RemoteEvent"
if type(name)~="string" or name=="" then return nil end
local logical=name:match("^R[EF]/(.+)$")or name:match("^URE/(.+)$")or name
local ck=kind.."|"..logical
local hit=_xnCache[ck]
if hit and hit.Parent then return hit end
_xnCache[ck]=nil
if not _xnSecret then _xnSecret=_xnFindSecret() end
local h=_xnHash(logical)
if not h then return nil end
local p=(kind=="RemoteFunction" and "RF/")or(kind=="UnreliableRemoteEvent" and "URE/")or"RE/"
local inst=_nf:FindFirstChild(p..h)
if inst then
_xnCache[ck]=inst
return inst
end
return nil
end
_G.XenNet={
RemoteEvent=function(_,name)return _get(name,"RemoteEvent")end,
RemoteFunction=function(_,name)return _get(name,"RemoteFunction")end,
UnreliableRemoteEvent=function(_,name)return _get(name,"UnreliableRemoteEvent")end,
}
_G.XenGetRemote=_get
_G.Resolve=_get
_G.HashOf=_xnHash
_G.NetSecret=function()return _xnSecret end
_G.__secureGetRemote=function(method,name) return _get(name,method) end
do
local _xnDummy=Instance.new("RemoteEvent")
local _xnRawFire=clonefunction(_xnDummy.FireServer)
_G.RawFire=function(name,...)
local r=_get(name)
if not r then return false end
_xnRawFire(r,...)
return true
end
end
task.spawn(function()
while true do
task.wait(10)
if not(_xnSecret and _get("UseItem")) then
_xnSecret=_xnFindSecret()
_xnCache={}
end
end
end)
end

do

local _xchan
local _class
local _lastSweep = 0
local _dirty = true
local SWEEP_GAP = 0.5

local function _classTable()
    if _class then return _class end
    local ok, c = pcall(function()
        return require(game:GetService("ReplicatedStorage")
            :WaitForChild("Packages")
            :WaitForChild("Synchronizer")
            :WaitForChild("Channel"))
    end)
    if ok and type(c) == "table" then _class = c end
    return _class
end

local function _sweep()
    local cls = _classTable()
    if not cls or type(getgc) ~= "function" then
        _G.MonsterSyncDiag = cls and "getgc unavailable" or "Channel class not found"
        return
    end
    _lastSweep = os.clock()
    _dirty = false
    local reg, n = {}, 0
    local gc = getgc(true)
    for i = 1, #gc do
        local v = gc[i]
        if type(v) == "table" and getmetatable(v) == cls then
            local idx = rawget(v, "Index")
            if idx ~= nil then reg[idx] = v; n = n + 1 end
        end
    end
    _xchan = reg
    _G.MonsterSyncDiag = string.format("heap identity - %d channels", n)
end

local function _needsSweep()
    if not _xchan then return true end
    if _dirty then return true end
    local pl = workspace:FindFirstChild("Plots")
    if pl then
        for _, p in ipairs(pl:GetChildren()) do
            if _xchan[p.Name] == nil then return true end
        end
    end
    return false
end

do
    local pl = workspace:FindFirstChild("Plots")
    if pl then
        pl.ChildAdded:Connect(function() _dirty = true end)
        pl.ChildRemoved:Connect(function() _dirty = true end)
    end
end

local function _chans()
    if _needsSweep() and (os.clock() - _lastSweep) > SWEEP_GAP then _sweep() end
    return _xchan
end
_G.__secureChans = _chans

_G.MonsterSyncAll=function()return _chans()end
_G.MonsterSyncGet=function(idx)
local t=_chans()
if not t or idx==nil then return nil end
local ok,cd=pcall(rawget,t,idx)
if ok and type(cd)=="table" then return cd end
local ok2,cd2=pcall(function() return t[idx] end)
if ok2 and type(cd2)=="table" then return cd2 end
return nil
end

_G.sProp=function(ch,key)
if type(ch)~="table" or key==nil then return nil end
local ct=rawget(ch,"CacheTable")
if type(ct)~="table" then
local okC,c2=pcall(function() return ch.CacheTable end)
if okC and type(c2)=="table" then ct=c2 end
end
if type(ct)~="table" then return nil end
local v=rawget(ct,key)
if v~=nil then return v end
local okV,v2=pcall(function() return ct[key] end)
if okV then return v2 end
return nil
end
_G._monsterRawCT=function(plotName)
local c=_G.MonsterSyncGet(plotName)
if not c then return nil end
return rawget(c,"CacheTable")
end
local _AD,_MD,_TD
local function _data()
if _AD then return true end
local ok=pcall(function()
local d=game:GetService("ReplicatedStorage"):WaitForChild("Datas")
_AD=require(d:WaitForChild("Animals"))
_MD=require(d:WaitForChild("Mutations"))
_TD=require(d:WaitForChild("Traits"))
end)
return ok and _AD~=nil
end
_G._monsterGen=function(index,mutation,traits)
if not _data() then return 0 end
local info=_AD[index]
if not info or not info.Generation then return 0 end
local mult=1
if mutation and mutation~="None" and mutation~="" then
local m=_MD[mutation]
if m and m.Modifier then mult=mult+m.Modifier end
end
if type(traits)=="table" then
for _,tr in ipairs(traits)do
local t=_TD[tr]
if t and t.MultiplierModifier then mult=mult+t.MultiplierModifier end
end
end
return info.Generation*mult
end
_G._monsterAnimShim=setmetatable({GetGeneration=function(_,index,mutation,traits)return _G._monsterGen(index,mutation,traits)end},{
__index=function(_,k)
local ok,real=pcall(function()return require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Animals"))end)
if ok and type(real)=="table" then return rawget(real,k) end
return nil
end})
_G.Monster_GetPlotChannel=function(plotName)return _G.MonsterSyncGet(plotName)end
_G.Monster_GetAllPlots=function()return _G.MonsterSyncAll() or {} end
_G.Monster_GetPlotAnimalList=function(plotName)
local ct=_G._monsterRawCT(plotName)
local al=ct and ct.AnimalList
return type(al)=="table" and al or nil
end
end

_G.MonsterSyncAll  = _G.MonsterSyncAll
_G.MonsterSyncGet  = _G.MonsterSyncGet
_G.MonsterRawCT    = _G._monsterRawCT
_G.MonsterGen      = _G._monsterGen
_G.MonsterAnimShim = _G._monsterAnimShim

_G.stealthGet    = function(n) return _G.MonsterSyncGet(n) end
_G.SyncInt       = {_cache={},_data=nil}

task.spawn(function()
    for _ = 1, 150 do
        local t = _G.MonsterSyncAll()
        if type(t) == "table" then
            local hit = false
            for _, v in next, t do
                if type(v) == "table" and type(rawget(v, "CacheTable")) == "table" then
                    hit = true
                    break
                end
            end
            if hit then break end
        end
        task.wait(0.03)
    end
end)

_G.MonsterGetSyncData = _G.MonsterGetSyncData or function(plot)
    local plotName = type(plot) == "string" and plot or (plot and plot.Name)
    if not plotName then return nil end
    local Pkgs = game:GetService("ReplicatedStorage"):FindFirstChild("Packages")
    local Sync = Pkgs and Pkgs:FindFirstChild("Synchronizer")
    if not Sync then return nil end
    local okMod, mod = pcall(require, Sync)
    if not okMod or type(mod) ~= "table" then return nil end

    local okT, data = pcall(function() return _G.MonsterRawCT(plotName) end)
    if okT and type(data) == "table" then return data end

    local okC, ch = pcall(function() return _G.MonsterSyncGet(plotName) end)
    if okC and ch then
        local synth = { __channel = ch }

        pcall(function() local ct = rawget(ch, "CacheTable"); if type(ct)=="table" then synth.AnimalList = ct.AnimalList; synth.Owner = ct.Owner end end)
        return synth
    end
    return nil
end

local Synchronizer, AnimalsData, AnimalsShared, NumberUtils

local function loadModules()
    if Synchronizer then return true end
    local ok = pcall(function()
        local Packages = RS:WaitForChild("Packages", 5)
        local Datas = RS:WaitForChild("Datas", 5)
        local Shared = RS:WaitForChild("Shared", 5)
        local Utils = RS:WaitForChild("Utils", 5)
        Synchronizer = require(Packages:WaitForChild("Synchronizer"))
        AnimalsData = require(Datas:WaitForChild("Animals"))
        AnimalsShared = _G.MonsterAnimShim
        NumberUtils = require(Utils:WaitForChild("NumberUtils"))
    end)
    return ok and Synchronizer ~= nil
end

do
    local function _scanResetRemotes()
        _G.MonsterResetRemoteList = _G.MonsterResetRemoteList or {}
        local roots = { RS, workspace, game:GetService("ReplicatedFirst") }
        for _, root in ipairs(roots) do
            pcall(function()
                for _, d in ipairs(root:GetDescendants()) do
                    if d:IsA("RemoteEvent") and d.Name:sub(1, 3) == "RE/" then
                        if not _G.MonsterResetRemote then _G.MonsterResetRemote = d end
                        _G.MonsterResetRemoteList[d] = true
                    end
                end
            end)
        end
    end
    task.spawn(function()
        for _ = 1, 6 do
            _scanResetRemotes()
            task.wait(1)
        end
    end)
    _G.MonsterScanResetRemotes = _scanResetRemotes
end

local NetModule
local function loadNet() return false end

local function getRemote(method, name)

    return _G.__secureGetRemote(method, name)
end
_G.MonsterGetRemote = getRemote

local GRAPPLE_ARG = 0.8
_G.XenFireGrapple2 = function()
pcall(function()

local _nfx=game:GetService("ReplicatedStorage"):WaitForChild("Packages"):WaitForChild("Net")
local _r=_nfx:GetChildren()[tonumber(_G.XenUseItemIndex) or 6]
if _r and _r:IsA("RemoteEvent") then _r:FireServer(0.8) end
end)
end

local function fireGrapple()
    local char = LP.Character
    if not char then return end
    if not char:FindFirstChild("Grapple Hook") then
        local bp = LP:FindFirstChild("Backpack")
        local tool = bp and bp:FindFirstChild("Grapple Hook")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if tool and hum then pcall(function() hum:EquipTool(tool) end) end
    end
    if not char:FindFirstChild("Grapple Hook") then return end
    return _G.XenFireGrapple2()
end
_G.MonsterFireGrapple = fireGrapple

local TP_FIXED_SPEED = 80
local SKY_CLONE_WAIT = 0.35
local CARPET_NAMES = { "Flying Carpet", "Waverider", "Santa's Sleigh", "Witch's Broom", "Cupid's Wings" }
local function findTool(name)
    local char = LP.Character
    local bp = LP:FindFirstChild("Backpack")
    return (char and char:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))
end
local GRAPPLE_NAMES = { "Grapple Hook", "Grappling Hook", "Grapple", "Hook", "Web Slinger", "Grapple Gun", "GrappleHook" }
local function findGrapple()
    for _, n in ipairs(GRAPPLE_NAMES) do
        local t = findTool(n)
        if t and t:IsA("Tool") then return t, n end
    end
    return nil
end
local function listTools()
    local out, char, bp = {}, LP.Character, LP:FindFirstChild("Backpack")
    if char then for _, t in ipairs(char:GetChildren()) do if t:IsA("Tool") then out[#out + 1] = t.Name end end end
    if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then out[#out + 1] = t.Name end end end
    return table.concat(out, ", ")
end

local _lastCarpetEquipTry = 0
local function equipCarpet()
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return nil end
    for _, n in ipairs(CARPET_NAMES) do
        local t = char:FindFirstChild(n)
        if t and t:IsA("Tool") then return n end
    end
    local now = os.clock()
    if now - _lastCarpetEquipTry < 0.3 then return nil end
    _lastCarpetEquipTry = now
    for _, n in ipairs(CARPET_NAMES) do
        local t = findTool(n)
        if t and t:IsA("Tool") then
            if t.Parent ~= char then pcall(function() hum:EquipTool(t) end) end
            return n
        end
    end
    return nil
end

if _G.MonsterTPDebug == nil then _G.MonsterTPDebug = false end
if _G.MonsterWallHug == nil then _G.MonsterWallHug = false end
local function setCarpetTool(name)
    if type(name) ~= "string" or name == "" then return end
    _G.MonsterCarpetTool = name
    for i = #CARPET_NAMES, 1, -1 do
        if CARPET_NAMES[i] == name then table.remove(CARPET_NAMES, i) end
    end
    table.insert(CARPET_NAMES, 1, name)
end
_G.MonsterSetCarpetTool = setCarpetTool
if type(_G.MonsterCarpetTool) == "string" and _G.MonsterCarpetTool ~= "" then
    setCarpetTool(_G.MonsterCarpetTool)
end
local _carpetEngaging = false
local function carpetEngage(force)
    if not force then
        local c = LP.Character
        if c then
            for _, n in ipairs(CARPET_NAMES) do
                local t = c:FindFirstChild(n)
                if t and t:IsA("Tool") then
                    _G.TPEngage = "carpet=" .. tostring(n)
                    return n
                end
            end
        end
    end
    if _carpetEngaging then
        local _tw = os.clock()
        repeat RunService.Heartbeat:Wait() until (not _carpetEngaging) or os.clock() - _tw > 6
        local c = LP.Character
        if c then
            for _, n in ipairs(CARPET_NAMES) do
                local t = c:FindFirstChild(n)
                if t and t:IsA("Tool") then return n end
            end
        end
    end
    _carpetEngaging = true
    local _t0 = os.clock()
    while not findTool("Grapple Hook") and os.clock() - _t0 < 5 do
        RunService.Heartbeat:Wait()
    end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hum then _carpetEngaging = false; return nil end
    if not char:FindFirstChild("Grapple Hook") then
        local g = findTool("Grapple Hook")
        if g then pcall(function() hum:EquipTool(g) end) end
    end
    task.wait(0.01)
    if LP.Character and LP.Character:FindFirstChild("Grapple Hook") then
        for _ = 1, 3 do
            _G.XenFireGrapple2()
            task.wait(0.05)
        end
    end
    task.wait(0.05)
    local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if h then pcall(function() h:UnequipTools() end) end
    task.wait(0.05)
    local cn
    local _tc = os.clock()
    repeat
        cn = equipCarpet()
        local c = LP.Character
        if cn and c and c:FindFirstChild(cn) then break end
        RunService.Heartbeat:Wait()
    until os.clock() - _tc > 1
    _G.TPEngage = "carpet=" .. tostring(cn)
    _carpetEngaging = false
    return cn
end

local PET_PRIORITY_TIERS = {
    [1] = { pets = {"Headless Horseman"}, threshold = 0 },
    [2] = { pets = {"Signore Carapace"}, threshold = 0 },
    [3] = { pets = {"John Pork"}, threshold = 0 },
    [4] = { pets = {"Strawberry Elephant"}, threshold = 0 },
    [5] = { pets = {"Arcadragon"}, threshold = 5e9 },
    [6] = { pets = {"Elefanto Frigo"}, threshold = 10e9 },
    [7] = { pets = {"Meowl"}, threshold = 5e9 },
    [8] = { pets = {"Skibidi Toilet"}, threshold = 5e9 },
    [9] = { pets = {"Love Love Bear"}, threshold = 0 },
    [10] = { pets = {"Antonio"}, threshold = 0 },
    [11] = { pets = {"Pancake and Syrup"}, threshold = 0 },
    [12] = { pets = {"Griffin"}, threshold = 0 },
    [13] = { pets = {"Globa Steppa","La Supreme Combinasion","Fishino Clownino","Dragon Gingerini","Tirilikalika Tirilikalako"}, threshold = 5e9 },
    [14] = { pets = {"Ginger Gerat","Pet"}, threshold = 10e9 },
    [15] = { pets = {"Hydra Bunny","Digi Narwhal","Kalika Bros"}, threshold = 3e9 },
    [16] = { pets = {"Hydra Dragon Cannelloni","Dragon Cannelloni","Bunny and Eggy"}, threshold = 3e9 },
    [17] = { pets = {"Ketupat Bros","Rosey and Teddy","La Casa Boo","Fragola la la"}, threshold = 3e9 },
    [18] = { pets = {"Fragola La La La","Cerberus","Guest 666","Los Hackers"}, threshold = 1e9 },
    [19] = { pets = {"Garama and Madunung","Spooky and Pumpky","Reinito Sleighito","Burguro And Fryuro","Cooki and Milki","Fragrama and Chocrama","La Food Combinasion","Los Amigos","Foxini Lanternini","Capitano Moby","Fortunu and Cashuru","Los Sekolahs","Celestial Pegasus"}, threshold = 750e6 },
    [20] = { pets = {"La Secret Combinasion","Sammyni Fattini","Cloverat Clapat","Popcuru and Fizzuru"}, threshold = 1e9 },
}

local TIER_LOOKUP = {}
for tier, data in pairs(PET_PRIORITY_TIERS) do
    for _, name in ipairs(data.pets) do TIER_LOOKUP[name] = tier end
end

local LOCKED_TIERS = { [1]=true, [2]=true, [3]=true, [4]=true }

local DIRECT_THRESHOLDS = {
    [3] = { [4] = 10e9 },
    [4] = {},
    [5] = { [6] = math.huge },
    [6] = { [9] = math.huge, [10] = math.huge, [12] = 15e9 },
    [10] = { [12] = 20e9 },
    [11] = { [12] = 10e9 },
}

local MUTATION_PRIORITY = {
    ["Galaxy"]=1,["Candy"]=1,["Yin Yang"]=1,["YinYang"]=1,["Divine"]=1,
    ["Cursed"]=1,["Lava"]=1,["Radioactive"]=1,["Cyber"]=1,["Rainbow"]=1,["Bloodrot"]=2,
}

local MUTATED_BEATS_GRIFFIN = {
    ["Fishino Clownino"]=true,["Globa Steppa"]=true,
    ["La Supreme Combinasion"]=true,["Tirilikalika Tirilikalako"]=true,
}

local function getMutPrio(m)
    if not m or m == "" or m == "None" then return 0 end
    if MUTATION_PRIORITY[m] then return MUTATION_PRIORITY[m] end
    local n = tostring(m):lower():gsub("[%s%-_]","")
    if n == "bloodrot" then return 2 end
    if n == "yinyang" or n == "galaxy" or n == "candy" or n == "divine"
        or n == "cursed" or n == "lava" or n == "radioactive" or n == "cyber"
        or n == "rainbow" then return 1 end
    return 0
end

local function getCumThreshold(hi, lo)
    if DIRECT_THRESHOLDS[hi] and DIRECT_THRESHOLDS[hi][lo] then return DIRECT_THRESHOLDS[hi][lo] end
    if LOCKED_TIERS[hi] then return math.huge end
    local total = 0
    for t = hi + 1, lo do
        local td = PET_PRIORITY_TIERS[t]
        if td and td.threshold > 0 then total = total + td.threshold end
    end
    return total
end

local function _normName(s)
    return tostring(s):lower():gsub("[%s%-_'%.]", "")
end

local _priCacheVer, _priCache = -1, {}
local function _priLookup()
    local ver = _G.MonsterPriVersion or 0
    if _priCacheVer ~= ver then
        table.clear(_priCache)
        local plist = _G.SHARED_PRIORITY_ITEMS
        if type(plist) == "table" then

            for i = #plist, 1, -1 do _priCache[_normName(plist[i])] = i end
        end
        _priCacheVer = ver
    end
    return _priCache
end
_G.MonsterPriLookup = _priLookup
local function _priIndexOf(name)
    if not name then return nil end
    return _priLookup()[_normName(name)]
end

local _mutCacheVer, _mutCache = -1, {}
local function _mutLookup()
    local ver = _G.MonsterMutVersion or 0
    if _mutCacheVer ~= ver then
        table.clear(_mutCache)
        local mlist = _G.SHARED_MUTATION_ITEMS
        if type(mlist) == "table" then
            for i = #mlist, 1, -1 do _mutCache[_normName(mlist[i])] = i end
        end
        _mutCacheVer = ver
    end
    return _mutCache
end
_G.MonsterMutLookup = _mutLookup

local function _mutRank(mut)
    local lk = _mutLookup()
    local normalRank = lk[_normName("Normal")] or math.huge
    if not mut or mut == "" or mut == "None" then return normalRank end
    return lk[_normName(mut)] or normalRank
end
_G.MonsterMutRank = _mutRank

local function petOutranks(aName, bName, aMut, bMut, aMPS, bMPS)
    local iA = _priIndexOf(aName)
    local iB = _priIndexOf(bName)
    if iA ~= nil and iB ~= nil then return iA < iB end
    if (iA ~= nil) ~= (iB ~= nil) then return iA ~= nil end
    return (aMPS or 0) > (bMPS or 0)
end

local function getPlotChannel(plotName)
    local channel
    pcall(function() channel = _G.MonsterSyncGet(plotName) end)
    return channel
end

local function channelGet(channel, key)
    if not channel then return nil end
    local v
    pcall(function() local ct = rawget(channel, "CacheTable"); if type(ct) == "table" then v = ct[key] end end)
    return v
end

local function resolveOwner(owner)
    if owner == nil then return nil end
    local plr
    pcall(function()
        if typeof(owner) == "Instance" then
            plr = owner:IsA("Player") and owner or Players:FindFirstChild(owner.Name)
        elseif type(owner) == "number" then
            plr = Players:GetPlayerByUserId(owner)
        elseif type(owner) == "string" then
            if tonumber(owner) then plr = Players:GetPlayerByUserId(tonumber(owner)) end
            if not plr then
                for _, p in ipairs(Players:GetPlayers()) do
                    if p.Name:lower() == owner:lower() or p.DisplayName:lower() == owner:lower() then
                        plr = p; break
                    end
                end
            end
        elseif type(owner) == "table" then
            if owner.UserId then plr = Players:GetPlayerByUserId(owner.UserId) end
            if not plr and owner.Name then plr = Players:FindFirstChild(tostring(owner.Name)) end
        end
    end)
    return plr
end

local function isMyPlot(channel)
    if not channel then return false end
    local owner = channelGet(channel, "Owner")
    if not owner then return false end
    local plr = resolveOwner(owner)
    if plr then return plr.UserId == LP.UserId end
    if type(owner) == "string" then
        local o = owner:lower()
        return o == LP.Name:lower() or o == LP.DisplayName:lower()
    end
    return false
end

local function ownerInGame(channel)
    if not channel then return false end
    local owner = channelGet(channel, "Owner")
    if not owner then return false end
    if resolveOwner(owner) then return true end

    if typeof(owner) == "Instance" or type(owner) == "number"
       or (type(owner) == "table" and (owner.UserId or owner.Name)) then
        return false
    end
    return true
end

local function getPetPosition(plot, slot)

    _G.__PetPosCache = _G.__PetPosCache or {}
    local _cache = _G.__PetPosCache
    local _key = plot.Name .. "|" .. tostring(slot)
    local _hit = _cache[_key]
    local _now = os.clock()
    if _hit and _now < _hit.exp then return _hit.pos end
    local function compute()
        local podiums = plot:FindFirstChild("AnimalPodiums")
        if not podiums then return nil end
        local podium = podiums:FindFirstChild(tostring(slot))
        if not podium then return nil end
        for _, desc in ipairs(podium:GetDescendants()) do
            if desc:IsA("Model") and desc.Name ~= "Claim" and desc.Name ~= "Base" and desc.Name ~= "Decorations" then
                local hasMesh = false
                for _, c in ipairs(desc:GetDescendants()) do
                    if c:IsA("MeshPart") then hasMesh = true; break end
                end
                if hasMesh then
                    local ok, cf = pcall(function() return desc:GetBoundingBox() end)
                    if ok then return cf.Position end
                end
            end
        end
        local ok, cf = pcall(function() return podium:GetPivot() end)
        if ok then return cf.Position end
        return podium.Position
    end
    local _pos = compute()
    if _pos then _cache[_key] = { pos = _pos, exp = _now + 12 + math.random() * 8 } end
    return _pos
end

local function scanAllPets()
    local pets = {}
    if not loadModules() then return pets end

    local Plots = workspace:FindFirstChild("Plots")
    if not Plots then return pets end

    for _, plot in ipairs(Plots:GetChildren()) do
        local channel = getPlotChannel(plot.Name)
        if not channel then continue end
        if isMyPlot(channel) then continue end
        if not ownerInGame(channel) then continue end

        local animalList = channelGet(channel, "AnimalList")
        if not animalList then continue end

        for slot, animalData in pairs(animalList) do
            if type(animalData) ~= "table" then continue end
            local animalName = animalData.Index
            if not animalName then continue end
            local animalInfo = AnimalsData and AnimalsData[animalName]
            if not animalInfo then continue end
            if _MonsterIsFusing(animalData) then continue end

            local mutation = animalData.Mutation or "None"
            local genValue = 0
            pcall(function()
                genValue = AnimalsShared:GetGeneration(animalName, animalData.Mutation, animalData.Traits, nil)
            end)

            local displayName = (animalInfo and animalInfo.DisplayName) or animalName

            local pos = getPetPosition(plot, slot)

            if pos then
                table.insert(pets, {
                    name = displayName,
                    index = animalName,
                    mps = genValue,
                    mutation = mutation,
                    position = pos,
                    plot = plot.Name,
                    slot = tostring(slot),
                })
            end
        end
    end

    local _priLk = _priLookup()
    local anyPri = false
    for _, p in ipairs(pets) do
        p._pri = _priLk[_normName(p.name)] or (p.index and _priLk[_normName(p.index)]) or nil
        p._mut = _mutRank(p.mutation)
        if p._pri ~= nil then anyPri = true end
    end

    local mode = _G.MonsterStealMode

    if mode == "highest" or not anyPri then
        table.sort(pets, function(a, b) return (a.mps or 0) > (b.mps or 0) end)
        return pets
    end

    table.sort(pets, function(a, b)
        local ia, ib = a._pri, b._pri

        if (ia ~= nil) ~= (ib ~= nil) then return ia ~= nil end
        if ia and ib and ia ~= ib then return ia < ib end

        local ma, mb = a._mut or math.huge, b._mut or math.huge
        if ma ~= mb then return ma < mb end

        return (a.mps or 0) > (b.mps or 0)
    end)

    return pets
end

local function scanForTP()
    if _G.MonsterScanTiered then
        local ok, pets = pcall(_G.MonsterScanTiered)
        if ok and type(pets) == "table" then return pets end
    end
    return scanAllPets()
end

local function _petUid(p)
    if not p then return nil end
    return tostring(p.plot) .. "_" .. tostring(p.slot)
end
local function _pickPetOnFoot(pets, myPos)
    if not pets or #pets == 0 then return nil end
    local best
    if _G.MonsterStealMode == "nearest" and myPos then
        local bestD = math.huge
        for _, p in ipairs(pets) do
            if not p.conveyor and p.position then
                local d = (p.position - myPos).Magnitude
                if d < bestD then bestD = d; best = p end
            end
        end
    else
        for _, p in ipairs(pets) do
            if not p.conveyor then best = p; break end
        end
    end
    return best or pets[1]
end
local function _findTPSyncedPet(pets)
    local uid = _G.MonsterStealTargetUID
    if type(uid) ~= "string" or uid == "" then return nil end
    for _, p in ipairs(pets) do
        if _petUid(p) == uid then return p end
    end
    return nil
end
local function _clearTPSync()
    _G.MonsterTPSyncActive = false
    _G.MonsterStealTargetUID = nil
    _G.MonsterStealTarget = nil
end
local function _armTPSync(pet)
    if not pet then return end
    _G.MonsterStealTargetUID = _petUid(pet)
    _G.MonsterStealTarget = pet
    _G.MonsterTPSyncActive = true
    local gen = (_G._MonsterTPSyncGen or 0) + 1
    _G._MonsterTPSyncGen = gen
    task.delay(12, function()
        if _G._MonsterTPSyncGen == gen then _clearTPSync() end
    end)
end
_G.MonsterClearTPSync = _clearTPSync

local function _findStealTarget(pets)
    if not _G.MonsterTPSyncActive then return nil end
    return _findTPSyncedPet(pets)
end
local function _publishStealTarget(pet)
    if not pet then return end
    _G.MonsterStealTargetUID = _petUid(pet)
    _G.MonsterStealTarget = pet
end

local UPPER = {
    B = {{coord=Vector3.new(-487.921448,16.850713,-75.768013),facing="NORTH"},{coord=Vector3.new(-332.379730,16.850722,-75.762100),facing="NORTH"},{coord=Vector3.new(-487.134918,16.850713,-18.094154),facing="SOUTH"},{coord=Vector3.new(-316.300171,16.850713,-17.845898),facing="SOUTH"}},
    C = {{coord=Vector3.new(-330.765381,16.850713,31.424425),facing="NORTH"},{coord=Vector3.new(-502.989349,16.850713,31.172430),facing="NORTH"},{coord=Vector3.new(-489.077087,16.850713,89.010147),facing="SOUTH"},{coord=Vector3.new(-330.908936,16.850713,88.930145),facing="SOUTH"}},
    D = {{coord=Vector3.new(-331.264893,16.850713,138.209167),facing="NORTH"},{coord=Vector3.new(-487.935181,16.850713,138.026321),facing="NORTH"},{coord=Vector3.new(-487.774933,16.850713,195.882538),facing="SOUTH"},{coord=Vector3.new(-330.799133,16.850575,196.022354),facing="SOUTH"}},
}
local LOWER = {
    B = {{coord=Vector3.new(-335.725586,-3.048217,-74.984589),facing="NORTH"},{coord=Vector3.new(-503.214233,-3.048217,-75.043137),facing="NORTH"},{coord=Vector3.new(-483.619385,-3.718430,-18.844337),facing="SOUTH"},{coord=Vector3.new(-316.147095,-3.048218,-18.818844),facing="SOUTH"}},
    C = {{coord=Vector3.new(-335.985413,-3.048218,32.051426),facing="NORTH"},{coord=Vector3.new(-503.277008,-3.048217,31.956175),facing="NORTH"},{coord=Vector3.new(-483.749390,-3.048218,88.147003),facing="SOUTH"},{coord=Vector3.new(-315.793823,-3.048217,88.163979),facing="SOUTH"}},
    D = {{coord=Vector3.new(-335.476654,-3.048218,139.001083),facing="NORTH"},{coord=Vector3.new(-503.710083,-3.048218,138.989883),facing="NORTH"},{coord=Vector3.new(-315.654938,-3.048218,195.302444),facing="SOUTH"},{coord=Vector3.new(-483.859253,-3.048218,195.269043),facing="SOUTH"}},
}
local UPPER_Y_THRESHOLD = 7
local TALL_PETS = { ["La Secret Combinasion"]=true, ["La Jolly Grande"]=true }
local TALL_OFFSET = 3

local BASES_LOW = {
    [1] = Vector3.new(-476.52, -2, 220.94090270996094),
    [2] = Vector3.new(-476.52, -2, 113.77315521240234),
    [3] = Vector3.new(-476.52, -2, 6.178487777709961),
    [4] = Vector3.new(-476.52, -2, -101.07275390625),
    [5] = Vector3.new(-342.66, -2, 221.44737243652344),
    [6] = Vector3.new(-342.66, -2, 113.41409301757812),
    [7] = Vector3.new(-342.66, -2, 6.249461650848389),
    [8] = Vector3.new(-342.66, -2, -99.73458862304688),
}
local BASES_HIGH = {
    [1] = Vector3.new(-479.51, 18, 220.94090270996094),
    [2] = Vector3.new(-479.51, 18, 113.77315521240234),
    [3] = Vector3.new(-479.51, 18, 6.178487777709961),
    [4] = Vector3.new(-479.51, 18, -101.07275390625),
    [5] = Vector3.new(-339.48, 18, 221.44737243652344),
    [6] = Vector3.new(-339.48, 18, 113.41409301757812),
    [7] = Vector3.new(-339.48, 18, 6.249461650848389),
    [8] = Vector3.new(-339.48, 18, -99.73458862304688),
}
local FRONT_Y_LOW   = -3.048217
local FRONT_Y_HIGH  = 16.850713
local COLUMN_SPLIT_X = -410
local FRONT_Z_CLAMP  = 18
local SIDE_NEAR_Z    = 45

local function getClosestBaseIdx(pos)
    local closest, dist = 1, math.huge
    for i = 1, 8 do
        local b = BASES_LOW[i]
        local d = (pos.X - b.X)^2 + (pos.Z - b.Z)^2
        if d < dist then dist = d; closest = i end
    end
    return closest
end

local function buildFrontCandidate(idx, isUpper, playerZ)
    local base = isUpper and BASES_HIGH[idx] or BASES_LOW[idx]
    local frontY = isUpper and FRONT_Y_HIGH or FRONT_Y_LOW
    local frontZ = math.clamp(playerZ - base.Z, -FRONT_Z_CLAMP, FRONT_Z_CLAMP) + base.Z
    local coord = Vector3.new(base.X, frontY, frontZ)
    local faceDir = (idx <= 4) and Vector3.new(-1, 0, 0) or Vector3.new(1, 0, 0)
    return coord, faceDir
end

local function plotSides(coordTable, idx)
    local base = BASES_LOW[idx]
    local isWest = idx <= 4
    local out = {}
    for _, coords in pairs(coordTable) do
        for _, data in ipairs(coords) do
            if ((data.coord.X < COLUMN_SPLIT_X) == isWest)
               and math.abs(data.coord.Z - base.Z) < SIDE_NEAR_Z then
                out[#out + 1] = data
            end
        end
    end
    return out
end

local function _floor1LaserSolid(plotName)
    local solid = false
    pcall(function()
        local Plots = workspace:FindFirstChild("Plots")
        local plot = Plots and Plots:FindFirstChild(plotName)
        if not plot then return end
        for _, d in ipairs(plot:GetDescendants()) do
            if d:IsA("BasePart") and (d.Name == "LaserHitbox" or d.Name == "Laser")
                and d.CanCollide and d.Position.Y <= 9 then
                solid = true
                break
            end
        end
    end)
    return solid
end

local function isPlotUnlocked(plotName)
    local ok, res = pcall(function()
        local channel = getPlotChannel(plotName)
        if not channel then return false end
        if channelGet(channel, "BlockEndTimeFirstFloor") ~= nil then return false end
        return not _floor1LaserSolid(plotName)
    end)
    return ok and (res == true)
end

local function findClosest(petPos, coordTable)
    local best, bestKey, bestDist = nil, nil, math.huge
    for skyKey, coords in pairs(coordTable) do
        for _, data in ipairs(coords) do
            local c = data.coord
            local d = math.sqrt((petPos.X - c.X)^2 + (petPos.Z - c.Z)^2)
            if d < bestDist then bestDist = d; best = data; bestKey = skyKey end
        end
    end
    return best, bestKey
end

local _vizGen, clearViz, vizPath
do
local _vizParts = {}
_vizGen = 0
local _vizFolder, _vizAnchor
local function _vizEnsure()
    if _vizFolder and _vizFolder.Parent then return end
    _vizFolder = Instance.new("Folder")
    _vizFolder.Name = "MonsterPathViz"
    _vizFolder.Parent = workspace
    _vizAnchor = Instance.new("Part")
    _vizAnchor.Name = "Anchor"
    _vizAnchor.Anchored = true; _vizAnchor.CanCollide = false; _vizAnchor.CanQuery = false
    _vizAnchor.CanTouch = false; _vizAnchor.Transparency = 1; _vizAnchor.Size = Vector3.one
    _vizAnchor.CFrame = CFrame.new()
    _vizAnchor.Parent = _vizFolder
end
clearViz = function()
    if _vizFolder then pcall(function() _vizFolder:Destroy() end) end
    _vizFolder, _vizAnchor = nil, nil
    table.clear(_vizParts)
end
local function _ghost(cf, size, color, op)
    _vizEnsure()
    local a = Instance.new("BoxHandleAdornment")
    a.Adornee = _vizAnchor
    a.AlwaysOnTop = true
    a.ZIndex = 0
    pcall(function() a.Shading = Enum.AdornShading.XRayShaded end)
    a.Color3 = color
    a.Transparency = 1 - op
    a.Size = size
    a.CFrame = cf
    a.Parent = _vizAnchor
end
local function _neon(cf, size, color, ball)
    _vizEnsure()
    local p = Instance.new("Part")
    p.Anchored = true; p.CanCollide = false; p.CanQuery = false; p.CanTouch = false; p.CastShadow = false
    p.Material = Enum.Material.Neon; p.Color = color
    if ball then p.Shape = Enum.PartType.Ball end
    p.Size = size; p.CFrame = cf; p.Parent = _vizFolder
end

local function vizLine(a, b, color)
    local d = b - a
    if d.Magnitude < 0.05 then return end
    _neon(CFrame.lookAt((a + b) * 0.5, b), Vector3.new(0.35, 0.35, d.Magnitude), color, false)
end
local function vizDot(pos, color, sz)
    _neon(CFrame.new(pos), Vector3.new(sz, sz, sz), color, true)
end
vizPath = function(fromPos, waypoints)

    if _G.MonsterShowPath ~= true then return end
    if #waypoints == 0 then return end

    local YELLOW = Color3.fromRGB(255, 220, 70)
    local CYAN   = Color3.fromRGB(90, 255, 235)
    vizDot(fromPos, YELLOW, 2.4)
    local prev, n = fromPos, #waypoints
    for i, wp in ipairs(waypoints) do
        vizLine(prev, wp, CYAN)

        if i < n and (wp - prev).Magnitude > 12 then
            vizDot(wp, YELLOW, 1.4)
        end
        prev = wp
    end
    vizDot(waypoints[n], YELLOW, 2.6)
end
end

local SPEED = 125
local ARRIVE = 3
local _STRIP_OK = (type(getconnections) == "function")
local function _climbCap()
    local v = math.clamp(tonumber(_G.MonsterClimb) or _G.MonsterCfg.climbSpeed, 100, 250)
    if not _STRIP_OK then v = 55 end
    return v
end

local function vZero(hrp)
    if hrp then hrp.AssemblyLinearVelocity = Vector3.zero; hrp.AssemblyAngularVelocity = Vector3.zero end
end

-- rotate in place smoothly instead of snapping the CFrame
-- rotate in place smoothly instead of snapping the CFrame
do
    function _G.MonsterSmoothAlign(hrp, dir, dur)
        if not hrp or not hrp.Parent or not dir then return end
        if dir.Magnitude < 0.05 then return end
        dir = dir.Unit
        dur = dur or 0.14
        local t0 = os.clock()
        while hrp.Parent and os.clock() - t0 < dur do
            hrp.CFrame = hrp.CFrame:Lerp(CFrame.lookAt(hrp.Position, hrp.Position + dir), 0.45)
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
            RunService.Heartbeat:Wait()
        end
        if hrp.Parent then
            pcall(function() hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + dir) end)
        end
    end
end


local function velMoveThrough(hrp, waypoints, speedOverride, allowJump, quickStart)
    if not hrp or not hrp.Parent or #waypoints == 0 then return end
    local _runSpeed = TP_FIXED_SPEED
    vizPath(hrp.Position, waypoints)
    local wpIdx = 1
    local done = false
    local conn
    local function finish()
        if done then return end
        done = true
        if conn then conn:Disconnect() end
        if not hrp or not hrp.Parent then return end
        local last = waypoints[#waypoints]
        -- glide the last few studs in, no hard snap
        task.spawn(function()
            local t0 = os.clock()
            while hrp and hrp.Parent and os.clock() - t0 < 0.6 do
                local d = last - hrp.Position
                local m = d.Magnitude
                if m < 1.2 then break end
                hrp.AssemblyLinearVelocity = d.Unit * math.clamp(m * 6, 4, TP_FIXED_SPEED)
                hrp.AssemblyAngularVelocity = Vector3.zero
                RunService.Heartbeat:Wait()
            end
            if hrp and hrp.Parent then
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
            end
        end)
    end
    local lastDist, stall = math.huge, 0

    local _stStart = os.clock()

    local _ = quickStart

    conn = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
        if not hrp or not hrp.Parent or done then
            if conn then conn:Disconnect() end
            return
        end
        if _G.MonsterTPStop then finish() return end
        equipCarpet()
        local target = waypoints[wpIdx]
        local diff = target - hrp.Position
        local mag = diff.Magnitude
        local _spd = _runSpeed
        do
            local el = os.clock() - _stStart
            local cyc = math.floor(el / 0.5)
            if (el - cyc * 0.5) < 0.15 then
                _spd = math.max(20, _runSpeed * 0.85)
            end
        end

        if wpIdx < #waypoints and mag < 26 then
            local nxt = waypoints[wpIdx + 1]
            local b = nxt - target
            if mag > 0.1 and b.Magnitude > 0.1 and diff.Unit:Dot(b.Unit) < 0.9 then
                _spd = _spd * 0.7
            end
        end
        local _arr = math.max(ARRIVE, _spd / 60 * 1.25)
        if mag < _arr then
            wpIdx = wpIdx + 1
            if wpIdx > #waypoints then finish() return end
            lastDist, stall = math.huge, 0
            target = waypoints[wpIdx]
            diff = target - hrp.Position
            mag = diff.Magnitude
        end

        if mag > lastDist - 0.05 then stall = stall + 1 else stall = 0 end
        lastDist = mag
        if stall >= 18 then
            if _G.MonsterTPDebug then
                warn(string.format("[MonsterTP] STALL snap -> wp %d/%d, %.0f studs left (no progress 18f)", wpIdx, #waypoints, mag))
            end
            finish() return
        end
        if mag >= 0.1 then
            local dir = diff.Unit
            if (allowJump or diff.Y > 10) and diff.Y > 5 and wpIdx < #waypoints then
                local hum = hrp.Parent and hrp.Parent:FindFirstChildOfClass("Humanoid")
                if hum then
                    local st = hum:GetState()
                    if st ~= Enum.HumanoidStateType.Jumping and st ~= Enum.HumanoidStateType.Freefall then
                        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
                        pcall(function() hum.Jump = true end)
                    end
                end
            end
            local _sp = _spd
            local _mc = _climbCap()
            if dir.Y > 0 and dir.Y * _sp > _mc then
                _sp = _mc / dir.Y
            end
            if mag < 14 then _sp = math.max(6, _sp * (mag / 14)) end
            local desired = Vector3.new(dir.X * _sp, dir.Y * _sp, dir.Z * _sp)
            if mag > 18 and math.abs(dir.Y) < 0.6 then
                desired = desired + Vector3.new(0, math.min(7, mag * 0.04), 0)
            end
            hrp.AssemblyLinearVelocity = hrp.AssemblyLinearVelocity:Lerp(desired, 0.35)
        end
    end))
    local totalDist = 0
    local prev = hrp.Position
    for _, wp in ipairs(waypoints) do
        totalDist = totalDist + (prev - wp).Magnitude
        prev = wp
    end
    local timeout = totalDist / math.min(SPEED, _runSpeed) + 2
    local elapsed = 0
    while not done and elapsed < timeout do
        task.wait(0.05)
        elapsed = elapsed + 0.05
    end
    if not done and _G.MonsterTPDebug then
        local rem = (hrp and hrp.Parent) and (waypoints[#waypoints] - hrp.Position).Magnitude or -1
        warn(string.format("[MonsterTP] TIMEOUT snap after %.1fs (budget %.1fs), %.0f studs left -- flight never reached target", elapsed, timeout, rem))
    end
    finish()
end

local _OTHER_CLONES = {}
do
    local _MY_CLONE = tostring(LP.UserId) .. "_Clone"
    local _seen = {}
    local function _isOtherClone(n)
        return type(n) == "string" and n ~= _MY_CLONE and n:match("^%d+_Clone$") ~= nil
    end
    local function _neutralize(inst)
        if not inst or _seen[inst] then return end
        _seen[inst] = true
        _OTHER_CLONES[#_OTHER_CLONES + 1] = inst
        local function declaw(d)
            if d:IsA("BasePart") and d.CanCollide then pcall(function() d.CanCollide = false end) end
        end
        for _, d in ipairs(inst:GetDescendants()) do declaw(d) end
        inst.DescendantAdded:Connect(declaw)
        inst.Destroying:Connect(function()
            _seen[inst] = nil
            for i = #_OTHER_CLONES, 1, -1 do
                if _OTHER_CLONES[i] == inst then table.remove(_OTHER_CLONES, i); break end
            end
        end)
    end
    local function _scan(inst)
        if _isOtherClone(inst.Name) then _neutralize(inst) end
    end
    for _, c in ipairs(workspace:GetChildren()) do _scan(c) end
    workspace.ChildAdded:Connect(function(c)
        _scan(c)
        task.defer(function() if c and c.Parent == workspace then _scan(c) end end)
    end)
end

do
    local _pSeen = setmetatable({}, { __mode = "k" })
    local function _declaw(d)
        if d:IsA("BasePart") and d.CanCollide then pcall(function() d.CanCollide = false end) end
    end
    local function _declawChar(char)
        if not char then return end
        for _, d in ipairs(char:GetDescendants()) do _declaw(d) end
        if not _pSeen[char] then
            _pSeen[char] = true
            char.DescendantAdded:Connect(_declaw)
        end
    end
    local function _hookPlayer(pl)
        if pl == LP then return end
        if pl.Character then _declawChar(pl.Character) end
        pl.CharacterAdded:Connect(function(c) task.wait(0.15); _declawChar(c) end)
    end
    for _, pl in ipairs(Players:GetPlayers()) do _hookPlayer(pl) end
    Players.PlayerAdded:Connect(_hookPlayer)

    task.spawn(function()
        while true do
            task.wait(5)
            for _, pl in ipairs(Players:GetPlayers()) do
                if pl ~= LP and pl.Character then
                    for _, d in ipairs(pl.Character:GetDescendants()) do _declaw(d) end
                end
            end
        end
    end)
end

local computeRoute, _len
do
local _DIRS = { Vector3.new(1,0,0), Vector3.new(-1,0,0), Vector3.new(0,0,1), Vector3.new(0,0,-1) }
local _STRUCT = { ["structure base home"] = true, ["Wall"] = true, ["Floor"] = true, ["Roof"] = true }
local _SKIP_NAME = { ["DeliveryHitbox"]=true, ["StealHitbox"]=true, ["LaserHitbox"]=true,
    ["AnimalTarget"]=true, ["Multiplier"]=true, ["Laser"]=true, ["Hitbox"]=true,
    ["Spawn"]=true, ["MainRoot"]=true, ["SecondFloor"]=true, ["ThirdFloor"]=true, ["Slope"]=true }
local function _blocks(inst)
    if not inst then return false end
    if _SKIP_NAME[inst.Name] then return false end
    if inst.CanCollide then return true end
    if _STRUCT[inst.Name] then return true end
    local s = inst.Size
    if s and math.max(s.X * s.Y, s.X * s.Z, s.Y * s.Z) > 150 then return true end
    return false
end
local function _blocksWide(inst)
    if not inst then return false end
    if _SKIP_NAME[inst.Name] then return false end
    if inst.CanCollide then return true end
    if _STRUCT[inst.Name] then return true end
    local s = inst.Size
    if s and math.max(s.X * s.Y, s.X * s.Z, s.Y * s.Z) > 30 then return true end
    return false
end
local function _block(origin, target, blockFn)
    blockFn = blockFn or _blocks
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.IgnoreWater = true
    local skip = {}
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl.Character then skip[#skip + 1] = pl.Character end
    end
    for _, cl in ipairs(_OTHER_CLONES) do skip[#skip + 1] = cl end
    local o = origin
    for _ = 1, 16 do
        rp.FilterDescendantsInstances = skip
        local d = target - o
        if d.Magnitude < 0.05 then return nil end
        local res = workspace:Raycast(o, d, rp)
        if not res then return nil end
        if blockFn(res.Instance) then return res end
        skip[#skip + 1] = res.Instance
        o = res.Position + d.Unit * 0.3
    end
    return nil
end
local function _clear(a, b) return _block(a, b) == nil end
local function _clearDist(origin, dir, maxD)
    local res = _block(origin, origin + dir.Unit * maxD)
    if not res then return maxD end
    return (res.Position - origin).Magnitude
end
function _len(pts)
    local s, prev = 0, pts[1]
    for k = 2, #pts do s = s + (pts[k] - prev).Magnitude; prev = pts[k] end
    return s
end
local function _pull(pts)
    if #pts <= 2 then return pts end
    local out = { pts[1] }
    local i = 1
    while i < #pts do
        local j = #pts
        while j > i + 1 and not _clear(out[#out], pts[j]) do j = j - 1 end
        out[#out + 1] = pts[j]
        i = j
    end
    return out
end
local function _stages(toPos)
    local st = {}
    for _, dr in ipairs(_DIRS) do
        local cd = _clearDist(toPos, dr, 46)
        if cd >= 12 then st[#st + 1] = toPos + dr * math.min(cd - 5, 38) end
    end
    return st
end
local function _routeClear(pts)
    for i = 1, #pts - 1 do
        if not _clear(pts[i], pts[i + 1]) then return false end
    end
    return true
end
local function _peakY(pts)
    local m = -math.huge
    for _, p in ipairs(pts) do if p.Y > m then m = p.Y end end
    return m
end
local function _starts(fromPos)
    local pts = { fromPos }
    if _block(fromPos, fromPos + Vector3.new(0, 40, 0)) then
        for _, dr in ipairs(_DIRS) do
            local cd = _clearDist(fromPos, dr, 40)
            if cd >= 12 then pts[#pts + 1] = fromPos + dr * math.min(cd - 5, 34) end
        end
    end
    return pts
end

local function _candidates(sp, stage, toPos)
    local list = {}
    local function add(mid)
        if mid then list[#list + 1] = { sp, mid, stage, toPos }
        else list[#list + 1] = { sp, stage, toPos } end
    end
    add(nil)
    add(Vector3.new(stage.X, sp.Y, stage.Z))
    add(Vector3.new(sp.X, stage.Y, sp.Z))
    local dir = Vector3.new(stage.X - sp.X, 0, stage.Z - sp.Z)
    if dir.Magnitude > 0.1 then
        dir = dir.Unit
        local perp = Vector3.new(-dir.Z, 0, dir.X)
        for _, off in ipairs({ 20, -20, 40, -40 }) do
            add(sp + perp * off)
        end
    end
    return list
end

local PathfindingService = game:GetService("PathfindingService")
local _CLEARANCE = 16
local function _clearWideRay(a, b)
    return _block(a, b, _blocksWide) == nil
end

local _SWEEP_R = 4
local _ENDPOINT_SLACK = 6
local _canSphere = nil
local function _sweepBlockFn(inst)
    if _G.MonsterStrictSweep == false then return _blocks(inst) end
    return _blocksWide(inst)
end
local function _sweepDir(a, b)
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.IgnoreWater = true
    local skip = {}
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl.Character then skip[#skip + 1] = pl.Character end
    end
    for _, cl in ipairs(_OTHER_CLONES) do skip[#skip + 1] = cl end
    local o = a
    for _ = 1, 24 do
        rp.FilterDescendantsInstances = skip
        local d = b - o
        if d.Magnitude < 0.05 then return false end
        local res
        local ok = pcall(function() res = workspace:Spherecast(o, _SWEEP_R, d, rp) end)
        if not ok then _canSphere = false; return nil end
        if not res then return false end
        if _sweepBlockFn(res.Instance) then return true end
        skip[#skip + 1] = res.Instance
        local adv = (res.Distance or 0) - 0.05
        if adv > 0 then o = o + d.Unit * math.min(adv, d.Magnitude) end
    end
    return true
end
local function _sweepBlocked(a, b, slackA, slackB)
    if _canSphere == nil then
        _canSphere = pcall(function()
            workspace:Spherecast(Vector3.new(0, 10000, 0), 1, Vector3.new(0, -1, 0), RaycastParams.new())
        end)
    end
    if not _canSphere then return nil end
    local d = b - a
    local len = d.Magnitude
    if len < 0.1 then return false end
    local u = d / len
    local a2 = a + u * math.min(slackA or _ENDPOINT_SLACK, len * 0.4)
    local b2 = b - u * math.min(slackB or _ENDPOINT_SLACK, len * 0.4)
    local fwd = _sweepDir(a2, b2)
    if fwd == nil then return nil end
    if fwd then return true end
    local rev = _sweepDir(b2, a2)
    if rev == nil then return nil end
    return rev
end

local function _clearWide(a, b, slackA, slackB)
    if not _clear(a, b) then return false end
    local sw = _sweepBlocked(a, b, slackA, slackB)
    if sw ~= nil then return not sw end
    local d = Vector3.new(b.X - a.X, 0, b.Z - a.Z)
    if d.Magnitude < 0.1 then
        local ox = Vector3.new(_CLEARANCE, 0, 0)
        local oz = Vector3.new(0, 0, _CLEARANCE)
        return _clearWideRay(a + ox, b + ox) and _clearWideRay(a - ox, b - ox)
            and _clearWideRay(a + oz, b + oz) and _clearWideRay(a - oz, b - oz)
    end
    local perp = Vector3.new(-d.Z, 0, d.X).Unit * _CLEARANCE
    local up = Vector3.new(0, _CLEARANCE, 0)
    return _clearWideRay(a + perp, b + perp)
        and _clearWideRay(a - perp, b - perp)
        and _clearWideRay(a + up, b + up)
        and _clearWideRay(a - up, b - up)
end

local function _pullWide(pts)
    if #pts <= 2 then return pts end
    local out = { pts[1] }
    local i = 1
    local n = #pts
    while i < n do
        local j = n
        while j > i + 1 do
            local a, b = out[#out], pts[j]
            local sA = (i == 1) and _ENDPOINT_SLACK or 0
            local sB = (j == n) and _ENDPOINT_SLACK or 0
            if _clearWide(a, b, sA, sB) then break end
            j = j - 1
        end
        out[#out + 1] = pts[j]
        i = j
    end
    return out
end

local function _pushOffWalls(pts)
    if #pts <= 2 then return pts end
    local MARGIN = 8
    local MAX_PUSH = 12
    local out = { pts[1] }
    for i = 2, #pts - 1 do
        local p = pts[i]
        local shift = Vector3.zero
        for _, dr in ipairs(_DIRS) do
            local res = _block(p, p + dr * MARGIN, _blocks)
            if res then
                local dist = (res.Position - p).Magnitude
                if dist < MARGIN then
                    shift = shift - dr * (MARGIN - dist)
                end
            end
        end
        do
            local resUp = _block(p, p + Vector3.new(0, MARGIN, 0), _blocks)
            if resUp then
                local dist = (resUp.Position - p).Magnitude
                if dist < 4 then shift = shift + Vector3.new(0, -(4 - dist), 0) end
            end
        end
        if shift.Magnitude > 0.1 then
            if shift.Magnitude > MAX_PUSH then shift = shift.Unit * MAX_PUSH end
            local moved = p + shift
            if _clear(out[#out], moved) then
                out[#out + 1] = moved
            else
                out[#out + 1] = p
            end
        else
            out[#out + 1] = p
        end
    end
    out[#out + 1] = pts[#pts]
    return out
end

local voxelRoute
do
local _vxFloor, _vxSqrt = math.floor, math.sqrt
local _vxMin, _vxMax = math.min, math.max
local function _vxAbs(n) return n < 0 and -n or n end

local _vxOverlap = OverlapParams.new()
_vxOverlap.FilterType = Enum.RaycastFilterType.Exclude
_vxOverlap.RespectCanCollide = true

local _vxCast = RaycastParams.new()
_vxCast.FilterType = Enum.RaycastFilterType.Exclude
_vxCast.RespectCanCollide = true
_vxCast.IgnoreWater = true

local _vxOrigin
local _vxDimX, _vxDimY, _vxDimZ = 0, 0, 0
local _vxSz, _vxInflate = 4, 2.5
local _vxSolid = {}
local _vxHeight = 5

local function _vxWorld(sz, x, y, z)
    local h = sz * 0.5
    return Vector3.new(_vxOrigin.X + x * sz + h, _vxOrigin.Y + y * sz + h, _vxOrigin.Z + z * sz + h)
end
local function _vxKey(x, y, z) return x + y * 1024 + z * 1048576 end

local function _vxIsSolid(x, y, z)
    if x < 0 or y < 0 or z < 0 or x >= _vxDimX or y >= _vxDimY or z >= _vxDimZ then return true end
    local k = _vxKey(x, y, z)
    local c = _vxSolid[k]
    if c ~= nil then return c end
    local h = _vxSz * 0.5
    local cx = _vxOrigin.X + x * _vxSz + h
    local cy = _vxOrigin.Y + y * _vxSz + h
    local cz = _vxOrigin.Z + z * _vxSz + h
    local sxz = _vxSz + _vxInflate
    local vy = _vxHeight > _vxSz and _vxHeight or _vxSz
    local vcy = cy - h + vy * 0.5
    local parts = workspace:GetPartBoundsInBox(CFrame.new(cx, vcy, cz), Vector3.new(sxz, vy, sxz), _vxOverlap)
    local solid = #parts > 0
    _vxSolid[k] = solid
    return solid
end

local function _vxSegClear(from, to, radius, height, sample)
    local dir = to - from
    local mag = dir.Magnitude
    if mag < 0.05 then return true end
    if workspace:Raycast(from, dir, _vxCast) then return false end
    local r = radius > 1 and radius or 1
    if workspace:Blockcast(CFrame.new(from), Vector3.new(r * 2, height, r * 2), dir, _vxCast) ~= nil then return false end
    local n = _vxFloor(mag)
    if sample ~= false and n >= 2 then
        local step = dir / n
        local torso = Vector3.new(r * 2, 3, r * 2)
        for i = 1, n - 1 do
            local pt = from + step * i
            if #workspace:GetPartBoundsInBox(CFrame.new(pt), torso, _vxOverlap) > 0 then return false end
        end
    end
    return true
end

local _vxNeigh = {}
do
    for dx = -1, 1 do
        for dy = -1, 1 do
            for dz = -1, 1 do
                if dx ~= 0 or dy ~= 0 or dz ~= 0 then
                    local nz = (dx ~= 0 and 1 or 0) + (dy ~= 0 and 1 or 0) + (dz ~= 0 and 1 or 0)
                    local kd = dx + dy * 1024 + dz * 1048576
                    _vxNeigh[#_vxNeigh + 1] = { dx, dy, dz, _vxSqrt(dx * dx + dy * dy + dz * dz), nz, kd }
                end
            end
        end
    end
end

local function _vxNoCorner(cx, cy, cz, off)
    if off[5] < 2 then return true end
    if off[1] ~= 0 and _vxIsSolid(cx + off[1], cy, cz) then return false end
    if off[2] ~= 0 and _vxIsSolid(cx, cy + off[2], cz) then return false end
    if off[3] ~= 0 and _vxIsSolid(cx, cy, cz + off[3]) then return false end
    return true
end

local function _vxSnapGoal(goalPos, x, y, z)
    if not _vxIsSolid(x, y, z) then return x, y, z end
    for r = 1, 16 do
        for dx = -r, r do
            for dy = -r, r do
                for dz = -r, r do
                    if _vxMax(_vxAbs(dx), _vxAbs(dy), _vxAbs(dz)) == r then
                        local nx, ny, nz = x + dx, y + dy, z + dz
                        if not _vxIsSolid(nx, ny, nz) and (_vxWorld(_vxSz, nx, ny, nz) - goalPos).Magnitude <= 8 then
                            return nx, ny, nz
                        end
                    end
                end
            end
        end
    end
    return x, y, z
end
local function _vxSnapStart(pos, x, y, z)
    if not _vxIsSolid(x, y, z) then return x, y, z end
    for r = 1, 16 do
        for dx = -r, r do
            for dy = -r, r do
                for dz = -r, r do
                    if _vxMax(_vxAbs(dx), _vxAbs(dy), _vxAbs(dz)) == r then
                        local nx, ny, nz = x + dx, y + dy, z + dz
                        if not _vxIsSolid(nx, ny, nz) and not workspace:Raycast(pos, _vxWorld(_vxSz, nx, ny, nz) - pos, _vxCast) then
                            return nx, ny, nz
                        end
                    end
                end
            end
        end
    end
    return x, y, z
end

local function _vxPush(h, f, key)
    local i = #h + 1
    h[i] = { f, key }
    while i > 1 do
        local p = _vxFloor(i * 0.5)
        if h[p][1] <= h[i][1] then break end
        h[p], h[i] = h[i], h[p]
        i = p
    end
end
local function _vxPop(h)
    local n = #h
    if n == 0 then return nil end
    local top = h[1]
    h[1] = h[n]
    h[n] = nil
    n -= 1
    local i = 1
    while true do
        local l, r, s = i + i, i + i + 1, i
        if l <= n and h[l][1] < h[s][1] then s = l end
        if r <= n and h[r][1] < h[s][1] then s = r end
        if s == i then break end
        h[i], h[s] = h[s], h[i]
        i = s
    end
    return top[2]
end

local _vxHeurW = 2
local function _vxAStar(sz, startCell, goalCell, startPos, goalPos)
    local sx, sy, sz2 = _vxSnapStart(startPos, startCell.x, startCell.y, startCell.z)
    local gx, gy, gz = _vxSnapGoal(goalPos, goalCell.x, goalCell.y, goalCell.z)
    local goalKey = _vxKey(gx, gy, gz)
    local startKey = _vxKey(sx, sy, sz2)

    local nodes = { [startKey] = { x = sx, y = sy, z = sz2, g = 0, parent = nil } }
    local closed = {}
    local heap = {}
    _vxPush(heap, 0, startKey)

    local function Heur(x, y, z)
        local ax, ay, az = x - gx, y - gy, z - gz
        return _vxSqrt(ax * ax + ay * ay + az * az)
    end

    local pops = 0
    while #heap > 0 do
        local curKey = _vxPop(heap)
        if closed[curKey] then continue end
        closed[curKey] = true
        pops += 1
        if pops > 300000 then break end

        local cur = nodes[curKey]
        if curKey == goalKey then
            local path = {}
            local n = cur
            while n do
                path[#path + 1] = _vxWorld(sz, n.x, n.y, n.z)
                n = n.parent and nodes[n.parent]
            end
            local rev = {}
            for i = #path, 1, -1 do rev[#rev + 1] = path[i] end
            return rev
        end

        local cx, cy, cz = cur.x, cur.y, cur.z
        local cg = cur.g
        for _, off in _vxNeigh do
            local nk = curKey + off[6]
            if closed[nk] then continue end
            local nx, ny, nz = cx + off[1], cy + off[2], cz + off[3]
            if _vxIsSolid(nx, ny, nz) then continue end
            if not _vxNoCorner(cx, cy, cz, off) then continue end
            local tg = cg + off[4]
            local ex = nodes[nk]
            if not ex or tg < ex.g then
                if ex then
                    ex.g, ex.parent, ex.x, ex.y, ex.z = tg, curKey, nx, ny, nz
                else
                    nodes[nk] = { x = nx, y = ny, z = nz, g = tg, parent = curKey }
                end
                _vxPush(heap, tg + _vxHeurW * Heur(nx, ny, nz), nk)
            end
        end
    end
    return nil
end

local function _vxSimplify(path, radius, height)
    if not path or #path < 3 then return path end
    local out = { path[1] }
    local anchor = 1
    local i = 2
    while i <= #path do
        if not _vxSegClear(path[anchor], path[i + 1] or path[i], radius, height, false) then
            out[#out + 1] = path[i]
            anchor = i
        end
        i += 1
    end
    out[#out + 1] = path[#path]
    return out
end

voxelRoute = function(fromPos, toPos)
    local char = LP.Character
    local _flt = char and { char } or {}
    for _, cl in ipairs(_OTHER_CLONES) do _flt[#_flt + 1] = cl end
    _vxOverlap.FilterDescendantsInstances = _flt
    _vxCast.FilterDescendantsInstances = _flt

    local sz      = tonumber(_G.MonsterPathCell)   or 4
    local inflate = tonumber(_G.MonsterPathRadius) or 2.5
    local height  = tonumber(_G.MonsterPathHeight) or 5
    local pad     = tonumber(_G.MonsterPathPad)    or 40

    _vxSz, _vxInflate, _vxHeight = sz, inflate, height
    table.clear(_vxSolid)

    local mn = Vector3.new(_vxMin(fromPos.X, toPos.X), _vxMin(fromPos.Y, toPos.Y), _vxMin(fromPos.Z, toPos.Z)) - Vector3.new(pad, pad, pad)
    local mx = Vector3.new(_vxMax(fromPos.X, toPos.X), _vxMax(fromPos.Y, toPos.Y), _vxMax(fromPos.Z, toPos.Z)) + Vector3.new(pad, pad, pad)
    _vxOrigin = mn
    local size = mx - mn
    _vxDimX = _vxFloor(size.X / sz) + 1
    _vxDimY = _vxFloor(size.Y / sz) + 1
    _vxDimZ = _vxFloor(size.Z / sz) + 1
    if _vxDimX * _vxDimY * _vxDimZ > 200000 then return nil end

    local startCell = {
        x = _vxFloor((fromPos.X - _vxOrigin.X) / sz),
        y = _vxFloor((fromPos.Y - _vxOrigin.Y) / sz),
        z = _vxFloor((fromPos.Z - _vxOrigin.Z) / sz),
    }
    local goalCell = {
        x = _vxFloor((toPos.X - _vxOrigin.X) / sz),
        y = _vxFloor((toPos.Y - _vxOrigin.Y) / sz),
        z = _vxFloor((toPos.Z - _vxOrigin.Z) / sz),
    }

    local path = _vxAStar(sz, startCell, goalCell, fromPos, toPos)
    if not path then return nil end
    path = _vxSimplify(path, inflate, height)
    if not path or #path == 0 then return nil end

    local route = {}
    for idx = 2, #path do route[#route + 1] = path[idx] end
    if #route == 0 or (route[#route] - toPos).Magnitude > 0.5 then
        route[#route + 1] = toPos
    end
    return route
end

end

_G.MonsterVoxelRoute = voxelRoute

local _MAP_CENTER = { minX = -458, maxX = -362, minZ = -40, maxZ = 185 }
local _BYPASS_Z_NORTH, _BYPASS_Z_SOUTH = 205, -95
local _BYPASS_X_WEST,  _BYPASS_X_EAST  = -525, -295

local function _inCenterZone(x, z)
    return x >= _MAP_CENTER.minX and x <= _MAP_CENTER.maxX
       and z >= _MAP_CENTER.minZ and z <= _MAP_CENTER.maxZ
end

local function _segmentCrossesCenter(a, b)
    if _inCenterZone(a.X, a.Z) or _inCenterZone(b.X, b.Z) then return true end
    for i = 1, 10 do
        local t = i / 11
        if _inCenterZone(a.X + (b.X - a.X) * t, a.Z + (b.Z - a.Z) * t) then return true end
    end
    return false
end

local function _findBestCenterDetour(fromPos, toPos, y)
    local candidates = {
        { Vector3.new(fromPos.X, y, _BYPASS_Z_NORTH), Vector3.new(toPos.X, y, _BYPASS_Z_NORTH) },
        { Vector3.new(fromPos.X, y, _BYPASS_Z_SOUTH), Vector3.new(toPos.X, y, _BYPASS_Z_SOUTH) },
        { Vector3.new(_BYPASS_X_WEST, y, fromPos.Z), Vector3.new(_BYPASS_X_WEST, y, toPos.Z) },
        { Vector3.new(_BYPASS_X_EAST, y, fromPos.Z), Vector3.new(_BYPASS_X_EAST, y, toPos.Z) },
    }
    local best, bestLen = nil, math.huge
    for _, pair in ipairs(candidates) do
        local w1, w2 = pair[1], pair[2]
        if _clearWide(fromPos, w1) and _clearWide(w1, w2) and _clearWide(w2, toPos) then
            local len = (fromPos - w1).Magnitude + (w1 - w2).Magnitude + (w2 - toPos).Magnitude
            if len < bestLen then bestLen = len; best = { w1, w2 } end
        end
    end
    return best
end
_G.MonsterSegmentCrossesCenter = _segmentCrossesCenter
_G.MonsterFindCenterDetour     = _findBestCenterDetour

local function _rowBoxX() return tonumber(_G.MonsterRowBoxX) or 26 end
local function _rowBoxZ() return tonumber(_G.MonsterRowBoxZ) or 30 end
local function _rowLane() return tonumber(_G.MonsterRowLane) or 30 end

local function _nearestBase(p)
    local bi, bd = nil, math.huge
    for i = 1, 8 do
        local b = BASES_LOW[i]
        local d = (p.X - b.X) ^ 2 + (p.Z - b.Z) ^ 2
        if d < bd then bd = d; bi = i end
    end
    if bd > 70 * 70 then return nil end
    return bi
end

local function _segmentHitsOtherBase(a, b, ignA, ignB)
    local hx, hz = _rowBoxX(), _rowBoxZ()
    for i = 0, 24 do
        local t = i / 24
        local px = a.X + (b.X - a.X) * t
        local pz = a.Z + (b.Z - a.Z) * t
        for k = 1, 8 do
            if k ~= ignA and k ~= ignB then
                local bs = BASES_LOW[k]
                if math.abs(px - bs.X) <= hx and math.abs(pz - bs.Z) <= hz then
                    return true
                end
            end
        end
    end
    return false
end

local function _findRowDetour(fromPos, toPos, y)
    local iFrom, iTo = _nearestBase(fromPos), _nearestBase(toPos)
    if not _segmentHitsOtherBase(fromPos, toPos, iFrom, iTo) then return nil end

    local colX = BASES_LOW[iTo or 1].X
    local off  = _rowLane()
    local lanes = {}

    local outer = (colX < COLUMN_SPLIT_X) and (colX - off) or (colX + off)
    lanes[#lanes + 1] = outer

    local inner = (colX < COLUMN_SPLIT_X) and (colX + off) or (colX - off)
    if not _inCenterZone(inner, (fromPos.Z + toPos.Z) * 0.5) then
        lanes[#lanes + 1] = inner
    end

    local best, bestLen = nil, math.huge
    for _, laneX in ipairs(lanes) do
        local w1 = Vector3.new(laneX, y, fromPos.Z)
        local w2 = Vector3.new(laneX, y, toPos.Z)
        if _clearWide(fromPos, w1) and _clearWide(w1, w2) and _clearWide(w2, toPos)
           and not _segmentHitsOtherBase(w1, w2, iFrom, iTo) then
            local len = (fromPos - w1).Magnitude + (w1 - w2).Magnitude + (w2 - toPos).Magnitude
            if len < bestLen then bestLen = len; best = { w1, w2 } end
        end
    end
    return best
end
_G.MonsterFindRowDetour = _findRowDetour

local function _centerSpanT(a, b)
    local t0, t1 = nil, nil
    for i = 0, 40 do
        local t = i / 40
        local x = a.X + (b.X - a.X) * t
        local z = a.Z + (b.Z - a.Z) * t
        if _inCenterZone(x, z) then
            if not t0 then t0 = t end
            t1 = t
        end
    end
    return t0, t1
end

local function _hitSpanT(a, b)
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.IgnoreWater = true
    local skip = {}
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl.Character then skip[#skip + 1] = pl.Character end
    end
    for _, cl in ipairs(_OTHER_CLONES) do skip[#skip + 1] = cl end
    rp.FilterDescendantsInstances = skip
    local t0, t1 = nil, nil
    local n, edge = 28, 0.1
    for i = 0, n - 1 do
        local tA, tB = i / n, (i + 1) / n
        if tB > edge and tA < (1 - edge) then
            local pA, pB = a:Lerp(b, tA), a:Lerp(b, tB)
            local d = pB - pA
            if d.Magnitude > 0.05 then
                local hit = workspace:Raycast(pA, d, rp)
                if hit and _blocksWide(hit.Instance) then
                    if not t0 then t0 = math.max(tA, edge) end
                    t1 = math.min(tB, 1 - edge)
                end
            end
        end
    end
    return t0, t1
end

local function _localHopOver(fromPos, toPos, tBlock0, tBlock1)
    local lift = tonumber(_G.MonsterCenterFly) or 10
    local pad = tonumber(_G.MonsterHopPad) or 0.12
    local t0 = math.clamp(tBlock0 or 0.35, 0.08, 0.85)
    local t1 = math.clamp(tBlock1 or 0.65, t0 + 0.04, 0.92)
    local tRise0 = math.max(0.04, t0 - pad)
    local tRise1, tFall0, tFall1 = t0, t1, math.min(0.94, t1 + pad)
    local function at(t, yAdd)
        local p = fromPos:Lerp(toPos, t)
        local gy = fromPos.Y + (toPos.Y - fromPos.Y) * t
        return Vector3.new(p.X, gy + (yAdd or 0), p.Z)
    end
    local route = { fromPos }
    local function push(p)
        if (route[#route] - p).Magnitude > 0.6 then route[#route + 1] = p end
    end
    push(at(tRise0, 0))
    push(at((tRise0 + tRise1) * 0.5, lift * 0.5))
    push(at(tRise1, lift))
    push(at((tRise1 + tFall0) * 0.5, lift))
    push(at(tFall0, lift))
    push(at((tFall0 + tFall1) * 0.5, lift * 0.5))
    push(at(tFall1, 0))
    push(toPos)
    return route
end

function computeRoute(fromPos, toPos, facingDir, maxLift, preferCrest)

    -- perfectly straight path when enabled (default)
    if _G.MonsterStraightTP ~= false then
        if typeof(toPos) == "Vector3" then
            return { toPos }
        end
    end
    local _ = maxLift

    if _clearWide(fromPos, toPos) then return { toPos } end

    if _segmentCrossesCenter(fromPos, toPos) then
        local c0, c1 = _centerSpanT(fromPos, toPos)
        local h0, h1 = _hitSpanT(fromPos, toPos)
        if c0 and h0 and h1 and h1 >= c0 and h0 <= (c1 or 1) then
            local t0 = math.max(h0, c0)
            local t1 = math.min(h1, c1 or h1)
            if (t1 - t0) > 0.02 then
                return _localHopOver(fromPos, toPos, t0, t1)
            end
        end
    end

    local centerPatch = nil
    local rowPatch = _findRowDetour(fromPos, toPos, fromPos.Y)
    if rowPatch and #rowPatch > 0 then
        fromPos = rowPatch[#rowPatch]
    end

    local function _withPatch(route)
        if (not centerPatch or #centerPatch == 0)
           and (not rowPatch or #rowPatch == 0) then return route end
        local merged = {}
        if centerPatch then for _, p in ipairs(centerPatch) do merged[#merged + 1] = p end end
        if rowPatch    then for _, p in ipairs(rowPatch)    do merged[#merged + 1] = p end end
        for _, p in ipairs(route) do merged[#merged + 1] = p end
        return merged
    end

    if _clearWide(fromPos, toPos) then return _withPatch({ toPos }) end

    if preferCrest then
        local cruiseY = math.max(fromPos.Y, toPos.Y, 20) + 8
        local up   = Vector3.new(fromPos.X, cruiseY, fromPos.Z)
        local over = Vector3.new(toPos.X,   cruiseY, toPos.Z)
        local crest = { fromPos, up, over, toPos }
        local ok = true
        for i = 1, #crest - 1 do
            local a, b = crest[i], crest[i + 1]
            if (a - b).Magnitude > 0.5 then
                local sA = (i == 1) and _ENDPOINT_SLACK or 0
                local sB = (i == #crest - 1) and _ENDPOINT_SLACK or 0
                if not _clearWide(a, b, sA, sB) then ok = false; break end
            end
        end
        if ok then return _withPatch(crest) end
    end

    do
        local vr = voxelRoute(fromPos, toPos)
        if vr and #vr > 0 then return _withPatch(vr) end
    end

    local entry = facingDir and (toPos - facingDir * 14) or toPos

    local best, bestLen = nil, math.huge
    local function consider(pts)
        if not pts or #pts < 2 then return end
        local n = #pts
        for i = 1, n - 1 do
            local a, b = pts[i], pts[i + 1]
            if (a - b).Magnitude > 0.5 then
                local sA = (i == 1) and _ENDPOINT_SLACK or 0
                local sB = (i == n - 1) and _ENDPOINT_SLACK or 0
                if not _clearWide(a, b, sA, sB) then return end
            end
        end
        local pulled = _pullWide(pts)
        local L = _len(pulled)
        if L < bestLen then best, bestLen = pulled, L end
    end

    do
        local dirF = Vector3.new(entry.X - fromPos.X, 0, entry.Z - fromPos.Z)
        if dirF.Magnitude > 0.1 then
            dirF = dirF.Unit
            local perp = Vector3.new(-dirF.Z, 0, dirF.X)
            local midBase = (fromPos + entry) * 0.5
            for _, off in ipairs({ 14, -14, 24, -24, 38, -38, 56, -56, 76, -76 }) do
                consider({ fromPos, midBase + perp * off, entry })
                consider({ fromPos, fromPos + perp * off, entry + perp * off, entry })
            end
        end
    end

    local navRaw
    if not best then
        local groundTo = Vector3.new(entry.X, fromPos.Y, entry.Z)
        local path = PathfindingService:CreatePath({
            AgentRadius = 16, AgentHeight = 5, AgentCanJump = true, AgentJumpHeight = 10, AgentMaxSlope = 89,
        })
        local FLOAT = 5
        local nav = { fromPos }
        local ok = pcall(function()
            path:ComputeAsync(Vector3.new(fromPos.X, fromPos.Y, fromPos.Z), groundTo)
        end)
        if ok and path.Status == Enum.PathStatus.Success then
            local last = fromPos
            for _, wp in ipairs(path:GetWaypoints()) do
                if (wp.Position - last).Magnitude >= 8 then
                    nav[#nav + 1] = wp.Position + Vector3.new(0, FLOAT, 0)
                    last = wp.Position
                end
            end
        end
        nav[#nav + 1] = entry + Vector3.new(0, FLOAT, 0)
        nav = _pushOffWalls(nav)
        navRaw = nav
        consider(nav)
    end

    local route = best
    if not route and _clear(fromPos, toPos) then route = { toPos } end
    if not route and navRaw then route = _pullWide(navRaw) end
    if not route then route = { toPos } end
    if (route[#route] - toPos).Magnitude > 0.5 then
        route[#route + 1] = toPos
    end
    return _withPatch(route)
end
end

local function equipTool(name)
    local char = LP.Character
    if not char or char:FindFirstChild(name) then return char ~= nil end
    local bp = LP:FindFirstChild("Backpack")
    if not bp then return false end
    local tool = bp:FindFirstChild(name)
    if tool and tool:IsA("Tool") then tool.Parent = char; return true end
    return false
end

local function unequipAll()
    local char, bp = LP.Character, LP.Backpack
    if not char or not bp then return end
    for _, t in pairs(char:GetChildren()) do
        if t:IsA("Tool") then t.Parent = bp end
    end
end

-- ── clone remotes: logical names first, heap fallback if renamed ──
local CLONE_USE_NAMES = { "UseItem", "Tools/UseItem", "Item/Use" }
local CLONE_TP_NAMES  = {
    "QuantumCloner/OnTeleport",
    "QuantumCloner/TeleportToClone",
    "QuantumCloner/Teleport",
    "QuantumCloner/Activate",
}

local function _resolveCloneRemotes()
    local use, tps = nil, {}
    for _, n in ipairs(CLONE_USE_NAMES) do
        local r = getRemote("RemoteEvent", n)
        if r then use = r break end
    end
    for _, n in ipairs(CLONE_TP_NAMES) do
        local r = getRemote("RemoteEvent", n)
        if r and r ~= use then tps[#tps + 1] = r end
    end
    return use, tps
end

local function _heapCloneRemotes()
    local out, seen = {}, {}
    if type(getgc) ~= "function" then return out end
    local dd = debug or {}
    local getups = dd.getupvalues
    if not getups then return out end
    local function push(v)
        if typeof(v) == "Instance" and v:IsA("RemoteEvent") and not seen[v] then
            seen[v] = true
            out[#out + 1] = v
        end
    end
    local gc = getgc(true)
    for i = 1, #gc do
        local f = gc[i]
        if type(f) == "function" and not (iscclosure and iscclosure(f)) then
            local src
            if dd.info then
                local ok, s = pcall(dd.info, f, "s")
                if ok and type(s) == "string" then src = s end
            end
            if type(src) == "string" and (src:find("QuantumCloner") or src:find("Cloner")) then
                local ok, ups = pcall(getups, f)
                if ok and type(ups) == "table" then
                    for _, u in pairs(ups) do
                        push(u)
                        if type(u) == "table" then
                            local n = 0
                            for _, v in pairs(u) do
                                push(v)
                                n = n + 1
                                if n >= 120 then break end
                            end
                        end
                    end
                end
            end
        end
        if i % 2000 == 0 then RunService.Heartbeat:Wait() end
    end
    return out
end

local function _fireCloneRemotes()
    local use, tps = _resolveCloneRemotes()
    local fired = 0
    if use then pcall(function() use:FireServer() end); fired += 1 end
    if #tps == 0 then tps = _heapCloneRemotes() end
    for _, r in ipairs(tps) do
        if r and r.Parent then pcall(function() r:FireServer() end); fired += 1 end
        task.wait(0.05)
    end
    return fired
end
-- ── clone remotes: logical names first, heap fallback if renamed ──
do
    local USE_NAMES = { "UseItem", "Tools/UseItem", "Item/Use" }
    local TP_NAMES  = {
        "QuantumCloner/OnTeleport",
        "QuantumCloner/TeleportToClone",
        "QuantumCloner/Teleport",
        "QuantumCloner/Activate",
    }

    local function resolve()
        local use, tps = nil, {}
        for _, n in ipairs(USE_NAMES) do
            local r = getRemote("RemoteEvent", n)
            if r then use = r break end
        end
        for _, n in ipairs(TP_NAMES) do
            local r = getRemote("RemoteEvent", n)
            if r and r ~= use then tps[#tps + 1] = r end
        end
        return use, tps
    end

    local function heap()
        local out, seen = {}, {}
        if type(getgc) ~= "function" then return out end
        local dd = debug or {}
        local getups = dd.getupvalues
        if not getups then return out end
        local function push(v)
            if typeof(v) == "Instance" and v:IsA("RemoteEvent") and not seen[v] then
                seen[v] = true
                out[#out + 1] = v
            end
        end
        local gc = getgc(true)
        for i = 1, #gc do
            local f = gc[i]
            if type(f) == "function" and not (iscclosure and iscclosure(f)) then
                local src
                if dd.info then
                    local ok, s = pcall(dd.info, f, "s")
                    if ok and type(s) == "string" then src = s end
                end
                if type(src) == "string" and (src:find("QuantumCloner") or src:find("Cloner")) then
                    local ok, ups = pcall(getups, f)
                    if ok and type(ups) == "table" then
                        for _, u in pairs(ups) do
                            push(u)
                            if type(u) == "table" then
                                local n = 0
                                for _, v in pairs(u) do
                                    push(v)
                                    n = n + 1
                                    if n >= 120 then break end
                                end
                            end
                        end
                    end
                end
            end
            if i % 2000 == 0 then RunService.Heartbeat:Wait() end
        end
        return out
    end

    _G.MonsterCloneRemotes = resolve
    _G.MonsterCloneHeap = heap
    _G.MonsterCloneFire = function()
        local use, tps = resolve()
        local fired = 0
        if use then pcall(function() use:FireServer() end); fired += 1 end
        if #tps == 0 then tps = heap() end
        for _, r in ipairs(tps) do
            if r and r.Parent then pcall(function() r:FireServer() end); fired += 1 end
            task.wait(0.05)
        end
        return fired
    end
end

local function doClone()
    -- never clone while in flash mode
    if tostring(_G.MonsterTPMode or "flash"):lower() ~= "clone" then
        return false
    end
    local char = LP.Character or LP.CharacterAdded:Wait()
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hum then return false end

    local cloner = (LP:FindFirstChild("Backpack") and LP.Backpack:FindFirstChild("Quantum Cloner"))
                or char:FindFirstChild("Quantum Cloner")
    if not cloner then return false end

    if cloner.Parent ~= char then
        pcall(function() hum:EquipTool(cloner) end)
        task.wait(0.08)
    end
    if cloner.Parent ~= char then return false end

    local beforePos
    do
        local h = char:FindFirstChild("HumanoidRootPart")
        beforePos = h and h.Position
    end
    local beforeChar = char

    _G.isCloning = true

    -- 1) tool script fires its own thing
    pcall(function() cloner:Activate() end)
    task.wait(0.06)

    -- 2) GUI button when the frame is exposed
    local pg = LP:FindFirstChild("PlayerGui")
    for _, path in ipairs({
        { "ToolsFrames", "QuantumCloner", "TeleportToClone" },
        { "ToolsFrames", "QuantumCloner", "Teleport" },
        { "ToolsFrames", "QuantumCloner" },
    }) do
        local node = pg
        for _, n in ipairs(path) do node = node and node:FindFirstChild(n) end
        if node and node:IsA("GuiButton") then
            pcall(function() node.Visible = true end)
            pcall(function() firesignal(node.MouseButton1Click) end)
            pcall(function() firesignal(node.MouseButton1Up) end)
            pcall(function() firesignal(node.Activated) end)
            break
        end
    end

    -- 3) remotes
    local fired = _G.MonsterCloneFire() > 0

    -- 4) verify + single retry
    task.spawn(function()
        task.wait(0.5)
        if _G.MonsterTPStop then return end
        if LP.Character ~= beforeChar then return end
        local h = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not h or not beforePos then return end
        if (h.Position - beforePos).Magnitude > 6 then return end
        local _, tps = _G.MonsterCloneRemotes()
        if #tps == 0 then tps = _G.MonsterCloneHeap() end
        for _, r in ipairs(tps) do
            if r and r.Parent then pcall(function() r:FireServer() end) end
            task.wait(0.04)
        end
    end)

    task.delay(0.7, function() _G.isCloning = false end)
    return fired
end

local _TweenTS = game:GetService("TweenService")
local function monsterTween(rootPart, hum, targetPos, lookDir)
    if not rootPart or not rootPart.Parent then return end
    local STEP = 14
    local speed = (_G.TPTravelSpeed or 160)
    local hasLook = lookDir ~= nil and lookDir.Magnitude > 0.001
    local prevAnchored = rootPart.Anchored
    rootPart.AssemblyLinearVelocity = Vector3.zero
    rootPart.AssemblyAngularVelocity = Vector3.zero
    pcall(function() rootPart.Anchored = true end)
    local deadline = os.clock() + 12
    while rootPart and rootPart.Parent and os.clock() < deadline do
        local pos = rootPart.Position
        local toTarget = targetPos - pos
        local d = toTarget.Magnitude
        if d < 0.5 then break end
        local stepDist = math.min(STEP, d)
        local stepGoal = pos + toTarget.Unit * stepDist
        local stepCF
        if hasLook then
            stepCF = CFrame.lookAt(stepGoal, stepGoal + lookDir)
        else
            stepCF = (rootPart.CFrame - rootPart.CFrame.Position) + stepGoal
        end
        local dur = math.clamp(stepDist / speed, 0.02, 1)
        local tw = _TweenTS:Create(rootPart, TweenInfo.new(dur, Enum.EasingStyle.Linear), { CFrame = stepCF })
        tw:Play()
        tw.Completed:Wait()
    end
    pcall(function() rootPart.Anchored = prevAnchored end)
    if rootPart and rootPart.Parent then rootPart.AssemblyLinearVelocity = Vector3.zero end
end

local function _makeOneWay(plat)
    if not plat then return end
    local rsConn
    local lastY = nil
    rsConn = RunService.Stepped:Connect(function()
        if not plat or not plat.Parent then
            if rsConn then rsConn:Disconnect() end
            return
        end
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            local currentY = hrp.Position.Y
            if not lastY then lastY = currentY end
            local deltaY = currentY - lastY
            local isMovingUp = (hrp.AssemblyLinearVelocity.Y > 1) or (deltaY > 0.01 and deltaY < 5)
            if isMovingUp then
                plat.CanCollide = false
            else
                plat.CanCollide = (currentY > plat.Position.Y + 0.1)
            end
            lastY = currentY
        end
    end)
end

if _G.MonsterApproachF2From1 == nil then _G.MonsterApproachF2From1 = true end

local function _floorFromY(y)
    y = tonumber(y) or 0
    if y > 18 then return 3 end
    if y > 10 then return 2 end
    return 1
end
local function _floorFromSlotOrY(slot, y)
    local s = tonumber(slot)
    if s then
        if s >= 19 then return 3 end
        if s >= 11 then return 2 end
        if s >= 1 then return 1 end
    end
    return _floorFromY(y)
end
local function _playerFloor()
    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return 1 end
    return _floorFromY(hrp.Position.Y)
end



if _G.MonsterStealthTP == nil then _G.MonsterStealthTP = true end
if _G.MonsterTPMode == nil then _G.MonsterTPMode = "flash" end

-- ═══════════════════════════════════════════════════════════
-- ANTI-DIE: grapple mid-air + carpet equip (vanilla death too)
-- ═══════════════════════════════════════════════════════════
task.spawn(function()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP = Players.LocalPlayer
    while not LP do task.wait() LP = Players.LocalPlayer end

    local function safeCarpetTransition(char)
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return end

        -- soft land pad under feet for a moment
        local pad
        pcall(function()
            pad = Instance.new("Part")
            pad.Name = "MonsterCarpetSafePad"
            pad.Size = Vector3.new(8, 1, 8)
            pad.Anchored = true
            pad.CanCollide = true
            pad.Transparency = 1
            pad.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - 3.2, hrp.Position.Z)
            pad.Parent = workspace
        end)

        pcall(function()
            hum:ChangeState(Enum.HumanoidStateType.Running)
            hum.PlatformStand = false
            hum.Sit = false
        end)
        -- kill deadly downward velocity before tool swap
        local v = hrp.AssemblyLinearVelocity
        if v.Y < -20 then
            hrp.AssemblyLinearVelocity = Vector3.new(v.X, math.max(v.Y, -8), v.Z)
        end
        pcall(function() hum.Health = math.max(hum.Health, hum.MaxHealth * 0.85) end)

        task.delay(0.45, function()
            if pad and pad.Parent then pad:Destroy() end
        end)
    end

    local function hookChar(char)
        if not char then return end
        local hum = char:WaitForChild("Humanoid", 8)
        if not hum then return end

        -- state guard
        hum.StateChanged:Connect(function(_, new)
            if _G.AntiDieDisabled then return end
            if new == Enum.HumanoidStateType.Dead
                or new == Enum.HumanoidStateType.FallingDown
                or new == Enum.HumanoidStateType.Ragdoll then
                pcall(function()
                    hum:ChangeState(Enum.HumanoidStateType.Running)
                    if hum.Health <= 0 then hum.Health = math.max(1, hum.MaxHealth * 0.5) end
                end)
            end
        end)

        -- tool equip while airborne = soft land first
        char.ChildAdded:Connect(function(child)
            if not child:IsA("Tool") then return end
            local n = child.Name:lower()
            if not (n:find("carpet") or n:find("broom") or n:find("sleigh")
                or n:find("wing") or n:find("waverider") or n:find("flash")) then
                return
            end
            local st = hum:GetState()
            if st == Enum.HumanoidStateType.Freefall
                or st == Enum.HumanoidStateType.Jumping
                or st == Enum.HumanoidStateType.Flying then
                safeCarpetTransition(char)
            end
        end)
    end

    if LP.Character then task.spawn(hookChar, LP.Character) end
    LP.CharacterAdded:Connect(hookChar)

    -- wrap equipCarpet if present later
    task.spawn(function()
        for _ = 1, 40 do
            if type(equipCarpet) == "function" or type(_G.MonsterEquipCarpet) == "function" then
                break
            end
            task.wait(0.25)
        end
    end)
end)

if _G.MonsterStraightTP == nil then _G.MonsterStraightTP = false end
-- ──────────────────────────────────────────────
-- HAZ and dripy FLASH + trip helpers (tool Activate, not remote)
-- ──────────────────────────────────────────────
local function _hazFindFlashTool()
    local names = { "Flash Teleport", "Flash", "flash", "Teleport", "teleport" }
    local char = LP.Character
    local bp = LP:FindFirstChild("Backpack")
    for _, n in ipairs(names) do
        if char then
            local t = char:FindFirstChild(n)
            if t and t:IsA("Tool") then return t end
        end
        if bp then
            local t = bp:FindFirstChild(n)
            if t and t:IsA("Tool") then return t end
        end
    end
    -- fuzzy
    for _, parent in ipairs({ char, bp }) do
        if parent then
            for _, t in ipairs(parent:GetChildren()) do
                if t:IsA("Tool") then
                    local ln = t.Name:lower()
                    if ln:find("flash") or ln:find("teleport") then return t end
                end
            end
        end
    end
    return nil
end

local function hazFlash(slot, lookDir)
    local char = LP.Character
    local hum  = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end
    root.AssemblyLinearVelocity = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
    pcall(function() hum:UnequipTools() end)
    task.wait(0.05)
    if slot and tonumber(slot) and tonumber(slot) >= 19 and tonumber(slot) <= 27 then
        root.AssemblyLinearVelocity = Vector3.new(0, 45, 0)
        task.wait(0.05)
        root.AssemblyLinearVelocity = Vector3.zero
    end
    local flash = _hazFindFlashTool()
    if not flash then
        warn("[MONSTER] no flash tool")
        return
    end
    pcall(function() hum:EquipTool(flash) end)
    task.wait(0.05)

    -- hard lock facing AFTER equip (equip resets orientation). flash aims where you look.
    local dir = lookDir
    if typeof(dir) ~= "Vector3" or dir.Magnitude < 0.05 then
        dir = root.CFrame.LookVector
    end
    dir = Vector3.new(dir.X, 0, dir.Z)
    if dir.Magnitude < 0.05 then dir = Vector3.new(0, 0, -1) else dir = dir.Unit end
    pcall(function()
        hum.AutoRotate = false
        -- hard snap, not lerp — flash reads LookVector on Activate
        root.CFrame = CFrame.lookAt(root.Position, root.Position + dir)
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end)
    RunService.Heartbeat:Wait()
    pcall(function()
        root.CFrame = CFrame.lookAt(root.Position, root.Position + dir)
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end)
    task.wait(0.03)
    pcall(function() flash:Activate() end)
    task.wait(0.1)
end
_G.MonsterHazFlash = hazFlash

local function goToBrainrot(petPos, slot)

    if not petPos then return end
    local char, hrp
    local _t0 = os.clock()
    repeat
        char = LP.Character
        hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then break end
        RunService.Heartbeat:Wait()
    until os.clock() - _t0 > 2
    if not hrp then return end
    pcall(function() hrp.Anchored = false end)

    -- Flash mode: teleport directly to brainrot — no path, no clone, no cooldown wait
    do
        local mode = tostring(_G.MonsterTPMode or "flash"):lower()
        if mode == "flash" then
            if _G._monsterArrivalToolDone then
                _G._monsterArrivalToolDone = false
                return
            end
            local look
            local flat = Vector3.new(petPos.X - hrp.Position.X, 0, petPos.Z - hrp.Position.Z)
            if flat.Magnitude > 1 then look = flat.Unit end
            pcall(function()
                if type(hazFlash) == "function" then
                    hazFlash(slot, look)
                elseif type(_G.MonsterHazFlash) == "function" then
                    _G.MonsterHazFlash(slot, look)
                end
            end)
            _G._monsterArrivalToolDone = false
            return
        end
    end

    equipCarpet()

    local h = petPos.Y
    local _slot = tonumber(slot)
    local targetY = hrp.Position.Y
    local _isFloor1 = false
    if _slot and _slot >= 1 and _slot < 11 then
        targetY = -4
        _isFloor1 = true
    elseif _slot and _slot >= 19 then
        targetY = 21
    elseif _slot and _slot >= 11 then
        targetY = 14.5
    elseif h > 23.15 then
        targetY = 21
    elseif h >= 11 and h <= 23.15 then
        targetY = 14.5
    elseif h >= -6.9 and h <= 8.9 then
        targetY = -4
        _isFloor1 = true
    end

    local _f2FromF1 = (not _isFloor1) and _G.MonsterApproachF2From1
        and ((_slot and _slot >= 11 and _slot < 19) or (h > 10 and h <= 23.15))
    if _f2FromF1 then targetY = h - 8 end
    local _to = Vector3.new(petPos.X, targetY, petPos.Z)

    if (not _isFloor1) and ((_slot and _slot >= 19) or (not _slot and h > 23.15)) then
        local _plat = Instance.new("Part")
        _plat.Name = "MonsterHubTempPlatform"
        _plat.Size = Vector3.new(3, 1, 3)
        _plat.Position = _to - Vector3.new(0, 5, 0)
        _plat.Anchored = true
        _plat.CanCollide = true
        _plat.Transparency = 1
        _plat.Material = Enum.Material.SmoothPlastic
        _plat.Parent = workspace
        task.spawn(function()
            local _s = tick()
            while tick() - _s < 20 do
                if LP:GetAttribute("Stealing") or _G.MonsterTPStop then break end
                task.wait(0.1)
            end
            if _plat and _plat.Parent then _plat:Destroy() end
        end)
    elseif _f2FromF1 then
        local plat = Instance.new("Part")
        plat.Name = "XiTempPlatform"
        plat.Size = Vector3.new(6, 1.5, 6)
        plat.Position = _to - Vector3.new(0, 3, 0)
        plat.Color = Color3.fromRGB(240, 240, 240)
        plat.Material = Enum.Material.Neon
        plat.Anchored = true
        plat.CanCollide = false; pcall(_makeOneWay, plat)
        plat.Transparency = 1
        plat.Parent = workspace
        task.spawn(function()
            local _s = tick()
            while tick() - _s < 20 do
                if LP:GetAttribute("Stealing") or _G.MonsterTPStop then break end
                task.wait(0.1)
            end
            if plat and plat.Parent then plat:Destroy() end
        end)
    end
    if not (LP:GetAttribute("Stealing") or _G.MonsterTPStop) then
        -- perfectly straight velocity push to target
        local _spd = TP_FIXED_SPEED
        local _t0 = os.clock()
        while os.clock() - _t0 < 8 do
            if not hrp or not hrp.Parent then break end
            if LP:GetAttribute("Stealing") or _G.MonsterTPStop then break end
            local diff = _to - hrp.Position
            local mag = diff.Magnitude
            if mag <= 2.5 then
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
                break
            end
            local spd = _spd
            if mag < 14 then spd = math.max(6, _spd * (mag / 14)) end
            local desired = diff.Unit * spd
            if mag > 18 and math.abs(diff.Unit.Y) < 0.6 then
                desired = desired + Vector3.new(0, math.min(7, mag * 0.04), 0)
            end
            hrp.AssemblyLinearVelocity = hrp.AssemblyLinearVelocity:Lerp(desired, 0.35)
            hrp.AssemblyAngularVelocity = Vector3.zero
            RunService.Heartbeat:Wait()
        end
        if hrp and hrp.Parent then
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
        end
    end

    do
        local goal = _to
        local stable, t0 = 0, os.clock()
        while os.clock() - t0 < 2.5 do
            if not hrp or not hrp.Parent then break end
            if LP:GetAttribute("Stealing") or _G.MonsterTPStop then break end
            equipCarpet()
            local diff = goal - hrp.Position
            local flat = Vector3.new(diff.X, 0, diff.Z).Magnitude
            local dy   = math.abs(diff.Y)
            if flat <= 2.5 and dy <= 3 then
                hrp.AssemblyLinearVelocity = Vector3.zero
                stable = stable + 1
                if stable >= 5 then break end
            else
                stable = 0
                if diff.Y > 8 then
                    local _hum = hrp.Parent and hrp.Parent:FindFirstChildOfClass("Humanoid")
                    if _hum then
                        local st = _hum:GetState()
                        if st ~= Enum.HumanoidStateType.Jumping and st ~= Enum.HumanoidStateType.Freefall then
                            pcall(function() _hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
                            pcall(function() _hum.Jump = true end)
                        end
                    end
                end
                local spd = math.clamp(diff.Magnitude * 5, 40, 250)
                hrp.Velocity = diff.Unit * spd
            end
            hrp.AssemblyAngularVelocity = Vector3.zero
            RunService.Heartbeat:Wait()
        end
    end
    if hrp and hrp.Parent then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end
    -- arrival: Flash TP (recommended) or Clone TP — once per TP only
    if _G._monsterArrivalToolDone then
        _G._monsterArrivalToolDone = false
        return
    end
    local mode = tostring(_G.MonsterTPMode or "flash"):lower()
    local cloned = false
    if mode == "clone" then
        local ok, r = pcall(doClone)
        cloned = ok and r == true
    end
    if not cloned then
        local look
        do
            local h = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if h and petPos then
                local flat = Vector3.new(petPos.X - h.Position.X, 0, petPos.Z - h.Position.Z)
                if flat.Magnitude > 1 then look = flat.Unit end
            end
        end
        pcall(function() hazFlash(slot, look) end)
    end
    _G._monsterArrivalToolDone = false
end

_G._tuff_goToBrainrot = function(pos, _, slot)
    return goToBrainrot(pos, slot)
end
_G._tuff_doTP = function(pos, _, _, slot)
    return goToBrainrot(pos, slot)
end

_G.MonsterSetTPMode = function(mode)
    mode = tostring(mode or "flash"):lower()
    if mode ~= "clone" and mode ~= "flash" then mode = "flash" end
    _G.MonsterTPMode = mode
    if type(_G.MonsterCfg) == "table" then
        _G.MonsterCfg.tpMode = mode
    end
    pcall(function()
        if writefile and game:GetService("HttpService") then
            -- best-effort; full save via existing saveTpSettings
        end
    end)
    return mode
end

local _Stats = game:GetService("Stats")
local function _pingMs()
    local ok, p = pcall(function() return LP:GetNetworkPing() * 1000 end)
    if ok and type(p) == "number" and p > 0 then return p end
    local ok2, p2 = pcall(function()
        return _Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    if ok2 and type(p2) == "number" and p2 > 0 then return p2 end
    return 0
end
_G.MonsterPingMs = _pingMs
local function _pingAdjustSpeed(spd)
    local thresh = tonumber(_G.MonsterPingThresh) or 170
    local capped = tonumber(_G.MonsterHighPingSpeed) or 400
    if _pingMs() >= thresh and spd > capped then return capped end
    return spd
end

local function _inVoid(hrp)
    if not hrp or not hrp.Parent then return true end
    local voidY = tonumber(_G.MonsterVoidY) or -50
    return hrp.Position.Y < voidY
end
local function _waitOutOfVoid(timeout)
    local t0 = os.clock()
    local good = 0
    while os.clock() - t0 < (timeout or 12) do
        if _G.MonsterTPStop then return false end
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp and hrp.Parent and not _inVoid(hrp) and math.abs(hrp.AssemblyLinearVelocity.Y) < 12 then
            good += 1
            if good >= 4 then return true end
        else
            good = 0
        end
        RunService.Heartbeat:Wait()
    end
    return false
end

do
    local lastSafe = nil
    local recovering = false
    local _lastVoidCheck = 0
    RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
        if _G.MonsterVoidRecover == false then return end
        local now = os.clock()
        if now - _lastVoidCheck < 0.1 then return end
        _lastVoidCheck = now
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp or not hrp.Parent then return end
        local voidY = tonumber(_G.MonsterVoidY) or -50
        if hrp.Position.Y >= voidY then
            if math.abs(hrp.AssemblyLinearVelocity.Y) < 40 then
                lastSafe = hrp.Position
            end
            return
        end
        if recovering or not lastSafe then return end
        recovering = true
        task.spawn(function()
            local delay = tonumber(_G.MonsterVoidRecoverDelay) or 1
            task.wait(delay)
            local vy = tonumber(_G.MonsterVoidY) or -50
            local tries = 0
            while tries < 80 do
                local c = LP.Character
                local h = c and c:FindFirstChild("HumanoidRootPart")
                if not h or not h.Parent then break end
                if h.Position.Y >= vy and math.abs(h.AssemblyLinearVelocity.Y) < 18 then
                    break
                end
                if lastSafe then
                    pcall(function()
                        h.AssemblyLinearVelocity = Vector3.zero
                        h.AssemblyAngularVelocity = Vector3.zero
                        h.CFrame = CFrame.new(lastSafe + Vector3.new(0, 5, 0))
                    end)
                end
                tries = tries + 1
                RunService.Heartbeat:Wait()
            end
            recovering = false
        end)
    end))
end

local isTeleporting = false

local function cframeStepThrough(hrp, waypoints, stepSize)
    if not hrp or not hrp.Parent or #waypoints == 0 then return end
    stepSize = stepSize or 24
    local lockY = hrp.Position.Y
    vizPath(hrp.Position, waypoints)
    local wpIdx = 1
    local deadline = os.clock() + 10
    local _lastFire = 0
    while hrp and hrp.Parent and os.clock() < deadline do
        if _G.MonsterTPStop then break end
        do
            local char = hrp.Parent
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and char and not char:FindFirstChild("Grapple Hook") then
                local g = findGrapple()
                if g then pcall(function() hum:EquipTool(g) end) end
            end
            if os.clock() - _lastFire > 0.3 then
                _lastFire = os.clock()
                if char and char:FindFirstChild("Grapple Hook") then
                    _G.XenFireGrapple2()
                end
            end
        end
        local target = waypoints[wpIdx]
        local flat = Vector3.new(target.X - hrp.Position.X, 0, target.Z - hrp.Position.Z)
        local mag = flat.Magnitude
        if mag < 2 then
            wpIdx = wpIdx + 1
            if wpIdx > #waypoints then break end
            RunService.Heartbeat:Wait()
        else
            local hop = math.min(stepSize, mag)
            local nextPos = hrp.Position + flat.Unit * hop
            local _, y = hrp.CFrame:ToEulerAnglesYXZ()
            hrp.CFrame = CFrame.new(Vector3.new(nextPos.X, lockY, nextPos.Z)) * CFrame.Angles(0, y, 0)
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
            task.wait(hop / math.clamp(tonumber(_G.MonsterCFrameSpeed) or _G.MonsterCfg.cframeSpeed, 60, 900))
        end
    end
    do
        local hum = hrp and hrp.Parent and hrp.Parent:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum:UnequipTools() end) end
        task.wait(0.05)
        equipCarpet()
    end
    if hrp and hrp.Parent then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end
end


-- ═══════════════════════════════════════════════════════════
-- MONSTER TP ENGINE — Shadow-style grapple + Flash/Clone entry
-- Gear toggle: _G.MonsterTPMode = "flash" | "clone"
-- ═══════════════════════════════════════════════════════════
do
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UIS = game:GetService("UserInputService")
    local LP = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")

    -- Shadow grapple helpers (ported)
    getgenv().ShadowGrappleTrack = getgenv().ShadowGrappleTrack or function(tool, char)
        local g = getgenv()
        local eq = g.ShadowGrappleEq
        if not eq then
            eq = setmetatable({}, { __mode = "k" })
            g.ShadowGrappleEq = eq
        end
        local st = eq[tool]
        if not st then
            st = { t = (char and tool.Parent == char) and os.clock() or 0 }
            eq[tool] = st
            tool.AncestryChanged:Connect(function()
                local p = tool.Parent
                st.t = (p and p:FindFirstChildOfClass("Humanoid")) and os.clock() or 0
            end)
        end
        return st
    end

    getgenv().ShadowGrappleCalc = getgenv().ShadowGrappleCalc or function(hrp, char)
        local g = getgenv()
        local dir, dist
        local aim = g.ShadowGrappleAim
        if typeof(aim) == "Vector3" then
            local d = aim - hrp.Position
            d = Vector3.new(d.X, 0, d.Z)
            if d.Magnitude > 1 then
                dir = d.Unit
                dist = d.Magnitude
            end
        end
        if not dir then
            local l = hrp.CFrame.LookVector
            dir = Vector3.new(l.X, 0, l.Z)
            dir = (dir.Magnitude > 0.01) and dir.Unit or Vector3.new(0, 0, -1)
        end
        local reach = math.clamp((dist or 14) - 10, 11.5, 14)
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Exclude
        rp.FilterDescendantsInstances = { char }
        local hitPos, hitInst
        local hit = workspace:Raycast(hrp.Position, dir * reach, rp)
        if hit and (hit.Position - hrp.Position).Magnitude >= 11.5 then
            hitPos, hitInst = hit.Position, hit.Instance
        end
        if not hitPos then
            local probe = hrp.Position + dir * reach
            local down = workspace:Raycast(probe + Vector3.new(0, 10, 0), Vector3.new(0, -25, 0), rp)
            hitPos = down and down.Position or (probe - Vector3.new(0, 3, 0))
            hitInst = down and down.Instance
        end
        return hitPos, hitInst, dist
    end

    getgenv().ShadowFireGrapple = getgenv().ShadowFireGrapple or function(tool, hrp)
        if getgenv().ShadowNoGrapple then return false end
        if not (tool and hrp and hrp.Parent) then return false end
        local char = hrp.Parent
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return false end
        local g = getgenv()
        local function onCd()
            local v = tool:GetAttribute("CooldownTime")
            return type(v) == "number" and v > 0
        end
        if onCd() then return true end
        local st = g.ShadowGrappleTrack(tool, char)
        if tool.Parent ~= char then
            pcall(hum.EquipTool, hum, tool)
            local t = os.clock() + 1
            while tool.Parent ~= char and os.clock() < t do
                RunService.Heartbeat:Wait()
            end
        end
        if tool.Parent ~= char then return false end
        if st.t == 0 then st.t = os.clock() end
        local waitReady = (g.ShadowGrappleReadyT or 0.27) - (os.clock() - st.t)
        if waitReady > 0 then task.wait(waitReady) end
        if tool.Parent ~= char then
            pcall(hum.EquipTool, hum, tool)
            task.wait(0.3)
        end
        local aimPos, aimInst = g.ShadowGrappleCalc(hrp, char)
        local pm = g.ShadowPM
        if pm == nil then
            local ok, mod = pcall(require, RS.Packages.PlayerMouse)
            pm = (ok and type(mod) == "table") and mod or false
            g.ShadowPM = pm
        end
        if pm then
            pm.Hit = CFrame.new(aimPos)
            pm.Target = aimInst or workspace.Terrain
        end
        pcall(tool.Activate, tool)
        local t0 = os.clock()
        while os.clock() - t0 < 0.35 and not onCd() do
            RunService.Heartbeat:Wait()
        end
        g.ShadowGrappleLastOk = onCd()
        return true
    end

    local isTeleporting = false
    local CARPET_NAMES = { "Flying Carpet", "Waverider", "Santa's Sleigh", "Witch's Broom", "Cupid's Wings", "Skeleton Dragon", "Flying Bee" }
    local FLASH_NAMES = { "Flash", "Super Flash", "Speed Coil", "Lightning" }

    local function findTool(name)
        local char = LP.Character
        local bp = LP:FindFirstChild("Backpack")
        local t = (char and char:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))
        return (t and t:IsA("Tool")) and t or nil
    end

    local function findAny(list)
        for _, n in ipairs(list) do
            local t = findTool(n)
            if t then return t, n end
        end
        return nil, nil
    end

    local function equipTool(tool)
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (tool and hum) then return false end
        if tool.Parent == char then return true end
        pcall(function() hum:EquipTool(tool) end)
        local t0 = os.clock()
        while tool.Parent ~= char and os.clock() - t0 < 1 do
            RunService.Heartbeat:Wait()
        end
        return tool.Parent == char
    end

    local function fireGrappleToward(worldPos)
        getgenv().ShadowGrappleAim = worldPos
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local tool = findTool("Grapple Hook")
        if not tool then
            local bp = LP:FindFirstChild("Backpack")
            tool = bp and bp:FindFirstChild("Grapple Hook")
        end
        if not (tool and hrp) then return false end
        return getgenv().ShadowFireGrapple(tool, hrp)
    end

    -- Clone entry (Shadow Quantum Cloner pattern)
    local function doCloneEntry()
        if tostring(_G.MonsterTPMode or "flash"):lower() ~= "clone" then
            return false
        end
        local char = LP.Character
        if not char then return false end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return false end
        local cloner = findTool("Quantum Cloner")
        if not cloner then return false end
        local startPos = hrp.Position
        if not equipTool(cloner) then return false end
        task.wait(0.08)
        local pg = LP:FindFirstChild("PlayerGui")
        local frames = pg and pg:FindFirstChild("ToolsFrames")
        local qc = frames and frames:FindFirstChild("QuantumCloner")
        local btn = qc and qc:FindFirstChild("TeleportToClone")
        task.wait(0.10)
        -- Do not activate Quantum Cloner here: that creates a fresh clone.
        -- Clone TP only requests one teleport to the clone He already placed.
        if not (btn and btn:IsA("GuiButton")) then return false end
        pcall(function()
            if firesignal then firesignal(btn.Activated) end
        end)
        btn.Visible = true
        local t0 = os.clock()
        local moved = false
        while os.clock() - t0 < 1.2 do
            RunService.Heartbeat:Wait()
            if hrp.Parent and (hrp.Position - startPos).Magnitude > 1.5 then
                moved = true
                break
            end
        end
        return moved
    end

    -- Flash entry: equip flash-like tool and activate
    local function doFlashEntry()
        local tool = findAny(FLASH_NAMES)
        if not tool then
            -- fallback: try carpet as mobility after grapple
            tool = select(1, findAny(CARPET_NAMES))
        end
        if not tool then return false end
        if not equipTool(tool) then return false end
        pcall(function() tool:Activate() end)
        task.wait(0.12)
        return true
    end

    local function equipCarpet()
        local tool = select(1, findAny(CARPET_NAMES))
        if tool then return equipTool(tool) end
        return false
    end

    local function velMoveTo(targetPos, speed, timeout)
        speed = tonumber(speed) or 80
        timeout = timeout or 8
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return false end
        local t0 = os.clock()
        while os.clock() - t0 < timeout do
            if _G.MonsterTPStop then return false end
            char = LP.Character
            hrp = char and char:FindFirstChild("HumanoidRootPart")
            hum = char and char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum or hum.Health <= 0 then return false end
            local to = targetPos - hrp.Position
            local flat = Vector3.new(to.X, 0, to.Z)
            local dist = flat.Magnitude
            if dist < 4 then
                hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
                return true
            end
            local dir = flat.Unit
            local nearSpeed = tonumber(_G.MonsterCloseSpeed) or 70
            local useSpeed = (dist < 100) and nearSpeed or speed
            local vy = hrp.AssemblyLinearVelocity.Y
            if vy > 40 or vy < -40 then vy = 0 end
            -- gentle rise if target is above
            local yOff = targetPos.Y - hrp.Position.Y
            if yOff > 3 then
                vy = math.clamp(yOff * 2.5, 8, 40)
            elseif yOff < -6 then
                vy = math.clamp(yOff * 1.5, -25, -4)
            end
            hrp.AssemblyLinearVelocity = Vector3.new(dir.X * useSpeed, vy, dir.Z * useSpeed)
            if hum.WalkSpeed < 16 then
                pcall(function() hum.WalkSpeed = 16 end)
            end
            RunService.Heartbeat:Wait()
        end
        return false
    end

    local function pickTargetPet()
        local pets
        if type(scanAllPets) == "function" then
            local ok, r = pcall(scanAllPets)
            if ok and type(r) == "table" then pets = r end
        end
        if not pets or #pets == 0 then return nil end
        local lock = _G.MonsterStealTargetUID
        if type(lock) == "string" and lock ~= "" and type(_petUid) == "function" then
            for _, p in ipairs(pets) do
                if _petUid(p) == lock and not p.conveyor then return p end
            end
        end
        if _G.MonsterStealMode == "nearest" then
            local char = LP.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local best, bestD
                for _, p in ipairs(pets) do
                    if not p.conveyor and p.position then
                        local d = (p.position - hrp.Position).Magnitude
                        if not bestD or d < bestD then best, bestD = p, d end
                    end
                end
                if best then return best end
            end
        end
        -- priority / highest
        local prio, best
        for _, p in ipairs(pets) do
            if not p.conveyor then
                if p._pri and (not prio or p._pri < prio._pri) then prio = p end
                if not best or (p.mps or 0) > (best.mps or 0) then best = p end
            end
        end
        return prio or best or pets[1]
    end

    local function doVelocityTP(forceGrapple)
        if isTeleporting then return end
        isTeleporting = true
        _G.MonsterTPStop = false
        local ok, err = pcall(function()
            local char = LP.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum then return end

            local pet = pickTargetPet()
            if not pet or not pet.position then
                if UI and UI.notify then pcall(UI.notify, "MONSTER TP", "no target", true) end
                return
            end
            local dest = pet.position
            if UI and UI.notify then
                pcall(UI.notify, "MONSTER TP", tostring(pet.name or "target"))
            end

            local mode = tostring(_G.MonsterTPMode or "flash"):lower()

            if mode == "flash" then
                -- Flash: aim at brainrot and activate flash tool — no clone, no cooldown wait
                local look
                do
                    local flat = Vector3.new(dest.X - hrp.Position.X, 0, dest.Z - hrp.Position.Z)
                    if flat.Magnitude > 1 then look = flat.Unit end
                end
                if type(_G.MonsterHazFlash) == "function" then
                    pcall(_G.MonsterHazFlash, pet.slot, look)
                else
                    doFlashEntry()
                end
                -- brief settle only; do not run long velocity path
                task.wait(0.08)
                char = LP.Character
                hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    hrp.AssemblyLinearVelocity = Vector3.zero
                    hrp.AssemblyAngularVelocity = Vector3.zero
                end
                return
            end

            -- Clone path (unchanged)
            fireGrappleToward(dest)
            task.wait(0.15)

            local cloned = doCloneEntry()
            if not cloned then
                equipCarpet()
            end
            task.wait(tonumber(_G.LandingDelay) or 0.35)

            if _G.MonsterTPStop then return end

            local speed = tonumber(_G.TPVelocity) or tonumber(_G.MonsterCFrameSpeed) or 80
            velMoveTo(dest, speed, 10)

            char = LP.Character
            hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                hrp.AssemblyAngularVelocity = Vector3.zero
            end
        end)
        if not ok then
            warn("[MONSTER TP]", err)
        end
        isTeleporting = false
    end

    local function manualFullTP()
        task.spawn(function()
            doVelocityTP(true)
        end)
    end

    _G.MonsterStartSideTP = manualFullTP
    _G.doVelocityTP = doVelocityTP
end



do
    local VK_XBUTTON1, VK_XBUTTON2 = 0x05, 0x06
    local function _norm(s)
        if type(s) ~= "string" or s == "" then return nil end
        if string.find(s, ":", 1, true) then return s end
        return "Key:" .. s
    end
    _G._stpNormBind = _norm
    _G._stpBindPretty = function(s)
        local n = _norm(s); if not n then return "NONE" end
        local kind, name = string.match(n, "^([^:]+):(.+)$")
        if kind == "Mouse" then
            local map = { MouseButton1="MB1", MouseButton2="MB2", MouseButton3="MB3",
                          MouseButton4="MB4", XButton1="MB4", MouseButton5="MB5", XButton2="MB5" }
            return map[name] or name
        end
        return name or n
    end
    local function _isMouseBtn(input)
        local nm = input.UserInputType and input.UserInputType.Name
        return nm == "MouseButton1" or nm == "MouseButton2" or nm == "MouseButton3"
            or nm == "MouseButton4" or nm == "MouseButton5"
    end
    _G._stpIsMouseBtn = _isMouseBtn
    _G._stpInputMatches = function(input, bind)
        bind = _norm(bind); if not bind then return false end
        local kind, name = string.match(bind, "^([^:]+):(.+)$")
        if kind == "Key" then
            return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == name
        elseif kind == "Mouse" then
            return input.UserInputType.Name == name
        end
        return false
    end
    local function _vkDown(vk)
        for _, fn in ipairs({ iskeydown, iskeypressed }) do
            if typeof(fn) == "function" then local ok, r = pcall(fn, vk); if ok and r then return true end end
        end
        if typeof(getkeystate) == "function" then
            local ok, r = pcall(getkeystate, vk)
            if ok then
                if r == true then return true end
                if type(r) == "number" and (r < 0 or (bit32 and bit32.band(r, 0x8000) ~= 0)) then return true end
            end
        end
        return false
    end
    local function _sideDown(side)
        local name = "MouseButton" .. tostring(side)
        local ok, uit = pcall(function() return Enum.UserInputType[name] end)
        if ok and uit then local ok2, p = pcall(function() return UIS:IsMouseButtonPressed(uit) end); if ok2 and p then return true end end
        local okk, kc = pcall(function() return Enum.KeyCode[name] end)
        if okk and kc then
            local ok2, p = pcall(function() return UIS:IsKeyDown(kc) end); if ok2 and p then return true end
            if typeof(iskeydown) == "function" then local ok3, p3 = pcall(iskeydown, kc); if ok3 and p3 then return true end end
        end
        return _vkDown(side == 5 and VK_XBUTTON2 or VK_XBUTTON1)
    end
    _G._stpSideDown = _sideDown
    _G._stpBindIsSide = function(bind, side)
        bind = _norm(bind); if not bind then return false end
        local want = "Mouse:MouseButton" .. tostring(side)
        if bind == want then return true end
        if side == 4 and (bind == "Mouse:XButton1" or bind == "Mouse:MB4") then return true end
        if side == 5 and (bind == "Mouse:XButton2" or bind == "Mouse:MB5") then return true end
        return false
    end

    local prev4, prev5 = false, false
    local function _onSide(side)
        if _G._stp_listening then return end
        if _G._stpBindIsSide(_norm(_G._stp_tpKeyName) or "Key:T", side) then
            task.spawn(function() if _G.MonsterStartSideTP then pcall(_G.MonsterStartSideTP) end end)
        end
        if _G.MonsterNearestKey and _G._stpBindIsSide(_G.MonsterNearestKey, side) and _G._stpFireNearKey then
            pcall(_G._stpFireNearKey)
        end
    end
    RunService.Heartbeat:Connect(function()

        local tp = _norm(_G._stp_tpKeyName) or "Key:T"
        local nk = _G.MonsterNearestKey
        local n4 = _G._stpBindIsSide(tp, 4) or (nk ~= nil and _G._stpBindIsSide(nk, 4))
        local n5 = _G._stpBindIsSide(tp, 5) or (nk ~= nil and _G._stpBindIsSide(nk, 5))
        if not (n4 or n5) then prev4, prev5 = false, false; return end
        local d4 = n4 and _sideDown(4) or false
        local d5 = n5 and _sideDown(5) or false
        if d4 and not prev4 then _onSide(4) end
        if d5 and not prev5 then _onSide(5) end
        prev4, prev5 = d4, d5
    end)

    _G._stpListenBind = function(setBind, onDone)
        if _G._stp_listening then return end
        _G._stp_listening = true
        task.spawn(function()
            while UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
                or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
                or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton3)
                or _sideDown(4) or _sideDown(5) do task.wait() end
            local done = false
            local function finish(b)
                if done then return end
                done = true; _G._stp_listening = false
                if b then setBind(b) end
                if onDone then pcall(onDone, b) end
            end
            local conn
            conn = UIS.InputBegan:Connect(function(input, gp)
                if done then return end
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    if gp then return end
                    local nm = input.KeyCode.Name
                    if conn then conn:Disconnect() end
                    if nm == "Escape" then finish(nil) else finish("Key:" .. nm) end
                elseif _isMouseBtn(input) then
                    if conn then conn:Disconnect() end
                    finish("Mouse:" .. input.UserInputType.Name)
                end
            end)
            local p4, p5 = _sideDown(4), _sideDown(5)
            while not done and _G._stp_listening do
                local d4, d5 = _sideDown(4), _sideDown(5)
                if d4 and not p4 then if conn then conn:Disconnect() end; finish("Mouse:MouseButton4"); break end
                if d5 and not p5 then if conn then conn:Disconnect() end; finish("Mouse:MouseButton5"); break end
                p4, p5 = d4, d5
                task.wait()
            end
            if conn then pcall(function() conn:Disconnect() end) end
        end)
    end

    UIS.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if _G._stp_listening then return end
        local want = _norm(_G._stp_tpKeyName) or "Key:T"
        if _G._stpBindIsSide(want, 4) or _G._stpBindIsSide(want, 5) then return end
        if _G._stpInputMatches(input, want) then
            task.spawn(function() if _G.MonsterStartSideTP then pcall(_G.MonsterStartSideTP) end end)
        end
    end)
end

task.spawn(function() pcall(loadModules) pcall(loadNet) end)

_G.MonsterChannelsReady = false
task.spawn(function()
    local _t0 = os.clock()
    repeat
        pcall(loadModules)
        local Plots = workspace:FindFirstChild("Plots")
        if Plots then
            local kids = Plots:GetChildren()
            if #kids > 0 then
                local all = true
                for _, p in ipairs(kids) do
                    if not getPlotChannel(p.Name) then all = false break end
                end
                if all then _G.MonsterChannelsReady = true return end
            end
        end
        RunService.Heartbeat:Wait()
    until os.clock() - _t0 > 25
end)

task.spawn(function()
    local char = LP.Character or LP.CharacterAdded:Wait()
    char:WaitForChild("HumanoidRootPart", 10)
    char:WaitForChild("Humanoid", 10)
    pcall(loadModules); pcall(loadNet)
    if _G.MonsterAutoTP ~= false then
        task.spawn(function()
            local _tw = os.clock()
            while os.clock() - _tw < 12 do
                for _, n in ipairs(CARPET_NAMES) do
                    if findTool(n) then break end -- TP stripped
                end
                task.wait(0.05)
            end
        end)
    end
    local function _allChannelsReady()
        local Plots = workspace:FindFirstChild("Plots")
        if not Plots then return false end
        local kids = Plots:GetChildren()
        if #kids == 0 then return false end
        for _, plot in ipairs(kids) do
            if not getPlotChannel(plot.Name) then return false end
        end
        return true
    end
    local _t0 = os.clock()
    local _lastN, _lastTop = -1, nil
    repeat
        if _allChannelsReady() then
            local ok, pets = pcall(scanAllPets)
            if ok and pets and #pets > 0 then
                local top = tostring(pets[1].plot) .. "_" .. tostring(pets[1].slot)
                if #pets == _lastN and top == _lastTop then break end
                _lastN, _lastTop = #pets, top
                task.wait(tonumber(_G.MonsterScanSettle) or 0.06)
            else
                RunService.Heartbeat:Wait()
            end
        else
            RunService.Heartbeat:Wait()
        end
    until os.clock() - _t0 > 12
    do
        local _d = tonumber(_G._stp_tpDelay) or tonumber(_G.TPDelay) or _G.MonsterCfg.tpDelay
        if _d > 0 then task.wait(_d) end
    end
    if _G.MonsterAutoTP == false then return end
    do
        local _tw = os.clock()
        local function _carpetEquipped()
            local c = LP.Character
            if not c then return false end
            for _, n in ipairs(CARPET_NAMES) do
                local t = c:FindFirstChild(n)
                if t and t:IsA("Tool") then return true end
            end
            return false
        end
        while not _carpetEquipped() and os.clock() - _tw < 12 do
            task.wait(0.05)
        end
    end
    pcall(function() if _G.doVelocityTP then _G.doVelocityTP(true) end end)
end)

task.spawn(function()
    local Players = game:GetService("Players")
    while not Players.LocalPlayer do task.wait() end
    local pets
    local t0 = os.clock()
    repeat
        task.wait(0.5)
        local ok, r = pcall(scanAllPets)
        if ok and type(r) == "table" then pets = r end
    until (pets and #pets > 0) or os.clock() - t0 > 25
    if not pets then return end
    local hasPrio = false
    for _, p in ipairs(pets) do if p._pri then hasPrio = true break end end
    if not hasPrio then return end
    local sid = tostring(_G.MonsterPrioritySoundID or ""):match("%d+")
    if not sid then return end
    -- known-unapproved assets in this game: skip silently so console stays clean
    local BLOCKED = { ["107780313531826"]=true, ["117037466554091"]=true, ["183434101"]=true }
    if BLOCKED[sid] then return end
    pcall(function()
        local snd = Instance.new("Sound")
        -- guard: only assign SoundId if the asset might resolve; Loaded fires only on success
        snd.SoundId = "rbxassetid://" .. sid
        snd.Volume = 1
        snd.Parent = game:GetService("SoundService")
        snd:Play()
        game:GetService("Debris"):AddItem(snd, 6)
    end)
end)

do
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP = Players.LocalPlayer
    local PG = LP:WaitForChild("PlayerGui")

    local function notify(t, m)
        UI.notify(t, m)
    end

    local function diag()
        pcall(loadModules)
        local Plots = workspace:FindFirstChild("Plots")
        local nPlots = Plots and #Plots:GetChildren() or 0
        local nCh, nOwn, nAl = 0,0,0
        if Plots then
            for _, plot in ipairs(Plots:GetChildren()) do
                local ch = getPlotChannel(plot.Name)
                if ch then
                    nCh = nCh + 1
                    if ownerInGame(ch) then nOwn = nOwn + 1 end
                    if channelGet(ch, "AnimalList") then nAl = nAl + 1 end
                end
            end
        end
        local ok, pets = pcall(scanAllPets)
        local nPets = (ok and pets and #pets) or 0
        local msg = string.format("plots=%d ch=%d owner=%d animals=%d PETS=%d", nPlots, nCh, nOwn, nAl, nPets)
        notify("SCAN DIAG", msg)
        print("[TP TEST] " .. msg)
        if nPets > 0 and pets[1] then
            print("[TP TEST] top=", pets[1].name, pets[1].plot, pets[1].slot)
        end
        return nPets
    end

    local function findStealPrompt(pet)
        if not pet then return nil end
        if pet.plot and pet.slot then
            local plots = workspace:FindFirstChild("Plots")
            local plot = plots and plots:FindFirstChild(pet.plot)
            local podiums = plot and plot:FindFirstChild("AnimalPodiums")
            local podium = podiums and podiums:FindFirstChild(tostring(pet.slot))
            if podium then
                local base = podium:FindFirstChild("Base")
                local spawn = base and base:FindFirstChild("Spawn")
                local attach = spawn and spawn:FindFirstChild("PromptAttachment")
                if attach then
                    for _, p in ipairs(attach:GetChildren()) do
                        if p:IsA("ProximityPrompt") then return p end
                    end
                end
                for _, d in ipairs(podium:GetDescendants()) do
                    if d:IsA("ProximityPrompt") then return d end
                end
            end
        end
        return nil
    end

    local InternalStealCache = {}
    local STEAL_HOLD_DURATION = 1.3
    local STEAL_PROXIMITY = 57
    local _stealHoldStart, _stealHoldActive = 0, false
    local _stealHoldGen = 0
    local _holdPrompt, _holdTargetUid = nil, nil
    local _stealTarget, _stealArmedAt = nil, 0
    local _stealLastScan, _autoLastScan = 0, 0

    local _lastTargetPick, _lastPickUid = 0, nil

    local function _promptWorldPos(prompt)
        if not prompt then return nil end
        local pp = prompt.Parent
        if pp and pp:IsA("BasePart") then return pp.Position end
        if pp and pp.Parent and pp.Parent:IsA("BasePart") then return pp.Parent.Position end
        return nil
    end

    local function _nearestDist(pet, myPos)
        if not pet or not myPos then return math.huge end
        local pos = pet.position
        if not pos then
            pos = _promptWorldPos(findStealPrompt(pet))
        end
        if not pos then return math.huge end
        local dx, dz = pos.X - myPos.X, pos.Z - myPos.Z
        return math.sqrt(dx * dx + dz * dz)
    end

    local function abortStealHold()
        if not _stealHoldActive and not _holdPrompt then return end
        _stealHoldGen += 1
        _stealHoldActive = false
        local prompt = _holdPrompt
        _holdPrompt, _holdTargetUid = nil, nil
        if prompt and InternalStealCache[prompt] then
            local data = InternalStealCache[prompt]
            for _, fn in ipairs(data.holdEndCallbacks or {}) do
                task.spawn(fn)
            end
            data.ready = true
        end
    end

    local stealBarSg, stealBarFill, stealBarTitle, stealBarPct

    local _currentTargetName = nil
    local function ensureStealBar()
        if stealBarSg and stealBarSg.Parent then return end
        local old = PG:FindFirstChild("LeanStealBar")
        if old then old:Destroy() end
        stealBarSg = Instance.new("ScreenGui")
        stealBarSg.Name = "LeanStealBar"
        stealBarSg.ResetOnSpawn = false
        stealBarSg.IgnoreGuiInset = true
        stealBarSg.DisplayOrder = 120
        stealBarSg.Parent = PG
        local wrap = Instance.new("Frame", stealBarSg)
        wrap.Name = "Wrap"
        wrap.AnchorPoint = Vector2.new(0.5, 1)

        wrap.Position = UDim2.new(0.5, 0, 1, -150)
        wrap.Size = UDim2.new(0, 340, 0, 46)
        wrap.BackgroundColor3 = UI.C.PANEL
        wrap.BorderSizePixel = 0
        UI.corner(wrap, 8); UI.stroke(wrap)
        stealBarTitle = UI.label({ parent = wrap, pos = UDim2.new(0, 10, 0, 4), size2 = UDim2.new(1, -70, 0, 16),
            bold = true, size = 12, text = "STEAL" })
        stealBarPct = UI.label({ parent = wrap, pos = UDim2.new(1, -60, 0, 4), size2 = UDim2.new(0, 50, 0, 16),
            bold = true, size = 12, color = UI.C.ACCENT2, align = Enum.TextXAlignment.Right, text = "0%" })
        local track = Instance.new("Frame", wrap)
        track.Position = UDim2.new(0, 10, 0, 26)
        track.Size = UDim2.new(1, -20, 0, 10)
        track.BackgroundColor3 = UI.C.TRACK
        track.BorderSizePixel = 0
        UI.corner(track, 5)
        stealBarFill = Instance.new("Frame", track)
        stealBarFill.Size = UDim2.new(0, 0, 1, 0)
        stealBarFill.BackgroundColor3 = UI.C.ACCENT
        stealBarFill.BorderSizePixel = 0
        UI.corner(stealBarFill, 5)
        stealBarSg.Enabled = true
    end
    local function showStealBar(name, pct)
        pcall(function()
            ensureStealBar()
            pct = math.clamp(tonumber(pct) or 0, 0, 1)
            stealBarSg.Enabled = true
            stealBarTitle.Text = "STEAL  " .. tostring(name or "")
            stealBarPct.Text = tostring(math.floor(pct * 100 + 0.5)) .. "%"
            stealBarFill.Size = UDim2.new(pct, 0, 1, 0)
        end)
    end
    local function setStealBarPct(pct)
        if not stealBarSg or not stealBarSg.Enabled then return end
        pcall(function()
            pct = math.clamp(tonumber(pct) or 0, 0, 1)
            stealBarPct.Text = tostring(math.floor(pct * 100 + 0.5)) .. "%"
            stealBarFill.Size = UDim2.new(pct, 0, 1, 0)
        end)
    end

    local function hideStealBar()
        pcall(function()
            ensureStealBar()
            stealBarSg.Enabled = true
            stealBarTitle.Text = _currentTargetName and ("STEAL  " .. _currentTargetName) or "STEAL"
            stealBarPct.Text = "0%"
            stealBarFill.Size = UDim2.new(0, 0, 1, 0)
        end)
    end

    task.defer(hideStealBar)

    do
        local RAGBAR_STATES = {
            [Enum.HumanoidStateType.Physics]     = true,
            [Enum.HumanoidStateType.Ragdoll]     = true,
            [Enum.HumanoidStateType.FallingDown] = true,
            [Enum.HumanoidStateType.GettingUp]   = true,
        }
        local RAG_RED     = UI.C.DANGER
        local RAG_ORANGE  = Color3.fromRGB(255, 160, 60)
        local STEAL_GREEN = UI.C.ACCENT
        local PCT_GREEN   = UI.C.ACCENT2
        local ragBarOn, ragLastEnd, ragTotal = false, nil, nil
        RunService.RenderStepped:Connect(function()
            local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            local endTime = hum and LP:GetAttribute("RagdollEndTime")
            local left = endTime and (endTime - workspace:GetServerTimeNow()) or nil
            local isRag = hum and (RAGBAR_STATES[hum:GetState()] or (left and left > 0))
            if isRag then
                ensureStealBar()
                ragBarOn = true
                stealBarSg.Enabled = true
                stealBarFill.BackgroundColor3 = RAG_RED
                stealBarPct.TextColor3 = RAG_ORANGE
                if left and left > 0 then

                    if endTime ~= ragLastEnd then ragLastEnd = endTime; ragTotal = left end
                    local p = math.clamp(left / math.max(ragTotal or left, 0.1), 0, 1)
                    stealBarTitle.Text = string.format("RAGDOLL - %.1fs", left)
                    stealBarPct.Text   = string.format("%.1fs", left)
                    stealBarFill.Size  = UDim2.new(p, 0, 1, 0)
                else
                    stealBarTitle.Text = "RAGDOLL"
                    stealBarPct.Text   = "..."
                    stealBarFill.Size  = UDim2.new(1, 0, 1, 0)
                end
            elseif ragBarOn then

                ragBarOn, ragLastEnd, ragTotal = false, nil, nil
                stealBarFill.BackgroundColor3 = STEAL_GREEN
                stealBarPct.TextColor3 = PCT_GREEN
                if not _stealHoldActive then hideStealBar() end
            end
        end)
    end

    local function buildStealCallbacks(prompt)
        if InternalStealCache[prompt] then return end
        if not prompt or not prompt.Parent then return end
        local data = { holdCallbacks = {}, triggerCallbacks = {}, holdEndCallbacks = {}, ready = true }
        local function grab(sig, into)
            local ok, conns = pcall(getconnections, sig)
            if ok and type(conns) == "table" then
                for _, c in ipairs(conns) do
                    if type(c.Function) == "function" then table.insert(into, c.Function) end
                end
            end
        end
        grab(prompt.PromptButtonHoldBegan, data.holdCallbacks)
        grab(prompt.Triggered, data.triggerCallbacks)
        grab(prompt.PromptButtonHoldEnded, data.holdEndCallbacks)
        if #data.holdCallbacks > 0 or #data.triggerCallbacks > 0 or #data.holdEndCallbacks > 0 then
            InternalStealCache[prompt] = data
        end
    end

    local function executeStealAsync(prompt, petName, targetUid)
        local data = InternalStealCache[prompt]
        if not data or not data.ready then return false end
        data.ready = false
        _stealHoldStart = tick()
        _stealHoldActive = true
        _holdPrompt = prompt
        _holdTargetUid = targetUid
        local gen = _stealHoldGen
        showStealBar(petName, 0)
        task.spawn(function()
            for _, fn in ipairs(data.holdCallbacks) do task.spawn(fn) end
            pcall(function()
                local _st = prompt:GetAttribute("State")
                if _st ~= nil and _st ~= "Steal" then
                    if not _G._monsterStealRemote and _G.MonsterGetRemote then
                        _G._monsterStealRemote = _G.MonsterGetRemote("RemoteEvent", "f40f7d9e-2f0d-4167-b250-899273f46874")
                    end
                    local r = _G._monsterStealRemote
                    if r then
                        local _t = workspace:GetServerTimeNow() + 124
                        r:FireServer(_t, "68c86eb7-eb7e-4b4d-96ae-cf7cd847c5b0")
                        r:FireServer(_t, "07b9cc25-2a1f-4a26-a0ec-f2fab578d8bd")
                    end
                end
            end)
            local hold = STEAL_HOLD_DURATION
            pcall(function()
                local hd = prompt.HoldDuration
                if type(hd) == "number" and hd > 0 then
                    hold = math.min(STEAL_HOLD_DURATION, hd + 0.03)
                end
            end)

            while true do
                if gen ~= _stealHoldGen then

                    data.ready = true
                    return
                end
                local el = tick() - _stealHoldStart

                local ragLeft = 0
                if _G.MonsterStealDuringRagdoll ~= false then
                    local rt = LP:GetAttribute("RagdollEndTime")
                    if rt then ragLeft = rt - workspace:GetServerTimeNow() end
                end
                if el >= hold and (ragLeft <= 0 or el > hold + 40) then break end
                setStealBarPct(math.min(el / hold, 1))
                RunService.Heartbeat:Wait()
            end
            if gen ~= _stealHoldGen then
                data.ready = true
                return
            end
            setStealBarPct(1)
            if prompt and prompt.Parent then
                for _, fn in ipairs(data.triggerCallbacks) do task.spawn(fn) end
            end
            for _, fn in ipairs(data.holdEndCallbacks) do task.spawn(fn) end
            if gen == _stealHoldGen then
                _stealHoldActive = false
                _holdPrompt, _holdTargetUid = nil, nil
            end
            task.wait(0.05)
            data.ready = true
            task.wait(0.2)
            if gen == _stealHoldGen then hideStealBar() end
        end)

        task.delay(STEAL_HOLD_DURATION + 0.6, function()
            if gen == _stealHoldGen then hideStealBar() end
        end)
        return true
    end

    local function timeUntilCanSteal()

        if LP:GetAttribute("Stealing") or LP:GetAttribute("IsTrading")
            or LP:GetAttribute("IsDuelSelecting") then
            return -1
        end
        local ragdoll = LP:GetAttribute("RagdollEndTime")
        if ragdoll then
            local r = ragdoll - workspace:GetServerTimeNow()
            if r > 0 then return r end
        end
        return 0
    end

    local stealOn = (_G.MonsterStealMode ~= nil)
    RunService.Heartbeat:Connect(function()
        if not stealOn then return end
        local now = os.clock()

        local _lockUid = _G.MonsterStealTargetUID
        local _lockChanged = (type(_lockUid) == "string" and _lockUid ~= "" and _lockUid ~= _lastPickUid)

        local _pickInterval = (_G.MonsterStealMode == "nearest") and 0.08 or 1.5
        local _needPick = (not _stealTarget) or _lockChanged or (now - _lastTargetPick) >= _pickInterval

        if _stealHoldActive and _G.MonsterStealMode ~= "nearest" and not _lockChanged then
            _needPick = false
        end
        if not LP:GetAttribute("Stealing") and _needPick and (now - _autoLastScan) >= 0.05 then
            _autoLastScan = now
            _lastTargetPick = now
            local char = LP.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local ok, pets = pcall(scanAllPets)
                if ok and pets and #pets > 0 then
                    local best

                    if type(_lockUid) == "string" and _lockUid ~= "" then
                        for _, p in ipairs(pets) do
                            if not p.conveyor and _petUid(p) == _lockUid then best = p; break end
                        end
                    end
                    if not best and _G.MonsterStealMode == "nearest" then
                        local myPos = hrp.Position
                        local bestD = math.huge
                        for _, p in ipairs(pets) do
                            if not p.conveyor then
                                local d = _nearestDist(p, myPos)
                                if d < bestD then bestD = d; best = p end
                            end
                        end
                    elseif not best then
                        for _, p in ipairs(pets) do if not p.conveyor then best = p; break end end
                    end
                    best = best or pets[1]
                    if best then
                        local newUid = _petUid(best)
                        local oldUid = _stealTarget and _petUid(_stealTarget)
                        local targetChanged = (type(newUid) == "string" and newUid ~= "" and newUid ~= oldUid)
                            or (type(newUid) == "string" and newUid ~= "" and _holdTargetUid and newUid ~= _holdTargetUid)

                        if targetChanged and _stealHoldActive then
                            abortStealHold()
                        end
                        _stealTarget = best
                        _stealArmedAt = now
                        _lastPickUid = _lockUid

                        if type(best.name) == "string" and best.name ~= "" then _currentTargetName = best.name end
                        if not _stealHoldActive then hideStealBar() end
                    end
                end
            end
        end
        local pet = _stealTarget
        if not pet then return end
        if _G.MonsterStealHold then return end

        if _stealHoldActive then return end
        if now - _stealLastScan < 0.067 then return end
        _stealLastScan = now
        local t = timeUntilCanSteal()
        if t == -1 then return end

        if _G.MonsterStealDuringRagdoll == false then
            if t > 0 and t > STEAL_HOLD_DURATION then return end
        end
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local prompt = findStealPrompt(pet)
        if not prompt or not prompt.Parent then return end
        local ppPos = _promptWorldPos(prompt)
        if ppPos and (hrp.Position - ppPos).Magnitude > STEAL_PROXIMITY then return end
        local oldMax
        pcall(function() oldMax = prompt.MaxActivationDistance end)
        pcall(function() prompt.MaxActivationDistance = math.huge end)
        buildStealCallbacks(prompt)
        if InternalStealCache[prompt] then
            executeStealAsync(prompt, pet.name, _petUid(pet))
        elseif fireproximityprompt then
            showStealBar(pet.name, 1)
            pcall(function() fireproximityprompt(prompt) end)
            task.delay(0.4, hideStealBar)
        end
        pcall(function() if oldMax ~= nil then prompt.MaxActivationDistance = oldMax end end)
    end)

    do
        local ESP_COLOR = Color3.fromRGB(220, 220, 220)
        local _espFolder, _espHl, _espBill, _espBeam, _espAtt0, _espAtt1
        local _espUid = nil

        local function clearStealEsp()
            if _espHl then pcall(function() _espHl:Destroy() end) end
            if _espBill then pcall(function() _espBill:Destroy() end) end
            if _espBeam then pcall(function() _espBeam:Destroy() end) end
            if _espAtt0 then pcall(function() _espAtt0:Destroy() end) end
            if _espAtt1 then pcall(function() _espAtt1:Destroy() end) end
            _espHl, _espBill, _espBeam, _espAtt0, _espAtt1 = nil, nil, nil, nil, nil
            _espUid = nil
        end

        local function ensureEspFolder()
            if _espFolder and _espFolder.Parent then return _espFolder end
            local old = workspace:FindFirstChild("MonsterStealESP")
            if old then old:Destroy() end
            _espFolder = Instance.new("Folder")
            _espFolder.Name = "MonsterStealESP"
            _espFolder.Parent = workspace
            return _espFolder
        end

        local function findEspAdornee(pet)
            if not pet or not pet.plot or not pet.slot then return nil, nil end
            local plots = workspace:FindFirstChild("Plots")
            local plot = plots and plots:FindFirstChild(pet.plot)
            local podiums = plot and plot:FindFirstChild("AnimalPodiums")
            local podium = podiums and podiums:FindFirstChild(tostring(pet.slot))
            if not podium then return nil, nil end
            for _, desc in ipairs(podium:GetDescendants()) do
                if desc:IsA("Model") and desc.Name ~= "Claim" and desc.Name ~= "Base" and desc.Name ~= "Decorations" then
                    local hasMesh = false
                    for _, c in ipairs(desc:GetDescendants()) do
                        if c:IsA("MeshPart") then hasMesh = true; break end
                    end
                    if hasMesh then
                        local part = desc.PrimaryPart or desc:FindFirstChildWhichIsA("BasePart", true)
                        if part then return desc, part end
                    end
                end
            end
            local base = podium:FindFirstChild("Base")
            local spawn = base and base:FindFirstChild("Spawn")
            if spawn and spawn:IsA("BasePart") then return podium, spawn end
            local part = podium:FindFirstChildWhichIsA("BasePart", true)
            return podium, part
        end

        local function syncStealEsp()
            if not stealOn or _G.MonsterStealMode == nil then
                clearStealEsp()
                return
            end
            local pet = _stealTarget
            if not pet then
                clearStealEsp()
                return
            end
            local char = LP.Character

            local hrp = char and (char.PrimaryPart or char:FindFirstChild("HumanoidRootPart"))
            if not hrp or not hrp.Parent then
                clearStealEsp()
                return
            end
            local model, part = findEspAdornee(pet)
            if not part or not part.Parent then
                clearStealEsp()
                return
            end
            local uid = _petUid(pet)
            local name = (type(pet.name) == "string" and pet.name ~= "" and pet.name)
                or _currentTargetName
                or "TARGET"
            local function fmtMps(v)
                v = tonumber(v) or 0
                if v >= 1e9 then return string.format("$%.1fB/s", v / 1e9) end
                if v >= 1e6 then return string.format("$%.1fM/s", v / 1e6) end
                if v >= 1e3 then return string.format("$%.1fK/s", v / 1e3) end
                return "$" .. tostring(math.floor(v)) .. "/s"
            end
            local moneyTxt = fmtMps(pet.mps)
            if _espUid ~= uid or not _espHl or not _espHl.Parent then
                clearStealEsp()
                _espUid = uid
                local folder = ensureEspFolder()

                local hl = Instance.new("Highlight")
                hl.Name = "StealESP"
                hl.Adornee = model or part
                hl.FillColor = ESP_COLOR
                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                hl.FillTransparency = 0.6
                hl.OutlineTransparency = 0
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.Parent = folder
                _espHl = hl

                local bill = Instance.new("BillboardGui")
                bill.Name = "StealESPName"
                bill.AlwaysOnTop = true
                bill.Size = UDim2.new(0, 240, 0, 52)
                bill.StudsOffset = Vector3.new(0, 5.5, 0)
                bill.MaxDistance = 500
                bill.Adornee = part
                bill.Parent = folder
                local tl = Instance.new("TextLabel")
                tl.Name = "Title"
                tl.BackgroundTransparency = 1
                tl.Position = UDim2.new(0, 0, 0, 0)
                tl.Size = UDim2.new(1, 0, 0, 26)
                tl.Font = UI.FONTB
                tl.TextSize = 20
                tl.TextColor3 = ESP_COLOR
                tl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                tl.TextStrokeTransparency = 0.35
                tl.Text = name
                tl.Parent = bill
                local ml = Instance.new("TextLabel")
                ml.Name = "Money"
                ml.BackgroundTransparency = 1
                ml.Position = UDim2.new(0, 0, 0, 26)
                ml.Size = UDim2.new(1, 0, 0, 24)
                ml.Font = UI.FONTB
                ml.TextSize = 16
                ml.TextColor3 = ESP_COLOR
                ml.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                ml.TextStrokeTransparency = 0.35
                ml.Text = moneyTxt
                ml.Parent = bill
                _espBill = bill

                local a0 = Instance.new("Attachment")
                a0.Name = "MonsterStealESP_A0"
                a0.Parent = hrp
                local a1 = Instance.new("Attachment")
                a1.Name = "MonsterStealESP_A1"
                a1.Parent = part
                local beam = Instance.new("Beam")
                beam.Name = "StealESP_Line"
                beam.Attachment0 = a0
                beam.Attachment1 = a1
                beam.Color = ColorSequence.new(ESP_COLOR)
                beam.Width0 = 0.18
                beam.Width1 = 0.12
                beam.FaceCamera = true
                beam.LightEmission = 0.85
                beam.Transparency = NumberSequence.new(0.15)
                beam.Segments = 10
                beam.Parent = folder
                _espAtt0, _espAtt1, _espBeam = a0, a1, beam
            else

                if _espAtt0 and _espAtt0.Parent ~= hrp then
                    if not pcall(function() _espAtt0.Parent = hrp end) then
                        local a0 = Instance.new("Attachment")
                        a0.Name = "MonsterStealESP_A0"; a0.Parent = hrp
                        _espAtt0 = a0
                        if _espBeam then pcall(function() _espBeam.Attachment0 = a0 end) end
                    end
                end
                if _espAtt1 and _espAtt1.Parent ~= part then
                    if not pcall(function() _espAtt1.Parent = part end) then
                        local a1 = Instance.new("Attachment")
                        a1.Name = "MonsterStealESP_A1"; a1.Parent = part
                        _espAtt1 = a1
                        if _espBeam then pcall(function() _espBeam.Attachment1 = a1 end) end
                    end
                    if _espBill then _espBill.Adornee = part end
                    if _espHl then _espHl.Adornee = model or part end
                end
                local title = _espBill and _espBill:FindFirstChild("Title")
                if title then title.Text = name end
                local money = _espBill and _espBill:FindFirstChild("Money")
                if money then money.Text = moneyTxt end
            end
        end

        RunService.Heartbeat:Connect(function()
            syncStealEsp()
        end)
    end

    do
        local function applyUnwalkAlways(char)
            if not char then return end
            local hum = char:FindFirstChildOfClass("Humanoid")
            local animator = hum and hum:FindFirstChildOfClass("Animator")
            local animate = char:FindFirstChild("Animate")
            if animate then animate.Disabled = true end
            if animator then
                local ok, tracks = pcall(function() return animator:GetPlayingAnimationTracks() end)
                if ok and tracks then for _, t in ipairs(tracks) do pcall(function() t:Stop(0) end) end end
            end
        end
        local function hook(char)
            task.spawn(function()
                char:WaitForChild("Humanoid", 10); task.wait(0.05)
                for i = 1, 8 do
                    if LP.Character ~= char then break end
                    applyUnwalkAlways(char); task.wait(0.25)
                end
            end)
        end
        if LP.Character then hook(LP.Character) end
        LP.CharacterAdded:Connect(hook)
        local _unwalkLast = 0
        RunService.Heartbeat:Connect(function()
            local now = os.clock()
            if now - _unwalkLast < 1.5 then return end
            _unwalkLast = now
            if LP.Character then applyUnwalkAlways(LP.Character) end
        end)
    end

    local HS = game:GetService("HttpService")
    local UIS = game:GetService("UserInputService")
    local CFG_FILE = "MonsterTP.json"

    local function loadCfgTable()
        local t = {}
        if readfile then
            pcall(function()
                local raw = readfile(CFG_FILE)
                if type(raw) == "string" and #raw > 0 then
                    local ok, d = pcall(HS.JSONDecode, HS, raw)
                    if ok and type(d) == "table" then t = d end
                end
            end)
        end
        return t
    end

    local function saveTpSettings()
        if not writefile then return end
        local t = loadCfgTable()

        for _, e in ipairs(_G.MonsterCfgSchema or {}) do
            if not e.ro then
                local v = _G[e.g]
                if type(v) == e.t then
                    if e.t == "number" and e.min then v = math.clamp(v, e.min, e.max) end
                    t[e.k] = v
                end
            end
        end
        t.autoSteal = stealOn
        t.stealMode = _G.MonsterStealMode
        t.priorityList = _G.SHARED_PRIORITY_ITEMS
        t.priorityDefault = _G.MonsterPriorityDefault
        t.mutationList = _G.SHARED_MUTATION_ITEMS
        t.mutationDefault = _G.MonsterMutationDefault

        t.panelX = tonumber(_G._stp_panelX)
        t.panelY = tonumber(_G._stp_panelY)
        t.panelPos = _G._stp_pos
        pcall(function() writefile(CFG_FILE, HS:JSONEncode(t)) end)
        _G.MonsterCfg = t
    end
    _G._stp_saveCfg = saveTpSettings

    task.spawn(function()
        while true do
            task.wait(0.4)
            local cfg = _G.MonsterCfg
            if type(cfg) == "table" then
                local dirty = false
                for _, e in ipairs(_G.MonsterCfgSchema or {}) do
                    if not e.ro and _G[e.g] ~= nil and _G[e.g] ~= cfg[e.k] then
                        dirty = true
                        break
                    end
                end
                if dirty or cfg.tpMode ~= _G.MonsterTPMode or cfg.autoSteal ~= stealOn then
                    pcall(saveTpSettings)
                end
            else
                pcall(saveTpSettings)
            end
        end
    end)

    local sg = UI.screen("TPStealTestUI")

    _G._stp_pos = _G._stp_pos or {}
    local function _storePos(savePos, target)

        if savePos == true then
            _G._stp_panelX = target.Position.X.Offset
            _G._stp_panelY = target.Position.Y.Offset
        elseif type(savePos) == "string" then
            _G._stp_pos[savePos] = {
                x = target.Position.X.Offset,
                y = target.Position.Y.Offset,
            }
        else
            return
        end
        saveTpSettings()
    end

    local function _restorePos(key, target, dx, dy)
        local p = _G._stp_pos[key]
        if type(p) == "table" and tonumber(p.x) and tonumber(p.y) then
            target.Position = UDim2.fromOffset(p.x, p.y)
            return true
        end
        if dx and dy then target.Position = UDim2.fromOffset(dx, dy) end
        return false
    end

    local function makeDraggable(handle, target, savePos)
        handle.Active = true
        local dragging, dragStart, startX, startY
        handle.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1
                and input.UserInputType ~= Enum.UserInputType.Touch then return end
            dragging = true
            dragStart = input.Position

            startX = target.Position.X.Offset
            startY = target.Position.Y.Offset
        end)
        handle.InputEnded:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1
                and input.UserInputType ~= Enum.UserInputType.Touch then return end
            if not dragging then return end
            dragging = false
            _storePos(savePos, target)
        end)
        UIS.InputChanged:Connect(function(input)
            if not dragging then return end
            if input.UserInputType ~= Enum.UserInputType.MouseMovement
                and input.UserInputType ~= Enum.UserInputType.Touch then return end
            local d = input.Position - dragStart
            target.Position = UDim2.fromOffset(startX + d.X, startY + d.Y)
        end)
        UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                if dragging then
                    dragging = false
                    _storePos(savePos, target)
                end
            end
        end)
    end

    local f = UI.panel({
        name = "Main", title = "MONSTER TP", w = 270, h = 280, parent = sg,
        onDrop = function(target) _storePos(true, target) end,
    })
    do
        local px = tonumber(_G._stp_panelX) or 20
        local py = tonumber(_G._stp_panelY) or 200
        f.Position = UDim2.fromOffset(px, py)
    end

    makeDraggable(f, f, true)

    local function btn(txt, y, parent, fn)
        local b = UI.button({ text = txt, y = y, h = 36, parent = parent, onClick = fn })
        return b
    end

    local function sideBtn(parent, y, txt, textSize)
        return UI.smallButton({ parent = parent, text = txt, pos = UDim2.new(1, -48, 0, y), w = 40, h = 36, textSize = textSize or 12 })
    end

    local manualBtn = btn("MANUAL TP", 42, f, function()
        task.spawn(function()
            if _G.MonsterStartSideTP then
                pcall(_G.MonsterStartSideTP)
            elseif _G.doVelocityTP then
                pcall(_G.doVelocityTP, true)
            end
        end)
    end)


    do
        manualBtn.Size = UDim2.new(1, -66, 0, 36)
        local keyBtn = sideBtn(f, 42, (_G._stpBindPretty and _G._stpBindPretty(_G._stp_tpKeyName)) or _G._stp_tpKeyName)
        keyBtn.MouseButton1Click:Connect(function()
            if not _G._stpListenBind then return end
            keyBtn.Text = "..."; keyBtn.BackgroundColor3 = UI.C.ACCENT
            _G._stpListenBind(
                function(b) _G._stp_tpKeyName = b end,
                function()
                    keyBtn.Text = _G._stpBindPretty(_G._stp_tpKeyName)
                    keyBtn.BackgroundColor3 = UI.C.BTN
                    pcall(saveTpSettings)
                end)
        end)
    end
    local priBtn, nearBtn, openPriorityEditor
    local function _refreshStealBtns()
        local m = stealOn and _G.MonsterStealMode or nil
        if priBtn then
            local on = (m == "priority")
            priBtn.Text = "PRIORITY: " .. (on and "ON" or "OFF")
            priBtn.BackgroundColor3 = on and UI.C.BTN_ON or UI.C.BTN
            priBtn.TextColor3 = on and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
        end
        if nearBtn then
            local on = (m == "nearest")
            nearBtn.Text = "NEAREST: " .. (on and "ON" or "OFF")
            nearBtn.BackgroundColor3 = on and UI.C.BTN_ON or UI.C.BTN
            nearBtn.TextColor3 = on and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
        end
    end
    local function _setStealMode(mode)
        if mode == "nearest" then

            if stealOn and _G.MonsterStealMode == "nearest" then
                stealOn = true
                _G.MonsterStealMode = "priority"
            else
                stealOn = true
                _G.MonsterStealMode = "nearest"
            end
        else

            if stealOn and _G.MonsterStealMode == mode then
                stealOn = false
                _G.MonsterStealMode = nil
            else
                stealOn = true
                _G.MonsterStealMode = mode
            end
        end
        _refreshStealBtns()
        saveTpSettings()
        notify("AUTO STEAL", stealOn and string.upper(_G.MonsterStealMode) or "OFF")
    end
    priBtn = btn("PRIORITY: OFF", 86, f, function() _setStealMode("priority") end)

    do
        priBtn.Size = UDim2.new(1, -66, 0, 36)
        local gear = sideBtn(f, 86, "\u{2699}", 16)
        gear.MouseButton1Click:Connect(function()
            if openPriorityEditor then openPriorityEditor() end
        end)
    end
    nearBtn = btn("NEAREST: OFF", 130, f, function() _setStealMode("nearest") end)

    do
        _G._stpFireNearKey = function() _setStealMode("nearest") end
        nearBtn.Size = UDim2.new(1, -66, 0, 36)
        local keyBtn = sideBtn(f, 130, (_G._stpBindPretty and _G._stpBindPretty(_G.MonsterNearestKey)) or _G.MonsterNearestKey)

        keyBtn.MouseButton1Click:Connect(function()
            if not _G._stpListenBind then return end
            keyBtn.Text = "..."; keyBtn.BackgroundColor3 = UI.C.ACCENT
            _G._stpListenBind(
                function(b) _G.MonsterNearestKey = b end,
                function()
                    keyBtn.Text = _G._stpBindPretty(_G.MonsterNearestKey)
                    keyBtn.BackgroundColor3 = UI.C.BTN
                    pcall(saveTpSettings)
                end)
        end)

        UIS.InputBegan:Connect(function(input, gp)
            if gp or _G._stp_listening then return end
            local nk = _G.MonsterNearestKey
            if not nk or _G._stpBindIsSide(nk, 4) or _G._stpBindIsSide(nk, 5) then return end
            if _G._stpInputMatches(input, nk) then _setStealMode("nearest") end
        end)
    end
    _refreshStealBtns()

    local settingsPanel

    local function makeSettingRow(parent, label, y, min, max, getV, setV, step)
        step = step or 1
        local function fmt(v)
            if step < 1 then return string.format("%.2f", v) end
            return tostring(math.floor(v + 0.5))
        end
        return UI.slider({
            parent = parent, label = label, y = y, min = min, max = max, step = step,
            get = getV, set = setV,
            onChange = function(v, final)
                if final then saveTpSettings(); notify(label, fmt(v)) end
            end,
        })
    end

    local function openSettings()
        if settingsPanel and settingsPanel.Parent then
            settingsPanel.Visible = not settingsPanel.Visible

            if settingsPanel.Visible and not _G._stp_pos["settings"] then
                settingsPanel.Position = UDim2.fromOffset(f.AbsolutePosition.X + f.AbsoluteSize.X + 10, f.AbsolutePosition.Y)
            end
            return
        end

        local body
        settingsPanel, body = UI.panel({
            name = "TPSettings", title = "MONSTER TP SETTINGS", w = 270, h = 480, parent = sg,
            onDrop = function(target) _storePos("settings", target) end,
        })
        _restorePos("settings", settingsPanel,
            f.AbsolutePosition.X + f.AbsoluteSize.X + 10, f.AbsolutePosition.Y)

        makeSettingRow(body, "TP Speed (fixed)", 0, 40, 200,
            function() return 80 end, function(v) _G.TPVelocity = 80 end, 5)
        makeSettingRow(body, "Climb Speed", 48, 100, 250,
            function() return _G.MonsterClimb end, function(v) _G.MonsterClimb = v end, 5)
        makeSettingRow(body, "CFrame Speed", 96, 100, 900,
            function() return _G.MonsterCFrameSpeed end, function(v) _G.MonsterCFrameSpeed = v end, 10)
        makeSettingRow(body, "Clone Delay", 144, 0.05, 0.75,
            function() return _G.LandingDelay end, function(v) _G.LandingDelay = v end, 0.05)

        makeSettingRow(body, "100 Studs Base Speed", 192, 20, 400,
            function() return _G.MonsterCloseSpeed end, function(v) _G.MonsterCloseSpeed = v end, 5)

        makeSettingRow(body, "Auto Steal Timing", 240, 0, 60,
            function() return _G.StealHoldReleaseStuds end, function(v) _G.StealHoldReleaseStuds = v end, 1)

        -- TP mode: Flash (Recommended) vs Clone
        local flashModeBtn, cloneModeBtn
        local function _refreshTPModeBtns()
            local m = tostring(_G.MonsterTPMode or "flash"):lower()
            if flashModeBtn then
                local on = (m ~= "clone")
                flashModeBtn.Text = on and "FLASH TP ★ RECOMMENDED" or "FLASH TP"
                flashModeBtn.BackgroundColor3 = on and UI.C.BTN_ON or UI.C.BTN
                flashModeBtn.TextColor3 = on and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
            end
            if cloneModeBtn then
                local on = (m == "clone")
                cloneModeBtn.Text = on and "CLONE TP: ON" or "CLONE TP"
                cloneModeBtn.BackgroundColor3 = on and UI.C.BTN_ON or UI.C.BTN
                cloneModeBtn.TextColor3 = on and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
            end
        end
        flashModeBtn = btn("FLASH TP ★ RECOMMENDED", 250, body, function()
            _G.MonsterTPMode = "flash"
            if type(_G.MonsterCfg) == "table" then _G.MonsterCfg.tpMode = "flash" end
            _refreshTPModeBtns()
            saveTpSettings()
            notify("TP MODE", "Flash TP (Recommended)")
        end)
        cloneModeBtn = btn("CLONE TP", 278, body, function()
            _G.MonsterTPMode = "clone"
            if type(_G.MonsterCfg) == "table" then _G.MonsterCfg.tpMode = "clone" end
            _refreshTPModeBtns()
            saveTpSettings()
            notify("TP MODE", "Clone TP")
        end)
        _G.MonsterTPMode = tostring(_G.MonsterTPMode or "flash"):lower()
        if _G.MonsterTPMode ~= "clone" and _G.MonsterTPMode ~= "flash" then
            _G.MonsterTPMode = "flash"
        end
        _refreshTPModeBtns()

        local autoBtn
        autoBtn = btn("AUTO TP: " .. ((_G.MonsterAutoTP ~= false) and "ON" or "OFF"), 306, body, function()
            _G.MonsterAutoTP = not (_G.MonsterAutoTP ~= false)
            autoBtn.Text = "AUTO TP: " .. ((_G.MonsterAutoTP ~= false) and "ON" or "OFF")
            saveTpSettings()
            notify("AUTO TP", (_G.MonsterAutoTP ~= false) and "ON" or "OFF")
        end)

        local TP_TOOLS = { "Flying Carpet", "Cupid's Wings", "Santa's Sleigh", "Witch's Broom", "Waverider" }
        local function _curTPTool()
            local c = _G.MonsterCarpetTool
            if type(c) == "string" and c ~= "" then return c end
            return TP_TOOLS[1]
        end
        local toolBtn
        toolBtn = btn("TP TOOL: " .. _curTPTool(), 338, body, function()
            local cur, idx = _curTPTool(), 1
            for i, n in ipairs(TP_TOOLS) do if n == cur then idx = i; break end end
            local nextTool = TP_TOOLS[(idx % #TP_TOOLS) + 1]
            if _G.MonsterSetCarpetTool then pcall(_G.MonsterSetCarpetTool, nextTool)
            else _G.MonsterCarpetTool = nextTool end
            toolBtn.Text = "TP TOOL: " .. nextTool
            saveTpSettings()
            notify("TP TOOL", nextTool)
        end)

        local soundBox = UI.textbox({
            parent = body, y = 374, h = 26,
            placeholder = "Priority Sound ID...", text = tostring(_G.MonsterPrioritySoundID or ""),
        })
        soundBox.FocusLost:Connect(function()
            _G.MonsterPrioritySoundID = soundBox.Text
            saveTpSettings()
            notify("SOUND ID", (soundBox.Text ~= "" and soundBox.Text) or "cleared")
        end)
    end

    do
        local stg = UI.screen("MonsterStealTargetUI")

        stg.IgnoreGuiInset = false
        stg.DisplayOrder = 0

        local stealTargetPanel, stBody = UI.panel({
            name = "StealTarget", title = "MONSTER TARGET", w = 262, h = 360, parent = stg,
            onDrop = function(target) _storePos("stealtarget", target) end,
        })
        _restorePos("stealtarget", stealTargetPanel, 300, 200)

        makeDraggable(stealTargetPanel, stealTargetPanel, "stealtarget")

        local scroll = UI.scroll({ parent = stBody, y = 0, bottom = 6 })
        local layout = Instance.new("UIListLayout", scroll)
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 4)
        local spad = Instance.new("UIPadding", scroll)
        spad.PaddingTop = UDim.new(0, 4); spad.PaddingBottom = UDim.new(0, 4)
        spad.PaddingLeft = UDim.new(0, 4); spad.PaddingRight = UDim.new(0, 4)
        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
        end)

        local rowByUid, lastSig = {}, nil

        local function applyHighlight()
            local locked = _G.MonsterStealTargetUID
            for uid, e in pairs(rowByUid) do
                if e.row.Parent then
                    e.sel(uid == locked)
                end
            end
        end

        local function rebuild(pets)
            local function fmtVal(v)
                v = tonumber(v) or 0
                if v >= 1e9 then return string.format("%.1fB", v / 1e9) end
                if v >= 1e6 then return string.format("%.1fM", v / 1e6) end
                if v >= 1e3 then return string.format("%.1fK", v / 1e3) end
                return tostring(math.floor(v))
            end
            for _, c in ipairs(scroll:GetChildren()) do
                if c:IsA("Frame") then c:Destroy() end
            end
            rowByUid = {}
            for i, p in ipairs(pets) do
                local uid = _petUid(p)
                local row, setSel = UI.row({ parent = scroll, h = 36 })
                row.Size = UDim2.new(1, -4, 0, 36)
                row.LayoutOrder = i
                rowByUid[uid] = { row = row, sel = setSel }

                local rank = UI.label({ parent = row, x = 0, y = 3, w = 34, h = 17, bold = true, size = 12,
                    align = Enum.TextXAlignment.Center,
                    color = p._pri and UI.C.ACCENT or UI.C.ACCENT2, text = "#" .. i })

                UI.label({ parent = row, pos = UDim2.fromOffset(38, 3), size2 = UDim2.new(1, -44, 0, 17),
                    bold = true, size = 13, text = p.name or "?" })

                local mut = (p.mutation and p.mutation ~= "None") and p.mutation or nil
                local sub = UI.label({ parent = row, pos = UDim2.fromOffset(38, 20), size2 = UDim2.new(1, -44, 0, 13),
                    size = 11, muted = true, text = fmtVal(p.mps) .. "/s" })
                if mut then
                    sub.RichText = true
                    local c = UI.C.ACCENT2
                    sub.Text = string.format('%s/s  <font color="rgb(%d,%d,%d)"><b>%s</b></font>',
                        fmtVal(p.mps), math.floor(c.R * 255), math.floor(c.G * 255), math.floor(c.B * 255), mut)
                end

                local click = Instance.new("TextButton", row)
                click.Size = UDim2.new(1, 0, 1, 0)
                click.BackgroundTransparency = 1
                click.Text = ""
                click.MouseButton1Click:Connect(function()
                    if _G.MonsterStealTargetUID == uid then
                        _clearTPSync()
                        notify("TARGET", "cleared")
                    else
                        _G.MonsterStealTargetUID = uid
                        _G.MonsterStealTarget = p
                        _G.MonsterTPSyncActive = true
                        notify("TARGET", p.name or "?")

                        task.spawn(function()
                            local pf = _playerFloor()
                            local bf = _floorFromSlotOrY(p.slot, p.position and p.position.Y)
                            if bf > pf + 1 then return end
                            if p.position then

                                local _char = LP.Character
                                local _hrp = _char and _char:FindFirstChild("HumanoidRootPart")
                                if _hrp and (p.position - _hrp.Position).Magnitude > 35 then return end
                                pcall(goToBrainrot, p.position, p.slot)
                            end
                        end)
                    end
                    applyHighlight()
                end)
            end
        end

        refresh = function()
            if not (stealTargetPanel and stealTargetPanel.Visible) then return end
            local ok, pets = pcall(scanAllPets)
            if not ok or type(pets) ~= "table" then return end
            local locked, stillThere, sig = _G.MonsterStealTargetUID, false, ""
            for _, p in ipairs(pets) do
                local u = _petUid(p)
                sig = sig .. u .. "|"
                if u == locked then stillThere = true end
            end

            if locked and locked ~= "" and not stillThere then _clearTPSync() end
            if sig ~= lastSig then lastSig = sig; rebuild(pets) end
            applyHighlight()
        end

        task.spawn(function()
            while stealTargetPanel and stealTargetPanel.Parent do
                pcall(refresh)
                task.wait(0.4)
            end
        end)
    end

    local priorityPanel
    openPriorityEditor = function()
        if priorityPanel and priorityPanel.Parent then
            priorityPanel.Visible = not priorityPanel.Visible
            if priorityPanel.Visible and not _G._stp_pos["priority"] then
                priorityPanel.Position = UDim2.fromOffset(f.AbsolutePosition.X + f.AbsoluteSize.X + 10, f.AbsolutePosition.Y)
            end
            return
        end

        local function _pnorm(s) return tostring(s):lower():gsub("[%s%-_'%.]", "") end

        local currentTab = "brainrot"
        local function activeShared()
            if currentTab == "mutation" then
                if type(_G.SHARED_MUTATION_ITEMS) ~= "table" then _G.SHARED_MUTATION_ITEMS = {} end
                return _G.SHARED_MUTATION_ITEMS
            end
            if type(_G.SHARED_PRIORITY_ITEMS) ~= "table" then _G.SHARED_PRIORITY_ITEMS = {} end
            return _G.SHARED_PRIORITY_ITEMS
        end
        local function activeDefault()
            if currentTab == "mutation" then return _G.MonsterMutationDefault or {} end
            return _G.MonsterPriorityDefault or {}
        end

        local function getList()
            local L = activeShared()
            if #L == 0 then
                local d = activeDefault()
                for i = 1, #d do L[i] = d[i] end
            end
            return L
        end
        local function commit()
            if currentTab == "mutation" then
                _G.MonsterMutVersion = (_G.MonsterMutVersion or 0) + 1
            else
                _G.MonsterPriVersion = (_G.MonsterPriVersion or 0) + 1
            end
            saveTpSettings()
        end

        local function setList(newList, alsoDefault)
            local L = getList()
            table.clear(L)
            local seen = {}
            for _, v in ipairs(newList) do
                if type(v) == "string" then
                    local s = v:gsub("^%s+", ""):gsub("%s+$", ""):lower()
                    local k = _pnorm(s)
                    if s ~= "" and not seen[k] then seen[k] = true; L[#L + 1] = s end
                end
            end
            if alsoDefault then
                local d = {}
                for i = 1, #L do d[i] = L[i] end
                if currentTab == "mutation" then _G.MonsterMutationDefault = d
                else _G.MonsterPriorityDefault = d end
            end
            commit()
        end

        local function parseList(text)
            if type(text) ~= "string" or text == "" then return nil end
            local out = {}
            local ok, dec = pcall(function() return HS:JSONDecode(text) end)
            if ok and type(dec) == "table" then
                for _, v in ipairs(dec) do
                    if type(v) == "string" and v ~= "" then out[#out + 1] = v end
                end
                if #out > 0 then return out end
            end
            for s in text:gmatch('"([^"]*)"') do
                if s ~= "" then out[#out + 1] = s end
            end
            if #out > 0 then return out end
            for s in text:gmatch("[^,\r\n]+") do
                s = s:gsub("^%s+", ""):gsub("%s+$", "")
                if s ~= "" then out[#out + 1] = s end
            end
            return (#out > 0) and out or nil
        end
        local function getClip()
            for _, fn in ipairs({ getclipboard, get_clipboard, getrbxclipboard }) do
                if type(fn) == "function" then
                    local ok, r = pcall(fn)
                    if ok and type(r) == "string" and r ~= "" then return r end
                end
            end
            return nil
        end

        local _suggCache = {}
        local function suggestions()
            if _suggCache[currentTab] then return _suggCache[currentTab] end
            local set, out = {}, {}
            local function add(n)
                if type(n) == "string" and n ~= "" then
                    local k = n:lower()
                    if not set[k] then set[k] = true; out[#out + 1] = k end
                end
            end
            if currentTab == "mutation" then

                for _, n in ipairs(_G.MonsterMutationDefault or {}) do add(n) end
            else
                for _, n in ipairs(_G.MonsterPriorityDefault or {}) do add(n) end
                pcall(function()
                    local Datas = RS:FindFirstChild("Datas")
                    local A = Datas and Datas:FindFirstChild("Animals")
                    if not A then return end
                    local data = require(A)
                    if type(data) ~= "table" then return end
                    for key, info in pairs(data) do
                        if type(info) == "table" then add(info.DisplayName or key)
                        elseif type(key) == "string" then add(key) end
                    end
                end)
            end
            table.sort(out)
            _suggCache[currentTab] = out
            return out
        end

        local rebuild, addItem, refreshSuggestions, hideSuggestions
        local switchTab, refreshTabs
        local tabBrainrot, tabMutation

        priorityPanel = UI.panel({
            name = "PriorityList", title = "MONSTER PRIORITY", w = 262, h = 360, parent = sg,
            onDrop = function(target) _storePos("priority", target) end,
        })
        _restorePos("priority", priorityPanel,
            f.AbsolutePosition.X + f.AbsoluteSize.X + 10, f.AbsolutePosition.Y)

        makeDraggable(priorityPanel, priorityPanel, "priority")

        tabBrainrot = UI.smallButton({ parent = priorityPanel, text = "BRAINROT", pos = UDim2.fromOffset(8, 38), textSize = 11 })
        tabBrainrot.Size = UDim2.new(0.5, -10, 0, 22)
        tabMutation = UI.smallButton({ parent = priorityPanel, text = "MUTATIONS", pos = UDim2.new(0.5, 2, 0, 38), textSize = 11 })
        tabMutation.Size = UDim2.new(0.5, -10, 0, 22)
        refreshTabs = function()
            local onB = (currentTab == "brainrot")
            tabBrainrot.BackgroundColor3 = onB and UI.C.BTN_ON or UI.C.BTN
            tabBrainrot.TextColor3 = onB and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
            local onM = (currentTab == "mutation")
            tabMutation.BackgroundColor3 = onM and UI.C.BTN_ON or UI.C.BTN
            tabMutation.TextColor3 = onM and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
        end

        local box = UI.textbox({ parent = priorityPanel, pos = UDim2.new(0, 8, 0, 68), size2 = UDim2.new(1, -74, 0, 26),
            placeholder = "add a brainrot...", text = "" })
        box.ClipsDescendants = true
        box.ZIndex = 3

        local addBtn = UI.smallButton({ parent = priorityPanel, text = "ADD", pos = UDim2.new(1, -64, 0, 68), w = 56, h = 26 })
        addBtn.BackgroundColor3 = UI.C.ACCENT
        addBtn.ZIndex = 3

        local sugFrame = Instance.new("Frame", priorityPanel)
        sugFrame.Position = UDim2.new(0, 8, 0, 96)
        sugFrame.Size = UDim2.new(1, -74, 0, 0)
        sugFrame.BackgroundColor3 = UI.C.ROW
        sugFrame.BorderSizePixel = 0
        sugFrame.Visible = false
        sugFrame.ZIndex = 5
        sugFrame.ClipsDescendants = true
        UI.corner(sugFrame, 7); UI.stroke(sugFrame)
        local sugLayout = Instance.new("UIListLayout", sugFrame)
        sugLayout.SortOrder = Enum.SortOrder.LayoutOrder

        hideSuggestions = function()
            sugFrame.Visible = false
            for _, c in ipairs(sugFrame:GetChildren()) do
                if c:IsA("TextButton") then c:Destroy() end
            end
        end
        refreshSuggestions = function()
            for _, c in ipairs(sugFrame:GetChildren()) do
                if c:IsA("TextButton") then c:Destroy() end
            end
            local q = _pnorm(box.Text)
            if q == "" then sugFrame.Visible = false; return end
            local src = suggestions()
            local n, MAX = 0, 6
            for _, name in ipairs(src) do
                if _pnorm(name):find(q, 1, true) then
                    n = n + 1
                    local b = Instance.new("TextButton", sugFrame)
                    b.Size = UDim2.new(1, 0, 0, 22)
                    b.BackgroundColor3 = UI.C.ROW
                    b.BorderSizePixel = 0
                    b.AutoButtonColor = true
                    b.Text = "  " .. name
                    b.TextXAlignment = Enum.TextXAlignment.Left
                    b.TextColor3 = UI.C.TEXT
                    b.Font = UI.FONT
                    b.TextSize = 12
                    b.ZIndex = 6
                    b.LayoutOrder = n
                    b.MouseButton1Click:Connect(function()
                        box.Text = name
                        hideSuggestions()
                        addItem()
                    end)
                    if n >= MAX then break end
                end
            end
            if n == 0 then sugFrame.Visible = false
            else sugFrame.Visible = true; sugFrame.Size = UDim2.new(1, -74, 0, n * 22) end
        end

        local countLbl = UI.label({ parent = priorityPanel, pos = UDim2.new(0, 10, 1, -30), w = 60, h = 24, size = 11, muted = true })

        local importBtn = UI.smallButton({ parent = priorityPanel, text = "IMPORT", pos = UDim2.new(1, -162, 1, -30), w = 78, h = 24, textSize = 11 })
        local resetBtn = UI.smallButton({ parent = priorityPanel, text = "RESET", pos = UDim2.new(1, -80, 1, -30), w = 72, h = 24, textSize = 11 })
        resetBtn.BackgroundColor3 = UI.C.DANGER

        local scroll = UI.scroll({ parent = priorityPanel, y = 100, bottom = 38 })
        local layout = Instance.new("UIListLayout", scroll)
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 3)
        local spad = Instance.new("UIPadding", scroll)
        spad.PaddingTop = UDim.new(0, 4); spad.PaddingBottom = UDim.new(0, 4)
        spad.PaddingLeft = UDim.new(0, 4); spad.PaddingRight = UDim.new(0, 4)

        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
        end)

        rebuild = function()
            for _, c in ipairs(scroll:GetChildren()) do
                if c:IsA("Frame") then c:Destroy() end
            end
            local list = getList()
            countLbl.Text = #list .. " items"
            for i, name in ipairs(list) do
                local row = UI.row({ parent = scroll, h = 26 })
                row.Size = UDim2.new(1, -4, 0, 26)
                row.LayoutOrder = i

                UI.label({ parent = row, x = 0, y = 0, w = 26, h = 26, bold = true, size = 10,
                    align = Enum.TextXAlignment.Center, color = UI.C.ACCENT2, text = tostring(i) })

                UI.label({ parent = row, pos = UDim2.fromOffset(28, 0), size2 = UDim2.new(1, -112, 1, 0),
                    size = 11, text = name })

                local function miniBtn(txt, xoff, col)
                    local b = UI.smallButton({ parent = row, text = txt, pos = UDim2.new(1, xoff, 0.5, -10), w = 24, h = 20, textSize = 13 })
                    b.BackgroundColor3 = col
                    return b
                end
                local up = miniBtn("\u{25B2}", -82, UI.C.BTN)
                local dn = miniBtn("\u{25BC}", -56, UI.C.BTN)
                local rm = miniBtn("\u{00D7}", -28, UI.C.DANGER)
                rm.TextSize = 18

                up.MouseButton1Click:Connect(function()
                    if i > 1 then
                        list[i], list[i - 1] = list[i - 1], list[i]
                        commit(); rebuild()
                    end
                end)
                dn.MouseButton1Click:Connect(function()
                    if i < #list then
                        list[i], list[i + 1] = list[i + 1], list[i]
                        commit(); rebuild()
                    end
                end)
                rm.MouseButton1Click:Connect(function()
                    table.remove(list, i)
                    commit(); rebuild()
                end)
            end
        end

        addItem = function()
            local v = box.Text
            if type(v) ~= "string" then return end
            v = v:gsub("^%s+", ""):gsub("%s+$", "")
            if v == "" then return end
            local list = getList()
            local key = _pnorm(v)
            for _, e in ipairs(list) do
                if _pnorm(e) == key then
                    notify("PRIORITY", "already in list"); box.Text = ""; hideSuggestions(); return
                end
            end
            list[#list + 1] = v:lower()
            box.Text = ""
            hideSuggestions()
            commit(); rebuild()
            notify("PRIORITY", "+ " .. v)
        end
        addBtn.MouseButton1Click:Connect(addItem)
        box:GetPropertyChangedSignal("Text"):Connect(refreshSuggestions)
        box.FocusLost:Connect(function(enterPressed)
            if enterPressed then addItem() end

            task.delay(0.15, function() if hideSuggestions then hideSuggestions() end end)
        end)

        resetBtn.MouseButton1Click:Connect(function()
            local list = getList()
            table.clear(list)
            for i = 1, #(_G.MonsterPriorityDefault or {}) do list[i] = _G.MonsterPriorityDefault[i] end
            commit(); rebuild()
            notify("PRIORITY", "default list")
        end)

        importBtn.MouseButton1Click:Connect(function()

            local ov = Instance.new("Frame", priorityPanel)
            ov.Size = UDim2.new(1, -12, 1, -82)
            ov.Position = UDim2.new(0, 6, 0, 76)
            ov.BackgroundColor3 = UI.C.PANEL
            ov.BorderSizePixel = 0
            ov.ZIndex = 10
            UI.corner(ov, 8); UI.stroke(ov, UI.C.ACCENT)

            local ib = UI.textbox({ parent = ov, pos = UDim2.new(0, 6, 0, 6), size2 = UDim2.new(1, -12, 1, -44),
                placeholder = 'paste JSON: ["headless horseman", ...]', text = getClip() or "" })
            ib.MultiLine = true
            ib.TextYAlignment = Enum.TextYAlignment.Top
            ib.TextWrapped = true
            ib.Font = Enum.Font.Code
            ib.ZIndex = 11
            local ibp = ib:FindFirstChildOfClass("UIPadding")
            if ibp then ibp.PaddingRight = UDim.new(0, 6); ibp.PaddingTop = UDim.new(0, 4) end

            local function mkBtn(txt, xoff, col)
                local b = UI.smallButton({ parent = ov, text = txt, pos = UDim2.new(0, xoff, 1, -36), w = 112, h = 30 })
                b.BackgroundColor3 = col
                b.ZIndex = 11
                return b
            end
            local loadB = mkBtn("IMPORT", 6, UI.C.ACCENT)
            local cancelB = mkBtn("CANCEL", 122, UI.C.BTN)

            loadB.MouseButton1Click:Connect(function()
                local parsed = parseList(ib.Text)
                if not parsed or #parsed == 0 then
                    notify("IMPORT", "no valid names"); return
                end
                setList(parsed, true)
                rebuild()
                ov:Destroy()
                notify("IMPORT", #getList() .. " items loaded")
            end)
            cancelB.MouseButton1Click:Connect(function() ov:Destroy() end)
        end)

        switchTab = function(tab)
            if tab == currentTab then return end
            currentTab = tab
            box.Text = ""
            box.PlaceholderText = (tab == "mutation") and "add a mutation..." or "add a brainrot..."
            if hideSuggestions then hideSuggestions() end
            refreshTabs()
            rebuild()
        end
        tabBrainrot.MouseButton1Click:Connect(function() switchTab("brainrot") end)
        tabMutation.MouseButton1Click:Connect(function() switchTab("mutation") end)
        refreshTabs()

        rebuild()
    end


    -- Gear: Flash / Clone single toggle
    do
        local gearBtn
        local function refreshGear()
            local mode = tostring(_G.MonsterTPMode or "flash"):lower()
            gearBtn.Text = (mode == "clone") and "GEAR: CLONE" or "GEAR: FLASH"
            gearBtn.BackgroundColor3 = UI.C.BTN_ON
            gearBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
        end
        gearBtn = btn("GEAR: FLASH", 174, f, function()
            local mode = tostring(_G.MonsterTPMode or "flash"):lower()
            _G.MonsterTPMode = (mode == "clone") and "flash" or "clone"
            if type(_G.MonsterCfg) == "table" then _G.MonsterCfg.tpMode = _G.MonsterTPMode end
            refreshGear()
            pcall(saveTpSettings)
            notify("TP GEAR", string.upper(_G.MonsterTPMode))
        end)
        refreshGear()
    end

    btn("TP SETTINGS", 218, f, function()
        openSettings()
    end)

    task.delay(1.5, function()
        diag()
    end)
end -- close do from TP/steal panel (~10346)

-- ═══════════════════════════════════════════════════════════
-- MONSTER HUB — MAIN SETTINGS (renzo-style shell, solid black, bigger)
-- does not replace existing logics; only wires toggles to what already exists
-- ═══════════════════════════════════════════════════════════
task.spawn(function()
    task.wait(5)
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer
    while not LP do task.wait(); LP = Players.LocalPlayer end
    local PG = LP:WaitForChild("PlayerGui")
    local UI = _G.MonsterUI
    if not UI then return end

    local guiParent = (gethui and gethui()) or game:GetService("CoreGui") or PG
    pcall(function()
        local old = guiParent:FindFirstChild("MonsterMainSettings")
        if old then old:Destroy() end
    end)

    local sg = Instance.new("ScreenGui")
    sg.Name = "MonsterMainSettings"
    sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = 140
    pcall(function() sg.Parent = guiParent end)
    if not sg.Parent then sg.Parent = PG end

    -- bigger than renzo action settings (was ~230x370) → 320x520 solid black
    local f, body = UI.panel({
        name = "MonsterSettings",
        title = "MONSTER HUB",
        w = 390,
        h = 620,
        x = 24,
        y = 54,
        parent = sg,
        closable = true,
        onClose = function()
            f.Visible = false
        end,
    })
    f.BackgroundTransparency = 0
    f.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    f.Visible = false

    -- Category navigation and search keep the long settings list easy to scan.
    local category = "ALL"
    local searchText = ""
    local filterItems = {}
    local nav = Instance.new("Frame", body)
    nav.BackgroundTransparency = 1
    nav.Size = UDim2.new(1, -12, 0, 76)
    nav.Position = UDim2.fromOffset(6, 2)

    local search = Instance.new("TextBox", nav)
    search.Size = UDim2.new(1, 0, 0, 30)
    search.Position = UDim2.fromOffset(0, 0)
    search.BackgroundColor3 = UI.C.ROW
    search.BorderSizePixel = 0
    search.Font = UI.FONT
    search.TextSize = 13
    search.TextColor3 = UI.C.TEXT
    search.PlaceholderColor3 = UI.C.MUTED
    search.PlaceholderText = "Search settings..."
    search.ClearTextOnFocus = false
    search.Text = ""
    UI.corner(search, 7)
    UI.stroke(search, UI.C.STROKE, 1)
    local searchPad = Instance.new("UIPadding", search)
    searchPad.PaddingLeft = UDim.new(0, 10)

    local navButtons = {}
    local categories = {"ALL", "MOVEMENT", "STEAL", "SURVIVAL", "VISUAL", "KEYBINDS", "UTILITY", "TELEPORT"}
    local navScroll = Instance.new("ScrollingFrame", nav)
    navScroll.BackgroundTransparency = 1
    navScroll.BorderSizePixel = 0
    navScroll.Position = UDim2.fromOffset(0, 36)
    navScroll.Size = UDim2.new(1, 0, 0, 36)
    navScroll.ScrollBarThickness = 3
    navScroll.ScrollingDirection = Enum.ScrollingDirection.X
    navScroll.CanvasSize = UDim2.fromOffset(#categories * 94, 0)
    local navLay = Instance.new("UIListLayout", navScroll)
    navLay.FillDirection = Enum.FillDirection.Horizontal
    navLay.Padding = UDim.new(0, 5)
    navLay.SortOrder = Enum.SortOrder.LayoutOrder

    local function applyFilter()
        for _, entry in ipairs(filterItems) do
            local catMatch = category == "ALL" or entry.category == category
            local textMatch = searchText == "" or string.find(string.lower(entry.text), searchText, 1, true) ~= nil
            entry.object.Visible = catMatch and textMatch
        end
        for _, entry in ipairs(navButtons) do
            local selected = entry.name == category
            entry.button.BackgroundColor3 = selected and UI.C.BTN_ON or UI.C.BTN
            entry.button.TextColor3 = selected and UI.C.BG or UI.C.TEXT
        end
    end

    for _, name in ipairs(categories) do
        local b = UI.smallButton({parent = navScroll, w = 88, h = 30, text = name, textSize = 10})
        navButtons[#navButtons + 1] = {name = name, button = b}
        b.MouseButton1Click:Connect(function()
            category = name
            applyFilter()
        end)
    end
    search:GetPropertyChangedSignal("Text"):Connect(function()
        searchText = string.lower(search.Text or "")
        applyFilter()
    end)

    -- scroll body for all toggles
    local scroll = UI.scroll({ parent = body, y = 82, bottom = 40 })
    scroll.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    scroll.BackgroundTransparency = 0
    local lay = Instance.new("UIListLayout", scroll)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.Padding = UDim.new(0, 7)
    local pad = Instance.new("UIPadding", scroll)
    pad.PaddingTop = UDim.new(0, 4)
    pad.PaddingBottom = UDim.new(0, 8)
    pad.PaddingLeft = UDim.new(0, 2)
    pad.PaddingRight = UDim.new(0, 2)

    local mainSettingsCfg = _G.HubCfg and _G.HubCfg.get("mainSettings") or {}
    mainSettingsCfg.states = type(mainSettingsCfg.states) == "table" and mainSettingsCfg.states or {}
    local mainStateRestorers = {}
    local function saveMainSettings()
        if _G.HubCfg then pcall(function() _G.HubCfg.save() end) end
    end

    local order = 0
    local currentCategory = "MOVEMENT"
    local function registerFilter(object, label)
        filterItems[#filterItems + 1] = {
            object = object,
            category = currentCategory,
            text = string.lower(tostring(label or ""))
        }
        applyFilter()
    end
    local function nextY()
        order = order + 1
        return (order - 1) * 48
    end

    local function section(txt)
        local l = UI.label({
            parent = scroll,
            text = txt,
            bold = true,
            size = 12,
            h = 30,
            y = nextY(),
            color = UI.C.ACCENT,
        })
        l.LayoutOrder = order
        l.Size = UDim2.new(1, -12, 0, 30)
        l.TextSize = 13
        registerFilter(l, txt)
        return l
    end

    local function toggleRow(label, get, set)
        local savedState = mainSettingsCfg.states[label]
        local restoreEntry = { label = label, get = get, set = set, touched = false }
        mainStateRestorers[#mainStateRestorers + 1] = restoreEntry
        if type(savedState) == "boolean" then
            local current
            local ok = pcall(function() current = get() end)
            if ok and type(current) == "boolean" and current ~= savedState then pcall(set) end
        end
        local y = nextY()
        local b, setOn
        local function refresh()
            local on = false
            pcall(function() on = get() and true or false end)
            b.Text = label .. (on and "  · ON" or "  · OFF")
            setOn(on)
            b.TextColor3 = on and Color3.fromRGB(0, 0, 0) or UI.C.TEXT
        end
        b, setOn = UI.button({
            parent = scroll,
            y = 0,
            h = 42,
            text = label,
            onClick = function()
                restoreEntry.touched = true
                pcall(set)
                local ok, state = pcall(get)
                if ok and type(state) == "boolean" then
                    mainSettingsCfg.states[label] = state
                    saveMainSettings()
                end
                refresh()
            end,
        })
        b.LayoutOrder = order
        b.Size = UDim2.new(1, -12, 0, 42)
        b.TextSize = 13
        refresh()
        registerFilter(b, label)
        return b, refresh
    end

    -- ── MOVEMENT ──
    currentCategory = "MOVEMENT"
    section("── MOVEMENT ──")
    toggleRow("Walk Speed",
        function() return _G.WS and _G.WS.enabled end,
        function()
            if _G.setWalkSpeedEnabled then
                local on = not (_G.WS and _G.WS.enabled)
                _G.MonsterWSEnabled = on
                _G.setWalkSpeedEnabled(on)
            end
        end)
    toggleRow("Carpet Speed",
        function() return _G.MonsterCarpetSpeedEnabled == true end,
        function()
            if _G.toggleCarpetSpeed then pcall(_G.toggleCarpetSpeed)
            elseif _G.setCarpetSpeed then pcall(_G.setCarpetSpeed, not (_G.MonsterCarpetSpeedEnabled == true)) end
        end)
    toggleRow("Float",
        function() return _G.FloatEnabled == true or (_G.floatOn == true) end,
        function()
            if _G.toggleFloat then pcall(_G.toggleFloat)
            elseif _G.setFloat then pcall(_G.setFloat, not (_G.FloatEnabled == true or _G.floatOn == true)) end
        end)
    toggleRow("Infinite Jump",
        function() return _G.InfiniteJumpEnabled == true end,
        function()
            if _G.setInfiniteJump then
                pcall(_G.setInfiniteJump, not (_G.InfiniteJumpEnabled == true))
            end
        end)

    -- ── STEAL ──
    currentCategory = "STEAL"
    section("── STEAL ──")
    toggleRow("Invisible Steal",
        function()
            if _G.ElysiumInvisIsEnabled then
                local ok, v = pcall(_G.ElysiumInvisIsEnabled)
                if ok then return v and true or false end
            end
            return _G.invisibleStealEnabled == true
        end,
        function()
            if _G.ElysiumInvisToggle then pcall(_G.ElysiumInvisToggle)
            elseif _G.toggleInvisibleSteal then pcall(_G.toggleInvisibleSteal) end
        end)
    toggleRow("Auto Invis During Steal",
        function() return _G.AutoInvisDuringSteal == true end,
        function()
            _G.AutoInvisDuringSteal = not (_G.AutoInvisDuringSteal == true)
            if _G.ElysiumInvisConfig then _G.ElysiumInvisConfig.AutoInvisDuringSteal = _G.AutoInvisDuringSteal end
        end)
    toggleRow("Auto Recover Lagback",
        function() return _G.AutoRecoverLagback == true end,
        function()
            _G.AutoRecoverLagback = not (_G.AutoRecoverLagback == true)
            if _G.ElysiumInvisConfig then _G.ElysiumInvisConfig.InvisRecoverLagback = _G.AutoRecoverLagback end
        end)

    -- ── SURVIVAL ──
    currentCategory = "SURVIVAL"
    section("── SURVIVAL ──")
    toggleRow("Anti Ragdoll",
        function() return _G.AntiRagdollEnabled == true or _G.antiKnockbackEnabled == true end,
        function()
            local on = not (_G.AntiRagdollEnabled == true or _G.antiKnockbackEnabled == true)
            if _G.toggleAntiRagdoll then pcall(_G.toggleAntiRagdoll, on)
            elseif on and _G.enableAntiKnockback then pcall(_G.enableAntiKnockback)
            elseif (not on) and _G.disableAntiKnockback then pcall(_G.disableAntiKnockback) end
        end)
    toggleRow("Anti Turret",
        function() return _G.AntiTurretEnabled == true end,
        function()
            _G.AntiTurretEnabled = not (_G.AntiTurretEnabled == true)
            if _G.setAntiTurret then pcall(_G.setAntiTurret, _G.AntiTurretEnabled) end
        end)

    -- ── VISUAL ──
    currentCategory = "VISUAL"
    section("── VISUAL ──")
    toggleRow("X-Ray",
        function() return _G.XRayEnabled == true end,
        function()
            if _G.toggleXRay then pcall(_G.toggleXRay)
            elseif _G.setXRay then pcall(_G.setXRay, not (_G.XRayEnabled == true)) end
        end)
    toggleRow("Subspace Mine ESP",
        function() return _G.SubspaceMineESP ~= false end,
        function()
            _G.SubspaceMineESP = not (_G.SubspaceMineESP ~= false)
            if _G.refreshMineESP then pcall(_G.refreshMineESP) end
        end)

    -- ── TELEPORT ──
    currentCategory = "TELEPORT"
    section("── TELEPORT ──")
    toggleRow("TP Mode: Clone",
        function() return tostring(_G.MonsterTPMode or "flash"):lower() == "clone" end,
        function()
            local mode = tostring(_G.MonsterTPMode or "flash"):lower()
            _G.MonsterTPMode = (mode == "clone") and "flash" or "clone"
            if type(_G.MonsterCfg) == "table" then _G.MonsterCfg.tpMode = _G.MonsterTPMode end
        end)

    -- ── UTILITY ──
    currentCategory = "UTILITY"
    section("── UTILITY ──")
    local openPriorityBtn = UI.button({
        parent = scroll,
        y = 0,
        h = 42,
        text = "Open Priority List",
        onClick = function()
            local pg = LP:FindFirstChild("PlayerGui")
            local p = (pg and pg:FindFirstChild("PriorityList"))
                or (guiParent and guiParent:FindFirstChild("PriorityList"))
            if p then p.Visible = not p.Visible end
        end,
    })
    openPriorityBtn.LayoutOrder = (function() order = order + 1; return order end)()
    openPriorityBtn.Size = UDim2.new(1, -12, 0, 42)
    openPriorityBtn.TextSize = 13
    registerFilter(openPriorityBtn, "Open Priority List")

    local openTpBtn = UI.button({
        parent = scroll,
        y = 0,
        h = 42,
        text = "Open TP Settings",
        onClick = function()
            if type(_G.MonsterOpenTpSettings) == "function" then pcall(_G.MonsterOpenTpSettings)
            elseif type(openSettings) == "function" then pcall(openSettings) end
        end,
    })
    openTpBtn.LayoutOrder = (function() order = order + 1; return order end)()
    openTpBtn.Size = UDim2.new(1, -12, 0, 42)
    openTpBtn.TextSize = 13
    registerFilter(openTpBtn, "Open TP Settings")

    -- bottom bar: show all / hide
    local bottom = Instance.new("Frame", body)
    bottom.BackgroundTransparency = 1
    bottom.BorderSizePixel = 0
    bottom.AnchorPoint = Vector2.new(0, 1)
    bottom.Position = UDim2.new(0, 6, 1, -6)
    bottom.Size = UDim2.new(1, -12, 0, 40)

    UI.button({
        parent = bottom,
        y = 0,
        h = 40,
        text = "SHOW ALL",
        onClick = function()
            category = "ALL"
            searchText = ""
            search.Text = ""
            applyFilter()
            for _, c in ipairs(scroll:GetChildren()) do
                if c:IsA("Frame") or c:IsA("TextButton") or c:IsA("TextLabel") then
                    if c:GetAttribute("OrvynSearchHidden") then
                        -- no-op for this panel
                    end
                    c.Visible = true
                end
            end
        end,
    }).Size = UDim2.new(0.48, -4, 0, 40)

    local hideBtn = UI.button({
        parent = bottom,
        y = 0,
        h = 40,
        text = "HIDE",
        onClick = function() f.Visible = false end,
    })
    hideBtn.Size = UDim2.new(0.48, -4, 0, 40)
    hideBtn.Position = UDim2.new(0.52, 4, 0, 0)

    -- floating gear to open settings (always visible)
    local gearGui = Instance.new("ScreenGui")
    gearGui.Name = "MonsterSettingsGear"
    gearGui.ResetOnSpawn = false
    gearGui.IgnoreGuiInset = true
    gearGui.DisplayOrder = 141
    pcall(function() gearGui.Parent = guiParent end)
    if not gearGui.Parent then gearGui.Parent = PG end

    local gear = UI.smallButton({
        parent = gearGui,
        w = 52, h = 52,
        text = "⚙",
        textSize = 18,
        onClick = function()
            f.Visible = not f.Visible
        end,
    })
    gear.Position = UDim2.new(0, 14, 0.5, -26)
    gear.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    gear.BackgroundTransparency = 0
    UI.stroke(gear, UI.C.STROKE, 1)

    _G.MonsterOpenSettings = function()
        f.Visible = true
    end
    _G.MonsterToggleSettings = function()
        f.Visible = not f.Visible
    end
end)

-- ═══════════════════════════════════════════════════════════
-- MONSTER HUB LOGO (bottom) + rainbow title + credits
-- ═══════════════════════════════════════════════════════════
task.spawn(function()
    task.wait(2.5)
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local TweenService = game:GetService("TweenService")
    local UIS = game:GetService("UserInputService")
    local LP = Players.LocalPlayer
    while not LP do
        task.wait()
        LP = Players.LocalPlayer
    end
    local PG = LP:WaitForChild("PlayerGui")
    local guiParent = (gethui and gethui()) or game:GetService("CoreGui") or PG

    local LOGO_URL = "https://media.base44.com/images/public/6aedfabeacb8d81493f5d945/48c2c69f0_Screenshot2026-11-06201044.png"
    local LOGO_FILE = "monster_hub_logo.png"

    local function downloadLogo()
        if isfile and isfile(LOGO_FILE) then
            local ok, data = pcall(readfile, LOGO_FILE)
            if ok and type(data) == "string" and #data > 5000 then
                return true
            end
        end
        local req = (type(request) == "function" and request)
            or (type(http_request) == "function" and http_request)
            or (syn and type(syn.request) == "function" and syn.request)
            or (http and type(http.request) == "function" and http.request)
        if not req then
            return false
        end
        local ok, res = pcall(req, { Url = LOGO_URL, Method = "GET" })
        if not ok or type(res) ~= "table" then
            return false
        end
        local body = res.Body or res.body
        if type(body) ~= "string" or #body < 5000 then
            return false
        end
        if writefile then
            pcall(writefile, LOGO_FILE, body)
            return true
        end
        return false
    end

    local function resolveAsset()
        if type(getcustomasset) ~= "function" then
            return nil
        end
        if not downloadLogo() then
            return nil
        end
        local ok, asset = pcall(getcustomasset, LOGO_FILE)
        if ok and type(asset) == "string" and #asset > 0 then
            return asset
        end
        return nil
    end

    pcall(function()
        local old = guiParent:FindFirstChild("MonsterLogoUI")
        if old then
            old:Destroy()
        end
    end)

    local sg = Instance.new("ScreenGui")
    sg.Name = "MonsterLogoUI"
    sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = 999999
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function()
        sg.Parent = guiParent
    end)
    if not sg.Parent then
        sg.Parent = PG
    end

    local card = Instance.new("Frame")
    card.Name = "LogoCard"
    card.AnchorPoint = Vector2.new(0.5, 1)
    card.Position = UDim2.new(0.5, 0, 1, -18)
    card.Size = UDim2.fromOffset(380, 130)
    card.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    card.BackgroundTransparency = 0
    card.BorderSizePixel = 0
    card.Parent = sg
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)
    local stroke = Instance.new("UIStroke", card)
    stroke.Thickness = 2
    stroke.Transparency = 0.15

    local imgHolder = Instance.new("Frame")
    imgHolder.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    imgHolder.BorderSizePixel = 0
    imgHolder.Size = UDim2.fromOffset(100, 110)
    imgHolder.Position = UDim2.fromOffset(10, 10)
    imgHolder.ClipsDescendants = true
    imgHolder.Parent = card
    Instance.new("UICorner", imgHolder).CornerRadius = UDim.new(0, 12)
    local imgStroke = Instance.new("UIStroke", imgHolder)
    imgStroke.Thickness = 2
    imgStroke.Transparency = 0.1

    local img = Instance.new("ImageLabel")
    img.Name = "Logo"
    img.BackgroundTransparency = 1
    img.Size = UDim2.fromScale(1, 1)
    img.Position = UDim2.fromScale(0, 0)
    img.ScaleType = Enum.ScaleType.Fit
    img.Parent = imgHolder

    task.spawn(function()
        local asset = resolveAsset()
        if asset then
            img.Image = asset
        else
            pcall(function()
                img.Image = LOGO_URL
            end)
        end
    end)

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.BackgroundTransparency = 1
    title.Position = UDim2.fromOffset(122, 16)
    title.Size = UDim2.new(1, -134, 0, 38)
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 28
    title.Text = "MONSTER HUB"
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextYAlignment = Enum.TextYAlignment.Center
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextStrokeTransparency = 0.35
    title.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    title.Parent = card

    local glow = title:Clone()
    glow.Name = "TitleGlow"
    glow.TextTransparency = 0.5
    glow.TextStrokeTransparency = 1
    glow.ZIndex = title.ZIndex - 1
    glow.Position = title.Position + UDim2.fromOffset(0, 2)
    glow.Parent = card

    local credits = Instance.new("TextLabel")
    credits.Name = "Credits"
    credits.BackgroundTransparency = 1
    credits.Position = UDim2.fromOffset(122, 58)
    credits.Size = UDim2.new(1, -134, 0, 36)
    credits.Font = Enum.Font.GothamMedium
    credits.TextSize = 13
    credits.TextXAlignment = Enum.TextXAlignment.Left
    credits.TextYAlignment = Enum.TextYAlignment.Top
    credits.TextColor3 = Color3.fromRGB(190, 190, 200)
    credits.TextStrokeTransparency = 0.55
    credits.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    credits.TextWrapped = true
    credits.Text = "https://discord.gg/KWmXUsKpk"
    credits.Parent = card

    local line = Instance.new("Frame")
    line.Size = UDim2.new(1, -134, 0, 3)
    line.Position = UDim2.fromOffset(122, 108)
    line.BorderSizePixel = 0
    line.Parent = card
    Instance.new("UICorner", line).CornerRadius = UDim.new(1, 0)

    local hue = 0
    RunService.RenderStepped:Connect(function(dt)
        if not card.Parent then
            return
        end
        hue = (hue + dt * 0.32) % 1
        local c = Color3.fromHSV(hue, 0.9, 1)
        local c2 = Color3.fromHSV((hue + 0.12) % 1, 0.85, 1)
        title.TextColor3 = c
        glow.TextColor3 = c2
        stroke.Color = c
        imgStroke.Color = c
        line.BackgroundColor3 = c
    end)

    local finalPos = card.Position
    card.Position = UDim2.new(0.5, 0, 1, 40)
    card.BackgroundTransparency = 1
    TweenService:Create(card, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = finalPos,
        BackgroundTransparency = 0,
    }):Play()

    do
        local dragging, d0, p0
        card.Active = true
        card.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                d0 = i.Position
                p0 = card.Position
            end
        end)
        card.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)
        UIS.InputChanged:Connect(function(i)
            if not dragging then
                return
            end
            if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
                local d = i.Position - d0
                card.Position = UDim2.new(p0.X.Scale, p0.X.Offset + d.X, p0.Y.Scale, p0.Y.Offset + d.Y)
            end
        end)
    end
end)


-- ANTI-TURRET (toggle via main settings; cheap descendant scan on interval)
do
    local RunService = game:GetService("RunService")
    local Workspace = game:GetService("Workspace")
    _G.AntiTurretEnabled = _G.AntiTurretEnabled == true
    local conn
    local function scrub(root)
        for _, obj in ipairs(root:GetDescendants()) do
            if obj:IsA("BasePart") then
                local n = obj.Name
                if n:find("Turret", 1, true) or n:find("Sentry", 1, true) then
                    obj.LocalTransparencyModifier = 1
                    obj.CanCollide = false
                end
            end
        end
    end
    local function stop()
        if conn then conn:Disconnect(); conn = nil end
    end
    local function start()
        if conn then return end
        local acc = 0
        conn = RunService.Heartbeat:Connect(function(dt)
            if not _G.AntiTurretEnabled then return end
            acc += dt
            if acc < 0.35 then return end
            acc = 0
            pcall(scrub, Workspace)
        end)
    end
    _G.setAntiTurret = function(on)
        _G.AntiTurretEnabled = on and true or false
        if _G.AntiTurretEnabled then start() else stop() end
    end
    if _G.AntiTurretEnabled then start() end
end