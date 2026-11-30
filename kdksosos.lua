local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local LocalPlayer       = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService       = game:GetService("HttpService")

------------------------------------------------------------------------
-- THEME
------------------------------------------------------------------------
local ACCENT       = Color3.fromRGB(255,255,255)
local TOP_BAR      = Color3.fromRGB(255,255,255)
local BG_DARK      = Color3.fromRGB(10,11,13)
local CARD_STROKE  = Color3.fromRGB(34,37,43)
local TEXT_WHITE   = Color3.fromRGB(255,255,255)
local TEXT_PRIMARY = Color3.fromRGB(238,238,238)
local TEXT_DIM     = Color3.fromRGB(125,125,125)
local TEXT_SECTION = Color3.fromRGB(200,205,215)
local TOGGLE_OFF   = Color3.fromRGB(40,40,40)
local TOGGLE_KNOB  = Color3.fromRGB(185,185,185)
local KNOB_ON      = Color3.fromRGB(12,12,12)
local TWEEN_FAST   = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

------------------------------------------------------------------------
-- STATE
------------------------------------------------------------------------
local Toggles = {}
local UIToggleKey = Enum.KeyCode.LeftControl
local CONFIG_FILE = "ARDA240Config.json"
local autoSaveScheduled = false

------------------------------------------------------------------------
-- CONFIG SAVE / LOAD
------------------------------------------------------------------------
local function autoSaveConfig()
    local cfg = {
        AntiBeeEnabled = Toggles["Anti Bee"] and Toggles["Anti Bee"].get() or false,
        AntiGummyEnabled = Toggles["Anti Gummy"] and Toggles["Anti Gummy"].get() or false,
        AutoTurretsEnabled = Toggles["Auto Turrets"] and Toggles["Auto Turrets"].get() or false,
        PotionGrabEnabled = Toggles["Potion On Grab"] and Toggles["Potion On Grab"].get() or false,
        AimbotEnabled = Toggles["Aimbot"] and Toggles["Aimbot"].get() or false,
    }
    pcall(function()
        if writefile then
            writefile(CONFIG_FILE, HttpService:JSONEncode(cfg))
        end
    end)
end

local function scheduleAutoSave()
    if autoSaveScheduled then return end
    autoSaveScheduled = true
    task.delay(0.3, function()
        autoSaveScheduled = false
        autoSaveConfig()
    end)
end

local function saveToggleState()
    scheduleAutoSave()
end

------------------------------------------------------------------------
-- STYLE HELPERS
------------------------------------------------------------------------
local function cardStyle(f)
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0,8); c.Parent = f
    local s = Instance.new("UIStroke"); s.Color = CARD_STROKE; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Transparency = 0.4; s.Parent = f
    local g = Instance.new("UIGradient"); g.Color = ColorSequence.new(Color3.fromRGB(0,0,0),Color3.fromRGB(12,12,12)); g.Rotation = 90; g.Transparency = NumberSequence.new(0.45,0.25); g.Parent = f
end

local function accentBar(parent, on)
    local b = Instance.new("Frame")
    b.Position = UDim2.new(0,0,0.5,-9); b.Size = UDim2.new(0,3,0,18)
    b.BackgroundColor3 = on and ACCENT or TEXT_WHITE
    b.BackgroundTransparency = on and 0 or 1; b.BorderSizePixel = 0; b.Parent = parent
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0,2); c.Parent = b
    return b
end

local function autoCanvas(scroll)
    local lay = scroll:FindFirstChildOfClass("UIListLayout"); if not lay then return end
    local pad = scroll:FindFirstChildOfClass("UIPadding")
    local function upd()
        local h = lay.AbsoluteContentSize.Y + (pad and pad.PaddingBottom.Offset or 0)
        scroll.CanvasSize = UDim2.new(0,0,0,h)
    end
    lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(upd)
    task.defer(upd)
end

------------------------------------------------------------------------
-- ROW BUILDERS
------------------------------------------------------------------------
local function sectionHeader(parent, text)
    local r = Instance.new("Frame"); r.Size = UDim2.new(1,0,0,20); r.BackgroundTransparency = 1; r.Parent = parent
    local b = Instance.new("Frame"); b.Position = UDim2.new(0,0,0.5,-5); b.Size = UDim2.new(0,3,0,11)
    b.BackgroundColor3 = TOP_BAR; b.BorderSizePixel = 0; b.Parent = r
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,2)
    local l = Instance.new("TextLabel"); l.Position = UDim2.new(0,10,0,0); l.Size = UDim2.new(1,-10,1,0)
    l.BackgroundTransparency = 1; l.Text = text; l.TextColor3 = TEXT_SECTION; l.TextSize = 10
    l.Font = Enum.Font.GothamBold; l.TextXAlignment = Enum.TextXAlignment.Left; l.Parent = r
    return r
end

local function toggleRow(parent, label, on)
    local r = Instance.new("Frame"); r.ClipsDescendants = true; r.Size = UDim2.new(1,0,0,38)
    r.BackgroundColor3 = Color3.fromRGB(0,0,0); r.BackgroundTransparency = 0.42; r.BorderSizePixel = 0; r.Parent = parent; cardStyle(r)
    local bar = accentBar(r, on)
    local l = Instance.new("TextLabel"); l.Position = UDim2.new(0,12,0,0); l.Size = UDim2.new(1,-62,1,0); l.BackgroundTransparency = 1
    l.Text = label; l.TextColor3 = TEXT_PRIMARY; l.TextSize = 12; l.Font = Enum.Font.GothamMedium
    l.TextXAlignment = Enum.TextXAlignment.Left; l.Parent = r
    local tb = Instance.new("TextButton"); tb.Position = UDim2.new(1,-46,0.5,-9); tb.Size = UDim2.new(0,38,0,18)
    tb.BackgroundColor3 = on and ACCENT or TOGGLE_OFF; tb.BorderSizePixel = 0; tb.Text = ""; tb.AutoButtonColor = false; tb.Parent = r
    Instance.new("UICorner",tb).CornerRadius = UDim.new(0,9)
    local knob = Instance.new("Frame"); knob.Size = UDim2.new(0,14,0,14); knob.BorderSizePixel = 0
    knob.Position = on and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7)
    knob.BackgroundColor3 = on and KNOB_ON or TOGGLE_KNOB; knob.Parent = tb
    Instance.new("UICorner",knob)
    local state = on
    local function set(v)
        state = v
        TweenService:Create(tb, TWEEN_FAST, {BackgroundColor3 = v and ACCENT or TOGGLE_OFF}):Play()
        TweenService:Create(knob, TWEEN_FAST, {Position = v and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7), BackgroundColor3 = v and KNOB_ON or TOGGLE_KNOB}):Play()
        TweenService:Create(bar, TWEEN_FAST, {BackgroundTransparency = v and 0 or 1}):Play()
        bar.BackgroundColor3 = ACCENT
    end
    tb.MouseButton1Click:Connect(function() 
        set(not state)
        task.delay(0.1, saveToggleState)
    end)
    Toggles[label] = {get=function() return state end, set=set}
    return r, tb
end

------------------------------------------------------------------------
-- GUI ROOT (KÜÇÜLTÜLMÜŞ UI)
------------------------------------------------------------------------
local ArdaGui = Instance.new("ScreenGui"); ArdaGui.Name="ARDA240"; ArdaGui.ResetOnSpawn=false
ArdaGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; ArdaGui.Parent=LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame"); Frame.Name="Frame"; Frame.ClipsDescendants=false
Frame.Position=UDim2.new(0,22,0.5,-165); Frame.Size=UDim2.new(0,275,0,330)
Frame.BackgroundColor3=BG_DARK; Frame.BorderSizePixel=0; Frame.Parent=ArdaGui
Instance.new("UICorner",Frame).CornerRadius=UDim.new(0,14)

do
    local g = Instance.new("UIGradient"); g.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(16,19,26)),
        ColorSequenceKeypoint.new(0.5,Color3.fromRGB(9,10,13)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(11,14,20))
    }); g.Rotation=90; g.Parent=Frame
    local st = Instance.new("UIStroke"); st.Color=ACCENT; st.Thickness=1.2; st.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; st.Transparency=0.85; st.Parent=Frame
end

------------------------------------------------------------------------
-- HEADER
------------------------------------------------------------------------
local Header = Instance.new("Frame"); Header.Size=UDim2.new(1,0,0,50); Header.BackgroundTransparency=1; Header.Parent=Frame
do
    local t = Instance.new("TextLabel"); t.ZIndex=3; t.Position=UDim2.new(0,14,0,8); t.Size=UDim2.new(0,180,0,22)
    t.BackgroundTransparency=1; t.Text="ARDA240"; t.TextColor3=TEXT_WHITE
    t.TextSize=20; t.Font=Enum.Font.GothamBlack; t.TextXAlignment=Enum.TextXAlignment.Left; t.Parent=Header

    local s = Instance.new("TextLabel"); s.ZIndex=3; s.Position=UDim2.new(0,15,0,30); s.Size=UDim2.new(0,180,0,12)
    s.BackgroundTransparency=1; s.Text="ALL GEAR EDITION"; s.TextColor3=TEXT_DIM
    s.TextSize=10; s.Font=Enum.Font.GothamMedium; s.TextXAlignment=Enum.TextXAlignment.Left; s.Parent=Header
end

local CloseBtn = Instance.new("TextButton"); CloseBtn.ZIndex=4; CloseBtn.Position=UDim2.new(1,-36,0,11); CloseBtn.Size=UDim2.new(0,26,0,26)
CloseBtn.BackgroundColor3=Color3.fromRGB(28,30,36); CloseBtn.BorderSizePixel=0; CloseBtn.Text="×"; CloseBtn.TextColor3=TEXT_PRIMARY
CloseBtn.TextSize=16; CloseBtn.Font=Enum.Font.GothamBold; CloseBtn.AutoButtonColor=false; CloseBtn.Parent=Header
Instance.new("UICorner",CloseBtn).CornerRadius=UDim.new(0,7)
do local s=Instance.new("UIStroke"); s.Color=CARD_STROKE; s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; s.Transparency=0.4; s.Parent=CloseBtn end

local Div = Instance.new("Frame"); Div.Position=UDim2.new(0,12,0,48); Div.Size=UDim2.new(1,-24,0,1)
Div.BackgroundColor3=TEXT_WHITE; Div.BorderSizePixel=0; Div.Parent=Frame
do local g=Instance.new("UIGradient"); g.Color=ColorSequence.new(TOP_BAR,TOP_BAR); g.Transparency=NumberSequence.new(0.2,0.85); g.Parent=Div end

------------------------------------------------------------------------
-- CONTENT (ONLY ALL GEAR)
------------------------------------------------------------------------
local Content = Instance.new("ScrollingFrame"); Content.Name="AllGearContent"
Content.Position=UDim2.new(0,12,0,55); Content.Size=UDim2.new(1,-24,1,-63)
Content.BackgroundTransparency=1; Content.BorderSizePixel=0
Content.ScrollBarThickness=2; Content.ScrollBarImageColor3=ACCENT; Content.CanvasSize=UDim2.new(0,0,0,0); Content.Parent=Frame

local ListLayout = Instance.new("UIListLayout"); ListLayout.Padding=UDim.new(0,6); ListLayout.SortOrder=Enum.SortOrder.LayoutOrder; ListLayout.Parent=Content
local ListPad = Instance.new("UIPadding"); ListPad.PaddingBottom=UDim.new(0,8); ListPad.PaddingRight=UDim.new(0,2); ListPad.Parent=Content
autoCanvas(Content)

sectionHeader(Content, "ALL GEAR TOGGLES")
toggleRow(Content, "Anti Bee", false)
toggleRow(Content, "Anti Gummy", false)
toggleRow(Content, "Auto Turrets", false)
toggleRow(Content, "Potion On Grab", false)
toggleRow(Content, "Aimbot", false)

------------------------------------------------------------------------
-- ALL GEAR SYSTEMS
------------------------------------------------------------------------

-- 1) Anti Bee
do
    local AntiBeeDiscoData = {
        running = false,
        connections = {},
        originalMoveFunction = nil,
        controlsProtected = false,
        badLightingNames = { Blue = true, DiscoEffect = true, BeeBlur = true, ColorCorrection = true },
    }
    local function abNuke(obj)
        if not obj or not obj.Parent then return end
        if AntiBeeDiscoData.badLightingNames[obj.Name] then pcall(function() obj:Destroy() end) end
    end
    local function abDisconnectAll()
        for _, conn in ipairs(AntiBeeDiscoData.connections) do if typeof(conn) == "RBXScriptConnection" then conn:Disconnect() end end
        AntiBeeDiscoData.connections = {}
    end
    local function abProtectControls()
        if AntiBeeDiscoData.controlsProtected then return end
        pcall(function()
            local PlayerModule = LocalPlayer.PlayerScripts:FindFirstChild("PlayerModule")
            if not PlayerModule then return end
            local Controls = require(PlayerModule):GetControls()
            if not Controls then return end
            if not AntiBeeDiscoData.originalMoveFunction then AntiBeeDiscoData.originalMoveFunction = Controls.moveFunction end
            local function protectedMove(self, moveVector, relativeToCamera)
                if AntiBeeDiscoData.originalMoveFunction then AntiBeeDiscoData.originalMoveFunction(self, moveVector, relativeToCamera) end
            end
            local _abCtrlAcc = 0
            table.insert(AntiBeeDiscoData.connections, RunService.Heartbeat:Connect(function(dt)
                if not AntiBeeDiscoData.running then return end
                _abCtrlAcc = _abCtrlAcc + dt
                if _abCtrlAcc < 0.25 then return end
                _abCtrlAcc = 0
                if Controls.moveFunction ~= protectedMove then Controls.moveFunction = protectedMove end
            end))
            Controls.moveFunction = protectedMove
            AntiBeeDiscoData.controlsProtected = true
        end)
    end
    local function abRestoreControls()
        if not AntiBeeDiscoData.controlsProtected then return end
        pcall(function()
            local PlayerModule = LocalPlayer.PlayerScripts:FindFirstChild("PlayerModule")
            if not PlayerModule then return end
            local Controls = require(PlayerModule):GetControls()
            if Controls and AntiBeeDiscoData.originalMoveFunction then
                Controls.moveFunction = AntiBeeDiscoData.originalMoveFunction
                AntiBeeDiscoData.controlsProtected = false
            end
        end)
    end
    local function abBlockBuzzing()
        pcall(function()
            local beeScript = LocalPlayer.PlayerScripts:FindFirstChild("Bee", true)
            if beeScript then
                local buzzing = beeScript:FindFirstChild("Buzzing")
                if buzzing and buzzing:IsA("Sound") then buzzing:Stop(); buzzing.Volume = 0 end
            end
        end)
    end
    local function lockFOV()
        local cam = workspace.CurrentCamera
        if cam then cam.FieldOfView = 70 end
    end
    local function enableAntiBee()
        if AntiBeeDiscoData.running then return end
        AntiBeeDiscoData.running = true
        for _, inst in ipairs(game:GetService("Lighting"):GetDescendants()) do abNuke(inst) end
        table.insert(AntiBeeDiscoData.connections, game:GetService("Lighting").DescendantAdded:Connect(function(obj) if AntiBeeDiscoData.running then abNuke(obj) end end))
        abProtectControls()
        local _abBuzzAcc = 0
        table.insert(AntiBeeDiscoData.connections, RunService.Heartbeat:Connect(function(dt)
            if not AntiBeeDiscoData.running then return end
            _abBuzzAcc = _abBuzzAcc + dt
            if _abBuzzAcc < 0.25 then return end
            _abBuzzAcc = 0
            abBlockBuzzing()
            lockFOV()
        end))
    end
    local function disableAntiBee()
        if not AntiBeeDiscoData.running then return end
        AntiBeeDiscoData.running = false
        abRestoreControls()
        abDisconnectAll()
    end
    task.spawn(function()
        while not Toggles["Anti Bee"] do task.wait(0.1) end
        local lastState = Toggles["Anti Bee"].get()
        while true do
            task.wait(0.1)
            if Toggles["Anti Bee"] then
                local currentState = Toggles["Anti Bee"].get()
                if currentState ~= lastState then
                    lastState = currentState
                    if currentState then enableAntiBee() else disableAntiBee() end
                    scheduleAutoSave()
                end
            else break end
        end
    end)
end

-- 2) Anti Gummy Bear
do
    local antiGummyEnabled = false
    local antiGummyRespawnGraceUntil = 0
    local function clearGummyToolBlockState(char)
        for _, inst in ipairs({ LocalPlayer, char }) do
            if inst then
                if inst:GetAttribute("BlockTools") ~= nil and inst:GetAttribute("BlockTools") ~= false then inst:SetAttribute("BlockTools", false) end
                if inst:GetAttribute("Web") ~= nil and inst:GetAttribute("Web") ~= false then inst:SetAttribute("Web", false) end
            end
        end
        if char and char:GetAttribute("BackpackReady") == false then char:SetAttribute("BackpackReady", true) end
    end
    task.spawn(function()
        while task.wait(0.1) do
            if not antiGummyEnabled then continue end
            local char = LocalPlayer.Character
            if not char then continue end
            if tick() >= antiGummyRespawnGraceUntil then clearGummyToolBlockState(char) end
        end
    end)
    LocalPlayer.CharacterAdded:Connect(function(char)
        antiGummyRespawnGraceUntil = tick() + 1.5
    end)
    task.spawn(function()
        while not Toggles["Anti Gummy"] do task.wait(0.1) end
        local lastState = Toggles["Anti Gummy"].get()
        while true do
            task.wait(0.1)
            if Toggles["Anti Gummy"] then
                local currentState = Toggles["Anti Gummy"].get()
                if currentState ~= lastState then
                    lastState = currentState
                    antiGummyEnabled = currentState
                    scheduleAutoSave()
                end
            else break end
        end
    end)
end

-- 3) Auto Destroy Turrets
do
    local autoTurretEnabled = false
    local turretConns = {}
    local turretLoopRunning = false
    local turretAttackBusy = setmetatable({}, { __mode = "k" })
    local turretAttackQueued = setmetatable({}, { __mode = "k" })
    local turretAttackCD = setmetatable({}, { __mode = "k" })
    local turretAttackActive = false
    local RETRY_DELAY = 0.3
    local lp = LocalPlayer
    local function isEnemyTurret(obj)
        if not obj or not obj:IsA("BasePart") then return false end
        local ownerId = obj.Name:match("^Sentry_(%d+)$")
        return ownerId ~= nil and ownerId ~= tostring(lp.UserId)
    end
    local function setTurretNoClip(turret)
        if not isEnemyTurret(turret) then return end
        pcall(function() turret.CanCollide = false end)
    end
    local function getTurretTimeLabel(turret)
        if not turret or not turret.Parent then return nil end
        local sf = turret:FindFirstChild("SetupFrame")
        local mf = sf and sf:FindFirstChild("MainFrame")
        local lbl = mf and mf:FindFirstChild("Time")
        if lbl and lbl:IsA("TextLabel") then return lbl end
        return nil
    end
    local function shouldAttackTurret(turret)
        if lp:GetAttribute("Stealing") ~= nil then return false end
        if not isEnemyTurret(turret) then return false end
        setTurretNoClip(turret)
        local lbl = getTurretTimeLabel(turret)
        if not lbl then return false end
        local ok, text = pcall(function() return lbl.Text end)
        if not ok then return false end
        text = tostring(text or ""):gsub("^%s+", ""):gsub("%s+$", "")
        return text ~= "" and string.find(text, "^%d+s!$") ~= nil
    end
    local function bringTurretInFront(turret, hrp)
        if not turret or not hrp then return end
        local fwd = hrp.CFrame.LookVector
        local pos = hrp.Position + fwd * 4 + Vector3.new(0, 1.2, 0)
        local cf = CFrame.lookAt(pos, pos + fwd)
        pcall(function() turret.Velocity = Vector3.zero; turret.RotVelocity = Vector3.zero end)
        pcall(function() turret.CFrame = cf end)
    end
    local function attackTurret(turret)
        local now = os.clock()
        if turretAttackBusy[turret] or turretAttackQueued[turret] or turretAttackActive or not shouldAttackTurret(turret) then return end
        if (turretAttackCD[turret] or 0) > now then return end
        turretAttackQueued[turret] = true
        turretAttackCD[turret] = now + RETRY_DELAY
        task.spawn(function()
            turretAttackQueued[turret] = nil
            if turretAttackActive or turretAttackBusy[turret] or not shouldAttackTurret(turret) then return end
            turretAttackActive = true
            turretAttackBusy[turret] = true
            pcall(function()
                local attempts = 0
                while attempts < 12 and autoTurretEnabled do
                    if not turret or not turret.Parent or not shouldAttackTurret(turret) then break end
                    local char = lp.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    if not hrp or not hum or hum.Health <= 0 then break end
                    local okD, dist = pcall(function() return (turret.Position - hrp.Position).Magnitude end)
                    if okD and dist > 220 then break end
                    setTurretNoClip(turret)
                    bringTurretInFront(turret, hrp)
                    if not turret or not turret.Parent or not shouldAttackTurret(turret) then break end
                    local bp = lp:FindFirstChild("Backpack")
                    local bat = char:FindFirstChild("Bat") or (bp and bp:FindFirstChild("Bat"))
                    if bat and bat.Parent ~= char then pcall(function() hum:EquipTool(bat) end) end
                    bat = char:FindFirstChild("Bat") or bat
                    if bat then pcall(function() bat:Activate() end) end
                    task.wait(0.03)
                    if turret and turret.Parent and shouldAttackTurret(turret) then setTurretNoClip(turret); bringTurretInFront(turret, hrp) end
                    attempts = attempts + 1
                    task.wait(0.09)
                end
            end)
            turretAttackBusy[turret] = nil
            turretAttackActive = false
        end)
    end
    local function disconnectAllTurret()
        for _, c in ipairs(turretConns) do pcall(function() c:Disconnect() end) end
        turretConns = {}
    end
    local function startAutoTurret()
        disconnectAllTurret()
        table.insert(turretConns, workspace.DescendantAdded:Connect(function(obj)
            if isEnemyTurret(obj) then setTurretNoClip(obj) end
            if autoTurretEnabled and shouldAttackTurret(obj) then task.defer(attackTurret, obj) end
        end))
        if not turretLoopRunning then
            turretLoopRunning = true
            task.spawn(function()
                while autoTurretEnabled do
                    task.wait(0.4)
                    for _, obj in ipairs(workspace:GetChildren()) do
                        if isEnemyTurret(obj) then setTurretNoClip(obj) end
                        if autoTurretEnabled and shouldAttackTurret(obj) then attackTurret(obj) end
                    end
                end
                turretLoopRunning = false
            end)
        end
    end
    local function stopAutoTurret()
        disconnectAllTurret()
    end
    task.spawn(function()
        while not Toggles["Auto Turrets"] do task.wait(0.1) end
        local lastState = Toggles["Auto Turrets"].get()
        while true do
            task.wait(0.1)
            if Toggles["Auto Turrets"] then
                local currentState = Toggles["Auto Turrets"].get()
                if currentState ~= lastState then
                    lastState = currentState
                    autoTurretEnabled = currentState
                    if currentState then startAutoTurret() else stopAutoTurret() end
                    scheduleAutoSave()
                end
            else break end
        end
    end)
end

-- 4) Potion On Grab
do
    local potionOn = false
    local GIANT_THRESHOLD = 2.5
    local POTION_RADIUS = 15

    local function isCurrentlyGiant()
        local c = LocalPlayer.Character
        if not c then return false end
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not hum then return false end
        local scale = hum:FindFirstChild("BodyHeightScale") or hum:FindFirstChild("BodyDepthScale") or hum:FindFirstChild("BodyWidthScale")
        if scale and scale:IsA("NumberValue") and scale.Value >= GIANT_THRESHOLD then return true end
        return false
    end

    local function activateGiantPotion()
        if isCurrentlyGiant() then return end
        local char = LocalPlayer.Character
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if not char or not bp then return end
        local potion = bp:FindFirstChild("Giant Potion")
        if not potion then return end
        pcall(function()
            potion.Parent = char
            potion:Activate()
            potion.Parent = bp
        end)
    end

    local function findNearestPotionTrigger()
        local char = LocalPlayer.Character
        local h = char and char:FindFirstChild("HumanoidRootPart")
        if not h then return nil end
        local nearestPrompt, nearestDist = nil, math.huge
        for _, prompt in ipairs(workspace:GetDescendants()) do
            if prompt:IsA("ProximityPrompt") then
                local isStealPrompt = (prompt.ActionText == "Steal") or (prompt.ObjectText and string.find(prompt.ObjectText, "Steal"))
                if isStealPrompt then
                    local pos = prompt.Parent and prompt.Parent:IsA("BasePart") and prompt.Parent.Position
                    if not pos then
                        local ancestor = prompt.Parent
                        while ancestor and not ancestor:IsA("BasePart") do ancestor = ancestor.Parent end
                        if ancestor then pos = ancestor.Position end
                    end
                    if pos then
                        local dist = (pos - h.Position).Magnitude
                        if dist < nearestDist and dist <= POTION_RADIUS then
                            nearestPrompt = prompt
                            nearestDist = dist
                        end
                    end
                end
            end
        end
        return nearestPrompt
    end

    task.spawn(function()
        while true do
            task.wait(0.3)
            if not potionOn then continue end
            local prompt = findNearestPotionTrigger()
            if prompt then
                activateGiantPotion()
            end
        end
    end)

    task.spawn(function()
        while not Toggles["Potion On Grab"] do task.wait(0.1) end
        local lastState = Toggles["Potion On Grab"].get()
        while true do
            task.wait(0.1)
            if Toggles["Potion On Grab"] then
                local currentState = Toggles["Potion On Grab"].get()
                if currentState ~= lastState then
                    lastState = currentState
                    potionOn = currentState
                    scheduleAutoSave()
                end
            else break end
        end
    end)
end

-- 5) Aimbot (TAM KAPSAMLI / HER SEY DAHIL)
do
    local aimbotState = false
    local LOCK_RANGE = 140
    local LOCK_FOV = 220
    local MAX_PREDICTION = 0.25
    local TARGET_PARTS = { "HumanoidRootPart", "Head", "UpperTorso", "Torso" }
    local hookedTools = {}
    local PlayerMouseModule = nil
    local cachedTarget = nil
    local cachedHitCFrame = nil

    local function resolvePlayerMouse()
        if PlayerMouseModule then return PlayerMouseModule end
        pcall(function()
            for _, desc in ipairs(ReplicatedStorage:GetDescendants()) do
                if desc:IsA("ModuleScript") and (desc.Name == "PlayerMouse" or string.find(string.lower(desc.Name), "mouse")) then
                    local ok, mod = pcall(require, desc)
                    if ok and type(mod) == "table" then
                        PlayerMouseModule = mod
                        break
                    end
                end
            end
        end)
        if not PlayerMouseModule then
            pcall(function()
                local ps = LocalPlayer:FindFirstChild("PlayerScripts")
                if ps then
                    for _, desc in ipairs(ps:GetDescendants()) do
                        if desc:IsA("ModuleScript") and string.find(string.lower(desc.Name), "mouse") then
                            local ok, mod = pcall(require, desc)
                            if ok and type(mod) == "table" then
                                PlayerMouseModule = mod
                                break
                            end
                        end
                    end
                end
            end)
        end
        return PlayerMouseModule
    end

    local function getAimPart(char)
        if not char then return nil end
        for _, partName in ipairs(TARGET_PARTS) do
            local p = char:FindFirstChild(partName)
            if p and p:IsA("BasePart") then
                return p
            end
        end
        return char:FindFirstChildWhichIsA("BasePart")
    end

    local function isValidTarget(plr)
        if not plr or plr == LocalPlayer then return false end
        if LocalPlayer.Team and plr.Team and plr.Team == LocalPlayer.Team then return false end
        local char = plr.Character
        if not char or not char.Parent then return false end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return false end
        if char:FindFirstChildOfClass("ForceField") then return false end
        return true
    end

    local function getPredictedPosition(part, originPos)
        if not part then return nil end
        local pos = part.Position
        local vel = part.AssemblyLinearVelocity or part.Velocity or Vector3.zero
        local dist = (pos - originPos).Magnitude
        local travelTime = math.clamp(dist / 260, 0.02, MAX_PREDICTION)
        return pos + (vel * travelTime)
    end

    local function findBestEnemy()
        local localChar = LocalPlayer.Character
        local localRoot = localChar and (localChar:FindFirstChild("HumanoidRootPart") or localChar:FindFirstChild("Head"))
        local camera = workspace.CurrentCamera
        if not localChar or not localRoot or not camera then return nil, nil end

        local camPos = camera.CFrame.Position
        local camLook = camera.CFrame.LookVector
        local bestPart, bestPos, bestScore = nil, nil, math.huge

        local rayParams = RaycastParams.new()
        rayParams.FilterType = Enum.RaycastFilterType.Blacklist
        rayParams.FilterDescendantsInstances = { localChar, camera }

        for _, plr in ipairs(Players:GetPlayers()) do
            if not isValidTarget(plr) then continue end
            local char = plr.Character
            local aimPart = getAimPart(char)
            if not aimPart then continue end

            local dist = (aimPart.Position - localRoot.Position).Magnitude
            if dist > LOCK_RANGE then continue end

            local dirToTarget = (aimPart.Position - camPos)
            if dirToTarget.Magnitude < 0.001 then continue end
            dirToTarget = dirToTarget.Unit

            local dot = math.clamp(camLook:Dot(dirToTarget), -1, 1)
            local angleDeg = math.deg(math.acos(dot))

            local score = dist + (angleDeg * 0.45)
            if angleDeg > LOCK_FOV then
                score = score + 600
            end

            local rayResult = workspace:Raycast(camPos, aimPart.Position - camPos, rayParams)
            local isVisible = (not rayResult) or rayResult.Instance:IsDescendantOf(char)
            if isVisible then
                score = score - 65
            else
                score = score + 120
            end

            if score < bestScore then
                bestScore = score
                bestPart = aimPart
                bestPos = getPredictedPosition(aimPart, camPos)
            end
        end

        return bestPart, bestPos
    end

    local function applyAimToTargets(part, targetPos)
        if not part or not targetPos then return end
        local targetCFrame = CFrame.new(targetPos)
        cachedTarget = part
        cachedHitCFrame = targetCFrame

        -- 1) Custom PlayerMouse modülü varsa güncelle
        local pm = resolvePlayerMouse()
        if pm then
            pcall(function()
                if pm.Hit ~= nil then pm.Hit = targetCFrame end
                if pm.Target ~= nil then pm.Target = part end
                if pm.UnitRay ~= nil then
                    local camPos = workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position or targetPos
                    pm.UnitRay = Ray.new(camPos, (targetPos - camPos).Unit)
                end
            end)
        end

        -- 2) Standart Roblox Mouse varsa güncelle
        pcall(function()
            local mouse = LocalPlayer:GetMouse()
            if mouse then
                mouse.Hit = targetCFrame
                mouse.Target = part
            end
        end)

        -- 3) Aktif Tool içindeki RemoteEvent / RemoteFunction / BindableEvent varsa hedef verisi gönder
        local char = LocalPlayer.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if tool then
            for _, desc in ipairs(tool:GetDescendants()) do
                if desc:IsA("RemoteEvent") then
                    pcall(function()
                        desc:FireServer(targetPos, part, targetCFrame)
                    end)
                elseif desc:IsA("BindableEvent") then
                    pcall(function()
                        desc:Fire(targetPos, part, targetCFrame)
                    end)
                end
            end
        end
    end

    local function stepAimbot()
        if not aimbotState then
            cachedTarget = nil
            cachedHitCFrame = nil
            return
        end
        local part, targetPos = findBestEnemy()
        if part and targetPos then
            applyAimToTargets(part, targetPos)
        else
            cachedTarget = nil
            cachedHitCFrame = nil
        end
    end

    local function hookTool(tool)
        if not tool or not tool:IsA("Tool") or hookedTools[tool] then return end
        hookedTools[tool] = true

        local connAct = tool.Activated:Connect(function()
            if aimbotState then
                stepAimbot()
            end
        end)

        local connEq = tool.Equipped:Connect(function()
            if aimbotState then
                stepAimbot()
            end
        end)

        local connDest = tool.Destroying:Connect(function()
            hookedTools[tool] = nil
            if connAct then connAct:Disconnect() end
            if connEq then connEq:Disconnect() end
            if connDest then connDest:Disconnect() end
        end)
    end

    local function scanContainerForTools(container)
        if not container then return end
        for _, child in ipairs(container:GetChildren()) do
            if child:IsA("Tool") then
                hookTool(child)
            end
        end
        container.ChildAdded:Connect(function(child)
            if child:IsA("Tool") then
                task.wait(0.03)
                hookTool(child)
            end
        end)
    end

    local function setupAimbotCharacter(char)
        if not char then return end
        scanContainerForTools(char)
        local bp = LocalPlayer:FindFirstChild("Backpack") or LocalPlayer:WaitForChild("Backpack", 5)
        scanContainerForTools(bp)
    end

    -- Namecall hook (__namecall): oyun içi RemoteEvent/RemoteFunction çağrılarında hedefi yönlendir
    pcall(function()
        if typeof(hookmetamethod) == "function" and typeof(getnamecallmethod) == "function" then
            local oldNamecall
            oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
                if aimbotState and cachedTarget and cachedHitCFrame and not checkcaller() then
                    local method = getnamecallmethod()
                    if method == "FireServer" or method == "InvokeServer" then
                        local args = { ... }
                        local modified = false
                        for i, v in ipairs(args) do
                            if typeof(v) == "Vector3" then
                                args[i] = cachedHitCFrame.Position
                                modified = true
                            elseif typeof(v) == "CFrame" then
                                args[i] = cachedHitCFrame
                                modified = true
                            elseif typeof(v) == "Instance" and v:IsA("BasePart") then
                                args[i] = cachedTarget
                                modified = true
                            end
                        end
                        if modified then
                            return oldNamecall(self, table.unpack(args))
                        end
                    end
                end
                return oldNamecall(self, ...)
            end)
        end
    end)

    -- Index hook (__index): PlayerMouse veya Mouse üzerinden Hit / Target / UnitRay okunduğunda hedefi döndür
    pcall(function()
        if typeof(hookmetamethod) == "function" then
            local oldIndex
            oldIndex = hookmetamethod(game, "__index", function(self, key)
                if aimbotState and cachedTarget and cachedHitCFrame and not checkcaller() then
                    if key == "Hit" then
                        return cachedHitCFrame
                    elseif key == "Target" then
                        return cachedTarget
                    elseif key == "UnitRay" then
                        local origin = workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position or cachedHitCFrame.Position
                        return Ray.new(origin, (cachedHitCFrame.Position - origin).Unit)
                    end
                end
                return oldIndex(self, key)
            end)
        end
    end)

    RunService.RenderStepped:Connect(function()
        if not aimbotState then return end
        stepAimbot()
    end)

    UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe or not aimbotState then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            stepAimbot()
        end
    end)

    if LocalPlayer.Character then
        setupAimbotCharacter(LocalPlayer.Character)
    end
    LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(0.2)
        setupAimbotCharacter(char)
    end)

    task.spawn(function()
        while not Toggles["Aimbot"] do task.wait(0.1) end
        local lastState = Toggles["Aimbot"].get()
        while true do
            task.wait(0.1)
            if Toggles["Aimbot"] then
                local currentState = Toggles["Aimbot"].get()
                if currentState ~= lastState then
                    lastState = currentState
                    aimbotState = currentState
                    if not aimbotState then
                        cachedTarget = nil
                        cachedHitCFrame = nil
                    end
                    scheduleAutoSave()
                end
            else break end
        end
    end)
end

------------------------------------------------------------------------
-- LOAD SAVED CONFIG
------------------------------------------------------------------------
local function loadConfig()
    local ok, cfg = pcall(function()
        if not isfile or not readfile then return nil end
        if not isfile(CONFIG_FILE) then return nil end
        return HttpService:JSONDecode(readfile(CONFIG_FILE))
    end)
    if ok and cfg and type(cfg) == "table" then
        task.delay(0.1, function()
            if Toggles["Anti Bee"] and type(cfg.AntiBeeEnabled) == "boolean" then Toggles["Anti Bee"].set(cfg.AntiBeeEnabled) end
            if Toggles["Anti Gummy"] and type(cfg.AntiGummyEnabled) == "boolean" then Toggles["Anti Gummy"].set(cfg.AntiGummyEnabled) end
            if Toggles["Auto Turrets"] and type(cfg.AutoTurretsEnabled) == "boolean" then Toggles["Auto Turrets"].set(cfg.AutoTurretsEnabled) end
            if Toggles["Potion On Grab"] and type(cfg.PotionGrabEnabled) == "boolean" then Toggles["Potion On Grab"].set(cfg.PotionGrabEnabled) end
            if Toggles["Aimbot"] and type(cfg.AimbotEnabled) == "boolean" then Toggles["Aimbot"].set(cfg.AimbotEnabled) end
        end)
    end
end

------------------------------------------------------------------------
-- FLOATING OPEN/CLOSE BUTTON (UI AÇIP KAPAMA BUTONU)
------------------------------------------------------------------------
local ToggleUIBtn = Instance.new("TextButton")
ToggleUIBtn.Name = "ARDA240_ToggleBtn"
ToggleUIBtn.ZIndex = 50
ToggleUIBtn.Position = UDim2.new(0, 15, 0.25, 0)
ToggleUIBtn.Size = UDim2.new(0, 95, 0, 32)
ToggleUIBtn.BackgroundColor3 = Color3.fromRGB(14, 15, 19)
ToggleUIBtn.BorderSizePixel = 0
ToggleUIBtn.Text = "ARDA240 [Açık]"
ToggleUIBtn.TextColor3 = TEXT_WHITE
ToggleUIBtn.TextSize = 11
ToggleUIBtn.Font = Enum.Font.GothamBold
ToggleUIBtn.AutoButtonColor = false
ToggleUIBtn.Parent = ArdaGui
Instance.new("UICorner", ToggleUIBtn).CornerRadius = UDim.new(0, 9)
do
    local s = Instance.new("UIStroke")
    s.Color = ACCENT
    s.Thickness = 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Transparency = 0.5
    s.Parent = ToggleUIBtn
end

local function toggleUI()
    Frame.Visible = not Frame.Visible
    ToggleUIBtn.Text = Frame.Visible and "ARDA240 [Açık]" or "ARDA240 [Kapalı]"
    ToggleUIBtn.TextColor3 = Frame.Visible and TEXT_WHITE or TEXT_DIM
end

ToggleUIBtn.MouseButton1Click:Connect(toggleUI)
CloseBtn.MouseButton1Click:Connect(toggleUI)

------------------------------------------------------------------------
-- NOTIFICATION FRAME
------------------------------------------------------------------------
local NotifFrame = Instance.new("Frame"); NotifFrame.Position=UDim2.new(1,-230,1,-220)
NotifFrame.Size=UDim2.new(0,220,0,210); NotifFrame.BackgroundTransparency=1; NotifFrame.Parent=ArdaGui
do local l=Instance.new("UIListLayout"); l.Padding=UDim.new(0,6); l.VerticalAlignment=Enum.VerticalAlignment.Bottom; l.SortOrder=Enum.SortOrder.LayoutOrder; l.Parent=NotifFrame end

local function notify(text, dur)
    dur = dur or 3
    local n = Instance.new("Frame"); n.Size=UDim2.new(1,0,0,30); n.BackgroundColor3=Color3.fromRGB(5,5,7); n.BackgroundTransparency=0.05; n.BorderSizePixel=0; n.Parent=NotifFrame
    Instance.new("UICorner",n).CornerRadius=UDim.new(0,8)
    local ns=Instance.new("UIStroke"); ns.Color=ACCENT; ns.Transparency=0.5; ns.Parent=n
    local nl=Instance.new("TextLabel"); nl.Size=UDim2.new(1,-14,1,0); nl.Position=UDim2.new(0,7,0,0)
    nl.BackgroundTransparency=1; nl.Text=text; nl.TextColor3=TEXT_PRIMARY; nl.TextSize=11; nl.Font=Enum.Font.GothamBold
    nl.TextXAlignment=Enum.TextXAlignment.Left; nl.Parent=n
    task.delay(dur, function()
        TweenService:Create(n,TweenInfo.new(0.4),{BackgroundTransparency=1}):Play()
        TweenService:Create(nl,TweenInfo.new(0.4),{TextTransparency=1}):Play()
        TweenService:Create(ns,TweenInfo.new(0.4),{Transparency=1}):Play()
        task.delay(0.45,function() n:Destroy() end)
    end)
end

------------------------------------------------------------------------
-- DRAGGING (HEM ANA PANEL HEM AÇ/KAPA BUTONU SÜRÜKLENEBİLİR)
------------------------------------------------------------------------
do
    local function makeDrag(obj, target)
        local drag, dInp, dStart, sPos
        obj.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                drag = true; dStart = i.Position; sPos = target.Position
                i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then drag = false end end)
            end
        end)
        obj.InputChanged:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then dInp = i end
        end)
        UserInputService.InputChanged:Connect(function(i)
            if i == dInp and drag then
                local d = i.Position - dStart
                target.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + d.X, sPos.Y.Scale, sPos.Y.Offset + d.Y)
            end
        end)
    end
    makeDrag(Header, Frame)
    makeDrag(ToggleUIBtn, ToggleUIBtn)
end

------------------------------------------------------------------------
-- UI TOGGLE KEY (LeftControl İLE DE AÇILIP KAPANIR)
------------------------------------------------------------------------
UserInputService.InputBegan:Connect(function(inp, gpe)
    if gpe then return end
    if inp.UserInputType == Enum.UserInputType.Keyboard and inp.KeyCode == UIToggleKey then
        toggleUI()
    end
end)

------------------------------------------------------------------------
-- OPEN ANIMATION
------------------------------------------------------------------------
do
    Frame.BackgroundTransparency = 1; Frame.Size = UDim2.new(0,275,0,0)
    task.defer(function()
        TweenService:Create(Frame, TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out), {
            Size = UDim2.new(0,275,0,330), BackgroundTransparency = 0
        }):Play()
        task.delay(0.25, function() 
            notify("ARDA240 yüklendi!", 3) 
            loadConfig()
        end)
    end)
end