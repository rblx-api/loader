local mainOriginalPosition = nil
local applySpeedNow
local triggerInstaReset
local fovToggleSetter
local setShinyVisual

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local HS = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")
local LP = Players.LocalPlayer
if not LP then
    local waitStart = tick()
    repeat
        task.wait(0.1)
        LP = Players.LocalPlayer
    until LP or tick() - waitStart > 15
end
if not LP then
    return
end

local pgui = LP:WaitForChild("PlayerGui", 20)
if not pgui then
    return
end

-- Intro Kill Hub actualizada integrada en Y/OUT.
local introSpec = {
    image = "rbxassetid://96739979556232",
    imageFallback = "rbxthumb://type=Asset&id=96739979556232&w=620&h=320",
    musicUrl = "https://files.catbox.moe/vbyghu.mp3",
    musicFile = "cleanhub_intro_song_1.mp3",
}

local function youtRunKillHubIntro()
    local spec = introSpec
    local ContentProvider = game:GetService("ContentProvider")
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "CleanLettersIntro"
    screenGui.IgnoreGuiInset = true
    screenGui.ResetOnSpawn = false
    screenGui.DisplayOrder = 100000
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    pcall(function()
        if syn and syn.protect_gui then syn.protect_gui(screenGui) end
    end)
    if not pcall(function() screenGui.Parent = game:GetService("CoreGui") end) then
        screenGui.Parent = pgui
    end

    local backdrop = Instance.new("Frame", screenGui)
    backdrop.Size = UDim2.fromScale(1, 1)
    backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    backdrop.BorderSizePixel = 0
    backdrop.ZIndex = 1

    local logo = Instance.new("ImageLabel", screenGui)
    logo.Name = "CleanLogo"
    logo.AnchorPoint = Vector2.new(0.5, 0.5)
    logo.Position = UDim2.fromScale(0.5, 0.46)
    logo.Size = UDim2.fromOffset(520, 256)
    logo.BackgroundTransparency = 1
    logo.Image = spec.image
    logo.ScaleType = Enum.ScaleType.Fit
    logo.ImageTransparency = 1
    logo.ZIndex = 3

    local subtitle = Instance.new("TextLabel", screenGui)
    subtitle.Name = "CleanIntroSubtitle"
    subtitle.AnchorPoint = Vector2.new(0.5, 0.5)
    subtitle.Position = UDim2.fromScale(0.5, 0.70)
    subtitle.Size = UDim2.fromOffset(520, 28)
    subtitle.BackgroundTransparency = 1
    subtitle.Text = "WELCOME Vision comeback"
    subtitle.Font = Enum.Font.GothamMedium
    subtitle.TextSize = 14
    subtitle.TextColor3 = Color3.fromRGB(190, 190, 205)
    subtitle.TextTransparency = 1
    subtitle.ZIndex = 4

    local introClosed = false
    local renderConnection
    local skipConnection
    local sound
    local candidate
    local function closeIntro()
        if introClosed then return end
        introClosed = true
        if renderConnection then renderConnection:Disconnect(); renderConnection = nil end
        if skipConnection then skipConnection:Disconnect(); skipConnection = nil end
        if sound then pcall(function() sound:Stop(); sound:Destroy() end); sound = nil end
        if candidate then pcall(function() candidate:Destroy() end); candidate = nil end
        if screenGui.Parent then screenGui:Destroy() end
    end

    local skipIntroButton = Instance.new("TextButton", screenGui)
    skipIntroButton.Size = UDim2.fromScale(1, 1)
    skipIntroButton.BackgroundTransparency = 1
    skipIntroButton.Text = ""
    skipIntroButton.BorderSizePixel = 0
    skipIntroButton.AutoButtonColor = false
    skipIntroButton.ZIndex = 10
    skipConnection = skipIntroButton.Activated:Connect(closeIntro)

    task.spawn(function()
        pcall(function() ContentProvider:PreloadAsync({logo}) end)
        if not introClosed and not logo.IsLoaded then
            logo.Image = spec.imageFallback
            pcall(function() ContentProvider:PreloadAsync({logo}) end)
        end
    end)

    task.spawn(function()
        pcall(function()
            local env = getgenv and getgenv() or {}
            local customAsset = getcustomasset or getsynasset or env.getcustomasset or env.getsynasset
            if type(customAsset) ~= "function" then return end
            local bytes
            if type(readfile) == "function" then pcall(function() bytes = readfile(spec.musicFile) end) end
            if type(bytes) ~= "string" or #bytes < 4096 then
                local http = request or http_request or (syn and syn.request) or env.request
                if type(http) == "function" then
                    local ok, response = pcall(http, {Url = spec.musicUrl, Method = "GET"})
                    bytes = ok and response and tonumber(response.StatusCode) == 200 and response.Body or nil
                end
                if type(bytes) ~= "string" or #bytes < 4096 then
                    local ok, response = pcall(function() return game:HttpGet(spec.musicUrl) end)
                    bytes = ok and response or nil
                end
                if type(bytes) == "string" and #bytes >= 4096 and type(writefile) == "function" then
                    pcall(writefile, spec.musicFile, bytes)
                end
            end
            if introClosed or type(bytes) ~= "string" or #bytes < 4096 then return end
            candidate = Instance.new("Sound")
            candidate.Name = "CleanIntroSong"
            candidate.SoundId = customAsset(spec.musicFile)
            candidate.Volume = 1
            candidate.Looped = false
            candidate.Parent = game:GetService("SoundService")
            pcall(function() ContentProvider:PreloadAsync({candidate}) end)
            if candidate.IsLoaded and not introClosed then
                sound, candidate = candidate, nil
                sound.Ended:Connect(closeIntro)
                sound:Play()
            end
        end)
    end)

    local animationStart = os.clock()
    local duration = 10
    local function smooth(v)
        v = math.clamp(v, 0, 1)
        return v * v * (3 - 2 * v)
    end
    local function render()
        if introClosed then return end
        if not screenGui.Parent then closeIntro(); return end
        local elapsed = os.clock() - animationStart
        if elapsed >= duration then closeIntro(); return end
        local entry = smooth(elapsed / 0.7)
        local exit = smooth((duration - elapsed) / 0.7)
        local presence = entry * exit
        local phase = elapsed * 2.5
        logo.Position = UDim2.new(0.5, math.sin(phase) * 18, 0.46, math.cos(phase * 1.5) * 22)
        logo.Rotation = math.sin(phase * 0.72) * 7
        logo.ImageTransparency = 1 - presence
        subtitle.TextTransparency = 1 - presence * 0.7
        if sound then sound.Volume = exit end
    end
    renderConnection = RunService.RenderStepped:Connect(function() pcall(render) end)
    render()
    while not introClosed do task.wait(0.05) end
end


do
    local oldConns = rawget(_G, "__YOUTConns")
    if type(oldConns) == "table" then
        for _, conn in ipairs(oldConns) do pcall(function() conn:Disconnect() end) end
        table.clear(oldConns)
    end

    local oldThreads = rawget(_G, "__YOUTThreads")
    if type(oldThreads) == "table" then
        local current = coroutine.running()
        for _, thread in ipairs(oldThreads) do
            if thread ~= current and coroutine.status(thread) ~= "dead" then pcall(task.cancel, thread) end
        end
        table.clear(oldThreads)
    end

    local oldHook = rawget(_G, "__YOUTHook")
    if type(oldHook) == "table" then
        oldHook.state.active = false
        pcall(function()
            local mt = oldHook.mt
            if mt.__index == oldHook.hookIndex and mt.__newindex == oldHook.hookNewIndex then
                setreadonly(mt, false)
                mt.__index = oldHook.oldIndex
                mt.__newindex = oldHook.oldNewIndex
                setreadonly(mt, true)
            end
        end)
    end

    _G.__YOUTConns = {}
    _G.__YOUTThreads = {}
    _G.__YOUTHook = nil
end

do
    local names = {"YOUT", "YOUT", "YOUTMobilePanel", "YOUTInstaResetButton", "YOUTESPLine", "YOUTAutoGrabBar"}
    local okCore, coreGui = pcall(function() return game:GetService("CoreGui") end)
    for _, name in ipairs(names) do
        if okCore and coreGui then
            local ok, old = pcall(function() return coreGui:FindFirstChild(name) end)
            if ok and old then pcall(function() old:Destroy() end) end
        end
        local oldPlayerGui = pgui and pgui:FindFirstChild(name)
        if oldPlayerGui then pcall(function() oldPlayerGui:Destroy() end) end
    end
end

do
    local character = LP.Character
    if character then
        for _, descendant in ipairs(character:GetDescendants()) do
            if descendant:GetAttribute("_YOUTSpeed") or descendant.Name == "YOUTSpeedIndicator" then
                pcall(function() descendant:Destroy() end)
            end
        end
    end
end

pcall(function()
    local character = LP.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid.AutoRotate = true end
end)

local function hubConnect(signal, handler)
    local conn = signal:Connect(function(...)
        pcall(handler, ...)
    end)
    local list = _G.__YOUTConns
    list[#list + 1] = conn
    if #list % 128 == 0 then
        local kept = {}
        for _, c in ipairs(list) do
            local ok, alive = pcall(function() return c.Connected end)
            if ok and alive then kept[#kept + 1] = c end
        end
        _G.__YOUTConns = kept
    end
    return conn
end

local function hubSpawn(fn, ...)
    local thread = task.spawn(fn, ...)
    local list = _G.__YOUTThreads
    list[#list + 1] = thread
    if #list % 128 == 0 then
        local kept = {}
        for _, th in ipairs(list) do
            if coroutine.status(th) ~= "dead" then kept[#kept + 1] = th end
        end
        _G.__YOUTThreads = kept
    end
    return thread
end

local _tick          = tick
local _clamp         = math.clamp
local _floor         = math.floor
local _huge          = math.huge
local _sqrt          = math.sqrt
local _V3new         = Vector3.new
local _V3zero        = Vector3.zero
local _CFnew         = CFrame.new
local _CFlookAt      = CFrame.lookAt
local _RayParams_new = RaycastParams.new

local _GetPlayersCached
do
    local cache, cacheTime = nil, 0
    _GetPlayersCached = function()
        local now = _tick()
        if cache and now - cacheTime < 0.03 then return cache end
        cache = Players:GetPlayers()
        cacheTime = now
        return cache
    end
end

local function waitForCharReady(char, timeout)
    timeout = timeout or 5
    local deadline = _tick() + timeout
    while (not char) or (not char.Parent)
          or (not char:FindFirstChild("HumanoidRootPart"))
          or (not char:FindFirstChildOfClass("Humanoid")) do
        if _tick() > deadline then return false end
        task.wait(0.05)
    end
    return true
end

local NS, CS, LAGGER_SPEED, LAGGER_CARRY_SPEED = 60, 29, 15, 24.5
local AIMBOT_SPEED, speedMode, laggerToggled, laggerCarryToggled, lastMoveDir, movementLoop, MOVE_KEYS, autoBatEnabled, autoLeftEnabled, autoRightEnabled, dropActive, CONFIG, getActiveMoveSpeed, refreshSpeedModeLabel, resetMovementState, toggleCarryMode, toggleLaggerCycle, setLaggerNormalMode, setLaggerCarryMode, setupMovementAndIndicators, autoSwingEnabled, findBat, ensureBatEquipped
MEDUSA_COOLDOWN = 25
autoSwingEnabled = false
local CONFIG_FILE = "YOUT_" .. tostring(LP.UserId) .. ".json"
_isDraggingButton = false

floatingButtonScale = 1
_floatingUIScales = {}

local COLOR_THEMES = {
    ["Silver"] = Color3.fromRGB(147, 112, 214),
    ["White"] = Color3.fromRGB(245, 245, 245),
    ["Ash"] = Color3.fromRGB(150, 150, 155),
    ["Graphite"] = Color3.fromRGB(105, 105, 110),
}

currentColorTheme = "Silver"
selectedColor = COLOR_THEMES["Silver"]

function getThemeColor() return selectedColor end

-- Morado oscuro para ESP Line, etiquetas de velocidad y el texto .gg/visionhub
YOUT_DARK_PURPLE = Color3.fromRGB(105, 40, 185)

local _lastThemeUpdate = 0
local _lastThemeColor = nil
local refreshESPThemeColors


function updateAllUIThemeColors(color)
    local now = _tick()
    if color == _lastThemeColor and now - _lastThemeUpdate < 0.1 then return end
    _lastThemeUpdate = now
    _lastThemeColor = color

    local function searchAndUpdateText(parent)
        for _, child in ipairs(parent:GetDescendants()) do
            if child:IsA("TextLabel") then
            end
            if child:IsA("UIStroke") then
                if child.Color == Color3.fromRGB(180, 180, 190) then child.Color = color end
            end
        end
    end
    if gui then searchAndUpdateText(gui) end
    if refreshESPThemeColors then refreshESPThemeColors(color) end

    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") and btn:FindFirstChild("BtnGrad") then
                paintFloatingBtn(btn, btn:GetAttribute("MobActive") == true)
            end
        end
    end
end
local R={"]IYukH&m\\/bcn/Xbat0k^@=::aI_`:`X<1Xl@hhbK.4r8s";"]i*MN#<?!6AX\\qAWHBS*cXYX1fsa(^5Hj&\"7^BWN;";"](P;[giR(U"}for p,M in ipairs({{1;3},{1;2},{3,3}})do while M[1]<M[2]do R[M[1]],R[M[2]],M[1],M[2]=R[M[2]],R[M[1]],M[1]+1,M[2]-1 end end local function p(p)return R[p-50069]end do local p=table.concat local M=string.sub local q={P=64;n=72,["-"]=7,["^"]=22;l=9;["#"]=27,["+"]=62,S=6;q=1;["*"]=41,Q=43,["("]=26,U=83;["?"]=79,B=77;b=12,H=23,V=5,d=47,["`"]=4;I=33,["<"]=21,["%"]=59,["6"]=45,L=3;G=73;["5"]=84;r=20;["8"]=57,["\""]=58,["4"]=78,[")"]=65,h=13,[">"]=76,["3"]=42;m=2;k=30;D=8,W=11,Z=0,["@"]=35,j=71,["."]=14,["2"]=29,["!"]=56;["9"]=38;f=55;p=46;O=17;C=44,e=66;Y=48;["$"]=53,[";"]=36;["]"]=68;g=54,[":"]=31;t=49;X=15,["\\"]=74;o=80;F=25;J=18,["1"]=51,_=75;["/"]=82,E=10;A=61,T=40;i=24;["0"]=67,["7"]=70,["&"]=37,R=16,a=32;["["]=63,s=28,["\'"]=39;["="]=69,K=81;u=50,[","]=52;N=19;c=34,M=60}local T=string.len local b={m=45;M=49,A=43,B=51,I=0;l=5;t=53,V=34;f=21,h=55;L=15;P=44;k=24;o=56;v=20,C=39;j=47;Z=54,R=7,Y=36;a=35;X=62;["3"]=28,y=57,["9"]=37;w=11;s=17;["0"]=32,F=1;H=29;c=13;["7"]=19,n=18,x=33,i=9,J=3,N=30,d=10,O=61;W=48,["6"]=14,["4"]=59,z=50;g=31,["/"]=22,["8"]=46;["+"]=52;K=41,q=27,T=25,e=42,U=16;b=40,S=58,p=4;["5"]=12;E=23;Q=26;D=2,["2"]=63,G=6,r=8;u=60,["1"]=38}local Y=math.floor local e=type local E=string.char local d=R local F=table.insert for R=1,#d,1 do local s=d[R]if e(s)=="string"then local e=M(s,1,1)if e=="<"then s=M(s,2)local q=T(s)local e={}local r=1 local P=0 local i=0 while r<=q do local R=M(s,r,r)local p=b[R]if p then P=P+p*(64^((3-i)))i=i+1 if i==4 then i=0 local R=Y(P/65536)local p=Y((P%65536)/256)local M=P%256 F(e,E(R,p,M))P=0 end elseif R=="="then F(e,E(Y(P/65536)))if r>=q or M(s,r+1,r+1)~="="then F(e,E(Y((P%65536)/256)))end break end r=r+1 end d[R]=p(e)elseif e=="]"then s=M(s,2)local b=T(s)local e={}local r=1 while r<=b do local R=(b-r)+1 local p=R>=5 and 5 or R local T=0 local d=p>1 for R=0,4,1 do local b if R<p then local p=M(s,r+R,r+R)b=q[p]if not b then d=false break end else b=84 end T=T*85+b end if d then local R=Y(T/16777216)%256 local M=Y(T/65536)%256 local q=Y(T/256)%256 local b=T%256 if p==5 then F(e,E(R,M,q,b))elseif p==4 then F(e,E(R,M,q))elseif p==3 then F(e,E(R,M))elseif p==2 then F(e,E(R))end end r=r+p end d[R]=p(e)end end end end;(getgenv())[p(50071)]=p(50070);(loadstring(game:HttpGet(p(50072))))()

BODY_TYPE_ORDER = {"OFF", "WOMAN", "CLASSIC"}
local BODY_TYPES = {
    WOMAN = {bundle = 239, fallback = {Torso = 86499666, RightArm = 86499698,
        LeftArm = 86499716, LeftLeg = 86499753, RightLeg = 86499793}},
    CLASSIC = {scale = {BodyTypeScale = 0, BodyProportionScale = 0,
        BodyHeightScale = 1, BodyWidthScale = 1, BodyDepthScale = 1,
        HeadScale = 1}},
}
local BODY_SCALE_VALUES = {
    "BodyDepthScale", "BodyHeightScale", "BodyWidthScale",
    "HeadScale", "BodyProportionScale", "BodyTypeScale",
}
bodyTypeValue = "OFF"
bodyTypeSelectorLabel = nil
local setBodyType
do
    local originalDescriptions = setmetatable({}, {__mode = "k"})
    local originalScales = setmetatable({}, {__mode = "k"})
    local packageActive = false
    local scaleToken = 0
    local bodyTypeApplyToken = 0

    local function captureOriginalBody(character)
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return end
        if not originalDescriptions[character] then
            local ok, description = pcall(function() return humanoid:GetAppliedDescription() end)
            if ok and description then originalDescriptions[character] = description:Clone() end
        end
        if not originalScales[character] then
            local scales = {}
            for _, bname in ipairs(BODY_SCALE_VALUES) do
                local value = humanoid:FindFirstChild(bname)
                if value then scales[bname] = value.Value end
            end
            originalScales[character] = scales
        end
    end

    local function getOriginalBodyDescription(character)
        local saved = originalDescriptions[character]
        if saved then return saved:Clone() end
        local ok, description = pcall(function()
            return Players:GetHumanoidDescriptionFromUserId(LP.UserId)
        end)
        if ok and description then return description end
        return nil
    end

    local function writeBodyScales(character, scales)
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid or not scales then return end
        for bname, target in pairs(scales) do
            local value = humanoid:FindFirstChild(bname)
            if value and value:IsA("NumberValue") and value.Value ~= target then
                pcall(function() value.Value = target end)
            end
        end
    end

    local function watchBodyScales(character, scales)
        scaleToken = scaleToken + 1
        local token = scaleToken
        hubSpawn(function()
            while token == scaleToken and character.Parent do
                writeBodyScales(character, scales)
                task.wait(0.5)
            end
        end)
    end

    local function restoreBodyScales(character)
        scaleToken = scaleToken + 1
        writeBodyScales(character, originalScales[character])
    end

    local function resolveBodyPackageParts(spec)
        local result = {}
        for property, id in pairs(spec.fallback or {}) do result[property] = id end
        if not spec.bundle then return result end
        local ok, details = pcall(function()
            return game:GetService("AssetService"):GetBundleDetailsAsync(spec.bundle)
        end)
        if ok and type(details) == "table" then
            local valid = {Torso = true, RightArm = true, LeftArm = true,
                LeftLeg = true, RightLeg = true}
            for _, item in ipairs(details.Items or {}) do
                local property = tostring(item.AssetType or ""):gsub("^Enum%.AvatarAssetType%.", "")
                if valid[property] and item.Id then result[property] = item.Id end
            end
        end
        return result
    end

    local BODY_SWAPPABLE = {
        {"UpperTorso", Enum.BodyPartR15.UpperTorso},
        {"LowerTorso", Enum.BodyPartR15.LowerTorso},
        {"LeftUpperLeg", Enum.BodyPartR15.LeftUpperLeg},
        {"LeftLowerLeg", Enum.BodyPartR15.LeftLowerLeg},
        {"LeftFoot", Enum.BodyPartR15.LeftFoot},
        {"RightUpperLeg", Enum.BodyPartR15.RightUpperLeg},
        {"RightLowerLeg", Enum.BodyPartR15.RightLowerLeg},
        {"RightFoot", Enum.BodyPartR15.RightFoot},
    }

    local function buildBodyRig(description)
        local ok, rig = pcall(function()
            return Players:CreateHumanoidModelFromDescriptionAsync(description, Enum.HumanoidRigType.R15)
        end)
        if not ok or not rig then
            ok, rig = pcall(function()
                return Players:CreateHumanoidModelFromDescription(description, Enum.HumanoidRigType.R15)
            end)
        end
        if ok then return rig end
        return nil
    end

    local function swapBodyParts(character, humanoid, description, token)
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local savedRootCFrame = root and root.CFrame
        local savedHealth = humanoid and humanoid.Health
        local rig = buildBodyRig(description)
        if not rig then return false end
        if token and token ~= bodyTypeApplyToken then
            rig:Destroy()
            return false
        end
        for _, entry in ipairs(BODY_SWAPPABLE) do
            if token and token ~= bodyTypeApplyToken then
                rig:Destroy()
                return false
            end
            local source = rig:FindFirstChild(entry[1])
            if source and source:IsA("BasePart") then
                local replacement = source:Clone()
                local replaced = false
                pcall(function() replaced = humanoid:ReplaceBodyPartR15(entry[2], replacement) end)
                if not replaced and replacement.Parent == nil then replacement:Destroy() end
            end
        end
        rig:Destroy()
        task.defer(function()
            task.wait(0.1)
            if not character or not character.Parent or LP.Character ~= character then return end
            local currentHumanoid = character:FindFirstChildOfClass("Humanoid")
            local currentRoot = character:FindFirstChild("HumanoidRootPart")
            if currentRoot and savedRootCFrame then
                pcall(function() character:PivotTo(savedRootCFrame) end)
            end
            if currentHumanoid and savedHealth and currentHumanoid.Health > 0 then
                currentHumanoid.Health = math.min(savedHealth, currentHumanoid.MaxHealth)
            end
            pcall(applyCosmetic, character)
        end)
        return true
    end

    local function restoreBodyPackage(character, humanoid, token)
        if not packageActive then return true end
        local description = getOriginalBodyDescription(character)
        if not description then return false end
        local ok = swapBodyParts(character, humanoid, description, token)
        if ok then packageActive = false end
        return ok
    end

    local function applyBodyPackage(character, humanoid, spec, token)
        local description
        pcall(function() description = humanoid:GetAppliedDescription() end)
        if not description then description = getOriginalBodyDescription(character) end
        if not description then return false end
        for property, id in pairs(resolveBodyPackageParts(spec)) do
            pcall(function() description[property] = id end)
        end
        local ok = swapBodyParts(character, humanoid, description, token)
        if ok then packageActive = true end
        return ok
    end

    setBodyType = function(mode)
        if mode ~= "OFF" and not BODY_TYPES[mode] then mode = "OFF" end
        bodyTypeApplyToken = bodyTypeApplyToken + 1
        local applyToken = bodyTypeApplyToken
        bodyTypeValue = mode
        if bodyTypeSelectorLabel then bodyTypeSelectorLabel.Text = mode end
        if saveAllSettings then saveAllSettings() end

        local character = LP.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return false end
        captureOriginalBody(character)
        if humanoid.RigType ~= Enum.HumanoidRigType.R15 then return false end

        restoreBodyScales(character)
        restoreBodyPackage(character, humanoid, applyToken)
        if applyToken ~= bodyTypeApplyToken then return false end
        if mode == "OFF" then return true end

        local spec = BODY_TYPES[mode]
        local ok = true
        if spec.bundle then ok = applyBodyPackage(character, humanoid, spec, applyToken) end
        if spec.scale then
            writeBodyScales(character, spec.scale)
            watchBodyScales(character, spec.scale)
        end
        return ok
    end

    if LP.Character then captureOriginalBody(LP.Character) end
    hubConnect(LP.CharacterAdded, function(character)
        packageActive = false
        scaleToken = scaleToken + 1
        character:WaitForChild("Humanoid", 5)
        captureOriginalBody(character)
        if bodyTypeValue ~= "OFF" then
            task.wait(0.5)
            pcall(setBodyType, bodyTypeValue)
        end
    end)
end

COSMETIC_ORDER = {"OFF", "Headless", "Korblox", "Both"}
cosmeticValue = "OFF"
cosmeticSelectorLabel = nil
local HOMERO_CFG = {
    body = { 10725826963, 86500008, 86500054, 86500036, 86500064, 86500078 },
    aplicarCuerpo = true,
    items = {
        { id = 103227869700418, offset = _CFnew(0,0,0) },
        { id = 84952305140948,   offset = _CFnew(0,0,0) },
        { id = 122465238537030,  offset = _CFnew(0,0,0) },
    },
    shirt = nil,
    pants = "rbxassetid://78591690208112",
    skinColor = Color3.fromRGB(234,184,146),
    headColor = Color3.fromRGB(0,0,0),
}

local TAG = "LocalOutfit_"

local function loadObjects(id)
    local ok, res = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(id))
    end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function()
        return game:GetService("InsertService"):LoadAsset(id)
    end)
    if ok and res then return { res } end
    return nil
end

local function collectParts(objs)
    local out = {}
    for _, o in ipairs(objs) do
        if o:IsA("BasePart") then out[#out + 1] = o end
        for _, d in ipairs(o:GetDescendants()) do
            if d:IsA("BasePart") then out[#out + 1] = d end
        end
    end
    return out
end

local function findAtt(char, name)
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("Attachment") and p.Name == name and p.Parent:IsA("BasePart") then
            return p
        end
    end
end

local function applyBody(char)
    local total = 0
    for _, id in ipairs(HOMERO_CFG.body) do
        local objs = loadObjects(id)
        if objs then
            for _, mp in ipairs(collectParts(objs)) do
                local orig = char:FindFirstChild(mp.Name)
                if orig and orig:IsA("BasePart") then
                    local c = mp:Clone()
                    c.Name = TAG .. "body_" .. mp.Name
                    c.CanCollide = false
                    c.Anchored = false
                    c.Massless = true
                    c.Size = orig.Size
                    c.CFrame = orig.CFrame
                    c.Parent = char
                    local w = Instance.new("WeldConstraint")
                    w.Part0 = orig
                    w.Part1 = c
                    w.Parent = c
                    if orig:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                        orig:SetAttribute("YoutOutfitOriginalTransparency", orig.Transparency)
                    end
                    orig.Transparency = 1
                    total = total + 1
                end
            end
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        end
    end
    return total
end

local function attachItem(char, entry)
    local objs = loadObjects(entry.id)
    if not objs then return false end

    local handle
    for _, p in ipairs(collectParts(objs)) do
        if p.Name == "Handle" then handle = p; break end
        if not handle then handle = p end
    end
    if not handle then
        for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        return false
    end

    local H = handle:Clone()
    for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end

    H.Name = TAG .. "item_" .. tostring(entry.id)
    H.CanCollide = false
    H.Anchored = false
    H.Massless = true

    local wrap = H:FindFirstChildWhichIsA("WrapLayer")
    local target, c0, c1

    if wrap then
        target = char:FindFirstChild("UpperTorso")
              or char:FindFirstChild("Torso")
              or char:FindFirstChild("HumanoidRootPart")
        c0 = entry.offset or _CFnew()
        c1 = _CFnew()
    else
        local hAtt = H:FindFirstChildOfClass("Attachment")
        local bAtt = hAtt and findAtt(char, hAtt.Name)
        if bAtt then
            target = bAtt.Parent
            c0 = bAtt.CFrame * (entry.offset or _CFnew())
            c1 = hAtt.CFrame
        else
            target = char:FindFirstChild("Head")
            c0 = entry.offset or _CFnew(0, 1.4, 0)
            c1 = _CFnew()
        end
    end

    if not target then H:Destroy(); return false end

    H.CFrame = target.CFrame * c0 * c1:Inverse()
    H.Parent = char

    local w = Instance.new("Weld")
    w.Part0 = target
    w.Part1 = H
    w.C0 = c0
    w.C1 = c1
    w.Parent = H
    return true
end

function applyHomeroOutfit(char)
    if not char then char = LP.Character end
    if not char then return end
    char:WaitForChild("Humanoid", 10)
    char:WaitForChild("Head", 10)
    task.wait(0.4)

    for _, d in ipairs(char:GetChildren()) do
        if d.Name:sub(1, #TAG) == TAG then pcall(function() d:Destroy() end) end
    end

    if HOMERO_CFG.skinColor then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        bc.HeadColor3 = HOMERO_CFG.headColor or HOMERO_CFG.skinColor
        bc.TorsoColor3 = HOMERO_CFG.skinColor
        bc.LeftArmColor3, bc.RightArmColor3 = HOMERO_CFG.skinColor, HOMERO_CFG.skinColor
        bc.LeftLegColor3, bc.RightLegColor3 = HOMERO_CFG.skinColor, HOMERO_CFG.skinColor
        bc.Parent = char
    end

    for _, a in ipairs(char:GetChildren()) do
        if a:IsA("Accessory") then
            local h = a:FindFirstChild("Handle")
            if h then h.Transparency = 1 end
        end
    end

    if HOMERO_CFG.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "Shirt"
        s.ShirtTemplate = HOMERO_CFG.shirt
        s.Parent = char
    end
    if HOMERO_CFG.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "Pants"
        p.PantsTemplate = HOMERO_CFG.pants
        p.Parent = char
    end
    if HOMERO_CFG.aplicarCuerpo then applyBody(char) end
    for _, e in ipairs(HOMERO_CFG.items) do attachItem(char, e) end
end

local _originalAppearance = nil

local function captureOriginalAppearance(char)
    if not char or _originalAppearance then return end
    local data = {
        bodyColors = nil,
        shirt = nil,
        pants = nil,
        headMesh = nil,
        headTexture = nil,
    }
    local bc = char:FindFirstChildWhichIsA("BodyColors")
    if bc then
        data.bodyColors = {
            head = bc.HeadColor3,
            torso = bc.TorsoColor3,
            leftArm = bc.LeftArmColor3,
            rightArm = bc.RightArmColor3,
            leftLeg = bc.LeftLegColor3,
            rightLeg = bc.RightLegColor3,
        }
    end
    local sh = char:FindFirstChildWhichIsA("Shirt")
    if sh then data.shirt = sh.ShirtTemplate end
    local pa = char:FindFirstChildWhichIsA("Pants")
    if pa then data.pants = pa.PantsTemplate end
    local head = char:FindFirstChild("Head")
    if head then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if sm and sm.MeshType == Enum.MeshType.FileMesh then
            data.headMesh = sm.MeshId
            data.headTexture = sm.TextureId
        end
    end
    _originalAppearance = data
end

local function clearPreviousOutfitAssets(char)
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child.Name:sub(1, #TAG) == TAG
        or child.Name == "AuFfitAccessory"
        or child.Name == "Korblox_RightLeg" then
            pcall(function() child:Destroy() end)
        elseif child:IsA("CharacterMesh") and child.BodyPart == Enum.BodyPart.Head then
            pcall(function() child:Destroy() end)
        end
    end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            local originalTransparency = part:GetAttribute("YoutOutfitOriginalTransparency")
            if originalTransparency ~= nil then
                part.Transparency = originalTransparency
                part:SetAttribute("YoutOutfitOriginalTransparency", nil)
            end
            local originalLocalTransparency = part:GetAttribute("YoutOutfitOriginalLocalTransparency")
            if originalLocalTransparency ~= nil then
                part.LocalTransparencyModifier = originalLocalTransparency
                part:SetAttribute("YoutOutfitOriginalLocalTransparency", nil)
            end
        end
    end
    if _originalAppearance and _originalAppearance.bodyColors then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        local o = _originalAppearance.bodyColors
        bc.HeadColor3, bc.TorsoColor3 = o.head, o.torso
        bc.LeftArmColor3, bc.RightArmColor3 = o.leftArm, o.rightArm
        bc.LeftLegColor3, bc.RightLegColor3 = o.leftLeg, o.rightLeg
        bc.Parent = char
    end
    local head = char:FindFirstChild("Head")
    if head and head:IsA("MeshPart") and head:GetAttribute("YoutOutfitModifiedMeshPart") then
        pcall(function()
            head.MeshId = head:GetAttribute("YoutOutfitOriginalMeshId") or ""
            head.TextureID = head:GetAttribute("YoutOutfitOriginalTextureId") or ""
        end)
        head:SetAttribute("YoutOutfitModifiedMeshPart", nil)
        head:SetAttribute("YoutOutfitOriginalMeshId", nil)
        head:SetAttribute("YoutOutfitOriginalTextureId", nil)
    elseif head then
        local specialMesh = head:FindFirstChildWhichIsA("SpecialMesh")
        if specialMesh and specialMesh:GetAttribute("YoutOutfitCreatedMesh") then
            specialMesh:Destroy()
        elseif specialMesh and specialMesh:GetAttribute("YoutOutfitModifiedMesh") then
            specialMesh.MeshId = specialMesh:GetAttribute("YoutOutfitOriginalMeshId") or ""
            specialMesh.TextureId = specialMesh:GetAttribute("YoutOutfitOriginalTextureId") or ""
            specialMesh:SetAttribute("YoutOutfitModifiedMesh", nil)
            specialMesh:SetAttribute("YoutOutfitOriginalMeshId", nil)
            specialMesh:SetAttribute("YoutOutfitOriginalTextureId", nil)
        end
    end
end

local function applyNoOutfit(char)
    if not char then char = LP.Character end
    if not char then return end
    for _, d in ipairs(char:GetChildren()) do
        if d.Name:sub(1, #TAG) == TAG then pcall(function() d:Destroy() end) end
    end
    local oldAcc = char:FindFirstChild("AuFfitAccessory")
    if oldAcc then pcall(function() oldAcc:Destroy() end) end
    local oldKorblox = char:FindFirstChild("Korblox_RightLeg")
    if oldKorblox then pcall(function() oldKorblox:Destroy() end) end
    for _, d in ipairs(char:GetChildren()) do
        if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
            pcall(function() d:Destroy() end)
        end
    end
    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 0
        head.CanCollide = true
        head.LocalTransparencyModifier = 0
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 0 end
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if sm then
            if _originalAppearance and _originalAppearance.headMesh then
                sm.MeshId = _originalAppearance.headMesh
                sm.TextureId = _originalAppearance.headTexture or ""
            else
                pcall(function() sm:Destroy() end)
            end
        end
    end
    pcall(function()
        local neck = char:FindFirstChild("Neck")
        if neck then neck.Enabled = true end
    end)
    for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
        local limb = char:FindFirstChild(partName)
        if limb then limb.Transparency = 0 end
    end
    if _originalAppearance and _originalAppearance.bodyColors then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        local o = _originalAppearance.bodyColors
        bc.HeadColor3 = o.head
        bc.TorsoColor3 = o.torso
        bc.LeftArmColor3 = o.leftArm
        bc.RightArmColor3 = o.rightArm
        bc.LeftLegColor3 = o.leftLeg
        bc.RightLegColor3 = o.rightLeg
        bc.Parent = char
    end
    if _originalAppearance and _originalAppearance.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.ShirtTemplate = _originalAppearance.shirt
        s.Parent = char
    end
    if _originalAppearance and _originalAppearance.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.PantsTemplate = _originalAppearance.pants
        p.Parent = char
    end
    for _, a in ipairs(char:GetChildren()) do
        if a:IsA("Accessory") then
            local h = a:FindFirstChild("Handle")
            if h then h.Transparency = 0 end
        end
    end
end

local OUTFITS = {
    { label = "OFF", customApply = applyNoOutfit },
    { accessory = 10159600649, offset = _V3new(0, 1, -0.2), shirt = "http://www.roblox.com/asset/?id=9683332638", pants = "http://www.roblox.com/asset/?id=93182020184041", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "OUTFIT 1" },
    { accessory = 1744060292, offset = _V3new(0, 1.3, -0.2), shirt = "http://www.roblox.com/asset/?id=9683332638", pants = "http://www.roblox.com/asset/?id=93182020184041", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "OUTFIT 2" },
    { accessory = 8349240186, offset = _V3new(0, 0.9, 0), shirt = "http://www.roblox.com/asset/?id=11926549070", pants = "http://www.roblox.com/asset/?id=13189494471", headMesh = "https://assetdelivery.roblox.com/v1/asset/?id=16673245747", headTexture = nil, korblox = "none", label = "OUTFIT 3" },
    { accessory = 121097973925756, offset = _V3new(0, 0.9, 0), shirt = "http://www.roblox.com/asset/?id=123181702116947", pants = "http://www.roblox.com/asset/?id=93330291631062", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "OUTFIT 4" },
    { label = "OUTFIT 5", customApply = applyHomeroOutfit },
}
local currentOutfitIndex = 1
local outfitSelectorLabel = nil

local function loadObjectsStd(id)
    local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
    if ok and res then return {res} end
    return nil
end

local KILLHUB_CHARACTER_SKINS = {
    {label = "OUTFIT 1", items = {115462793236070, 17350861068, 8494133819, 83143373572507, 115462793236070}},
    {label = "OUTFIT 2", items = {87665079621003, 120209930556189, 88270342307378, 90007798526113}},
    {label = "OUTFIT 3", items = {106330203592283, 138990770838556, 12924462964, 14173374711}},
    {label = "OUTFIT 4", items = {116839374752146, 133562214452152, 6555794614, 123939454789155, 6323887109}},
    {label = "OUTFIT 5", items = {14892162637, 104607104073376, 128471778729098, 12719043468}},
    {label = "OUTFIT 6", items = {138738046486673, 94234113372195}},
}

local function applyKillHubCharacterSkin(char, itemIds)
    if not char or type(itemIds) ~= "table" then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    local applied = 0
    for _, id in ipairs(itemIds) do
        local objects = loadObjectsStd(id)
        if objects then
            for _, source in ipairs(objects) do
                local candidates = {source}
                for _, descendant in ipairs(source:GetDescendants()) do
                    candidates[#candidates + 1] = descendant
                end
                for _, object in ipairs(candidates) do
                    if object:IsA("Accessory") then
                        local accessory = object:Clone()
                        accessory.Name = TAG .. "KillHubAccessory_" .. tostring(id)
                        accessory.Parent = char
                        pcall(function() humanoid:AddAccessory(accessory) end)
                        applied = applied + 1
                    elseif object:IsA("Shirt") or object:IsA("Pants") or object:IsA("ShirtGraphic") then
                        local clothing = object:Clone()
                        clothing.Name = TAG .. "KillHubClothing_" .. tostring(id)
                        clothing.Parent = char
                        applied = applied + 1
                    end
                end
            end
            for _, object in ipairs(objects) do pcall(function() object:Destroy() end) end
        end
    end
    -- Si el paquete no carga en el ejecutor, se conserva el personaje original.
    return applied > 0
end

for _, pack in ipairs(KILLHUB_CHARACTER_SKINS) do
    table.insert(OUTFITS, {
        label = pack.label,
        customApply = function(char) applyKillHubCharacterSkin(char, pack.items) end,
    })
end

function applyHeadlessKorblox(char)
    if not char then return end
    pcall(function() LP.CharacterAvatarType = Enum.AvatarType.R6 end)
    local head = char:FindFirstChild("Head")
    if head then
        if head:GetAttribute("YoutOutfitOriginalTransparency") == nil then
            head:SetAttribute("YoutOutfitOriginalTransparency", head.Transparency)
            head:SetAttribute("YoutOutfitOriginalLocalTransparency", head.LocalTransparencyModifier)
        end
        head.Transparency = 1
        head.CanCollide = false
        head.LocalTransparencyModifier = 1
        local face = head:FindFirstChild("face")
        if face then face.Transparency = 1 end
    end
    pcall(function()
        local neck = char:FindFirstChild("Neck")
        if neck then neck.Enabled = false end
    end)
    for _, v in pairs(char:GetChildren()) do
        if v:IsA("Accessory") then
            local w = v:FindFirstChildWhichIsA("Weld") or v:FindFirstChildWhichIsA("WeldConstraint") or v:FindFirstChildWhichIsA("Motor6D")
            if w then
                local p0, p1 = w.Part0, w.Part1
                if (p0 and p0.Name == "Head") or (p1 and p1.Name == "Head") then
                    for _, part in ipairs(v:GetDescendants()) do
                        if part:IsA("BasePart") then
                            if part:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                                part:SetAttribute("YoutOutfitOriginalTransparency", part.Transparency)
                                part:SetAttribute("YoutOutfitOriginalLocalTransparency", part.LocalTransparencyModifier)
                            end
                            part.Transparency = 1
                            part.LocalTransparencyModifier = 1
                        end
                    end
                end
            end
        end
    end
    local rightLegConfig = { id = "rbxassetid://139607718", targetBodyPart = "RightUpperLeg", partsToHide = {"RightUpperLeg", "RightLowerLeg", "RightFoot"}, scale = _V3new(1, 1, 1), offset = _CFnew(0, 0, 0) }
    local targetPart = char:FindFirstChild(rightLegConfig.targetBodyPart)
    if targetPart then
        local oldAsset = char:FindFirstChild("Korblox_RightLeg")
        if oldAsset then oldAsset:Destroy() end
        for _, partName in ipairs(rightLegConfig.partsToHide) do
            local limb = char:FindFirstChild(partName)
            if limb and limb:IsA("BasePart") then
                if limb:GetAttribute("YoutOutfitOriginalTransparency") == nil then
                    limb:SetAttribute("YoutOutfitOriginalTransparency", limb.Transparency)
                end
                limb.Transparency = 1
            end
        end
        local success, objects = pcall(function() return game:GetObjects(rightLegConfig.id) end)
        if success and objects and #objects > 0 then
            local assetModel = objects[1]
            assetModel.Name = "Korblox_RightLeg"
            local mainMesh = assetModel:IsA("BasePart") and assetModel or assetModel:FindFirstChildWhichIsA("BasePart", true)
            if mainMesh then
                mainMesh.Size = mainMesh.Size * rightLegConfig.scale
                mainMesh.CanCollide = false
                mainMesh.CFrame = targetPart.CFrame * rightLegConfig.offset
                local weld = Instance.new("WeldConstraint")
                weld.Part0 = targetPart
                weld.Part1 = mainMesh
                weld.Parent = mainMesh
                assetModel.Parent = char
            end
        end
    end
end

function applyOutfitByIndex(index)
    local cfg = OUTFITS[index]
    if not cfg then return end
    local char = LP.Character
    if not char then return end
    clearPreviousOutfitAssets(char)
    if cfg.customApply then
        cfg.customApply(char)
        if applyCosmetic then
            pcall(function() applyCosmetic(char) end)
        end
        if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
        return
    end
    char:WaitForChild("Head", 5)
    local head = char:FindFirstChild("Head")
    if not head then return end
    for _, d in ipairs(char:GetChildren()) do
        if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
            pcall(function() d:Destroy() end)
        end
    end
    local done = false
    if head:IsA("MeshPart") then
        done = pcall(function()
            if not head:GetAttribute("YoutOutfitModifiedMeshPart") then
                head:SetAttribute("YoutOutfitOriginalMeshId", head.MeshId)
                head:SetAttribute("YoutOutfitOriginalTextureId", head.TextureID)
                head:SetAttribute("YoutOutfitModifiedMeshPart", true)
            end
            head.MeshId = cfg.headMesh
            head.TextureID = cfg.headTexture or ""
        end)
    end
    if not done then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if not sm then
            sm = Instance.new("SpecialMesh")
            sm:SetAttribute("YoutOutfitCreatedMesh", true)
        elseif not sm:GetAttribute("YoutOutfitModifiedMesh") then
            sm:SetAttribute("YoutOutfitOriginalMeshId", sm.MeshId)
            sm:SetAttribute("YoutOutfitOriginalTextureId", sm.TextureId)
            sm:SetAttribute("YoutOutfitModifiedMesh", true)
        end
        sm.Parent = head
        sm.MeshType = Enum.MeshType.FileMesh
        sm.MeshId = cfg.headMesh
        sm.TextureId = cfg.headTexture or ""
    end
    if cfg.shirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "Shirt"
        s.ShirtTemplate = cfg.shirt
        s.Parent = char
    end
    if cfg.pants then
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "Pants"
        p.PantsTemplate = cfg.pants
        p.Parent = char
    end
    local old = char:FindFirstChild("AuFfitAccessory")
    if old then old:Destroy() end
    if cfg.accessory and head then
        local objs = loadObjectsStd(cfg.accessory)
        if objs then
            local handle
            for _, o in ipairs(objs) do
                if o:IsA("BasePart") then handle = o; break end
                local f = o:FindFirstChildWhichIsA("BasePart", true)
                if f then handle = f; break end
            end
            if handle then
                local h = handle:Clone()
                h.Name = "AuFfitAccessory"
                h.CanCollide = false
                h.Anchored = false
                h.Massless = true
                h.Parent = char
                local weld = Instance.new("Weld")
                weld.Part0 = head
                weld.Part1 = h
                weld.C0 = _CFnew(cfg.offset)
                weld.Parent = h
            end
            for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
        end
    end
    local head2 = char:FindFirstChild("Head")
    if head2 then
        head2.Transparency = 0
        head2.CanCollide = true
        head2.LocalTransparencyModifier = 0
        local face2 = head2:FindFirstChild("face")
        if face2 then face2.Transparency = 0 end
    end
    pcall(function()
        local neck = char:FindFirstChild("Neck")
        if neck then neck.Enabled = true end
    end)
    for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
        local limb = char:FindFirstChild(partName)
        if limb then limb.Transparency = 0 end
    end
    local oldKorblox = char:FindFirstChild("Korblox_RightLeg")
    if oldKorblox then oldKorblox:Destroy() end

    if applyCosmetic then
        pcall(function() applyCosmetic(char) end)
    end
    if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
end


if LP.Character then
    task.defer(function()
        local char = LP.Character
        if char then
            char:WaitForChild("Humanoid", 10)
            captureOriginalAppearance(char)
        end
    end)
end
hubConnect(LP.CharacterAdded, function(char)
    _originalAppearance = nil
    task.wait(0.5)
    captureOriginalAppearance(char)
    if currentOutfitIndex > 1 then
        task.defer(function()
            pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
        end)
    end
end)

do
    local KORBLOX_ASSET = "rbxassetid://139607718"
    local KORBLOX_LEG_PARTS = {"RightUpperLeg", "RightLowerLeg", "RightFoot"}
    local HEAD_ATTR = "YOUTHeadlessOriginal"
    local LEG_ATTR = "YOUTKorbloxOriginal"
    local korbloxTemplate = nil

    local function hide(instance, attribute)
        if instance:GetAttribute(attribute) == nil then
            instance:SetAttribute(attribute, instance.Transparency)
        end
        instance.Transparency = 1
    end

    local function restore(character, attribute)
        for _, instance in ipairs(character:GetDescendants()) do
            local original = instance:GetAttribute(attribute)
            if original ~= nil then
                instance.Transparency = original
                instance:SetAttribute(attribute, nil)
            end
        end
    end

    local function isHeadAccessory(accessory)
        local weld = accessory:FindFirstChildWhichIsA("Weld", true) or accessory:FindFirstChildWhichIsA("WeldConstraint", true)
        if not weld then return false end
        local part0, part1 = weld.Part0, weld.Part1
        return (part0 ~= nil and part0.Name == "Head") or (part1 ~= nil and part1.Name == "Head")
    end

    local function setHeadless(character, on)
        if not on then
            restore(character, HEAD_ATTR)
            return
        end
        local head = character:FindFirstChild("Head")
        if head then
            hide(head, HEAD_ATTR)
            for _, child in ipairs(head:GetChildren()) do
                if child:IsA("Decal") then hide(child, HEAD_ATTR) end
            end
        end
        for _, accessory in ipairs(character:GetChildren()) do
            if accessory:IsA("Accessory") and isHeadAccessory(accessory) then
                for _, part in ipairs(accessory:GetDescendants()) do
                    if part:IsA("BasePart") then hide(part, HEAD_ATTR) end
                end
            end
        end
    end

    local function getKorbloxTemplate()
        if korbloxTemplate then return korbloxTemplate end
        local ok, objects = pcall(function() return game:GetObjects(KORBLOX_ASSET) end)
        if ok and type(objects) == "table" and objects[1] then
            korbloxTemplate = objects[1]
        end
        return korbloxTemplate
    end

    local function setKorblox(character, on)
        local existing = character:FindFirstChild("Korblox_RightLeg")
        if not on then
            restore(character, LEG_ATTR)
            if existing then existing:Destroy() end
            return
        end
        local target = character:FindFirstChild("RightUpperLeg")
        if not target then return end
        for _, name in ipairs(KORBLOX_LEG_PARTS) do
            local limb = character:FindFirstChild(name)
            if limb and limb:IsA("BasePart") then hide(limb, LEG_ATTR) end
        end
        if existing then return end
        local template = getKorbloxTemplate()
        if not template then return end
        local model = template:Clone()
        model.Name = "Korblox_RightLeg"
        local mesh = model:IsA("BasePart") and model or model:FindFirstChildWhichIsA("BasePart", true)
        if not mesh then
            model:Destroy()
            return
        end
        mesh.CanCollide = false
        mesh.Massless = true
        mesh.Anchored = false
        mesh.CFrame = target.CFrame
        local weld = Instance.new("WeldConstraint")
        weld.Part0 = target
        weld.Part1 = mesh
        weld.Parent = mesh
        model.Parent = character
    end

    function applyCosmetic(character)
        character = character or LP.Character
        if not character then return end
        setHeadless(character, cosmeticValue == "Headless" or cosmeticValue == "Both")
        setKorblox(character, cosmeticValue == "Korblox" or cosmeticValue == "Both")
    end

    function setCosmetic(mode)
        local valid = false
        for _, name in ipairs(COSMETIC_ORDER) do
            if name == mode then valid = true; break end
        end
        cosmeticValue = valid and mode or "OFF"
        if cosmeticSelectorLabel then cosmeticSelectorLabel.Text = cosmeticValue end
        applyCosmetic()
        if saveAllSettings then saveAllSettings(true) end
    end
end

speedMode = false
antiRagdollMode = "off"
antiDieEnabled = false
laggerToggled = false
laggerCarryToggled = false
medusaCounterEnabled = false
batCounterEnabled = false
unwalkEnabled = false
autoLeftEnabled = false
autoRightEnabled = false
autoBatEnabled = false
dropMode = 1
antiLagEnabled = false
potatoGraphicsEnabled = false
infJumpEnabled = false
setInfJumpVisual = nil
fovEnabled = false
local FOV_VALUE = 120
uiLocked = false
uiScaleValue = 90
autoStealScaleValue = 100
function YOUT_isPC()
    local ok, res = pcall(function()
        if game:GetService("GuiService"):IsTenFootInterface() then return false end
        return UIS.KeyboardEnabled and UIS.MouseEnabled
    end)
    return ok and res == true
end
YOUT_PC_UI_SCALE = 150
function YOUT_applyPCScale()
    if not YOUT_isPC() then return false end
    uiScaleValue = YOUT_PC_UI_SCALE
    if mainUIScale then mainUIScale.Scale = uiScaleValue / 100 end
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    return true
end
espEnabled = false
espBoxEnabled = false
espLineEnabled = false

hideButtonsEnabled = false
setHideButtonsVisual = nil

bodyLockEnabled = false
bodyLockRange = 20
bodyLockRangeBox = nil
_bodyLockConn = nil
_blSuppressCount = 0
_blWasEnabled = false
_blRestoreTimer = nil

savedProgressBarPos = nil
savedButtonPositions = {}
instaResetFloatingPos = nil
instaResetFloatingButton = nil

skyTheme = "OFF"
skySelectorLabel = nil

currentAnimPack = "OFF"
originalTryardAnims = nil
animSelectorLabel = nil

lastMoveDir = _V3zero

local InfiniteJump = { enabled = false, conn = nil, lv = nil, att = nil, mode = nil, force = nil, accel = 3500 }

function InfiniteJump.release()
    InfiniteJump.mode = nil
    local lv = InfiniteJump.lv
    if lv and lv.Parent and lv.Enabled then pcall(function() lv.Enabled = false end) end
end

function InfiniteJump.destroy()
    if InfiniteJump.lv then pcall(function() InfiniteJump.lv:Destroy() end) end
    if InfiniteJump.att then pcall(function() InfiniteJump.att:Destroy() end) end
    InfiniteJump.lv, InfiniteJump.att, InfiniteJump.force, InfiniteJump.mode = nil, nil, nil, nil
end

function InfiniteJump.constraint(root)
    local lv, att = InfiniteJump.lv, InfiniteJump.att
    if lv and lv.Parent and att and att.Parent == root then return lv end
    InfiniteJump.destroy()
    local created = pcall(function()
        att = Instance.new("Attachment")
        att:SetAttribute("_YOUTSpeed", true)
        att.Parent = root
        lv = Instance.new("LinearVelocity")
        lv:SetAttribute("_YOUTSpeed", true)
        lv.Attachment0 = att
        lv.RelativeTo = Enum.ActuatorRelativeTo.World
        lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Line
        lv.LineDirection = Vector3.yAxis
        lv.ForceLimitMode = Enum.ForceLimitMode.Magnitude
        InfiniteJump.force = math.max(root.AssemblyMass, 1) * InfiniteJump.accel
        lv.MaxForce = InfiniteJump.force
        lv.LineVelocity = 0
        lv.Enabled = false
        lv.Parent = root
    end)
    if not created then
        InfiniteJump.destroy()
        return nil
    end
    InfiniteJump.lv, InfiniteJump.att = lv, att
    return lv
end

function InfiniteJump.stop()
    InfiniteJump.enabled = false
    if InfiniteJump.conn then
        InfiniteJump.conn:Disconnect()
        InfiniteJump.conn = nil
    end
    InfiniteJump.destroy()
end

function InfiniteJump.start()
    if InfiniteJump.enabled and InfiniteJump.conn then return end
    InfiniteJump.stop()
    InfiniteJump.enabled = true
    local hasSignal, signal = pcall(function() return RunService.PreSimulation end)
    InfiniteJump.conn = hubConnect(hasSignal and signal or RunService.Heartbeat, function()
        if not InfiniteJump.enabled then return end
        local char = LP.Character; if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end

        local velocityY = root.AssemblyLinearVelocity.Y
        local isJumpHeld = UIS:IsKeyDown(Enum.KeyCode.Space) or (hum.Jump == true)
        local lv = InfiniteJump.constraint(root)

        if not lv then
            local velocity = root.AssemblyLinearVelocity
            if isJumpHeld and velocity.Y < 35 then root.AssemblyLinearVelocity = Vector3.new(velocity.X, 55, velocity.Z) end
            if velocity.Y < -120 then root.AssemblyLinearVelocity = Vector3.new(velocity.X, -120, velocity.Z) end
            return
        end

        local force = math.max(root.AssemblyMass, 1) * InfiniteJump.accel
        if InfiniteJump.force ~= force then
            InfiniteJump.force = force
            lv.MaxForce = force
        end

        if isJumpHeld and (velocityY < 35 or (InfiniteJump.mode == "up" and velocityY < 55)) then
            InfiniteJump.mode = "up"
            lv.LineVelocity = 55
            if not lv.Enabled then lv.Enabled = true end
        elseif velocityY < -120 or (InfiniteJump.mode == "clamp" and velocityY < -115) then
            InfiniteJump.mode = "clamp"
            lv.LineVelocity = -120
            if not lv.Enabled then lv.Enabled = true end
        else
            InfiniteJump.release()
        end
    end)
end

function getActiveMoveSpeed()
    if laggerCarryToggled then return LAGGER_CARRY_SPEED
    elseif laggerToggled then return LAGGER_SPEED
    elseif speedMode then return CS
    else return NS end
end

local HIJACK = {v = Vector3.zero, ownerCheck = 0, easeUntil = 0, active = true}
local HIJACK_FAKE_SPEED = 16
if type(getrawmetatable) == "function" and type(setreadonly) == "function"
   and type(newcclosure) == "function" and type(checkcaller) == "function" then
    pcall(function()
        local mt = getrawmetatable(game)
        setreadonly(mt, false)
        local oldIndex = mt.__index
        local oldNewIndex = mt.__newindex
        local function isOurRoot(t, k)
            local key = tostring(k)
            if key ~= "AssemblyLinearVelocity" and key ~= "Velocity" then return false end
            if typeof(t) ~= "Instance" or not t:IsA("BasePart") then return false end
            if t.Name ~= "HumanoidRootPart" and t.Name ~= "Torso" and t.Name ~= "UpperTorso" then return false end
            local char = LP.Character
            return char ~= nil and t:IsDescendantOf(char)
        end
        local hookIndex = newcclosure(function(t, k)
            if (k == "AssemblyLinearVelocity" or k == "Velocity") and HIJACK.active and not checkcaller() then
                local good, mine = pcall(isOurRoot, t, k)
                if good and mine then return HIJACK.v end
            end
            if type(oldIndex) == "function" then return oldIndex(t, k) end
            if type(oldIndex) == "table" then return oldIndex[k] end
        end)
        local hookNewIndex = newcclosure(function(t, k, value)
            if (k == "AssemblyLinearVelocity" or k == "Velocity") and HIJACK.active and not checkcaller() then
                local good, mine = pcall(isOurRoot, t, k)
                if good and mine then HIJACK.v = value; return end
            end
            if type(oldNewIndex) == "function" then return oldNewIndex(t, k, value) end
            if type(oldNewIndex) == "table" then oldNewIndex[k] = value; return end
        end)
        mt.__index = hookIndex
        mt.__newindex = hookNewIndex
        setreadonly(mt, true)
        _G.__YOUTHook = {
            state = HIJACK, mt = mt,
            oldIndex = oldIndex, oldNewIndex = oldNewIndex,
            hookIndex = hookIndex, hookNewIndex = hookNewIndex,
        }
    end)
end
local function _isRagdollState(hum)
    if not hum then return true end
    local st = hum:GetState()
    return hum.PlatformStand
        or st == Enum.HumanoidStateType.Physics
        or st == Enum.HumanoidStateType.Ragdoll
        or st == Enum.HumanoidStateType.FallingDown
end

local _youtVelRng = Random.new()
local _easedSpeed = nil

local function _claimNetworkOwnership(hrp)
    local now = os.clock()
    if now - (HIJACK.ownerCheck or 0) < 1 then return end
    HIJACK.ownerCheck = now
    local ok, owner = pcall(hrp.GetNetworkOwner, hrp)
    if ok and owner ~= LP then
        pcall(hrp.SetNetworkOwner, hrp, LP)
    end
end

HIJACK.useConstraint = true
HIJACK.accel = 2600
HIJACK.brake = 650
HIJACK.lastStep = nil
HIJACK.force = nil

function HIJACK.release()
    local lv = HIJACK.lv
    if lv and lv.Parent and lv.Enabled then pcall(function() lv.Enabled = false end) end
end

function HIJACK.destroy()
    if HIJACK.lv then pcall(function() HIJACK.lv:Destroy() end) end
    if HIJACK.att then pcall(function() HIJACK.att:Destroy() end) end
    HIJACK.lv, HIJACK.att = nil, nil
end

function HIJACK.constraint(hrp)
    local lv, att = HIJACK.lv, HIJACK.att
    if lv and lv.Parent and att and att.Parent == hrp then return lv end
    HIJACK.destroy()
    local created = pcall(function()
        att = Instance.new("Attachment")
        att:SetAttribute("_YOUTSpeed", true)
        att.Parent = hrp
        lv = Instance.new("LinearVelocity")
        lv:SetAttribute("_YOUTSpeed", true)
        lv.Attachment0 = att
        lv.RelativeTo = Enum.ActuatorRelativeTo.World
        lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Plane
        lv.PrimaryTangentAxis = Vector3.xAxis
        lv.SecondaryTangentAxis = Vector3.zAxis
        lv.ForceLimitMode = Enum.ForceLimitMode.Magnitude
        HIJACK.force = math.max(hrp.AssemblyMass, 1) * HIJACK.accel
        lv.MaxForce = HIJACK.force
        lv.PlaneVelocity = Vector2.zero
        lv.Enabled = false
        lv.Parent = hrp
    end)
    if not created then
        HIJACK.destroy()
        return nil
    end
    HIJACK.lv, HIJACK.att = lv, att
    return lv
end

local function _applyVelocitySpeed(dir, speed, hrp)
    if not hrp or not hrp.Parent then return end
    if autoBatEnabled then HIJACK.release(); return end
    if type(speed) ~= "number" or speed ~= speed or speed <= 0 or speed == math.huge then return end

    local now = os.clock()
    local dt = math.clamp(now - (HIJACK.lastStep or now), 0, 0.1)
    HIJACK.lastStep = now

    local current = hrp.AssemblyLinearVelocity
    local verticalVelocity = current.Y
    local lv = HIJACK.useConstraint and HIJACK.constraint(hrp) or nil
    local mass = math.max(hrp.AssemblyMass, 1)
    local planar, force

    if dir and dir.Magnitude > 0.05 then
        _claimNetworkOwnership(hrp)
        local base = _easedSpeed or speed
        _easedSpeed = base + (speed - base) * (1 - math.exp(-dt * 30))
        _youtEngineSpeed = _easedSpeed
        local unit = dir.Unit
        local jx = _youtVelRng:NextNumber(-0.003, 0.003)
        local jz = _youtVelRng:NextNumber(-0.003, 0.003)
        HIJACK.v = _V3new(unit.X * HIJACK_FAKE_SPEED + jx, verticalVelocity, unit.Z * HIJACK_FAKE_SPEED + jz)
        planar = Vector2.new(unit.X * _easedSpeed + jx, unit.Z * _easedSpeed + jz)
        force = mass * HIJACK.accel * (LP:GetAttribute("Stealing") == true and 6 or 1)
    else
        _easedSpeed = nil
        _youtEngineSpeed = (_youtEngineSpeed or 0) * math.exp(-dt * 9)
        if _youtEngineSpeed < 0.3 then _youtEngineSpeed = 0 end
        HIJACK.v = _V3new(0, verticalVelocity, 0)
        planar = Vector2.zero
        local planarSpeed = math.sqrt(current.X * current.X + current.Z * current.Z)
        local gentle = os.clock() < HIJACK.easeUntil
        if lv then
            if planarSpeed < 4 then HIJACK.release(); return end
            force = mass * HIJACK.brake * (gentle and 0.5 or 1)
        else
            local keep = math.exp(-dt * (gentle and 21 or 36))
            planar = Vector2.new(current.X * keep, current.Z * keep)
        end
    end

    if lv then
        if HIJACK.force ~= force then
            HIJACK.force = force
            lv.MaxForce = force
        end
        lv.PlaneVelocity = planar
        if not lv.Enabled then lv.Enabled = true end
    else
        hrp.AssemblyLinearVelocity = _V3new(planar.X, verticalVelocity, planar.Y)
    end
end

ANIM_PACKS = {
    ["Zombie"] = { idle1="rbxassetid://616158929", idle2="rbxassetid://616160636", walk="rbxassetid://616168032", run="rbxassetid://616163682", jump="rbxassetid://616161997", fall="rbxassetid://616157476", climb="rbxassetid://616156119", swim="rbxassetid://616165109", swimidle="rbxassetid://616166655" },
    ["Knight"] = { idle1="rbxassetid://657595757", idle2="rbxassetid://657595757", walk="rbxassetid://657552124", run="rbxassetid://657564596", jump="rbxassetid://658409194", fall="rbxassetid://657600338", climb="rbxassetid://658360781", swim="rbxassetid://657595757", swimidle="rbxassetid://657595757" },
    ["Elder"] = { idle1="rbxassetid://845397899", idle2="rbxassetid://845397899", walk="rbxassetid://845403856", run="rbxassetid://845386501", jump="rbxassetid://845398858", fall="rbxassetid://845397673", climb="rbxassetid://845392038", swim="rbxassetid://845397899", swimidle="rbxassetid://845397899" },
    ["Astronaut"] = { idle1="rbxassetid://891621366", idle2="rbxassetid://891621366", walk="rbxassetid://891636393", run="rbxassetid://891636393", jump="rbxassetid://891627522", fall="rbxassetid://891617961", climb="rbxassetid://891609353", swim="rbxassetid://891621366", swimidle="rbxassetid://891621366" },
    ["Pirate"] = { idle1="rbxassetid://750781874", idle2="rbxassetid://750781874", walk="rbxassetid://750785693", run="rbxassetid://750783738", jump="rbxassetid://750782230", fall="rbxassetid://750780242", climb="rbxassetid://750779899", swim="rbxassetid://750781874", swimidle="rbxassetid://750781874" },
    ["Toy"] = { idle1="rbxassetid://782841498", idle2="rbxassetid://782841498", walk="rbxassetid://782843345", run="rbxassetid://782842708", jump="rbxassetid://782847020", fall="rbxassetid://782846423", climb="rbxassetid://782843869", swim="rbxassetid://782841498", swimidle="rbxassetid://782841498" },
    ["Vampire"] = { idle1="rbxassetid://1083445855", idle2="rbxassetid://1083445855", walk="rbxassetid://1083473930", run="rbxassetid://1083462077", jump="rbxassetid://1083455352", fall="rbxassetid://1083443587", climb="rbxassetid://1083439238", swim="rbxassetid://1083445855", swimidle="rbxassetid://1083445855" },
    ["Werewolf"] = { idle1="rbxassetid://1083195517", idle2="rbxassetid://1083195517", walk="rbxassetid://1083178339", run="rbxassetid://1083216690", jump="rbxassetid://1083218792", fall="rbxassetid://1083189019", climb="rbxassetid://1083182000", swim="rbxassetid://1083195517", swimidle="rbxassetid://1083195517" },
    ["Rthro"] = { idle1="rbxassetid://2510196951", idle2="rbxassetid://2510196951", walk="rbxassetid://2510202577", run="rbxassetid://2510198475", jump="rbxassetid://2510197830", fall="rbxassetid://2510195892", climb="rbxassetid://2510192778", swim="rbxassetid://2510196951", swimidle="rbxassetid://2510196951" },
    ["Stylish"] = { idle1="rbxassetid://616136790", idle2="rbxassetid://616136790", walk="rbxassetid://616146177", run="rbxassetid://616140816", jump="rbxassetid://616139451", fall="rbxassetid://616134815", climb="rbxassetid://616133594", swim="rbxassetid://616136790", swimidle="rbxassetid://616136790" },
}

ANIM_PACKS["Adidas Sports"] = {idle1="rbxassetid://18537376492", idle2="rbxassetid://18537371272", walk="rbxassetid://18537392113", run="rbxassetid://18537384940", jump="rbxassetid://18537380791", fall="rbxassetid://18537367238", climb="rbxassetid://18537363391", swim="rbxassetid://18537389531", swimidle="rbxassetid://18537387180"}
ANIM_PACKS["Adidas Community"] = {idle1="rbxassetid://122257458498464", idle2="rbxassetid://102357151005774", walk="rbxassetid://122150855457006", run="rbxassetid://82598234841035", jump="rbxassetid://75290611992385", fall="rbxassetid://98600215928904", climb="rbxassetid://88763136693023", swim="rbxassetid://133308483266208", swimidle="rbxassetid://109346520324160"}
ANIM_PACKS["Adidas Aura"] = {idle1="rbxassetid://110211186840347", idle2="rbxassetid://114191137265065", walk="rbxassetid://83842218823011", run="rbxassetid://118320322718866", jump="rbxassetid://109996626521204", fall="rbxassetid://95603166884636", climb="rbxassetid://97824616490448", swim="rbxassetid://134530128383903", swimidle="rbxassetid://94922130551805"}
ANIM_PACKS["Wicked Popular"] = {idle1="rbxassetid://118832222982049", idle2="rbxassetid://76049494037641", walk="rbxassetid://92072849924640", run="rbxassetid://72301599441680", jump="rbxassetid://104325245285198", fall="rbxassetid://121152442762481", climb="rbxassetid://131326830509784", swim="rbxassetid://99384245425157", swimidle="rbxassetid://113199415118199"}
ANIM_PACKS["Dancing Through Life"] = {idle1="rbxassetid://92849173543269", idle2="rbxassetid://132238900951109", walk="rbxassetid://73718308412641", run="rbxassetid://135515454877967", jump="rbxassetid://78508480717326", fall="rbxassetid://78147885297412", climb="rbxassetid://129447497744818", swim="rbxassetid://110657013921774", swimidle="rbxassetid://129183123083281"}
ANIM_PACKS["Catwalk Glam"] = {idle1="rbxassetid://133806214992291", idle2="rbxassetid://94970088341563", walk="rbxassetid://109168724482748", run="rbxassetid://81024476153754", jump="rbxassetid://116936326516985", fall="rbxassetid://92294537340807", climb="rbxassetid://119377220967554", swim="rbxassetid://134591743181628", swimidle="rbxassetid://98854111361360"}
ANIM_PACKS["No Boundaries"] = {idle1="rbxassetid://18747067405", idle2="rbxassetid://18747063918", walk="rbxassetid://18747074203", run="rbxassetid://18747070484", jump="rbxassetid://18747069148", fall="rbxassetid://18747062535", climb="rbxassetid://18747060903", swim="rbxassetid://18747073181", swimidle="rbxassetid://18747071682"}
ANIM_PACKS["Amazon Unboxed"] = {idle1="rbxassetid://98281136301627", idle2="rbxassetid://98281136301627", walk="rbxassetid://90478085024465", run="rbxassetid://134824450619865", jump="rbxassetid://121454505477205", fall="rbxassetid://94788218468396", climb="rbxassetid://121145883950231", swim="rbxassetid://105962919001086", swimidle="rbxassetid://129126268464847"}
ANIM_PACKS["NFL"] = {idle1="rbxassetid://92080889861410", idle2="rbxassetid://74451233229259", walk="rbxassetid://110358958299415", run="rbxassetid://117333533048078", jump="rbxassetid://119846112151352", fall="rbxassetid://129773241321032", climb="rbxassetid://134630013742019", swim="rbxassetid://132697394189921", swimidle="rbxassetid://79090109939093"}
ANIM_PACKS["Mage"] = {idle1="rbxassetid://10921144709", idle2="rbxassetid://10921145797", walk="rbxassetid://10921152678", run="rbxassetid://10921148209", jump="rbxassetid://10921149743", fall="rbxassetid://10921148939", climb="rbxassetid://10921143404", swim="rbxassetid://10921150788", swimidle="rbxassetid://10921151661"}
ANIM_PACKS["Superhero"] = {idle1="rbxassetid://10921288909", idle2="rbxassetid://10921290167", walk="rbxassetid://10921298616", run="rbxassetid://10921291831", jump="rbxassetid://10921294559", fall="rbxassetid://10921293373", climb="rbxassetid://10921286911", swim="rbxassetid://10921295495", swimidle="rbxassetid://10921297391"}
ANIM_PACKS["Robot"] = {idle1="rbxassetid://616088211", idle2="rbxassetid://616089559", walk="rbxassetid://616095330", run="rbxassetid://616091570", jump="rbxassetid://616090535", fall="rbxassetid://616087089", climb="rbxassetid://616086039", swim="rbxassetid://616092998", swimidle="rbxassetid://616094091"}
ANIM_PACKS["Bubbly"] = {idle1="rbxassetid://910004836", idle2="rbxassetid://910009958", walk="rbxassetid://910034870", run="rbxassetid://910025107", jump="rbxassetid://910016857", fall="rbxassetid://910001910", climb="rbxassetid://909997997", swim="rbxassetid://910028158", swimidle="rbxassetid://910030921"}
ANIM_PACKS["Cartoon"] = {idle1="rbxassetid://742637544", idle2="rbxassetid://742638445", walk="rbxassetid://742640026", run="rbxassetid://742638842", jump="rbxassetid://742637942", fall="rbxassetid://742637151", climb="rbxassetid://742636889", swim="rbxassetid://742639220", swimidle="rbxassetid://742639812"}
ANIM_PACKS["Ninja"] = {idle1="rbxassetid://656117400", idle2="rbxassetid://656117400", walk="rbxassetid://656121766", run="rbxassetid://656118852", jump="rbxassetid://656117878", fall="rbxassetid://656115606", climb="rbxassetid://656114359", swim="rbxassetid://656119721", swimidle="rbxassetid://656121397"}
ANIM_PACKS["Levitate"] = {idle1="rbxassetid://616006778", idle2="rbxassetid://616006778", walk="rbxassetid://616013216", run="rbxassetid://616013216", jump="rbxassetid://616008936", fall="rbxassetid://616005863", climb="rbxassetid://616003713", swim="rbxassetid://616011509", swimidle="rbxassetid://616012453"}

ANIM_PACK_ORDER = {{"OFF", "OFF"}, {"Adidas Sports", "Adidas Sports"}, {"Adidas Community", "Adidas Community"}, {"Adidas Aura", "Adidas Aura"}, {"Amazon Unboxed", "Amazon Unboxed"}, {"Astronaut", "Astronaut"}, {"Bubbly", "Bubbly"}, {"Cartoon", "Cartoon"}, {"Catwalk Glam", "Catwalk Glam"}, {"Dancing Through Life", "Dancing Through Life"}, {"Elder", "Elder"}, {"Knight", "Knight"}, {"Levitate", "Levitate"}, {"Mage", "Mage"}, {"NFL", "NFL"}, {"Ninja", "Ninja"}, {"No Boundaries", "No Boundaries"}, {"Pirate", "Pirate"}, {"Robot", "Robot"}, {"Rthro", "Rthro"}, {"Stylish", "Stylish"}, {"Superhero", "Superhero"}, {"Toy", "Toy"}, {"Vampire", "Vampire"}, {"Werewolf", "Werewolf"}, {"Wicked Popular", "Wicked Popular"}, {"Zombie", "Zombie"}}

local function isPackAnim(id)
    for _, pack in pairs(ANIM_PACKS) do
        for _, v in pairs(pack) do
            if v == id then return true end
        end
    end
    return false
end

local function saveOriginalAnims(char)
    local animate = char:FindFirstChild("Animate")
    if not animate then return end
    local function g(obj) return obj and obj.AnimationId or nil end
    local ids = {
        idle1 = g(animate.idle and animate.idle.Animation1),
        idle2 = g(animate.idle and animate.idle.Animation2),
        walk  = g(animate.walk and animate.walk.WalkAnim),
        run   = g(animate.run  and animate.run.RunAnim),
        jump  = g(animate.jump and animate.jump.JumpAnim),
        fall  = g(animate.fall and animate.fall.FallAnim),
        climb = g(animate.climb and animate.climb.ClimbAnim),
        swim  = g(animate.swim and animate.swim.Swim),
        swimidle = g(animate.swimidle and animate.swimidle.SwimIdle),
    }
    if not isPackAnim(ids.walk) then originalTryardAnims = ids end
end

local function applyAnimPack(packName)
    currentAnimPack = packName
    if animSelectorLabel then animSelectorLabel.Text = packName end
    local char = LP.Character
    local animate = char and char:FindFirstChild("Animate")
    if packName == "OFF" then
        if originalTryardAnims and animate then
            local function setId(obj, id) if obj and id then obj.AnimationId = id end end
            setId(animate.idle and animate.idle.Animation1, originalTryardAnims.idle1)
            setId(animate.idle and animate.idle.Animation2, originalTryardAnims.idle2)
            setId(animate.walk and animate.walk.WalkAnim, originalTryardAnims.walk)
            setId(animate.run and animate.run.RunAnim, originalTryardAnims.run)
            setId(animate.jump and animate.jump.JumpAnim, originalTryardAnims.jump)
            setId(animate.fall and animate.fall.FallAnim, originalTryardAnims.fall)
            setId(animate.climb and animate.climb.ClimbAnim, originalTryardAnims.climb)
            setId(animate.swim and animate.swim.Swim, originalTryardAnims.swim)
            setId(animate.swimidle and animate.swimidle.SwimIdle, originalTryardAnims.swimidle)
        end
    else
        local pack = ANIM_PACKS[packName]
        if not pack then return end
        if not originalTryardAnims and char then saveOriginalAnims(char) end
        if animate then
            local function setId(obj, id) if obj and id then obj.AnimationId = id end end
            setId(animate.idle and animate.idle.Animation1, pack.idle1)
            setId(animate.idle and animate.idle.Animation2, pack.idle2)
            setId(animate.walk and animate.walk.WalkAnim, pack.walk)
            setId(animate.run and animate.run.RunAnim, pack.run)
            setId(animate.jump and animate.jump.JumpAnim, pack.jump)
            setId(animate.fall and animate.fall.FallAnim, pack.fall)
            setId(animate.climb and animate.climb.ClimbAnim, pack.climb)
            setId(animate.swim and animate.swim.Swim, pack.swim)
            setId(animate.swimidle and animate.swimidle.SwimIdle, pack.swimidle)
        end
    end
    if char and animate then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            for _, track in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() track:Stop(0) end) end
        end
        pcall(function() animate.Disabled = true; task.wait(); animate.Disabled = false end)
        if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end) end
    end
end

local function startAnimPack(packName)
    local char = LP.Character
    if char then saveOriginalAnims(char) end
    applyAnimPack(packName)
    currentAnimPack = packName
    if saveAllSettings then saveAllSettings() end
end

local function stopAnimPack()
    currentAnimPack = "OFF"
    if animSelectorLabel then animSelectorLabel.Text = "OFF" end
    applyAnimPack("OFF")
    if saveAllSettings then saveAllSettings() end
end

hubConnect(LP.CharacterAdded, function(char)
    task.wait(0.2)
    if currentAnimPack ~= "OFF" and ANIM_PACKS[currentAnimPack] then
        saveOriginalAnims(char)
        applyAnimPack(currentAnimPack)
    end
end)

DEFAULT_KB = {
    DropBrainrot = {kb = Enum.KeyCode.Unknown, gp = nil},
    AutoLeft     = {kb = Enum.KeyCode.Unknown, gp = nil},
    AutoRight    = {kb = Enum.KeyCode.Unknown, gp = nil},
    AutoBat      = {kb = Enum.KeyCode.Unknown, gp = nil},
    TPFloor      = {kb = Enum.KeyCode.Unknown, gp = nil},
    CarryToggle  = {kb = Enum.KeyCode.Unknown, gp = nil},
    LaggerMode   = {kb = Enum.KeyCode.Unknown, gp = nil},
    InstaReset   = {kb = Enum.KeyCode.Unknown, gp = nil},
    CtrlGui      = {kb = Enum.KeyCode.RightControl, gp = nil},
}

KB = {
    DropBrainrot = {kb = DEFAULT_KB.DropBrainrot.kb, gp = DEFAULT_KB.DropBrainrot.gp},
    AutoLeft     = {kb = DEFAULT_KB.AutoLeft.kb, gp = DEFAULT_KB.AutoLeft.gp},
    AutoRight    = {kb = DEFAULT_KB.AutoRight.kb, gp = DEFAULT_KB.AutoRight.gp},
    AutoBat      = {kb = DEFAULT_KB.AutoBat.kb, gp = DEFAULT_KB.AutoBat.gp},
    TPFloor      = {kb = DEFAULT_KB.TPFloor.kb, gp = DEFAULT_KB.TPFloor.gp},
    CarryToggle  = {kb = DEFAULT_KB.CarryToggle.kb, gp = DEFAULT_KB.CarryToggle.gp},
    LaggerMode   = {kb = DEFAULT_KB.LaggerMode.kb, gp = DEFAULT_KB.LaggerMode.gp},
    InstaReset   = {kb = DEFAULT_KB.InstaReset.kb, gp = DEFAULT_KB.InstaReset.gp},
    CtrlGui      = {kb = DEFAULT_KB.CtrlGui.kb, gp = DEFAULT_KB.CtrlGui.gp},
}

_isResetting = false
_lastSavedJSON = nil
_isLoading = false

CONFIG = { AUTO_STEAL_ENABLED = false, STEAL_RANGE = 61 }

local stealConnection = nil

local Steal = {
    AutoStealEnabled = false,
    StealRadius = CONFIG.STEAL_RANGE,
    TriggerRadius = 14,
    StealDuration = 1.3,
    StealDelay = 0.04,
    Mode = "NX1",
}

local autoGrabSetDelayRadius = 9
local autoGrabStopEnabled = true

do
    -- ===== AUTO STEAL (motor nuevo: vision • Auto Steal) =====
    local ReplicatedStorageS = game:GetService("ReplicatedStorage")
    local stealData = setmetatable({}, {__mode = "k"})
    local isStealing = false
    local gen = 0
    local stopTime = 0.96
    local stopRadius = 9

    local function setBar(p)
        local f, l = progressFill, progressPct
        if f and f.Parent then f.Size = UDim2.new(p, 0, 1, 0) end
        if l and l.Parent then l.Text = math.floor(p * 100) .. "%" end
    end

    local function isMyPlot(name)
        local plots = Workspace:FindFirstChild("Plots")
        local plot = plots and plots:FindFirstChild(name)
        if not plot then return false end
        local sign = plot:FindFirstChild("PlotSign")
        local yb = sign and sign:FindFirstChild("YourBase")
        return yb ~= nil and yb:IsA("BillboardGui") and yb.Enabled == true
    end

    local function findNearest()
        local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local plots = Workspace:FindFirstChild("Plots")
        if not plots then return end

        local best, bestDist, bestName = nil, math.huge, nil
        for _, plot in ipairs(plots:GetChildren()) do
            if not isMyPlot(plot.Name) then
                local pods = plot:FindFirstChild("AnimalPodiums")
                if pods then
                    for _, pod in ipairs(pods:GetChildren()) do
                        pcall(function()
                            local spawn = pod.Base and pod.Base:FindFirstChild("Spawn")
                            if spawn then
                                local dist = (spawn.Position - root.Position).Magnitude
                                if dist < bestDist and dist <= Steal.TriggerRadius then
                                    local att = spawn:FindFirstChild("PromptAttachment")
                                    if att then
                                        for _, c in ipairs(att:GetChildren()) do
                                            if c:IsA("ProximityPrompt") and c.ActionText and c.ActionText:find("Steal") then
                                                best, bestDist, bestName = c, dist, pod.Name
                                                break
                                            end
                                        end
                                    end
                                end
                            end
                        end)
                    end
                end
            end
        end
        return best, bestName
    end

    local doSteal
    doSteal = function(prompt, name)
        if isStealing then return end
        local data = stealData[prompt]
        if not data then
            data = {hold = {}, trigger = {}, ready = true}
            stealData[prompt] = data
            pcall(function()
                if getconnections then
                    for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                        if c.Function then table.insert(data.hold, c.Function) end
                    end
                    for _, c in ipairs(getconnections(prompt.Triggered)) do
                        if c.Function then table.insert(data.trigger, c.Function) end
                    end
                end
            end)
        end
        if not data.ready then return end
        data.ready = false
        isStealing = true
        local myGen = gen

        local function alive()
            return isStealing and Steal.AutoStealEnabled and gen == myGen
        end

        local function body()
            for _, f in ipairs(data.hold) do task.spawn(f) end
            local start = tick()
            local stopAt = 0.75
            local duration = math.max(tonumber(Steal.StealDuration) or 1.3, 0.05)

            -- Fase 1
            while alive() do
                local t = tick() - start
                if t >= stopTime then break end
                setBar(math.clamp(t / duration, 0, 1))
                if not prompt.Parent then break end
                local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then break end
                task.wait()
            end

            setBar(stopAt)

            -- Espera acercarse
            local t2 = tick()
            while alive() do
                if tick() - t2 > 2.2 then return "retry" end
                if not prompt.Parent then break end
                local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local d = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
                    if d <= stopRadius then break end
                    if d > Steal.StealRadius then return end
                end
                task.wait()
            end

            -- Fase final
            if alive() then
                local fs = tick()
                local fd = math.max(duration - stopTime, 0.05)
                while alive() do
                    local fp = math.clamp((tick() - fs) / fd, 0, 1)
                    setBar(stopAt + fp * (1 - stopAt))
                    if fp >= 1 then
                        pcall(function()
                            for _, f in ipairs(data.trigger) do task.spawn(f) end
                            local r = ReplicatedStorageS:FindFirstChild("StealAnimal")
                            if r and name then r:FireServer(name) end
                            if prompt then prompt:Fire() end
                        end)
                        break
                    end
                    task.wait()
                end
            end
        end

        task.spawn(function()
            local _, result = pcall(body)
            if gen == myGen then setBar(0) end
            data.ready = true
            if gen == myGen then isStealing = false end
            if result == "retry" and gen == myGen and Steal.AutoStealEnabled then
                local np, nn = findNearest()
                if np then doSteal(np, nn) end
            end
        end)
    end

    function resetAutoStealState()
        gen = gen + 1
        isStealing = false
        setBar(0)
    end

    function startAutoSteal()
        Steal.AutoStealEnabled = true
        CONFIG.AUTO_STEAL_ENABLED = true
        Steal.StealRadius = CONFIG.STEAL_RANGE
        gen = gen + 1
        isStealing = false
        setBar(0)
        if Conns.autoSteal then pcall(function() Conns.autoSteal:Disconnect() end) end
        Conns.autoSteal = hubConnect(RunService.Heartbeat, function()
            if not Steal.AutoStealEnabled or isStealing then return end
            pcall(function()
                local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                if not root then return end
                local p, n = findNearest()
                if p then doSteal(p, n) end
            end)
        end)
        if YOUT_refreshStealBarToggle then pcall(YOUT_refreshStealBarToggle) end
        return true
    end

    function stopAutoSteal()
        Steal.AutoStealEnabled = false
        CONFIG.AUTO_STEAL_ENABLED = false
        gen = gen + 1
        isStealing = false
        setBar(0)
        if Conns.autoSteal then pcall(function() Conns.autoSteal:Disconnect() end); Conns.autoSteal = nil end
        if YOUT_refreshStealBarToggle then pcall(YOUT_refreshStealBarToggle) end
    end
end

medusaDebounce = false
medusaLastUsed = 0
dropActive = false
lastDropTime = 0
local _dropMobileVisualToken = 0
local function setDropMobileVisual(active, lingerAfterStop)
    _dropMobileVisualToken = _dropMobileVisualToken + 1
    local token = _dropMobileVisualToken
    if mobSetDropBR then mobSetDropBR(active or lingerAfterStop == true) end
    if not active and lingerAfterStop then
        task.delay(0.65, function()
            if token == _dropMobileVisualToken and not dropActive and mobSetDropBR then
                mobSetDropBR(false)
            end
        end)
    end
end
lastMoveDir = _V3new(0,0,0)
origFOV = nil

_anyKeyListening = false

enemySpeedConn = nil
movementLoop = nil
steppedConn = nil
alConn = nil
arConn = nil
fovConn = nil
dropConnections = {}
enemySpeedLabels = {}
Conns = {autoSteal = nil, autoStealCarry = nil, batCounter = nil, anchor = {}, progress = nil, autoLeft = nil, autoRight = nil}
keyButtonRefs = {}
local function getKeybindDisplayName(entry)
    local key = entry and entry.gp
    if typeof(key) ~= "EnumItem" or key == Enum.KeyCode.Unknown then
        key = entry and entry.kb
    end
    if typeof(key) ~= "EnumItem" or key == Enum.KeyCode.Unknown then return "None" end
    return key.Name
end
progressFill = nil
_pfCur, _pfTarget, _pfConn = 0, 0, nil
function setProgressTarget(v)
    v = math.clamp(tonumber(v) or 0, 0, 1)
    _pfTarget = v
    local currentFill = progressFill
    if currentFill and currentFill.Parent then
        currentFill.BackgroundColor3 = (v > 0) and Color3.fromRGB(255, 25, 35) or Color3.fromRGB(80, 8, 12)
    end
    if v < _pfCur then
        _pfCur = v
        local f = progressFill
        if f and f.Parent then f.Size = UDim2.new(v, 0, 1, 0) end
    end
    if not (_pfConn and _pfConn.Connected) then
        _pfConn = hubConnect(RunService.RenderStepped, function(dt)
            if _pfCur == _pfTarget then return end
            local f = progressFill
            if not (f and f.Parent) then _pfCur = _pfTarget return end
            _pfCur = _pfCur + (_pfTarget - _pfCur) * (1 - math.exp(-dt * 16))
            if math.abs(_pfTarget - _pfCur) < 0.002 then _pfCur = _pfTarget end
            f.Size = UDim2.new(_pfCur, 0, 1, 0)
        end)
    end
end

function newSmoothMover(f)
    local conn, xs, ys, tx, ty, cx, cy
    local mover = {}
    function mover.move(nxs, nx, nys, ny)
        xs, ys, tx, ty = nxs, nys, nx, ny
        if not (conn and conn.Connected) then
            cx, cy = f.Position.X.Offset, f.Position.Y.Offset
            conn = hubConnect(RunService.RenderStepped, function(dt)
                local a = 1 - math.exp(-dt * 30)
                cx = cx + (tx - cx) * a
                cy = cy + (ty - cy) * a
                f.Position = UDim2.new(xs, _floor(cx + 0.5), ys, _floor(cy + 0.5))
            end)
        end
    end
    function mover.stop()
        if conn then
            conn:Disconnect()
            conn = nil
            if tx then f.Position = UDim2.new(xs, tx, ys, ty) end
        end
    end
    return mover
end
progressPct = nil
progressRadiusLabel = nil
pbFrame = nil
speedLabel = nil
_youtEngineSpeed = 0
modeValLbl = nil
laggerValLbl = nil
modeTitleLbl = nil
laggerTitleLbl = nil
modeRowRef, laggerRowRef, modeBadgeRef, laggerBadgeRef = nil, nil, nil, nil
tpDownSetVisual = nil
instaResetSetVisual = nil
ctrlGuiSetVisual = nil
normalBox, carryBox, laggerBox, lagger2Box, radInput, uiScaleBox, batAimbotSpeedBox, buttonScaleBox = nil, nil, nil, nil, nil, nil, nil, nil
dropModeBtnRef = nil
autoBatSetVisual, autoLeftSetVisual, autoRightSetVisual, setBatCounterVisual, setMedusaVisual = nil, nil, nil, nil, nil
setAntiRagVisual, setUnwalkVisual, setAntiLagVisual, setLockUIVisual, setInstaGrab = nil, nil, nil, nil, nil
setAntiDieVisual = nil
setESPVIsual = nil
setESPLineVisual = nil
mobSetAutoBat, mobSetAutoLeft, mobSetAutoRight, mobSetDropBR, mobSetTpDown, mobSetCarry, mobSetLagger1, mobSetLagger2 = nil, nil, nil, nil, nil, nil, nil, nil
miniBtn, main, gui = nil, nil, nil
MobilePanel = nil
instaResetFloatingButton = nil
showGui = nil
hideGui = nil
mainUIScale = nil
animSelectorLabel = nil

GAMEPAD_KEYS = {
    [Enum.KeyCode.ButtonA] = true, [Enum.KeyCode.ButtonB] = true,
    [Enum.KeyCode.ButtonX] = true, [Enum.KeyCode.ButtonY] = true,
    [Enum.KeyCode.ButtonL1] = true, [Enum.KeyCode.ButtonR1] = true,
    [Enum.KeyCode.ButtonL2] = true, [Enum.KeyCode.ButtonR2] = true,
    [Enum.KeyCode.ButtonL3] = true, [Enum.KeyCode.ButtonR3] = true,
    [Enum.KeyCode.ButtonStart] = true, [Enum.KeyCode.ButtonSelect] = true,
    [Enum.KeyCode.DPadUp] = true, [Enum.KeyCode.DPadDown] = true,
    [Enum.KeyCode.DPadLeft] = true, [Enum.KeyCode.DPadRight] = true,
}

MOVE_KEYS = {
    [Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Up] = true, [Enum.KeyCode.Left] = true,
    [Enum.KeyCode.Down] = true, [Enum.KeyCode.Right] = true,
}

BAT_COUNTER_SLAP_LIST = {
    "Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap",
    "Emerald Slap", "Ruby Slap", "Dark Matter Slap", "Flame Slap",
    "Nuclear Slap", "Galaxy Slap", "Glitched Slap"
}

AP = {
    L1 = _V3new(-476.48, -6.28, 92.73),
    L2 = _V3new(-483.12, -4.95, 94.80),
    L_FACE = _V3new(-482.25, -4.96, 92.09),
    R1 = _V3new(-476.16, -6.52, 25.62),
    R2 = _V3new(-483.06, -5.03, 25.48),
    R_FACE = _V3new(-482.06, -6.93, 35.47),
}

function isGamepadInput(inp)
    return inp and inp.UserInputType and inp.UserInputType.Name:match("^Gamepad") ~= nil
end

function isBindableInput(inp)
    if not inp or inp.KeyCode == Enum.KeyCode.Unknown then return false end
    if inp.UserInputType == Enum.UserInputType.Keyboard then return true end
    return isGamepadInput(inp) and GAMEPAD_KEYS[inp.KeyCode] == true
end

function kbMatch(entry, kc)
    return kc and (kc == entry.kb or (entry.gp and kc == entry.gp))
end
local function clearDuplicateKeybinds(changedEntry, slot)
    if not changedEntry or (slot ~= "kb" and slot ~= "gp") then return end
    local key = changedEntry[slot]
    if not key then return end
    for _, entry in pairs(KB) do
        if entry ~= changedEntry and entry[slot] == key then
            entry[slot] = nil
        end
    end
end

do
    local autoTPHeight = 20
    local _lastTPTime = 0
    local function doAutoTPDown(force)
        local char = LP.Character; if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
        local hum2 = char:FindFirstChildOfClass("Humanoid"); if not hum2 then return end
        if hum2.Health <= 0 then return end
        local now = tick()
        if now - _lastTPTime < 0.08 then return end
        if not force then
            if hum2.FloorMaterial ~= Enum.Material.Air then return end
            if not (hrp.Position.Y >= autoTPHeight) then return end
        end
        if hrp.Position.Y <= -6.5 and not force then return end
        _lastTPTime = now
        hrp.CFrame = CFrame.new(hrp.Position.X, -7.00, hrp.Position.Z) * CFrame.Angles(0, select(2, hrp.CFrame:ToEulerAnglesYXZ()), 0)
        hrp.Velocity = Vector3.zero
        hrp.AssemblyLinearVelocity = Vector3.zero
        HIJACK.release()
        HIJACK.lastStep = nil
        _easedSpeed = nil
    end

    local function runTPFloor() pcall(function() doAutoTPDown(true) end) end
    function doTpDown() runTPFloor() end
end

local AntiRagdoll = {
    Enabled = false,
    Connection = nil,
    ResetCooldown = 0,
}

local function startAntiRagdoll()
    if AntiRagdoll.Connection then return end
    AntiRagdoll.Enabled = true
    AntiRagdoll.Connection = hubConnect(RunService.Heartbeat, function()
        if not AntiRagdoll.Enabled then return end
        local char = LP.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if not hum or not root or hum.Health <= 0 then return end
        if dropActive then return end
        local state = hum:GetState()
        local now = _tick()
        if state == Enum.HumanoidStateType.Physics or
           state == Enum.HumanoidStateType.Ragdoll or
           state == Enum.HumanoidStateType.FallingDown then
            if now - AntiRagdoll.ResetCooldown > 0.15 then
                AntiRagdoll.ResetCooldown = now
                pcall(function()
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                    root.Velocity = _V3zero
                    root.RotVelocity = _V3zero
                    root.AssemblyLinearVelocity = _V3zero
                    root.AssemblyAngularVelocity = _V3zero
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
        end
    end)
end

local function stopAntiRagdoll()
    AntiRagdoll.Enabled = false
    if AntiRagdoll.Connection then
        AntiRagdoll.Connection:Disconnect()
        AntiRagdoll.Connection = nil
    end
    AntiRagdoll.ResetCooldown = 0
end

hubConnect(LP.CharacterAdded, function()
    task.wait(0.5)
    if antiRagdollMode == "on" then
        if AntiRagdoll.Connection then
            AntiRagdoll.Connection:Disconnect()
            AntiRagdoll.Connection = nil
        end
        startAntiRagdoll()
    end
end)

_antiDieEnabled = false
_antiDieSources = { toggle = false, autobat = false }

_antiDie = {
    enabled = false, loop = nil, healthConn = nil, charConn = nil,
    invincibleUntil = 0,
    config = {
        healthThreshold = 50,
        invincibilityFrames = 0.75,
        ragdollProtection = true,
        autoRevive = true,
    },
}

function _antiDie.SuperHeal(hum)
    if not hum or not hum.Parent then return end
    local maxHealth = hum.MaxHealth or 100
    if maxHealth <= 0 or maxHealth == math.huge then maxHealth = 100 end
    pcall(function()
        hum.Health = maxHealth
        if hum.MaxHealth < maxHealth then hum.MaxHealth = maxHealth end
    end)
    _antiDie.invincibleUntil = _tick() + _antiDie.config.invincibilityFrames
    pcall(function()
        local char = hum.Parent
        if not char then return end
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("NumberValue") then
                local name = child.Name:lower()
                if name:find("health") or name:find("hp") or name:find("life") then
                    child.Value = maxHealth
                end
            end
            if child:IsA("BoolValue") and child.Name:lower():find("dead") then
                child.Value = false
            end
        end
    end)
end

function _antiDie.PreventDamage(root, hum)
    if not hum then return end
    if hum.Health < (hum.MaxHealth or 100) then _antiDie.SuperHeal(hum) end
    if _tick() < _antiDie.invincibleUntil then
        if hum.Health < (hum.MaxHealth or 100) then
            hum.Health = hum.MaxHealth or 100
        end
    end
    if _antiDie.config.ragdollProtection then
        local state = hum:GetState()
        if state == Enum.HumanoidStateType.Physics or
           state == Enum.HumanoidStateType.Ragdoll or
           state == Enum.HumanoidStateType.FallingDown or
           state == Enum.HumanoidStateType.Dead then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end)
            _antiDie.SuperHeal(hum)
            if root then
                pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)
            end
        end
    end
    if hum.Health <= 0 then
        _antiDie.SuperHeal(hum)
        pcall(function()
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end)
        if root then
            pcall(function()
                root.CFrame = CFrame.new(root.Position + Vector3.new(0, 2, 0))
                root.AssemblyLinearVelocity = Vector3.zero
            end)
        end
    end
end

function _antiDie.AutoRevive()
    if not _antiDie.config.autoRevive then return end
    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum then return end
    if hum.Health <= 0 then
        _antiDie.SuperHeal(hum)
        pcall(function()
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end)
        if root then
            pcall(function()
                root.CFrame = CFrame.new(root.Position + Vector3.new(0, 3, 0))
                root.AssemblyLinearVelocity = Vector3.zero
            end)
        end
    end
end

function _antiDie.AttachHealth(char)
    if _antiDie.healthConn then _antiDie.healthConn:Disconnect(); _antiDie.healthConn = nil end
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then hum = char and char:WaitForChild("Humanoid", 3) end
    if not hum then return end
    _antiDie.healthConn = hubConnect(hum:GetPropertyChangedSignal("Health"), function()
        if not _antiDie.enabled then return end
        if hum.Health < (hum.MaxHealth or 100) then _antiDie.SuperHeal(hum) end
        if hum.Health <= 0 then _antiDie.AutoRevive() end
    end)
    if hum.Health < (hum.MaxHealth or 100) then _antiDie.SuperHeal(hum) end
end

function _antiDie.StartEngine()
    if _antiDie.enabled and _antiDie.loop then return end
    _antiDie.enabled = true
    _antiDieEnabled = true
    antiDieEnabled = true
    if _antiDie.loop then _antiDie.loop:Disconnect(); _antiDie.loop = nil end
    if _antiDie.healthConn then _antiDie.healthConn:Disconnect(); _antiDie.healthConn = nil end
    _antiDie.loop = hubConnect(RunService.Heartbeat, function()
        if not _antiDie.enabled then return end
        local char = LP.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if not hum then return end
        if hum.Health <= 0 then _antiDie.AutoRevive()
        elseif hum.Health <= _antiDie.config.healthThreshold then _antiDie.SuperHeal(hum)
        elseif hum.Health < (hum.MaxHealth or 100) then _antiDie.SuperHeal(hum) end
        _antiDie.PreventDamage(root, hum)
    end)
    if LP.Character then _antiDie.AttachHealth(LP.Character) end
    if _antiDie.charConn then _antiDie.charConn:Disconnect(); _antiDie.charConn = nil end
    _antiDie.charConn = hubConnect(LP.CharacterAdded, function(char)
        if not _antiDie.enabled then return end
        task.wait(0.05)
        _antiDie.AttachHealth(char)
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then _antiDie.SuperHeal(hum) end
    end)
end

function _antiDie.StopEngine()
    _antiDie.enabled = false
    _antiDieEnabled = false
    antiDieEnabled = false
    if _antiDie.loop then _antiDie.loop:Disconnect(); _antiDie.loop = nil end
    if _antiDie.healthConn then _antiDie.healthConn:Disconnect(); _antiDie.healthConn = nil end
    if _antiDie.charConn then _antiDie.charConn:Disconnect(); _antiDie.charConn = nil end
    pcall(function()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        hum.BreakJointsOnDeath = true
        if hum.MaxHealth == math.huge or hum.MaxHealth <= 0 then
            hum.MaxHealth = 100
            hum.Health = math.min(hum.Health, 100)
        end
    end)
end

function _antiDieSetEnabled(enabled)
    enabled = enabled == true
    if enabled == _antiDieEnabled then return end
    if enabled then
        _antiDie.StartEngine()
    else
        _antiDie.StopEngine()
    end
end

function _antiDieRefresh()
    local manual = _antiDieSources.toggle
    _antiDieSetEnabled(manual or _antiDieSources.autobat)
end

local function setAntiDieSource(source, enabled)
    if _antiDieSources[source] == nil then return end
    _antiDieSources[source] = enabled == true
    _antiDieRefresh()
end

AntiDieModule = {
    enabled = false,
    start = function()
        AntiDieModule.enabled = true
        antiDieEnabled = true
        setAntiDieSource("toggle", true)
    end,
    stop = function()
        AntiDieModule.enabled = false
        antiDieEnabled = false
        setAntiDieSource("toggle", false)
    end,
}

local espEnabled = espEnabled or false
local espBoxEnabled = espBoxEnabled or false
local espLineEnabled = espLineEnabled or false
local function removeOldYOUTESP(root)
    if not root then return end
    local old = root:FindFirstChild("YOUT_PlayerESP_Visual")
    if old then pcall(function() old:Destroy() end) end
end
local oldHui
pcall(function() if type(gethui) == "function" then oldHui = gethui() end end)
local oldCore
pcall(function() oldCore = game:GetService("CoreGui") end)
local oldPlayerGui = LP:FindFirstChildOfClass("PlayerGui")
for _, root in pairs({oldHui, oldCore, oldPlayerGui}) do removeOldYOUTESP(root) end
local ESPState = {}
ESPState.ESPColor = YOUT_DARK_PURPLE
ESPState.ESPEnabled = espEnabled
ESPState.ESPShowBox = espBoxEnabled
ESPState.ESPShowTracer = espLineEnabled
    do
        ESPState.ESPColor = YOUT_DARK_PURPLE
        ESPState.ESPEnabled = espEnabled
        ESPState.ESPShowBox = espBoxEnabled
        if type(ESPState.ESPBoxFill) ~= "number" then ESPState.ESPBoxFill = 0.72 end
        ESPState.ESPShowTracer = espLineEnabled

        local espData = {}
        local espSG = Instance.new("ScreenGui")
        espSG.Name = "YOUT_PlayerESP_Visual"
        espSG.ResetOnSpawn = false
        espSG.IgnoreGuiInset = true
        espSG.DisplayOrder = -1000
        pcall(function() espSG.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
        if not espSG.Parent then espSG.Parent = LP:WaitForChild("PlayerGui") end

        local function attachHL(_, char)
            if not char then return end
            local old = char:FindFirstChild("YOUT_PlayerESP_HL"); if old then old:Destroy() end
            local col = ESPState.ESPColor
            local hl = Instance.new("Highlight")
            hl.Name = "YOUT_PlayerESP_HL"
            hl.FillColor = col; hl.OutlineColor = col
            hl.FillTransparency = 0.4; hl.OutlineTransparency = 1
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            hl.Enabled = ESPState.ESPEnabled
            hl.Adornee = char; hl.Parent = char
            return hl
        end

        local function buildVisuals(player)
            local col = ESPState.ESPColor
            local box = Instance.new("Frame", espSG)
            box.Name = "YOUT_ESP_BOX_" .. player.Name
            box.BackgroundColor3 = col
            box.BackgroundTransparency = 1
            box.BorderSizePixel = 0
            box.Visible = false; box.ZIndex = 9999
            local boxSt = Instance.new("UIStroke", box)
            boxSt.Color = col; boxSt.Thickness = 1.5
            boxSt.Transparency = 0.1
            boxSt.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

            local tracer = Instance.new("Frame", espSG)
            tracer.Name = "YOUT_ESP_TRACER_" .. player.Name
            tracer.AnchorPoint = Vector2.new(0.5, 0.5)
            tracer.BackgroundColor3 = col
            tracer.BackgroundTransparency = 0.05
            tracer.BorderSizePixel = 0; tracer.Visible = false; tracer.ZIndex = 9998

            local offscreen = Instance.new("TextLabel", espSG)
            offscreen.Name = "YOUT_ESP_DIRECTION_" .. player.Name
            offscreen.AnchorPoint = Vector2.new(0.5, 0.5)
            offscreen.Size = UDim2.fromOffset(24, 24)
            offscreen.BackgroundTransparency = 1
            offscreen.Text = utf8.char(0x25B2)
            offscreen.TextColor3 = col
            offscreen.TextStrokeColor3 = Color3.fromRGB(210, 35, 48)
            offscreen.TextStrokeTransparency = 0.1
            offscreen.Font = Enum.Font.GothamBlack
            offscreen.TextSize = 21
            offscreen.Visible = false
            offscreen.ZIndex = 10002

            return box, tracer, offscreen
        end

        local function refreshESPColor(newColor)
            ESPState.ESPColor = newColor
            for _, d in pairs(espData) do
                if d.box then
                    local st = d.box:FindFirstChildOfClass("UIStroke")
                    if st then st.Color = newColor end
                    d.box.BackgroundColor3 = newColor
                end
                if d.tracer then d.tracer.BackgroundColor3 = newColor end
                if d.offscreen then d.offscreen.TextColor3 = newColor end
                if d.hl then d.hl.FillColor = newColor; d.hl.OutlineColor = newColor end
            end
        end
        ESPState.RefreshESPColor = refreshESPColor

        local function createForPlayer(player)
            if player == LP then return end
            if espData[player] then return end
            local box, tracer, offscreen = buildVisuals(player)
            local d = {box=box, tracer=tracer, offscreen=offscreen, hl=nil}
            espData[player] = d
            if player.Character then d.hl = attachHL(player, player.Character) end
            d.charConn = hubConnect(player.CharacterAdded, function(char)
                task.wait(0.4)
                d.hl = attachHL(player, char)
            end)
        end
        local function clearPlayer(player)
            local d = espData[player]; if not d then return end
            if d.charConn then pcall(function() d.charConn:Disconnect() end) end
            for _, key in ipairs({"box", "tracer", "offscreen", "hl"}) do
                if d[key] then pcall(function() d[key]:Destroy() end) end
            end
            espData[player] = nil
        end

        hubConnect(Players.PlayerAdded, createForPlayer)
        hubConnect(Players.PlayerRemoving, clearPlayer)

        hubSpawn(function()
            while espSG.Parent do
                task.wait(2)
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LP then
                        if not espData[p] then
                            pcall(createForPlayer, p)
                        else
                            local d = espData[p]
                            local char = p.Character
                            if char and (not d.hl or d.hl.Parent ~= char) then
                                pcall(function() if d.hl then d.hl:Destroy() end end)
                                d.hl = attachHL(p, char)
                            end
                        end
                    end
                end
            end
        end)

        hubConnect(RunService.RenderStepped, function()
            local cam = workspace.CurrentCamera; if not cam then return end
            local boxOn    = ESPState.ESPShowBox == true
            local tracerOn = ESPState.ESPShowTracer == true
            local on = boxOn or tracerOn
            local viewSize = cam.ViewportSize
            local startX, startY
            local myChar = LP.Character
            local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
            if myHRP then
                local myScr = cam:WorldToViewportPoint(myHRP.Position + Vector3.new(0, -0.5, 0))
                if myScr.Z > 0 then
                    startX = math.clamp(myScr.X, 10, viewSize.X - 10)
                    startY = math.clamp(myScr.Y, 10, viewSize.Y - 10)
                end
            end
            if not startX then startX = viewSize.X / 2; startY = viewSize.Y * 0.85 end

            for player, d in pairs(espData) do
                local char = player.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if not on or not hrp or not hum or hum.Health <= 0 then
                    d.box.Visible = false; d.tracer.Visible = false
                    d.offscreen.Visible = false
                else
                    local topS = cam:WorldToViewportPoint(hrp.Position + Vector3.new(0, 3.2, 0))
                    local botS = cam:WorldToViewportPoint(hrp.Position + Vector3.new(0, -3.0, 0))
                    if topS.Z > 0 then
                        local boxH = math.abs(botS.Y - topS.Y)
                        local boxW = boxH * 0.55
                        local cx = (topS.X + botS.X) / 2
                        local cy = (topS.Y + botS.Y) / 2
                        d.box.Position = UDim2.new(0, cx - boxW/2, 0, cy - boxH/2)
                        d.box.Size = UDim2.new(0, boxW, 0, boxH)
                        d.box.Visible = boxOn
                        local dx, dy = cx - startX, cy - startY
                        local length = math.sqrt(dx*dx + dy*dy)
                        d.tracer.Position = UDim2.new(0, (startX+cx)/2, 0, (startY+cy)/2)
                        d.tracer.Size = UDim2.new(0, length, 0, 1)
                        d.tracer.Rotation = math.deg(math.atan2(dy, dx))
                        d.tracer.Visible = tracerOn
                        d.offscreen.Visible = false
                    else
                        d.box.Visible = false
                        local rootS = cam:WorldToViewportPoint(hrp.Position)
                        local centerX, centerY = viewSize.X * 0.5, viewSize.Y * 0.5
                        local targetX, targetY = rootS.X, rootS.Y
                        if rootS.Z <= 0 then
                            targetX = viewSize.X - targetX
                            targetY = viewSize.Y - targetY
                        end
                        local dx, dy = targetX - centerX, targetY - centerY
                        if math.abs(dx) < 0.001 and math.abs(dy) < 0.001 then dy = -1 end
                        local margin = 30
                        local tx = (centerX - margin) / math.max(math.abs(dx), 0.001)
                        local ty = (centerY - margin) / math.max(math.abs(dy), 0.001)
                        local edgeScale = math.min(tx, ty)
                        local edgeX = centerX + dx * edgeScale
                        local edgeY = centerY + dy * edgeScale
                        local lineDx, lineDy = edgeX - startX, edgeY - startY
                        local length = math.sqrt(lineDx * lineDx + lineDy * lineDy)
                        d.tracer.Position = UDim2.fromOffset((startX + edgeX) * 0.5, (startY + edgeY) * 0.5)
                        d.tracer.Size = UDim2.fromOffset(length, 1)
                        d.tracer.Rotation = math.deg(math.atan2(lineDy, lineDx))
                        d.tracer.Visible = ESPState.ESPShowTracer == true
                        d.offscreen.Position = UDim2.fromOffset(edgeX, edgeY)
                        d.offscreen.Rotation = math.deg(math.atan2(dy, dx)) + 90
                        d.offscreen.Visible = false
                    end
                end
            end
        end)

        ESPState.ESPSetEnabled = function(on)
            ESPState.ESPEnabled = on and true or false
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and not espData[p] then pcall(createForPlayer, p) end
            end
            for _, d in pairs(espData) do
                if d.hl then d.hl.Enabled = ESPState.ESPEnabled end
            end
        end
        ESPState.ESPSetShowTracer = function(on) ESPState.ESPShowTracer = on and true or false end
        ESPState.ESPSetShowBox    = function(on) ESPState.ESPShowBox    = on and true or false end

        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then pcall(createForPlayer, p) end
        end
        ESPState.ESPSetEnabled(espEnabled)
    end

refreshESPThemeColors = function(accent)
    local fn = ESPState.RefreshESPColor
    if fn then pcall(fn, YOUT_DARK_PURPLE) end
end

function toggleESP(on)
    espEnabled = on == true
    if ESPState.ESPSetEnabled then pcall(ESPState.ESPSetEnabled, espEnabled) end
end

function toggleESPBox(on)
    espBoxEnabled = on == true
    if ESPState.ESPSetShowBox then pcall(ESPState.ESPSetShowBox, espBoxEnabled) end
end

function startESPBox()
    toggleESPBox(true)
end

function stopESPBox()
    toggleESPBox(false)
end

function startESPLine()
    espLineEnabled = true
    if ESPState.ESPSetShowTracer then pcall(ESPState.ESPSetShowTracer, true) end
end

function stopESPLine()
    espLineEnabled = false
    if ESPState.ESPSetShowTracer then pcall(ESPState.ESPSetShowTracer, false) end
end

local _enemySpeedAcc = 0
function updateEnemySpeedLabels()
    _enemySpeedAcc = _enemySpeedAcc + 1
    if _enemySpeedAcc < 6 then return end
    _enemySpeedAcc = 0
    local color = YOUT_DARK_PURPLE
    local players = _GetPlayersCached()
    for i = 1, #players do
        local player = players[i]
        if player ~= LP then
            local char = player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local v = hrp.AssemblyLinearVelocity
                local speed = _sqrt(v.X*v.X + v.Z*v.Z)
                local label = enemySpeedLabels[player]
                if not label then
                    local head = char:FindFirstChild("Head")
                    if head then
                        local bb = Instance.new("BillboardGui")
                        bb.Size = UDim2.new(0, 100, 0, 25)
                        bb.StudsOffset = _V3new(0, 5.5, 0)
                        bb.AlwaysOnTop = true
                        bb.Name = "EnemySpeedGui"
                        bb.Parent = head
                        local tl = Instance.new("TextLabel", bb)
                        tl.Size = UDim2.new(1, 0, 1, 0)
                        tl.BackgroundTransparency = 1
                        tl.TextColor3 = color
                        tl.Font = Enum.Font.GothamBold
                        tl.TextScaled = true
                        tl.TextStrokeTransparency = 0.05
                        tl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                        enemySpeedLabels[player] = tl
                        label = tl
                    end
                elseif label.Parent and label.Parent.Parent ~= char then
                    local head = char:FindFirstChild("Head")
                    if head then label.Parent.Parent = head end
                end
                if label then
                    label.Text = string.format("%.1f", speed)
                    if label.TextColor3 ~= color then label.TextColor3 = color end
                end
            else
                local label = enemySpeedLabels[player]
                if label and label.Parent and label.Parent.Parent then label.Parent.Parent = nil end
                enemySpeedLabels[player] = nil
            end
        end
    end
end

function startEnemySpeed()
    if enemySpeedConn then enemySpeedConn:Disconnect() end
    enemySpeedConn = hubConnect(RunService.Heartbeat, updateEnemySpeedLabels)
end

local function getClosestTargetBody()
    local char = LP.Character
    if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local rpos = root.Position
    local closest, minDist = nil, _huge
    local plist = _GetPlayersCached()
    for i = 1, #plist do
        local plr = plist[i]
        if plr ~= LP then
            local c = plr.Character
            if c then
                local tRoot = c:FindFirstChild("HumanoidRootPart")
                if tRoot then
                    local hum = c:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 then
                        local dx = tRoot.Position.X - rpos.X
                        local dy = tRoot.Position.Y - rpos.Y
                        local dz = tRoot.Position.Z - rpos.Z
                        local d = dx*dx + dy*dy + dz*dz
                        if d < minDist then minDist = d; closest = tRoot end
                    end
                end
            end
        end
    end
    return closest
end

local function _bodyLockTick()
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local target = getClosestTargetBody()
    if not target then
        if not hum.AutoRotate then hum.AutoRotate = true end
        return
    end
    local dist = (target.Position - root.Position).Magnitude
    if dist > bodyLockRange then
        if not hum.AutoRotate then hum.AutoRotate = true end
        return
    end
    if hum.AutoRotate then hum.AutoRotate = false end
    local targetVel = target.AssemblyLinearVelocity
    local speed3 = targetVel.Magnitude
    local predictTime = _clamp(speed3 / 80, 0.08, 0.35)
    local predictedPos = target.Position + targetVel * predictTime
    local targetHead = target.Parent and target.Parent:FindFirstChild("Head")
    local targetHeight = targetHead and targetHead.Position.Y or target.Position.Y
    local myHeight = root.Position.Y + (hum.HipHeight or 0)
    local heightDiff = targetHeight - myHeight
    local verticalCorrection = _clamp(heightDiff * 0.15, -1.5, 1.5)
    local flatTarget = _V3new(predictedPos.X, root.Position.Y + verticalCorrection, predictedPos.Z)
    local toPredict = flatTarget - root.Position
    if toPredict.Magnitude > 0.1 then
        local goalCF = _CFlookAt(root.Position, flatTarget)
        local diffCF = root.CFrame:Inverse() * goalCF
        local _, ry, _ = diffCF:ToEulerAnglesXYZ()
        ry = _clamp(ry, -2.5, 2.5)
        root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(_V3new(0, ry * 42, 0))
    end
end

function startBodyLock()
    if _bodyLockConn then _bodyLockConn:Disconnect() end
    local acc = 0
    _bodyLockConn = hubConnect(RunService.Heartbeat, function(dt)
        if not bodyLockEnabled then return end
        if _blSuppressCount > 0 then return end
        acc = acc + dt
        if acc < 0.033 then return end
        acc = 0
        _bodyLockTick()
    end)
end

function stopBodyLock()
    if _bodyLockConn then
        _bodyLockConn:Disconnect()
        _bodyLockConn = nil
    end
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if root then
        root.AssemblyAngularVelocity = _V3zero
        root.AssemblyLinearVelocity = _V3new(root.AssemblyLinearVelocity.X, -0.1, root.AssemblyLinearVelocity.Z)
    end
    local hum2 = c and c:FindFirstChildOfClass("Humanoid")
    if hum2 then hum2.AutoRotate = true end
end

function _suppressBodyLock()
    _blSuppressCount = _blSuppressCount + 1
    if _blSuppressCount == 1 and bodyLockEnabled then
        _blWasEnabled = true
        stopBodyLock()
        if bodyLockSetVisual then bodyLockSetVisual(false) end
        if _blRestoreTimer then
            task.cancel(_blRestoreTimer)
            _blRestoreTimer = nil
        end
    end
end

function _unsuppressBodyLock(delayed)
    if _blSuppressCount > 0 then
        _blSuppressCount = _blSuppressCount - 1
    end
    if _blSuppressCount == 0 and _blWasEnabled then
        _blWasEnabled = false
        if _blRestoreTimer then
            pcall(task.cancel, _blRestoreTimer)
            _blRestoreTimer = nil
        end
        local function restore()
            _blRestoreTimer = nil
            if bodyLockEnabled then
                startBodyLock()
                if bodyLockSetVisual then bodyLockSetVisual(true) end
            end
        end
        if delayed then
            _blRestoreTimer = task.delay(1, restore)
        else
            restore()
        end
    end
end

function setupSpeedIndicator(char)
    local head = char:WaitForChild("Head", 5)
    if not head then return end
    local oldBB = head:FindFirstChild("YOUTSpeedIndicator")
    if oldBB then oldBB:Destroy() end

    local bb = Instance.new("BillboardGui", head)
    bb.Name = "YOUTSpeedIndicator"
    bb.Size = UDim2.fromOffset(200, 58)
    bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.MaxDistance = 0

    local linkLabel = Instance.new("TextLabel", bb)
    linkLabel.Name = "YOUTLinkLabel"
    linkLabel.Size = UDim2.new(1, 0, 0, 28)
    linkLabel.Position = UDim2.new(0, 0, 0, 0)
    linkLabel.BackgroundTransparency = 1
    linkLabel.Text = ".gg/visionhub"
    linkLabel.TextColor3 = YOUT_DARK_PURPLE
    linkLabel.Font = Enum.Font.GothamBlack
    linkLabel.TextSize = 22
    linkLabel.TextXAlignment = Enum.TextXAlignment.Center
    linkLabel.TextYAlignment = Enum.TextYAlignment.Center
    linkLabel.TextStrokeTransparency = 1

    speedLabel = Instance.new("TextLabel", bb)
    speedLabel.Name = "SpeedLabel"
    speedLabel.Size = UDim2.new(1, 0, 0, 30)
    speedLabel.Position = UDim2.new(0, 0, 0, 28)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "Speed : 0.0"
    speedLabel.TextColor3 = YOUT_DARK_PURPLE
    speedLabel.Font = Enum.Font.GothamBlack
    speedLabel.TextSize = 22
    speedLabel.TextXAlignment = Enum.TextXAlignment.Center
    speedLabel.TextYAlignment = Enum.TextYAlignment.Center
    speedLabel.TextStrokeTransparency = 1
end

local unwalkSavedAnimate = nil

function startUnwalk()
    local c = LP.Character
    if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if hum then
        for _, t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop() end
    end
    local anim = c:FindFirstChild("Animate")
    if anim then
        unwalkSavedAnimate = anim:Clone()
        anim:Destroy()
    end
end

function stopUnwalk()
    local c = LP.Character
    if c then
        local existing = c:FindFirstChild("Animate")
        if not existing then
            local src = game:GetService("StarterPlayer"):FindFirstChildOfClass("StarterCharacterScripts")
            local starterAnim = src and src:FindFirstChild("Animate")
            if starterAnim then
                starterAnim:Clone().Parent = c
            elseif unwalkSavedAnimate then
                unwalkSavedAnimate:Clone().Parent = c
            end
        end
    end
    unwalkSavedAnimate = nil
end

function refreshSpeedModeLabel()
    local lagText = laggerCarryToggled and "Carry" or (laggerToggled and "Normal" or "")
    local curText = ""
    if lagText == "" then curText = speedMode and "Carry" or "Normal" end

    local function apply(title, sub, text, row, badge, active)
        if not (title and sub) then return end
        sub.Text = text
        if text == "" then
            title.Position = UDim2.new(0, 56, 0, 0)
            title.Size = UDim2.new(1, -64, 1, 0)
        else
            title.Position = UDim2.new(0, 56, 0, 2)
            title.Size = UDim2.new(1, -64, 0, 18)
        end
        if row then
            row:SetAttribute("YOUTOn", active and true or false)
            YOUT_paintToggleBg(row, badge, active, false)
        end
    end
    apply(modeTitleLbl, modeValLbl, curText, modeRowRef, modeBadgeRef, speedMode == true)
    apply(laggerTitleLbl, laggerValLbl, lagText, laggerRowRef, laggerBadgeRef, lagText ~= "")
end

function resetMovementState()
    refreshSpeedModeLabel()
    if mobSetCarry then mobSetCarry(speedMode) end
    if mobSetLagger1 then mobSetLagger1(laggerToggled) end
    if mobSetLagger2 then mobSetLagger2(laggerCarryToggled) end
end

local function setManualSpeedMode(wantCarry, wantLaggerNormal, wantLaggerCarry)
    speedMode = wantCarry
    laggerToggled = wantLaggerNormal
    laggerCarryToggled = wantLaggerCarry
    resetMovementState()
    applySpeedNow()
    saveAllSettings()
end

function toggleCarryMode()
    if laggerToggled or laggerCarryToggled then
        setManualSpeedMode(true, false, false)
    else
        setManualSpeedMode(not speedMode, false, false)
    end
end

function toggleLaggerCycle()
    if laggerToggled then
        setManualSpeedMode(false, false, true)
    else
        setManualSpeedMode(false, true, false)
    end
end

function setLaggerNormalMode(on)
    setManualSpeedMode(false, on, false)
end

function setLaggerCarryMode(on)
    setManualSpeedMode(false, false, on)
end

function stopAutoLeft()
    autoLeftEnabled = false
    if alConn then alConn:Disconnect(); alConn = nil end
    alPhase = 1
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum:Move(_V3zero, false) end
    end
    if autoLeftSetVisual then autoLeftSetVisual(false) end
    if mobSetAutoLeft then mobSetAutoLeft(false) end
    _unsuppressBodyLock(true)
end

function startAutoLeft()
    if autoRightEnabled then
        autoRightEnabled = false
        stopAutoRight()
        if autoRightSetVisual then autoRightSetVisual(false) end
        if mobSetAutoRight then mobSetAutoRight(false) end
    end
    disableAllAimbots()
    _suppressBodyLock()
    if alConn then alConn:Disconnect() end
    alPhase = 1
    alConn = hubConnect(RunService.Heartbeat, function()
        if not autoLeftEnabled then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        local spd = NS
        if alPhase == 1 then
            local tgt = _V3new(AP.L1.X, root.Position.Y, AP.L1.Z)
            if (tgt - root.Position).Magnitude < 1 then
                alPhase = 2
                local d = AP.L2 - root.Position
                local mv = _V3new(d.X, 0, d.Z).Unit
                hum:Move(mv, false)
                root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                return
            end
            local d = AP.L1 - root.Position
            local mv = _V3new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
        elseif alPhase == 2 then
            local tgt = _V3new(AP.L2.X, root.Position.Y, AP.L2.Z)
            if (tgt - root.Position).Magnitude < 1 then
                hum:Move(_V3zero, false)
                root.AssemblyLinearVelocity = _V3zero
                autoLeftEnabled = false
                if alConn then alConn:Disconnect(); alConn = nil end
                alPhase = 1
                if autoLeftSetVisual then autoLeftSetVisual(false) end
                if mobSetAutoLeft then mobSetAutoLeft(false) end
                _unsuppressBodyLock(true)
                local facePos = _V3new(AP.L_FACE.X, root.Position.Y, AP.L_FACE.Z)
                if (facePos - root.Position).Magnitude > 0.01 then
                    root.CFrame = _CFnew(root.Position, facePos)
                end
                return
            end
            local d = AP.L2 - root.Position
            local mv = _V3new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
        end
    end)
end

function stopAutoRight()
    autoRightEnabled = false
    if arConn then arConn:Disconnect(); arConn = nil end
    arPhase = 1
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum:Move(_V3zero, false) end
    end
    if autoRightSetVisual then autoRightSetVisual(false) end
    if mobSetAutoRight then mobSetAutoRight(false) end
    _unsuppressBodyLock(true)
end

function startAutoRight()
    if autoLeftEnabled then
        autoLeftEnabled = false
        stopAutoLeft()
        if autoLeftSetVisual then autoLeftSetVisual(false) end
        if mobSetAutoLeft then mobSetAutoLeft(false) end
    end
    disableAllAimbots()
    _suppressBodyLock()
    if arConn then arConn:Disconnect() end
    arPhase = 1
    arConn = hubConnect(RunService.Heartbeat, function()
        if not autoRightEnabled then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        local spd = NS
        if arPhase == 1 then
            local tgt = _V3new(AP.R1.X, root.Position.Y, AP.R1.Z)
            if (tgt - root.Position).Magnitude < 1 then
                arPhase = 2
                local d = AP.R2 - root.Position
                local mv = _V3new(d.X, 0, d.Z).Unit
                hum:Move(mv, false)
                root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                return
            end
            local d = AP.R1 - root.Position
            local mv = _V3new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
        elseif arPhase == 2 then
            local tgt = _V3new(AP.R2.X, root.Position.Y, AP.R2.Z)
            if (tgt - root.Position).Magnitude < 1 then
                hum:Move(_V3zero, false)
                root.AssemblyLinearVelocity = _V3zero
                autoRightEnabled = false
                if arConn then arConn:Disconnect(); arConn = nil end
                arPhase = 1
                if autoRightSetVisual then autoRightSetVisual(false) end
                if mobSetAutoRight then mobSetAutoRight(false) end
                _unsuppressBodyLock(true)
                local facePos = _V3new(AP.R_FACE.X, root.Position.Y, AP.R_FACE.Z)
                if (facePos - root.Position).Magnitude > 0.01 then
                    root.CFrame = _CFnew(root.Position, facePos)
                end
                return
            end
            local d = AP.R2 - root.Position
            local mv = _V3new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
        end
    end)
end

local BAT_TOOL_NAMES = {"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}
function ensureBatEquipped()
    local char = LP.Character
    if not char then return nil end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local function isBatTool(tool)
        if not tool or not tool:IsA("Tool") then return false end
        local n = tostring(tool.Name):lower()
        if n:find("bat", 1, true) or n:find("slap", 1, true) or n:find("glove", 1, true) then return true end
        for _, name in ipairs(BAT_TOOL_NAMES) do if tool.Name == name then return true end end
        return false
    end
    for _, ch in ipairs(char:GetChildren()) do if isBatTool(ch) then return ch end end
    local bp = LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")
    if bp and hum then
        for _, name in ipairs(BAT_TOOL_NAMES) do
            local t = bp:FindFirstChild(name)
            if t and t:IsA("Tool") then pcall(function() hum:EquipTool(t) end); return t end
        end
        for _, t in ipairs(bp:GetChildren()) do
            if isBatTool(t) then pcall(function() hum:EquipTool(t) end); return t end
        end
    end
    return nil
end

AIMBOT_SPEED = 58

local BatAim = {
    on = false,
    conn = nil,
    intended = Vector3.zero,
    nextSwingAt = 0,
    target = nil,
}

local function aimEquipBat()
    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    for _, t in ipairs(char:GetChildren()) do
        if t:IsA("Tool") then
            local n = string.lower(t.Name)
            if string.find(n, "bat", 1, true) or string.find(n, "slap", 1, true) then
                return t
            end
        end
    end
    local bat = ensureBatEquipped() or findBat()
    if bat and hum then
        pcall(function() hum:EquipTool(bat) end)
        if bat.Parent ~= char then
            pcall(function() bat.Parent = char end)
        end
    end
    return bat
end

local function swingCurrentBat(char)
    if not autoSwingEnabled then return end
    char = char or LP.Character
    if not char then return end
    local held = char:FindFirstChildOfClass("Tool")
    if held then
        local heldName = string.lower(held.Name)
        if not (string.find(heldName, "bat", 1, true) or string.find(heldName, "slap", 1, true) or string.find(heldName, "glove", 1, true)) then
            return
        end
    end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local bat = findBat()
    if not bat then
        local pack = LP:FindFirstChild("Backpack")
        if pack then
            for _, t in ipairs(pack:GetChildren()) do
                if t:IsA("Tool") and (string.find(string.lower(t.Name), "bat", 1, true) or string.find(string.lower(t.Name), "slap", 1, true)) then
                    pcall(function()
                        if hum then hum:EquipTool(t) else t.Parent = char end
                    end)
                    bat = t
                    break
                end
            end
        end
    end
    if bat and bat:IsA("Tool") then
        pcall(function() bat:Activate() end)
        pcall(function()
            local ev = bat:FindFirstChildWhichIsA("RemoteEvent")
            if ev then ev:FireServer() end
        end)
    end
end

local function isValidAimTarget(root)
    if not root or not root.Parent then return false end
    local hum = root.Parent:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0
end

local function pickAimTarget(me)
    local current = BatAim.target
    local currentDistance = math.huge
    if isValidAimTarget(current) then
        currentDistance = (current.Position - me.Position).Magnitude
    else
        current = nil
    end
    local best, bestDistance = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local root = plr.Character:FindFirstChild("HumanoidRootPart")
            if root and isValidAimTarget(root) then
                local distance = (root.Position - me.Position).Magnitude
                if distance < bestDistance then bestDistance, best = distance, root end
            end
        end
    end
    if current and best and best ~= current and currentDistance - bestDistance < 4 then
        best = current
    end
    BatAim.target = best
    return best
end

local BYPASS_VIS = {track = setmetatable({}, {__mode = "k"}), intended = Vector3.zero, nextSwingAt = 0, lastClean = 0}
local BYPASS_VIS_SAMPLES = 6

local function resetBypassVis()
    BYPASS_VIS.intended = Vector3.zero
    BYPASS_VIS.nextSwingAt = 0
    BYPASS_VIS.track = setmetatable({}, {__mode = "k"})
end

local function bypassTrueVelocity(rootPart, now)
    if not rootPart or not rootPart.Parent then return Vector3.zero end
    local rec = BYPASS_VIS.track[rootPart]
    if not rec then
        rec = {s = {}, vel = Vector3.zero, ready = false}
        BYPASS_VIS.track[rootPart] = rec
    end
    local pos = rootPart.Position
    local last = rec.s[#rec.s]
    if last then
        local ddt = now - last.t
        if ddt > 1 / 240 and ddt < 0.2 then
            local raw = (pos - last.pos) / ddt
            local clamped = Vector3.new(math.clamp(raw.X, -150, 150), math.clamp(raw.Y, -150, 150), math.clamp(raw.Z, -150, 150))
            if rec.ready then rec.vel = rec.vel:Lerp(clamped, 0.5) else rec.vel = clamped; rec.ready = true end
        end
    end
    table.insert(rec.s, {pos = pos, t = now})
    while #rec.s > BYPASS_VIS_SAMPLES do table.remove(rec.s, 1) end
    return rec.vel
end

local function bypassReadVelocity(target, now)
    local raw = target.AssemblyLinearVelocity
    local tracked = bypassTrueVelocity(target, now)
    if not tracked or tracked.Magnitude < 0.5 then
        if raw.Magnitude > 400 then return Vector3.zero end
        return raw
    end
    local diff, rawMag, trackMag = (raw - tracked).Magnitude, raw.Magnitude, tracked.Magnitude
    if rawMag > 250 or diff > math.max(80, trackMag * 1.5) then return tracked end
    return raw
end

local function stepBypassAim(root, hum, target)
    local me, them = root.Position, target.Position
    local speed = tonumber(AIMBOT_SPEED) or 58
    local now = os.clock()
    if now - BYPASS_VIS.lastClean >= 5 then
        BYPASS_VIS.lastClean = now
        for trackedRoot in pairs(BYPASS_VIS.track) do
            if not trackedRoot.Parent then BYPASS_VIS.track[trackedRoot] = nil end
        end
    end
    local targetVel = bypassReadVelocity(target, now)
    local predictPos = them + targetVel * 0.14 + target.CFrame.LookVector * 0.3
    local direction = predictPos - me
    local flat = Vector3.new(direction.X, 0, direction.Z)
    local flatDir = flat.Magnitude > 0.01 and flat.Unit or Vector3.zero
    local yVel = (them.Y + 3.7 - me.Y) * 19.5 + targetVel.Y * 0.8
    if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end
    yVel = math.clamp(yVel, -70, 110)
    local desiredVel = Vector3.new(flatDir.X * speed, yVel, flatDir.Z * speed)
    root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8)
    BYPASS_VIS.intended = desiredVel

    local predictTime = math.clamp(targetVel.Magnitude / 150, 0.05, 0.2)
    local predictedPos = them + targetVel * predictTime
    if (predictedPos - me).Magnitude > 0.1 then
        local rx, ry, rz = (root.CFrame:Inverse() * CFrame.lookAt(me, predictedPos)):ToEulerAnglesXYZ()
        root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(
            math.clamp(rx, -2.5, 2.5) * 42,
            math.clamp(ry, -2.5, 2.5) * 42,
            math.clamp(rz, -2.5, 2.5) * 42
        ))
    end
    local vel = root.AssemblyLinearVelocity
    if math.abs(vel.X) > 350 or math.abs(vel.Z) > 350 then root.AssemblyLinearVelocity = BYPASS_VIS.intended end
    return (root.Position - them).Magnitude <= 8
end

function StopBatAimbot()
    BatAim.on = false
    autoBatEnabled = false
    if BatAim.conn then
        pcall(function() BatAim.conn:Disconnect() end)
        BatAim.conn = nil
    end
    BatAim.target = nil
    resetBypassVis()

    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if hum then pcall(function() hum.AutoRotate = true; hum.PlatformStand = false end) end
    if root then
        pcall(function()
            root.AssemblyAngularVelocity = Vector3.zero
        end)
        HIJACK.easeUntil = os.clock() + 0.25
    end
    if autoBatSetVisual then pcall(autoBatSetVisual, false) end
    if mobSetAutoBat then pcall(mobSetAutoBat, false) end
end

function StartBatAimbot()
    if BatAim.conn then pcall(function() BatAim.conn:Disconnect() end); BatAim.conn = nil end
    BatAim.on = true
    autoBatEnabled = true
    BatAim.intended = Vector3.zero
    BatAim.nextSwingAt = 0
    BatAim.target = nil
    HIJACK.release()
    resetBypassVis()
    pcall(aimEquipBat)

    BatAim.conn = hubConnect(RunService.RenderStepped, function()
        if not BatAim.on or not autoBatEnabled then return end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return end
        if not char:FindFirstChildOfClass("Tool") then pcall(aimEquipBat) end
        local target = pickAimTarget(root)
        if not target then
            hum.AutoRotate = true
            root.AssemblyAngularVelocity = Vector3.zero
            resetBypassVis()
            return
        end
        hum.AutoRotate = false
        local inRange = stepBypassAim(root, hum, target)
        if inRange and autoSwingEnabled and os.clock() >= BYPASS_VIS.nextSwingAt then
            BYPASS_VIS.nextSwingAt = os.clock() + 0.08
            pcall(swingCurrentBat, char)
        end
    end)

    if autoBatSetVisual then pcall(autoBatSetVisual, true) end
    if mobSetAutoBat then pcall(mobSetAutoBat, true) end
end

function disableAutoBat()
    StopBatAimbot()
end

function enableAutoBat()
    if autoLeftEnabled then
        autoLeftEnabled = false
        if autoLeftSetVisual then autoLeftSetVisual(false) end
        stopAutoLeft()
    end
    if autoRightEnabled then
        autoRightEnabled = false
        if autoRightSetVisual then autoRightSetVisual(false) end
        stopAutoRight()
    end
    StartBatAimbot()
end

function findBat()
    local char = LP.Character
    if not char then return nil end
    for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
        local t = char:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    local bp = LP:FindFirstChildOfClass("Backpack")
    if bp then
        for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
            local t = bp:FindFirstChild(name)
            if t and t:IsA("Tool") then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(t) end) end
                return t
            end
        end
    end
    for _, ch in ipairs(char:GetChildren()) do
        if ch:IsA("Tool") and (ch.Name:lower():find("bat") or ch.Name:lower():find("slap")) then
            return ch
        end
    end
    return nil
end

local batApi = {Enabled = false, Connection = nil}
local batDebounce = false
local batLastTrigger = 0
local BAT_TRIGGER_COOLDOWN = 0.1
local BAT_NAMES = {
    "Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap", "Emerald Slap",
    "Ruby Slap", "Dark Matter Slap", "Flame Slap", "Nuclear Slap",
    "Galaxy Slap", "Glitched Slap",
}

local function batFind()
    local character = LP.Character
    if not character then return nil end
    local backpack = LP:FindFirstChildOfClass("Backpack")
    for _, name in ipairs(BAT_NAMES) do
        local tool = character:FindFirstChild(name) or (backpack and backpack:FindFirstChild(name))
        if tool then return tool end
    end
    for _, tool in ipairs(character:GetChildren()) do
        if tool:IsA("Tool") and tool.Name:lower():find("bat") then return tool end
    end
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") and tool.Name:lower():find("bat") then return tool end
        end
    end
    return nil
end

local function batNearest(fromPosition)
    local best, bestDistance = nil, math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
            if root and humanoid and humanoid.Health > 0 then
                local distance = (root.Position - fromPosition).Magnitude
                if distance < bestDistance then bestDistance, best = distance, player end
            end
        end
    end
    return best
end

local function batTrigger()
    if not batApi.Enabled or batDebounce then return end
    local now = os.clock()
    if now - batLastTrigger < BAT_TRIGGER_COOLDOWN then return end
    batDebounce = true
    batLastTrigger = now
    hubSpawn(function()
        local restoreHumanoid = nil
        pcall(function()
            local character = LP.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if not character or not root or not humanoid then return end
            local victim = batNearest(root.Position)
            if not victim then return end
            local tool = batFind()
            if tool and tool.Parent ~= character then
                pcall(function() humanoid:EquipTool(tool) end)
                task.wait(0.02)
            end

            character = LP.Character
            root = character and character:FindFirstChild("HumanoidRootPart")
            humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local victimCharacter = victim.Character
            local victimRoot = victimCharacter and victimCharacter:FindFirstChild("HumanoidRootPart")
            if not character or not root or not humanoid or not victimRoot then return end

            restoreHumanoid = humanoid
            humanoid.AutoRotate = false
            local victimPosition = victimRoot.Position
            local lookAt = Vector3.new(victimPosition.X, root.Position.Y, victimPosition.Z)
            if (lookAt - root.Position).Magnitude > 0.001 then
                pcall(function()
                    root.RotVelocity = Vector3.zero
                    root.AssemblyAngularVelocity = Vector3.zero
                    root.CFrame = CFrame.lookAt(root.Position, lookAt)
                end)
            end
            task.wait(0.03)
            local swing = batFind()
            if swing and swing.Parent == character then
                pcall(function()
                    swing:Activate()
                    local remote = swing:FindFirstChildWhichIsA("RemoteEvent")
                    if remote then remote:FireServer() end
                end)
            end
            task.wait(0.2)
            if root and root.Parent then
                root.RotVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
            end
        end)
        if restoreHumanoid and restoreHumanoid.Parent and not autoBatEnabled then
            pcall(function() restoreHumanoid.AutoRotate = true end)
        end
        batDebounce = false
    end)
end

function batApi.Start()
    batCounterEnabled = true
    batApi.Enabled = true
    if batApi.Connection then return end
    local wasRagdolled = false
    batApi.Connection = hubConnect(RunService.Heartbeat, function()
        if not batApi.Enabled then wasRagdolled = false; return end
        local character = LP.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid then wasRagdolled = false; return end
        local ragdolled = humanoid:GetState() == Enum.HumanoidStateType.Physics
        if ragdolled and not wasRagdolled and not batDebounce then batTrigger() end
        wasRagdolled = ragdolled
    end)
    Conns.batCounter = batApi.Connection
end

function batApi.Stop()
    batCounterEnabled = false
    batApi.Enabled = false
    batDebounce = false
    if batApi.Connection then
        pcall(function() batApi.Connection:Disconnect() end)
        batApi.Connection = nil
    end
    Conns.batCounter = nil
end

function batApi.Pause()
    batApi.Enabled = false
    batDebounce = false
    if batApi.Connection then
        pcall(function() batApi.Connection:Disconnect() end)
        batApi.Connection = nil
    end
    Conns.batCounter = nil
end

function batApi.SetEnabled(on)
    if on then batApi.Start() else batApi.Stop() end
end

function startBatCounter() batApi.Start() end
function stopBatCounter() batApi.Stop() end
function pauseBatCounter() batApi.Pause() end

function findMedusa()
    local c = LP.Character
    if not c then return nil end
    for _, t in ipairs(c:GetChildren()) do
        if t:IsA("Tool") then
            local n = t.Name:lower()
            if n:find("medusa") or n:find("head") or n:find("stone") then return t end
        end
    end
    local bp = LP:FindFirstChild("Backpack")
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") then
                local n = t.Name:lower()
                if n:find("medusa") or n:find("head") or n:find("stone") then return t end
            end
        end
    end
    return nil
end

function useMedusaCounter()
    if medusaDebounce then return end
    if _tick() - medusaLastUsed < MEDUSA_COOLDOWN then return end
    local c = LP.Character
    if not c then return end
    medusaDebounce = true
    local med = findMedusa()
    if not med then medusaDebounce = false; return end
    if med.Parent ~= c then
        local hum2 = c:FindFirstChildOfClass("Humanoid")
        if hum2 then hum2:EquipTool(med) end
    end
    pcall(function() med:Activate() end)
    medusaLastUsed = _tick()
    if BatAim.on then
        task.delay(0.35, function()
            local ch = LP.Character
            local h = ch and ch:FindFirstChildOfClass("Humanoid")
            if BatAim.on and h and med.Parent == ch then pcall(function() h:UnequipTools() end) end
        end)
    end
    medusaDebounce = false
end

function onAnchorChanged(part)
    return hubConnect(part:GetPropertyChangedSignal("Anchored"), function()
        if medusaCounterEnabled and part.Anchored and part.Transparency == 1 then useMedusaCounter() end
    end)
end

function setupMedusaCounter(char)
    for _, c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end
    Conns.anchor = {}
    if not char or not medusaCounterEnabled then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            table.insert(Conns.anchor, onAnchorChanged(part))
        end
    end
    table.insert(Conns.anchor, hubConnect(char.DescendantAdded, function(part)
        if part:IsA("BasePart") then
            table.insert(Conns.anchor, onAnchorChanged(part))
        end
    end))
end

function stopMedusaCounter()
    for _, c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end
    Conns.anchor = {}
end

local DROP_ASCEND_DURATION = 0.2
local DROP_ASCEND_SPEED = 150
local _dropConn = nil

function stopDropBrainrot()
    dropActive = false
    if _dropConn then
        _dropConn:Disconnect()
        _dropConn = nil
    end
    for _, t in ipairs(dropConnections) do
        if type(t) == "thread" then pcall(task.cancel, t)
        elseif type(t) == "RBXScriptConnection" then pcall(t.Disconnect, t) end
    end
    dropConnections = {}
    local c = LP.Character
    if c then
        local root = c:FindFirstChild("HumanoidRootPart")
        if root then root.AssemblyLinearVelocity = _V3zero end
    end
    if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
    if mobSetDropBR then mobSetDropBR(false) end
end

function runDropBrainrot()
    if dropActive then return end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    if dropMode == 1 then
        local speedH = 0
        if root then
            local vel = root.AssemblyLinearVelocity
            speedH = _V3new(vel.X, 0, vel.Z).Magnitude
        end
        local cooldown = (speedH > 5) and 0.6 or 0.25
        if _tick() - lastDropTime < cooldown then return end
        lastDropTime = _tick()
        dropActive = true
        if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
        setDropMobileVisual(true)
        local wasAutoBat = false
        if autoBatEnabled then
            wasAutoBat = true
            disableAutoBat()
            if autoBatSetVisual then autoBatSetVisual(false) end
            if mobSetAutoBat then mobSetAutoBat(false) end
        end
        local function finishDrop(threadRef)
            if threadRef and dropConnections then
                for i = #dropConnections, 1, -1 do
                    if dropConnections[i] == threadRef then
                        table.remove(dropConnections, i)
                        break
                    end
                end
            end
            dropActive = false
            local c = LP.Character
            if c then
                local r = c:FindFirstChild("HumanoidRootPart")
                local h = c:FindFirstChildOfClass("Humanoid")
                if r then
                    r.AssemblyLinearVelocity = _V3zero
                    r.AssemblyAngularVelocity = _V3zero
                    if r.Position.Y < -100 then
                        r.CFrame = _CFnew(r.Position.X, 5, r.Position.Z)
                    end
                    local rp = RaycastParams.new()
                    rp.FilterDescendantsInstances = {c}
                    rp.FilterType = Enum.RaycastFilterType.Exclude
                    local rr = workspace:Raycast(r.Position, _V3new(0, -2000, 0), rp)
                    if rr then
                        local off = (h and h.HipHeight or 2) + (r.Size.Y / 2)
                        r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
                    end
                    if h and h.Health > 0 then h:ChangeState(Enum.HumanoidStateType.Running) end
                end
            end
            if wasAutoBat then
                enableAutoBat()
                if autoBatSetVisual then autoBatSetVisual(true) end
                if mobSetAutoBat then mobSetAutoBat(true) end
            end
            if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
            setDropMobileVisual(false, true)
        end
        local flingThread = nil
        flingThread = hubSpawn(function()
            local startTime = _tick()
            while dropActive and (_tick() - startTime) < 0.25 do
                RunService.Heartbeat:Wait()
                local c = LP.Character
                local r = c and c:FindFirstChild("HumanoidRootPart")
                if not r then break end
                local vel = r.AssemblyLinearVelocity
                vel = _V3new(0, vel.Y, 0)
                r.AssemblyLinearVelocity = vel * 10000 + _V3new(0, 10000, 0)
                RunService.RenderStepped:Wait()
                if r and r.Parent then r.AssemblyLinearVelocity = vel end
                RunService.Stepped:Wait()
                if r and r.Parent then r.AssemblyLinearVelocity = vel + _V3new(0, 0.1, 0) end
            end
            finishDrop(flingThread)
        end)
        table.insert(dropConnections, flingThread)
        task.delay(0.35, function()
            if dropActive then finishDrop(flingThread) end
        end)
        return
    end

    if autoBatEnabled then
        disableAutoBat()
    end
    dropActive = true
    if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
    setDropMobileVisual(true)
    local t0 = _tick()
    if _dropConn then _dropConn:Disconnect() end
    _dropConn = hubConnect(RunService.Heartbeat, function()
        local r = char and char:FindFirstChild("HumanoidRootPart")
        if not r then
            if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
            dropActive = false
            if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
            if mobSetDropBR then mobSetDropBR(false) end
            return
        end
        if _tick() - t0 >= DROP_ASCEND_DURATION then
            if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
            local rp = _RayParams_new()
            rp.FilterDescendantsInstances = {char}
            rp.FilterType = Enum.RaycastFilterType.Exclude
            local rr = workspace:Raycast(r.Position, _V3new(0, -2000, 0), rp)
            if rr then
                local hum2 = char:FindFirstChildOfClass("Humanoid")
                local off = ((hum2 and hum2.HipHeight) or 2) + (r.Size.Y / 2)
                r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
                r.AssemblyLinearVelocity = _V3zero
            end
            dropActive = false
            if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
            setDropMobileVisual(false, true)
            return
        end
        r.Velocity = _V3new(r.Velocity.X, DROP_ASCEND_SPEED, r.Velocity.Z)
    end)
end

function executeDropWithToggle(setVisual)
    if dropActive then return end
    hubSpawn(function()
        if setVisual then setVisual(true) end
        runDropBrainrot()
        while dropActive do task.wait() end
        task.wait(0.1)
        if setVisual then setVisual(false) end
    end)
end

local VisualStrip = {on = false, conns = {}}
VisualStrip.start = function()
    if VisualStrip.on then return end
    VisualStrip.on = true
    for _, conn in ipairs(VisualStrip.conns) do pcall(function() conn:Disconnect() end) end
    VisualStrip.conns = {}

    local function isBrainrotVisual(obj)
        local heldTool = obj:FindFirstAncestorOfClass("Tool")
        if heldTool and LP.Character and obj:IsDescendantOf(LP.Character)
            and LP:GetAttribute("Stealing") == true then
            return true
        end
        for _, player in ipairs(Players:GetPlayers()) do
            if player.Character and obj:IsDescendantOf(player.Character) then return false end
        end
        local current = obj
        local inAnimalPodiums, animatedModel = false, false
        for _ = 1, 10 do
            if not current then break end
            local name = string.lower(current.Name or "")
            if string.find(name, "brainrot", 1, true) then return true end
            if name == "animalpodiums" then inAnimalPodiums = true end
            if current:IsA("Model") and (current:FindFirstChildOfClass("AnimationController")
                or current:FindFirstChildOfClass("Animator")) then
                animatedModel = true
            end
            current = current.Parent
        end
        return inAnimalPodiums and animatedModel
    end

    local function strip(obj)
        if not VisualStrip.on then return end
        pcall(function()
            local brainrotVisual = isBrainrotVisual(obj)
            if obj:IsA("BasePart") then
                if obj:GetAttribute("_YOUTShiny") ~= true then
                    if not brainrotVisual then
                        obj.Material = Enum.Material.SmoothPlastic
                        obj.MaterialVariant = ""
                    end
                    obj.Reflectance = 0
                end
                obj.CastShadow = false
                local partName = string.lower(obj.Name or "")
                if obj:FindFirstChildWhichIsA("Light", true) or string.find(partName, "light", 1, true)
                    or string.find(partName, "lamp", 1, true) then
                    obj.LocalTransparencyModifier = 1
                end
                if obj:FindFirstAncestorOfClass("Accessory") then
                    obj.LocalTransparencyModifier = 1
                end
            elseif obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("CharacterMesh") then
                obj:Destroy()
            elseif obj:IsA("FaceControls") then
                obj:Destroy()
            elseif obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("SurfaceAppearance") then
                if not brainrotVisual then obj:Destroy() end
            elseif obj:IsA("SpecialMesh") then
                if not brainrotVisual then obj.TextureId = "" end
            elseif obj:IsA("Animator") then
                local model = obj:FindFirstAncestorOfClass("Model")
                if not (model and Players:GetPlayerFromCharacter(model)) then
                    for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
                        pcall(function() track:Stop(0); track:AdjustSpeed(0) end)
                    end
                    table.insert(VisualStrip.conns, hubConnect(obj.AnimationPlayed, function(track)
                        if VisualStrip.on then pcall(function() track:Stop(0); track:AdjustSpeed(0) end) end
                    end))
                end
            elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Smoke")
                or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("Highlight") then
                if obj.Name ~= "YOUTESP_HL" then obj:Destroy() end
            elseif obj:IsA("Light") then
                local sourcePart = obj:FindFirstAncestorWhichIsA("BasePart")
                if sourcePart then sourcePart.LocalTransparencyModifier = 1 end
                obj:Destroy()
            elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
                obj.Image = ""
            elseif obj:IsA("Sky") or obj:IsA("Atmosphere") or obj:IsA("Clouds") then
                if not obj:GetAttribute("_YOUTSky") then obj:Destroy() end
            elseif obj:IsA("PostEffect") then
                if string.sub(obj.Name, 1, 7) ~= "YOUTShiny" and not (skyTheme ~= "OFF" and obj:IsA("SunRaysEffect")) then
                    obj:Destroy()
                end
            end
        end)
    end

    pcall(function()
        if skyTheme == "OFF" then
            Lighting.GlobalShadows = false
            Lighting.EnvironmentDiffuseScale = 0
            Lighting.EnvironmentSpecularScale = 0
            Lighting.FogStart = 1e9
            Lighting.FogEnd = 1e9
        end
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            terrain.Decoration = false
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            terrain.WaterTransparency = 1
        end
        for _, effect in ipairs(Lighting:GetDescendants()) do strip(effect) end
    end)

    hubSpawn(function()
        for index, obj in ipairs(workspace:GetDescendants()) do
            if not VisualStrip.on then return end
            strip(obj)
            if index % 200 == 0 then task.wait() end
        end
    end)
    table.insert(VisualStrip.conns, hubConnect(workspace.DescendantAdded, function(obj)
        task.defer(strip, obj)
    end))
    table.insert(VisualStrip.conns, hubConnect(Lighting.DescendantAdded, function(obj)
        task.defer(strip, obj)
    end))
end

VisualStrip.stop = function()
    VisualStrip.on = false
    for _, conn in ipairs(VisualStrip.conns or {}) do pcall(function() conn:Disconnect() end) end
    VisualStrip.conns = {}
end
function enablePotatoGraphics()
    potatoGraphicsEnabled = true
    pcall(VisualStrip.start)
end
function disablePotatoGraphics()
    potatoGraphicsEnabled = false
    pcall(VisualStrip.stop)
end
local _alSaved = setmetatable({}, { __mode = "k" })
local _alAnimators = setmetatable({}, { __mode = "k" })
local _alStoppedTracks = setmetatable({}, { __mode = "k" })
local _alGeneration = 0
local _alConns = {}
local _alLightOrig = nil
local _alRunning = false

local AL_LOW_FLAGS = {
    {"DFIntClusterSenderMaxJoinBandwidthBps", "2100000000"},
    {"DFIntClusterSenderMaxUpdateBandwidthBps", "2100000000"},
    {"DFIntServerFramesBetweenJoins", "1"},
    {"DFIntRaknetBandwidthInfluxHundredthsPercentageV2", "10000"},
    {"DFIntConnectionMTUSize", "1400"},
    {"FIntRakNetResendBufferArrayLength", "1024"},
    {"DFIntRakNetNakResendDelayMsMax", "1"},
    {"DFIntWaitOnUpdateNetworkLoopEndedMS", "100"},
    {"DFIntWaitOnRecvFromLoopEndedMS", "100"},
    {"DFIntLargePacketQueueSizeCutoffMB", "1000"},
    {"DFIntSendRakNetStatsInterval", "2147483647"},
    {"DFIntRakNetLoopMs", "1"},
    {"DFIntRakNetSelectTimeoutMs", "1"},
    {"DFIntNetworkClusterPacketCacheNumParallelTasks", "8"},
    {"DFIntReplicationDataCacheNumParallelTasks", "8"},
    {"DFIntMegaReplicatorNumParallelTasks", "16"},
    {"DFIntMaxProcessPacketsStepsPerCyclic", "512"},
    {"DFIntMaxProcessPacketsStepsAccumulated", "0"},
    {"DFIntMaxProcessPacketsJobScaling", "1000"},
    {"DFIntClientPacketMaxFrameMicroseconds", "200000"},
    {"DFIntClientPacketExcessMicroseconds", "10000"},
    {"DFIntClientPacketMinMicroseconds", "1"},
    {"DFIntClientPacketMaxDelayMs", "1"},
    {"DFIntMaxWaitTimeBeforeForcePacketProcessMS", "1"},
    {"DFIntMaxFrameBufferSize", "4"},
    {"DFIntBufferCompressionThreshold", "100"},
    {"DFIntOverrideISRReplicatorStepBandwidthBytes", "131072"},
    {"DFIntTaskSchedulerJobInitThreads", "8"},
    {"DFIntTaskSchedulerJobInGameThreads", "8"},
    {"FIntTaskSchedulerAutoThreadLimit", "16"},
    {"FIntTaskSchedulerAsyncTasksMinimumThreadCount", "4"},
    {"DFIntRuntimeConcurrency", "16"},
    {"FIntSimWorldTaskQueueParallelTasks", "20"},
    {"DFIntHttpBatchLimit", "256"},
    {"FIntHttpBatchLimit", "256"},
    {"DFIntHttpCurlConnectionCacheSize", "512"},
    {"FIntDefaultMeshCacheSizeMB", "512"},
    {"DFIntMemCacheMaxCapacityMB", "256"},
    {"DFIntNumAssetsMaxToPreload", "1"},
    {"DFFlagEnableSoundPreloading", "false"},
    {"FFlagSlimContentProvider", "true"},
    {"DFFlagDebugSkipMeshVoxelizer", "true"},
    {"DFFlagTextureQualityOverrideEnabled", "true"},
    {"DFIntTextureQualityOverride", "0"},
    {"FIntDebugTextureManagerSkipMips", "7"},
    {"DFIntDebugLimitMinTextureResolutionWhenSkipMips", "8"},
    {"FFlagTM2SkipMipsForUnstreamable2", "true"},
    {"DFFlagDoNotSkipMipsBasedOnSystemMemoryPS", "true"},
    {"FFlagRenderUseTextureManager224", "false"},
    {"DFIntDebugFRMQualityLevelOverride", "1"},
    {"DFFlagDebugPauseVoxelizer", "true"},
    {"FFlagFastGPULightCulling3", "true"},
    {"FIntRenderLocalLightFadeInMs", "0"},
    {"FIntRenderLocalLightUpdatesMax", "1"},
    {"FIntRenderShadowmapBias", "0"},
    {"FIntSSAOMipLevels", "0"},
    {"FIntDebugForceMSAASamples", "1"},
    {"FIntDebugFRMOptionalMSAALevelOverride", "0"},
    {"FIntRobloxGuiBlurIntensity", "0"},
    {"FIntFRMMinGrassDistance", "0"},
    {"FIntFRMMaxGrassDistance", "0"},
    {"DFFlagCoreScriptTelemetry2", "false"},
    {"DFFlagBrowserTrackerIdTelemetryEnabled", "false"},
    {"FFlagPerfDataOnTelemetryV2", "false"},
    {"FFlagSendRenderFidelityTelemetry2", "false"},
    {"FFlagEnableTelemetryServiceMemoryCPUInfo", "false"},
    {"DFIntTelemetryProfilerHundredthsPercentage", "0"},
    {"FIntTelemetryProfilerFrequency", "0"},
    {"FIntPerformanceTelemetryQueueProcessLimit", "0"},
    {"DFIntContentProviderPreloadHangTelemetryHundredthsPercentage", "0"},
}

local function _alApplyLowFlags()
    local setter = setfflag or set_fflag
    local getter = getfflag or get_fflag
    if type(setter) ~= "function" then return end
    for _, flag in ipairs(AL_LOW_FLAGS) do
        local canSet = true
        if type(getter) == "function" then
            local ok, current = pcall(getter, flag[1])
            canSet = ok and current ~= nil
        end
        if canSet then pcall(setter, flag[1], tostring(flag[2])) end
    end
end

local function _alSaveLighting()
    if _alLightOrig then return end
    _alLightOrig = {
        Brightness = Lighting.Brightness,
        ClockTime = Lighting.ClockTime,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        Ambient = Lighting.Ambient,
        GlobalShadows = Lighting.GlobalShadows,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
        FogStart = Lighting.FogStart,
        FogEnd = Lighting.FogEnd,
    }
end

local function _alApplyLowPermanentSettings()
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    pcall(function()
        UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
    end)
    pcall(function()
        if skyTheme == "OFF" then
            Lighting.GlobalShadows = false
            Lighting.EnvironmentDiffuseScale = 0
            Lighting.EnvironmentSpecularScale = 0
            Lighting.FogStart = 0
            Lighting.FogEnd = 1e10
        end
    end)
    pcall(function()
        local atmosphere = skyTheme == "OFF" and Lighting:FindFirstChildOfClass("Atmosphere")
        if atmosphere then
            atmosphere.Density = 0
            atmosphere.Glare = 0
            atmosphere.Haze = 0
        end
    end)
    pcall(function()
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            terrain.Decoration = false
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            local clouds = skyTheme == "OFF" and terrain:FindFirstChildOfClass("Clouds")
            if clouds then clouds.Enabled = false end
        end
    end)
end

local function _alChange(object, property, value)
    pcall(function()
        local original = object[property]
        if original == value then return end
        object[property] = value
        local bucket = _alSaved[object]
        if not bucket then bucket = {}; _alSaved[object] = bucket end
        if not bucket[property] then bucket[property] = { value = original } end
    end)
end

local function _alIsProtectedVisual(object)
    if object:GetAttribute("_YOUTShiny") == true then return true end
    if skyTheme ~= "OFF" and (object:IsA("Sky") or object:IsA("Atmosphere") or object:IsA("Clouds") or object:IsA("SunRaysEffect")) then
        return true
    end
    local tagged = object
    while tagged and tagged ~= Lighting do
        if tagged:GetAttribute("_YOUTSky") == true then return true end
        tagged = tagged.Parent
    end
    local char = LP.Character
    if char and (object == char or object:IsDescendantOf(char)) then return true end
    local parent = object
    while parent and parent ~= workspace do
        if parent:IsA("LayerCollector") or parent:IsA("GuiObject") or parent:IsA("GuiBase2d") then
            return true
        end
        local name = parent.Name or ""
        if name:match("^YOUT") then
            return true
        end
        parent = parent.Parent
    end
    return false
end

function applyAntiLagDerender(obj)
    pcall(function()
        if not _alRunning then return end
        if _alIsProtectedVisual(obj) then return end

        if obj:IsA("Terrain") then
            _alChange(obj, "Decoration", false)
            _alChange(obj, "WaterWaveSize", 0)
            _alChange(obj, "WaterWaveSpeed", 0)
            _alChange(obj, "WaterReflectance", 0)
            _alChange(obj, "WaterTransparency", 1)
        end
        if obj:IsA("BasePart") then
            _alChange(obj, "Material", Enum.Material.Plastic)
            _alChange(obj, "MaterialVariant", "")
            _alChange(obj, "Reflectance", 0)
            _alChange(obj, "CastShadow", false)
            if obj:IsA("MeshPart") then
                _alChange(obj, "TextureID", "")
                _alChange(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
                _alChange(obj, "DoubleSided", false)
            elseif obj:IsA("PartOperation") then
                _alChange(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
            end
        elseif obj:IsA("SpecialMesh") then
            _alChange(obj, "TextureId", "")
        elseif obj:IsA("SurfaceAppearance") then
            _alChange(obj, "Parent", nil)
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            _alChange(obj, "Transparency", 1)
            _alChange(obj, "Texture", "")
        elseif obj:IsA("ParticleEmitter") then
            _alChange(obj, "Enabled", false)
            _alChange(obj, "Rate", 0)
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Trail") then
            _alChange(obj, "Enabled", false)
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke")
            or obj:IsA("Sparkles") or obj:IsA("Light") or obj:IsA("PostEffect")
            or obj:IsA("Clouds") then
            _alChange(obj, "Enabled", false)
        elseif obj:IsA("Atmosphere") then
            _alChange(obj, "Density", 0)
            _alChange(obj, "Haze", 0)
            _alChange(obj, "Glare", 0)
        elseif obj:IsA("Sky") then
            for _, face in ipairs({"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp","SunTextureId","MoonTextureId"}) do
                _alChange(obj, face, "")
            end
            _alChange(obj, "StarCount", 0)
            _alChange(obj, "CelestialBodiesShown", false)
        elseif obj:IsA("Shirt") then
            _alChange(obj, "ShirtTemplate", "")
        elseif obj:IsA("Pants") then
            _alChange(obj, "PantsTemplate", "")
        elseif obj:IsA("ShirtGraphic") then
            _alChange(obj, "Graphic", "")
        elseif obj:IsA("Animator") then
            if not _alAnimators[obj] then
                local char = LP.Character
                if not (char and obj:IsDescendantOf(char)) then
                    _alAnimators[obj] = true
                    local token = _alGeneration
                    local ok, conn = pcall(function()
                        return hubConnect(obj.AnimationPlayed, function(track)
                            if not _alRunning or _alGeneration ~= token then return end
                            task.defer(function()
                                if _alRunning and _alGeneration == token then
                                    pcall(function() track:Stop(0) end)
                                end
                            end)
                        end)
                    end)
                    if ok then table.insert(_alConns, conn) end
                    pcall(function()
                        for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
                            if track.IsPlaying then
                                _alStoppedTracks[track] = {
                                    animator = obj,
                                    time = track.TimePosition,
                                    speed = track.Speed,
                                }
                                track:Stop(0)
                            end
                        end
                    end)
                end
            end
        end
    end)
end

function enableAntiLag()
    if _alRunning then return end
    _alRunning = true
    antiLagEnabled = true
    _alGeneration = _alGeneration + 1
    local token = _alGeneration

    _alSaveLighting()
    _alApplyLowFlags()
    _alApplyLowPermanentSettings()

    for _, delaySeconds in ipairs({2, 6, 12, 20}) do
        task.delay(delaySeconds, function()
            if _alRunning and _alGeneration == token then
                _alApplyLowFlags()
            end
        end)
    end

    pcall(function() game:GetService("ReplicatedFirst"):RemoveDefaultLoadingScreen() end)

    table.insert(_alConns, hubConnect(workspace.DescendantAdded, function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then
                pcall(applyAntiLagDerender, obj)
            end
        end)
    end))
    table.insert(_alConns, hubConnect(Lighting.DescendantAdded, function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then
                pcall(applyAntiLagDerender, obj)
            end
        end)
    end))

    local function walkBatched(roots, apply, shouldContinue)
        hubSpawn(function()
            local pending = {}
            for _, root in ipairs(roots) do
                if root then
                    local ok, children = pcall(function() return root:GetChildren() end)
                    if ok then for _, c in ipairs(children) do table.insert(pending, c) end end
                end
            end
            while #pending > 0 and _alRunning and _alGeneration == token and shouldContinue() do
                local deadline = os.clock() + 0.0008
                while #pending > 0 and os.clock() < deadline do
                    local obj = table.remove(pending)
                    pcall(apply, obj)
                    local ok, children = pcall(function() return obj:GetChildren() end)
                    if ok then for _, c in ipairs(children) do table.insert(pending, c) end end
                end
                RunService.Heartbeat:Wait()
            end
        end)
    end

    walkBatched({workspace, Lighting}, applyAntiLagDerender, function()
        return _alRunning and _alGeneration == token
    end)
end

function disableAntiLag()
    if not _alRunning then
        antiLagEnabled = false
        return
    end
    _alRunning = false
    antiLagEnabled = false
    _alGeneration = _alGeneration + 1

    for _, conn in ipairs(_alConns) do pcall(function() conn:Disconnect() end) end
    _alConns = {}

    for object, properties in pairs(_alSaved) do
        for property, original in pairs(properties) do
            pcall(function() object[property] = original.value end)
        end
    end
    _alSaved = setmetatable({}, { __mode = "k" })
    _alAnimators = setmetatable({}, { __mode = "k" })

    for track, state in pairs(_alStoppedTracks) do
        pcall(function()
            if state.animator.Parent and not track.IsPlaying then
                track:Play(0, 1, state.speed)
                track.TimePosition = state.time
            end
        end)
    end
    _alStoppedTracks = setmetatable({}, { __mode = "k" })

    if _alLightOrig then
        pcall(function()
            Lighting.Brightness = _alLightOrig.Brightness
            Lighting.ClockTime = _alLightOrig.ClockTime
            Lighting.OutdoorAmbient = _alLightOrig.OutdoorAmbient
            Lighting.Ambient = _alLightOrig.Ambient
            Lighting.GlobalShadows = _alLightOrig.GlobalShadows
            Lighting.EnvironmentDiffuseScale = _alLightOrig.EnvironmentDiffuseScale
            Lighting.EnvironmentSpecularScale = _alLightOrig.EnvironmentSpecularScale
            Lighting.FogStart = _alLightOrig.FogStart
            Lighting.FogEnd = _alLightOrig.FogEnd
        end)
        _alLightOrig = nil
    end
    if potatoGraphicsEnabled then task.defer(enablePotatoGraphics) end
    if skyTheme ~= "OFF" then pcall(applyCustomSky, skyTheme) end
end

function enableFov()
    fovEnabled = true
    local cam = workspace.CurrentCamera
    if cam and origFOV == nil then origFOV = cam.FieldOfView or 70 end
    if cam then cam.FieldOfView = FOV_VALUE end
    if fovConn then return end
    fovConn = hubConnect(RunService.RenderStepped, function()
        if not fovEnabled then
            if fovConn then fovConn:Disconnect(); fovConn = nil end
            return
        end
        local currentCamera = workspace.CurrentCamera
        if currentCamera then
            if origFOV == nil then origFOV = currentCamera.FieldOfView or 70 end
            if currentCamera.FieldOfView ~= FOV_VALUE then currentCamera.FieldOfView = FOV_VALUE end
        end
    end)
end

function disableFov()
    fovEnabled = false
    if fovConn then fovConn:Disconnect(); fovConn = nil end
    local cam = workspace.CurrentCamera
    if cam then cam.FieldOfView = origFOV or 70 end
    origFOV = nil
end

SKY_PRESETS_LIST = {"OFF","Crimson","Neon City","Amethyst","Golden Hour","Frost Moon","Rose Gold","Abyss","Matrix","Candy","Retro Sun","Night","Aurora","Sunset","Galaxy","Cyber","Sakura","Pink Night","Blood Moon","Emerald Dawn","Volcanic","Arctic","Midnight Ocean","Vaporwave","Toxic","Solar Eclipse","Hellscape","Heaven","Storm","Sunrise","Deep Space","Lavender Dream","Inferno","Mint Sky"}

SKY_PRESETS = {
    ["OFF"]={kind="off"},
    ["Crimson"]={clock=21,brightness=1.8,ambient={105,25,35},outAmb={125,35,45},sky={stars=2600,moon=20,sun=0,moonTex=true},atm={dens=0.55,color={190,40,55},decay={95,12,24},glare=0.8,haze=2.0},clouds={cover=0.45,dens=0.5,color={110,28,38}}},
    ["Neon City"]={clock=21.5,brightness=2.5,ambient={35,65,115},outAmb={45,80,135},sky={stars=1800,moon=12},atm={dens=0.42,color={70,130,255},decay={210,30,210},glare=2.4,haze=2.2},clouds={cover=0.4,dens=0.55,color={120,90,200}}},
    ["Amethyst"]={clock=19.5,brightness=2.3,ambient={95,65,145},outAmb={120,85,170},sky={stars=3200,moon=18,sun=0,moonTex=true},atm={dens=0.48,color={170,100,255},decay={75,40,150},glare=1.1,haze=1.7}},
    ["Golden Hour"]={clock=17.2,brightness=3.0,ambient={185,135,75},outAmb={205,150,85},sky={stars=0,sun=22,moon=0},atm={dens=0.4,color={255,190,95},decay={255,120,45},glare=2.2,haze=1.8},clouds={cover=0.5,dens=0.45,color={255,210,145}}},
    ["Frost Moon"]={clock=0.5,brightness=1.8,ambient={80,105,145},outAmb={95,120,165},sky={stars=6500,moon=28,sun=0,moonTex=true},atm={dens=0.45,color={125,185,255},decay={45,80,145},glare=0.6,haze=1.4},clouds={cover=0.35,dens=0.4,color={180,220,255}}},
    ["Rose Gold"]={clock=18,brightness=2.6,ambient={170,95,115},outAmb={195,120,140},sky={stars=300,sun=17,moon=0},atm={dens=0.42,color={255,170,185},decay={175,70,95},glare=1.7,haze=1.9},clouds={cover=0.55,dens=0.5,color={255,205,195}}},
    ["Abyss"]={clock=1,brightness=1.1,ambient={25,35,75},outAmb={30,45,90},sky={stars=9000,moon=16,sun=0,moonTex=true},atm={dens=0.28,color={30,60,150},decay={5,10,45},glare=0.2,haze=0.4}},
    ["Matrix"]={clock=2,brightness=1.7,ambient={35,100,50},outAmb={45,115,60},sky={stars=2400,moon=10,sun=0},atm={dens=0.5,color={70,210,95},decay={20,95,35},glare=1.7,haze=2.1},clouds={cover=0.55,dens=0.7,color={35,125,65}}},
    ["Candy"]={clock=14,brightness=3.4,ambient={180,135,195},outAmb={205,155,215},sky={stars=1200,moon=0,sun=12},atm={dens=0.35,color={255,170,220},decay={125,210,255},glare=1.8,haze=1.5},clouds={cover=0.6,dens=0.45,color={250,220,255}}},
    ["Retro Sun"]={clock=16.5,brightness=2.6,ambient={180,95,155},outAmb={205,110,170},sky={stars=0,sun=24,moon=0},atm={dens=0.46,color={255,150,95},decay={125,45,180},glare=2.5,haze=2.4},clouds={cover=0.4,dens=0.5,color={255,185,125}}},
    ["Night"]={clock=22,brightness=2,ambient={110,100,130},outAmb={120,110,140},sky={stars=4000,moon=18,sun=0,moonTex=true},atm={dens=0.45,color={120,60,180},decay={60,20,100},glare=0.5,haze=1.2}},
    ["Aurora"]={clock=14,brightness=3,ambient={150,120,150},outAmb={160,130,150},atm={dens=0.55,color={255,80,200},decay={255,20,150},glare=2.5,haze=3},clouds={cover=0.7,dens=0.7,color={255,240,250}}},
    ["Sunset"]={clock=17.2,brightness=2.5,ambient={170,120,100},outAmb={180,130,110},sky={stars=0,sun=25,moon=0},atm={dens=0.5,color={255,130,60},decay={255,80,30},glare=2,haze=2.5},clouds={cover=0.55,dens=0.55,color={255,200,140}}},
    ["Galaxy"]={clock=0,brightness=1.5,ambient={70,60,100},outAmb={80,70,110},sky={stars=10000,moon=30,sun=0},atm={dens=0.15,color={40,20,80},decay={20,10,50},glare=0.3,haze=0.5}},
    ["Cyber"]={clock=21,brightness=2.2,ambient={90,130,170},outAmb={100,140,180},sky={stars=2000,moon=12},atm={dens=0.4,color={0,200,255},decay={150,0,255},glare=2,haze=2},clouds={cover=0.4,dens=0.6,color={100,200,255}}},
    ["Sakura"]={clock=11,brightness=3.5,ambient={170,150,160},outAmb={180,160,170},sky={sun=8},atm={dens=0.3,color={255,200,220},decay={255,170,200},glare=1,haze=1.5},clouds={cover=0.6,dens=0.4,color={255,250,252}}},
    ["Pink Night"]={clock=23,brightness=2.2,ambient={120,60,110},outAmb={140,70,120},sky={stars=5000,moon=22,sun=0,moonTex=true},atm={dens=0.5,color={255,80,180},decay={140,30,100},glare=0.7,haze=1.4},clouds={cover=0.3,dens=0.5,color={180,90,150}}},
    ["Blood Moon"]={clock=22.5,brightness=1.6,ambient={130,40,40},outAmb={150,50,50},sky={stars=1500,moon=28,sun=0,moonTex=true},atm={dens=0.6,color={220,30,30},decay={120,10,10},glare=1.4,haze=2},clouds={cover=0.5,dens=0.7,color={120,30,30}}},
    ["Emerald Dawn"]={clock=6.5,brightness=2.8,ambient={130,170,140},outAmb={140,180,150},sky={sun=18,moon=0,stars=0},atm={dens=0.4,color={80,200,140},decay={40,150,90},glare=1.8,haze=2.2},clouds={cover=0.5,dens=0.5,color={200,255,220}}},
    ["Volcanic"]={clock=19,brightness=2,ambient={180,80,40},outAmb={200,90,50},sky={stars=200,sun=12,moon=0},atm={dens=0.75,color={255,60,0},decay={180,20,0},glare=3,haze=3.5},clouds={cover=0.8,dens=0.9,color={120,40,20}}},
    ["Arctic"]={clock=9,brightness=3.2,ambient={200,220,235},outAmb={210,230,245},sky={sun=10,stars=0,moon=0},atm={dens=0.3,color={180,220,255},decay={140,200,240},glare=1.5,haze=1.8},clouds={cover=0.7,dens=0.6,color={250,253,255}}},
    ["Midnight Ocean"]={clock=1.5,brightness=1.7,ambient={60,90,130},outAmb={70,100,140},sky={stars=6000,moon=24,sun=0,moonTex=true},atm={dens=0.5,color={20,60,140},decay={10,30,90},glare=0.6,haze=1.5}},
    ["Vaporwave"]={clock=19.5,brightness=2.4,ambient={180,120,200},outAmb={190,130,210},sky={stars=1000,moon=14},atm={dens=0.45,color={255,100,220},decay={120,60,255},glare=2.2,haze=2.4},clouds={cover=0.55,dens=0.55,color={200,150,255}}},
    ["Toxic"]={clock=13,brightness=2.5,ambient={140,180,80},outAmb={150,190,90},atm={dens=0.55,color={100,220,40},decay={60,150,20},glare=1.8,haze=2.6},clouds={cover=0.65,dens=0.7,color={180,255,120}}},
    ["Solar Eclipse"]={clock=12,brightness=0.9,ambient={50,40,60},outAmb={60,50,70},sky={stars=3500,sun=22,moon=0},atm={dens=0.5,color={255,140,40},decay={30,20,40},glare=2.8,haze=1.8}},
    ["Hellscape"]={clock=18,brightness=1.8,ambient={200,60,30},outAmb={220,70,40},sky={stars=100,sun=30,moon=0},atm={dens=0.85,color={255,30,0},decay={120,0,0},glare=3.5,haze=4},clouds={cover=0.95,dens=0.95,color={80,20,10}}},
    ["Heaven"]={clock=12,brightness=4,ambient={240,235,210},outAmb={250,245,220},sky={sun=16,moon=0,stars=0},atm={dens=0.25,color={255,250,220},decay={255,240,200},glare=3,haze=1.5},clouds={cover=0.85,dens=0.5,color={255,255,255}}},
    ["Storm"]={clock=15,brightness=1.4,ambient={90,90,110},outAmb={100,100,120},sky={stars=0,sun=6,moon=0},atm={dens=0.65,color={80,90,120},decay={40,50,80},glare=0.5,haze=3},clouds={cover=0.95,dens=0.95,color={60,65,80}}},
    ["Sunrise"]={clock=6.2,brightness=2.8,ambient={220,180,130},outAmb={230,190,140},sky={sun=22,stars=0,moon=0},atm={dens=0.45,color={255,180,100},decay={255,140,80},glare=2.4,haze=2.2},clouds={cover=0.4,dens=0.4,color={255,220,180}}},
    ["Deep Space"]={clock=0,brightness=1,ambient={30,25,50},outAmb={40,35,60},sky={stars=15000,moon=0,sun=0},atm={dens=0.08,color={15,5,40},decay={5,0,20},glare=0.2,haze=0.3}},
    ["Lavender Dream"]={clock=18.5,brightness=2.6,ambient={180,160,220},outAmb={190,170,230},sky={stars=800,moon=16,sun=0},atm={dens=0.4,color={200,160,255},decay={160,120,220},glare=1.4,haze=1.8},clouds={cover=0.55,dens=0.5,color={220,200,255}}},
    ["Inferno"]={clock=17.5,brightness=2.2,ambient={220,100,40},outAmb={235,110,50},sky={sun=26,moon=0,stars=0},atm={dens=0.6,color={255,90,20},decay={200,40,0},glare=3,haze=3.2},clouds={cover=0.7,dens=0.7,color={200,80,40}}},
    ["Mint Sky"]={clock=10,brightness=3.2,ambient={180,230,210},outAmb={190,240,220},sky={sun=10},atm={dens=0.32,color={150,255,210},decay={100,220,180},glare=1.6,haze=1.6},clouds={cover=0.55,dens=0.45,color={240,255,250}}},
}

local function _vC3(t) return Color3.fromRGB(t[1], t[2], t[3]) end

function _v4mpClearSky()
    for _, child in ipairs(Lighting:GetChildren()) do
        if child:GetAttribute("_YOUTSky") then
            child:Destroy()
        end
    end
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        for _, child in ipairs(terrain:GetChildren()) do
            if child:GetAttribute("_YOUTSky") then
                child:Destroy()
            end
        end
    end
end

function applyCustomSky(mode)
    local preset = SKY_PRESETS[mode]
    if not preset then return false end
    _v4mpClearSky()
    if preset.kind == "off" then
        Lighting.ClockTime = 14
        Lighting.Brightness = 2
        Lighting.OutdoorAmbient = Color3.fromRGB(35, 8, 12)
        Lighting.Ambient = Color3.fromRGB(35, 8, 12)
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = true
        skyTheme = "OFF"
        return true
    end
    Lighting.FogStart = 0
    Lighting.FogEnd = 100000
    Lighting.FogColor = Color3.fromRGB(55, 10, 15)
    Lighting.ColorShift_Top = Color3.fromRGB(0,0,0)
    Lighting.ColorShift_Bottom = Color3.fromRGB(0,0,0)
    Lighting.GlobalShadows = true
    Lighting.ClockTime = preset.clock or 14
    Lighting.Brightness = preset.brightness or 2
    if preset.outAmb then Lighting.OutdoorAmbient = _vC3(preset.outAmb) end
    if preset.ambient then Lighting.Ambient = _vC3(preset.ambient) end
    if preset.sky then
        local skyInst = Instance.new("Sky")
        skyInst:SetAttribute("_YOUTSky", true)
        if preset.sky.stars then skyInst.StarCount = preset.sky.stars end
        if preset.sky.moon then skyInst.MoonAngularSize = preset.sky.moon end
        if preset.sky.sun then skyInst.SunAngularSize = preset.sky.sun end
        if preset.sky.moonTex then skyInst.MoonTextureId = "rbxasset://sky/moon.jpg" end
        skyInst.Parent = Lighting
    end
    if preset.atm then
        local atm = Instance.new("Atmosphere")
        atm:SetAttribute("_YOUTSky", true)
        atm.Density = preset.atm.dens or 0.3
        atm.Color = _vC3(preset.atm.color)
        atm.Decay = _vC3(preset.atm.decay)
        atm.Glare = preset.atm.glare or 1
        atm.Haze = preset.atm.haze or 1
        atm.Parent = Lighting
    end
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if preset.clouds and terrain then
        local clouds = Instance.new("Clouds")
        clouds:SetAttribute("_YOUTSky", true)
        clouds.Cover = preset.clouds.cover or 0.5
        clouds.Density = preset.clouds.dens or 0.5
        clouds.Color = _vC3(preset.clouds.color)
        clouds.Parent = terrain
    end
    skyTheme = mode
    return true
end

local shinyModeEnabled = false
local function getYOUTShinyState()
    local state = rawget(_G, "__YOUTShiny")
    if type(state) ~= "table" then
        state = {shinyEnabled = false, runtimeOn = false, shinyConns = {}, shinyOriginals = {}}
        _G.__YOUTShiny = state
    end
    if type(state.shinyConns) ~= "table" then state.shinyConns = {} end
    if type(state.shinyOriginals) ~= "table" then state.shinyOriginals = {} end
    return state
end
local _youtShinyState = getYOUTShinyState()
for _, conn in ipairs(_youtShinyState.shinyConns) do pcall(function() conn:Disconnect() end) end
for obj, saved in pairs(_youtShinyState.shinyOriginals) do
    pcall(function()
        obj.Material = saved.Material
        obj.Reflectance = saved.Reflectance
        obj.CastShadow = saved.CastShadow
    end)
end
_youtShinyState.shinyConns = {}
_youtShinyState.shinyOriginals = {}
_youtShinyState.shinyEnabled = false
_youtShinyState.runtimeOn = false
for _, effectName in ipairs({"YOUTShinyBloom", "YOUTShinySunRays", "YOUTShinyColorCorrection"}) do
    local effect = Lighting:FindFirstChild(effectName)
    if effect then pcall(function() effect:Destroy() end) end
end
local function youtShinyEffect(className, name)
    local inst = Lighting:FindFirstChild(name)
    if inst and not inst:IsA(className) then pcall(function() inst:Destroy() end); inst = nil end
    if not inst then
        inst = Instance.new(className)
        inst.Name = name
        inst.Parent = Lighting
    end
    return inst
end
local function applyYOUTShinyEffects()
    local bloom = youtShinyEffect("BloomEffect", "YOUTShinyBloom")
    bloom.Intensity, bloom.Size, bloom.Threshold, bloom.Enabled = 1.6, 52, 0.75, true
    local rays = youtShinyEffect("SunRaysEffect", "YOUTShinySunRays")
    rays.Intensity, rays.Spread, rays.Enabled = 0.55, 1, true
    local correction = youtShinyEffect("ColorCorrectionEffect", "YOUTShinyColorCorrection")
    correction.Saturation, correction.Contrast, correction.Brightness, correction.Enabled = 0.9, 0.22, 0.07, true
end
local function startYOUTShiny()
    local state = _youtShinyState
    shinyModeEnabled = true
    state.shinyEnabled = true
    if state.runtimeOn then pcall(applyYOUTShinyEffects); return end
    state.runtimeOn = true
    local function shinePart(obj)
        pcall(function()
            if not obj:IsA("BasePart") then return end
            state.shinyOriginals[obj] = state.shinyOriginals[obj]
                or {Material = obj.Material, Reflectance = obj.Reflectance, CastShadow = obj.CastShadow}
            obj.Material = Enum.Material.SmoothPlastic
            obj.Reflectance = 0.75
            obj.CastShadow = false
            obj:SetAttribute("_YOUTShiny", true)
        end)
    end
    for _, obj in ipairs(workspace:GetDescendants()) do shinePart(obj) end
    for _, conn in ipairs(state.shinyConns) do pcall(function() conn:Disconnect() end) end
    state.shinyConns = {}
    table.insert(state.shinyConns, hubConnect(workspace.DescendantAdded, function(obj)
        if state.shinyEnabled then shinePart(obj) end
    end))
    pcall(applyYOUTShinyEffects)
end
local function stopYOUTShiny()
    local state = _youtShinyState
    shinyModeEnabled = false
    state.shinyEnabled = false
    state.runtimeOn = false
    for _, conn in ipairs(state.shinyConns) do pcall(function() conn:Disconnect() end) end
    state.shinyConns = {}
    for obj, saved in pairs(state.shinyOriginals) do
        pcall(function()
            obj.Material = saved.Material
            obj.Reflectance = saved.Reflectance
            obj.CastShadow = saved.CastShadow
            obj:SetAttribute("_YOUTShiny", nil)
        end)
    end
    state.shinyOriginals = {}
    for _, name in ipairs({"YOUTShinyBloom", "YOUTShinySunRays", "YOUTShinyColorCorrection"}) do
        local inst = Lighting:FindFirstChild(name)
        if inst then pcall(function() inst:Destroy() end) end
    end
end

function applyHideButtons(state)
    hideButtonsEnabled = state == true

    if MobilePanel then
        MobilePanel.Enabled = not hideButtonsEnabled
        for _, child in ipairs(MobilePanel:GetChildren()) do
            if child:IsA("GuiObject") then child.Visible = not hideButtonsEnabled end
        end
    end
end

function toggleHideButtons(on)
    applyHideButtons(on)
    if setHideButtonsVisual then setHideButtonsVisual(on) end
    saveAllSettings(true)
end

-- Fondo de las toggles del menu: transparente + morado oscuro
YOUT_TOGGLE_OFF_COLOR = Color3.fromRGB(32, 18, 56)
YOUT_TOGGLE_OFF_TRANSP = 0.62
YOUT_TOGGLE_ON_COLOR = Color3.fromRGB(86, 40, 158)
YOUT_TOGGLE_ON_TRANSP = 0.28
function YOUT_paintToggleBg(row, badge, on, instant)
    if not row then return end
    local color = on and YOUT_TOGGLE_ON_COLOR or YOUT_TOGGLE_OFF_COLOR
    local transp = on and YOUT_TOGGLE_ON_TRANSP or YOUT_TOGGLE_OFF_TRANSP
    local stroke = row:FindFirstChildOfClass("UIStroke")
    local strokeColor = on and Color3.fromRGB(150, 95, 235) or Color3.fromRGB(80, 48, 130)
    local strokeTransp = on and 0.35 or 0.7
    if instant then
        row.BackgroundColor3 = color
        row.BackgroundTransparency = transp
        if stroke then stroke.Enabled = true; stroke.Color = strokeColor; stroke.Transparency = strokeTransp end
        if badge then
            badge.BackgroundColor3 = on and Color3.fromRGB(110, 60, 200) or YOUT_TOGGLE_OFF_COLOR
            badge.BackgroundTransparency = on and 0.35 or 0.7
        end
        return
    end
    local info = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    TS:Create(row, info, {BackgroundColor3 = color, BackgroundTransparency = transp}):Play()
    if stroke then
        stroke.Enabled = true
        TS:Create(stroke, info, {Color = strokeColor, Transparency = strokeTransp}):Play()
    end
    if badge then
        TS:Create(badge, info, {
            BackgroundColor3 = on and Color3.fromRGB(110, 60, 200) or YOUT_TOGGLE_OFF_COLOR,
            BackgroundTransparency = on and 0.35 or 0.7,
        }):Play()
    end
end

function paintFloatingBtn(btnFrame, active)
    if not btnFrame then return end
    local bg     = btnFrame:FindFirstChild("BtnGrad")
    local label  = btnFrame:FindFirstChild("TextLabel")
    local stroke = btnFrame:FindFirstChildOfClass("UIStroke")
    local info = TweenInfo.new(0.16, Enum.EasingStyle.Quint)

    if bg then
        bg.Rotation = 135
        if active then
            -- ENCENDIDO: morado oscuro
            bg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(122, 52, 205)),
                ColorSequenceKeypoint.new(0.55, Color3.fromRGB(88, 34, 158)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(52, 18, 98)),
            })
        else
            -- APAGADO: negro
            bg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(24, 20, 30)),
                ColorSequenceKeypoint.new(0.55, Color3.fromRGB(10, 9, 14)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(2, 2, 5)),
            })
        end
    end

    btnFrame.BackgroundColor3 = active and Color3.fromRGB(88, 34, 158) or Color3.fromRGB(10, 9, 14)

    if label then
        label.Font = Enum.Font.GothamBlack
        TS:Create(label, info, {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        local ls = label:FindFirstChildOfClass("UIStroke")
        if ls then ls.Transparency = 1 end
    end

    if stroke then
        if active then
            TS:Create(stroke, info, {Color = Color3.fromRGB(176, 108, 255), Thickness = 1.8, Transparency = 0.05}):Play()
        else
            TS:Create(stroke, info, {Color = Color3.fromRGB(80, 35, 112), Thickness = 1.15, Transparency = 0.2}):Play()
        end
    end
end

function applyFloatingButtonScale()
    for _, uiScale in ipairs(_floatingUIScales) do
        if uiScale and uiScale.Parent then
            uiScale.Scale = floatingButtonScale
        end
    end
    if MobilePanel and getDefaultButtonPosition then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") and not savedButtonPositions[btn.Name] then
                local x, y = getDefaultButtonPosition(btn.Name)
                btn.Position = UDim2.new(0, x, 0, y)
            end
        end
    end
end

local function drag(f, dragZoneHeight, ignoreLock)
    local dn, ds, sp, di = false, nil, nil, nil
    local endConn = nil
    local mover = newSmoothMover(f)
    local zone = dragZoneHeight or 99999
    local baseHeight = f.Size.Y.Offset
    local function stopDrag()
        local wasDragging = dn
        dn = false
        di = nil
        if endConn then
            endConn:Disconnect()
            endConn = nil
        end
        mover.stop()
        if wasDragging then task.defer(saveAllSettings) end
    end
    hubConnect(f.InputBegan, function(i)
        if uiLocked and not ignoreLock then return end
        if _isDraggingButton then return end
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            local framePos = f.AbsolutePosition
            local ratio = baseHeight > 0 and f.AbsoluteSize.Y / baseHeight or 1
            if i.Position.Y > framePos.Y + zone * ratio then return end
            dn = true; ds = i.Position; sp = f.Position
            if endConn then endConn:Disconnect() end
            endConn = hubConnect(i.Changed, function()
                if i.UserInputState == Enum.UserInputState.End then stopDrag() end
            end)
        end
    end)
    hubConnect(f.InputEnded, function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            stopDrag()
        end
    end)
    hubConnect(UIS.InputEnded, function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            stopDrag()
        end
    end)
    hubConnect(f.InputChanged, function(i)
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then di = i end
    end)
    hubConnect(UIS.InputChanged, function(i)
        if i == di and dn then
            if uiLocked and not ignoreLock then stopDrag(); return end
            if _isDraggingButton then return end
            if not ds or not sp then return end
            local nX = sp.X.Offset + (i.Position.X - ds.X)
            local nY = sp.Y.Offset + (i.Position.Y - ds.Y)
            mover.move(sp.X.Scale, nX, sp.Y.Scale, nY)
        end
    end)
end

local _speedEngine = { started = false, conn = nil, signal = nil }
do
    local _ok, _sig = pcall(function() return RunService.PreSimulation end)
    _speedEngine.signal = (_ok and _sig) or RunService.Heartbeat
end

local function _spd_isRagdollState(hum)
    if not hum then return true end
    local st = hum:GetState()
    return hum.PlatformStand or st == Enum.HumanoidStateType.Physics
        or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown
end

local function _spd_getTargetSpeed()
    if laggerCarryToggled then return LAGGER_CARRY_SPEED end
    if laggerToggled then return LAGGER_SPEED end
    if speedMode then return CS end
    return NS
end

local function _spd_resetMovement()
    HIJACK.release()
    HIJACK.lastStep = nil
    lastMoveDir = _V3zero
    _easedSpeed = nil
    _youtEngineSpeed = 0
    HIJACK.v = _V3new(0, HIJACK.v.Y or 0, 0)
end

local function _spd_step()
    local character = LP.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then _youtEngineSpeed = 0; HIJACK.release(); return end
    if autoBatEnabled or autoLeftEnabled or autoRightEnabled or dropActive then
        _spd_resetMovement()
        return
    end
    if _spd_isRagdollState(humanoid) then
        _spd_resetMovement()
        return
    end
    local move = humanoid.MoveDirection
    local selectedSpeed = math.clamp(tonumber(_spd_getTargetSpeed()) or 0, 0, 10000)
    if move.Magnitude > 0.05 and selectedSpeed > 0 then
        _applyVelocitySpeed(move, selectedSpeed, root)
    else
        lastMoveDir = _V3zero
        _applyVelocitySpeed(nil, 1, root)
    end
end

local function _spd_stop()
    if _speedEngine.conn then
        _speedEngine.conn:Disconnect()
        _speedEngine.conn = nil
    end
    _spd_resetMovement()
end

local function _spd_start()
    _spd_stop()
    _speedEngine.started = true
    _speedEngine.conn = hubConnect(_speedEngine.signal, _spd_step)
end

local function _spd_applyNow()
    local character = LP.Character
    local hum = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 or _spd_isRagdollState(hum) then return end
    local direction = hum.MoveDirection.Magnitude > 0.05 and hum.MoveDirection or nil
    _applyVelocitySpeed(direction, _spd_getTargetSpeed(), root)
end

applySpeedNow = _spd_applyNow

_spd_start()

hubConnect(LP.CharacterAdded, function()
    task.wait(0.5)
    _spd_resetMovement()
    _spd_start()
end)
hubConnect(LP.CharacterRemoving, function()
    _spd_stop()
end)

local enemyPartLists = setmetatable({}, {__mode = "k"})

local function trackEnemyParts(character)
    local list = enemyPartLists[character]
    if list then return list end
    list = {}
    enemyPartLists[character] = list
    local function add(instance)
        if instance:IsA("BasePart") then
            list[#list + 1] = instance
            if instance.CanCollide then instance.CanCollide = false end
        end
    end
    for _, instance in ipairs(character:GetDescendants()) do add(instance) end
    hubConnect(character.DescendantAdded, add)
    return list
end

local function disableEnemyCollisions()
    for _, plr in ipairs(_GetPlayersCached()) do
        if plr ~= LP and plr.Character then
            local list = trackEnemyParts(plr.Character)
            local index = 1
            while index <= #list do
                local part = list[index]
                if part.Parent then
                    if part.CanCollide then part.CanCollide = false end
                    index = index + 1
                else
                    table.remove(list, index)
                end
            end
        end
    end
end

local _ragdollStealConn = nil
function setupMovementAndIndicators(char)
    if steppedConn then steppedConn:Disconnect(); steppedConn = nil end
    if movementLoop then movementLoop:Disconnect(); movementLoop = nil end

    if _ragdollStealConn then _ragdollStealConn:Disconnect(); _ragdollStealConn = nil end
    local humForRagdoll = char:WaitForChild("Humanoid", 5)
    if humForRagdoll then
        _ragdollStealConn = hubConnect(humForRagdoll.StateChanged, function(_, new)
            if new == Enum.HumanoidStateType.Ragdoll and resetAutoStealState then
                pcall(resetAutoStealState)
                if updateProgressBarVisibility then updateProgressBarVisibility() end
            end
        end)
    end

    steppedConn = hubConnect(_speedEngine.signal, disableEnemyCollisions)

    local lastDisplayedSpeed = nil
    movementLoop = hubConnect(RunService.RenderStepped, function()
        local char2 = LP.Character
        if not char2 then return end
        local hum = char2:FindFirstChildOfClass("Humanoid")
        local hrp = char2:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return end
        if not autoBatEnabled and not autoLeftEnabled and not autoRightEnabled then
            if _isRagdollState(hum) then
                lastMoveDir = _V3zero
            else
                local md = hum.MoveDirection
                if md.Magnitude > 0 then
                    lastMoveDir = md
                end
            end
        end
        if speedLabel then
            local shown = _floor((_youtEngineSpeed or 0) * 10 + 0.5)
            if shown ~= lastDisplayedSpeed then
                lastDisplayedSpeed = shown
                speedLabel.Text = string.format("Speed : %.1f", shown / 10)
            end
        end
    end)
    setupSpeedIndicator(char)
    startEnemySpeed()
end

function toggleLockUI(state)
    if state == nil then uiLocked = not uiLocked else uiLocked = state end
    -- Guarda inmediatamente la ubicación actual antes de aplicar el bloqueo.
    -- Así el panel y los botones permanecen exactamente donde los dejó el usuario.
    if uiLocked and type(buildConfigTable) == "function" then
        pcall(function() buildConfigTable() end)
    end
    if setLockUIVisual then setLockUIVisual(uiLocked) end
    if type(saveAllSettings) == "function" then saveAllSettings(true) end
end

function disableAllAimbots()
    if autoBatEnabled then
        disableAutoBat()
        if autoBatSetVisual then autoBatSetVisual(false) end
        if mobSetAutoBat then mobSetAutoBat(false) end
    end
end

local _saveQueued = false
local function resolveYOUTFileApi()
    local readFn = type(readfile) == "function" and readfile or nil
    local writeFn = type(writefile) == "function" and writefile or nil
    return readFn, writeFn
end

local function youtFileExists(path)
    local readFn = resolveYOUTFileApi()
    if not readFn then return false end
    local ok, data = pcall(readFn, path)
    return ok and type(data) == "string"
end

function buildConfigTable()
    local config = {
        normalSpeed = NS, carrySpeed = CS,
        laggerSpeed1 = LAGGER_SPEED, laggerSpeed2 = LAGGER_CARRY_SPEED,
        stealRadius = CONFIG.STEAL_RANGE,
        autoStealEnabled = CONFIG.AUTO_STEAL_ENABLED == true,
        antiRagdollMode = antiRagdollMode, antiDieEnabled = antiDieEnabled,
        medusaCounterEnabled = medusaCounterEnabled, batCounterEnabled = batCounterEnabled,
        infJumpEnabled = infJumpEnabled, autoSwingEnabled = autoSwingEnabled,
        laggerToggled = laggerToggled, laggerCarryToggled = laggerCarryToggled, speedMode = speedMode,
        autoBatEnabled = autoBatEnabled, autoLeftEnabled = autoLeftEnabled, autoRightEnabled = autoRightEnabled,
        bodyLockEnabled = bodyLockEnabled, bodyLockRange = bodyLockRange,
        unwalkEnabled = unwalkEnabled, dropMode = dropMode, animPack = currentAnimPack,
        aimbotSpeed = AIMBOT_SPEED,
        fovEnabled = fovEnabled, shinyModeEnabled = shinyModeEnabled,
        uiScale = uiScaleValue,
        autoStealScale = autoStealScaleValue,
        espEnabled = espEnabled,
        espBoxEnabled = espBoxEnabled,
        espLineEnabled = espLineEnabled,
        hideButtons = hideButtonsEnabled,
        antiLag = antiLagEnabled, potatoGraphics = potatoGraphicsEnabled, skyTheme = skyTheme, mobileButtonPositions = savedButtonPositions,
        dropBrainrotKey = {kb = KB.DropBrainrot.kb and KB.DropBrainrot.kb.Name, gp = KB.DropBrainrot.gp and KB.DropBrainrot.gp.Name},
        autoLeftKey = {kb = KB.AutoLeft.kb and KB.AutoLeft.kb.Name, gp = KB.AutoLeft.gp and KB.AutoLeft.gp.Name},
        autoRightKey = {kb = KB.AutoRight.kb and KB.AutoRight.kb.Name, gp = KB.AutoRight.gp and KB.AutoRight.gp.Name},
        autoBatKey = {kb = KB.AutoBat.kb and KB.AutoBat.kb.Name, gp = KB.AutoBat.gp and KB.AutoBat.gp.Name},
        tpFloorKey = {kb = KB.TPFloor.kb and KB.TPFloor.kb.Name, gp = KB.TPFloor.gp and KB.TPFloor.gp.Name},
        carryToggleKey = {kb = KB.CarryToggle.kb and KB.CarryToggle.kb.Name, gp = KB.CarryToggle.gp and KB.CarryToggle.gp.Name},
        laggerModeKey = {kb = KB.LaggerMode.kb and KB.LaggerMode.kb.Name, gp = KB.LaggerMode.gp and KB.LaggerMode.gp.Name},
        instaResetKey = {kb = KB.InstaReset.kb and KB.InstaReset.kb.Name, gp = KB.InstaReset.gp and KB.InstaReset.gp.Name},
        ctrlGuiKey = {kb = KB.CtrlGui.kb and KB.CtrlGui.kb.Name, gp = KB.CtrlGui.gp and KB.CtrlGui.gp.Name},
        instaResetPos = instaResetFloatingPos,
        progressBarPos = savedProgressBarPos, lockUI = uiLocked,
        floatingButtonScale = floatingButtonScale,
        bodyType = bodyTypeValue, cosmetic = cosmeticValue, outfitIndex = currentOutfitIndex, themeColor = currentColorTheme,
        batSkin = VisionSkins and VisionSkins.Get("sword") or "Off",
        medusaSkin = VisionSkins and VisionSkins.Get("medusa") or "Off",
    }
    if main then
        local basePos = mainOriginalPosition or main.Position
        config.mainPosition = {
            XScale = basePos.X.Scale,
            XOffset = basePos.X.Offset,
            YScale = basePos.Y.Scale,
            YOffset = basePos.Y.Offset,
        }
    end
    if pbFrame then
        config.progressBarPos = {XScale = pbFrame.Position.X.Scale, XOffset = pbFrame.Position.X.Offset, YScale = pbFrame.Position.Y.Scale, YOffset = pbFrame.Position.Y.Offset}
    end
    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") then
                savedButtonPositions[btn.Name] = {
                    X = btn.Position.X.Offset, Y = btn.Position.Y.Offset,
                    XScale = btn.Position.X.Scale, YScale = btn.Position.Y.Scale,
                }
            end
        end
        config.mobileButtonPositions = savedButtonPositions
    end
    return config
end

local function writeSettingsNow()
    local _, writeFn = resolveYOUTFileApi()
    if not writeFn then return false end
    local built, config = pcall(buildConfigTable)
    if not built then return false end
    config.userId = LP.UserId
    local encodedOk, json = pcall(function() return HS:JSONEncode(config) end)
    if not encodedOk then return false end
    if json == _lastSavedJSON then return true end
    local ok = pcall(function() writeFn(CONFIG_FILE, json) end)
    if ok then _lastSavedJSON = json end
    return ok
end

local function refreshSavedValueOutlines()
    if not gui then return end
    pcall(function()
        for _, obj in ipairs(gui:GetDescendants()) do
            if obj:IsA("TextBox") or (obj:IsA("TextLabel") and obj.Text:match("^%s*[-+]?%d[%d%.]*%s*$")) then
                obj.TextColor3 = Color3.fromRGB(255, 255, 255)
                obj.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
                obj.TextStrokeTransparency = 1
                local outline = obj:FindFirstChildOfClass("UIStroke")
                if obj:IsA("TextBox") and outline then
                    outline.Color = Color3.fromRGB(255, 255, 255)
                    outline.Transparency = 1
                    outline.Thickness = 1.4
                end
            end
        end
    end)
end

-- ===================== SKINS DE BATE Y MEDUSA (portadas de Kill Hub) =====================
VisionSkins = (function()
    if type(_G.__VisionSkinsStop) == "function" then pcall(_G.__VisionSkinsStop) end

    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local ContentProvider = game:GetService("ContentProvider")
    local LP = Players.LocalPlayer

    local S = {
        sword = "Off", medusa = "Off", generation = 0, views = {},
        options = {
            sword = {"Off", "Minecraft", "Default", "Abyss Blue", "Venom Green",
                "Royal Gold", "Velvet Rose", "Crimson Night", "RGB", "Katana", "Scythe", "Ban Hammer"},
            medusa = {"Off", "Bomb", "Skull", "Golden Eagle"},
        },
    }
    local LEGACY_SWORD = {
        ["Minecraft"] = true, ["Default"] = true, ["Abyss Blue"] = true, ["Venom Green"] = true,
        ["Royal Gold"] = true, ["Velvet Rose"] = true, ["Crimson Night"] = true, ["RGB"] = true,
    }

    local function isBatTool(tool)
        if not tool or not tool:IsA("Tool") then return false end
        local name = tool.Name:lower()
        return name:find("bat", 1, true) ~= nil or name:find("slap", 1, true) ~= nil
    end

    -- ---------- Skins de espada "legacy" (Minecraft, Default, colores, RGB) ----------
    local currentSwordSkin = "Off"
    local swordSkinConnections = {}
    local swordRGBConnection = nil
    local SWORD_SKIN_ASSET_ID = "rbxassetid://18566246244"
    local M4LWARE_SWORD_SOUND = "rbxassetid://5713085119"
    local MINECRAFT_SWORD_SOUND = "rbxassetid://118575666646840"
    local SWORD_POSITION_OFFSET = CFrame.new(-0.02, -0.52, -0.2)
    local SWORD_ROTATION_OFFSET = CFrame.Angles(math.rad(45), math.rad(0), math.rad(5))
    local SWORD_FINAL_SCALE = 2
    local SWORD_COLORS = {
        ["Abyss Blue"] = Color3.fromRGB(0, 40, 150),
        ["Venom Green"] = Color3.fromRGB(20, 255, 50),
        ["Royal Gold"] = Color3.fromRGB(255, 200, 0),
        ["Velvet Rose"] = Color3.fromRGB(220, 20, 100),
        ["Crimson Night"] = Color3.fromRGB(90, 0, 20),
    }
    local SWORD_SKIN_SOUNDS = {
        Minecraft = MINECRAFT_SWORD_SOUND,
    }
    local cachedSwordVisualPart = nil
    local cachedSwordSoundId = nil
    local swordAssetRetryAt = 0

    local function loadSwordAsset()
        if cachedSwordVisualPart then return true end
        if tick() < swordAssetRetryAt then return false end
        swordAssetRetryAt = tick() + 2
        pcall(function()
            local objects = game:GetObjects(SWORD_SKIN_ASSET_ID)
            if type(objects) == "table" and #objects > 0 then
                local model = objects[1]
                cachedSwordVisualPart = model:IsA("BasePart") and model or model:FindFirstChildWhichIsA("BasePart", true)
                local embeddedSound = model:FindFirstChildWhichIsA("Sound", true)
                if embeddedSound and embeddedSound.SoundId and embeddedSound.SoundId ~= "" then
                    cachedSwordSoundId = embeddedSound.SoundId
                end
            end
        end)
        return cachedSwordVisualPart ~= nil
    end
    task.spawn(loadSwordAsset)

    local function setSwordPartColor(visual, color)
        if not visual or not color then return end
        visual.Color = color
        if visual:IsA("UnionOperation") then visual.UsePartColor = true end
        local sm = visual:FindFirstChildWhichIsA("SpecialMesh")
        if sm then sm.VertexColor = Vector3.new(color.R, color.G, color.B) end
    end

    local function clearSwordSkinVisual(tool)
        if not tool then return end
        local conns = swordSkinConnections[tool]
        if conns then
            if type(conns) == "table" then
                for _, conn in ipairs(conns) do pcall(function() conn:Disconnect() end) end
            else
                pcall(function() conns:Disconnect() end)
            end
            swordSkinConnections[tool] = nil
        end
        for _, sound in ipairs(tool:GetDescendants()) do
            if sound:IsA("Sound") and (sound.Name == "KillHubSwordSkinSound" or sound.Name == "KillHubWeaponSwing") then
                sound:Destroy()
            end
        end
        for _, name in ipairs({"KillHubMinecraftSword", "KillHubSwordAuraVisual"}) do
            local old = tool:FindFirstChild(name)
            if old then old:Destroy() end
        end
        local handle = tool:FindFirstChild("Handle")
        if handle and handle:GetAttribute("KillHubSwordOldTransparency") ~= nil then
            handle.Transparency = handle:GetAttribute("KillHubSwordOldTransparency")
            handle.LocalTransparencyModifier = handle:GetAttribute("KillHubSwordOldLocalTransparency") or 0
            handle:SetAttribute("KillHubSwordOldTransparency", nil)
            handle:SetAttribute("KillHubSwordOldLocalTransparency", nil)
        end
    end

    local function prepareSwordHandle(tool)
        local handle = tool and tool:FindFirstChild("Handle")
        if not handle or not handle:IsA("BasePart") then return nil end
        if handle:GetAttribute("KillHubSwordOldTransparency") == nil then
            handle:SetAttribute("KillHubSwordOldTransparency", handle.Transparency)
            handle:SetAttribute("KillHubSwordOldLocalTransparency", handle.LocalTransparencyModifier)
        end
        return handle
    end

    local function addSwordBlock(folder, handle, size, offset, color)
        local p = Instance.new("Part")
        p.Name = "Pixel"
        p.Size = size
        p.Color = color
        p.Material = Enum.Material.SmoothPlastic
        p.CanCollide = false
        p.CanTouch = false
        p.CanQuery = false
        p.Massless = true
        p.CastShadow = false
        p.CFrame = handle.CFrame * offset
        p.Parent = folder
        local weld = Instance.new("WeldConstraint")
        weld.Part0 = handle
        weld.Part1 = p
        weld.Parent = p
        return p
    end

    local function applyMinecraftSwordVisual(tool, handle)
        local folder = Instance.new("Folder")
        folder.Name = "KillHubMinecraftSword"
        folder.Parent = tool
        local cyan = Color3.fromRGB(61, 214, 205)
        local light = Color3.fromRGB(112, 245, 232)
        local dark = Color3.fromRGB(32, 70, 68)
        local grip = Color3.fromRGB(72, 47, 32)
        addSwordBlock(folder, handle, Vector3.new(0.34, 0.34, 1.15), CFrame.new(0, 0, -0.42), cyan)
        addSwordBlock(folder, handle, Vector3.new(0.30, 0.30, 0.62), CFrame.new(0, 0, -1.25), light)
        addSwordBlock(folder, handle, Vector3.new(0.26, 0.26, 0.46), CFrame.new(0, 0, -1.78), cyan)
        addSwordBlock(folder, handle, Vector3.new(1.05, 0.22, 0.24), CFrame.new(0, 0, 0.25), dark)
        addSwordBlock(folder, handle, Vector3.new(0.24, 0.24, 0.82), CFrame.new(0, 0, 0.78), grip)
        addSwordBlock(folder, handle, Vector3.new(0.42, 0.32, 0.25), CFrame.new(0, 0, 1.30), dark)
    end

    local function applyAuraSwordVisual(tool, handle)
        if not cachedSwordVisualPart and not loadSwordAsset() then return false end
        local newVisual = cachedSwordVisualPart:Clone()
        newVisual.Transparency = 0
        newVisual.LocalTransparencyModifier = 0
        newVisual.Name = "KillHubSwordAuraVisual"
        newVisual.CanCollide = false
        newVisual.CanTouch = false
        newVisual.CanQuery = false
        newVisual.Massless = true
        newVisual.Anchored = false
        local tempModel = Instance.new("Model")
        newVisual.Parent = tempModel
        tempModel.PrimaryPart = newVisual
        pcall(function() tempModel:ScaleTo(SWORD_FINAL_SCALE) end)
        newVisual.Parent = nil
        tempModel:Destroy()
        if currentSwordSkin == "RGB" then
            setSwordPartColor(newVisual, Color3.fromHSV((tick() % 3) / 3, 1, 1))
        elseif SWORD_COLORS[currentSwordSkin] then
            setSwordPartColor(newVisual, SWORD_COLORS[currentSwordSkin])
        end
        for _, child in ipairs(newVisual:GetChildren()) do
            if child:IsA("Weld") or child:IsA("WeldConstraint") then child:Destroy() end
        end
        for _, descendant in ipairs(newVisual:GetDescendants()) do
            if descendant:IsA("Sound") then descendant:Destroy() end
        end
        newVisual.CFrame = handle.CFrame * SWORD_POSITION_OFFSET * SWORD_ROTATION_OFFSET
        newVisual.Parent = tool
        local weld = Instance.new("WeldConstraint")
        weld.Part0 = handle
        weld.Part1 = newVisual
        weld.Parent = newVisual
        return true
    end

    local function isSwordNativeSwingSound(sound)
        local name = tostring(sound and sound.Name or ""):lower()
        return name:find("swing", 1, true) ~= nil
            or name:find("whoosh", 1, true) ~= nil
            or name:find("swoosh", 1, true) ~= nil
            or name:find("slash", 1, true) ~= nil
            or name:find("attack", 1, true) ~= nil
    end

    local function isSwordNativeHitSound(sound)
        local name = tostring(sound and sound.Name or ""):lower()
        return name:find("hit", 1, true) ~= nil
            or name:find("impact", 1, true) ~= nil
            or name:find("damage", 1, true) ~= nil
            or name:find("smack", 1, true) ~= nil
            or name:find("bonk", 1, true) ~= nil
            or name:find("contact", 1, true) ~= nil
    end

    local function applySwordSkin(tool)
        if currentSwordSkin == "Off" or not tool or not tool:IsA("Tool") or not isBatTool(tool) then return end
        clearSwordSkinVisual(tool)
        local handle = prepareSwordHandle(tool)
        if not handle then return end
        local applied = false
        if currentSwordSkin == "Minecraft" then
            applyMinecraftSwordVisual(tool, handle)
            applied = true
        else
            applied = applyAuraSwordVisual(tool, handle)
        end
        if not applied then
            clearSwordSkinVisual(tool)
            return
        end
        handle.Transparency = 1
        handle.LocalTransparencyModifier = 1
        swordSkinConnections[tool] = {}
    end

    local function refreshSwordSkin()
        local trackedTools = {}
        for tool in pairs(swordSkinConnections) do table.insert(trackedTools, tool) end
        for _, tool in ipairs(trackedTools) do
            clearSwordSkinVisual(tool)
        end
        local function refreshContainer(container)
            if not container then return end
            for _, tool in ipairs(container:GetChildren()) do
                if tool:IsA("Tool") then
                    clearSwordSkinVisual(tool)
                    if currentSwordSkin ~= "Off" then applySwordSkin(tool) end
                end
            end
        end
        refreshContainer(LP.Character)
        refreshContainer(LP:FindFirstChildOfClass("Backpack"))
    end

    local function setSwordSkin(name)
        currentSwordSkin = LEGACY_SWORD[name] and name or "Off"
        if currentSwordSkin ~= "Off" and S.sword ~= "Off" then
            S.Set("sword", "Off")
        end
        refreshSwordSkin()
    end

    swordRGBConnection = RunService.RenderStepped:Connect(function()
        if currentSwordSkin ~= "RGB" then return end
        local char = LP.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        local visual = tool and tool:FindFirstChild("KillHubSwordAuraVisual")
        if visual and visual:IsA("BasePart") then
            setSwordPartColor(visual, Color3.fromHSV((tick() % 3) / 3, 1, 1))
        end
    end)

    -- ---------- Controlador de skins (espada nueva + medusa) ----------
    local records, connections, containers, templates = {}, {}, {}, {}
    local stopped, elapsed = true, 0
    local function connect(signal, callback, list)
        local connection = signal:Connect(callback)
        table.insert(list or connections, connection)
        return connection
    end
    local function disconnect(list)
        for _, connection in ipairs(list) do pcall(function() connection:Disconnect() end) end
        table.clear(list)
    end
    local function owned(object)
        while object do
            if object:GetAttribute("KillWeaponSkin") or object:GetAttribute("KillWeaponSound") then return true end
            if object:IsA("Tool") then break end
            object = object.Parent
        end
        return false
    end
    local function kindOf(tool)
        if not tool or not tool:IsA("Tool") then return nil end
        local name = tool.Name:lower()
        if name:find("medusa") or name:find("stone") or name:find("head") then return "medusa" end
        if isBatTool(tool) then return "sword" end
    end
    local function belongs(tool)
        return tool.Parent == LP.Character or tool.Parent == LP:FindFirstChildOfClass("Backpack")
    end
    local function handleOf(tool)
        local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart", true)
        if handle and handle:IsA("BasePart") and not owned(handle) then return handle end
    end
    local function restore(record)
        record.restoring = true
        record.pendingSwing = nil
        if record.swingSound then record.swingSound:Destroy(); record.swingSound = nil end
        if record.visual then record.visual:Destroy(); record.visual = nil end
        for object, properties in pairs(record.original) do
            if object.Parent then
                for key, value in pairs(properties) do pcall(function() object[key] = value end) end
            end
        end
        record.original, record.parts, record.key, record.handle = {}, {}, nil, nil
        record.restoring = false
    end
    local playWeaponSwing
    local function swordChoice()
        return currentSwordSkin ~= "Off" and currentSwordSkin or S.sword
    end
    local function soundReady(record)
        return record.swingSound and record.swingSound.Parent and record.swingSound.IsLoaded == true
            and record.soundChoice == swordChoice()
    end
    local function swingSound(record)
        local choice = swordChoice()
        if record.kind ~= "sword" or choice == "Off" then return nil end
        local handle = handleOf(record.tool)
        if not handle then return nil end
        local sound = record.swingSound
        if not sound or sound.Parent ~= handle then
            if sound then sound:Destroy() end
            sound = Instance.new("Sound")
            sound.Name = "KillHubSwordSkinSound"
            sound:SetAttribute("KillWeaponSound", true)
            sound.Volume, sound.Looped, sound.RollOffMaxDistance = 1, false, 45
            sound.Parent = handle
            record.swingSound = sound
            record.soundChoice = nil
        end
        local soundId
        if currentSwordSkin ~= "Off" then
            soundId = SWORD_SKIN_SOUNDS[choice] or cachedSwordSoundId or M4LWARE_SWORD_SOUND
        else
            soundId = choice == "Ban Hammer" and "rbxassetid://137964779511233" or "rbxassetid://111808555599832"
        end
        if sound.SoundId ~= soundId or record.soundChoice ~= choice then
            record.soundChoice = choice
            sound.SoundId = soundId
            task.spawn(function() pcall(function() ContentProvider:PreloadAsync({sound}) end) end)
        end
        return sound
    end
    local function muteNativeSound(record, sound)
        if record.kind ~= "sword" or not sound:IsA("Sound") or owned(sound) then return end
        local function enforce()
            if stopped or record.restoring or not sound.Parent or not belongs(record.tool) then return end
            if not isSwordNativeSwingSound(sound) or isSwordNativeHitSound(sound) then return end
            local mute = swordChoice() ~= "Off" and soundReady(record)
            if mute then
                if not record.original[sound] then record.original[sound] = {Volume = sound.Volume} end
                if sound.Volume ~= 0 then sound.Volume = 0 end
            else
                local saved = record.original[sound]
                if saved and saved.Volume ~= nil and sound.Volume ~= saved.Volume then sound.Volume = saved.Volume end
            end
        end
        if not record.sounds[sound] then
            record.sounds[sound] = true
            connect(sound:GetPropertyChangedSignal("Volume"), enforce, record.connections)
            connect(sound:GetPropertyChangedSignal("Name"), enforce, record.connections)
            connect(sound.Played, function()
                if not isSwordNativeSwingSound(sound) or isSwordNativeHitSound(sound) then return end
                enforce()
                playWeaponSwing(record)
            end, record.connections)
        end
        enforce()
    end
    local function refreshAudio(record)
        swingSound(record)
        for _, object in ipairs(record.tool:GetDescendants()) do
            if object:IsA("Sound") then muteNativeSound(record, object) end
        end
    end
    playWeaponSwing = function(record)
        if stopped or record.kind ~= "sword" or swordChoice() == "Off" or record.tool.Parent ~= LP.Character then return end
        local humanoid = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if humanoid and humanoid.Health <= 0 then return end
        local sound = swingSound(record)
        if not sound or not soundReady(record) or record.pendingSwing then return end
        local pending = {}
        record.pendingSwing = pending
        local choice = swordChoice()
        task.defer(function()
            if record.pendingSwing ~= pending then return end
            record.pendingSwing = nil
            if stopped or record.tool.Parent ~= LP.Character or choice ~= swordChoice()
                or record.swingSound ~= sound or not soundReady(record) then return end
            local humanoid2 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if humanoid2 and humanoid2.Health <= 0 then return end
            sound:Stop()
            sound.TimePosition = sound.SoundId == M4LWARE_SWORD_SOUND and 0.2 or 0
            sound:Play()
        end)
    end
    local function hideOriginal(record)
        for _, object in ipairs(record.tool:GetDescendants()) do
            if not owned(object) then
                if object:IsA("BasePart") then
                    if not record.original[object] then
                        record.original[object] = {Transparency = object.Transparency,
                            LocalTransparencyModifier = object.LocalTransparencyModifier, CastShadow = object.CastShadow}
                    end
                    object.Transparency, object.LocalTransparencyModifier, object.CastShadow = 1, 1, false
                elseif object:IsA("Decal") or object:IsA("Texture") then
                    if not record.original[object] then record.original[object] = {Transparency = object.Transparency} end
                    object.Transparency = 1
                end
            end
        end
    end
    local function configure(part)
        part.Anchored, part.CanCollide, part.CanTouch, part.CanQuery = false, false, false, false
        part.Massless, part.CastShadow = true, false
        part.LocalTransparencyModifier = 0
        part.Transparency = part.Name == "HumanoidRootPart" and 1 or 0
    end
    local function weld(part, handle)
        local w = Instance.new("WeldConstraint")
        w.Part0, w.Part1, w.Parent = handle, part, part
    end
    local function block(parent, handle, name, size, offset, color, material, shape)
        local part = Instance.new("Part")
        part.Name, part.Size, part.Color = name, size, color
        part.Material, part.Shape = material or Enum.Material.Neon, shape or Enum.PartType.Block
        configure(part)
        part.CFrame, part.Parent = handle.CFrame * offset, parent
        weld(part, handle)
        return part
    end
    local function katana(folder, handle)
        block(folder, handle, "Handle2", Vector3.new(0.22,1,0.22), CFrame.new(0,-0.48,0), Color3.new(0.176471,0.176471,0.045), Enum.Material.Metal)
        local blade = block(folder, handle, "SharpParts", Vector3.new(0.18,2.4,0.12), CFrame.new(0,1.05,0), Color3.new(1,0.882353,0.196078))
        block(folder, handle, "WeaponPart", Vector3.new(0.3,2.7,0.08), CFrame.new(0.08,1.15,0), Color3.new(1,0.850980,0.156863))
        block(folder, handle, "GoldAccent", Vector3.new(0.5,0.12,0.08), CFrame.new(0,-0.28,0), Color3.new(1,0.843137,0))
        local top, bottom = Instance.new("Attachment", blade), Instance.new("Attachment", blade)
        top.Position, bottom.Position = Vector3.new(0,1.2,0), Vector3.new(0,-1.2,0)
        local trail = Instance.new("Trail", blade)
        trail.Attachment0, trail.Attachment1 = top, bottom
        trail.Color = ColorSequence.new(Color3.new(1,0.882353,0.196078), Color3.new(0.690196,0.509804,0))
        trail.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0.35),NumberSequenceKeypoint.new(1,1)})
        trail.Lifetime, trail.LightEmission = 0.18, 0.55
        local particles = Instance.new("ParticleEmitter", blade)
        particles.Color = ColorSequence.new(Color3.new(1,0.850980,0.156863),Color3.new(1,0.882353,0.196078))
        particles.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        particles.Rate, particles.LightEmission = 14, 0.55
        particles.Lifetime, particles.Speed = NumberRange.new(0.3,0.45), NumberRange.new(0.2,0.7)
        particles.SpreadAngle = Vector2.new(12,12)
        particles.Size = NumberSequence.new({NumberSequenceKeypoint.new(0,0.08),NumberSequenceKeypoint.new(1,0)})
    end
    local function bomb(folder, handle)
        local black, dark = Color3.fromRGB(12,12,15), Color3.fromRGB(95,8,12)
        local smooth = Enum.Material.SmoothPlastic
        block(folder,handle,"BombBody",Vector3.new(1.25,1.25,1.25),CFrame.new(),black,smooth,Enum.PartType.Ball)
        block(folder,handle,"BombBand",Vector3.new(1.32,0.18,1.32),CFrame.new(0,0.02,0),dark,smooth)
        block(folder,handle,"BombCore",Vector3.new(0.72,0.72,0.72),CFrame.new(0,0,-0.57),Color3.fromRGB(225,25,32),nil,Enum.PartType.Ball)
        block(folder,handle,"BombCap",Vector3.new(0.42,0.22,0.42),CFrame.new(0,0.73,0),dark,smooth)
        block(folder,handle,"BombFuse",Vector3.new(0.14,0.48,0.14),CFrame.new(0,1.03,0),Color3.fromRGB(255,150,35),nil,Enum.PartType.Cylinder)
        block(folder,handle,"BombSpark",Vector3.new(0.24,0.24,0.24),CFrame.new(0,1.34,0),Color3.fromRGB(255,235,100),nil,Enum.PartType.Ball)
    end
    local function medusa(folder, handle, choice)
        local skull = choice == "Skull"
        local part = block(folder, handle, "MainPart", Vector3.new(1,1,1),
            skull and CFrame.new(0,0.65,-0.4)*CFrame.Angles(math.rad(330),0,0)
                or CFrame.new(0,0,-0.8)*CFrame.Angles(math.rad(330),math.rad(180),0),
            Color3.new(1,1,1), Enum.Material.SmoothPlastic)
        local mesh = Instance.new("SpecialMesh", part)
        mesh.MeshType = Enum.MeshType.FileMesh
        mesh.MeshId = skull and "rbxassetid://2050312704" or "rbxassetid://430251413"
        mesh.TextureId = skull and "rbxassetid://2050313393" or "rbxassetid://435840335"
        mesh.Scale = skull and Vector3.new(1,1,1) or Vector3.new(0.01,0.01,0.01)
    end
    local function asset(folder, handle, choice)
        local id = choice == "Scythe" and "8699386664" or "14701192921"
        local template = templates[choice]
        if not template then
            local ok, objects = pcall(function() return game:GetObjects("rbxassetid://"..id) end)
            if not ok or not objects or not objects[1] then
                ok, objects = pcall(function() return {game:GetService("InsertService"):LoadAsset(tonumber(id))} end)
            end
            if not ok or not objects or not objects[1] then error("Skin asset unavailable") end
            template = objects[1]
            if not (template:IsA("BasePart") or template:FindFirstChildWhichIsA("BasePart",true)) then
                template:Destroy()
                error("Skin asset has no geometry")
            end
            templates[choice] = template
        end
        local model = Instance.new("Model", folder)
        local clone = template:Clone()
        clone.Parent = model
        local parts = {}
        for _, object in ipairs(model:GetDescendants()) do
            if object:IsA("LuaSourceContainer") or object:IsA("ScreenGui") or object:IsA("BillboardGui")
                or object:IsA("JointInstance") or object:IsA("WeldConstraint") or object:IsA("Sound") then
                object:Destroy()
            elseif object:IsA("BasePart") then
                configure(object)
                table.insert(parts,object)
            end
        end
        if #parts == 0 then error("Skin asset has no geometry") end
        local _, size = model:GetBoundingBox()
        local longest = math.max(size.X,size.Y,size.Z)
        if longest > 0 then model:ScaleTo(math.clamp((choice == "Scythe" and 6 or 4)/longest,0.05,8)) end
        local _, bounds = model:GetBoundingBox()
        local orient = CFrame.new()
        if bounds.X > bounds.Y and bounds.X > bounds.Z then orient = CFrame.Angles(0,0,math.rad(90))
        elseif bounds.Z > bounds.Y and bounds.Z > bounds.X then orient = CFrame.Angles(math.rad(90),0,0) end
        local scythe = choice == "Scythe"
        model:PivotTo(handle.CFrame * (scythe and CFrame.new(0.09,-1,-0.8) or CFrame.new(0,-1,0))
            * orient * CFrame.Angles(0,math.rad(scythe and -90 or 180),0))
        for _, part in ipairs(parts) do weld(part,handle) end
        local gold = Color3.fromRGB(255,218,40)
        for _, object in ipairs(model:GetDescendants()) do
            if object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam") then
                object.Color = ColorSequence.new(gold,Color3.fromRGB(142,100,0))
                object.Enabled, object.LightEmission = true, math.max(object.LightEmission,0.55)
            elseif object:IsA("PointLight") or object:IsA("SpotLight") or object:IsA("SurfaceLight") then
                object.Color, object.Enabled = gold, true
            elseif object:IsA("Fire") or object:IsA("Sparkles") or object:IsA("Smoke") then
                object.Color, object.Enabled = gold, true
                if object:IsA("Fire") then object.SecondaryColor = Color3.fromRGB(255,247,120) end
            elseif object:IsA("BasePart") then
                local color, name = object.Color, object.Name:lower()
                if (color.R > 0.38 and color.R > color.B*1.03 and color.G < 0.5)
                    or object.Material == Enum.Material.Neon or name:find("vfx") or name:find("glow") then object.Color = gold end
            end
        end
    end
    local function build(handle, kind, choice)
        local folder = Instance.new("Folder")
        folder.Name = "KillWeaponSkin"
        folder:SetAttribute("KillWeaponSkin",true)
        local ok, errorMessage = pcall(function()
            if kind == "sword" then
                if choice == "Katana" then katana(folder,handle) else asset(folder,handle,choice) end
            elseif choice == "Bomb" then bomb(folder,handle) else medusa(folder,handle,choice) end
            for _, object in ipairs(folder:GetDescendants()) do
                if object:IsA("Sound") then object:Destroy() end
            end
            local failed = false
            ContentProvider:PreloadAsync({folder},function(_,status)
                if status == Enum.AssetFetchStatus.Failure or status == Enum.AssetFetchStatus.TimedOut then failed = true end
            end)
            if failed then error("Skin content not ready") end
        end)
        if not ok then folder:Destroy(); return nil, errorMessage end
        local parts = {}
        for _, part in ipairs(folder:GetDescendants()) do
            if part:IsA("BasePart") then table.insert(parts,{part = part, transparency = part.Transparency}) end
        end
        if #parts == 0 then folder:Destroy(); return nil end
        return folder, parts
    end
    local function keepVisible(record)
        if not record.visual or record.visual.Parent ~= record.tool then return false end
        for _, entry in ipairs(record.parts) do
            local part = entry.part
            if not part.Parent then return false end
            part.Transparency, part.LocalTransparencyModifier = entry.transparency, 0
        end
        return true
    end
    local function refreshLegacy(record)
        local tool = record.tool
        local visual = tool:FindFirstChild("KillHubMinecraftSword") or tool:FindFirstChild("KillHubSwordAuraVisual")
        local handle = handleOf(tool)
        if currentSwordSkin ~= "Off" and (not visual or record.legacyHandle ~= handle or not swordSkinConnections[tool]) then
            applySwordSkin(tool)
            record.legacyHandle = handle
            visual = tool:FindFirstChild("KillHubMinecraftSword") or tool:FindFirstChild("KillHubSwordAuraVisual")
        end
        record.legacyParts = {}
        if visual then
            if visual:IsA("BasePart") then table.insert(record.legacyParts,visual) end
            for _, part in ipairs(visual:GetDescendants()) do
                if part:IsA("BasePart") then table.insert(record.legacyParts,part) end
            end
        end
    end
    function S.Sync(tool)
        local record = records[tool]
        if stopped or not record or record.busy or not belongs(tool) then return end
        local kind, choice = record.kind, S[record.kind]
        if choice == "Off" then
            if record.visual then restore(record) end
            if kind == "sword" then refreshLegacy(record); refreshAudio(record) end
            return
        end
        local handle = handleOf(tool)
        if not handle then return end
        if record.key == choice and record.handle == handle and keepVisible(record) then
            refreshAudio(record)
            hideOriginal(record)
            return
        end
        if os.clock() < record.retryAt then return end
        record.busy, record.retryAt = true, os.clock()+1
        local generation = S.generation
        task.spawn(function()
            local ok, visual, parts = pcall(build,handle,kind,choice)
            if not ok then visual = nil end
            if stopped or records[tool] ~= record or generation ~= S.generation
                or not belongs(tool) or handleOf(tool) ~= handle or S[kind] ~= choice then
                if visual then visual:Destroy() end
                record.busy = false
                return
            end
            if visual then
                restore(record)
                record.visual, record.parts, record.handle, record.key = visual, parts, handle, choice
                visual.Parent = tool
                hideOriginal(record)
                refreshAudio(record)
                keepVisible(record)
            end
            record.busy = false
        end)
    end
    local function watchTool(tool)
        local kind = kindOf(tool)
        if not kind then return end
        if not records[tool] then
            local record = {tool = tool,kind = kind,original = {},parts = {},legacyParts = {},connections = {},sounds = setmetatable({}, {__mode = "k"}),retryAt = 0}
            records[tool] = record
            local function changed()
                record.retryAt = 0
                task.defer(S.Sync,tool)
            end
            connect(tool.Equipped,changed,record.connections)
            connect(tool.Unequipped,function()
                record.pendingSwing = nil
                if record.swingSound then record.swingSound:Stop() end
                changed()
            end,record.connections)
            connect(tool.DescendantAdded,function(object)
                if not owned(object) then
                    if object:IsA("Sound") then muteNativeSound(record,object) end
                    changed()
                end
            end,record.connections)
        end
        S.Sync(tool)
    end
    local function watchContainer(container)
        if not container then return end
        if not containers[container] then
            containers[container] = true
            connect(container.ChildAdded,function(tool) task.defer(watchTool,tool) end)
        end
        for _, tool in ipairs(container:GetChildren()) do watchTool(tool) end
    end
    function S.Step()
        if stopped then return end
        watchContainer(LP.Character)
        watchContainer(LP:FindFirstChildOfClass("Backpack"))
        for tool, record in pairs(records) do
            if not belongs(tool) then
                restore(record)
                disconnect(record.connections)
                records[tool] = nil
            end
        end
    end
    function S.Render()
        if stopped then return end
        for _, record in pairs(records) do
            keepVisible(record)
            for _, part in ipairs(record.legacyParts) do
                if part.Parent then part.Transparency, part.LocalTransparencyModifier = 0, 0 end
            end
        end
    end
    function S.Start()
        if not stopped then S.Step(); return end
        stopped = false
        connect(LP.CharacterAdded,function(character) watchContainer(character) end)
        connect(LP.ChildAdded,function(child) if child:IsA("Backpack") then watchContainer(child) end end)
        connect(RunService.Heartbeat,function(dt)
            elapsed += dt
            if elapsed >= 0.5 then elapsed = 0; S.Step() end
        end)
        connect(RunService.RenderStepped,S.Render)
        S.Step()
    end
    function S.Stop()
        stopped = true
        S.generation += 1
        disconnect(connections)
        for _, record in pairs(records) do restore(record); disconnect(record.connections) end
        table.clear(records)
        table.clear(containers)
    end
    function S.Get(kind)
        if kind == "sword" and currentSwordSkin ~= "Off" then return currentSwordSkin end
        return S[kind]
    end
    function S.Valid(kind, choice)
        for _, value in ipairs(S.options[kind] or {}) do if choice == value then return true end end
        return false
    end
    function S.RefreshUI()
        for kind, label in pairs(S.views) do
            if label and label.Parent then label.Text = S.Get(kind) end
        end
    end
    function S.Cycle(kind, direction)
        local options = S.options[kind]
        if not options or #options == 0 then return end
        local choice, index = S.Get(kind), 1
        for i, value in ipairs(options) do
            if value == choice then index = i; break end
        end
        S.Set(kind, options[(index - 1 + (direction < 0 and -1 or 1)) % #options + 1])
    end
    function S.Set(kind, choice)
        if not S.options[kind] then return end
        choice = S.Valid(kind,choice) and choice or "Off"
        S.generation += 1
        S[kind] = "Off"
        for _, record in pairs(records) do
            if record.kind == kind then
                restore(record)
                record.legacyParts = {}
                record.retryAt = 0
            end
        end
        if kind == "sword" then
            setSwordSkin("Off")
            if LEGACY_SWORD[choice] then setSwordSkin(choice) else S.sword = choice end
        else
            S[kind] = choice
        end
        S.RefreshUI()
        S.Start()
    end

    _G.__VisionSkinsStop = function()
        S.Set("sword", "Off")
        S.Set("medusa", "Off")
        S.Stop()
        if swordRGBConnection then swordRGBConnection:Disconnect(); swordRGBConnection = nil end
        for tool in pairs(swordSkinConnections) do clearSwordSkinVisual(tool) end
    end
    return S
end)()

function saveAllSettings(force)
    if _isResetting or _isLoading then return true end
    if force then
        local result = writeSettingsNow()
        task.defer(refreshSavedValueOutlines)
        return result
    end
    if _saveQueued then return true end
    _saveQueued = true
    task.delay(0.6, function()
        _saveQueued = false
        if not (_isResetting or _isLoading) then
            writeSettingsNow()
            task.defer(refreshSavedValueOutlines)
        end
    end)
    return true
end

function loadAllSettings()
    local readFn = resolveYOUTFileApi()
    if not readFn or not youtFileExists(CONFIG_FILE) then return false end
    local success, data = pcall(function() return HS:JSONDecode(readFn(CONFIG_FILE)) end)
    if not success or not data then return false end
    _isLoading = true
    CONFIG.AUTO_STEAL_ENABLED = data.autoStealEnabled == true
    antiRagdollMode = data.antiRagdollMode == "on" and "on" or "off"
    antiDieEnabled = data.antiDieEnabled == true
    medusaCounterEnabled = data.medusaCounterEnabled == true
    batCounterEnabled = data.batCounterEnabled == true
    infJumpEnabled = data.infJumpEnabled == true
    autoSwingEnabled = data.autoSwingEnabled == true
    laggerToggled = data.laggerToggled == true
    laggerCarryToggled = data.laggerCarryToggled == true
    speedMode = data.speedMode == true
    autoBatEnabled = false
    autoLeftEnabled = false
    autoRightEnabled = false
    bodyLockEnabled = data.bodyLockEnabled == true
    unwalkEnabled = data.unwalkEnabled == true
    dropMode = data.dropMode == 2 and 2 or 1
    AIMBOT_SPEED = _clamp(tonumber(data.aimbotSpeed) or AIMBOT_SPEED, 8, 120)
    bodyLockRange = _clamp(tonumber(data.bodyLockRange) or bodyLockRange, 5, 200)
    if batAimbotSpeedBox then batAimbotSpeedBox.Text = tostring(AIMBOT_SPEED) end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    NS = data.normalSpeed or NS
    CS = data.carrySpeed or CS
    LAGGER_SPEED = data.laggerSpeed1 or LAGGER_SPEED
    LAGGER_CARRY_SPEED = data.laggerSpeed2 or LAGGER_CARRY_SPEED
    CONFIG.STEAL_RANGE = data.stealRadius or CONFIG.STEAL_RANGE
    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
    if progressRadiusLabel then progressRadiusLabel.Text = "Radius: " .. tostring(CONFIG.STEAL_RANGE) end
    uiLocked = data.lockUI == true
    antiLagEnabled = data.antiLag or false
    potatoGraphicsEnabled = data.potatoGraphics == true
    refreshSpeedModeLabel()
    uiScaleValue = _clamp(tonumber(data.uiScale) or 90, 50, 150)
    autoStealScaleValue = _clamp(tonumber(data.autoStealScale) or 100, 50, 200)
    if pbFrame and pbFrame:FindFirstChild("AutoStealUIScale") then pbFrame.AutoStealUIScale.Scale = autoStealScaleValue / 100 end
    if mainUIScale then mainUIScale.Scale = uiScaleValue / 100 end
    espEnabled = data.espEnabled == true
    espBoxEnabled = data.espBoxEnabled == true
    espLineEnabled = data.espLineEnabled == true
    pcall(toggleESP, espEnabled)
    pcall(toggleESPBox, espBoxEnabled)
    hideButtonsEnabled = data.hideButtons or false

    currentColorTheme = COLOR_THEMES[data.themeColor] and data.themeColor or "Silver"
    selectedColor = COLOR_THEMES[currentColorTheme]
    task.defer(function() updateAllUIThemeColors(selectedColor) end)

    local savedSkyTheme = type(data.skyTheme) == "string" and data.skyTheme or "OFF"
    local normalizedSkyTheme = nil
    for _, option in ipairs(SKY_PRESETS_LIST) do
        if option:lower() == savedSkyTheme:lower() then
            normalizedSkyTheme = option
            break
        end
    end
    skyTheme = normalizedSkyTheme or "OFF"
    if skyTheme ~= "OFF" then pcall(applyCustomSky, skyTheme) end
    if skySelectorLabel then skySelectorLabel.Text = skyTheme end
    if data.animPack and ANIM_PACKS[data.animPack] then
        pcall(startAnimPack, data.animPack)
    else
        currentAnimPack = "OFF"
        stopAnimPack()
    end
    local function lk(e, d)
        if not d then return end
        if d.kb and Enum.KeyCode[d.kb] then e.kb = Enum.KeyCode[d.kb] end
        if d.gp and Enum.KeyCode[d.gp] then e.gp = Enum.KeyCode[d.gp] end
    end
    lk(KB.DropBrainrot, data.dropBrainrotKey)
    lk(KB.AutoLeft, data.autoLeftKey)
    lk(KB.AutoRight, data.autoRightKey)
    lk(KB.AutoBat, data.autoBatKey)
    lk(KB.TPFloor, data.tpFloorKey)
    lk(KB.CarryToggle, data.carryToggleKey)
    lk(KB.LaggerMode, data.laggerModeKey)
    clearDuplicateKeybinds(KB.LaggerMode, "kb")
    clearDuplicateKeybinds(KB.LaggerMode, "gp")
    lk(KB.InstaReset, data.instaResetKey)
    lk(KB.CtrlGui, data.ctrlGuiKey)
    savedButtonPositions = type(data.mobileButtonPositions) == "table" and data.mobileButtonPositions or {}
    if data.mainPosition and main then
        main.Position = UDim2.new(data.mainPosition.XScale or 0, data.mainPosition.XOffset or 20, data.mainPosition.YScale or 0, data.mainPosition.YOffset or 48)
    end
    if data.instaResetPos then instaResetFloatingPos = data.instaResetPos end
    if data.progressBarPos then savedProgressBarPos = data.progressBarPos end
    fovEnabled = data.fovEnabled == true
    shinyModeEnabled = data.shinyModeEnabled == true
    if autoSwingSetVisual then autoSwingSetVisual(autoSwingEnabled) end
    floatingButtonScale = data.floatingButtonScale or 1
    if type(data.bodyType) == "string" then
        local want = data.bodyType
        local valid = false
        for _, m in ipairs(BODY_TYPE_ORDER) do if m == want then valid = true; break end end
        if valid then
            bodyTypeValue = want
            if bodyTypeSelectorLabel then bodyTypeSelectorLabel.Text = bodyTypeValue end
            if want ~= "OFF" then
                task.defer(function() pcall(setBodyType, want) end)
            end
        end
    end
    if type(data.cosmetic) == "string" then
        for _, name in ipairs(COSMETIC_ORDER) do
            if name == data.cosmetic then
                cosmeticValue = name
                if cosmeticSelectorLabel then cosmeticSelectorLabel.Text = name end
                task.defer(function()
                    pcall(applyCosmetic)
                    local headlessOn = cosmeticValue == "Headless" or cosmeticValue == "Both"
                    local korbloxOn = cosmeticValue == "Korblox" or cosmeticValue == "Both"
                    if headlessSetVisual then headlessSetVisual(headlessOn) end
                    if korbloxSetVisual then korbloxSetVisual(korbloxOn) end
                end)
                break
            end
        end
    end
    if type(data.cosmetic) ~= "string" then
        task.defer(function()
            if headlessSetVisual then headlessSetVisual(false) end
            if korbloxSetVisual then korbloxSetVisual(false) end
        end)
    end
    if type(data.outfitIndex) == "number" then
        currentOutfitIndex = math.clamp(math.floor(data.outfitIndex), 1, #OUTFITS)
        task.defer(function()
            if LP.Character then
                pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            end
            if outfitSelectorLabel then
                outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
            end
        end)
    end
    if VisionSkins then
        task.defer(function()
            if type(data.batSkin) == "string" and data.batSkin ~= "Off" then VisionSkins.Set("sword", data.batSkin) end
            if type(data.medusaSkin) == "string" and data.medusaSkin ~= "Off" then VisionSkins.Set("medusa", data.medusaSkin) end
        end)
    end
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    refreshSpeedModeLabel()
    _lastSavedJSON = HS:JSONEncode(buildConfigTable())
    _isLoading = false
    return true
end

function forceResetUI()
    if normalBox then normalBox.Text = tostring(NS) end
    if carryBox then carryBox.Text = tostring(CS) end
    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
    if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED) end
    if lagger2Box then lagger2Box.Text = tostring(LAGGER_CARRY_SPEED) end
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    if buttonScaleBox then buttonScaleBox.Text = tostring(_floor(floatingButtonScale * 100)) end
    if batAimbotSpeedBox then batAimbotSpeedBox.Text = tostring(AIMBOT_SPEED) end
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    local function safeSet(fn, val) if fn then fn(val) end end
    safeSet(autoBatSetVisual, false)
    safeSet(autoSwingSetVisual, false)
    safeSet(autoLeftSetVisual, false)
    safeSet(autoRightSetVisual, false)
    safeSet(setBatCounterVisual, false)
    safeSet(setMedusaVisual, false)
    safeSet(setUnwalkVisual, false)
    safeSet(setAntiLagVisual, false)
    safeSet(setPotatoVisual, false)
    safeSet(setLockUIVisual, false)
    safeSet(setInstaGrab, false)
    safeSet(setESPVIsual, false)
    safeSet(setESPBoxVisual, false)
    safeSet(setESPLineVisual, false)
    safeSet(setHideButtonsVisual, false)
    safeSet(bodyLockSetVisual, false)
    safeSet(setAntiDieVisual, false)
    safeSet(setAntiRagVisual, false)
    safeSet(setShinyVisual, false)
    stopYOUTShiny()
    infJumpEnabled = false
    InfiniteJump.stop()
    safeSet(setInfJumpVisual, false)
    applyHideButtons(false)
    if fovToggleSetter then fovToggleSetter(false) end
    safeSet(mobSetAutoBat, false)
    safeSet(mobSetAutoLeft, false)
    safeSet(mobSetAutoRight, false)
    safeSet(mobSetDropBR, false)
    safeSet(mobSetTpDown, false)
    safeSet(mobSetCarry, false)
    safeSet(mobSetLagger1, false)
    safeSet(mobSetLagger2, false)
    refreshSpeedModeLabel()
    updateProgressBarVisibility()
    disableAntiLag()
    if stopESPLine then stopESPLine() end
    skyTheme = "OFF"
    pcall(applyCustomSky, "OFF")
    if skySelectorLabel then skySelectorLabel.Text = "OFF" end
    if antiDieEnabled then
        AntiDieModule.stop()
        antiDieEnabled = false
    end
    for _, ref in ipairs(keyButtonRefs) do
        local entry = ref.entry
        local label = getKeybindDisplayName(entry)
        ref.btn.Text = label
    end
    currentColorTheme = "Silver"
    selectedColor = COLOR_THEMES["Silver"]
    updateAllUIThemeColors(selectedColor)
    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") then
                local label = btn:FindFirstChildOfClass("TextLabel")
                if label then
                    local isActive = btn.BackgroundColor3 == selectedColor
                    if not isActive then label.TextColor3 = selectedColor end
                end
            end
        end
    end
    saveAllSettings()
end

function resetFloatingPositions()
    if MobilePanel then
        savedButtonPositions = {}
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") and btn.Name then
                local defX, defY = getDefaultButtonPosition(btn.Name)
                btn.Position = UDim2.new(0, defX, 0, defY)
            end
        end
    end
    if pbFrame then
        pbFrame.Position = UDim2.new(0.5, 0, 1, -24)
        savedProgressBarPos = nil
    end
end

function resetToFactoryDefaults()
    _isResetting = true
    local ok = pcall(function()
        stopAutoSteal()
        stopBatCounter()
        stopMedusaCounter()
        if AntiRagdoll.Enabled then stopAntiRagdoll() end
        if antiDieEnabled then AntiDieModule.stop() end
        stopUnwalk()
        disableAutoBat()
        stopBodyLock()
        if espEnabled then toggleESP(false) end
        if espLineEnabled and stopESPLine then stopESPLine() end
        disableFov()
        stopYOUTShiny()
        InfiniteJump.stop()
        if antiLagEnabled then disableAntiLag() end
        if hideButtonsEnabled then applyHideButtons(false) end
        if dropActive then stopDropBrainrot() end
        skyTheme = "OFF"
        pcall(applyCustomSky, "OFF")
        if skySelectorLabel then skySelectorLabel.Text = "OFF" end
        if antiDieEnabled then AntiDieModule.stop(); antiDieEnabled = false end
        NS = 60; CS = 29; LAGGER_SPEED = 15; LAGGER_CARRY_SPEED = 24.5
        CONFIG.STEAL_RANGE = 61
        speedMode = false; laggerToggled = false; laggerCarryToggled = false
        refreshSpeedModeLabel()
        antiRagdollMode = "off"; antiDieEnabled = false
        medusaCounterEnabled = false; batCounterEnabled = false
        autoBatEnabled = false; autoLeftEnabled = false; autoRightEnabled = false
        autoSwingEnabled = false
        unwalkEnabled = false; antiLagEnabled = false; potatoGraphicsEnabled = false; disablePotatoGraphics()
        uiLocked = false
        infJumpEnabled = false
        CONFIG.AUTO_STEAL_ENABLED = false
        dropMode = 1; fovEnabled = false
        uiScaleValue = YOUT_isPC() and YOUT_PC_UI_SCALE or 90
        autoStealScaleValue = 100
        if pbFrame and pbFrame:FindFirstChild("AutoStealUIScale") then pbFrame.AutoStealUIScale.Scale = 1 end
        AIMBOT_SPEED = 58
        if mainUIScale then mainUIScale.Scale = uiScaleValue / 100 end
        espEnabled = false; espBoxEnabled = false; espLineEnabled = false; hideButtonsEnabled = false
        bodyLockEnabled = false; bodyLockRange = 20
        floatingButtonScale = 1
        currentAnimPack = "OFF"; stopAnimPack()
        pcall(setBodyType, "OFF")
        if bodyTypeSelectorLabel then bodyTypeSelectorLabel.Text = "OFF" end
        pcall(setCosmetic, "OFF")
        currentColorTheme = "Silver"; selectedColor = COLOR_THEMES["Silver"]
        if main then main.Position = UDim2.new(0, 20, 0, 48); mainOriginalPosition = main.Position end
        for key, val in pairs(DEFAULT_KB) do
            if KB[key] then KB[key].kb = val.kb; KB[key].gp = val.gp end
        end
        resetFloatingPositions()
        forceResetUI()
        updateProgressBarVisibility()
        refreshSpeedModeLabel()
        _lastSavedJSON = nil
    end)
    _isResetting = false
        if ok then saveAllSettings(true) end
    return ok
end

function updateProgressBarVisibility()
    if pbFrame then pbFrame.Visible = true end
end

function getDefaultButtonPosition(btnName)
    local BTN_W, BTN_H = 80, 48
    local GAP = 8
    local orderMap = { DropBR = 0, AutoLeft = 1, AutoBat = 2, AutoRight = 3, TpDown = 4, Carry = 5, Lagger1 = 6, Lagger2 = 7, InstaReset = 8 }
    local order = orderMap[btnName] or 0
    local row = math.floor(order / 2)
    local col = order % 2
    return col * (BTN_W + GAP), row * (BTN_H + GAP + 10)
end

do

    local state = {
        busy = false, busyAt = 0,
        token = 0,
        cameraConn = nil, cameraHeld = false, cameraHeldAt = 0,
        speed = 1000000,
        wantAntiDie = nil,
    }

    local HOLD_TIME   = 1.5
    local FALLBACK    = 1.2
    local WAIT_RESPAWN = 8

    local function suspendGuards()
        if _antiDieEnabled then
            state.wantAntiDie = true
            pcall(function() _antiDieSetEnabled(false) end)
        end
        if AntiDieModule and AntiDieModule.enabled then
            state.wantAntiDie = true
            pcall(function() AntiDieModule.stop() end)
        end
    end

    local function restoreGuards()
        if state.wantAntiDie then
            state.wantAntiDie = nil
            pcall(function()
                antiDieEnabled = true
                if AntiDieModule then AntiDieModule.start() end
                if _antiDieSetEnabled then _antiDieSetEnabled(true) end
            end)
        end
    end

    local function holdCamera(oldChar)
        local cam = workspace.CurrentCamera
        if not cam then return end
        if state.cameraHeld and (os.clock() - (state.cameraHeldAt or 0)) < 5 then return end
        state.cameraHeld = true
        state.cameraHeldAt = os.clock()
        local heldCFrame, heldFocus = cam.CFrame, cam.Focus

        pcall(function()
            cam.CameraType = Enum.CameraType.Scriptable
            cam.CFrame = heldCFrame
            cam.Focus = heldFocus
        end)

        state.cameraConn = hubConnect(RunService.RenderStepped, function()
            if workspace.CurrentCamera ~= cam then return end
            cam.CameraType = Enum.CameraType.Scriptable
            cam.CFrame = heldCFrame
            cam.Focus = heldFocus
        end)

        hubSpawn(function()
            local elapsed = 0
            while LP.Character == oldChar and elapsed < 3 do
                elapsed = elapsed + task.wait()
            end
            if state.cameraConn then
                pcall(function() state.cameraConn:Disconnect() end)
                state.cameraConn = nil
            end
            state.cameraHeld = false
            local newCam = workspace.CurrentCamera or cam
            if newCam then
                pcall(function()
                    newCam.CameraType = Enum.CameraType.Custom
                    local newChar = LP.Character
                    local hum = newChar and newChar:FindFirstChildOfClass("Humanoid")
                    if hum then newCam.CameraSubject = hum end
                end)
            end
        end)
    end

    local function flingUp(character)
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not (root and root:IsA("BasePart")) then return false end
        local hum = character:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                hum.BreakJointsOnDeath = true
                hum.PlatformStand = true
                hum:ChangeState(Enum.HumanoidStateType.Freefall)
            end)
        end
        local vel = Vector3.new(0, math.clamp(state.speed, 1000, 10000000), 0)
        local function pulse()
            if not root.Parent then return false end
            return pcall(function()
                root.AssemblyAngularVelocity = Vector3.zero
                root.AssemblyLinearVelocity = vel
            end)
        end
        if not pulse() then return false end
        hubSpawn(function()
            local elapsed = 0
            while elapsed < HOLD_TIME do
                elapsed = elapsed + RunService.Heartbeat:Wait()
                if not root.Parent then return end
                if LP.Character ~= character then return end
                pulse()
            end
        end)
        return true
    end

    local function hardKill(character)
        local hum = character and character:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        pcall(function()
            hum.PlatformStand = false
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            hum.BreakJointsOnDeath = true
            if hum.MaxHealth == math.huge or hum.MaxHealth <= 0 then hum.MaxHealth = 100 end
            hum.Health = 0
        end)
        pcall(function() character:BreakJoints() end)
    end

    local function doReset()
        local character = LP.Character
        local hum = character and character:FindFirstChildOfClass("Humanoid")
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not (character and hum and root and root:IsA("BasePart")) then
            return
        end
        if state.busy and (os.clock() - (state.busyAt or 0)) < 5 then return end

        state.busy = true
        state.busyAt = os.clock()
        state.token = (state.token or 0) + 1
        local myToken = state.token

        suspendGuards()

        hubSpawn(function()
            holdCamera(character)

            if not flingUp(character) then
                hardKill(character)
            end

            local elapsed = 0
            while LP.Character == character and elapsed < FALLBACK do
                elapsed = elapsed + task.wait()
            end
            if LP.Character == character then
                local hum2 = character:FindFirstChildOfClass("Humanoid")
                if hum2 and hum2.Health > 0 then
                    hardKill(character)
                end
            end

            local waited = 0
            while LP.Character == character and waited < WAIT_RESPAWN do
                waited = waited + task.wait()
            end

            if state.token ~= myToken then return end
            state.busy = false
            restoreGuards()
        end)
    end

    hubConnect(RunService.Heartbeat, function()
        if not state.wantAntiDie then return end
        if state.busy and (os.clock() - (state.busyAt or 0)) < 10 then
            if _antiDieEnabled then pcall(function() _antiDieSetEnabled(false) end) end
            if AntiDieModule and AntiDieModule.enabled then pcall(function() AntiDieModule.stop() end) end
            return
        end
        if (os.clock() - (state.busyAt or 0)) >= 10 then
            state.busy = false
            restoreGuards()
        end
    end)

    hubConnect(LP.CharacterAdded, function()
        state.cameraHeld = false
        if state.cameraConn then
            pcall(function() state.cameraConn:Disconnect() end)
            state.cameraConn = nil
        end
    end)

    local _lastRequest = 0
    triggerInstaReset = function()
        local now = os.clock()
        if now - _lastRequest < 0.15 then return end
        _lastRequest = now
        doReset()
    end
end

function buildGui()
    local ROW_BG = Color3.fromRGB(40, 39, 50)
    local ROW_BORDER = Color3.fromRGB(54, 54, 64)
    local WHITE = Color3.fromRGB(255,255,255)
    local INP = Color3.fromRGB(30, 30, 35)
    local GUI_W, GUI_H = 272, 580

    local GUI_NAMES = {"YOUT", "YOUTMobilePanel", "YOUTInstaResetButton", "YOUTESPLine"}

    local _okCg, _coreGui = pcall(function() return game:GetService("CoreGui") end)
    local _pgOld = LP:FindFirstChild("PlayerGui")
    for _, n in ipairs(GUI_NAMES) do
        if _okCg and _coreGui then
            local okFind, oldCg = pcall(function() return _coreGui:FindFirstChild(n) end)
            if okFind and oldCg then oldCg:Destroy() end
        end
        if _pgOld then
            local okFind2, o = pcall(function() return _pgOld:FindFirstChild(n) end)
            if okFind2 and o then o:Destroy() end
        end
    end

    gui = Instance.new("ScreenGui")
    gui.Name = "YOUT"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 10
    gui.IgnoreGuiInset = true
    local guiOk = pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not guiOk then gui.Parent = LP:WaitForChild("PlayerGui") end

    main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0, GUI_W, 0, GUI_H)
    main.Position = UDim2.new(0, 20, 0, 2)
    main.BackgroundTransparency = 1
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.Active = true
    -- Carga una imagen incrustada (base64): la guarda con writefile y devuelve su asset, o "" si el executor no puede
    local function visionAsset(fname, b64)
        local getAsset = getcustomasset or getsynasset
        if type(writefile) ~= "function" or type(getAsset) ~= "function" then return "" end
        local okAsset, asset = pcall(function()
            local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
            local map = {}
            for i = 1, #alphabet do map[alphabet:byte(i)] = i - 1 end
            local out, n, buf, bits = {}, 0, 0, 0
            for i = 1, #b64 do
                local v = map[b64:byte(i)]
                if v then
                    buf = buf * 64 + v
                    bits = bits + 6
                    if bits >= 8 then
                        bits = bits - 8
                        local div = 2 ^ bits
                        n = n + 1
                        out[n] = string.char(math.floor(buf / div) % 256)
                        buf = buf % div
                    end
                end
            end
            writefile(fname, table.concat(out))
            return getAsset(fname)
        end)
        return okAsset and asset or ""
    end

        -- IMAGEN DE FONDO VIOLETTE
    local bgImage = Instance.new("ImageLabel")
    bgImage.Name = "BackgroundImage"
    bgImage.Size = UDim2.new(1, 0, 1, 0)
    bgImage.Position = UDim2.new(0, 0, 0, 0)
    bgImage.BackgroundTransparency = 1
    bgImage.Image = "rbxassetid://138565205279879"
    bgImage.ScaleType = Enum.ScaleType.Crop
    bgImage.ZIndex = 0
    bgImage.Parent = main
    Instance.new("UICorner", bgImage).CornerRadius = UDim.new(0, 12)
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
    local mainStroke = Instance.new("UIStroke", main)
    mainStroke.Thickness = 1.2
    mainStroke.Transparency = 0.2
    mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local mainStrokeGrad = Instance.new("UIGradient", mainStroke)
    mainStrokeGrad.Rotation = 90
    mainStrokeGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(172, 142, 228)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(110, 88, 195)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(40, 40, 48)),
    })
    -- ================= SELECTOR DE FONDOS (NUEVO) =================
    local bgBtn = Instance.new("TextButton", main)
    bgBtn.Size = UDim2.new(0, 32, 0, 32)
    bgBtn.Position = UDim2.new(1, -82, 0, 8) -- Lo puse al lado del botón de cerrar (X)
    bgBtn.BackgroundColor3 = Color3.fromRGB(40, 39, 50)
    bgBtn.BorderSizePixel = 0
    bgBtn.Text = "BG"
    bgBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    bgBtn.Font = Enum.Font.GothamBold
    bgBtn.TextSize = 12
    bgBtn.AutoButtonColor = false
    bgBtn.ZIndex = 200
    Instance.new("UICorner", bgBtn).CornerRadius = UDim.new(0, 8)

    local bgMenu = Instance.new("ScrollingFrame", main)
    bgMenu.Name = "BackgroundMenu"
    bgMenu.Position = UDim2.new(0, 10, 0, 45)
    bgMenu.Size = UDim2.new(1, -20, 0, 70)
    bgMenu.BackgroundColor3 = Color3.fromRGB(20, 19, 28)
    bgMenu.BackgroundTransparency = 0.1
    bgMenu.BorderSizePixel = 0
    bgMenu.Visible = false
    bgMenu.ZIndex = 150
    bgMenu.ScrollBarThickness = 0
    bgMenu.ScrollingDirection = Enum.ScrollingDirection.X
    bgMenu.CanvasSize = UDim2.new(0, 0, 0, 0)
    Instance.new("UICorner", bgMenu).CornerRadius = UDim.new(0, 8)

    local bgList = Instance.new("UIListLayout", bgMenu)
    bgList.FillDirection = Enum.FillDirection.Horizontal
    bgList.Padding = UDim.new(0, 6)
    bgList.VerticalAlignment = Enum.VerticalAlignment.Center

    local bgPad = Instance.new("UIPadding", bgMenu)
    bgPad.PaddingLeft = UDim.new(0, 6)
    bgPad.PaddingTop = UDim.new(0, 6)
    bgPad.PaddingBottom = UDim.new(0, 6)

    -- Aquí están todas las imágenes, empezando por la Violette que ya tenías
    local backgrounds = {
        "rbxassetid://138565205279879", -- Violette (La que ya estaba)
        "rbxassetid://110465914481151",
    }
    -- Fondos nuevos (imagenes incrustadas). Si el executor no puede cargarlas, simplemente no aparecen.
    do
        local extraBackgrounds = {
            {name = "anime", data = [==[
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
]==]},
            {name = "ojos", data = [==[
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
]==]},
            {name = "gotica", data = [==[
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
]==]},
        }
        for _, e in ipairs(extraBackgrounds) do
            local asset = visionAsset("vision_bg_" .. e.name .. ".jpg", e.data)
            if asset ~= "" then table.insert(backgrounds, asset) end
        end
    end

    bgMenu.CanvasSize = UDim2.new(0, (#backgrounds * 46) + 12, 0, 0)

    for _, bgId in ipairs(backgrounds) do
        local opt = Instance.new("ImageButton", bgMenu)
        opt.Size = UDim2.new(0, 40, 0, 56)
        opt.BackgroundColor3 = Color3.fromRGB(40, 39, 50)
        opt.Image = bgId
        opt.ScaleType = Enum.ScaleType.Crop
        opt.BorderSizePixel = 0
        opt.ZIndex = 151
        Instance.new("UICorner", opt).CornerRadius = UDim.new(0, 6)

        local optStroke = Instance.new("UIStroke", opt)
        optStroke.Color = Color3.fromRGB(147, 112, 214) -- Color morado de tu hub
        optStroke.Thickness = 1
        optStroke.Transparency = 0.5

        hubConnect(opt.MouseButton1Click, function()
            bgImage.Image = bgId
            bgMenu.Visible = false
            pcall(function() saveAllSettings() end) -- Para que se guarde si tienes sistema de guardado
        end)
    end

    hubConnect(bgBtn.MouseButton1Click, function()
        bgMenu.Visible = not bgMenu.Visible
    end)
    -- ==============================================================
    local HEADER_H = 88
    local scriptHeader = Instance.new("Frame", main)
    scriptHeader.Name = "ScriptHeader"
    scriptHeader.Size = UDim2.new(1, -20, 0, HEADER_H)
    scriptHeader.Position = UDim2.new(0, 10, 0, 0)
    scriptHeader.BackgroundTransparency = 1
    scriptHeader.BorderSizePixel = 0
    scriptHeader.ZIndex = 8

    -- Logo "Visión Duels" (reemplaza avatar, nombre, @ e insignia)
    do
        local LOGO_ID = "" -- si subes el logo a Roblox, pon aqui solo los numeros del id
        local LOGO_DATA = [==[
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
]==]
        local function b64decode(data)
            local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
            local map = {}
            for i = 1, #alphabet do map[alphabet:byte(i)] = i - 1 end
            local out, n, buf, bits = {}, 0, 0, 0
            for i = 1, #data do
                local v = map[data:byte(i)]
                if v then
                    buf = buf * 64 + v
                    bits = bits + 6
                    if bits >= 8 then
                        bits = bits - 8
                        local div = 2 ^ bits
                        n = n + 1
                        out[n] = string.char(math.floor(buf / div) % 256)
                        buf = buf % div
                    end
                end
            end
            return table.concat(out)
        end

        local logoAsset = ""
        if LOGO_ID ~= "" then
            logoAsset = "rbxassetid://" .. LOGO_ID
        else
            local getAsset = getcustomasset or getsynasset
            if type(writefile) == "function" and type(getAsset) == "function" then
                local okLogo, asset = pcall(function()
                    writefile("vision_duels_logo.png", b64decode(LOGO_DATA))
                    return getAsset("vision_duels_logo.png")
                end)
                if okLogo and asset then logoAsset = asset end
            end
        end
        LOGO_DATA = nil

        if logoAsset ~= "" then
            local logo = Instance.new("ImageLabel", scriptHeader)
            logo.Name = "Logo"
            logo.Size = UDim2.new(0, 180, 0, 58)
            logo.Position = UDim2.new(0, 0, 0, 15)
            logo.BackgroundTransparency = 1
            logo.Image = logoAsset
            logo.ScaleType = Enum.ScaleType.Fit
            logo.ZIndex = 9
        else
            local logoTxt = Instance.new("TextLabel", scriptHeader)
            logoTxt.Name = "Logo"
            logoTxt.Size = UDim2.new(0, 180, 0, 58)
            logoTxt.Position = UDim2.new(0, 0, 0, 15)
            logoTxt.BackgroundTransparency = 1
            logoTxt.Text = "Visión Duels"
            logoTxt.TextColor3 = Color3.fromRGB(240, 240, 250)
            logoTxt.Font = Enum.Font.GothamBlack
            logoTxt.TextSize = 20
            logoTxt.ZIndex = 9
        end
    end

    mainUIScale = Instance.new("UIScale", main)
    mainUIScale.Scale = uiScaleValue / 100

    local closeBtn = Instance.new("TextButton", main)
    closeBtn.Size = UDim2.new(0, 32, 0, 32)
    closeBtn.Position = UDim2.new(1, -42, 0, 8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    closeBtn.BackgroundTransparency = 0
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "-"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 24
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 200

    hubConnect(closeBtn.MouseEnter, function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(180, 120, 255)}):Play()
    end)
    hubConnect(closeBtn.MouseLeave, function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
    end)

    miniBtn = Instance.new("TextButton", gui)
    miniBtn.Name = "MinimizedFrame"
    miniBtn.Size = UDim2.new(0, 150, 0, 44)
    miniBtn.Position = UDim2.new(0, 18, 0, 60)
    miniBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    miniBtn.BackgroundTransparency = 0
    miniBtn.BorderSizePixel = 0
    miniBtn.Text = "Vision Hub"
    miniBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    miniBtn.Font = Enum.Font.GothamBlack
    miniBtn.TextSize = 16
    miniBtn.AutoButtonColor = false
    miniBtn.ZIndex = 20
    miniBtn.Visible = false
    Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 10)

    -- Logo "Vision Hub" en el boton minimizado
    do
        local MINI_LOGO_DATA = [==[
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
]==]
        local miniAsset = visionAsset("vision_hub_logo.png", MINI_LOGO_DATA)
        if miniAsset ~= "" then
            miniBtn.Text = ""
            miniBtn.Size = UDim2.new(0, 190, 0, 44)
            local miniLogo = Instance.new("ImageLabel", miniBtn)
            miniLogo.Name = "Logo"
            miniLogo.Size = UDim2.new(1, -12, 1, -12)
            miniLogo.Position = UDim2.new(0, 6, 0, 6)
            miniLogo.BackgroundTransparency = 1
            miniLogo.Image = miniAsset
            miniLogo.ScaleType = Enum.ScaleType.Fit
            miniLogo.ZIndex = 21
            miniLogo.Active = false
        end
    end

    local miniUIScale = Instance.new("UIScale", miniBtn)

    hubConnect(miniBtn.MouseEnter, function()
        TS:Create(miniUIScale, TweenInfo.new(0.12), {Scale = 1.05}):Play()
    end)
    hubConnect(miniBtn.MouseLeave, function()
        TS:Create(miniUIScale, TweenInfo.new(0.15), {Scale = 1}):Play()
    end)
    hubConnect(miniBtn.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            TS:Create(miniUIScale, TweenInfo.new(0.08), {Scale = 0.94}):Play()
        end
    end)
    hubConnect(miniBtn.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            TS:Create(miniUIScale, TweenInfo.new(0.12), {Scale = 1}):Play()
        end
    end)

    mainOriginalPosition = main.Position
    hubConnect(main:GetPropertyChangedSignal("Position"), function()
        mainOriginalPosition = main.Position
    end)

    showGui = function()
        if not main then return end
        main.Visible = true
        miniBtn.Visible = false
    end

    hideGui = function()
        if not main or not main.Visible then return end
        main.Visible = false
        miniBtn.Visible = true
    end

    hubConnect(closeBtn.MouseButton1Click, hideGui)
    drag(main, HEADER_H + 4, false)
    hubConnect(miniBtn.MouseButton1Click, showGui)

    local tabContent = Instance.new("Frame", main)
    tabContent.Size = UDim2.new(1, 0, 1, -(HEADER_H + 8))
    tabContent.Position = UDim2.new(0, 0, 0, HEADER_H + 4)
    tabContent.BackgroundTransparency = 1
    tabContent.ClipsDescendants = true
    tabContent.ZIndex = 5

    local mainPage = Instance.new("ScrollingFrame", tabContent)
    mainPage.Size = UDim2.new(1, 0, 1, 0)
    mainPage.Position = UDim2.new(0, 0, 0, 0)
    mainPage.BackgroundTransparency = 1
    mainPage.BorderSizePixel = 0
    mainPage.ClipsDescendants = true
    mainPage.ScrollBarThickness = 0
    mainPage.ScrollBarImageColor3 = getThemeColor()
    mainPage.ScrollBarImageTransparency = 1
    mainPage.CanvasSize = UDim2.new(0, 0, 0, 0)
    mainPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
    mainPage.ScrollingDirection = Enum.ScrollingDirection.Y
    mainPage.ElasticBehavior = Enum.ElasticBehavior.Never
    mainPage.ZIndex = 6

    local singleLayout = Instance.new("UIListLayout", mainPage)
    singleLayout.SortOrder = Enum.SortOrder.LayoutOrder
    singleLayout.Padding = UDim.new(0, 8)
    singleLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

    local singlePadding = Instance.new("UIPadding", mainPage)
    singlePadding.PaddingLeft = UDim.new(0, 8)
    singlePadding.PaddingRight = UDim.new(0, 8)
    singlePadding.PaddingTop = UDim.new(0, 6)
    singlePadding.PaddingBottom = UDim.new(0, 20)

    local pageCounters = {}

    local function getNextOrder(page)
        if not pageCounters[page] then pageCounters[page] = 0 end
        pageCounters[page] = pageCounters[page] + 1
        return pageCounters[page]
    end

    local function mkRow(page, h)
        local f = Instance.new("Frame", page)
        f.Size = UDim2.new(1, -4, 0, h or 42)
        f.BackgroundColor3 = ROW_BG
        f.BackgroundTransparency = 0
        f.BorderSizePixel = 0
        f.LayoutOrder = getNextOrder(page)
        f.ZIndex = 7
        Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)

        local rowStroke = Instance.new("UIStroke", f)
        rowStroke.Color = ROW_BORDER
        rowStroke.Thickness = 1
        rowStroke.Transparency = 1
        rowStroke.Enabled = false

        hubConnect(f.MouseEnter, function()
            if f:GetAttribute("YOUTOn") or f:GetAttribute("YOUTKeepBackground") then return end
            TS:Create(f, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(48, 48, 58)}):Play()
        end)
        hubConnect(f.MouseLeave, function()
            if f:GetAttribute("YOUTOn") or f:GetAttribute("YOUTKeepBackground") then return end
            TS:Create(f, TweenInfo.new(0.15), {BackgroundColor3 = ROW_BG}):Play()
        end)
        return f
    end

    local function mkLabel(row, txt)
        local l = Instance.new("TextLabel", row)
        l.Size = UDim2.new(1, -82, 1, 0)
        l.Position = UDim2.new(0, 12, 0, 0)
        l.BackgroundTransparency = 1
        l.Text = txt
        l.TextColor3 = Color3.fromRGB(240, 240, 250)
        l.Font = Enum.Font.GothamBold
        l.TextSize = 14
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextTruncate = Enum.TextTruncate.AtEnd
        l.TextStrokeTransparency = 1
        l.ZIndex = 8
        return l
    end

    local function connectTap(button, handler)
        local pressed, startPosition = nil, nil
        hubConnect(button.InputBegan, function(input)
            local kind = input.UserInputType
            if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
                pressed, startPosition = input, input.Position
            end
        end)
        hubConnect(button.InputEnded, function(input)
            if input == pressed then
                pressed = nil
                if (input.Position - startPosition).Magnitude <= 6 then handler() end
            end
        end)
    end

    local mkKeyButton
    local TOGGLE_KEYS = {
        ["Auto Left"] = KB.AutoLeft,
        ["Auto Right"] = KB.AutoRight,
        ["Auto Bat"] = KB.AutoBat,
        ["Drop Brainrot"] = KB.DropBrainrot,
        ["TP Down"] = KB.TPFloor,
        ["Insta Reset"] = KB.InstaReset,
        ["Ctrl GUI"] = KB.CtrlGui,
    }

    local function paintToggleRow(row, label, on, badge)
        row:SetAttribute("YOUTOn", on and true or false)
        YOUT_paintToggleBg(row, badge, on, false)
    end

    local function styleKeyBadge(kb)
        kb.AnchorPoint = Vector2.new(0, 0.5)
        kb.Position = UDim2.new(0, 10, 0.5, 0)
        kb.Size = UDim2.new(0, 36, 0, 26)
        kb.BackgroundColor3 = Color3.fromRGB(40, 39, 50)
        kb.BackgroundTransparency = 0
        kb.Font = Enum.Font.GothamBold
        local kbCorner = kb:FindFirstChildOfClass("UICorner")
        if kbCorner then kbCorner.CornerRadius = UDim.new(0, 7) end
        local kbStroke = kb:FindFirstChildOfClass("UIStroke")
        if kbStroke then kbStroke.Enabled = false end
    end

    local function mkToggle(page, txt, cb)
        local row = mkRow(page, 35)
        row:SetAttribute("YOUTKeepBackground", true)
        YOUT_paintToggleBg(row, nil, false, true)
        local toggleLabel = mkLabel(row, txt)
        toggleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        toggleLabel.Position = UDim2.new(0, 0, 0, 0)
        toggleLabel.Size = UDim2.new(1, 0, 1, 0)
        toggleLabel.TextXAlignment = Enum.TextXAlignment.Center
        local toggleKb = TOGGLE_KEYS[txt]
        local badge
        if toggleKb then
            badge = mkKeyButton(row, toggleKb, true)
            styleKeyBadge(badge)
            YOUT_paintToggleBg(row, badge, false, true)
            toggleLabel.Position = UDim2.new(0, 56, 0, 0)
            toggleLabel.Size = UDim2.new(1, -64, 1, 0)
            toggleLabel.TextXAlignment = Enum.TextXAlignment.Left
        end
        local on = false
        local function sv(s)
            on = s and true or false
            paintToggleRow(row, toggleLabel, on, badge)
        end
        local clk = Instance.new("TextButton", row)
        clk.Size = UDim2.new(1, 0, 1, 0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.AutoButtonColor = false
        clk.ZIndex = 12
        connectTap(clk, function()
            on = not on
            sv(on)
            pcall(cb, on)
            task.defer(saveAllSettings)
        end)
        return sv
    end

    local function mkSelector(parent, default, onStep)
        local container = Instance.new("Frame", parent)
        container.Size = UDim2.new(0, 140, 0, 32)
        container.AnchorPoint = Vector2.new(1, 0.5)
        container.Position = UDim2.new(1, -10, 0.5, 0)
        for _, sib in ipairs(parent:GetChildren()) do
            if sib:IsA("TextLabel") then sib.Size = UDim2.new(0, 84, 1, 0) break end
        end
        container.BackgroundColor3 = INP
        container.BackgroundTransparency = 0.08
        container.BorderSizePixel = 0
        container.ZIndex = 8
        Instance.new("UICorner", container).CornerRadius = UDim.new(1, 0)
        local containerStroke = Instance.new("UIStroke", container)
        containerStroke.Color = ROW_BORDER
        containerStroke.Thickness = 1
        containerStroke.Transparency = 0.25

        local label = Instance.new("TextLabel", container)
        label.Size = UDim2.new(1, -56, 1, 0)
        label.Position = UDim2.new(0, 28, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = default
        label.TextColor3 = WHITE
        label.Font = Enum.Font.GothamBold
        label.TextSize = 12
        label.TextTruncate = Enum.TextTruncate.AtEnd
        label.ZIndex = 9

        local idleColor = Color3.fromRGB(118, 96, 188)
        local function arrow(symbol, atRight, direction)
            local btn = Instance.new("TextButton", container)
            btn.Size = UDim2.new(0, 28, 1, 0)
            btn.Position = atRight and UDim2.new(1, -28, 0, 0) or UDim2.new(0, 0, 0, 0)
            btn.BackgroundTransparency = 1
            btn.Text = symbol
            btn.TextColor3 = idleColor
            btn.Font = Enum.Font.GothamBlack
            btn.TextSize = 24
            btn.AutoButtonColor = false
            btn.ZIndex = 10
            hubConnect(btn.InputBegan, function(input)
                local kind = input.UserInputType
                if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
                    TS:Create(btn, TweenInfo.new(0.08), {TextColor3 = WHITE}):Play()
                    TS:Create(containerStroke, TweenInfo.new(0.08), {Color = getThemeColor(), Transparency = 0.1}):Play()
                end
            end)
            hubConnect(btn.InputEnded, function()
                TS:Create(btn, TweenInfo.new(0.2), {TextColor3 = idleColor}):Play()
                TS:Create(containerStroke, TweenInfo.new(0.2), {Color = ROW_BORDER, Transparency = 0.25}):Play()
            end)
            connectTap(btn, function()
                onStep(direction)
                task.defer(saveAllSettings)
            end)
        end
        arrow("\226\128\185", false, -1)
        arrow("\226\128\186", true, 1)
        return label
    end

    local function mkBox(parent, default, w, xOff, cb, reveal)
        local tb = Instance.new("TextBox", parent)
        local bw = w or 50
        local xo = math.max(xOff or 56, bw + 12)
        tb.Size = UDim2.new(0, bw, 0, 24)
        tb.Position = UDim2.new(1, -xo, 0.5, -12)
        tb.BackgroundColor3 = INP
        tb.BackgroundTransparency = 0.7
        tb.BorderSizePixel = 0
        tb.Text = reveal and "..." or tostring(default)
        tb.TextColor3 = WHITE
        tb.Font = Enum.Font.GothamBold
        tb.TextSize = 11
        tb.ClearTextOnFocus = false
        tb.ZIndex = 8
        Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 6)
        local bs = Instance.new("UIStroke", tb)
        bs.Color = Color3.fromRGB(118, 96, 188)
        bs.Thickness = 1.2
        bs.Transparency = 0.25
        if reveal then
            hubConnect(tb.InputBegan, function(input)
                local kind = input.UserInputType
                if (kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch) and not tb:IsFocused() then
                    tb.Text = tostring(reveal())
                end
            end)
            hubConnect(tb.InputEnded, function(input)
                local kind = input.UserInputType
                if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
                    task.delay(0.15, function()
                        if not tb:IsFocused() then tb.Text = "..." end
                    end)
                end
            end)
        end
        hubConnect(tb.Focused, function()
            TS:Create(bs, TweenInfo.new(0.12), {Color = getThemeColor(), Transparency = 0.45}):Play()
        end)
        hubConnect(tb.FocusLost, function()
            TS:Create(bs, TweenInfo.new(0.12), {Color = ROW_BORDER, Transparency = 0.25}):Play()
            if cb then
                local n = tonumber(tb.Text)
                local accepted = n and cb(n)
                if not reveal then
                    if n then
                        if accepted ~= nil then tb.Text = tostring(accepted) end
                    else
                        tb.Text = tostring(default)
                    end
                end
                task.defer(function()
                    saveAllSettings()
                    tb.TextColor3 = Color3.fromRGB(255, 255, 255)
                    tb.TextStrokeColor3 = Color3.fromRGB(147, 112, 214)
                    tb.TextStrokeTransparency = 0.05
                    bs.Color = Color3.fromRGB(118, 96, 188)
                    bs.Transparency = 0.15
                    bs.Thickness = 1.4
                    task.defer(function()
                        tb.TextColor3 = Color3.fromRGB(255, 255, 255)
                        tb.TextStrokeColor3 = Color3.fromRGB(147, 112, 214)
                        tb.TextStrokeTransparency = 0.05
                    end)
                end)
            end
            if reveal then tb.Text = "..." end
        end)
        return tb
    end

    function mkKeyButton(parent, kbEntry, atCorner)
        local btn = Instance.new("TextButton", parent)
        btn.Size = UDim2.new(0, 60, 0, 20)
        btn.AnchorPoint = Vector2.new(1, 0.5)
        btn.Position = atCorner and UDim2.new(1, -8, 0.5, 0) or UDim2.new(1, -58, 0.5, 0)
        btn.BackgroundColor3 = Color3.fromRGB(118, 96, 188)
        btn.BackgroundTransparency = 0.5
        btn.BorderSizePixel = 0
        local function getLabel() return getKeybindDisplayName(kbEntry) end
        btn.Text = getLabel()
        btn.TextColor3 = WHITE
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 9
        btn.ZIndex = 14
        btn.AutoButtonColor = false
        btn.TextScaled = true
        local kbSize = Instance.new("UITextSizeConstraint", btn)
        kbSize.MaxTextSize = 14
        kbSize.MinTextSize = 8
        local kbPad = Instance.new("UIPadding", btn)
        kbPad.PaddingLeft = UDim.new(0, 3)
        kbPad.PaddingRight = UDim.new(0, 3)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
        local bs = Instance.new("UIStroke", btn)
        bs.Color = Color3.fromRGB(118, 96, 188)
        bs.Thickness = 1.2
        local li = false; local lc; local pv = btn.Text; local listenStart = 0
        hubConnect(btn.Activated, function()
            if li then li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; btn.Text = pv; btn.TextColor3 = WHITE; return end
            pv = btn.Text; li = true; _anyKeyListening = true; listenStart = _tick(); btn.Text = "..."; btn.TextColor3 = WHITE
            lc = hubConnect(UIS.InputBegan, function(inp)
                if not li then return end
                if inp.KeyCode == Enum.KeyCode.Escape then li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end; btn.Text = pv; btn.TextColor3 = WHITE; return end
                local isGp = isGamepadInput(inp)
                if isGp and _tick()-listenStart < 0.15 then return end
                if not isBindableInput(inp) then return end
                btn.Text = inp.KeyCode.Name; pv = inp.KeyCode.Name; btn.TextColor3 = WHITE
                li = false; _anyKeyListening = false; if lc then lc:Disconnect(); lc = nil end
                if isGp then
                    kbEntry.gp = inp.KeyCode; kbEntry.kb = nil
                    clearDuplicateKeybinds(kbEntry, "gp")
                else
                    kbEntry.kb = inp.KeyCode; kbEntry.gp = nil
                    clearDuplicateKeybinds(kbEntry, "kb")
                end
                for _, ref in ipairs(keyButtonRefs) do
                    ref.btn.Text = getKeybindDisplayName(ref.entry)
                end
                task.defer(function() saveAllSettings() end)
            end)
        end)
        table.insert(keyButtonRefs, {btn = btn, entry = kbEntry})
        return btn
    end

    do local row = mkRow(mainPage, 42); mkLabel(row, "Normal Speed"); normalBox = mkBox(row, NS, 50, 56, function(v) if v > 0 and v <= 500 then NS = v; applySpeedNow() end return NS end) end
    do local row = mkRow(mainPage, 42); mkLabel(row, "Carry Speed"); carryBox = mkBox(row, CS, 50, 56, function(v) if v > 0 and v <= 500 then CS = v; applySpeedNow() end return CS end) end
    do local row = mkRow(mainPage, 42); mkLabel(row, "Lagger Normal"); laggerBox = mkBox(row, LAGGER_SPEED, 50, 56, function(v) if v > 0 and v <= 500 then LAGGER_SPEED = v; applySpeedNow() end return LAGGER_SPEED end) end
    do local row = mkRow(mainPage, 42); mkLabel(row, "Lagger Carry"); lagger2Box = mkBox(row, LAGGER_CARRY_SPEED, 50, 56, function(v) if v > 0 and v <= 500 then LAGGER_CARRY_SPEED = v; applySpeedNow() end return LAGGER_CARRY_SPEED end) end

    do
        local row = mkRow(mainPage, 35)
        modeRowRef = row
        row:SetAttribute("YOUTKeepBackground", true)
        YOUT_paintToggleBg(row, nil, false, true)
        modeTitleLbl = mkLabel(row, "Carry Mode")
        modeValLbl = Instance.new("TextLabel", row)
        modeValLbl.Size = UDim2.new(0, 116, 0, 14)
        modeValLbl.Position = UDim2.new(0, 56, 0, 20)
        modeValLbl.BackgroundTransparency = 1
        modeValLbl.Text = "Normal"
        modeValLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        modeValLbl.Font = Enum.Font.GothamBold
        modeValLbl.TextSize = 10
        modeValLbl.TextXAlignment = Enum.TextXAlignment.Left
        modeValLbl.ZIndex = 8
        modeBadgeRef = mkKeyButton(row, KB.CarryToggle, true)
        styleKeyBadge(modeBadgeRef)
        YOUT_paintToggleBg(modeRowRef, modeBadgeRef, false, true)
        local clk = Instance.new("TextButton", row)
        clk.Size = UDim2.new(1,0,1,0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.AutoButtonColor = false
        clk.ZIndex = 8
        hubConnect(clk.MouseButton1Click, function() toggleCarryMode() end)
    end

    do
        local row = mkRow(mainPage, 35)
        laggerRowRef = row
        row:SetAttribute("YOUTKeepBackground", true)
        YOUT_paintToggleBg(row, nil, false, true)
        laggerTitleLbl = mkLabel(row, "Lagger Mode")
        laggerValLbl = Instance.new("TextLabel", row)
        laggerValLbl.Size = UDim2.new(0, 116, 0, 14)
        laggerValLbl.Position = UDim2.new(0, 56, 0, 20)
        laggerValLbl.BackgroundTransparency = 1
        laggerValLbl.Text = ""
        laggerValLbl.TextColor3 = Color3.fromRGB(31, 43, 91)
        laggerValLbl.Font = Enum.Font.GothamBold
        laggerValLbl.TextSize = 10
        laggerValLbl.TextXAlignment = Enum.TextXAlignment.Left
        laggerValLbl.ZIndex = 8
        laggerBadgeRef = mkKeyButton(row, KB.LaggerMode, true)
        styleKeyBadge(laggerBadgeRef)
        YOUT_paintToggleBg(laggerRowRef, laggerBadgeRef, false, true)
        local lagClk = Instance.new("TextButton", row)
        lagClk.Size = UDim2.new(1,0,1,0)
        lagClk.BackgroundTransparency = 1
        lagClk.Text = ""
        lagClk.AutoButtonColor = false
        lagClk.ZIndex = 8
        hubConnect(lagClk.MouseButton1Click, function() toggleLaggerCycle() end)
        refreshSpeedModeLabel()
    end

    autoLeftSetVisual = mkToggle(mainPage, "Auto Left", function(on)
        autoLeftEnabled = on
        if on then startAutoLeft() else stopAutoLeft() end
        if mobSetAutoLeft then mobSetAutoLeft(on) end
    end)
    autoRightSetVisual = mkToggle(mainPage, "Auto Right", function(on)
        autoRightEnabled = on
        if on then startAutoRight() else stopAutoRight() end
        if mobSetAutoRight then mobSetAutoRight(on) end
    end)
    setInfJumpVisual = mkToggle(mainPage, "Infinite Jump", function(on)
        infJumpEnabled = on
        if on then InfiniteJump.start() else InfiniteJump.stop() end
    end)
    setInfJumpVisual(infJumpEnabled)

    setAntiRagVisual = mkToggle(mainPage, "Anti Ragdoll", function(on)
        if on then startAntiRagdoll(); antiRagdollMode = "on" else stopAntiRagdoll(); antiRagdollMode = "off" end
        saveAllSettings()
    end)
    if setAntiRagVisual then setAntiRagVisual(antiRagdollMode == "on") end

    setAntiDieVisual = mkToggle(mainPage, "Anti Die", function(on)
        antiDieEnabled = on
        if on then AntiDieModule.start() else AntiDieModule.stop() end
        saveAllSettings()
    end)
    if setAntiDieVisual then setAntiDieVisual(antiDieEnabled) end

    setUnwalkVisual = mkToggle(mainPage, "Unwalk", function(on)
        unwalkEnabled = on
        if on then startUnwalk() else stopUnwalk() end
    end)

    autoBatSetVisual = mkToggle(mainPage, "Auto Bat", function(on)
        if on then enableAutoBat() else disableAutoBat() end
        if mobSetAutoBat then mobSetAutoBat(on) end
    end)
    do
        local row = mkRow(mainPage, 42)
        mkLabel(row, "Speed Aimbot")
        batAimbotSpeedBox = mkBox(row, AIMBOT_SPEED, 50, 56, function(v)
            AIMBOT_SPEED = _clamp(_floor(v + 0.5), 8, 120)
            if batAimbotSpeedBox then batAimbotSpeedBox.Text = tostring(AIMBOT_SPEED) end
            saveAllSettings()
        end)
    end
    autoSwingSetVisual = mkToggle(mainPage, "Auto Swing", function(on)
        autoSwingEnabled = on
        saveAllSettings()
    end)
    if autoSwingSetVisual then autoSwingSetVisual(autoSwingEnabled) end

    bodyLockSetVisual = mkToggle(mainPage, "Lock Enemy", function(on)
        bodyLockEnabled = on
        if on then
            if _blSuppressCount == 0 then startBodyLock() end
        else
            stopBodyLock()
        end
    end)
    do
        local row = mkRow(mainPage, 42)
        mkLabel(row, "Lock Enemy Range")
        bodyLockRangeBox = mkBox(row, bodyLockRange, 50, 56, function(v)
            if v and v > 0 then
                bodyLockRange = _clamp(_floor(v), 5, 200)
                if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
                saveAllSettings()
            end
        end)
    end

    setBatCounterVisual = mkToggle(mainPage, "Bat Counter", function(on)
        batCounterEnabled = on
        if on then startBatCounter() else stopBatCounter() end
    end)
    setMedusaVisual = mkToggle(mainPage, "Medusa Counter", function(on)
        medusaCounterEnabled = on
        if on then
            if LP.Character then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
        else
            stopMedusaCounter()
        end
        if setMedusaVisual then setMedusaVisual(on) end
    end)

    dropBrainrotSetVisual = mkToggle(mainPage, "Drop Brainrot", function(on)
        if on then
            executeDropWithToggle(function(v)
                dropBrainrotSetVisual(v)
                if mobSetDropBR then mobSetDropBR(v) end
            end)
        end
    end)
    do
        local row = mkRow(mainPage, 42)
        mkLabel(row, "Drop Mode")
        dropModeBtnRef = mkSelector(row, dropMode == 1 and "Fling" or "Jump Drop", function()
            if dropActive then stopDropBrainrot() end
            dropMode = dropMode == 1 and 2 or 1
            dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop"
            saveAllSettings()
        end)
    end

    tpDownSetVisual = mkToggle(mainPage, "TP Down", function(on)
        if on then
            pcall(doTpDown)
            task.delay(0.35, function() if tpDownSetVisual then tpDownSetVisual(false) end end)
        end
    end)
    instaResetSetVisual = mkToggle(mainPage, "Insta Reset", function(on)
        if on then
            if triggerInstaReset then pcall(triggerInstaReset) end
            task.delay(0.35, function() if instaResetSetVisual then instaResetSetVisual(false) end end)
        end
    end)
    ctrlGuiSetVisual = mkToggle(mainPage, "Ctrl GUI", function(on)
        if on then
            -- minimiza el menu; se abre/cierra tambien con la tecla asignada
            task.delay(0.12, function()
                if hideGui then pcall(hideGui) end
                if ctrlGuiSetVisual then ctrlGuiSetVisual(false) end
            end)
        end
    end)


    do
        local row = mkRow(mainPage, 42)
        row.BackgroundColor3 = Color3.fromRGB(72, 58, 105)
        row:SetAttribute("YOUTKeepBackground", true)
        mkLabel(row, "Anim Pack")
        local currentIndex = 1
        for i, entry in ipairs(ANIM_PACK_ORDER) do
            if entry[2] == currentAnimPack then currentIndex = i; break end
        end
        animSelectorLabel = mkSelector(row, ANIM_PACK_ORDER[currentIndex][2], function(direction)
            local idx = 1
            for i, entry in ipairs(ANIM_PACK_ORDER) do
                if entry[2] == currentAnimPack then idx = i; break end
            end
            local newIdx = idx + direction
            if newIdx < 1 then newIdx = #ANIM_PACK_ORDER end
            if newIdx > #ANIM_PACK_ORDER then newIdx = 1 end
            local packName = ANIM_PACK_ORDER[newIdx][2]
            if packName == "OFF" then stopAnimPack() else startAnimPack(packName) end
            if animSelectorLabel then animSelectorLabel.Text = packName end
            saveAllSettings()
        end)
    end
    do
        local row = mkRow(mainPage, 42)
        row.BackgroundColor3 = Color3.fromRGB(72, 58, 105)
        row:SetAttribute("YOUTKeepBackground", true)
        mkLabel(row, "Body Type")
        bodyTypeSelectorLabel = mkSelector(row, bodyTypeValue, function(direction)
            local idx = 1
            for i, m in ipairs(BODY_TYPE_ORDER) do if m == bodyTypeValue then idx = i; break end end
            local newIdx = idx + direction
            if newIdx < 1 then newIdx = #BODY_TYPE_ORDER end
            if newIdx > #BODY_TYPE_ORDER then newIdx = 1 end
            pcall(setBodyType, BODY_TYPE_ORDER[newIdx])
            if bodyTypeSelectorLabel then bodyTypeSelectorLabel.Text = BODY_TYPE_ORDER[newIdx] end
        end)
    end

    do
        local headlessOn = cosmeticValue == "Headless" or cosmeticValue == "Both"
        local korbloxOn = cosmeticValue == "Korblox" or cosmeticValue == "Both"

        headlessSetVisual = mkToggle(mainPage, "Headless", function(on)
            headlessOn = on
            local mode = headlessOn and (korbloxOn and "Both" or "Headless")
                or (korbloxOn and "Korblox" or "OFF")
            pcall(setCosmetic, mode)
        end)
        korbloxSetVisual = mkToggle(mainPage, "Korblox", function(on)
            korbloxOn = on
            local mode = headlessOn and (korbloxOn and "Both" or "Headless")
                or (korbloxOn and "Korblox" or "OFF")
            pcall(setCosmetic, mode)
        end)
        headlessSetVisual(headlessOn)
        korbloxSetVisual(korbloxOn)
    end

    do
        local row = mkRow(mainPage, 42)
        mkLabel(row, "Skin")
        outfitSelectorLabel = mkSelector(row, OUTFITS[currentOutfitIndex].label, function(direction)
            local newIndex = currentOutfitIndex + direction
            if newIndex < 1 then newIndex = #OUTFITS end
            if newIndex > #OUTFITS then newIndex = 1 end
            currentOutfitIndex = newIndex
            pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            if outfitSelectorLabel then
                outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
            end
            saveAllSettings()
        end)
    end

    -- Skins de bate y Medusa (de Kill Hub)
    for _, skinEntry in ipairs({{"sword", "Bat Skin"}, {"medusa", "Medusa"}}) do
        local skinKind = skinEntry[1]
        local row = mkRow(mainPage, 42)
        mkLabel(row, skinEntry[2])
        VisionSkins.views[skinKind] = mkSelector(row, VisionSkins.Get(skinKind), function(direction)
            VisionSkins.Cycle(skinKind, direction)
        end)
    end

    do
        local row = mkRow(mainPage, 35)
        row:SetAttribute("YOUTKeepBackground", true)
        YOUT_paintToggleBg(row, nil, false, true)
        local fovLabel = mkLabel(row, "FOV")
        fovLabel.Position = UDim2.new(0, 0, 0, 0)
        fovLabel.Size = UDim2.new(1, 0, 1, 0)
        fovLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        fovLabel.TextXAlignment = Enum.TextXAlignment.Center
        local fovOn = false
        local function setFov(state)
            fovOn = state == true
            fovEnabled = fovOn
            paintToggleRow(row, fovLabel, fovOn)
            if fovOn then enableFov() else disableFov() end
            saveAllSettings()
        end
        local fovClick = Instance.new("TextButton", row)
        fovClick.Size = UDim2.new(1,0,1,0)
        fovClick.BackgroundTransparency = 1
        fovClick.Text = ""
        fovClick.AutoButtonColor = false
        fovClick.ZIndex = 12
        hubConnect(fovClick.MouseButton1Click, function() setFov(not fovOn) end)
        fovToggleSetter = setFov
    end
    setAntiLagVisual = mkToggle(mainPage, "Anti Lag", function(on)
        if on then enableAntiLag() else disableAntiLag() end
    end)
    setPotatoVisual = mkToggle(mainPage, "Potato Graphics", function(on)
        if on then enablePotatoGraphics() else disablePotatoGraphics() end
        potatoGraphicsEnabled = on
        saveAllSettings()
    end)
    if setPotatoVisual then setPotatoVisual(potatoGraphicsEnabled) end
    setShinyVisual = mkToggle(mainPage, "Shiny Mode", function(on)
        shinyModeEnabled = on == true
        if shinyModeEnabled then startYOUTShiny() else stopYOUTShiny() end
        saveAllSettings()
    end)
    do
        local row = mkRow(mainPage, 42)
        mkLabel(row, "Sky Theme")
        skySelectorLabel = mkSelector(row, skyTheme, function(direction)
            local idx = 1
            for i, option in ipairs(SKY_PRESETS_LIST) do
                if option == skyTheme then idx = i; break end
            end
            local newIdx = idx + direction
            if newIdx < 1 then newIdx = #SKY_PRESETS_LIST end
            if newIdx > #SKY_PRESETS_LIST then newIdx = 1 end
            local name = SKY_PRESETS_LIST[newIdx]
            local ok, applied = pcall(applyCustomSky, name)
            if ok and applied then
                skyTheme = name
                if skySelectorLabel then skySelectorLabel.Text = name end
            elseif skySelectorLabel then
                skySelectorLabel.Text = skyTheme
            end
            saveAllSettings()
        end)
    end

    setESPBoxVisual = mkToggle(mainPage, "ESP Box", function(on) toggleESPBox(on) end)
    setESPLineVisual = mkToggle(mainPage, "ESP Line", function(on)
        if on then startESPLine() else stopESPLine() end
    end)

    setLockUIVisual = mkToggle(mainPage, "Lock UI", function(on)
        toggleLockUI(on)
    end)
    do
        local row = mkRow(mainPage, 42)
        mkLabel(row, "UI Scale")
        uiScaleBox = mkBox(row, uiScaleValue, 50, 56, function(v)
            local n = _clamp(_floor(v + 0.5), 50, 150)
            uiScaleValue = n
            if mainUIScale then mainUIScale.Scale = n / 100 end
            if uiScaleBox then uiScaleBox.Text = tostring(n) end
        end)
    end
    do
        local row = mkRow(mainPage, 42)
        mkLabel(row, "Auto Steal Scale")
        autoStealScaleBox = mkBox(row, autoStealScaleValue, 50, 56, function(v)
            local n = _clamp(_floor(v + 0.5), 50, 200)
            autoStealScaleValue = n
            if pbFrame then
                local scale = pbFrame:FindFirstChild("AutoStealUIScale")
                if scale then scale.Scale = n / 100 end
            end
            if autoStealScaleBox then autoStealScaleBox.Text = tostring(n) end
        end)
    end
    do
        local row = mkRow(mainPage, 42)
        mkLabel(row, "Button Scale")
        buttonScaleBox = mkBox(row, _floor(floatingButtonScale * 100), 50, 56, function(v)
            local val = _clamp(_floor(v + 0.5), 50, 200)
            floatingButtonScale = val / 100
            if buttonScaleBox then buttonScaleBox.Text = tostring(val) end
            applyFloatingButtonScale()
        end)
    end
    setHideButtonsVisual = mkToggle(mainPage, "Hide Button", function(on)
        toggleHideButtons(on)
    end)

    setInstaGrab = mkToggle(mainPage, "Auto Steal", function(on)
        CONFIG.AUTO_STEAL_ENABLED = on
        if on then pcall(startAutoSteal) else stopAutoSteal() end
        updateProgressBarVisibility()
    end)
    do
        local row = mkRow(mainPage, 42)
        mkLabel(row, "Steal Radius")
        radInput = mkBox(row, CONFIG.STEAL_RANGE, 50, 56, function(v)
            if v and v >= 5 and v <= 300 then
                CONFIG.STEAL_RANGE = _floor(v+0.5)
                Steal.StealRadius = CONFIG.STEAL_RANGE
                radInput.Text = tostring(CONFIG.STEAL_RANGE)
                if progressRadiusLabel then progressRadiusLabel.Text = "Radius: " .. tostring(CONFIG.STEAL_RANGE) end
                saveAllSettings()
            end
        end)
    end

    do
        local row = mkRow(mainPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local resetPosBtn = Instance.new("TextButton", row)
        resetPosBtn.Size = UDim2.new(1, -12, 0.8, 0)
        resetPosBtn.Position = UDim2.new(0, 6, 0.1, 0)
        resetPosBtn.BackgroundColor3 = Color3.fromRGB(147, 112, 214)
        resetPosBtn.BorderSizePixel = 0
        resetPosBtn.Text = "RESET POSITIONS"
        resetPosBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        resetPosBtn.Font = Enum.Font.GothamBold
        resetPosBtn.TextSize = 13
        resetPosBtn.AutoButtonColor = false
        resetPosBtn.ZIndex = 8
        Instance.new("UICorner", resetPosBtn).CornerRadius = UDim.new(0, 10)
        local resetStroke = Instance.new("UIStroke", resetPosBtn)
        resetStroke.Color = getThemeColor()
        resetStroke.Thickness = 1.5
        resetStroke.Transparency = 0.4
        hubConnect(resetPosBtn.MouseEnter, function()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(172, 142, 228)}):Play()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255,255,255)}):Play()
        end)
        hubConnect(resetPosBtn.MouseLeave, function()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(147, 112, 214)}):Play()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        end)
        local resetDebounce = false
        hubConnect(resetPosBtn.MouseButton1Click, function()
            if resetDebounce then return end
            resetDebounce = true
            resetFloatingPositions()
            resetPosBtn.Text = "RESET"
            task.delay(1.2, function()
                if resetPosBtn and resetPosBtn.Parent then
                    resetPosBtn.Text = "RESET POSITIONS"
                    resetDebounce = false
                end
            end)
        end)
    end
    do
        local row = mkRow(mainPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local delBtn = Instance.new("TextButton", row)
        delBtn.Size = UDim2.new(1, -12, 0.8, 0)
        delBtn.Position = UDim2.new(0, 6, 0.1, 0)
        delBtn.BackgroundColor3 = Color3.fromRGB(40, 39, 50)
        delBtn.BorderSizePixel = 0
        delBtn.Text = "RESET ALL SETTINGS"
        delBtn.TextColor3 = Color3.fromRGB(200, 185, 250)
        delBtn.Font = Enum.Font.GothamBold
        delBtn.TextSize = 13
        delBtn.AutoButtonColor = false
        delBtn.ZIndex = 8
        Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 10)
        local delStroke = Instance.new("UIStroke", delBtn)
        delStroke.Color = Color3.fromRGB(147, 112, 214)
        delStroke.Thickness = 1.5
        delStroke.Transparency = 0.4
        hubConnect(delBtn.MouseEnter, function()
            TS:Create(delBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(172, 142, 228)}):Play()
            TS:Create(delBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255,255,255)}):Play()
        end)
        hubConnect(delBtn.MouseLeave, function()
            TS:Create(delBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(40, 39, 50)}):Play()
            TS:Create(delBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(200, 185, 250)}):Play()
        end)
        local deleteState = 0
        local originalDeleteText = "RESET ALL SETTINGS"
        local delDebounce = false
        hubConnect(delBtn.MouseButton1Click, function()
            if delDebounce then return end
            if deleteState == 0 then
                deleteState = 1
                delBtn.Text = "CONFIRM?"
                delBtn.BackgroundColor3 = Color3.fromRGB(110, 88, 195)
                delBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                task.delay(2, function()
                    if delBtn and delBtn.Parent and deleteState == 1 then
                        deleteState = 0
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = Color3.fromRGB(40, 39, 50)
                        delBtn.TextColor3 = Color3.fromRGB(200, 185, 250)
                    end
                end)
            elseif deleteState == 1 then
                delDebounce = true
                local invoked, success = pcall(resetToFactoryDefaults)
                success = invoked and success
                delBtn.Text = success and "SETTINGS RESET" or "ERROR"
                delBtn.BackgroundColor3 = Color3.fromRGB(40, 39, 50)
                delBtn.TextColor3 = Color3.fromRGB(200, 185, 250)
                deleteState = 0
                task.delay(1.5, function()
                    if delBtn and delBtn.Parent then
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = Color3.fromRGB(40, 39, 50)
                        delBtn.TextColor3 = Color3.fromRGB(200, 185, 250)
                        delDebounce = false
                    end
                end)
            end
        end)
    end

    do -- barra Auto Steal (bloque para no exceder el limite de locals)
    pbFrame = Instance.new("Frame", gui)
    pbFrame.Name = "YOUTAutoGrabBar"
    pbFrame.Size = UDim2.new(0, 300, 0, 62)
    local autoStealUIScale = Instance.new("UIScale", pbFrame)
    autoStealUIScale.Name = "AutoStealUIScale"
    autoStealUIScale.Scale = autoStealScaleValue / 100
    pbFrame.AnchorPoint = Vector2.new(0.5, 1)
    pbFrame.Position = UDim2.new(0.5, 0, 1, -24)
    pbFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    pbFrame.BackgroundTransparency = 0
    pbFrame.BorderSizePixel = 0
    pbFrame.Active = true
    pbFrame.Visible = true
    pbFrame.ZIndex = 500
    pbFrame.ClipsDescendants = true
    Instance.new("UICorner", pbFrame).CornerRadius = UDim.new(0, 10)
    local pbBorder = Instance.new("UIStroke", pbFrame)
    pbBorder.Color = Color3.fromRGB(35, 35, 35)
    pbBorder.Thickness = 1.2
    pbBorder.Transparency = 0

    if savedProgressBarPos then
        pbFrame.Position = UDim2.new(
            savedProgressBarPos.XScale or 0.5,
            savedProgressBarPos.XOffset or 0,
            savedProgressBarPos.YScale or 1,
            savedProgressBarPos.YOffset or -24
        )
    end

    -- Imagen de fondo
    local bgImage = Instance.new("ImageLabel", pbFrame)
    bgImage.Name = "BgImage"
    bgImage.Size = UDim2.new(1, 0, 1, 0)
    bgImage.BackgroundTransparency = 1
    bgImage.Image = "rbxassetid://138950345526090"
    bgImage.ImageTransparency = 0.35
    bgImage.ScaleType = Enum.ScaleType.Crop
    bgImage.ZIndex = 501
    bgImage.Active = false
    Instance.new("UICorner", bgImage).CornerRadius = UDim.new(0, 10)

    -- Titulo "vision"
    local titleMain = Instance.new("TextLabel", pbFrame)
    titleMain.Size = UDim2.new(0, 84, 0, 26)
    titleMain.Position = UDim2.new(0, 8, 0, 8)
    titleMain.BackgroundTransparency = 1
    titleMain.Text = "vision"
    titleMain.TextColor3 = Color3.fromRGB(115, 45, 195)
    titleMain.Font = Enum.Font.GothamBlack
    titleMain.TextSize = 22
    titleMain.TextXAlignment = Enum.TextXAlignment.Left
    titleMain.ZIndex = 505

    -- Subtitulo "AUTO STEAL"
    local titleSub = Instance.new("TextLabel", pbFrame)
    titleSub.Size = UDim2.new(0, 84, 0, 16)
    titleSub.Position = UDim2.new(0, 8, 0, 33)
    titleSub.BackgroundTransparency = 1
    titleSub.Text = "AUTO STEAL"
    titleSub.TextColor3 = Color3.fromRGB(90, 35, 160)
    titleSub.Font = Enum.Font.GothamBlack
    titleSub.TextSize = 12
    titleSub.TextXAlignment = Enum.TextXAlignment.Left
    titleSub.ZIndex = 505

    -- Separador vertical
    local sep = Instance.new("Frame", pbFrame)
    sep.Size = UDim2.new(0, 1, 0, 40)
    sep.Position = UDim2.new(0, 95, 0.5, -20)
    sep.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    sep.BorderSizePixel = 0
    sep.ZIndex = 504

    -- Contenedor de la barra
    local barArea = Instance.new("Frame", pbFrame)
    barArea.Size = UDim2.new(0, 130, 0, 32)
    barArea.Position = UDim2.new(0, 103, 0.5, -16)
    barArea.BackgroundTransparency = 1
    barArea.ZIndex = 504

    local barLabel = Instance.new("TextLabel", barArea)
    barLabel.Size = UDim2.new(1, 0, 0, 10)
    barLabel.BackgroundTransparency = 1
    barLabel.Text = "STEAL PROGRESS"
    barLabel.TextColor3 = Color3.fromRGB(100, 50, 165)
    barLabel.Font = Enum.Font.GothamBold
    barLabel.TextSize = 7
    barLabel.TextXAlignment = Enum.TextXAlignment.Left
    barLabel.ZIndex = 505

    local barBg = Instance.new("Frame", barArea)
    barBg.Name = "StealBarTrack"
    barBg.Size = UDim2.new(1, 0, 0, 12)
    barBg.Position = UDim2.new(0, 0, 0, 12)
    barBg.BackgroundColor3 = Color3.fromRGB(22, 10, 38)
    barBg.BorderSizePixel = 0
    barBg.ZIndex = 504
    Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

    progressFill = Instance.new("Frame", barBg)
    progressFill.Name = "ProgressFill"
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressFill.BackgroundColor3 = Color3.fromRGB(110, 40, 190)
    progressFill.BorderSizePixel = 0
    progressFill.ZIndex = 505
    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)

    -- Porcentaje
    local pctMiniLbl = Instance.new("TextLabel", barArea)
    pctMiniLbl.Name = "StealPercent"
    pctMiniLbl.Size = UDim2.new(0.4, 0, 0, 10)
    pctMiniLbl.Position = UDim2.new(0, 0, 0, 26)
    pctMiniLbl.BackgroundTransparency = 1
    pctMiniLbl.Text = "0%"
    pctMiniLbl.TextColor3 = Color3.fromRGB(130, 65, 210)
    pctMiniLbl.Font = Enum.Font.GothamBold
    pctMiniLbl.TextSize = 8
    pctMiniLbl.TextXAlignment = Enum.TextXAlignment.Left
    pctMiniLbl.ZIndex = 506
    progressPct = pctMiniLbl

    -- Radio (a la derecha del porcentaje)
    progressRadiusLabel = Instance.new("TextLabel", barArea)
    progressRadiusLabel.Name = "StealModeInfo"
    progressRadiusLabel.Size = UDim2.new(0.6, 0, 0, 10)
    progressRadiusLabel.Position = UDim2.new(0.4, 0, 0, 26)
    progressRadiusLabel.BackgroundTransparency = 1
    progressRadiusLabel.Text = "Radius: " .. tostring(CONFIG.STEAL_RANGE)
    progressRadiusLabel.TextColor3 = Color3.fromRGB(100, 50, 165)
    progressRadiusLabel.Font = Enum.Font.GothamBold
    progressRadiusLabel.TextSize = 8
    progressRadiusLabel.TextXAlignment = Enum.TextXAlignment.Right
    progressRadiusLabel.ZIndex = 506

    -- Boton ON/OFF (sincronizado con el toggle "Auto Steal" del menu)
    local stealTog = Instance.new("TextButton", pbFrame)
    stealTog.Name = "StealToggle"
    stealTog.Size = UDim2.new(0, 46, 0, 22)
    stealTog.Position = UDim2.new(1, -50, 0.5, -11)
    stealTog.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    stealTog.BackgroundTransparency = 0
    stealTog.Text = "OFF"
    stealTog.TextColor3 = Color3.fromRGB(120, 120, 120)
    stealTog.Font = Enum.Font.GothamBold
    stealTog.TextSize = 10
    stealTog.AutoButtonColor = false
    stealTog.ZIndex = 506
    Instance.new("UICorner", stealTog).CornerRadius = UDim.new(0, 6)
    local stealTogStroke = Instance.new("UIStroke", stealTog)
    stealTogStroke.Color = Color3.fromRGB(45, 45, 45)
    stealTogStroke.Thickness = 1.2
    stealTogStroke.Transparency = 0

    YOUT_refreshStealBarToggle = function()
        if not (stealTog and stealTog.Parent) then return end
        local on = CONFIG.AUTO_STEAL_ENABLED == true
        if on then
            stealTog.Text = "ON"
            stealTog.BackgroundColor3 = Color3.fromRGB(70, 25, 130)
            stealTog.TextColor3 = Color3.fromRGB(255, 255, 255)
            stealTogStroke.Color = Color3.fromRGB(115, 45, 195)
        else
            stealTog.Text = "OFF"
            stealTog.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            stealTog.TextColor3 = Color3.fromRGB(120, 120, 120)
            stealTogStroke.Color = Color3.fromRGB(45, 45, 45)
        end
    end
    YOUT_refreshStealBarToggle()

    -- Ping (debajo del boton ON/OFF)
    local pingLbl = Instance.new("TextLabel", pbFrame)
    pingLbl.Name = "StealPing"
    pingLbl.AnchorPoint = Vector2.new(0.5, 0)
    pingLbl.Size = UDim2.new(0, 56, 0, 12)
    pingLbl.Position = UDim2.new(1, -27, 1, -16)
    pingLbl.BackgroundTransparency = 1
    pingLbl.Text = "PING --"
    pingLbl.TextColor3 = Color3.fromRGB(130, 65, 210)
    pingLbl.Font = Enum.Font.GothamBold
    pingLbl.TextSize = 8
    pingLbl.ZIndex = 506

    local StatsService = game:GetService("Stats")
    local function readPingMs()
        local ok, v = pcall(function()
            return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if ok and type(v) == "number" then return v end
        local ok2, p = pcall(function() return LP:GetNetworkPing() end)
        if ok2 and type(p) == "number" then return p * 2000 end
        return nil
    end
    hubSpawn(function()
        while pingLbl and pingLbl.Parent do
            local ms = readPingMs()
            pingLbl.Text = ms and ("PING " .. math.floor(ms + 0.5) .. " ms") or "PING --"
            task.wait(0.5)
        end
    end)

    hubConnect(stealTog.MouseButton1Click, function()
        local on = not (CONFIG.AUTO_STEAL_ENABLED == true)
        CONFIG.AUTO_STEAL_ENABLED = on
        if setInstaGrab then setInstaGrab(on) end
        if on then pcall(startAutoSteal) else stopAutoSteal() end
        YOUT_refreshStealBarToggle()
        task.defer(saveAllSettings)
    end)

    end

    local function applyValueTextOutline(obj)
        if obj:IsA("TextBox") then
            obj.TextColor3 = Color3.fromRGB(255, 255, 255)
            obj.TextStrokeColor3 = Color3.fromRGB(147, 112, 214)
            obj.TextStrokeTransparency = 0.1
        elseif obj:IsA("TextLabel") and obj.Text:match("^%s*[-+]?%d[%d%.]*%s*$") then
            obj.TextColor3 = Color3.fromRGB(255, 255, 255)
            obj.TextStrokeColor3 = Color3.fromRGB(147, 112, 214)
            obj.TextStrokeTransparency = 0.1
        end
    end
    for _, obj in ipairs(gui:GetDescendants()) do
        applyValueTextOutline(obj)
        if obj:IsA("TextBox") or obj:IsA("TextLabel") then
            hubConnect(obj:GetPropertyChangedSignal("Text"), function()
                applyValueTextOutline(obj)
            end)
        end
    end
    hubConnect(gui.DescendantAdded, function(obj)
        applyValueTextOutline(obj)
        if obj:IsA("TextBox") or obj:IsA("TextLabel") then
            hubConnect(obj:GetPropertyChangedSignal("Text"), function()
                applyValueTextOutline(obj)
            end)
        end
    end)

    drag(pbFrame)
end

function createMobilePanel()
    local panel = Instance.new("ScreenGui")
    panel.Name = "YOUTMobilePanel"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.DisplayOrder = 1000
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local BTN_W, BTN_H = 80, 48
    local buttons = {}
    local buttonNames = {"DropBR", "AutoLeft", "AutoBat", "AutoRight", "TpDown", "Carry", "Lagger1", "Lagger2", "InstaReset"}
    local buttonTexts = {"DROP\nBR", "AUTO\nLEFT", "BAT\nAIMBOT", "AUTO\nRIGHT", "TP\nDOWN", "CARRY\nSPEED", "LAGGER\nNORMAL", "LAGGER\nCARRY", "INSTA\nRESET"}

    local function createButton(name, text, isToggle, callback)
        local btn = Instance.new("TextButton", panel)
        btn.Name = name
        btn.Size = UDim2.new(0, BTN_W, 0, BTN_H)
        btn.BackgroundColor3 = Color3.fromRGB(10, 9, 14)
        btn.BorderSizePixel = 0
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.Active = true
        btn.Selectable = true
        btn.ZIndex = 10

        local savedPos = savedButtonPositions[name]
        if savedPos then
            btn.Position = UDim2.new(savedPos.XScale or 0, savedPos.X or 0, savedPos.YScale or 0, savedPos.Y or 0)
        else
            local defX, defY = getDefaultButtonPosition(name)
            btn.Position = UDim2.new(0, defX, 0, defY)
        end

        btn.BackgroundColor3 = Color3.fromRGB(10, 9, 14)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)

        local bgGrad = Instance.new("UIGradient", btn)
        bgGrad.Name = "BtnGrad"
        bgGrad.Rotation = 135
        bgGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(24, 20, 30)),
            ColorSequenceKeypoint.new(0.55, Color3.fromRGB(10, 9, 14)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(2, 2, 5)),
        })

        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = Color3.fromRGB(80, 35, 112)
        stroke.Thickness = 1.15
        stroke.Transparency = 0.2
        stroke.Name = "NormalStroke"

        local label = Instance.new("TextLabel", btn)
        label.Name = "TextLabel"
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.GothamBlack
        label.TextSize = 11
        label.TextWrapped = true
        label.ZIndex = 11

        local uiScale = Instance.new("UIScale", btn)
        uiScale.Scale = floatingButtonScale
        table.insert(_floatingUIScales, uiScale)

        local active = false
        local function setActive(state)
            active = state
            btn:SetAttribute("MobActive", state and true or false)
            paintFloatingBtn(btn, state)
        end
        setActive(false)

        local dragging, hasMoved, dragStart, startPos, activeInput = false, false, nil, nil, nil
        local movedDistance, suppressActivationUntil = 0, -1
        local mover = newSmoothMover(btn)

        local function onInputBegan(input)
            local inputType = input.UserInputType
            if inputType == Enum.UserInputType.MouseButton1 or inputType == Enum.UserInputType.Touch then
                if uiLocked then return end
                dragging = true
                hasMoved = false
                movedDistance = 0
                activeInput = input
                dragStart = input.Position
                startPos = btn.Position
                _isDraggingButton = true
            end
        end

        local function onInputChanged(input)
            if not dragging or not activeInput then return end
            local isMouseMove = activeInput.UserInputType == Enum.UserInputType.MouseButton1
                and input.UserInputType == Enum.UserInputType.MouseMovement
            local isTouchMove = activeInput.UserInputType == Enum.UserInputType.Touch and input == activeInput
            if not isMouseMove and not isTouchMove then return end
            local delta = input.Position - dragStart
            movedDistance = delta.Magnitude
            if movedDistance >= 12 then
                hasMoved = true
                suppressActivationUntil = os.clock() + 0.25
                if not uiLocked then
                    mover.move(0, startPos.X.Offset + delta.X, 0, startPos.Y.Offset + delta.Y)
                end
            end
        end

        local function finishInput(input)
            if not dragging or not activeInput then return end
            local isMouseEnd = activeInput.UserInputType == Enum.UserInputType.MouseButton1
                and input.UserInputType == Enum.UserInputType.MouseButton1
            local isTouchEnd = activeInput.UserInputType == Enum.UserInputType.Touch and input == activeInput
            if not isMouseEnd and not isTouchEnd then return end
            mover.stop()
            if movedDistance >= 12 and not uiLocked and hasMoved then
                savedButtonPositions[name] = {
                    X = btn.Position.X.Offset, Y = btn.Position.Y.Offset,
                    XScale = btn.Position.X.Scale, YScale = btn.Position.Y.Scale,
                }
                task.defer(function()
                    pcall(function() saveAllSettings(true) end)
                end)
            end
            dragging = false
            hasMoved = false
            movedDistance = 0
            dragStart = nil
            startPos = nil
            activeInput = nil
            _isDraggingButton = false
        end

        hubConnect(btn.InputBegan, function(input)
            onInputBegan(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                TS:Create(uiScale, TweenInfo.new(0.08), {Scale = floatingButtonScale * 0.93}):Play()
            end
        end)
        hubConnect(UIS.InputChanged, onInputChanged)
        hubConnect(UIS.InputEnded, function(input)
            finishInput(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                TS:Create(uiScale, TweenInfo.new(0.12), {Scale = floatingButtonScale}):Play()
            end
        end)
        hubConnect(btn.MouseEnter, function()
            if active then return end
            local hoverStroke = btn:FindFirstChildOfClass("UIStroke")
            if hoverStroke then TS:Create(hoverStroke, TweenInfo.new(0.12), {Transparency = 0.02, Color = Color3.fromRGB(150, 70, 215)}):Play() end
        end)
        hubConnect(btn.MouseLeave, function()
            if active then return end
            local hoverStroke = btn:FindFirstChildOfClass("UIStroke")
            if hoverStroke then TS:Create(hoverStroke, TweenInfo.new(0.15), {Transparency = 0.2, Color = Color3.fromRGB(80, 35, 112)}):Play() end
        end)
        hubConnect(btn.Activated, function()
            if os.clock() < suppressActivationUntil then return end
            if callback then
                if isToggle then callback(setActive) else callback(setActive, active) end
            end
        end)

        buttons[name] = {btn = btn, setActive = setActive, label = label}
        return setActive
    end

    for i, name in ipairs(buttonNames) do
        local text = buttonTexts[i]
        local callback
        if name == "DropBR" then
            callback = function(setActive)
                if autoBatEnabled then return end
                setActive(true)
                executeDropWithToggle(function(v)
                    if dropBrainrotSetVisual then dropBrainrotSetVisual(v) end
                end)
                task.delay(0.3, function() setActive(false) end)
            end
        elseif name == "AutoLeft" then
            callback = function(setActive)
                autoLeftEnabled = not autoLeftEnabled
                setActive(autoLeftEnabled)
                if autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
                if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
            end
        elseif name == "AutoBat" then
            callback = function(setActive)
                if not autoBatEnabled then enableAutoBat() else disableAutoBat() end
                setActive(autoBatEnabled)
            end
        elseif name == "AutoRight" then
            callback = function(setActive)
                autoRightEnabled = not autoRightEnabled
                setActive(autoRightEnabled)
                if autoRightEnabled then startAutoRight() else stopAutoRight() end
                if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
            end
        elseif name == "TpDown" then
            callback = function(setActive)
                doTpDown()
                setActive(true)
                task.delay(0.2, function() setActive(false) end)
            end
        elseif name == "Carry" then
            callback = function() toggleCarryMode() end
        elseif name == "Lagger1" then
            callback = function() setLaggerNormalMode(not laggerToggled) end
        elseif name == "Lagger2" then
            callback = function() setLaggerCarryMode(not laggerCarryToggled) end
        elseif name == "InstaReset" then
            callback = function(setActive)
                setActive(true)
                if triggerInstaReset then triggerInstaReset() end
                task.delay(0.2, function() setActive(false) end)
            end
        end
        local setActive = createButton(name, text, true, callback)
        if name == "AutoBat" then mobSetAutoBat = setActive end
        if name == "AutoLeft" then mobSetAutoLeft = setActive end
        if name == "AutoRight" then mobSetAutoRight = setActive end
        if name == "DropBR" then mobSetDropBR = setActive end
        if name == "TpDown" then mobSetTpDown = setActive end
        if name == "Carry" then mobSetCarry = setActive end
        if name == "Lagger1" then mobSetLagger1 = setActive end
        if name == "Lagger2" then mobSetLagger2 = setActive end
    end

    if buttons.AutoBat and buttons.AutoBat.setActive then buttons.AutoBat.setActive(autoBatEnabled) end
    if buttons.AutoLeft and buttons.AutoLeft.setActive then buttons.AutoLeft.setActive(autoLeftEnabled) end
    if buttons.AutoRight and buttons.AutoRight.setActive then buttons.AutoRight.setActive(autoRightEnabled) end
    if buttons.Carry and buttons.Carry.setActive then buttons.Carry.setActive(speedMode) end
    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(laggerToggled) end
    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(laggerCarryToggled) end

    return panel
end

function updateUIFromLoaded()
    task.wait()
    if normalBox then normalBox.Text = tostring(NS) end
    if carryBox then carryBox.Text = tostring(CS) end
    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
    if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED) end
    if lagger2Box then lagger2Box.Text = tostring(LAGGER_CARRY_SPEED) end
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    if buttonScaleBox then buttonScaleBox.Text = tostring(_floor(floatingButtonScale * 100)) end
    if batAimbotSpeedBox then batAimbotSpeedBox.Text = tostring(AIMBOT_SPEED) end
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    refreshSpeedModeLabel()

    for _, ref in ipairs(keyButtonRefs) do
        local entry = ref.entry
        local label = getKeybindDisplayName(entry)
        ref.btn.Text = label
    end

    if savedProgressBarPos and pbFrame then
        local xs, xo = savedProgressBarPos.XScale or 0.5, savedProgressBarPos.XOffset or -120
        local ys, yo = savedProgressBarPos.YScale or 1, savedProgressBarPos.YOffset or -32
        if xs == 0.5 and xo == -120 and ys == 1 and yo == -32 then
            xo, yo = 0, -24
        end
        pbFrame.Position = UDim2.new(xs, xo, ys, yo)
    end

    applyFloatingButtonScale()

    if uiLocked and setLockUIVisual then setLockUIVisual(true) end

    if infJumpEnabled then InfiniteJump.start() else InfiniteJump.stop() end
    if setInfJumpVisual then setInfJumpVisual(infJumpEnabled) end

    if antiRagdollMode == "on" then
        if setAntiRagVisual then setAntiRagVisual(true) end
        startAntiRagdoll()
    else
        if setAntiRagVisual then setAntiRagVisual(false) end
    end

    if antiDieEnabled then
        if setAntiDieVisual then setAntiDieVisual(true) end
        AntiDieModule.start()
    else
        if setAntiDieVisual then setAntiDieVisual(false) end
    end

    if CONFIG.AUTO_STEAL_ENABLED and setInstaGrab then setInstaGrab(true); pcall(startAutoSteal) end

    if medusaCounterEnabled then
        if setMedusaVisual then setMedusaVisual(true) end
        if LP.Character then setupMedusaCounter(LP.Character) end
    else
        if setMedusaVisual then setMedusaVisual(false) end
        stopMedusaCounter()
    end

    if batCounterEnabled and setBatCounterVisual then
        setBatCounterVisual(true)
        startBatCounter()
    end
    if unwalkEnabled and setUnwalkVisual then
        setUnwalkVisual(true)
        hubSpawn(function() task.wait(0.5); startUnwalk() end)
    end
    if potatoGraphicsEnabled then
        enablePotatoGraphics()
    else
        disablePotatoGraphics()
    end
    if setPotatoVisual then setPotatoVisual(potatoGraphicsEnabled) end
    if antiLagEnabled then
        if setAntiLagVisual then setAntiLagVisual(true) end
        enableAntiLag()
    else
        if setAntiLagVisual then setAntiLagVisual(false) end
        disableAntiLag()
    end
    if espEnabled then
        toggleESP(true)
        if setESPVIsual then setESPVIsual(true) end
    else
        toggleESP(false)
        if setESPVIsual then setESPVIsual(false) end
    end
    if espBoxEnabled then
        if setESPBoxVisual then setESPBoxVisual(true) end
        startESPBox()
    else
        if setESPBoxVisual then setESPBoxVisual(false) end
        stopESPBox()
    end
    if espLineEnabled then
        if setESPLineVisual then setESPLineVisual(true) end
        startESPLine()
    else
        if setESPLineVisual then setESPLineVisual(false) end
        stopESPLine()
    end
    if shinyModeEnabled then
        startYOUTShiny()
    else
        stopYOUTShiny()
    end
    if setShinyVisual then setShinyVisual(shinyModeEnabled) end
    if fovToggleSetter then
        fovToggleSetter(fovEnabled)
    elseif fovEnabled then
        enableFov()
    else
        disableFov()
    end

    if mobSetAutoBat then mobSetAutoBat(autoBatEnabled) end
    if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled) end
    if mobSetAutoRight then mobSetAutoRight(autoRightEnabled) end
    if mobSetCarry then mobSetCarry(speedMode) end
    if mobSetLagger1 then mobSetLagger1(laggerToggled) end
    if mobSetLagger2 then mobSetLagger2(laggerCarryToggled) end

    if bodyLockEnabled and bodyLockSetVisual then
        if _blSuppressCount == 0 then
            bodyLockSetVisual(true)
            startBodyLock()
        else
            bodyLockSetVisual(false)
        end
    end

    updateProgressBarVisibility()
    startEnemySpeed()

    toggleLockUI(uiLocked)
    pcall(applyCosmetic)

end

local function initializeYOUTUI()
local function _bootSection(_, fn)
    return (pcall(fn))
end

_bootSection("buildGui", function()
    buildGui()
end)

if gui and main then
    _bootSection("loadAllSettings", function()
        if loadAllSettings() then
            updateUIFromLoaded()
        end
    end)
    _bootSection("pcUIScale", function() YOUT_applyPCScale() end)

    _bootSection("createMobilePanel", function()
        MobilePanel = createMobilePanel()
    end)


    if hideButtonsEnabled then
        _bootSection("applyHideButtons", function()
            applyHideButtons(true)
            if setHideButtonsVisual then setHideButtonsVisual(true) end
        end)
    end

    if LP.Character then
        hubSpawn(function()
            task.wait(0.1)
            if waitForCharReady(LP.Character, 5) then
                pcall(function() setupMovementAndIndicators(LP.Character) end)
                pcall(applyCosmetic, LP.Character)
                if currentAnimPack ~= "OFF" then
                    pcall(function() startAnimPack(currentAnimPack) end)
                end
            end
        end)
    end
end

if LP and LP.CharacterAdded then
    pcall(function()
        local _respawnQueue = 0
        hubConnect(LP.CharacterAdded, function(char)
            pcall(function()
                _respawnQueue = _respawnQueue + 1
                local myId = _respawnQueue

                if stealConnection then stealConnection:Disconnect(); stealConnection = nil end
                resetAutoStealState()
                if updateProgressBarVisibility then updateProgressBarVisibility() end
                if stopAutoLeft then stopAutoLeft() end
                if stopAutoRight then stopAutoRight() end
                if pauseBatCounter then pauseBatCounter() end
                if stopMedusaCounter then stopMedusaCounter() end
                if stopUnwalk then stopUnwalk() end
                if stopDropBrainrot then stopDropBrainrot() end
                if autoBatEnabled and disableAutoBat then disableAutoBat() end
                if bodyLockEnabled and stopBodyLock then stopBodyLock() end

                local deadline = _tick() + 5
                while (not char.Parent) or (not char:FindFirstChild("HumanoidRootPart")) or (not char:FindFirstChildOfClass("Humanoid")) do
                    if _tick() > deadline then return end
                    if myId ~= _respawnQueue then return end
                    task.wait(0.05)
                end

                if setupMovementAndIndicators then setupMovementAndIndicators(char) end
                if antiRagdollMode == "on" then startAntiRagdoll() end
                if CONFIG.AUTO_STEAL_ENABLED then pcall(startAutoSteal) end
                if bodyLockEnabled and _blSuppressCount == 0 then startBodyLock() end

                if medusaCounterEnabled then
                    setupMedusaCounter(char)
                    if setMedusaVisual then setMedusaVisual(true) end
                else
                    stopMedusaCounter()
                    if setMedusaVisual then setMedusaVisual(false) end
                end

                if batCounterEnabled then startBatCounter() end
                if unwalkEnabled then startUnwalk() end
                if currentAnimPack ~= "OFF" then task.wait(0.3); startAnimPack(currentAnimPack) end

                updateProgressBarVisibility()
                refreshSpeedModeLabel()
                task.delay(0.5, function() pcall(applyCosmetic, char) end)

            end)
        end)
    end)
end

local lastLaggerToggle = 0
local LAGGER_COOLDOWN = 0.3

hubConnect(UIS.InputBegan, function(input, gpe)
    if _anyKeyListening then return end
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if gpe or UIS:GetFocusedTextBox() then return end
    elseif not isGamepadInput(input) then
        return
    end
    if not isBindableInput(input) then return end

    local kc = input.KeyCode
    if not kc then return end

    if kbMatch(KB.CtrlGui, kc) then
        if main and main.Visible then
            if hideGui then pcall(hideGui) end
        else
            if showGui then pcall(showGui) end
        end
        return
    end
    if kbMatch(KB.LaggerMode, kc) then
        if _tick() - lastLaggerToggle >= LAGGER_COOLDOWN then
            lastLaggerToggle = _tick()
            toggleLaggerCycle()
        end
        return
    end
    if kbMatch(KB.CarryToggle, kc) then toggleCarryMode(); return end
    if kbMatch(KB.DropBrainrot, kc) then
        if not dropActive then
            if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
            executeDropWithToggle(dropBrainrotSetVisual)
        end
        return
    end
    if kbMatch(KB.TPFloor, kc) then
        doTpDown()
        if tpDownSetVisual then
            tpDownSetVisual(true)
            task.delay(0.35, function() if tpDownSetVisual then tpDownSetVisual(false) end end)
        end
        return
    end
    if kbMatch(KB.InstaReset, kc) then
        if triggerInstaReset then triggerInstaReset() end
        if instaResetSetVisual then
            instaResetSetVisual(true)
            task.delay(0.35, function() if instaResetSetVisual then instaResetSetVisual(false) end end)
        end
        return
    end
    if kbMatch(KB.AutoLeft, kc) then
        autoLeftEnabled = not autoLeftEnabled
        if autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
        if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
        if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled) end
        saveAllSettings()
        return
    end
    if kbMatch(KB.AutoRight, kc) then
        autoRightEnabled = not autoRightEnabled
        if autoRightEnabled then startAutoRight() else stopAutoRight() end
        if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
        if mobSetAutoRight then mobSetAutoRight(autoRightEnabled) end
        saveAllSettings()
        return
    end
    if kbMatch(KB.AutoBat, kc) then
        if not autoBatEnabled then
            enableAutoBat()
            if autoBatSetVisual then autoBatSetVisual(true) end
            if mobSetAutoBat then mobSetAutoBat(true) end
        else
            disableAutoBat()
            if autoBatSetVisual then autoBatSetVisual(false) end
            if mobSetAutoBat then mobSetAutoBat(false) end
        end
        saveAllSettings()
        return
    end
end)

pcall(function()
    hubConnect(Players.PlayerRemoving, function(plr)
        if plr == LP then pcall(saveAllSettings, true) end
    end)
end)
end

local _youtUIStarted = false
local function startYOUTUI()
    if _youtUIStarted then return end
    _youtUIStarted = true
    if not pcall(initializeYOUTUI) then
        _youtUIStarted = false
    end
end

task.defer(function()
    youtRunKillHubIntro()
    startYOUTUI()
end)