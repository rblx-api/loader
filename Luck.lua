--==================================================
-- MIX 3 | MeowlVS Packet Lagger + Discord Overlay
-- Un solo script. Modulos independientes (pcall):
-- si uno falla o falta, el otro sigue funcionando.
--==================================================

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

--==================================================
-- LIMPIEZA DE EJECUCIONES ANTERIORES
--==================================================
if _G.__MIX3_Cleanup then
    pcall(_G.__MIX3_Cleanup)
    _G.__MIX3_Cleanup = nil
end
if _G.__MeowlVSCleanup then
    pcall(_G.__MeowlVSCleanup)
    _G.__MeowlVSCleanup = nil
end

local cleanupFns = {}

local function purgeOldGuis()
    pcall(function()
        local pg = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 10)
        if pg then
            for _, v in ipairs(pg:GetChildren()) do
                if v.Name == "MeowlVS" or v.Name == "DiscordOverlay" then v:Destroy() end
            end
        end
    end)
    pcall(function()
        local hosts = { CoreGui }
        if gethui then
            local ok, ui = pcall(gethui)
            if ok and ui then table.insert(hosts, ui) end
        end
        for _, host in ipairs(hosts) do
            for _, v in ipairs(host:GetChildren()) do
                if v.Name == "MeowlVS" or v.Name == "DiscordOverlay" then v:Destroy() end
            end
        end
    end)
end

purgeOldGuis()

_G.__MIX3_Cleanup = function()
    for i = #cleanupFns, 1, -1 do
        pcall(cleanupFns[i])
    end
    cleanupFns = {}
    purgeOldGuis()
end

--==================================================
-- MODULO A | DISCORD OVERLAY (watermark + overhead)
--==================================================
local okA, errA = pcall(function()

    local SRC = [==[
repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer
if not Player then return end

-- Decode Discord URL
local function decode(data)
    local result = {}
    for i = 1, #data do
        result[i] = string.char(bit32.bxor(data[i], 47))
    end
    return table.concat(result)
end

local invite = decode({
    71,91,91,95,92,21,0,0,75,70,92,76,64,93,
    75,1,72,72,0,75,119,100,85,24,109,68,119,93
})

local BLUE = Color3.fromRGB(88, 101, 242)
local DARK = Color3.fromRGB(17, 19, 28)
local WHITE = Color3.fromRGB(255, 255, 255)

-- Get GUI parent
local parentGui

pcall(function()
    if gethui then
        parentGui = gethui()
    end
end)

parentGui = parentGui or CoreGui

-- Remove previous GUI
local old = parentGui:FindFirstChild("DiscordOverlay")
if old then
    old:Destroy()
end

--==================================================
-- WATERMARK
--==================================================

local gui = Instance.new("ScreenGui")
gui.Name = "DiscordOverlay"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = parentGui

local frame = Instance.new("Frame")
frame.Name = "DiscordWatermark"
frame.Size = UDim2.fromOffset(370, 52)
frame.Position = UDim2.new(1, -12, 1, -12)
frame.AnchorPoint = Vector2.new(1, 1)
frame.BackgroundColor3 = DARK
frame.BackgroundTransparency = 0.12
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = BLUE
stroke.Thickness = 1.6
stroke.Parent = frame

local label = Instance.new("TextLabel")
label.Name = "DiscordLink"
label.Size = UDim2.new(1, -12, 1, -4)
label.Position = UDim2.fromOffset(6, 2)
label.BackgroundTransparency = 1
label.Text = invite
label.TextColor3 = WHITE
label.TextStrokeTransparency = 0.8
label.Font = Enum.Font.GothamBold
label.TextScaled = true
label.Parent = frame

local limit = Instance.new("UITextSizeConstraint")
limit.MinTextSize = 9
limit.MaxTextSize = 17
limit.Parent = label

local scale = Instance.new("UIScale")
scale.Parent = frame

local function updateScale()
    local camera = workspace.CurrentCamera
    if camera then
        scale.Scale = math.clamp(
            camera.ViewportSize.X / 950,
            0.65,
            1
        )
    end
end

updateScale()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(updateScale)
end

--==================================================
-- OVERHEAD LOGO
--==================================================

local function createOverhead(character)
    local head = character:WaitForChild("Head", 10)
    if not head then return end

    local previous = head:FindFirstChild("DiscordOverhead")
    if previous then
        previous:Destroy()
    end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "DiscordOverhead"
    billboard.Adornee = head
    billboard.Size = UDim2.fromOffset(330, 46)
    billboard.StudsOffset = Vector3.new(0, 2.8, 0)
    billboard.AlwaysOnTop = true
    billboard.LightInfluence = 0
    billboard.MaxDistance = 150
    billboard.Parent = head

    local container = Instance.new("Frame")
    container.Size = UDim2.fromScale(1, 1)
    container.BackgroundColor3 = DARK
    container.BackgroundTransparency = 0.12
    container.BorderSizePixel = 0
    container.Parent = billboard

    local round = Instance.new("UICorner")
    round.CornerRadius = UDim.new(0, 9)
    round.Parent = container

    local border = Instance.new("UIStroke")
    border.Color = BLUE
    border.Thickness = 1.6
    border.Parent = container

    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, -12, 1, -4)
    text.Position = UDim2.fromOffset(6, 2)
    text.BackgroundTransparency = 1
    text.Text = invite
    text.TextColor3 = WHITE
    text.Font = Enum.Font.GothamBold
    text.TextScaled = true
    text.Parent = container

    local textLimit = Instance.new("UITextSizeConstraint")
    textLimit.MinTextSize = 9
    textLimit.MaxTextSize = 15
    textLimit.Parent = text

    local animation = TweenService:Create(
        border,
        TweenInfo.new(
            1.2,
            Enum.EasingStyle.Sine,
            Enum.EasingDirection.InOut,
            -1,
            true
        ),
        {Transparency = 0.65}
    )

    animation:Play()
end

--==================================================
-- CHARACTER RESPAWN
--==================================================

Player.CharacterAdded:Connect(function(character)
    task.wait(0.5)
    createOverhead(character)
end)

if Player.Character then
    task.spawn(createOverhead, Player.Character)
end

--==================================================
-- AUTO QUEUE FOR NEXT TELEPORT
--==================================================

pcall(function()

    local q =
        queue_on_teleport
        or (syn and syn.queue_on_teleport)
        or (fluxus and fluxus.queue_on_teleport)

    if q and readfile then
        local ok, data = pcall(function()
            return readfile("discord_overlay.lua")
        end)

        if ok and data and #data > 0 then
            q(data)
        end
    end

end)

]==]

    -- Guardar script
    pcall(function()
        if writefile then
            writefile("discord_overlay.lua", SRC)
        end
    end)

    -- Ejecutar overlay
    local execute = loadstring(SRC)
    assert(execute, "loadstring unavailable")
    execute()

    -- Encolar para el proximo teleport
    pcall(function()
        local q =
            queue_on_teleport
            or (syn and syn.queue_on_teleport)
            or (fluxus and fluxus.queue_on_teleport)

        if q then
            q(SRC)
        end
    end)

end)

if not okA then
    warn("[MIX3] Discord Overlay falló (el lagger sigue activo): " .. tostring(errA))
end

--==================================================
-- MODULO B | MEOWLVS PACKET LAGGER
--==================================================
local okB, errB = pcall(function()

    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 15)
    if not PlayerGui then return end

    local CONFIG = "meowlvs.json"
    local BG_ID = "rbxassetid://104261957588275"
    local guiSize = 0.7
    local toggleState = false
    local keybind = nil
    local keybindInputType = nil
    local listeningForKey = false
    local laggerActive = false
    local laggerThread = nil
    local startTime = 0
    local dragging = false
    local dragStartPos = nil
    local dragStartKnob = nil
    local uiDragging = false
    local uiDragStart = nil
    local uiStartPos = nil
    local connections = {}
    local pingRunning = true
    local speedEnabled = false
    local speedStuds = 8
    local speedInterval = 0.1
    local customIntensity = 10000

    -- Referencias compartidas (declaradas ANTES de cualquier closure que las use)
    local TrackFrame, TrackFill, Knob, KnobStroke
    local StatusDot, StatusLabel
    local setToggle

    local function track(conn)
        table.insert(connections, conn)
        return conn
    end

    local function corner(radius, parent)
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, radius)
        c.Parent = parent
        return c
    end

    local function stroke(color, thickness, transparency, parent)
        local s = Instance.new("UIStroke")
        s.Color = color
        s.Thickness = thickness
        s.Transparency = transparency
        s.Parent = parent
        return s
    end

    local function snapGui(value)
        local steps = math.floor((value - 0.5) / 0.1 + 0.5)
        return math.clamp(0.5 + steps * 0.1, 0.5, 1.5)
    end

    local function hitTestGui(inputPos, guiObj)
        local ap = guiObj.AbsolutePosition
        local as = guiObj.AbsoluteSize
        return inputPos.X >= ap.X and inputPos.X <= ap.X + as.X
            and inputPos.Y >= ap.Y and inputPos.Y <= ap.Y + as.Y
    end

    local function serializeKeybind()
        if not keybind then return nil end
        return { Name = keybind.Name, Type = keybindInputType }
    end

    local function saveData()
        pcall(function()
            writefile(CONFIG, HttpService:JSONEncode({
                GuiSize = guiSize,
                Toggle = toggleState,
                Keybind = serializeKeybind(),
                SpeedEnabled = speedEnabled,
                SpeedStuds = speedStuds,
                SpeedInterval = speedInterval,
                CustomIntensity = customIntensity,
            }))
        end)
    end

    local function loadData()
        if not isfile then return end
        if not isfile(CONFIG) then return end
        local ok, raw = pcall(readfile, CONFIG)
        if not ok or not raw or raw == "" then return end
        local decoded, data = pcall(function() return HttpService:JSONDecode(raw) end)
        if not decoded or type(data) ~= "table" then return end
        if data.GuiSize then guiSize = snapGui(tonumber(data.GuiSize) or 0.7) end
        if data.Toggle ~= nil then toggleState = data.Toggle end
        if data.Keybind then
            local kb = data.Keybind
            local name, itype
            if type(kb) == "table" then
                name = kb.Name
                itype = kb.Type
            elseif type(kb) == "string" then
                name = kb
                itype = "Keyboard"
            end
            if name then
                local key = Enum.KeyCode[name]
                if key then
                    keybind = key
                    keybindInputType = itype or "Keyboard"
                end
            end
        end
        if data.SpeedEnabled ~= nil then speedEnabled = data.SpeedEnabled end
        if data.SpeedStuds then speedStuds = tonumber(data.SpeedStuds) or 8 end
        if data.SpeedInterval then speedInterval = tonumber(data.SpeedInterval) or 0.1 end
        if data.CustomIntensity then customIntensity = math.clamp(tonumber(data.CustomIntensity) or 10000, 1, 100000) end
    end

    loadData()

    --===== REMOTE AUTO-HEAL =====
    local Event

    local function findEvent()
        local found
        pcall(function()
            local pkgs = ReplicatedStorage:FindFirstChild("Packages") or ReplicatedStorage:WaitForChild("Packages", 5)
            if not pkgs then return end
            local net = pkgs:FindFirstChild("Net") or pkgs:WaitForChild("Net", 5)
            if not net then return end
            local child = net:GetChildren()[6]
            if child and child:IsA("BaseRemoteEvent") then
                found = child
                return
            end
            for _, c in ipairs(net:GetChildren()) do
                if c:IsA("RemoteEvent") or c:IsA("RemoteFunction") then
                    found = c
                    return
                end
            end
        end)
        return found
    end

    Event = findEvent()

    local function getIntensity()
        return customIntensity
    end

    local function startLagging()
        if laggerActive then return end
        if not (Event and Event.Parent) then
            Event = findEvent()
        end
        if not Event then
            warn("[MIX3] Remote no encontrado, packet lagger no arranca")
            return
        end
        laggerActive = true
        startTime = os.clock()
        local intensity = math.clamp(math.floor(tonumber(getIntensity()) or 10000), 1, 100000)
        local payload = table.create(intensity, function() end)
        laggerThread = task.spawn(function()
            while laggerActive do
                if not (Event and Event.Parent) then
                    Event = findEvent()
                end
                if Event then
                    for _ = 1, 3 do
                        pcall(function() Event:FireServer(payload) end)
                    end
                end
                task.wait(0.01)
            end
        end)
    end

    local function stopLagging()
        if not laggerActive then return end
        laggerActive = false
        if laggerThread then
            pcall(task.cancel, laggerThread)
            laggerThread = nil
        end
    end

    pcall(function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Texture") or v:IsA("Decal") then
                v:Destroy()
            elseif v:IsA("Part") and v.Material ~= Enum.Material.Neon and v.Material ~= Enum.Material.ForceField then
                v.Material = Enum.Material.SmoothPlastic
            end
        end
    end)

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "MeowlVS"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 999
    ScreenGui.Parent = PlayerGui

    --===== COLLAPSED VIEW =====
    local isMinimized = false

    local colAbsX = 200
    local colAbsY = 300

    local CollapsedFrame = Instance.new("Frame")
    CollapsedFrame.Name = "Collapsed"
    CollapsedFrame.AnchorPoint = Vector2.new(0, 0)
    CollapsedFrame.Position = UDim2.new(0, colAbsX, 0, colAbsY)
    CollapsedFrame.Size = UDim2.new(0, 262, 0, 48)
    CollapsedFrame.BackgroundColor3 = Color3.fromRGB(20, 12, 5)
    CollapsedFrame.BorderSizePixel = 0
    CollapsedFrame.Active = true
    CollapsedFrame.Visible = false
    CollapsedFrame.ZIndex = 10
    CollapsedFrame.Parent = ScreenGui
    corner(14, CollapsedFrame)
    stroke(Color3.fromRGB(120, 72, 32), 2, 0.1, CollapsedFrame)

    local CollapsedBG = Instance.new("ImageLabel")
    CollapsedBG.Size = UDim2.new(1, 0, 1, 0)
    CollapsedBG.BackgroundTransparency = 1
    CollapsedBG.Image = BG_ID
    CollapsedBG.ScaleType = Enum.ScaleType.Crop
    CollapsedBG.ImageTransparency = 0.5
    CollapsedBG.ZIndex = 10
    CollapsedBG.Parent = CollapsedFrame
    corner(14, CollapsedBG)

    local CollapsedTitle = Instance.new("TextLabel")
    CollapsedTitle.Size = UDim2.new(0, 110, 0, 14)
    CollapsedTitle.Position = UDim2.new(0, 62, 0, 4)
    CollapsedTitle.BackgroundTransparency = 1
    CollapsedTitle.Text = "meowl.vs"
    CollapsedTitle.Font = Enum.Font.GothamBold
    CollapsedTitle.TextSize = 10
    CollapsedTitle.TextColor3 = Color3.fromRGB(200, 130, 55)
    CollapsedTitle.TextXAlignment = Enum.TextXAlignment.Left
    CollapsedTitle.ZIndex = 12
    CollapsedTitle.Parent = CollapsedFrame

    local CollapsedPing = Instance.new("TextLabel")
    CollapsedPing.Size = UDim2.new(0, 80, 0, 13)
    CollapsedPing.Position = UDim2.new(0, 62, 0, 18)
    CollapsedPing.BackgroundTransparency = 1
    CollapsedPing.Text = "Ping: 0ms"
    CollapsedPing.Font = Enum.Font.GothamBold
    CollapsedPing.TextSize = 9
    CollapsedPing.TextColor3 = Color3.fromRGB(150, 150, 150)
    CollapsedPing.TextXAlignment = Enum.TextXAlignment.Left
    CollapsedPing.ZIndex = 13
    CollapsedPing.Parent = CollapsedFrame

    local CollapsedFps = Instance.new("TextLabel")
    CollapsedFps.Size = UDim2.new(0, 80, 0, 13)
    CollapsedFps.Position = UDim2.new(0, 136, 0, 18)
    CollapsedFps.BackgroundTransparency = 1
    CollapsedFps.Text = "FPS: 0"
    CollapsedFps.Font = Enum.Font.GothamBold
    CollapsedFps.TextSize = 9
    CollapsedFps.TextColor3 = Color3.fromRGB(150, 150, 150)
    CollapsedFps.TextXAlignment = Enum.TextXAlignment.Left
    CollapsedFps.ZIndex = 13
    CollapsedFps.Parent = CollapsedFrame

    local ExpandBtn = Instance.new("TextButton")
    ExpandBtn.Size = UDim2.new(0, 22, 0, 22)
    ExpandBtn.Position = UDim2.new(0, 10, 0.5, -11)
    ExpandBtn.BackgroundColor3 = Color3.fromRGB(28, 16, 8)
    ExpandBtn.BorderSizePixel = 0
    ExpandBtn.AutoButtonColor = false
    ExpandBtn.Active = true
    ExpandBtn.Text = "+"
    ExpandBtn.Font = Enum.Font.GothamBold
    ExpandBtn.TextSize = 16
    ExpandBtn.TextColor3 = Color3.fromRGB(200, 130, 55)
    ExpandBtn.ZIndex = 15
    ExpandBtn.Parent = CollapsedFrame
    corner(6, ExpandBtn)
    stroke(Color3.fromRGB(120, 72, 32), 1.5, 0.2, ExpandBtn)

    local colLocked = false
    local LockBtn = Instance.new("TextButton")
    LockBtn.Size = UDim2.new(0, 22, 0, 22)
    LockBtn.Position = UDim2.new(0, 36, 0.5, -11)
    LockBtn.BackgroundColor3 = Color3.fromRGB(28, 16, 8)
    LockBtn.BorderSizePixel = 0
    LockBtn.AutoButtonColor = false
    LockBtn.Active = true
    LockBtn.Text = "🔓"
    LockBtn.Font = Enum.Font.GothamBold
    LockBtn.TextSize = 13
    LockBtn.TextColor3 = Color3.fromRGB(200, 130, 55)
    LockBtn.ZIndex = 15
    LockBtn.Parent = CollapsedFrame
    corner(6, LockBtn)
    local LockBtnStroke = stroke(Color3.fromRGB(120, 72, 32), 1.5, 0.2, LockBtn)

    track(LockBtn.MouseButton1Click:Connect(function()
        colLocked = not colLocked
        if colLocked then
            LockBtn.Text = "🔒"
            LockBtn.BackgroundColor3 = Color3.fromRGB(120, 72, 32)
            LockBtnStroke.Color = Color3.fromRGB(180, 110, 45)
        else
            LockBtn.Text = "🔓"
            LockBtn.BackgroundColor3 = Color3.fromRGB(28, 16, 8)
            LockBtnStroke.Color = Color3.fromRGB(120, 72, 32)
        end
    end))

    -- Mini toggle (solo visual; la logica se conecta despues de setToggle)
    local CTrackWidth = 56
    local CTrackHeight = 26
    local CKnobSize = 20
    local CKnobPad = 3
    local CKnobTravel = CTrackWidth - CKnobSize - (CKnobPad * 2)

    local CTrackFrame = Instance.new("Frame")
    CTrackFrame.Size = UDim2.new(0, CTrackWidth, 0, CTrackHeight)
    CTrackFrame.Position = UDim2.new(1, -CTrackWidth - 10, 0.5, -CTrackHeight / 2)
    CTrackFrame.BackgroundColor3 = Color3.fromRGB(45, 28, 12)
    CTrackFrame.BorderSizePixel = 0
    CTrackFrame.ZIndex = 12
    CTrackFrame.Parent = CollapsedFrame
    corner(CTrackHeight / 2, CTrackFrame)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.5, CTrackFrame)

    local CTrackFill = Instance.new("Frame")
    CTrackFill.Size = UDim2.new(0, 0, 1, 0)
    CTrackFill.BackgroundColor3 = Color3.fromRGB(120, 72, 32)
    CTrackFill.BorderSizePixel = 0
    CTrackFill.ZIndex = 13
    CTrackFill.Parent = CTrackFrame
    corner(CTrackHeight / 2, CTrackFill)

    local CKnob = Instance.new("Frame")
    CKnob.Size = UDim2.new(0, CKnobSize, 0, CKnobSize)
    CKnob.Position = UDim2.new(0, CKnobPad, 0.5, -CKnobSize / 2)
    CKnob.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
    CKnob.BorderSizePixel = 0
    CKnob.ZIndex = 14
    CKnob.Parent = CTrackFrame
    corner(CKnobSize / 2, CKnob)
    local CKnobStroke = stroke(Color3.fromRGB(120, 72, 32), 1, 0.5, CKnob)

    local CTrackHit = Instance.new("TextButton")
    CTrackHit.Size = UDim2.new(1, 0, 1, 0)
    CTrackHit.BackgroundTransparency = 1
    CTrackHit.Text = ""
    CTrackHit.AutoButtonColor = false
    CTrackHit.Active = true
    CTrackHit.ZIndex = 15
    CTrackHit.Parent = CTrackFrame

    local function updateCollapsedPower()
        if toggleState then
            CTrackFrame.BackgroundColor3 = Color3.fromRGB(120, 72, 32)
            CTrackFill.BackgroundColor3 = Color3.fromRGB(180, 110, 45)
            CTrackFill:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Quad", 0.15, true)
            CKnob:TweenPosition(UDim2.new(0, CKnobPad + CKnobTravel, 0.5, -CKnobSize / 2), "Out", "Quad", 0.15, true)
            CKnob.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
            CKnobStroke.Color = Color3.fromRGB(180, 110, 45)
        else
            CTrackFrame.BackgroundColor3 = Color3.fromRGB(45, 28, 12)
            CTrackFill.BackgroundColor3 = Color3.fromRGB(120, 72, 32)
            CTrackFill:TweenSize(UDim2.new(0, 0, 1, 0), "Out", "Quad", 0.15, true)
            CKnob:TweenPosition(UDim2.new(0, CKnobPad, 0.5, -CKnobSize / 2), "Out", "Quad", 0.15, true)
            CKnob.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
            CKnobStroke.Color = Color3.fromRGB(120, 72, 32)
        end
    end

    -- Drag del collapsed (absoluto, con lock y sin robar el toggle/botones)
    local colDragging = false
    local colDragStartPos = nil
    local colDragStartAbs = nil
    local colDragMoved = false

    track(CollapsedFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            local p = input.Position
            if hitTestGui(p, ExpandBtn) or hitTestGui(p, CTrackFrame) or hitTestGui(p, LockBtn) then return end
            if colLocked then return end
            colDragging = true
            colDragMoved = false
            colDragStartPos = input.Position
            colDragStartAbs = Vector2.new(
                CollapsedFrame.AbsolutePosition.X,
                CollapsedFrame.AbsolutePosition.Y
            )
        end
    end))

    track(UserInputService.InputChanged:Connect(function(input)
        if colDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - colDragStartPos
            if delta.Magnitude > 5 then
                colDragMoved = true
            end
            if colDragMoved then
                local newX = math.clamp(colDragStartAbs.X + delta.X, 0, workspace.CurrentCamera.ViewportSize.X - CollapsedFrame.AbsoluteSize.X)
                local newY = math.clamp(colDragStartAbs.Y + delta.Y, 0, workspace.CurrentCamera.ViewportSize.Y - CollapsedFrame.AbsoluteSize.Y)
                CollapsedFrame.Position = UDim2.new(0, newX, 0, newY)
            end
        end
    end))

    track(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            colDragging = false
        end
    end))

    --===== MAIN FRAME =====
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "Main"
    MainFrame.AnchorPoint = Vector2.new(0, 0)
    MainFrame.Position = UDim2.new(0, 0, 0, 0)
    MainFrame.Size = UDim2.new(0, 300, 0, 400)
    MainFrame.BackgroundColor3 = Color3.fromRGB(18, 10, 5)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Parent = ScreenGui
    corner(12, MainFrame)
    stroke(Color3.fromRGB(150, 90, 40), 2, 0, MainFrame)

    track(ExpandBtn.MouseButton1Click:Connect(function()
        isMinimized = false
        local vp = workspace.CurrentCamera.ViewportSize
        local w = 300 * guiSize
        local h = 400 * guiSize
        local rx = math.floor((vp.X - w) / 2)
        local ry = math.floor((vp.Y - h) / 2 + 40)
        MainFrame.AnchorPoint = Vector2.new(0, 0)
        MainFrame.Position = UDim2.new(0, rx, 0, ry)
        CollapsedFrame.Visible = false
        MainFrame.Visible = true
    end))

    local GuiScale = Instance.new("UIScale")
    GuiScale.Scale = guiSize
    GuiScale.Parent = MainFrame

    local BGImage = Instance.new("ImageLabel")
    BGImage.Size = UDim2.new(1, 0, 1, 0)
    BGImage.BackgroundTransparency = 1
    BGImage.Image = BG_ID
    BGImage.ScaleType = Enum.ScaleType.Crop
    BGImage.ImageTransparency = 0.25
    BGImage.BorderSizePixel = 0
    BGImage.ZIndex = 1
    BGImage.Parent = MainFrame
    corner(12, BGImage)

    local HeaderFrame = Instance.new("Frame")
    HeaderFrame.Size = UDim2.new(1, -24, 0, 48)
    HeaderFrame.Position = UDim2.new(0, 12, 0, 12)
    HeaderFrame.BackgroundColor3 = Color3.fromRGB(22, 13, 6)
    HeaderFrame.BackgroundTransparency = 0.4
    HeaderFrame.BorderSizePixel = 0
    HeaderFrame.Active = true
    HeaderFrame.ZIndex = 2
    HeaderFrame.Parent = MainFrame
    corner(10, HeaderFrame)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.6, HeaderFrame)

    local AccentBar = Instance.new("Frame")
    AccentBar.Size = UDim2.new(0, 3, 0, 26)
    AccentBar.Position = UDim2.new(0, 10, 0, 11)
    AccentBar.BackgroundColor3 = Color3.fromRGB(210, 140, 60)
    AccentBar.BorderSizePixel = 0
    AccentBar.ZIndex = 3
    AccentBar.Parent = HeaderFrame
    corner(2, AccentBar)

    local MinimizeBtn = Instance.new("TextButton")
    MinimizeBtn.Size = UDim2.new(0, 24, 0, 24)
    MinimizeBtn.Position = UDim2.new(1, -30, 0.5, -12)
    MinimizeBtn.BackgroundColor3 = Color3.fromRGB(28, 16, 8)
    MinimizeBtn.BorderSizePixel = 0
    MinimizeBtn.AutoButtonColor = false
    MinimizeBtn.Active = true
    MinimizeBtn.Text = "—"
    MinimizeBtn.Font = Enum.Font.GothamBold
    MinimizeBtn.TextSize = 14
    MinimizeBtn.TextColor3 = Color3.fromRGB(200, 130, 55)
    MinimizeBtn.ZIndex = 4
    MinimizeBtn.Parent = HeaderFrame
    corner(6, MinimizeBtn)
    stroke(Color3.fromRGB(120, 72, 32), 1.5, 0.2, MinimizeBtn)

    track(MinimizeBtn.MouseButton1Click:Connect(function()
        isMinimized = true
        local vp = workspace.CurrentCamera.ViewportSize
        local posX = MainFrame.Position.X.Offset
        local posY = MainFrame.Position.Y.Offset
        local newX = math.clamp(posX, 0, vp.X - 270)
        local newY = math.clamp(posY, 0, vp.Y - 54)
        CollapsedFrame.Position = UDim2.new(0, newX, 0, newY)
        MainFrame.Visible = false
        CollapsedFrame.Visible = true
        updateCollapsedPower()
    end))

    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Size = UDim2.new(0, 180, 0, 20)
    TitleLabel.Position = UDim2.new(0, 18, 0, 6)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = "meowl.vs"
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextSize = 14
    TitleLabel.TextColor3 = Color3.fromRGB(180, 110, 45)
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.ZIndex = 3
    TitleLabel.Parent = HeaderFrame

    local SubLabel = Instance.new("TextLabel")
    SubLabel.Size = UDim2.new(0, 180, 0, 12)
    SubLabel.Position = UDim2.new(0, 18, 0, 26)
    SubLabel.BackgroundTransparency = 1
    SubLabel.Text = "discord.gg/meowlvs"
    SubLabel.Font = Enum.Font.Gotham
    SubLabel.TextSize = 10
    SubLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    SubLabel.TextXAlignment = Enum.TextXAlignment.Left
    SubLabel.ZIndex = 3
    SubLabel.Parent = HeaderFrame

    local PingLabel = Instance.new("TextLabel")
    PingLabel.Size = UDim2.new(0, 60, 0, 12)
    PingLabel.Position = UDim2.new(1, -70, 0, 8)
    PingLabel.BackgroundTransparency = 1
    PingLabel.Text = "Ping: 0ms"
    PingLabel.Font = Enum.Font.GothamBold
    PingLabel.TextSize = 10
    PingLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    PingLabel.TextXAlignment = Enum.TextXAlignment.Right
    PingLabel.ZIndex = 3
    PingLabel.Parent = HeaderFrame

    local FpsLabel = Instance.new("TextLabel")
    FpsLabel.Size = UDim2.new(0, 60, 0, 12)
    FpsLabel.Position = UDim2.new(1, -70, 0, 24)
    FpsLabel.BackgroundTransparency = 1
    FpsLabel.Text = "FPS: 0"
    FpsLabel.Font = Enum.Font.GothamBold
    FpsLabel.TextSize = 10
    FpsLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    FpsLabel.TextXAlignment = Enum.TextXAlignment.Right
    FpsLabel.ZIndex = 3
    FpsLabel.Parent = HeaderFrame

    local ByLabel = Instance.new("TextLabel")
    ByLabel.Size = UDim2.new(0, 100, 0, 12)
    ByLabel.Position = UDim2.new(0, 18, 1, -14)
    ByLabel.BackgroundTransparency = 1
    ByLabel.Text = "By Migizin"
    ByLabel.Font = Enum.Font.GothamBold
    ByLabel.TextSize = 9
    ByLabel.TextColor3 = Color3.fromRGB(200, 130, 55)
    ByLabel.TextXAlignment = Enum.TextXAlignment.Left
    ByLabel.ZIndex = 3
    ByLabel.Parent = HeaderFrame

    local ScaleBar = Instance.new("Frame")
    ScaleBar.Size = UDim2.new(0, 70, 0, 28)
    ScaleBar.Position = UDim2.new(0, 12, 0, 68)
    ScaleBar.BackgroundColor3 = Color3.fromRGB(20, 12, 5)
    ScaleBar.BackgroundTransparency = 0.4
    ScaleBar.BorderSizePixel = 0
    ScaleBar.ZIndex = 2
    ScaleBar.Parent = MainFrame
    corner(8, ScaleBar)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.6, ScaleBar)

    local SizeMinus = Instance.new("TextButton")
    SizeMinus.Size = UDim2.new(0, 22, 1, 0)
    SizeMinus.BackgroundTransparency = 1
    SizeMinus.Text = "-"
    SizeMinus.Font = Enum.Font.GothamBold
    SizeMinus.TextSize = 14
    SizeMinus.TextColor3 = Color3.fromRGB(240, 240, 240)
    SizeMinus.AutoButtonColor = false
    SizeMinus.Active = true
    SizeMinus.ZIndex = 3
    SizeMinus.Parent = ScaleBar

    local SizeLabel = Instance.new("TextLabel")
    SizeLabel.Size = UDim2.new(0, 26, 1, 0)
    SizeLabel.Position = UDim2.new(0, 22, 0, 0)
    SizeLabel.BackgroundTransparency = 1
    SizeLabel.Text = "70%"
    SizeLabel.Font = Enum.Font.GothamBold
    SizeLabel.TextSize = 10
    SizeLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
    SizeLabel.TextXAlignment = Enum.TextXAlignment.Center
    SizeLabel.ZIndex = 3
    SizeLabel.Parent = ScaleBar

    local SizePlus = Instance.new("TextButton")
    SizePlus.Size = UDim2.new(0, 22, 1, 0)
    SizePlus.Position = UDim2.new(1, -22, 0, 0)
    SizePlus.BackgroundTransparency = 1
    SizePlus.Text = "+"
    SizePlus.Font = Enum.Font.GothamBold
    SizePlus.TextSize = 14
    SizePlus.TextColor3 = Color3.fromRGB(240, 240, 240)
    SizePlus.AutoButtonColor = false
    SizePlus.Active = true
    SizePlus.ZIndex = 3
    SizePlus.Parent = ScaleBar

    local function updateSizeLabel()
        SizeLabel.Text = tostring(math.floor(guiSize * 100 + 0.5)) .. "%"
    end

    local function setGuiSize(value)
        guiSize = snapGui(value)
        GuiScale.Scale = guiSize
        updateSizeLabel()
        saveData()
    end

    track(SizeMinus.MouseButton1Click:Connect(function() setGuiSize(guiSize - 0.1) end))
    track(SizePlus.MouseButton1Click:Connect(function() setGuiSize(guiSize + 0.1) end))

    local PowerRow = Instance.new("Frame")
    PowerRow.Size = UDim2.new(1, -98, 0, 28)
    PowerRow.Position = UDim2.new(0, 90, 0, 68)
    PowerRow.BackgroundColor3 = Color3.fromRGB(20, 12, 5)
    PowerRow.BackgroundTransparency = 0.4
    PowerRow.BorderSizePixel = 0
    PowerRow.ZIndex = 2
    PowerRow.Parent = MainFrame
    corner(8, PowerRow)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.6, PowerRow)

    local PowerLabel = Instance.new("TextLabel")
    PowerLabel.Size = UDim2.new(0, 60, 1, 0)
    PowerLabel.Position = UDim2.new(0, 10, 0, 0)
    PowerLabel.BackgroundTransparency = 1
    PowerLabel.Text = "Power"
    PowerLabel.Font = Enum.Font.GothamBold
    PowerLabel.TextSize = 12
    PowerLabel.TextColor3 = Color3.fromRGB(200, 130, 55)
    PowerLabel.TextXAlignment = Enum.TextXAlignment.Left
    PowerLabel.ZIndex = 3
    PowerLabel.Parent = PowerRow

    local CustomIntensityBox = Instance.new("TextBox")
    CustomIntensityBox.Size = UDim2.new(0, 120, 0, 22)
    CustomIntensityBox.Position = UDim2.new(1, -132, 0.5, -11)
    CustomIntensityBox.BackgroundColor3 = Color3.fromRGB(30, 18, 8)
    CustomIntensityBox.BorderSizePixel = 0
    CustomIntensityBox.Text = tostring(customIntensity)
    CustomIntensityBox.Font = Enum.Font.GothamBold
    CustomIntensityBox.TextSize = 11
    CustomIntensityBox.TextColor3 = Color3.fromRGB(240, 240, 240)
    CustomIntensityBox.ClearTextOnFocus = false
    CustomIntensityBox.ZIndex = 3
    CustomIntensityBox.Parent = PowerRow
    corner(5, CustomIntensityBox)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.4, CustomIntensityBox)

    track(CustomIntensityBox.FocusLost:Connect(function()
        local n = tonumber(CustomIntensityBox.Text)
        if n then customIntensity = math.clamp(math.floor(n), 1, 100000) end
        CustomIntensityBox.Text = tostring(customIntensity)
        saveData()
    end))

    local StatusRow = Instance.new("Frame")
    StatusRow.Size = UDim2.new(1, -24, 0, 38)
    StatusRow.Position = UDim2.new(0, 12, 0, 104)
    StatusRow.BackgroundColor3 = Color3.fromRGB(20, 12, 5)
    StatusRow.BackgroundTransparency = 0.4
    StatusRow.BorderSizePixel = 0
    StatusRow.ZIndex = 2
    StatusRow.Parent = MainFrame
    corner(8, StatusRow)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.6, StatusRow)

    StatusDot = Instance.new("Frame")
    StatusDot.Size = UDim2.new(0, 10, 0, 10)
    StatusDot.Position = UDim2.new(0, 12, 0.5, -5)
    StatusDot.BackgroundColor3 = Color3.fromRGB(90, 90, 90)
    StatusDot.BorderSizePixel = 0
    StatusDot.ZIndex = 3
    StatusDot.Parent = StatusRow
    corner(5, StatusDot)

    StatusLabel = Instance.new("TextLabel")
    StatusLabel.Size = UDim2.new(0, 100, 1, 0)
    StatusLabel.Position = UDim2.new(0, 28, 0, 0)
    StatusLabel.BackgroundTransparency = 1
    StatusLabel.Text = "IDLE"
    StatusLabel.Font = Enum.Font.GothamBold
    StatusLabel.TextSize = 12
    StatusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
    StatusLabel.ZIndex = 3
    StatusLabel.Parent = StatusRow

    local TimerLabel = Instance.new("TextLabel")
    TimerLabel.Size = UDim2.new(0, 60, 1, 0)
    TimerLabel.Position = UDim2.new(1, -70, 0, 0)
    TimerLabel.BackgroundTransparency = 1
    TimerLabel.Text = "00:00"
    TimerLabel.Font = Enum.Font.GothamMedium
    TimerLabel.TextSize = 12
    TimerLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    TimerLabel.TextXAlignment = Enum.TextXAlignment.Right
    TimerLabel.ZIndex = 3
    TimerLabel.Parent = StatusRow

    local ToggleCard = Instance.new("Frame")
    ToggleCard.Size = UDim2.new(1, -24, 0, 44)
    ToggleCard.Position = UDim2.new(0, 12, 0, 150)
    ToggleCard.BackgroundColor3 = Color3.fromRGB(20, 12, 5)
    ToggleCard.BackgroundTransparency = 0.4
    ToggleCard.BorderSizePixel = 0
    ToggleCard.Active = true
    ToggleCard.ZIndex = 2
    ToggleCard.Parent = MainFrame
    corner(8, ToggleCard)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.6, ToggleCard)

    local KeybindBtn = Instance.new("TextButton")
    KeybindBtn.Size = UDim2.new(0, 70, 0, 26)
    KeybindBtn.Position = UDim2.new(0, 12, 0.5, -13)
    KeybindBtn.BackgroundColor3 = Color3.fromRGB(30, 18, 8)
    KeybindBtn.BorderSizePixel = 0
    KeybindBtn.AutoButtonColor = false
    KeybindBtn.Active = true
    KeybindBtn.Text = "?"
    KeybindBtn.Font = Enum.Font.GothamBold
    KeybindBtn.TextSize = 10
    KeybindBtn.TextColor3 = Color3.fromRGB(240, 240, 240)
    KeybindBtn.ZIndex = 3
    KeybindBtn.Parent = ToggleCard
    corner(6, KeybindBtn)
    local KeybindStroke = stroke(Color3.fromRGB(120, 72, 32), 1, 0.4, KeybindBtn)

    local TrackWidth = 56
    local TrackHeight = 26
    local KnobSize = 20
    local KnobPad = 3
    local KnobTravel = TrackWidth - KnobSize - (KnobPad * 2)

    TrackFrame = Instance.new("Frame")
    TrackFrame.Size = UDim2.new(0, TrackWidth, 0, TrackHeight)
    TrackFrame.Position = UDim2.new(1, -TrackWidth - 14, 0.5, -TrackHeight / 2)
    TrackFrame.BackgroundColor3 = Color3.fromRGB(45, 28, 12)
    TrackFrame.BorderSizePixel = 0
    TrackFrame.ZIndex = 3
    TrackFrame.Parent = ToggleCard
    corner(TrackHeight / 2, TrackFrame)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.5, TrackFrame)

    TrackFill = Instance.new("Frame")
    TrackFill.Size = UDim2.new(0, 0, 1, 0)
    TrackFill.BackgroundColor3 = Color3.fromRGB(120, 72, 32)
    TrackFill.BorderSizePixel = 0
    TrackFill.ZIndex = 4
    TrackFill.Parent = TrackFrame
    corner(TrackHeight / 2, TrackFill)

    Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, KnobSize, 0, KnobSize)
    Knob.Position = UDim2.new(0, KnobPad, 0.5, -KnobSize / 2)
    Knob.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
    Knob.BorderSizePixel = 0
    Knob.ZIndex = 5
    Knob.Parent = TrackFrame
    corner(KnobSize / 2, Knob)
    KnobStroke = stroke(Color3.fromRGB(120, 72, 32), 1, 0.5, Knob)

    local TrackHit = Instance.new("TextButton")
    TrackHit.Size = UDim2.new(1, 0, 1, 0)
    TrackHit.BackgroundTransparency = 1
    TrackHit.Text = ""
    TrackHit.AutoButtonColor = false
    TrackHit.Active = true
    TrackHit.ZIndex = 6
    TrackHit.Parent = TrackFrame

    local function visualOn()
        TrackFrame.BackgroundColor3 = Color3.fromRGB(120, 72, 32)
        TrackFill.BackgroundColor3 = Color3.fromRGB(180, 110, 45)
        TrackFill:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Quad", 0.15, true)
        Knob:TweenPosition(UDim2.new(0, KnobPad + KnobTravel, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
        Knob.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
        KnobStroke.Color = Color3.fromRGB(180, 110, 45)
    end

    local function visualOff()
        TrackFrame.BackgroundColor3 = Color3.fromRGB(45, 28, 12)
        TrackFill.BackgroundColor3 = Color3.fromRGB(120, 72, 32)
        TrackFill:TweenSize(UDim2.new(0, 0, 1, 0), "Out", "Quad", 0.15, true)
        Knob:TweenPosition(UDim2.new(0, KnobPad, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
        Knob.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
        KnobStroke.Color = Color3.fromRGB(120, 72, 32)
    end

    local function applyStatusVisual()
        if laggerActive then
            StatusDot.BackgroundColor3 = Color3.fromRGB(180, 110, 45)
            StatusLabel.Text = "ACTIVE"
            StatusLabel.TextColor3 = Color3.fromRGB(180, 110, 45)
        else
            StatusDot.BackgroundColor3 = Color3.fromRGB(90, 90, 90)
            StatusLabel.Text = "IDLE"
            StatusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
        end
    end

    setToggle = function(state)
        toggleState = state
        if state then
            visualOn()
            startLagging()
        else
            visualOff()
            stopLagging()
        end
        applyStatusVisual()
        updateCollapsedPower()
        saveData()
    end

    -- Ambos toggles usan EXACTAMENTE la misma logica
    track(TrackHit.MouseButton1Click:Connect(function() setToggle(not toggleState) end))
    track(CTrackHit.MouseButton1Click:Connect(function() setToggle(not toggleState) end))

    -- Knob arrastrable
    track(TrackFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStartPos = input.Position
            dragStartKnob = Knob.Position
        end
    end))

    track(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = (input.Position - dragStartPos).X
            local newX = math.clamp(dragStartKnob.X.Offset + delta, KnobPad, KnobPad + KnobTravel)
            Knob.Position = UDim2.new(0, newX, 0.5, -KnobSize / 2)
        end
    end))

    track(UserInputService.InputEnded:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            local currentX = Knob.Position.X.Offset
            local mid = KnobPad + KnobTravel / 2
            setToggle(currentX >= mid)
        end
    end))

    -- Keybind
    track(KeybindBtn.MouseButton1Click:Connect(function()
        listeningForKey = true
        KeybindBtn.Text = "..."
        KeybindStroke.Color = Color3.fromRGB(180, 110, 45)
    end))

    track(UserInputService.InputBegan:Connect(function(input, processed)
        if listeningForKey then
            if input.UserInputType == Enum.UserInputType.Keyboard then
                if input.KeyCode ~= Enum.KeyCode.Unknown then
                    keybind = input.KeyCode
                    keybindInputType = "Keyboard"
                    KeybindBtn.Text = input.KeyCode.Name
                    KeybindStroke.Color = Color3.fromRGB(120, 72, 32)
                    listeningForKey = false
                    saveData()
                end
            elseif input.UserInputType == Enum.UserInputType.Gamepad1 then
                if input.KeyCode ~= Enum.KeyCode.Unknown then
                    keybind = input.KeyCode
                    keybindInputType = "Gamepad"
                    KeybindBtn.Text = input.KeyCode.Name
                    KeybindStroke.Color = Color3.fromRGB(120, 72, 32)
                    listeningForKey = false
                    saveData()
                end
            end
            return
        end
        if processed then return end
        if not keybind then return end
        if input.KeyCode ~= keybind then return end
        if keybindInputType == "Keyboard" and input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if keybindInputType == "Gamepad" and input.UserInputType ~= Enum.UserInputType.Gamepad1 then return end
        setToggle(not toggleState)
    end))

    --===== CFRAME =====
    local SectionLabel = Instance.new("TextLabel")
    SectionLabel.Size = UDim2.new(1, -24, 0, 16)
    SectionLabel.Position = UDim2.new(0, 12, 0, 202)
    SectionLabel.BackgroundTransparency = 1
    SectionLabel.Text = "CFRAME"
    SectionLabel.Font = Enum.Font.GothamBold
    SectionLabel.TextSize = 11
    SectionLabel.TextColor3 = Color3.fromRGB(180, 110, 45)
    SectionLabel.TextXAlignment = Enum.TextXAlignment.Left
    SectionLabel.ZIndex = 3
    SectionLabel.Parent = MainFrame

    local SpeedCard = Instance.new("Frame")
    SpeedCard.Size = UDim2.new(1, -24, 0, 44)
    SpeedCard.Position = UDim2.new(0, 12, 0, 220)
    SpeedCard.BackgroundColor3 = Color3.fromRGB(20, 12, 5)
    SpeedCard.BackgroundTransparency = 0.4
    SpeedCard.BorderSizePixel = 0
    SpeedCard.Active = true
    SpeedCard.ZIndex = 2
    SpeedCard.Parent = MainFrame
    corner(8, SpeedCard)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.6, SpeedCard)

    local SpeedLabel = Instance.new("TextLabel")
    SpeedLabel.Size = UDim2.new(0, 80, 1, 0)
    SpeedLabel.Position = UDim2.new(0, 12, 0, 0)
    SpeedLabel.BackgroundTransparency = 1
    SpeedLabel.Text = "CFrame"
    SpeedLabel.Font = Enum.Font.GothamBold
    SpeedLabel.TextSize = 12
    SpeedLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
    SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
    SpeedLabel.ZIndex = 3
    SpeedLabel.Parent = SpeedCard

    local SpeedTrack = Instance.new("Frame")
    SpeedTrack.Size = UDim2.new(0, TrackWidth, 0, TrackHeight)
    SpeedTrack.Position = UDim2.new(1, -TrackWidth - 14, 0.5, -TrackHeight / 2)
    SpeedTrack.BackgroundColor3 = Color3.fromRGB(45, 28, 12)
    SpeedTrack.BorderSizePixel = 0
    SpeedTrack.ZIndex = 3
    SpeedTrack.Parent = SpeedCard
    corner(TrackHeight / 2, SpeedTrack)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.5, SpeedTrack)

    local SpeedFill = Instance.new("Frame")
    SpeedFill.Size = UDim2.new(0, 0, 1, 0)
    SpeedFill.BackgroundColor3 = Color3.fromRGB(120, 72, 32)
    SpeedFill.BorderSizePixel = 0
    SpeedFill.ZIndex = 4
    SpeedFill.Parent = SpeedTrack
    corner(TrackHeight / 2, SpeedFill)

    local SpeedKnob = Instance.new("Frame")
    SpeedKnob.Size = UDim2.new(0, KnobSize, 0, KnobSize)
    SpeedKnob.Position = UDim2.new(0, KnobPad, 0.5, -KnobSize / 2)
    SpeedKnob.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
    SpeedKnob.BorderSizePixel = 0
    SpeedKnob.ZIndex = 5
    SpeedKnob.Parent = SpeedTrack
    corner(KnobSize / 2, SpeedKnob)
    local SpeedKnobStroke = stroke(Color3.fromRGB(120, 72, 32), 1, 0.5, SpeedKnob)

    local SpeedHit = Instance.new("TextButton")
    SpeedHit.Size = UDim2.new(1, 0, 1, 0)
    SpeedHit.BackgroundTransparency = 1
    SpeedHit.Text = ""
    SpeedHit.AutoButtonColor = false
    SpeedHit.Active = true
    SpeedHit.ZIndex = 6
    SpeedHit.Parent = SpeedTrack

    local function speedVisualOn()
        SpeedTrack.BackgroundColor3 = Color3.fromRGB(120, 72, 32)
        SpeedFill.BackgroundColor3 = Color3.fromRGB(180, 110, 45)
        SpeedFill:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Quad", 0.15, true)
        SpeedKnob:TweenPosition(UDim2.new(0, KnobPad + KnobTravel, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
        SpeedKnob.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
        SpeedKnobStroke.Color = Color3.fromRGB(180, 110, 45)
    end

    local function speedVisualOff()
        SpeedTrack.BackgroundColor3 = Color3.fromRGB(45, 28, 12)
        SpeedFill.BackgroundColor3 = Color3.fromRGB(120, 72, 32)
        SpeedFill:TweenSize(UDim2.new(0, 0, 1, 0), "Out", "Quad", 0.15, true)
        SpeedKnob:TweenPosition(UDim2.new(0, KnobPad, 0.5, -KnobSize / 2), "Out", "Quad", 0.15, true)
        SpeedKnob.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
        SpeedKnobStroke.Color = Color3.fromRGB(120, 72, 32)
    end

    local function setSpeed(state)
        speedEnabled = state
        if state then speedVisualOn() else speedVisualOff() end
        saveData()
    end

    track(SpeedHit.MouseButton1Click:Connect(function() setSpeed(not speedEnabled) end))

    local SpeedSettingsRow = Instance.new("Frame")
    SpeedSettingsRow.Size = UDim2.new(1, -24, 0, 32)
    SpeedSettingsRow.Position = UDim2.new(0, 12, 0, 270)
    SpeedSettingsRow.BackgroundColor3 = Color3.fromRGB(20, 12, 5)
    SpeedSettingsRow.BackgroundTransparency = 0.4
    SpeedSettingsRow.BorderSizePixel = 0
    SpeedSettingsRow.ZIndex = 2
    SpeedSettingsRow.Parent = MainFrame
    corner(8, SpeedSettingsRow)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.6, SpeedSettingsRow)

    local StudsLabel = Instance.new("TextLabel")
    StudsLabel.Size = UDim2.new(0, 40, 1, 0)
    StudsLabel.Position = UDim2.new(0, 10, 0, 0)
    StudsLabel.BackgroundTransparency = 1
    StudsLabel.Text = "Studs"
    StudsLabel.Font = Enum.Font.GothamBold
    StudsLabel.TextSize = 11
    StudsLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    StudsLabel.TextXAlignment = Enum.TextXAlignment.Left
    StudsLabel.ZIndex = 3
    StudsLabel.Parent = SpeedSettingsRow

    local StudsBox = Instance.new("TextBox")
    StudsBox.Size = UDim2.new(0, 50, 0, 22)
    StudsBox.Position = UDim2.new(0, 52, 0.5, -11)
    StudsBox.BackgroundColor3 = Color3.fromRGB(30, 18, 8)
    StudsBox.BorderSizePixel = 0
    StudsBox.Text = tostring(speedStuds)
    StudsBox.Font = Enum.Font.GothamBold
    StudsBox.TextSize = 11
    StudsBox.TextColor3 = Color3.fromRGB(240, 240, 240)
    StudsBox.ClearTextOnFocus = false
    StudsBox.ZIndex = 3
    StudsBox.Parent = SpeedSettingsRow
    corner(5, StudsBox)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.4, StudsBox)

    local IntervalLabel = Instance.new("TextLabel")
    IntervalLabel.Size = UDim2.new(0, 50, 1, 0)
    IntervalLabel.Position = UDim2.new(0.5, 0, 0, 0)
    IntervalLabel.BackgroundTransparency = 1
    IntervalLabel.Text = "Interval"
    IntervalLabel.Font = Enum.Font.GothamBold
    IntervalLabel.TextSize = 11
    IntervalLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    IntervalLabel.TextXAlignment = Enum.TextXAlignment.Left
    IntervalLabel.ZIndex = 3
    IntervalLabel.Parent = SpeedSettingsRow

    local IntervalBox = Instance.new("TextBox")
    IntervalBox.Size = UDim2.new(0, 50, 0, 22)
    IntervalBox.Position = UDim2.new(0.5, 52, 0.5, -11)
    IntervalBox.BackgroundColor3 = Color3.fromRGB(30, 18, 8)
    IntervalBox.BorderSizePixel = 0
    IntervalBox.Text = tostring(speedInterval)
    IntervalBox.Font = Enum.Font.GothamBold
    IntervalBox.TextSize = 11
    IntervalBox.TextColor3 = Color3.fromRGB(240, 240, 240)
    IntervalBox.ClearTextOnFocus = false
    IntervalBox.ZIndex = 3
    IntervalBox.Parent = SpeedSettingsRow
    corner(5, IntervalBox)
    stroke(Color3.fromRGB(120, 72, 32), 1, 0.4, IntervalBox)

    track(StudsBox.FocusLost:Connect(function()
        local n = tonumber(StudsBox.Text)
        if n then speedStuds = math.clamp(n, 1, 500) end
        StudsBox.Text = tostring(speedStuds)
        saveData()
    end))

    track(IntervalBox.FocusLost:Connect(function()
        local n = tonumber(IntervalBox.Text)
        if n then speedInterval = math.clamp(n, 0.01, 5) end
        IntervalBox.Text = tostring(speedInterval)
        saveData()
    end))

    local speedElapsed = 0

    track(RunService.Heartbeat:Connect(function(dt)
        if not laggerActive then return end
        if not speedEnabled then return end
        speedElapsed += dt
        if speedElapsed < speedInterval then return end
        speedElapsed = 0
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local Root = Character and Character:FindFirstChild("HumanoidRootPart")
        if not Humanoid or not Root then return end
        local Direction = Humanoid.MoveDirection
        if Direction.Magnitude > 0 then
            pcall(function()
                Root.CFrame += Direction * speedStuds
            end)
        end
    end))

    task.spawn(function()
        while pingRunning do
            task.wait(1)
            if not pingRunning then break end
            local ok, ping = pcall(function()
                return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
            end)
            if ok and ping then
                PingLabel.Text = "Ping: " .. tostring(math.floor(ping)) .. "ms"
                CollapsedPing.Text = PingLabel.Text
            end
        end
    end)

    table.insert(cleanupFns, function() pingRunning = false end)

    local fpsCounter = 0
    local fpsTime = 0

    track(RunService.Heartbeat:Connect(function(dt)
        if laggerActive then
            local elapsed = math.floor(os.clock() - startTime)
            TimerLabel.Text = string.format("%02d:%02d", math.floor(elapsed / 60), elapsed % 60)
        else
            TimerLabel.Text = "00:00"
        end
        fpsCounter += 1
        fpsTime += dt
        if fpsTime >= 0.5 then
            FpsLabel.Text = "FPS: " .. tostring(math.floor(fpsCounter / fpsTime + 0.5))
            CollapsedFps.Text = FpsLabel.Text
            fpsCounter = 0
            fpsTime = 0
        end
    end))

    -- Drag del header
    track(HeaderFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if hitTestGui(input.Position, MinimizeBtn) then return end
            uiDragging = true
            uiDragStart = input.Position
            uiStartPos = Vector2.new(MainFrame.Position.X.Offset, MainFrame.Position.Y.Offset)
        end
    end))

    track(UserInputService.InputChanged:Connect(function(input)
        if uiDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - uiDragStart
            local vp = workspace.CurrentCamera.ViewportSize
            local newX = math.clamp(uiStartPos.X + delta.X, 0, vp.X - 310)
            local newY = math.clamp(uiStartPos.Y + delta.Y, 0, vp.Y - 410)
            MainFrame.Position = UDim2.new(0, newX, 0, newY)
        end
    end))

    track(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            uiDragging = false
        end
    end))

    -- Inicio
    task.defer(function()
        local vp = workspace.CurrentCamera.ViewportSize
        local w = 300 * guiSize
        local h = 400 * guiSize
        MainFrame.Position = UDim2.new(0, math.floor((vp.X - w) / 2), 0, math.floor((vp.Y - h) / 2 + 40))
    end)

    GuiScale.Scale = guiSize
    updateSizeLabel()

    local randomKeys = {
        "F", "G", "H", "J", "K", "L", "Z", "X", "V", "B", "N",
        "F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8",
        "RightShift", "RightControl", "RightAlt",
        "Insert", "Delete", "Home", "End", "PageUp", "PageDown",
    }

    if keybind then
        KeybindBtn.Text = keybind.Name
    else
        local pick = randomKeys[math.random(1, #randomKeys)]
        local key = Enum.KeyCode[pick]
        if key then
            keybind = key
            keybindInputType = "Keyboard"
            KeybindBtn.Text = key.Name
        end
    end

    if speedEnabled then speedVisualOn() else speedVisualOff() end
    CustomIntensityBox.Text = tostring(customIntensity)

    if toggleState then
        visualOn()
        startLagging()
    else
        visualOff()
    end
    applyStatusVisual()
    updateCollapsedPower()

    -- Cleanup compatible con versiones viejas
    _G.__MeowlVSCleanup = function()
        pingRunning = false
        stopLagging()
        for _, conn in ipairs(connections) do
            pcall(function() conn:Disconnect() end)
        end
        connections = {}
        if ScreenGui then pcall(function() ScreenGui:Destroy() end) end
    end

    table.insert(cleanupFns, _G.__MeowlVSCleanup)

end)

if not okB then
    warn("[MIX3] MeowlVS falló (el overlay sigue activo): " .. tostring(errB))
end

print("[MIX3] Listo | Overlay: " .. tostring(okA) .. " | Lagger: " .. tostring(okB))