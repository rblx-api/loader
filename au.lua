local __gIIFE_2 = (function()
        local LP = Players.LocalPlayer
        local Steal = {
            AutoStealEnabled = false,
            StealRadius = 100,
            Mode = "half",
            HalfFireRange = 10,
            HalfHoldMin = 1.3,
            HalfHoldMax = 2.6,
            HalfEntryDelay = 0.3,
            StealDelay = 1.30,
            Data = {},
            TargetEnabled = false,
            TargetName = nil,
            TargetKey = nil,
            TargetPlot = nil,
            TargetSlot = nil,
        }
        local isStealing = false
        local stealStartTime = nil
        local autoConn = nil
        local spFrame, spScreenGui, spFill, spPct, spTitle, midLine

        local function isMyPlot(plot)
            if not plot then return false end
            local sign = plot:FindFirstChild("PlotSign")
            if sign then
                local yourBase = sign:FindFirstChild("YourBase")
                if yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled then
                    return true
                end
            end
            return false
        end

        local function isMyPlotByName(plotName)
            local plots = workspace:FindFirstChild("Plots")
            if not plots then return false end
            local plot = plots:FindFirstChild(plotName)
            return isMyPlot(plot)
        end

        local function isValidStealPrompt(prompt)
            if not prompt or not prompt.Parent or not prompt.Enabled then return false end
            local state = prompt:GetAttribute("State")
            local actionText = prompt.ActionText
            return state == "Steal" or state == "Grab"
                or actionText == "Steal" or actionText == "Grab"
        end

        local function getPromptForPodium(plot, slot)
            if not plot or not slot then return nil end
            local pods = plot:FindFirstChild("AnimalPodiums")
            if not pods then return nil end
            local podium = pods:FindFirstChild(tostring(slot))
            if not podium then return nil end
            local base = podium:FindFirstChild("Base")
            if base then
                local spawn = base:FindFirstChild("Spawn")
                if spawn then
                    local att = spawn:FindFirstChild("PromptAttachment")
                    if att then
                        for _, pr in ipairs(att:GetChildren()) do
                            if pr:IsA("ProximityPrompt") and pr.ActionText and string.find(pr.ActionText, "Steal") then
                                return pr
                            end
                        end
                    end
                    for _, pr in ipairs(spawn:GetDescendants()) do
                        if pr:IsA("ProximityPrompt") and pr.ActionText and string.find(pr.ActionText, "Steal") then
                            return pr
                        end
                    end
                end
                for _, pr in ipairs(base:GetDescendants()) do
                    if pr:IsA("ProximityPrompt") and pr.ActionText and string.find(pr.ActionText, "Steal") then
                        return pr
                    end
                end
            end
            for _, pr in ipairs(podium:GetDescendants()) do
                if pr:IsA("ProximityPrompt") and pr.ActionText and string.find(pr.ActionText, "Steal") then
                    return pr
                end
            end
            return nil
        end

        local function _promptDist(prompt)
            local char = LP.Character
            if not char then return math.huge end
            local root = char:FindFirstChild("HumanoidRootPart")
                or char:FindFirstChild("UpperTorso")
                or char:FindFirstChild("Torso")
            if not root then return math.huge end
            local part = prompt.Parent
            if part and part:IsA("Attachment") then part = part.Parent end
            if part and part:IsA("BasePart") then
                return (part.Position - root.Position).Magnitude
            end
            local ok, pos = pcall(function()
                return prompt.Parent and prompt.Parent.WorldPosition
            end)
            if ok and pos then
                return (pos - root.Position).Magnitude
            end
            return math.huge
        end

        local function findNearestPrompt()
            local char = LP.Character
            if not char then return nil, nil end
            local root = char:FindFirstChild("HumanoidRootPart")
                or char:FindFirstChild("UpperTorso")
                or char:FindFirstChild("Torso")
            if not root then return nil, nil end
            local plots = workspace:FindFirstChild("Plots")
            if not plots then return nil, nil end
            local nearest, bestDist, nearestName = nil, math.huge, "Brainrot"
            local rootPos = root.Position

            if Steal.TargetEnabled and Steal.TargetPlot and Steal.TargetSlot ~= nil then
                local plot = plots:FindFirstChild(tostring(Steal.TargetPlot))
                if plot and not isMyPlot(plot) then
                    local prompt = getPromptForPodium(plot, Steal.TargetSlot)
                    if prompt and isValidStealPrompt(prompt) then
                        local d = _promptDist(prompt)
                        if d <= Steal.StealRadius then
                            local nm = (prompt.ObjectText ~= "" and prompt.ObjectText) or Steal.TargetName or "Brainrot"
                            return prompt, nm
                        end
                    end
                end
                return nil, nil
            end

            for _, plot in ipairs(plots:GetChildren()) do
                if plot:IsA("Model") and not isMyPlot(plot) then
                    local pods = plot:FindFirstChild("AnimalPodiums")
                    if pods then
                        for _, pod in ipairs(pods:GetChildren()) do
                            local base = pod:FindFirstChild("Base")
                            local sp = base and base:FindFirstChild("Spawn")
                            if sp then
                                local d = (sp.Position - rootPos).Magnitude
                                if d <= Steal.StealRadius and d < bestDist then
                                    local prompt = getPromptForPodium(plot, tonumber(pod.Name) or pod.Name)
                                    if prompt and isValidStealPrompt(prompt) then
                                        nearest = prompt
                                        bestDist = d
                                        nearestName = (prompt.ObjectText ~= "" and prompt.ObjectText) or "Brainrot"
                                    end
                                end
                            end
                        end
                    end
                end
            end
            return nearest, nearestName
        end

        local function executeSteal(prompt)
            if isStealing or not prompt or not prompt.Parent then return end
            if not Steal.Data[prompt] then
                Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
                if getconnections then
                    pcall(function()
                        for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                            if c.Function then table.insert(Steal.Data[prompt].hold, c.Function) end
                        end
                        for _, c in ipairs(getconnections(prompt.Triggered)) do
                            if c.Function then table.insert(Steal.Data[prompt].trigger, c.Function) end
                        end
                    end)
                end
            end
            local data = Steal.Data[prompt]
            if not data or not data.ready then return end
            data.ready = false
            isStealing = true
            stealStartTime = tick()
            task.spawn(function()
                for _, fn in ipairs(data.hold) do task.spawn(fn) end
                task.wait(Steal.HalfHoldMin)
                local inRange = _promptDist(prompt) <= Steal.HalfFireRange
                while true do
                    local el = tick() - (stealStartTime or tick())
                    if el > Steal.HalfHoldMax or not prompt.Parent then break end
                    if _promptDist(prompt) <= Steal.HalfFireRange then
                        if not inRange then task.wait(Steal.HalfEntryDelay) end
                        for _, fn in ipairs(data.trigger) do task.spawn(fn) end
                        break
                    end
                    task.wait()
                end
                task.wait(0.05)
                data.ready = true
                isStealing = false
            end)
        end

        local function startAutoSteal()
            if autoConn then return end
            Steal.AutoStealEnabled = true
            autoConn = RunService.Heartbeat:Connect(function()
                if not Steal.AutoStealEnabled or isStealing then return end
                if _G._NoxSemiTPActive then return end
                if _isShuttingDown and _isShuttingDown() then return end
                for prompt, _ in pairs(Steal.Data) do
                    if not prompt or not prompt.Parent then
                        Steal.Data[prompt] = nil
                    end
                end
                local prompt = findNearestPrompt()
                if prompt then
                    executeSteal(prompt)
                end
            end)
            if spFrame then spFrame.Visible = true end
            if _G._NoxProgressBar and _G._NoxProgressBar.setVisible then
                pcall(_G._NoxProgressBar.setVisible, true)
            end
            table.insert(_G._FH_TEARDOWN, function()
                if autoConn then pcall(function() autoConn:Disconnect() end) autoConn = nil end
                Steal.AutoStealEnabled = false
                isStealing = false
            end)
        end

        local function stopAutoSteal()
            if autoConn then pcall(function() autoConn:Disconnect() end) autoConn = nil end
            isStealing = false
            stealStartTime = nil
        end

        _G.AutoSteal = Steal

        do
            pcall(function()
                local old = LP.PlayerGui:FindFirstChild("StealProgressScreenGui")
                if old then old:Destroy() end
            end)

            spScreenGui = Instance.new("ScreenGui")
            spScreenGui.Name = "StealProgressScreenGui"
            spScreenGui.ResetOnSpawn = false
            spScreenGui.DisplayOrder = 200
            spScreenGui.IgnoreGuiInset = true
            spScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            pcall(function()
                if typeof(gethui) == "function" then
                    spScreenGui.Parent = gethui()
                end
            end)
            if not spScreenGui.Parent then
                pcall(function() spScreenGui.Parent = LP:WaitForChild("PlayerGui", 5) end)
            end

            local primary = (Theme and Theme.c1) or Color3.fromRGB(168, 85, 247)
            local secondary = (Theme and Theme.c2) or Color3.fromRGB(76, 29, 149)

            spFrame = Instance.new("Frame")
            spFrame.Name = "StealProgressGui"
            spFrame.Size = UDim2.new(0, 210, 0, 44)
            spFrame.Position = UDim2.new(0.5, -105, 0.5, -22)
            spFrame.AnchorPoint = Vector2.new(0.5, 1)
            spFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            spFrame.BackgroundTransparency = 0.05
            spFrame.BorderSizePixel = 0
            spFrame.Active = true
            spFrame.Visible = false
            spFrame.ZIndex = 60
            spFrame.ClipsDescendants = true
            spFrame.Parent = spScreenGui
            Instance.new("UICorner", spFrame).CornerRadius = UDim.new(0, 10)

            local border = Instance.new("UIStroke", spFrame)
            border.Color = primary
            border.Thickness = 1.5
            border.Transparency = 0.2
            border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            local borderGrad = Instance.new("UIGradient", border)
            borderGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, secondary),
                ColorSequenceKeypoint.new(0.5, primary),
                ColorSequenceKeypoint.new(1, secondary),
            })

            local Shadow = Instance.new("ImageLabel", spFrame)
            Shadow.Size = UDim2.new(1, 30, 1, 30)
            Shadow.Position = UDim2.new(0, -15, 0, -15)
            Shadow.BackgroundTransparency = 1
            Shadow.Image = "rbxassetid://5028857084"
            Shadow.ImageColor3 = Color3.fromRGB(80, 20, 120)
            Shadow.ImageTransparency = 0.7
            Shadow.ScaleType = Enum.ScaleType.Slice
            Shadow.SliceCenter = Rect.new(24, 24, 276, 276)
            Shadow.ZIndex = 59

            local dot = Instance.new("Frame", spFrame)
            dot.Size = UDim2.new(0, 6, 0, 6)
            dot.Position = UDim2.new(0, 12, 0, 11)
            dot.BackgroundColor3 = primary
            dot.BorderSizePixel = 0
            dot.ZIndex = 61
            Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 3)

            spTitle = Instance.new("TextLabel", spFrame)
            spTitle.Text = "AUTO GRAB"
            spTitle.TextSize = 11
            spTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
            spTitle.Font = Enum.Font.GothamBold
            spTitle.Size = UDim2.new(1, -100, 0, 14)
            spTitle.Position = UDim2.new(0, 24, 0, 7)
            spTitle.BackgroundTransparency = 1
            spTitle.ZIndex = 61

            spPct = Instance.new("TextLabel", spFrame)
            spPct.Text = "0%"
            spPct.TextSize = 11
            spPct.TextColor3 = Color3.fromRGB(210, 225, 255)
            spPct.Font = Enum.Font.GothamBold
            spPct.Size = UDim2.new(0, 80, 0, 14)
            spPct.Position = UDim2.new(1, -92, 0, 7)
            spPct.BackgroundTransparency = 1
            spPct.TextXAlignment = Enum.TextXAlignment.Right
            spPct.ZIndex = 61

            local track = Instance.new("Frame", spFrame)
            track.Size = UDim2.new(1, -24, 0, 8)
            track.Position = UDim2.new(0, 12, 1, -16)
            track.BackgroundColor3 = Color3.fromRGB(23, 26, 36)
            track.BorderSizePixel = 0
            track.ClipsDescendants = true
            track.ZIndex = 61
            Instance.new("UICorner", track).CornerRadius = UDim.new(0, 4)
            local trackBorder = Instance.new("UIStroke", track)
            trackBorder.Color = primary
            trackBorder.Thickness = 0.8
            trackBorder.Transparency = 0.5

            midLine = Instance.new("Frame")
            midLine.Name = "MidLine"
            midLine.Size = UDim2.new(0, 2, 1, 0)
            midLine.Position = UDim2.new(0.5, -1, 0, 0)
            midLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            midLine.BackgroundTransparency = 0.15
            midLine.BorderSizePixel = 0
            midLine.ZIndex = 63
            midLine.Parent = track
            Instance.new("UICorner", midLine).CornerRadius = UDim.new(0, 1)

            spFill = Instance.new("Frame", track)
            spFill.Size = UDim2.new(0, 0, 1, 0)
            spFill.BackgroundColor3 = Color3.fromRGB(160, 32, 240)
            spFill.BorderSizePixel = 0
            spFill.ZIndex = 62
            Instance.new("UICorner", spFill).CornerRadius = UDim.new(0, 4)
            local fillGrad = Instance.new("UIGradient", spFill)
            fillGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(120, 20, 180)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 100, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 32, 240)),
            })

            pcall(function()
                local loaded = false
                if loadGuiPosition then
                    loaded = loadGuiPosition("StealProgressGui", spFrame)
                end
                if not loaded and Config then
                    local p = Config.get("steal_progress_pos", nil)
                    if type(p) == "table" and #p >= 4 then
                        spFrame.Position = UDim2.new(p[1], p[2], p[3], p[4])
                        if saveGuiPosition then
                            saveGuiPosition("StealProgressGui", spFrame)
                        end
                    end
                end
            end)

            local function saveProgressPos()
                if not spFrame then return end
                pcall(function()
                    local pos = spFrame.Position
                    local t = {
                        pos.X.Scale, pos.X.Offset,
                        pos.Y.Scale, pos.Y.Offset,
                    }
                    if Config then
                        Config.set("steal_progress_pos", t)
                        if Config.flush then Config.flush() end
                    end
                    if saveGuiPosition then
                        saveGuiPosition("StealProgressGui", spFrame)
                    end
                end)
            end

            pcall(function()
                local drag = _G.makePanelDraggable or makePanelDraggable
                if drag then
                    drag(spFrame, spFrame, "StealProgressGui")
                end
            end)

            local dragFrame = Instance.new("TextButton")
            dragFrame.Name = "ProgressDrag"
            dragFrame.Size = UDim2.new(1, 0, 1, 0)
            dragFrame.BackgroundTransparency = 1
            dragFrame.Text = ""
            dragFrame.AutoButtonColor = false
            dragFrame.ZIndex = 100
            dragFrame.Active = true
            dragFrame.Parent = spFrame

            local dragging, dragStart, frameStart, dragMoved = false, nil, nil, false
            local function toV2(p)
                if p == nil then return Vector2.zero end
                local ty = typeof(p)
                if ty == "Vector2" then return p end
                if ty == "Vector3" then return Vector2.new(p.X, p.Y) end
                if type(p) == "table" and p.X ~= nil then
                    return Vector2.new(tonumber(p.X) or 0, tonumber(p.Y) or 0)
                end
                return Vector2.zero
            end

            local function beginDrag(inp)
                if _G._FH_GuiLocked then return end
                dragging = true
                dragStart = toV2(inp and inp.Position)
                frameStart = spFrame.Position
                dragMoved = false
            end

            local function endDrag()
                if not dragging then return end
                dragging = false
                if dragMoved then
                    saveProgressPos()
                end
            end

            local function moveDrag(inp)
                if not dragging or not dragStart or not frameStart then return end
                local pos2 = toV2(inp and inp.Position)
                local delta = pos2 - dragStart
                if not dragMoved then
                    if delta.Magnitude < 3 then return end
                    dragMoved = true
                end
                spFrame.Position = UDim2.new(
                    frameStart.X.Scale, frameStart.X.Offset + delta.X,
                    frameStart.Y.Scale, frameStart.Y.Offset + delta.Y
                )
            end

            dragFrame.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1
                    or inp.UserInputType == Enum.UserInputType.Touch then
                    beginDrag(inp)
                end
            end)
            dragFrame.InputEnded:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1
                    or inp.UserInputType == Enum.UserInputType.Touch then
                    endDrag()
                end
            end)
            UserInputService.InputChanged:Connect(function(inp)
                if not dragging then return end
                if inp.UserInputType ~= Enum.UserInputType.MouseMovement
                    and inp.UserInputType ~= Enum.UserInputType.Touch then return end
                moveDrag(inp)
            end)
            UserInputService.InputEnded:Connect(function(inp)
                if not dragging then return end
                if inp.UserInputType == Enum.UserInputType.MouseButton1
                    or inp.UserInputType == Enum.UserInputType.Touch then
                    endDrag()
                end
            end)
            pcall(function()
                if UserInputService.TouchEnded then
                    UserInputService.TouchEnded:Connect(function()
                        if dragging then endDrag() end
                    end)
                end
            end)

            local shown, barAcc = 0, 0
            local _pbConn = RunService.Heartbeat:Connect(function(dt)
                if _GEN and _G._FH_NOX_GEN and _GEN ~= _G._FH_NOX_GEN then return end
                local on = Steal.AutoStealEnabled
                if spFrame then spFrame.Visible = on end
                if not on then return end
                local prompt, name = findNearestPrompt()
                local hasTarget = prompt ~= nil
                local p = 0
                if isStealing and stealStartTime then
                    p = math.clamp((tick() - stealStartTime) / Steal.HalfHoldMax, 0, 1)
                elseif hasTarget then
                    p = 1
                end
                shown = shown + (p - shown) * math.clamp(dt * 14, 0, 1)
                barAcc = barAcc + dt
                if barAcc < 1/30 then return end
                barAcc = 0
                local fillPercent = math.clamp(shown, 0, 1)
                if spFill then spFill.Size = UDim2.new(fillPercent, 0, 1, 0) end
                if hasTarget then
                    if spTitle then spTitle.Text = name or "Stealing..." end
                    if spPct then
                        spPct.Text = string.format("%d%%", math.floor(fillPercent * 100))
                        spPct.TextColor3 = primary
                    end
                else
                    if spTitle then spTitle.Text = "AUTO GRAB" end
                    if spPct then
                        spPct.Text = "searching..."
                        spPct.TextColor3 = Color3.fromRGB(150, 160, 190)
                    end
                end
            end)

            local function setProgressVisible(v)
                v = v and true or false
                if spFrame then spFrame.Visible = v end
                if not v then
                    shown = 0
                    if spFill then spFill.Size = UDim2.new(0, 0, 1, 0) end
                    if spPct then spPct.Text = "0%" end
                end
            end

            _G._CursedSetProgressBarVisible = setProgressVisible
            _G._NoxProgressBar = {
                frame = spFrame,
                shadow = Shadow,
                fill = spFill,
                pct = spPct,
                setVisible = setProgressVisible,
            }

            table.insert(_G._FH_TEARDOWN, function()
                pcall(function() if _pbConn then _pbConn:Disconnect() end end)
                pcall(function() if spScreenGui then spScreenGui:Destroy() end end)
            end)
        end

        _G._NoxStartAutoSteal = startAutoSteal
        _G._NoxStopAutoSteal = stopAutoSteal
        _G._NoxIsMyPlotByName = isMyPlotByName
        _G._NoxIsValidStealPrompt = isValidStealPrompt
        _G._NoxFindNearestPrompt = function()
            local p = findNearestPrompt()
            return p
        end
    end)()
    local Steal = _G.AutoSteal
    local function startAutoSteal(...) return _G._NoxStartAutoSteal(...) end
    local function stopAutoSteal(...) return _G._NoxStopAutoSteal(...) end
    local function isMyPlotByName(...) return _G._NoxIsMyPlotByName(...) end
    local function isValidStealPrompt(...) return _G._NoxIsValidStealPrompt(...) end
    local function findNearestPrompt(...) return _G._NoxFindNearestPrompt(...) end

STEAL TARGET

    _G.StealTarget = (function()
        local Players = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local TweenService = game:GetService("TweenService")
        local LP = Players.LocalPlayer
        local gui = nil
        local scroll = nil
        local selectedName = nil
        local rotConns = {}
        local refreshConn = nil
        local knownCases = {}
        local lastFingerprint = ""
        local searchQuery = ""
        local searchBox = nil
        local targetHighlight = nil
        local targetHighlightModel = nil
        local targetTracer = nil          -- Drawing line or Beam
        local targetTracerAtt0 = nil
        local targetTracerAtt1 = nil
        local targetTracerConn = nil
        local targetTracerMode = nil      -- "drawing" | "beam"
        local updateTargetHighlight
        local hlRefreshConn = nil

        local function themePrimary()
            if Theme and typeof(Theme.c1) == "Color3" then return Theme.c1 end
            if T and typeof(T.Primary) == "Color3" then return T.Primary end
            return Color3.fromRGB(168, 85, 247)
        end

        local function destroyGui()
            if refreshConn then
                pcall(function() task.cancel(refreshConn) end)
                refreshConn = nil
            end
            for _, c in pairs(rotConns) do pcall(function() c:Disconnect() end) end
            rotConns = {}
            knownCases = {}
            lastFingerprint = ""
            searchBox = nil

            if gui then pcall(function() gui:Destroy() end) gui = nil scroll = nil end
        end

        local function themeSecondary()
            if T and typeof(T.Text) == "Color3" then return T.Text end
            return Color3.fromRGB(250, 245, 235)
        end

        local function themeColors()
            local p = themePrimary()
            local s = themeSecondary()
            local p40 = Color3.new(p.R * 0.40, p.G * 0.40, p.B * 0.40)
            local p12 = Color3.new(math.max(0.03, p.R * 0.12), math.max(0.03, p.G * 0.12), math.max(0.03, p.B * 0.12))
            local p25 = Color3.new(math.max(0.06, p.R * 0.22), math.max(0.06, p.G * 0.22), math.max(0.06, p.B * 0.22))
            return {
                primary = p,
                secondary = s,
                card = p25,
                cardSel = p40,
                titleBar = p12,
                closeBg = Color3.new(math.max(0.04, p.R * 0.15), math.max(0.04, p.G * 0.15), math.max(0.04, p.B * 0.15)),
                body = Color3.fromRGB(18, 16, 14),
                text = Color3.fromRGB(230, 235, 255),
                stroke = Color3.fromRGB(255, 255, 255),
            }
        end

        local function formatMoney(n)
            if type(n) ~= "number" then return tostring(n) end
            local abs = math.abs(n)
            if abs >= 1e12 then return string.format("%.1fT", n / 1e12):gsub("%.0T", "T")
            elseif abs >= 1e9 then return string.format("%.1fB", n / 1e9):gsub("%.0B", "B")
            elseif abs >= 1e6 then return string.format("%.1fM", n / 1e6):gsub("%.0M", "M")
            elseif abs >= 1e3 then return string.format("%.1fK", n / 1e3):gsub("%.0K", "K")
            else return tostring(math.floor(n + 0.5)) end
        end

        local MUTATION_MULT = {
            ["gold"] = 1.25, ["golden"] = 1.25,
            ["diamond"] = 1.5,
            ["bloodrot"] = 2, ["blood"] = 2, ["bloodmoon"] = 2,
            ["candy"] = 4, ["celestial"] = 4,
            ["lava"] = 6, ["molten"] = 6,
            ["galaxy"] = 7, ["galactic"] = 7,
            ["yin yang"] = 7.5, ["yinyang"] = 7.5, ["yin"] = 7.5,
            ["radioactive"] = 8.5,
            ["cursed"] = 9,
            ["rainbow"] = 10, ["divine"] = 10,
            ["cyber"] = 11,
            ["phantom"] = 12,
            ["crystal"] = 13,
            ["neon"] = 4,
        }
        local TRAIT_MULT = {
            ["strawberry"] = 9, ["meowl"] = 8, ["john pork"] = 7.5, ["skibidi"] = 7,
            ["pink egg"] = 6.5, ["rainbow balloon"] = 6.5, ["nyan"] = 5, ["nyan cat"] = 6,
            ["fireworks"] = 5, ["firework"] = 5, ["fire"] = 5, ["lightning"] = 5,
            ["rose"] = 5, ["disco"] = 4, ["glitched"] = 4, ["glitch"] = 5,
            ["crab"] = 4, ["crab rave"] = 5, ["zombie"] = 4, ["ufo"] = 2,
            ["taco"] = 2, ["taco rain"] = 3, ["snowy"] = 2, ["snow"] = 3,
            ["wet"] = 1.5, ["sleepy"] = 0.5, ["comet"] = 2.5, ["comet-struck"] = 2.5,
            ["asteroid"] = 4, ["la vacca"] = 4, ["bombardiro"] = 3, ["bombardino"] = 3,
            ["halo"] = 5, ["lucky"] = 5, ["sombrero"] = 5, ["brazil"] = 5,
            ["paint"] = 5, ["spider"] = 4.5, ["bubblegum"] = 3, ["shark"] = 3,
            ["galactic"] = 3, ["explosive"] = 3, ["skeleton"] = 3, ["witch"] = 3,
            ["santa"] = 4, ["reindeer"] = 6, ["granny"] = 5.5, ["pink balloon"] = 5.5,
            ["red balloon"] = 5, ["blue balloon"] = 4, ["green balloon"] = 3.5,
            ["orange balloon"] = 3, ["1 year"] = 5.5, ["strawberry elephant"] = 9,
        }

        local function lookupMult(map, text)
            if not text or text == "" then return nil, nil end
            local low = string.lower(tostring(text)):gsub("^%s+", ""):gsub("%s+$", "")
            if map[low] then return map[low], low end

            local bestK, bestV, bestLen = nil, nil, 0
            for k, v in pairs(map) do
                if #k > bestLen and low:find(k, 1, true) then
                    bestK, bestV, bestLen = k, v, #k
                end
            end
            return bestV, bestK
        end

        local function getMutationInfo(prompt, spawn, plot, pod)
            local mut = nil
            local function tryAttr(inst)
                if not inst then return end
                for _, a in ipairs({"Mutation", "mutation", "Variant", "variant", "Rarity", "rarity", "Skin", "skin"}) do
                    local ok, v = pcall(function() return inst:GetAttribute(a) end)
                    if ok and v ~= nil and tostring(v) ~= "" and tostring(v) ~= "None" and tostring(v) ~= "nil" and tostring(v) ~= "Default" then
                        return tostring(v)
                    end
                end
            end
            mut = tryAttr(prompt) or tryAttr(spawn)
            if pod then mut = mut or tryAttr(pod) end
            local playerNames = {}
            for _, p in pairs(Players:GetPlayers()) do playerNames[p.Name] = true end
            local nearModel = nil
            if spawn and plot then
                local best, bestD = nil, 12
                for _, v in ipairs(plot:GetDescendants()) do
                    if v:IsA("Model") and not playerNames[v.Name] then
                        local rp = v.PrimaryPart or v:FindFirstChild("RootPart") or v:FindFirstChildWhichIsA("BasePart")
                        if rp then
                            local d = (rp.Position - spawn.Position).Magnitude
                            if d < bestD then bestD = d; best = v end
                        end
                    end
                end
                nearModel = best
                if best then
                    mut = mut or tryAttr(best)
                    for _, d in ipairs(best:GetDescendants()) do
                        if d:IsA("TextLabel") and d.Text and #d.Text > 0 and #d.Text < 40 then
                            local t = d.Text
                            local mv = lookupMult(MUTATION_MULT, t)
                            if mv then mut = mut or t end
                        end
                        if not mut then mut = tryAttr(d) end
                        if mut then break end
                    end
                end
            end

            if not mut and prompt and prompt.ObjectText then
                local mv, mk = lookupMult(MUTATION_MULT, prompt.ObjectText)
                if mk then mut = mk end
            end
            return mut, nearModel
        end

        local function detectTraits(prompt, spawn, model)
            local traits = {}
            local function addTrait(text)
                local mult, key = lookupMult(TRAIT_MULT, text)
                if mult and key and not traits[key] then
                    traits[key] = mult
                end
            end
            local function scanInst(inst)
                if not inst then return end
                for _, a in ipairs({"Trait", "trait", "Traits", "traits", "Trait1", "Trait2", "Trait3"}) do
                    local ok, v = pcall(function() return inst:GetAttribute(a) end)
                    if ok and v ~= nil and tostring(v) ~= "" then

                        if type(v) == "table" then
                            for _, x in pairs(v) do addTrait(tostring(x)) end
                        else
                            for part in string.gmatch(tostring(v), "[^,;/|]+") do
                                addTrait(part)
                            end
                        end
                    end
                end
            end
            scanInst(prompt)
            scanInst(spawn)
            scanInst(model)
            if model then
                for _, d in ipairs(model:GetDescendants()) do
                    scanInst(d)
                    if d:IsA("TextLabel") and d.Text then addTrait(d.Text) end
                    if d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
                        for _, l in ipairs(d:GetDescendants()) do
                            if l:IsA("TextLabel") and l.Text then addTrait(l.Text) end
                        end
                    end
                end
            end
            if spawn then
                for _, attName in ipairs({"PromptAttachment", "Attachment"}) do
                    local att = spawn:FindFirstChild(attName)
                    if att then
                        for _, d in ipairs(att:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Text then addTrait(d.Text) end
                        end
                    end
                end
            end
            return traits
        end

        local function parseMoneyNumber(t)
            if type(t) ~= "string" then return nil end
            local s = t:gsub("%s+", ""):gsub("%$", ""):gsub("/s", ""):gsub("/S", "")
            local num, suf = s:match("^([%d%.]+)([KkMmBbTt]?)$")
            if not num then return nil end
            local n = tonumber(num)
            if not n then return nil end
            local f = string.lower(suf or "")
            if f == "k" then n = n * 1e3
            elseif f == "m" then n = n * 1e6
            elseif f == "b" then n = n * 1e9
            elseif f == "t" then n = n * 1e12 end
            return n
        end

        local function isMoneyText(t)
            if type(t) ~= "string" or t == "" then return false end
            return t:find("%$") ~= nil or t:find("/s") ~= nil
                or t:find("M/s") ~= nil or t:find("K/s") ~= nil
                or t:find("B/s") ~= nil or t:find("T/s") ~= nil
        end

        local function collectMoneyFromGui(gui)
            local best = ""
            for _, label in ipairs(gui:GetDescendants()) do
                if label:IsA("TextLabel") then
                    local t = label.Text
                    if isMoneyText(t) then
                        best = t:gsub("%s+", "")
                        break
                    end
                end
            end
            return best
        end

        local function getBaseGeneration(prompt, name)
            local gen = 0
            pcall(function()
                local Animals = require(game.ReplicatedStorage.Datas.Animals)
                if not Animals then return end
                local entry = Animals[name]
                if not entry and name then
                    local base = name:match("^([^%[%(%|]+)")
                    if base then
                        base = base:gsub("%s+$", "")
                        entry = Animals[base]
                    end
                end
                if entry then
                    gen = entry.Generation or entry.generation or entry.Income or entry.Gen or 0
                end
            end)
            if (not gen or gen == 0) and prompt then
                for _, a in ipairs({"Generation", "generation", "Income", "Gen", "BaseGeneration", "BaseIncome"}) do
                    local ok, v = pcall(function() return prompt:GetAttribute(a) end)
                    if ok and type(v) == "number" and v > 0 then gen = v break end
                end
            end
            return type(gen) == "number" and gen or 0
        end

        local function computeFinalIncome(baseGen, mutName, traits)
            if not baseGen or baseGen <= 0 then return 0 end
            local mutMult = 1
            if mutName then
                local m = lookupMult(MUTATION_MULT, mutName)
                if m then mutMult = m end
            end
            local traitSum = 0
            if traits then
                for _, m in pairs(traits) do
                    if type(m) == "number" then traitSum = traitSum + m end
                end
            end
            local totalMult = mutMult + traitSum
            if totalMult < 0.01 then totalMult = 1 end
            return baseGen * totalMult
        end

        local function getBrainrotMoney(prompt, spawn, mutName, traits, petName)

            local money = ""
            if spawn then
                for _, attName in ipairs({"PromptAttachment", "Attachment"}) do
                    local att = spawn:FindFirstChild(attName)
                    if att then
                        for _, child in ipairs(att:GetDescendants()) do
                            if child:IsA("BillboardGui") or child.Name == "AnimalOverhead" then
                                local m = collectMoneyFromGui(child:IsA("BillboardGui") and child or child)
                                if m ~= "" then money = m break end
                            end
                        end
                        local overhead = att:FindFirstChild("AnimalOverhead")
                        if money == "" and overhead then
                            money = collectMoneyFromGui(overhead)
                        end
                    end
                    if money ~= "" then break end
                end
                if money == "" then
                    for _, child in ipairs(spawn:GetChildren()) do
                        if child:IsA("BillboardGui") then
                            local m = collectMoneyFromGui(child)
                            if m ~= "" then money = m break end
                        end
                    end
                end
            end

            if money ~= "" then
                if not money:find("%$") then money = "$" .. money end
                if not money:find("/s") then money = money .. "/s" end
                return money
            end

            local name = petName or (prompt and prompt.ObjectText) or ""
            local base = getBaseGeneration(prompt, name)
            if base <= 0 then return "" end
            local final = computeFinalIncome(base, mutName, traits)
            if final <= 0 then return "" end
            money = "$" .. formatMoney(final) .. "/s"
            return money
        end

        local function collectAllBrainrots()
            local plots = workspace:FindFirstChild("Plots")
            if not plots then return {} end
            local playerNames = {}
            for _, p in pairs(Players:GetPlayers()) do playerNames[p.Name] = true end
            local list = {}
            for _, plot in ipairs(plots:GetChildren()) do
                if plot:IsA("Model") and not isMyPlotByName(plot.Name) then
                    local pods = plot:FindFirstChild("AnimalPodiums")
                    if pods then
                        for _, pod in ipairs(pods:GetChildren()) do
                            local slot = tonumber(pod.Name:match("%d+")) or 0
                            local base = pod:FindFirstChild("Base") or pod
                            local sp = base and base:FindFirstChild("Spawn")
                            if not sp then continue end
                            local prompt = nil
                            local att = sp:FindFirstChild("PromptAttachment")
                            if att then
                                for _, pr in ipairs(att:GetChildren()) do
                                    if pr:IsA("ProximityPrompt") and isValidStealPrompt(pr) then prompt = pr break end
                                end
                            end
                            if not prompt then
                                for _, pr in ipairs(sp:GetDescendants()) do
                                    if pr:IsA("ProximityPrompt") and isValidStealPrompt(pr) then prompt = pr break end
                                end
                            end
                            if not prompt then continue end
                            local petName = tostring(prompt.ObjectText or ""):gsub("^%s+", ""):gsub("%s+$", "")
                            if petName == "" or petName == "Pet" then
                                local best, bestD = nil, 12
                                for _, v in ipairs(plot:GetDescendants()) do
                                    if v:IsA("Model") and not playerNames[v.Name] and not v:IsDescendantOf(pod) then
                                        local rp = v.PrimaryPart or v:FindFirstChild("RootPart") or v:FindFirstChild("HumanoidRootPart") or v:FindFirstChildWhichIsA("BasePart")
                                        if rp then
                                            local d = (rp.Position - sp.Position).Magnitude
                                            if d < bestD then bestD = d; best = v end
                                        end
                                    end
                                end
                                if best then petName = best.Name end
                            end
                            if not petName or petName == "" or petName == "Pet" then continue end
                            local mut, nearModel = getMutationInfo(prompt, sp, plot, pod)
                            local traits = detectTraits(prompt, sp, nearModel)
                            local display = petName
                            if mut and mut ~= "" and not petName:lower():find(tostring(mut):lower(), 1, true) then
                                display = petName .. " [" .. tostring(mut) .. "]"
                            end
                            local traitNames = {}
                            for k, _ in pairs(traits) do table.insert(traitNames, k) end
                            if #traitNames > 0 then
                                table.sort(traitNames)
                                display = display .. " {" .. table.concat(traitNames, ",") .. "}"
                            end
                            local money = getBrainrotMoney(prompt, sp, mut, traits, petName)
                            local key = plot.Name .. "|" .. tostring(slot) .. "|" .. petName .. "|" .. tostring(mut or "") .. "|" .. table.concat(traitNames, ",")
                            local disp = display
                            if money ~= "" then
                                disp = display .. "\n" .. money
                            end
                            table.insert(list, {
                                key = key,
                                name = petName,
                                display = display,
                                label = disp,
                                money = money,
                                mutation = mut,
                                traits = traits,
                                prompt = prompt,
                                spawn = sp,
                                plot = plot,
                                plotName = plot.Name,
                                slot = slot,
                            })
                        end
                    end
                end
            end
            table.sort(list, function(a, b)
                if a.name:lower() == b.name:lower() then
                    return (a.mutation or "") < (b.mutation or "")
                end
                return a.name:lower() < b.name:lower()
            end)
            return list
        end

        local function isStructuralModel(v)
            if not v or not v:IsA("Model") then return true end
            local n = string.lower(v.Name or "")
            local banned = {
                "plot", "plots", "podium", "animalpodium", "animalpodiums", "base", "spawn",
                "purchases", "plotblock", "plotsign", "yourbase", "channel", "decoration",
                "floor", "wall", "fence", "door", "part", "model", "folder", "workspace",
            }
            for i = 1, #banned do
                if n == banned[i] or n:find(banned[i], 1, true) then

                    if n == banned[i] then return true end
                end
            end

            local p = v.Parent
            if p and (p.Name == "AnimalPodiums" or p.Name == "Plots" or p.Name == "Purchases") then
                return true
            end
            if v:FindFirstChild("AnimalPodiums") or v:FindFirstChild("PlotSign") or v:FindFirstChild("Purchases") then
                return true
            end
            return false
        end

        local function modelScore(v, name, spawnPos)
            if isStructuralModel(v) then return nil end
            local playerNames = {}
            for _, p in pairs(Players:GetPlayers()) do playerNames[p.Name] = true end
            if playerNames[v.Name] then return nil end

            local hasMesh = false
            local partCount = 0
            for _, d in ipairs(v:GetDescendants()) do
                if d:IsA("BasePart") then
                    partCount = partCount + 1
                    if d:IsA("MeshPart") or d:FindFirstChildOfClass("SpecialMesh") then hasMesh = true end
                end
            end
            if partCount < 1 then return nil end
            local rp = v.PrimaryPart or v:FindFirstChild("RootPart") or v:FindFirstChild("HumanoidRootPart") or v:FindFirstChildWhichIsA("BasePart")
            if not rp then return nil end
            local dist = spawnPos and (rp.Position - spawnPos).Magnitude or 0
            if spawnPos and dist > 18 then return nil end
            local score = 100 - dist
            if v.Name == name then score = score + 50 end
            if name and v.Name:lower():find(tostring(name):lower(), 1, true) then score = score + 25 end
            if hasMesh then score = score + 10 end

            local ok, cf, size = pcall(function() return v:GetBoundingBox() end)
            if ok and size then
                local mag = size.Magnitude
                if mag > 40 then score = score - 40 end
                if mag < 15 then score = score + 15 end
            end
            return score, rp
        end

        local function findModelForName(name, preferSpawn)
            local plots = workspace:FindFirstChild("Plots")
            if not plots then return nil end
            local spawnPos = preferSpawn and preferSpawn.Position or nil
            local best, bestScore = nil, -1e9

            for _, v in ipairs(plots:GetDescendants()) do
                if v:IsA("Model") and v.Name == name then
                    local sc = modelScore(v, name, spawnPos)
                    if sc and sc > bestScore then bestScore = sc; best = v end
                end
            end
            if best then return best end

            if spawnPos then
                for _, v in ipairs(plots:GetDescendants()) do
                    if v:IsA("Model") then
                        local sc = modelScore(v, name, spawnPos)
                        if sc and sc > bestScore then bestScore = sc; best = v end
                    end
                end
            end
            return best
        end

        local function attachViewport(vp, data)
            task.spawn(function()
                if not vp or not vp.Parent then return end
                for _, c in ipairs(vp:GetChildren()) do
                    if c:IsA("Model") then return end
                end
                local model = findModelForName(data.name, data.spawn)
                if not model or not vp.Parent then return end
                local clone = model:Clone()
                for _, d in ipairs(clone:GetDescendants()) do
                    if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Highlight")
                        or d:IsA("ProximityPrompt") or d:IsA("BillboardGui") or d:IsA("SurfaceGui")
                        or d:IsA("ClickDetector") or d:IsA("TouchTransmitter") then
                        pcall(function() d:Destroy() end)
                    end
                end

                for _, ch in ipairs(clone:GetChildren()) do
                    local ln = string.lower(ch.Name or "")
                    if ch:IsA("Model") and (ln:find("podium") or ln:find("base") or ln == "spawn") then
                        pcall(function() ch:Destroy() end)
                    end
                end
                clone.Parent = vp
                local cam = vp.CurrentCamera
                if not cam then
                    cam = Instance.new("Camera")
                    cam.Parent = vp
                    vp.CurrentCamera = cam
                end
                local ok, cf, size = pcall(function() return clone:GetBoundingBox() end)
                if not ok or not size then return end

                if size.Magnitude > 50 then
                    pcall(function() clone:Destroy() end)
                    return
                end
                local dist = math.max(size.Magnitude * 1.25, 2.5)
                local center = cf.Position
                cam.CFrame = CFrame.new(center + Vector3.new(dist * 0.85, size.Y * 0.25, dist * 0.85), center)
            end)
        end

        local function getSelHighlightColor()
            return Color3.fromRGB(255, 255, 255)
        end

        local function clearTargetTracer()
            if targetTracerConn then
                pcall(function() targetTracerConn:Disconnect() end)
                targetTracerConn = nil
            end
            if targetTracer then
                pcall(function()
                    if typeof(targetTracer) == "Instance" then
                        targetTracer:Destroy()
                    elseif type(targetTracer) == "table" and targetTracer.Remove then
                        targetTracer:Remove()
                    elseif type(targetTracer) == "table" and targetTracer.Destroy then
                        targetTracer:Destroy()
                    end
                end)
                targetTracer = nil
            end
            if targetTracerAtt0 then
                pcall(function() targetTracerAtt0:Destroy() end)
                targetTracerAtt0 = nil
            end
            if targetTracerAtt1 then
                pcall(function() targetTracerAtt1:Destroy() end)
                targetTracerAtt1 = nil
            end
            targetTracerMode = nil
        end

        local function clearTargetHighlight()
            clearTargetTracer()
            if targetHighlight then
                pcall(function() targetHighlight:Destroy() end)
                targetHighlight = nil
            end
            targetHighlightModel = nil
        end

        local function stopHighlightRefresh()
            if hlRefreshConn then
                pcall(function() task.cancel(hlRefreshConn) end)
                hlRefreshConn = nil
            end
            if targetTracerConn then
                pcall(function() targetTracerConn:Disconnect() end)
                targetTracerConn = nil
            end
        end

        local function getTargetWorldPart()
            if not Steal.TargetKey then return nil end
            local plots = workspace:FindFirstChild("Plots")
            if not plots then return nil end
            local plot = Steal.TargetPlot and plots:FindFirstChild(Steal.TargetPlot)
            if not plot then return nil end
            local pods = plot:FindFirstChild("AnimalPodiums")
            if not pods then return nil end
            local pod = nil
            for _, p in ipairs(pods:GetChildren()) do
                local n = tonumber(p.Name:match("%d+")) or 0
                if n == Steal.TargetSlot then pod = p break end
            end
            if not pod then return nil end
            local base = pod:FindFirstChild("Base") or pod
            local sp = base and base:FindFirstChild("Spawn")
            if not sp then return nil end
            local model = findModelForName(Steal.TargetName or "", sp)
            if model then
                local part = model:FindFirstChild("HumanoidRootPart")
                    or model.PrimaryPart
                    or model:FindFirstChildWhichIsA("BasePart", true)
                return model, part
            end
            -- fallback: any BasePart under spawn
            local part = sp:FindFirstChildWhichIsA("BasePart", true) or (sp:IsA("BasePart") and sp)
            return sp, part
        end

        local function ensureWhiteHighlight(model)
            if not model then return end
            if targetHighlight and targetHighlight.Parent and targetHighlightModel == model then
                targetHighlight.FillColor = Color3.fromRGB(255, 255, 255)
                targetHighlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                targetHighlight.OutlineTransparency = 0
                targetHighlight.FillTransparency = 0.45
                targetHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                return
            end
            if targetHighlight then
                pcall(function() targetHighlight:Destroy() end)
                targetHighlight = nil
            end
            local hl = Instance.new("Highlight")
            hl.Name = "NoxStealTargetHL"
            hl.Adornee = model
            hl.FillColor = Color3.fromRGB(255, 255, 255)
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.FillTransparency = 0.45
            hl.OutlineTransparency = 0
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            hl.Parent = model
            targetHighlight = hl
            targetHighlightModel = model
        end

        local function startTargetTracer(model, part)
            clearTargetTracer()
            if not part then return end
            local white = Color3.fromRGB(255, 255, 255)

            -- Prefer Drawing API (executors)
            local okDraw, line = pcall(function()
                if type(Drawing) == "table" and type(Drawing.new) == "function" then
                    return Drawing.new("Line")
                end
            end)
            if okDraw and line then
                targetTracerMode = "drawing"
                targetTracer = line
                pcall(function()
                    line.Visible = true
                    line.Color = white
                    line.Thickness = 2
                    line.Transparency = 0
                    if line.ZIndex ~= nil then line.ZIndex = 20 end
                end)
                targetTracerConn = RunService.RenderStepped:Connect(function()
                    if not Steal.TargetKey or not Steal.TargetEnabled then
                        clearTargetTracer()
                        return
                    end
                    local cam = workspace.CurrentCamera
                    local lp = Players.LocalPlayer
                    local char = lp and lp.Character
                    local hrp = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
                    local tgt = part
                    if not (tgt and tgt.Parent) then
                        local m2, p2 = getTargetWorldPart()
                        if p2 then
                            part = p2
                            tgt = p2
                            if m2 then ensureWhiteHighlight(m2:IsA("Model") and m2 or model) end
                        else
                            if targetTracer then pcall(function() targetTracer.Visible = false end) end
                            return
                        end
                    end
                    if not (cam and hrp and tgt) then
                        if targetTracer then pcall(function() targetTracer.Visible = false end) end
                        return
                    end
                    local from = cam:WorldToViewportPoint(hrp.Position)
                    local to = cam:WorldToViewportPoint(tgt.Position)
                    local onScreen = from.Z > 0 and to.Z > 0
                    pcall(function()
                        targetTracer.From = Vector2.new(from.X, from.Y)
                        targetTracer.To = Vector2.new(to.X, to.Y)
                        targetTracer.Visible = onScreen
                        targetTracer.Color = white
                    end)
                end)
                return
            end

            -- Fallback: Beam between player and target
            local lp = Players.LocalPlayer
            local char = lp and lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            targetTracerMode = "beam"
            targetTracerAtt0 = Instance.new("Attachment")
            targetTracerAtt0.Name = "NoxST_Att0"
            targetTracerAtt0.Parent = hrp
            targetTracerAtt1 = Instance.new("Attachment")
            targetTracerAtt1.Name = "NoxST_Att1"
            targetTracerAtt1.Parent = part
            local beam = Instance.new("Beam")
            beam.Name = "NoxStealTargetTracer"
            beam.Attachment0 = targetTracerAtt0
            beam.Attachment1 = targetTracerAtt1
            beam.Color = ColorSequence.new(white)
            beam.Width0 = 0.12
            beam.Width1 = 0.12
            beam.FaceCamera = true
            beam.LightEmission = 1
            beam.LightInfluence = 0
            beam.Transparency = NumberSequence.new(0.15)
            beam.Segments = 10
            beam.Parent = hrp
            targetTracer = beam

            targetTracerConn = RunService.RenderStepped:Connect(function()
                if not Steal.TargetKey or not Steal.TargetEnabled then
                    clearTargetTracer()
                    return
                end
                local c = Players.LocalPlayer and Players.LocalPlayer.Character
                local h = c and c:FindFirstChild("HumanoidRootPart")
                if h and targetTracerAtt0 and targetTracerAtt0.Parent ~= h then
                    targetTracerAtt0.Parent = h
                    if targetTracer and targetTracer.Parent then
                        targetTracer.Parent = h
                    end
                end
                if not (part and part.Parent) then
                    local m2, p2 = getTargetWorldPart()
                    if p2 and targetTracerAtt1 then
                        part = p2
                        targetTracerAtt1.Parent = p2
                        if m2 and m2:IsA("Model") then ensureWhiteHighlight(m2) end
                    end
                end
            end)
        end

        local function startHighlightRefresh()
            stopHighlightRefresh()
            hlRefreshConn = task.spawn(function()
                while Steal.TargetEnabled and Steal.TargetKey do
                    pcall(updateTargetHighlight)
                    task.wait(1.0)
                end
                hlRefreshConn = nil
            end)
        end

        updateTargetHighlight = function()
            if not Steal.TargetEnabled or not Steal.TargetKey then
                clearTargetHighlight()
                return
            end
            local model, part = getTargetWorldPart()
            if not model and not part then
                -- keep trying; don't spam destroy if briefly missing
                return
            end
            if model and model:IsA("Model") then
                ensureWhiteHighlight(model)
            elseif part then
                -- highlight parent model if any
                local m = part:FindFirstAncestorOfClass("Model") or part
                ensureWhiteHighlight(m)
            end
            -- Tracer always on while selected
            if not targetTracer or targetTracerMode == nil then
                startTargetTracer(model, part)
            elseif targetTracerMode == "beam" and targetTracerAtt1 and part and targetTracerAtt1.Parent ~= part then
                pcall(function() targetTracerAtt1.Parent = part end)
            end
        end

        local function makeCase(parent, data, colors)
            local isSel = (Steal.TargetKey ~= nil and Steal.TargetKey == data.key)
            local cell = Instance.new("Frame")
            cell.Name = "BR_" .. data.key:gsub("%W", "_")
            cell.Size = UDim2.new(0, 96, 0, 118)
            cell.BackgroundColor3 = isSel and colors.cardSel or colors.card
            cell.BackgroundTransparency = 0.1
            cell.BorderSizePixel = 0
            cell.Parent = parent
            Instance.new("UICorner", cell).CornerRadius = UDim.new(0, 12)
            local st = Instance.new("UIStroke")
            st.Name = "CaseStroke"
            st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            local selCol = Color3.fromRGB(255, 255, 255)
            st.Color = isSel and selCol or Color3.fromRGB(0, 0, 0)
            st.Thickness = isSel and 3.5 or 1
            st.Transparency = isSel and 0 or 0.55
            st.Parent = cell

            local VP = 68
            local vp = Instance.new("ViewportFrame")
            vp.Name = "VP"
            vp.Size = UDim2.new(0, VP, 0, VP)
            vp.Position = UDim2.new(0.5, -VP/2, 0, 6)
            vp.BackgroundTransparency = 1
            vp.BorderSizePixel = 0
            vp.ZIndex = 5
            vp.Parent = cell
            local cam = Instance.new("Camera")
            cam.Parent = vp
            vp.CurrentCamera = cam
            attachViewport(vp, data)

            local nameLbl = Instance.new("TextLabel")
            nameLbl.Name = "NameLbl"
            nameLbl.Size = UDim2.new(1, -6, 0, 36)
            nameLbl.Position = UDim2.new(0, 3, 1, -40)
            nameLbl.BackgroundTransparency = 1
            nameLbl.Text = data.label or data.display
            nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            nameLbl.Font = Enum.Font.GothamBold
            nameLbl.TextSize = 11
            nameLbl.TextXAlignment = Enum.TextXAlignment.Center
            nameLbl.TextYAlignment = Enum.TextYAlignment.Top
            nameLbl.TextWrapped = true
            nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
            nameLbl.ZIndex = 6
            nameLbl.Parent = cell

            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 1, 0)
            btn.BackgroundTransparency = 1
            btn.Text = ""
            btn.ZIndex = 10
            btn.Parent = cell
            btn.MouseButton1Click:Connect(function()
                if Steal.TargetKey == data.key then
                    selectedName = nil
                    Steal.TargetName = nil
                    Steal.TargetKey = nil
                    Steal.TargetPlot = nil
                    Steal.TargetSlot = nil
                    Steal.TargetEnabled = false
                else
                    selectedName = data.display
                    local ot = data.prompt and tostring(data.prompt.ObjectText or "") or data.name
                    Steal.TargetName = ot
                    Steal.TargetKey = data.key
                    Steal.TargetEnabled = true
                    Steal.TargetPlot = data.plotName
                    Steal.TargetSlot = data.slot
                end
                pcall(function()
                    Config.set("stealTargetName", Steal.TargetName)
                    Config.set("stealTargetKey", Steal.TargetKey)
                    Config.set("stealTargetPlot", Steal.TargetPlot)
                    Config.set("stealTargetSlot", Steal.TargetSlot)
                end)
                pcall(function()
                    local msg = Steal.TargetKey and (tostring(data.display) .. (data.money ~= "" and (" " .. data.money) or "")) or "None"
                    if showToast then showToast("Steal Target: " .. msg, Steal.TargetKey ~= nil) end
                end)
                refreshList(false)
                task.defer(function()
                    updateTargetHighlight()
                    if Steal.TargetKey then
                        startHighlightRefresh()
                    else
                        stopHighlightRefresh()
                    end
                end)
            end)

            knownCases[data.key] = { cell = cell, vp = vp, nameLbl = nameLbl, stroke = st, data = data }
            return cell
        end

        local function selStrokeColor(colors)
            return Color3.fromRGB(255, 255, 255)
        end

        local function paintCase(entry, colors)
            if not entry or not entry.cell then return end
            local data = entry.data
            local isSel = (Steal.TargetKey ~= nil and Steal.TargetKey == data.key)
            entry.cell.BackgroundColor3 = isSel and colors.cardSel or colors.card
            if entry.stroke then
                entry.stroke.Color = isSel and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(0, 0, 0)
                entry.stroke.Thickness = isSel and 3.5 or 1
                entry.stroke.Transparency = isSel and 0 or 0.55
            end
            if entry.nameLbl then
                entry.nameLbl.Text = data.label or data.display
                entry.nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            end
        end

        local function matchesSearch(data)
            local q = tostring(searchQuery or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
            if q == "" then return true end
            if not data then return false end
            local hay = table.concat({
                tostring(data.name or ""),
                tostring(data.display or ""),
                tostring(data.label or ""),
                tostring(data.mutation or ""),
                tostring(data.money or ""),
                tostring(data.plotName or ""),
            }, " "):lower()
            for token in string.gmatch(q, "%S+") do
                if not hay:find(token, 1, true) then
                    return false
                end
            end
            return true
        end

        function refreshList(forceRebuild)
            if not scroll then return end
            local colors = themeColors()
            local list = collectAllBrainrots()
            local keys = {}
            local set = {}
            for _, d in ipairs(list) do
                table.insert(keys, d.key)
                set[d.key] = d
            end
            table.sort(keys)
            local fp = table.concat(keys, "||")
            local structureChanged = (fp ~= lastFingerprint)

            if forceRebuild or structureChanged then
                lastFingerprint = fp

                for key, entry in pairs(knownCases) do
                    if not set[key] then
                        pcall(function() if entry.cell then entry.cell:Destroy() end end)
                        knownCases[key] = nil
                    end
                end

                for _, data in ipairs(list) do
                    if not knownCases[data.key] then
                        makeCase(scroll, data, colors)
                    else
                        knownCases[data.key].data = data
                        paintCase(knownCases[data.key], colors)
                    end
                end
            else
                for key, entry in pairs(knownCases) do
                    if set[key] then
                        entry.data = set[key]
                    end
                    paintCase(entry, colors)
                end
            end

            local visibleCount = 0
            for key, entry in pairs(knownCases) do
                if entry and entry.cell then
                    local data = entry.data or set[key]
                    local ok = matchesSearch(data)
                    entry.cell.Visible = ok and true or false
                    if ok then visibleCount = visibleCount + 1 end
                end
            end

            local emptyMsg
            if #list == 0 then
                emptyMsg = "No Brainrots found..."
            elseif visibleCount == 0 and tostring(searchQuery or ""):gsub("%s+", "") ~= "" then
                emptyMsg = "No results for "" .. tostring(searchQuery) .. """
            end

            local hasEmpty = false
            local emptyLbl = nil
            for _, c in ipairs(scroll:GetChildren()) do
                if c:IsA("TextLabel") and c.Name == "EmptyLbl" then
                    hasEmpty = true
                    emptyLbl = c
                    break
                end
            end
            if emptyMsg then
                if not emptyLbl then
                    emptyLbl = Instance.new("TextLabel")
                    emptyLbl.Name = "EmptyLbl"
                    emptyLbl.Size = UDim2.new(1, -12, 0, 40)
                    emptyLbl.BackgroundTransparency = 1
                    emptyLbl.TextColor3 = Color3.fromRGB(140, 140, 160)
                    emptyLbl.Font = Enum.Font.Gotham
                    emptyLbl.TextSize = 12
                    emptyLbl.TextWrapped = true
                    emptyLbl.Parent = scroll
                end
                emptyLbl.Text = emptyMsg
                emptyLbl.Visible = true
            else
                if emptyLbl then emptyLbl:Destroy() end
            end
        end

        local function applyThemeToGui()
            if not gui or not gui.Parent then return end
            local colors = themeColors()
            local frame = gui:FindFirstChild("Frame")
            if not frame then return end
            frame.BackgroundColor3 = colors.body
            local titleBar = frame:FindFirstChild("TitleBar")
            if titleBar then titleBar.BackgroundColor3 = colors.titleBar end
            local stroke = frame:FindFirstChildOfClass("UIStroke")
            if stroke then
                local grad = stroke:FindFirstChildOfClass("UIGradient")
                if grad then
                    grad.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, colors.primary),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
                    })
                end
            end
            local minBtnTheme = titleBar and titleBar:FindFirstChild("MinBtn")
            if minBtnTheme then minBtnTheme.BackgroundColor3 = colors.closeBg end

            for _, entry in pairs(knownCases) do
                paintCase(entry, colors)
            end
        end

        local function buildGui()
            destroyGui()
            local pg = LP:WaitForChild("PlayerGui")
            gui = Instance.new("ScreenGui")
            gui.Name = "PanelGui_StealTarget"
            gui.ResetOnSpawn = false
            gui.DisplayOrder = 210
            gui.IgnoreGuiInset = true
            gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            gui.Parent = pg

            local colors = themeColors()
            local frame = Instance.new("Frame")
            frame.Name = "Frame"
            frame.Size = UDim2.new(0, 220, 0, 310)
            frame.Position = UDim2.new(0.5, -110, 0.5, -155)
            frame.BackgroundColor3 = colors.body
            frame.BackgroundTransparency = 0.12
            frame.BorderSizePixel = 0
            frame.Active = true
            frame.Visible = false

            pcall(function()
                local loadedSize = false
                if loadGuiSize then
                    loadedSize = loadGuiSize("PanelGui_StealTarget", frame, 160, 200)
                end
                if not loadedSize then
                    local s = Config.get("steal_target_size", nil)
                    if type(s) == "table" and s[1] and s[2] then
                        local w = math.max(160, tonumber(s[1]) or 220)
                        local h = math.max(200, tonumber(s[2]) or 310)
                        frame.Size = UDim2.new(0, w, 0, h)
                    end
                end
                local loadedPos = false
                if loadGuiPosition then
                    loadedPos = loadGuiPosition("PanelGui_StealTarget", frame)
                end
                if not loadedPos then
                    local p = Config.get("steal_target_pos", nil)
                    if type(p) == "table" and #p >= 4 then
                        frame.Position = UDim2.new(p[1], p[2], p[3], p[4])
                        if saveGuiPosition then
                            saveGuiPosition("PanelGui_StealTarget", frame)
                        end
                    end
                end
            end)
            frame.Parent = gui
            frame.Visible = true
            Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)
            task.defer(function()
            end)
            local stroke = Instance.new("UIStroke")
            stroke.Color = colors.stroke
            stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            stroke.Parent = frame
            local grad = Instance.new("UIGradient")
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, colors.primary),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
            })
            grad.Rotation = 205
            grad.Parent = stroke

            local titleBar = Instance.new("Frame")
            titleBar.Name = "TitleBar"
            titleBar.Size = UDim2.new(1, 0, 0, 30)
            titleBar.BackgroundColor3 = colors.titleBar
            titleBar.BorderSizePixel = 0
            titleBar.Parent = frame
            Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 12)

            local title = Instance.new("TextLabel")
            title.Size = UDim2.new(1, -40, 1, 0)
            title.Position = UDim2.new(0, 12, 0, 0)
            title.BackgroundTransparency = 1
            title.Text = "Steal Target"
            title.TextColor3 = colors.text
            title.Font = Enum.Font.GothamBold
            title.TextSize = 15
            title.TextXAlignment = Enum.TextXAlignment.Left
            title.Parent = titleBar

            local minBtn = Instance.new("TextButton")
            minBtn.Name = "MinBtn"
            minBtn.Size = UDim2.new(0, 24, 0, 24)
            minBtn.Position = UDim2.new(1, -30, 0.5, -12)
            minBtn.BackgroundColor3 = colors.closeBg
            minBtn.Text = "–"
            minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            minBtn.Font = Enum.Font.GothamBold
            minBtn.TextSize = 16
            minBtn.AutoButtonColor = false
            minBtn.ZIndex = 25
            minBtn.Active = true
            minBtn.Parent = titleBar
            Instance.new("UICorner", minBtn).CornerRadius = UDim.new(1, 0)

            local _stMinimized = false
            local _stExpandedSize = UDim2.new(0, 220, 0, 310)
            local function toggleStealMinimize()
                if not frame then return end
                _stMinimized = not _stMinimized
                local searchWrap = frame:FindFirstChild("SearchWrap")
                if searchWrap then searchWrap.Visible = not _stMinimized end
                if scroll then scroll.Visible = not _stMinimized end
                if _stMinimized then
                    _stExpandedSize = frame.Size
                    frame.Size = UDim2.new(
                        frame.Size.X.Scale, frame.Size.X.Offset,
                        0, 30
                    )
                    minBtn.Text = "+"
                else
                    frame.Size = _stExpandedSize or UDim2.new(0, 220, 0, 310)
                    minBtn.Text = "–"
                    pcall(function()
                        if scaleStealTargetCases then scaleStealTargetCases() end
                    end)
                end
            end
            minBtn.Activated:Connect(toggleStealMinimize)
            minBtn.MouseButton1Click:Connect(toggleStealMinimize)

            pcall(function()
                local drag = _G.makePanelDraggable or makePanelDraggable
                if drag then drag(titleBar, frame, "PanelGui_StealTarget") end
            end)
            pcall(function()
                local lastSave = 0
                local function mirrorPos()
                    if not frame or not frame.Parent then return end
                    local now = tick()
                    if now - lastSave < 0.15 then return end
                    lastSave = now
                    local pos = {
                        frame.Position.X.Scale, frame.Position.X.Offset,
                        frame.Position.Y.Scale, frame.Position.Y.Offset,
                    }
                    if Config then
                        Config.set("steal_target_pos", pos)
                        if saveGuiPosition then
                            saveGuiPosition("PanelGui_StealTarget", frame)
                        end
                        if Config.flush then Config.flush() end
                    end
                end
                if titleBar then
                    titleBar.InputEnded:Connect(function(inp)
                        if inp.UserInputType == Enum.UserInputType.MouseButton1
                            or inp.UserInputType == Enum.UserInputType.Touch then
                            task.defer(mirrorPos)
                        end
                    end)
                end
                local UIS = game:GetService("UserInputService")
                UIS.InputEnded:Connect(function(inp)
                    if inp.UserInputType == Enum.UserInputType.MouseButton1
                        or inp.UserInputType == Enum.UserInputType.Touch then
                        task.defer(mirrorPos)
                    end
                end)
            end)

            local searchWrap = Instance.new("Frame")
            searchWrap.Name = "SearchWrap"
            searchWrap.Size = UDim2.new(1, -12, 0, 28)
            searchWrap.Position = UDim2.new(0, 6, 0, 34)
            searchWrap.BackgroundColor3 = colors.titleBar
            searchWrap.BackgroundTransparency = 0.08
            searchWrap.BorderSizePixel = 0
            searchWrap.ZIndex = 5
            searchWrap.Parent = frame
            Instance.new("UICorner", searchWrap).CornerRadius = UDim.new(0, 12)
            local searchStroke = Instance.new("UIStroke")
            searchStroke.Color = colors.primary
            searchStroke.Thickness = 1.2
            searchStroke.Transparency = 0.4
            searchStroke.Parent = searchWrap

            local searchIcon = Instance.new("TextLabel")
            searchIcon.Size = UDim2.new(0, 22, 1, 0)
            searchIcon.Position = UDim2.new(0, 4, 0, 0)
            searchIcon.BackgroundTransparency = 1
            searchIcon.Text = "⌕"
            searchIcon.TextColor3 = colors.text
            searchIcon.TextTransparency = 0.2
            searchIcon.Font = Enum.Font.GothamBold
            searchIcon.TextSize = 14
            searchIcon.ZIndex = 6
            searchIcon.Parent = searchWrap

            searchBox = Instance.new("TextBox")
            searchBox.Name = "SearchBox"
            searchBox.Size = UDim2.new(1, -52, 1, -4)
            searchBox.Position = UDim2.new(0, 26, 0, 2)
            searchBox.BackgroundTransparency = 1
            searchBox.ClearTextOnFocus = false
            searchBox.Text = searchQuery or ""
            searchBox.PlaceholderText = "Nom du brainrot..."
            searchBox.PlaceholderColor3 = Color3.fromRGB(140, 145, 165)
            searchBox.TextColor3 = colors.text
            searchBox.Font = Enum.Font.Gotham
            searchBox.TextSize = 12
            searchBox.TextXAlignment = Enum.TextXAlignment.Left
            searchBox.TextTruncate = Enum.TextTruncate.AtEnd
            searchBox.ZIndex = 6
            searchBox.Parent = searchWrap

            local clearBtn = Instance.new("TextButton")
            clearBtn.Name = "ClearSearch"
            clearBtn.Size = UDim2.new(0, 22, 0, 22)
            clearBtn.Position = UDim2.new(1, -24, 0.5, -11)
            clearBtn.BackgroundTransparency = 1
            clearBtn.Text = "×"
            clearBtn.TextColor3 = colors.text
            clearBtn.TextTransparency = 0.35
            clearBtn.Font = Enum.Font.GothamBold
            clearBtn.TextSize = 14
            clearBtn.ZIndex = 7
            clearBtn.Visible = (searchQuery or "") ~= ""
            clearBtn.Parent = searchWrap

            local function applySearch(textVal)
                searchQuery = tostring(textVal or "")
                clearBtn.Visible = searchQuery:gsub("%s+", "") ~= ""
                refreshList(true)
            end

            searchBox:GetPropertyChangedSignal("Text"):Connect(function()
                applySearch(searchBox.Text)
            end)
            searchBox.FocusLost:Connect(function()
                applySearch(searchBox.Text)
            end)
            clearBtn.Activated:Connect(function()
                searchBox.Text = ""
                applySearch("")
            end)
            clearBtn.MouseButton1Click:Connect(function()
                searchBox.Text = ""
                applySearch("")
            end)

            scroll = Instance.new("ScrollingFrame")
            scroll.Size = UDim2.new(1, -12, 1, -70)
            scroll.Position = UDim2.new(0, 6, 0, 66)
            scroll.BackgroundTransparency = 1
            scroll.BorderSizePixel = 0
            scroll.ScrollBarThickness = 5
            scroll.ScrollBarImageTransparency = 0.2
            scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
            scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
            scroll.Parent = frame

            local grid = Instance.new("UIGridLayout")
            grid.Name = "StealTargetGrid"
            grid.CellSize = UDim2.new(0, 96, 0, 118)
            grid.CellPadding = UDim2.new(0, 6, 0, 6)
            grid.FillDirection = Enum.FillDirection.Horizontal
            grid.FillDirectionMaxCells = 2
            grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
            grid.VerticalAlignment = Enum.VerticalAlignment.Top
            grid.StartCorner = Enum.StartCorner.TopLeft
            grid.SortOrder = Enum.SortOrder.LayoutOrder
            grid.Parent = scroll

            local COLS = 2
            local function scaleStealTargetCases()
                if not frame or not frame.Parent or not grid or not grid.Parent then return end
                if not scroll or not scroll.Parent then return end
                local aw = scroll.AbsoluteSize.X
                if aw < 40 then
                    aw = frame.AbsoluteSize.X - 12
                end
                if aw < 40 then return end

                local pad = 6
                local sb = (scroll.ScrollBarThickness or 5) + 2
                local avail = math.max(80, aw - sb - pad * (COLS + 1))
                local cw = math.floor(avail / COLS)
                cw = math.clamp(cw, 72, 140)
                local ch = math.floor(cw * 1.22 + 0.5)
                ch = math.clamp(ch, 90, 170)
                local scale = cw / 96
                local vp = math.clamp(math.floor(68 * scale + 0.5), 48, 100)
                local nh = math.clamp(math.floor(28 * scale + 0.5), 20, 40)

                grid.FillDirectionMaxCells = COLS
                grid.CellSize = UDim2.new(0, cw, 0, ch)
                grid.CellPadding = UDim2.new(0, pad, 0, pad)

                for _, entry in pairs(knownCases) do
                    if entry.cell then
                        entry.cell.Size = UDim2.new(0, cw, 0, ch)
                    end
                    if entry.vp then
                        entry.vp.Size = UDim2.new(0, vp, 0, vp)
                        entry.vp.Position = UDim2.new(0.5, -math.floor(vp / 2), 0, math.max(4, math.floor(5 * scale)))
                    end
                    if entry.nameLbl then
                        entry.nameLbl.Size = UDim2.new(1, -4, 0, nh)
                        entry.nameLbl.Position = UDim2.new(0, 2, 1, -(nh + 3))
                        entry.nameLbl.TextSize = math.clamp(math.floor(10 * scale), 8, 13)
                    end
                end
            end

            frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                scaleStealTargetCases()
            end)
            scroll:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                scaleStealTargetCases()
            end)
            task.defer(scaleStealTargetCases)

            local pad = Instance.new("UIPadding")
            pad.PaddingTop = UDim.new(0, 6)
            pad.PaddingBottom = UDim.new(0, 8)
            pad.PaddingLeft = UDim.new(0, 4)
            pad.PaddingRight = UDim.new(0, 4)
            pad.Parent = scroll

            if type(_G.coreThemeListeners) ~= "table" then
                _G.coreThemeListeners = {}
            end
            table.insert(_G.coreThemeListeners, function()
                pcall(applyThemeToGui)

                if targetHighlight and targetHighlight.Parent then
                    local col = getSelHighlightColor()
                    targetHighlight.FillColor = col
                    targetHighlight.OutlineColor = col
                else
                    pcall(updateTargetHighlight)
                end
            end)

            selectedName = Steal.TargetName
            refreshList(true)
            task.defer(updateTargetHighlight)
            refreshConn = task.spawn(function()
                while gui and gui.Parent do
                    task.wait(6.0)
                    if not (gui and gui.Parent) then break end
                    refreshList(false)
                    if Steal.TargetKey and (not targetHighlight or not targetHighlight.Parent) then
                        pcall(updateTargetHighlight)
                    end
                end
            end)
        end

        local M = {}
        -- Panel visibility independent of feature:
        -- selected target keeps working until user deselects it.
        function M.set(on)
            on = on and true or false
            pcall(function()
                if Config then
                    Config.set("toggle:Steal Target", on)
                    Config.set("steal_target_panel_visible", on)
                end
            end)
            if on then
                pcall(function()
                    if not Steal.TargetKey and Config then
                        local k = Config.get("stealTargetKey", nil)
                        local n = Config.get("stealTargetName", nil)
                        if k then
                            Steal.TargetKey = k
                            Steal.TargetName = n
                            Steal.TargetPlot = Config.get("stealTargetPlot", nil)
                            Steal.TargetSlot = Config.get("stealTargetSlot", nil)
                            selectedName = n
                            Steal.TargetEnabled = true
                        end
                    elseif Steal.TargetKey then
                        Steal.TargetEnabled = true
                    end
                end)
                buildGui()
                task.defer(function()
                    updateTargetHighlight()
                    startHighlightRefresh()
                end)
            else
                -- Hide panel only — keep target active
                destroyGui()
                if Steal.TargetKey then
                    Steal.TargetEnabled = true
                    task.defer(function()
                        updateTargetHighlight()
                        startHighlightRefresh()
                    end)
                end
            end
        end
        function M.isOpen()
            return gui ~= nil and gui.Parent ~= nil
        end
        function M.refresh()
            if gui and gui.Parent then refreshList() end
        end
        return M
    end)()
    table.insert(_G._FH_TEARDOWN, function()
        pcall(function()
            if _G.StealTarget and _G.StealTarget.set then _G.StealTarget.set(false) end
        end)
    end)

AUTOSTEAL UI TOGGLES

    Section(Main.scroll, "Stealing")
    Toggle(Main.scroll, "Auto Steal", nil, function(state)
        Steal.AutoStealEnabled = state and true or false
        if state then
            pcall(startAutoSteal)
            if _G._NoxProgressBar and _G._NoxProgressBar.setVisible then
                pcall(_G._NoxProgressBar.setVisible, true)
            elseif spFrame then
                spFrame.Visible = true
                if shadow then shadow.Visible = true end
            end
        else
            pcall(stopAutoSteal)
            if _G._NoxProgressBar and _G._NoxProgressBar.setVisible then
                pcall(_G._NoxProgressBar.setVisible, false)
            elseif spFrame then
                spFrame.Visible = false
                if shadow then shadow.Visible = false end
            end
        end
    end)
    Toggle(Main.scroll, "Steal Target", nil, function(state)
        if _G.StealTarget and _G.StealTarget.set then
            _G.StealTarget.set(state and true or false)
        else
            Steal.TargetEnabled = state and true or false
        end
    end)