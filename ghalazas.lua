local ModuleName='Extras'
local moduleEnvironment=setmetatable({}, {__index=getfenv()})
setfenv(1,moduleEnvironment)
_G.C0braModules=_G.C0braModules or {}
local existing=_G.C0braModules[ModuleName]
if existing then
    if existing.Show then pcall(existing.Show) end
    return
end
local moduleState={}
_G.C0braModules[ModuleName]=moduleState
local UI={}
local function initialize()
    _G.SXE_JUMP=_G.SXE_JUMP or {mov=0,v3=0,inf=0}
    _G.SXE_TEL=_G.SXE_TEL or {n=0}
    _G.SXE_TEL_ROTAS=_G.SXE_TEL_ROTAS or {}
    _G.SXE_TELPUT=_G.SXE_TELPUT or function(fields) for key,value in pairs(fields) do _G.SXE_TEL[key]=value end end
local legacyGui=(gethui and gethui() or game:GetService("CoreGui")):FindFirstChild("HubTestPanels")
if legacyGui then legacyGui:Destroy() end
repeat task.wait() until game:IsLoaded()
do
    local _lig = game:GetService("Lighting")
    local function _mata(o)
        if not o or not o.Parent then return end
        if o.Name == "Flashbang" or (o:IsA("BlurEffect") and o.Parent == _lig) then
            pcall(function() o:Destroy() end)
        end
    end
    for _, o in ipairs(_lig:GetDescendants()) do _mata(o) end
    _lig.DescendantAdded:Connect(_mata)
end
_G.SXELimitarPos = function(frame, x, y)
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize
    if not vp then return x, y end
    local sz = frame.AbsoluteSize
    return math.clamp(x, 0, math.max(0, vp.X - sz.X)),
           math.clamp(y, 0, math.max(0, vp.Y - sz.Y))
end
_G.SXEEscrevePos = function(frame, x, y)
    local pai = frame.Parent
    local pa = (pai and pai:IsA("GuiObject")) and pai.AbsolutePosition or Vector2.new(0, 0)
    local an, sz = frame.AnchorPoint, frame.AbsoluteSize
    frame.Position = UDim2.fromOffset(
        math.floor(x - pa.X + an.X * sz.X),
        math.floor(y - pa.Y + an.Y * sz.Y))
end
_G.SXEGuiRoot = function()
    return (gethui and gethui()) or game:GetService("CoreGui")
end
_G.SXEBuscaGui = function(nome)
    local r
    pcall(function() r = _G.SXEGuiRoot():FindFirstChild(nome) end)
    if r then return r end
    pcall(function()
        local pg = game:GetService("Players").LocalPlayer
            :FindFirstChildOfClass("PlayerGui")
        r = pg and pg:FindFirstChild(nome)
    end)
    return r
end
local Players         = game:GetService("Players")
local RunService      = game:GetService("RunService")
local UserInputService= game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService    = game:GetService("TweenService")
local HttpService     = game:GetService("HttpService")
local Workspace       = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager")
local GuiService      = game:GetService("GuiService")
local LocalPlayer     = Players.LocalPlayer
if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
    LocalPlayer = Players.LocalPlayer
end
do
    local _GuiService = game:GetService("GuiService")
    local _limparErro = function() _GuiService:ClearError() end
    task.spawn(function()
        while true do
            pcall(_limparErro)
            task.wait(0.1)
        end
    end)
end
local PlayerGui       = LocalPlayer:FindFirstChild("PlayerGui")
do
    local actionActive=false
    _G.FlingActive=false
    _G.SXE_DropActive=false
    local function writeVelocity(root,velocity)
        root.AssemblyLinearVelocity=velocity
        root.Velocity=velocity
    end
    local function characterRoot(char)
        local root=char and (char.PrimaryPart or char:FindFirstChild('HumanoidRootPart'))
        return root and root:IsA('BasePart') and root or nil
    end
    local function dropRoot(char)
        local root=char and char:FindFirstChild('HumanoidRootPart')
        local camera=workspace.CurrentCamera
        if camera then
            for _,part in ipairs(camera:GetChildren()) do
                if part.Name=='HumanoidRootPart' and part:IsA('BasePart') then return part end
            end
        end
        return root or characterRoot(char)
    end
    local function instantReset()
        if actionActive or _G.FlingActive then return false end
        local char=LocalPlayer.Character
        local hum=char and char:FindFirstChildOfClass('Humanoid')
        local root=characterRoot(char)
        if not root or not hum or hum.Health<=0 then return false end
        actionActive=true;_G.FlingActive=true
        local platformStand=hum.PlatformStand
        local ok,err=pcall(function()
            hum.Sit=false;hum.PlatformStand=true
            local up=Vector3.new(0,99999999,0)
            local started=os.clock()
            while os.clock()-started<0.15 do
                if LocalPlayer.Character~=char or not root.Parent or not hum.Parent or hum.Health<=0 then break end
                if root.Anchored then root.Anchored=false end
                writeVelocity(root,up)
                RunService.Heartbeat:Wait()
            end
        end)
        pcall(function()
            if hum.Parent then
                hum.PlatformStand=platformStand
                if not platformStand then hum:ChangeState(Enum.HumanoidStateType.GettingUp) end
            end
        end)
        _G.FlingActive=false;actionActive=false
        if not ok then warn('[Fling Up] '..tostring(err)) end
        return ok
    end
    local function runDropBrainrot()
        if actionActive or _G.FlingActive then return false end
        local char=LocalPlayer.Character
        local root=dropRoot(char)
        if not char or not root or not root.Parent then return false end
        actionActive=true;_G.FlingActive=true;_G.SXE_DropActive=true
        local oldCollisions={}
        local collisionConnection
        local lastVelocity
        local ok,err=pcall(function()
            lastVelocity=root.Velocity
            local nextCollection=0
            local function disableCollisions()
                local now=os.clock()
                if now<nextCollection then return end
                nextCollection=now+0.2
                for _,player in ipairs(Players:GetPlayers()) do
                    if player~=LocalPlayer and player.Character then
                        for _,part in ipairs(player.Character:GetChildren()) do
                            if part:IsA('BasePart') then
                                if oldCollisions[part]==nil then oldCollisions[part]=part.CanCollide end
                                if part.CanCollide then part.CanCollide=false end
                            end
                        end
                    end
                end
            end
            disableCollisions()
            collisionConnection=RunService.Stepped:Connect(disableCollisions)
            if _G.invisibleStealEnabled then root.CFrame=root.CFrame*CFrame.new(0,3,0) end
            local function valid() return LocalPlayer.Character==char and char.Parent and root.Parent end
            local finishAt=os.clock()+0.4
            while os.clock()<finishAt and valid() do
                RunService.Heartbeat:Wait()
                if not valid() then break end
                lastVelocity=root.Velocity
                writeVelocity(root,lastVelocity*10000+Vector3.new(0,10000,0))
                RunService.RenderStepped:Wait()
                if not valid() then break end
                writeVelocity(root,lastVelocity)
                RunService.Stepped:Wait()
                if not valid() then break end
                writeVelocity(root,lastVelocity+Vector3.new(0,0.1,0))
            end
        end)
        if collisionConnection then pcall(function() collisionConnection:Disconnect() end) end
        for part,canCollide in pairs(oldCollisions) do
            pcall(function() if part.Parent then part.CanCollide=canCollide end end)
        end
        pcall(function() if root.Parent and lastVelocity then writeVelocity(root,lastVelocity) end end)
        _G.SXE_DropActive=false;_G.FlingActive=false;actionActive=false
        if not ok then warn('[Drop Brainrot] '..tostring(err)) end
        return ok
    end
    _G.SXE_InstantReset=instantReset
    _G.SXE_DropBrainrot=runDropBrainrot
end
local FileName = "c0bra_extras.json"
local DefaultConfig = {
    UILocked = false,
    MenuKey = "RightControl",
    ConfigKey = "LeftControl",
    CarpetSpeedKey = "Q",
    CarpetTool = "Flying Carpet",
    CarpetSpeed = 140,
    InstantResetKey = "R",
    InstantCloneKey = "V",
    AntiRagdoll = true,
    XrayEnabled = false,
    CarpetSpeedEnabled = false,
    AutoKickEnabled = false,
    AutoBuyEnabled = false,
    AutoBuyRange = 17,
    AutoBuyGap = 0.15,
    AutoBuyHover = 9,
    AutoBuySnap = 60,
    AutoBuyRemote = false,
    AntiBeeEnabled = true,
    UltraPerf = false,
    AntiFlash = true,
    KickKey = "NONE",
    InvisStealKey = "NONE",
    WalkSpeedKey = "Z",
    DropBrainrotKey = "G",
    AutoSellKey = "NONE",
    AutoBuyKey = "NONE",
    ClickToAP = false,
    ProximityAP = false,
    ProximityRange = 15,
    ClickToAPKey = "NONE",
    ProximityAPKey = "NONE",
    DontGriefFMLY = true,
    DontGriefSON = true,
    MobileButton = "auto",
    MobileBtnPos = nil,
    MobileMode = "auto",
    APPanelVisible = true,
    APFilterVisible = false,
    APSpamFilter = nil,
    APSpamDelays = nil,
    APSpamOrder = nil,
    AntiBeeDebug = false,
    LockBaseKey = "NONE",
    AutoSellMax = 1000,
    WalkSpeedValue = 30,
    WalkSpeedEnabled = false,
    FOV = 120,
    PrivateServerLink = "",
    InvisStealAngle = 225,
    SinkSliderValue = 7,
    AutoRecoverLagback = true,
    AutoInvisDuringSteal = true,
    SXEPositions = {},
    Visibilities = {},
    Positions = {Main = {X=0.72, Y=0.3}},
    FaceModeKey = "H",
    FaceAway = false,
    AutoWalkSpeedOnSteal = true,
    BaseOwnerESP = true,
}
local function deepMerge(dst, src)
    for k, v in pairs(src) do
        if type(v) == "table" and type(dst[k]) == "table" then deepMerge(dst[k], v) else dst[k] = v end
    end
end
local OwnedConfigKeys={["APFilterVisible"]=true,["APPanelVisible"]=true,["APSpamDelays"]=true,["APSpamFilter"]=true,["APSpamOrder"]=true,["AntiBeeDebug"]=true,["AntiBeeEnabled"]=true,["AntiFlash"]=true,["AntiRagdoll"]=true,["AutoBuyEnabled"]=true,["AutoBuyGap"]=true,["AutoBuyHover"]=true,["AutoBuyKey"]=true,["AutoBuyRange"]=true,["AutoBuyRemote"]=true,["AutoBuySnap"]=true,["AutoInvisDuringSteal"]=true,["AutoKickEnabled"]=true,["AutoRecoverLagback"]=true,["AutoSellEnabled"]=true,["AutoSellKey"]=true,["AutoSellMax"]=true,["AutoWalkSpeedOnSteal"]=true,["BaseOwnerESP"]=true,["CarpetSpeed"]=true,["CarpetSpeedEnabled"]=true,["CarpetSpeedKey"]=true,["CarpetTool"]=true,["ClickToAP"]=true,["ClickToAPKey"]=true,["ConfigKey"]=true,["DontGriefFMLY"]=true,["DontGriefSON"]=true,["DropBrainrotKey"]=true,["FOV"]=true,["FaceAway"]=true,["FaceModeKey"]=true,["InstantCloneKey"]=true,["InstantResetKey"]=true,["InvisStealAngle"]=true,["InvisStealKey"]=true,["KickKey"]=true,["LockBaseKey"]=true,["MenuKey"]=true,["MobileBtnPos"]=true,["MobileButton"]=true,["MobileMode"]=true,["Positions"]=true,["PrivateServerLink"]=true,["ProximityAP"]=true,["ProximityAPKey"]=true,["ProximityRange"]=true,["SXEPositions"]=true,["SinkSliderValue"]=true,["UILocked"]=true,["UltraPerf"]=true,["Visibilities"]=true,["WalkSpeedEnabled"]=true,["WalkSpeedKey"]=true,["WalkSpeedValue"]=true,["XrayEnabled"]=true,["sizes"]=true}
local Config = {}
deepMerge(Config, DefaultConfig)
local function readConfig(path)
    if not (readfile and isfile and isfile(path)) then return nil end
    local ok,data=pcall(function() return HttpService:JSONDecode(readfile(path)) end)
    return ok and type(data)=='table' and data or nil
end
local function importOwned(data,legacy)
    if not data then return end
    for key,value in pairs(data) do
        if OwnedConfigKeys[key] and not (legacy and ModuleName=='Teleport' and (key=='ConfigKey' or key=='MobileBtnPos')) then
            if type(value)=='table' and type(Config[key])=='table' then deepMerge(Config[key],value)
            else Config[key]=value end
        end
    end
end
local saved=readConfig(FileName)
importOwned(saved or readConfig('c0bra_compact.json'),saved==nil)
local function SaveConfig()
    if not writefile then return end
    local own={}
    for key,value in pairs(Config) do if OwnedConfigKeys[key] then own[key]=value end end
    pcall(function() writefile(FileName,HttpService:JSONEncode(own)) end)
end
local player = LocalPlayer
local UIS = UserInputService
local panels = {}
local Theme = {
    Background=Color3.fromRGB(22,19,21), MainBackground=Color3.fromRGB(16,13,15), Panel=Color3.fromRGB(32,27,29),
    Row=Color3.fromRGB(39,33,35), RowHover=Color3.fromRGB(54,45,48), Accent=Color3.fromRGB(34,197,94),
    RowPet=Color3.fromRGB(22,70,40), RowPetHover=Color3.fromRGB(30,90,50),
    AccentLight=Color3.fromRGB(74,222,138), Green=Color3.fromRGB(74,222,138), Red=Color3.fromRGB(242,92,114),
    Red2=Color3.fromRGB(34,160,70),
    Text=Color3.fromRGB(240,239,246), Dim=Color3.fromRGB(140,132,134), Stroke=Color3.fromRGB(64,52,56),
    SoftButton=Color3.fromRGB(41,35,37), SoftButtonHover=Color3.fromRGB(57,48,51),
    SoftAccent=Color3.fromRGB(41,35,37), SoftAccentHover=Color3.fromRGB(57,48,51),
    ToggleOff=Color3.fromRGB(50,42,45), ToggleOff2=Color3.fromRGB(50,42,45),
    InputBg=Color3.fromRGB(28,24,26), SliderBg=Color3.fromRGB(64,52,56),
    Surface=Color3.fromRGB(19,16,18), SurfaceHighlight=Color3.fromRGB(45,38,41),
    Accent1=Color3.fromRGB(134,239,172), Accent2=Color3.fromRGB(34,197,94),
    TextPrimary=Color3.fromRGB(240,239,246), TextSecondary=Color3.fromRGB(140,132,134),
    Success=Color3.fromRGB(74,222,138), Error=Color3.fromRGB(242,92,114),
}
local function ShowNotification(title, text)
    local h = UI.__SXENotif
    if not (h and h.f and h.f.Parent) then
        local old = _G.SXEBuscaGui("C0braExtrasNotification"); if old then old:Destroy() end
        local sg = Instance.new("ScreenGui", _G.SXEGuiRoot()); sg.Name = "C0braExtrasNotification"
        sg.ResetOnSpawn = false; sg.IgnoreGuiInset = true; sg.DisplayOrder = 1000000
        local f = Instance.new("Frame", sg); f.Size = UDim2.new(0,290,0,54); f.Position = UDim2.new(0.5,-145,0,118)
        f.BackgroundColor3 = Theme.Background; f.BackgroundTransparency = 0.04; f.BorderSizePixel = 0
        f.Visible = false
        Instance.new("UICorner", f).CornerRadius = UDim.new(0,12)
        local o = Instance.new("UIStroke", f); o.Name = "C0braOutline"; o.Color = Theme.Accent
        o.Thickness = 1.4; o.Transparency = 0.1; o.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        local ac = Instance.new("Frame", f); ac.Name = "C0braAccent"; ac.Size = UDim2.new(0,3,0,26)
        ac.Position = UDim2.new(0,10,0,14); ac.BackgroundColor3 = Theme.Accent; ac.BorderSizePixel = 0
        local t1 = Instance.new("TextLabel", f); t1.Size = UDim2.new(1,-30,0,18); t1.Position = UDim2.new(0,20,0,8)
        t1.BackgroundTransparency = 1; t1.Font = Enum.Font.GothamBlack; t1.TextSize = 11
        t1.TextColor3 = Theme.Accent1; t1.TextXAlignment = Enum.TextXAlignment.Left
        local t2 = Instance.new("TextLabel", f); t2.Size = UDim2.new(1,-30,0,15); t2.Position = UDim2.new(0,20,0,28)
        t2.BackgroundTransparency = 1; t2.Font = Enum.Font.GothamMedium; t2.TextSize = 10
        t2.TextColor3 = Theme.TextSecondary; t2.TextXAlignment = Enum.TextXAlignment.Left
        h = {f = f, t1 = t1, t2 = t2, n = 0}
        UI.__SXENotif = h
    end
    h.t1.Text = tostring(title):upper()
    h.t2.Text = tostring(text)
    h.f.Visible = true
    h.n = h.n + 1
    local mine = h.n
    task.delay(2, function() if h.n == mine then h.f.Visible = false end end)
end
UI._SXESliderDragging = false
local function rememberPosition(name, frame)
    if not name or not frame then return end
    if not Config.SXEPositions then Config.SXEPositions = {} end
    local abs = frame.AbsolutePosition
    Config.SXEPositions[name] = {xs=0, xo=abs.X, ys=0, yo=abs.Y}
    SaveConfig()
end
local function applySavedPosition(name, frame)
    if not name or not frame then return end
    local x, y
    local d = Config.SXEPositions and Config.SXEPositions[name]
    if d then
        x, y = d.xo or 0, d.yo or 0
    else
        local p = Config.Positions and Config.Positions[name]
        if not p then return end
        local vp = workspace.CurrentCamera.ViewportSize
        x = math.floor((p.X or 0) * vp.X)
        y = math.floor((p.Y or 0) * vp.Y)
    end
    task.defer(function()
        if not frame.Parent then return end
        local cx, cy = x, y
        if _G.SXELimitarPos then cx, cy = _G.SXELimitarPos(frame, x, y) end
        _G.SXEEscrevePos(frame, cx, cy)
    end)
end
UI.SXE_EhMobile = function()
    local m = tostring((Config and Config.MobileMode) or "auto"):lower()
    if m == "on" then return true end
    if m == "off" then return false end
    return UIS.TouchEnabled and not UIS.KeyboardEnabled
end
local _paineisReg = setmetatable({}, { __mode = "k" })
UI.SXE_EncaixarPainel = function(f)
    if not f or not f.Parent then return end
    local cam = Workspace.CurrentCamera
    local vp = cam and cam.ViewportSize
    if not vp or vp.X <= 0 or vp.Y <= 0 then return end
    local aw = tonumber(f.AbsoluteSize.X) or 0
    local ah = tonumber(f.AbsoluteSize.Y) or 0
    local px = tonumber(f.Position.X.Offset) or 0
    local py = tonumber(f.Position.Y.Offset) or 0
    if aw <= 0 or ah <= 0 then return end
    local tetoW, tetoH = vp.X - 16, vp.Y - 96
    if UI.SXE_EhMobile() then
        tetoW = math.min(tetoW, vp.X * 0.9)
        tetoH = math.min(tetoH, vp.Y * 0.55)
    end
    local w = math.max(150, math.min(aw, tetoW))
    local h = math.max(150, math.min(ah, tetoH))
    if w ~= aw or h ~= ah then f.Size = UDim2.fromOffset(w, h) end
    local x = math.clamp(px, 8, math.max(8, vp.X - w - 8))
    local y = math.clamp(py, 8, math.max(8, vp.Y - h - 8))
    if x ~= px or y ~= py then f.Position = UDim2.fromOffset(x, y) end
end
UI.SXE_EncaixarTodos = function()
    for f in pairs(_paineisReg) do pcall(UI.SXE_EncaixarPainel, f) end
end
UI.SXE_RegistrarPainel = function(f)
    if not f then return end
    _paineisReg[f] = true
    task.defer(function() pcall(UI.SXE_EncaixarPainel, f) end)
    task.delay(0.6, function() pcall(UI.SXE_EncaixarPainel, f) end)
end
task.spawn(function()
    pcall(function()
        local cam = Workspace.CurrentCamera
        if not cam then return end
        cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            UI.SXE_EncaixarTodos()
        end)
    end)
end)
    if tostring(Config.PrivateServerLink or "") == "" then
        pcall(function()
            if typeof(readfile) == "function" and typeof(isfile) == "function"
               and isfile("sxe_hub_pscode.txt") then
                Config.PrivateServerLink =
                    tostring(readfile("sxe_hub_pscode.txt")):match("^%s*(.-)%s*$")
            end
        end)
    end
if not Config.Positions then Config.Positions = DefaultConfig.Positions end
if not Config.Visibilities then Config.Visibilities = DefaultConfig.Visibilities end
local _plotCtrl, _plotTable
local _jaEsperou = false
local function _moduloCarregado(inst)
    local env = (getgenv and getgenv()) or _G
    local f = env and env.getloadedmodules
    _G.__SXETemGLM = (type(f) == "function")
    if type(f) ~= "function" then return nil end
    local ok, lista = pcall(f)
    if not ok or type(lista) ~= "table" then return nil end
    for i = 1, #lista do
        if lista[i] == inst then return true end
    end
    return false
end
local function _loadPlotTable()
    if type(_plotTable) == "table" then return _plotTable end
    local _esperou = 0
    pcall(function()
        local RS = game:GetService("ReplicatedStorage")
        local controllers = RS:WaitForChild("Controllers", 10)
        local mod = controllers:WaitForChild("PlotController", 10)
        if not mod then return end
        if not _jaEsperou then
            _jaEsperou = true
            local teto = tonumber(_G.SXE_EsperarModulo) or 3
            local t0 = os.clock()
            while _moduloCarregado(mod) == false and os.clock() - t0 < teto do
                task.wait(0.05)
            end
            _esperou = os.clock() - t0
        end
        _plotCtrl = require(mod)
        _plotTable = debug.getupvalue(_plotCtrl.GetPlots, 1)
        if type(_plotTable) ~= "table" and type(setthreadidentity) == "function" then
            local ant
            if type(getthreadidentity) == "function" then
                pcall(function() ant = getthreadidentity() end)
            end
            pcall(setthreadidentity, 8)
            pcall(function()
                _plotCtrl = require(mod)
                _plotTable = debug.getupvalue(_plotCtrl.GetPlots, 1)
            end)
            if ant then pcall(setthreadidentity, ant) end
        end
    end)
    _G.XenSyncDiag = type(_plotTable) == "table" and "PlotController upvalue" or "PlotController upvalue unavailable"
    if type(_plotTable) == "table" and not _G.__SXEPlotTableOK and _G.__LMARK then
        _G.__LMARK(("plot table pronta (esperei %.2fs, getloadedmodules=%s)")
            :format(_esperou, _G.__SXETemGLM and "sim" or "NAO"))
    end
    if type(_plotTable) == "table" then _G.__SXEPlotTableOK = true end
    return type(_plotTable) == "table" and _plotTable or nil
end
_G.XenSyncAll = _G.XenSyncAll or function()
    local plots = _loadPlotTable()
    local out = {}
    if type(plots) ~= "table" then return out end
    for key, plotClient in pairs(plots) do
        if type(plotClient) == "table" and plotClient.Channel then
            out[tostring(key)] = plotClient.Channel
            if typeof(plotClient.PlotModel) == "Instance" then
                out[plotClient.PlotModel.Name] = plotClient.Channel
            end
        end
    end
    return out
end
_G.XenSyncGet = _G.XenSyncGet or function(idx)
    local plots = _loadPlotTable()
    if type(plots) ~= "table" or idx == nil then return nil end
    local pc = plots[idx]
    if type(pc) == "table" then return pc.Channel end
    for key, plotClient in pairs(plots) do
        if tostring(key) == tostring(idx) then
            return type(plotClient) == "table" and plotClient.Channel or nil
        end
        if type(plotClient) == "table" and typeof(plotClient.PlotModel) == "Instance"
           and plotClient.PlotModel.Name == tostring(idx) then
            return plotClient.Channel
        end
    end
    return nil
end
_G.sProp = _G.sProp or function(ch, key)
    if type(ch) ~= "table" or key == nil then return nil end
    local ct = rawget(ch, "CacheTable")
    if type(ct) == "table" then return ct[key] end
    return nil
end
local _AD, _MD, _TD, _GD
local function _data()
    if _AD then return true end
    local ok = pcall(function()
        local d = game:GetService("ReplicatedStorage"):WaitForChild("Datas", 10)
        if not d then return end
        local mA = d:WaitForChild("Animals", 10)
        if not mA then return end
        _AD = require(mA)
        local mM = d:WaitForChild("Mutations", 10)
        if mM then _MD = require(mM) end
        local mT = d:WaitForChild("Traits", 10)
        if mT then _TD = require(mT) end
        pcall(function() local g = d:WaitForChild("Game", 10); if g then _GD = require(g) end end)
    end)
    return ok and _AD ~= nil
end
local _genMemo = {}
_G._xenGen = _G._xenGen or function(index, mutation, traits)
    if not _data() then return 0 end
    local info = _AD[index]
    if not info then return 0 end
    local chave = tostring(index) .. "|" .. tostring(mutation)
    if type(traits) == "table" then chave = chave .. "|" .. table.concat(traits, ",") end
    local memo = _genMemo[chave]
    if memo ~= nil then return memo end
    local base = info.Generation
    if not base then
        local mod = (_GD and _GD.Game and _GD.Game.AnimalGanerationModifier) or 0.1
        base = (info.Price or 0) * mod
    end
    local mult, sleepy = 1, false
    if type(traits) == "table" then
        for _, tr in ipairs(traits) do
            local t = _TD[tr]
            if t then
                if tr == "Sleepy" then sleepy = true
                elseif t.MultiplierModifier then mult = mult + t.MultiplierModifier end
            end
        end
    end
    local r = base * mult
    if sleepy then r = r * 0.5 end
    r = math.round(r)
    _genMemo[chave] = r
    return r
end
_G.SXE_PetResolve = _G.SXE_PetResolve or function(key)
    if key == nil or not _data() then return nil, 0 end
    key = tostring(key)
    local info = _AD[key]
    if not info then
        for idx, i in pairs(_AD) do
            if type(i) == "table" and i.DisplayName == key then
                info, key = i, idx; break
            end
        end
    end
    if type(info) ~= "table" then return nil, 0 end
    local gen = (_G._xenGen and _G._xenGen(key, nil, nil)) or 0
    return info.DisplayName or key, gen
end
_G.SXE_ChannelGet = _G.SXE_ChannelGet or _G.sProp
_G.SXE_GetPlotChannel = _G.SXE_GetPlotChannel or function(name) return _G.XenSyncGet(tostring(name)) end
_G.SXE_AllCachedChannels = _G.SXE_AllCachedChannels or function() return _G.XenSyncAll() or {} end
local oldSXE = _G.SXEBuscaGui("C0braExtras")
if oldSXE then oldSXE:Destroy() end
local gui_sg = Instance.new("ScreenGui")
gui_sg.Name = "C0braExtras";
gui_sg.ResetOnSpawn = false;
gui_sg.IgnoreGuiInset = true
gui_sg.DisplayOrder = 100000000;
gui_sg.Parent = _G.SXEGuiRoot()
local gui = Instance.new("Frame");
gui.Name = "C0braExtrasPanels";
gui.BackgroundTransparency = 1
gui.Size = UDim2.new(1,0,1,0);
gui.Parent = gui_sg
corner = function(o,r) local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r); c.Parent=o; return c end
tw = function(o,p,t) TweenService:Create(o,TweenInfo.new(t or 0.14,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),p):Play() end
HX = {}
addOutline = function(f) local o=Instance.new("UIStroke"); o.Name="C0braOutline"; o.Color=Theme.Accent; o.Thickness=1.4; o.Transparency=0.1; o.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; o.Parent=f; return o end
function HX.btn(parent, text, size, cb)
    local b=Instance.new("TextButton"); b.Size=size; b.BackgroundColor3=Theme.ToggleOff2
    b.BackgroundTransparency=0; b.AutoButtonColor=false; b.BorderSizePixel=0
    b.Text=text; b.Font=Enum.Font.GothamBold; b.TextSize=12; b.TextColor3=Theme.Text
    b.Parent=parent; corner(b,6)
    local st=Instance.new("UIStroke"); st.Color=Theme.Stroke; st.Thickness=1
    st.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; st.Transparency=0.15; st.Parent=b
    b.MouseEnter:Connect(function() tw(st,{Transparency=0},0.12); st.Color=Theme.AccentLight end)
    b.MouseLeave:Connect(function() tw(st,{Transparency=0.15},0.12); st.Color=Theme.Stroke end)
    if cb then b.MouseButton1Click:Connect(cb) end
    return b
end
function HX.paint(b, on) b.BackgroundColor3 = on and Theme.Green or Theme.ToggleOff2 end
function HX.row(parent, h, ord)
    local r=Instance.new("Frame"); r.Size=UDim2.new(1,0,0,h or 26)
    r.BackgroundTransparency=1; r.BorderSizePixel=0; r.LayoutOrder=ord or 0; r.Parent=parent
    local hl=Instance.new("UIListLayout"); hl.FillDirection=Enum.FillDirection.Horizontal
    hl.SortOrder=Enum.SortOrder.LayoutOrder; hl.Padding=UDim.new(0,6); hl.Parent=r
    return r
end
function HX.lbl(parent, text, size, col, ord)
    local l=Instance.new("TextLabel"); l.Size=size; l.BackgroundTransparency=1
    l.Text=text; l.Font=Enum.Font.GothamBold; l.TextSize=11
    l.TextColor3=col or Theme.Dim; l.TextXAlignment=Enum.TextXAlignment.Left
    l.LayoutOrder=ord or 0; l.Parent=parent
    return l
end
function clearBody(body) for _,c in ipairs(body:GetChildren()) do if not c:IsA("UIListLayout") and not c:IsA("UIPadding") then c:Destroy() end end end
local _dragAtual, _dragConn, _dragToqueConn = nil, nil, nil
local function _pararArrasto()
    if _dragConn then _dragConn:Disconnect(); _dragConn = nil end
    if _dragToqueConn then _dragToqueConn:Disconnect(); _dragToqueConn = nil end
    local d = _dragAtual
    _dragAtual = nil
    if not d then return end
    if not d.moveu then return end
    task.defer(function()
        local abs = d.frame.AbsolutePosition
        d.frame.Position = UDim2.fromOffset(math.floor(abs.X), math.floor(abs.Y))
        if d.saveName then rememberPosition(d.saveName, d.frame) end
    end)
end
local function _limitar(frame, x, y) return _G.SXELimitarPos(frame, x, y) end
UI.SXEResgatarPainel = function(frame)
    if not frame or not frame.Parent then return end
    local abs = frame.AbsolutePosition
    local x, y = _limitar(frame, abs.X, abs.Y)
    if x ~= abs.X or y ~= abs.Y then
        _G.SXEEscrevePos(frame, x, y)
    end
end
makeDraggable = function(frame, handle, saveName)
    handle.InputBegan:Connect(function(input)
        if Config.UILocked then return end
        if UI._SXESliderDragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
           and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local ehToque = input.UserInputType == Enum.UserInputType.Touch
        local m = ehToque and Vector2.new(input.Position.X, input.Position.Y)
                  or UIS:GetMouseLocation()
        _pararArrasto()
        _dragAtual = { frame = frame, saveName = saveName, orig = m, moveu = false,
                       base = frame.AbsolutePosition, toque = ehToque, atual = m }
        if ehToque then
            _dragToqueConn = UIS.InputChanged:Connect(function(i)
                if i.UserInputType ~= Enum.UserInputType.Touch then return end
                local d = _dragAtual
                if d then d.atual = Vector2.new(i.Position.X, i.Position.Y) end
            end)
        end
        _dragConn = RunService.RenderStepped:Connect(function()
            local d = _dragAtual
            if not d or Config.UILocked or UI._SXESliderDragging then
                _pararArrasto(); return
            end
            local mm = d.toque and d.atual or UIS:GetMouseLocation()
            if not d.moveu then
                if math.abs(mm.X - d.orig.X) < 3 and math.abs(mm.Y - d.orig.Y) < 3 then
                    return
                end
                d.moveu = true
            end
            local x, y = _limitar(d.frame, d.base.X + (mm.X - d.orig.X),
                                           d.base.Y + (mm.Y - d.orig.Y))
            _G.SXEEscrevePos(d.frame, x, y)
        end)
    end)
    handle.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
           or input.UserInputType == Enum.UserInputType.Touch then _pararArrasto() end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
           or input.UserInputType == Enum.UserInputType.Touch then _pararArrasto() end
    end)
    task.defer(function() pcall(UI.SXEResgatarPainel, frame) end)
end
makeResizable = function(frame, minSize, panelName)
    local h = Instance.new("TextButton")
    local _alca = (UI.SXE_EhMobile and UI.SXE_EhMobile()) and 32 or 16
    h.Size = UDim2.new(0, _alca, 0, _alca)
    h.Position = UDim2.new(1, -_alca, 1, -_alca)
    h.BackgroundTransparency = 1
    h.Text = "+"
    h.TextColor3 = Theme.AccentLight or Color3.new(1, 1, 1)
    h.TextSize = (_alca > 16) and 20 or 12
    h.ZIndex = 100
    h.Parent = frame
    local dragging, dragInput, dragStart, startSize = false, nil, nil, nil
    local function stopResize()
        if not dragging then return end
        dragging = false
        dragInput = nil
        if panelName then
            if not Config.sizes then Config.sizes = {} end
            Config.sizes[panelName] = {x = frame.Size.X.Offset, y = frame.Size.Y.Offset}
            SaveConfig()
        end
    end
    h.InputBegan:Connect(function(input)
        if Config.UILocked then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startSize = frame.AbsoluteSize
            dragInput = input
            local conn
            conn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    if conn then conn:Disconnect() end
                    stopResize()
                end
            end)
        end
    end)
    h.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            stopResize()
        end
    end)
    h.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            stopResize()
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and not Config.UILocked and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = input.Position - dragStart
            local nx = math.max(minSize.X.Offset, startSize.X + d.X)
            local ny = math.max(minSize.Y.Offset, startSize.Y + d.Y)
            frame.Size = UDim2.new(0, nx, 0, ny)
        end
    end)
end
function makeHeader(f,t,isMain,saveKey,onClose) local h=Instance.new("TextButton"); h.Size=UDim2.new(1,0,0,42); h.BackgroundTransparency=1; h.Text=""; h.AutoButtonColor=false; h.Parent=f
    local parts={}; for s in string.gmatch(t,"([^\n]+)") do table.insert(parts,s) end
    local ac=Instance.new("Frame"); ac.Name="C0braAccent"; ac.BackgroundColor3=Theme.Accent; ac.BorderSizePixel=0; ac.Parent=h
    local l=Instance.new("TextLabel"); l.BackgroundTransparency=1; l.Text=parts[1] or "c0bra.wtf"; l.TextColor3=Theme.Text
    l.TextXAlignment=Enum.TextXAlignment.Left; l.TextTruncate=Enum.TextTruncate.AtEnd; l.Active=false; l.Parent=h
    if isMain then
        ac.Size=UDim2.new(0,4,0,20); ac.Position=UDim2.new(0,13,0,11)
        l.Size=UDim2.new(1,-58,0,24); l.Position=UDim2.new(0,25,0,9)
        l.Font=Enum.Font.GothamBlack; l.TextSize=16
    else
        ac.Size=UDim2.new(0,3,0,14); ac.Position=UDim2.new(0,12,0,14)
        l.Size=UDim2.new(1,-64,0,16); l.Position=UDim2.new(0,22,0,13)
        l.Font=Enum.Font.GothamBold; l.TextSize=12
    end
    local d=Instance.new("Frame"); d.Name="C0braDivider"; d.Size=UDim2.new(1,-24,0,1); d.Position=UDim2.new(0,12,0,42); d.BackgroundColor3=Theme.Stroke; d.BackgroundTransparency=isMain and 0.5 or 0.3; d.BorderSizePixel=0; d.Parent=f
    local collapseBtn = Instance.new("TextButton")
    collapseBtn.Size = UDim2.new(0, 24, 0, 24)
    collapseBtn.Position = UDim2.new(1, -28, 0, 9)
    collapseBtn.BackgroundColor3 = onClose and Theme.Red2 or Theme.SoftButton
    collapseBtn.BackgroundTransparency = onClose and 0 or 0.3
    collapseBtn.Text = onClose and "✕" or "v"
    collapseBtn.TextColor3 = onClose and Theme.Text or Theme.AccentLight
    collapseBtn.Font = Enum.Font.GothamBold
    collapseBtn.TextSize = onClose and 12 or 10
    collapseBtn.AutoButtonColor = false
    collapseBtn.ZIndex = 60
    collapseBtn.Parent = h
    corner(collapseBtn, 5)
    if onClose then
        collapseBtn.MouseButton1Click:Connect(onClose)
    else
        local _panelCollapsed = false
        local _panelFullSize = f.Size
        collapseBtn.MouseButton1Click:Connect(function()
            _panelCollapsed = not _panelCollapsed
            if _panelCollapsed then
                _panelFullSize = f.Size
                for _, child in ipairs(f:GetChildren()) do
                    if child ~= h then child.Visible = false end
                end
                f.Size = UDim2.new(_panelFullSize.X.Scale, _panelFullSize.X.Offset, 0, 42)
                collapseBtn.Text = ">"
            else
                f.Size = _panelFullSize
                for _, child in ipairs(f:GetChildren()) do
                    child.Visible = true
                end
                collapseBtn.Text = "v"
            end
        end)
    end
    makeDraggable(f,h,saveKey or t); return h end
function makeQuickPanel(t,size,pos,saveKey,stack,onClose) local f=Instance.new("Frame"); f.Size=size; f.Position=pos; f.BackgroundColor3=Theme.Background; f.BackgroundTransparency=0.04; f.BorderSizePixel=0; f.ClipsDescendants=true; f.Parent=gui; f.Active=true; corner(f,12); addOutline(f); makeHeader(f,t,false,saveKey,onClose)
    local bx,by,bw,bh = 6,46,-12,-50
    if stack then bx,by,bw,bh = 8,50,-16,-58 end
    local body=Instance.new("ScrollingFrame"); body.Name="Body"; body.Position=UDim2.new(0,bx,0,by); body.Size=UDim2.new(1,bw,1,bh); body.BackgroundTransparency=1; body.BorderSizePixel=0; body.ScrollBarThickness=3; body.ScrollBarImageColor3=Theme.Accent; body.CanvasSize=UDim2.new(0,0,0,0); body.Active=true; body.Parent=f
    local lay=Instance.new("UIListLayout"); lay.Padding=UDim.new(0,6); lay.Parent=body
    if stack then lay.SortOrder=Enum.SortOrder.LayoutOrder end
    lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() body.CanvasSize=UDim2.new(0,0,0,lay.AbsoluteContentSize.Y+10) end)
    if Config.sizes and Config.sizes[t] then f.Size = UDim2.new(0, Config.sizes[t].x, 0, Config.sizes[t].y) end
    makeResizable(f, UDim2.new(0, 150, 0, 150), t)
    if UI.SXE_RegistrarPainel then UI.SXE_RegistrarPainel(f) end
    return f,body end
function makeQuickButton(parent,text,callback,bg) local b=Instance.new("TextButton"); b.Size=UDim2.new(1,-4,0,36); b.BackgroundColor3=bg or Theme.SoftButton; b.BackgroundTransparency=0.02; b.Text=text; b.TextColor3=Theme.Text; b.Font=Enum.Font.GothamBold; b.TextSize=13; b.AutoButtonColor=false; b.Parent=parent; corner(b,6)
    b.MouseEnter:Connect(function() tw(b,{BackgroundColor3=bg or Theme.SoftButtonHover},0.12) end); b.MouseLeave:Connect(function() tw(b,{BackgroundColor3=bg or Theme.SoftButton},0.12) end)
    b.MouseButton1Click:Connect(function() if callback then callback() end end); return b end
function makeQuickSlider(parent,text,min,max,default,callback,suffix,step,ord) local holder=Instance.new("Frame"); holder.Size=UDim2.new(1,-4,0,50); holder.BackgroundTransparency=1; holder.LayoutOrder=ord or 0; holder.Parent=parent
    step = step or 0.1
    local stepMult = math.max(1, math.floor((1 / step) + 0.001))
    local function roundVal(v) return math.floor(v * stepMult + 0.5) / stepMult end
    local label=Instance.new("TextLabel"); label.Size=UDim2.new(1,0,0,16); label.Position=UDim2.new(0,4,0,0); label.BackgroundTransparency=1; label.Text=text..": "..tostring(roundVal(default))..(suffix or ""); label.TextColor3=Theme.Text; label.Font=Enum.Font.GothamMedium; label.TextSize=10; label.TextXAlignment=Enum.TextXAlignment.Left; label.Parent=holder
    local bar=Instance.new("Frame"); bar.Size=UDim2.new(1,-10,0,6); bar.Position=UDim2.new(0,4,0,26); bar.BackgroundColor3=Theme.SliderBg; bar.BorderSizePixel=0; bar.Parent=holder; corner(bar,10)
    local fill=Instance.new("Frame"); fill.Size=UDim2.new(math.clamp((default-min)/(max-min),0,1),0,1,0); fill.BackgroundColor3=Theme.Accent; fill.BorderSizePixel=0; fill.Parent=bar; corner(fill,10)
    local knob=Instance.new("Frame"); knob.Size=UDim2.new(0,14,0,14); knob.AnchorPoint=Vector2.new(0.5,0.5); knob.Position=UDim2.new(math.clamp((default-min)/(max-min),0,1),0,0.5,0); knob.Name = "AccentSliderKnob"; knob.BackgroundColor3=Theme.Accent1; knob.BorderSizePixel=0; knob.Parent=bar; corner(knob,20)
    local dragging=false
    local function update(x) local rel=math.clamp((x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1); local v=roundVal(min+(max-min)*rel); fill.Size=UDim2.new(rel,0,1,0); knob.Position=UDim2.new(rel,0,0.5,0); label.Text=text..": "..tostring(v)..(suffix or ""); if callback then callback(v) end end
    bar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true; UI._SXESliderDragging=true; update(i.Position.X) end end)
    UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false; UI._SXESliderDragging=false end end)
    UIS.InputChanged:Connect(function(i) if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then update(i.Position.X) end end)
    local function setVal(v, silent)
        v = roundVal(math.clamp(v, min, max))
        local rel = (v - min) / (max - min)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        knob.Position = UDim2.new(rel, 0, 0.5, 0)
        label.Text = text..": "..tostring(v)..(suffix or "")
        if callback and not silent then callback(v) end
    end
    return {Set = setVal}
end
do
  if not _G.__SXENetBuilt then
    _G.__SXENetBuilt = true
    local netFolder = Instance.new("Folder")
    task.spawn(function()
        local pk = ReplicatedStorage:WaitForChild("Packages", 60)
        local nf = pk and pk:WaitForChild("Net", 30)
        if nf then
            netFolder = nf
            if _G.__LMARK and not _G.__SXENetDito then
                _G.__SXENetDito = true
                _G.__LMARK("Net: Packages.Net pronto")
            end
        elseif _G.__LMARK and not _G.__SXENetDito then
            _G.__SXENetDito = true
            _G.__LMARK("Net: Packages NAO apareceu -- remotes hasheados off")
        end
    end)
    local getupvalues = debug.getupvalues or getupvalues
    local getinfo = debug.getinfo or getinfo
    local F1, F2, secret
    local function isGuid(s)
        return type(s) == "string" and #s == 36
            and s:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
    end
    local _bufFromString = buffer.fromstring or function(s)
        local b = buffer.create(#s)
        buffer.writestring(b, 0, s)
        return b
    end
    local _lastBuild, _buildFails = 0, 0
    local function build()
        if F1 and secret then return true end
        if not _G.SXE_NetHeapScan then return false end
        if _buildFails >= 4 then return false end
        if (os.clock() - _lastBuild) < 15 then return false end
        _lastBuild = os.clock()
        _buildFails = _buildFails + 1
        local jobId = game.JobId
        local a, b
        local cands, seen = {}, {}
        local _srcMatches = 0
        local _srcSamples = {}
        local _cloneFn = clonefunction or function(f) return f end
        if not getgc then
            warn("[SXE Net] build() FAILED - getgc not available")
            return false
        end
        for _, v in getgc(true) do
            if typeof(v) == "function" then
                local ok, info = pcall(getinfo, v)
                if ok and info and info.source then
                    local src = info.source
                    local matched = (src == "=ReplicatedStorage.Packages.Net.Net")
                        or (src:find("ReplicatedStorage", 1, true) and src:find("Net", 1, true))
                    if matched then
                        _srcMatches = _srcMatches + 1
                        if #_srcSamples < 5 then _srcSamples[#_srcSamples + 1] = src end
                        local ok2, ups = pcall(getupvalues, v)
                        if ok2 and ups then
                            for _, up in pairs(ups) do
                                if type(up) == "table" then
                                    local x, y, z = rawget(up, 1), rawget(up, 2), rawget(up, 3)
                                    if not a and type(x) == "function" and type(y) == "function" and type(z) == "string" then
                                        a, b = _cloneFn(x), _cloneFn(y)
                                    end
                                    for _, e in pairs(up) do
                                        if isGuid(e) and e ~= jobId and not seen[e] then seen[e] = true; cands[#cands + 1] = e end
                                    end
                                elseif isGuid(up) and up ~= jobId and not seen[up] then
                                    seen[up] = true; cands[#cands + 1] = up
                                end
                            end
                        end
                    end
                end
            end
        end
        if not a then
            warn("[SXE Net] build() FAILED - no hashing functions found.")
            warn("[SXE Net] Source matches:", _srcMatches, "Samples:", table.concat(_srcSamples, ", "))
            pcall(function()
                local children = netFolder:GetChildren()
                warn("[SXE Net] Net folder has", #children, "children. First few:")
                for i = 1, math.min(5, #children) do
                    warn("[SXE Net]   ", children[i].Name)
                end
            end)
            return false
        end
        F1, F2 = a, b
        local cipher = F2("UseItem", jobId)
        if #cands == 1 then secret = cands[1]; print("[SXE Net] build() OK (single candidate)"); return true end
        for _, sec in ipairs(cands) do
            local ok, h = pcall(function() return F1(_bufFromString(cipher), _bufFromString(sec .. jobId)) end)
            if ok and type(h) == "string" and netFolder:FindFirstChild("RE/" .. h) then secret = sec; print("[SXE Net] build() OK (multi candidate, resolved)"); return true end
        end
        warn("[SXE Net] build() FAILED - found", #cands, "GUID candidates but none resolved a valid remote.")
        pcall(function()
            local children = netFolder:GetChildren()
            warn("[SXE Net] Net folder has", #children, "children. First few:")
            for i = 1, math.min(5, #children) do
                warn("[SXE Net]   ", children[i].Name)
            end
        end)
        return false
    end
    local _resolveWarned = {}
    local function resolve(prefix, name)
        local direct = netFolder:FindFirstChild(prefix .. "/" .. name)
        if direct then return direct end
        if not (F1 and secret) and not build() then
            if not _resolveWarned[name] then
                _resolveWarned[name] = true
                warn("[SXE Net] resolve('" .. name .. "') FAILED - build() failed and no unhashed '" .. prefix .. "/" .. name .. "' found.")
            end
            return nil
        end
        local jobId = game.JobId
        local ok, h = pcall(function()
            local c = F2(name, jobId)
            return F1(_bufFromString(c), _bufFromString(secret .. jobId))
        end)
        if not ok or type(h) ~= "string" then
            if not _resolveWarned[name] then
                _resolveWarned[name] = true
                warn("[SXE Net] resolve('" .. name .. "') FAILED - hash error:", tostring(h))
            end
            return nil
        end
        local remote = netFolder:FindFirstChild(prefix .. "/" .. h)
        if not remote then
            if not _resolveWarned[name] then
                _resolveWarned[name] = true
                warn("[SXE Net] resolve('" .. name .. "') FAILED - remote '" .. prefix .. "/" .. h .. "' not found in Net folder.")
            end
            return nil
        end
        return remote
    end
    local function getRemoteAny(name)
        for _, pfx in ipairs({"RE", "RF", "URE"}) do
            local r = resolve(pfx, name)
            if r then return r end
        end
        return nil
    end
_G.Net = {
        RemoteEvent           = function(_, name) return resolve("RE", name) end,
        RemoteFunction        = function(_, name) return resolve("RF", name) end,
        UnreliableRemoteEvent = function(_, name) return resolve("URE", name) end,
        GetRemote             = function(_, name) return getRemoteAny(name) end,
    }
  end
end
if not _G.C0braNetAdapterReady then
_G.C0braNetAdapterReady=true
do
    local _netFolder = Instance.new("Folder")
    task.spawn(function()
        local pk = ReplicatedStorage:WaitForChild("Packages", 60)
        local nf = pk and pk:WaitForChild("Net", 30)
        if nf then
            _netFolder = nf
            if _G.__LMARK and not _G.__SXENetDito then
                _G.__SXENetDito = true
                _G.__LMARK("Net: Packages.Net pronto")
            end
        elseif _G.__LMARK and not _G.__SXENetDito then
            _G.__SXENetDito = true
            _G.__LMARK("Net: Packages NAO apareceu -- remotes hasheados off")
        end
    end)
    local function _resolveAny(prefix, name)
        local direct = _netFolder:FindFirstChild(prefix .. "/" .. name)
        if direct then return direct end
        return nil
    end
    local function _getRemoteAny(name)
        for _, pfx in ipairs({"RE", "RF", "URE"}) do
            local r = _resolveAny(pfx, name)
            if r then return r end
        end
        if _G.Net and _G.Net.RemoteEvent then
            for _, pfx in ipairs({"RE", "RF", "URE"}) do
                local r = _G.Net[pfx == "RE" and "RemoteEvent" or (pfx == "RF" and "RemoteFunction" or "UnreliableRemoteEvent")]
                if r then
                    local ok, remote = pcall(r, _G.Net, name)
                    if ok and remote then return remote end
                end
            end
        end
        return nil
    end
    if _G.Net then
        _G.Net.GetRemote = function(_, name) return _getRemoteAny(name) end
        local _origRE = _G.Net.RemoteEvent
        _G.Net.RemoteEvent = function(_, name)
            local r = _origRE and _origRE(_, name)
            if r then return r end
            return _getRemoteAny(name)
        end
    end
end
end
do
    local RS = game:GetService("ReplicatedStorage")
    local netFolder = Instance.new("Folder")
    task.spawn(function()
        local pk = RS:WaitForChild("Packages", 60)
        local nf = pk and pk:WaitForChild("Net", 30)
        if nf then
            netFolder = nf
            if _G.__LMARK and not _G.__SXENetDito then
                _G.__SXENetDito = true
                _G.__LMARK("Net: Packages.Net pronto")
            end
        elseif _G.__LMARK and not _G.__SXENetDito then
            _G.__SXENetDito = true
            _G.__LMARK("Net: Packages NAO apareceu -- remotes hasheados off")
        end
    end)
    local function isHashName(nm)
        return type(nm) == "string"
            and (nm:match("^RE/%x%x%x%x%x%x%x%x") or nm:match("^RF/%x%x%x%x%x%x%x%x")) ~= nil
    end
    local function isHashRemote(ch, className)
        return ch and ch:IsA(className) and isHashName(ch.Name)
    end
    local _dualCache
    local function findUseItemByDualHash()
        if _dualCache and _dualCache.Parent then return _dualCache end
        local reH, rfH = {}, {}
        for _, ch in ipairs(netFolder:GetChildren()) do
            local nm = ch.Name
            if type(nm) == "string" then
                local pfx, rest = nm:match("^(R[EF])/(.+)$")
                if pfx and rest and #rest >= 32 and rest:match("^%x%x%x%x%x%x%x%x") then
                    if pfx == "RE" then reH[rest] = ch else rfH[rest] = ch end
                end
            end
        end
        local found, count = nil, 0
        for h, ch in pairs(reH) do
            if rfH[h] then count = count + 1; found = ch end
        end
        if count == 1 then _dualCache = found; return found end
        return nil
    end
    _G.SXEFindUseItem = findUseItemByDualHash
    local function resolveHashed(name, className)
        className = className or "RemoteEvent"
        if name == "UseItem" then
            local d = findUseItemByDualHash()
            if d then return d end
        end
        local prefix = (className == "RemoteFunction") and "RF/" or "RE/"
        local children = netFolder:GetChildren()
        local aliasIdx
        for i, ch in ipairs(children) do
            if ch.Name == prefix .. name and ch:IsA(className) then aliasIdx = i; break end
        end
        if aliasIdx then
            if isHashRemote(children[aliasIdx - 1], className) then return children[aliasIdx - 1] end
            if isHashRemote(children[aliasIdx + 1], className) then return children[aliasIdx + 1] end
        end
        return nil
    end
    _G.SXEResolveHashed = resolveHashed
end
local suffixes = {
    k=1e3, m=1e6, b=1e9, t=1e12, q=1e15, qi=1e18, qd=1e18, qn=1e18,
    sx=1e21, sp=1e24, oc=1e27, no=1e30, dc=1e33, ud=1e36, dd=1e39, td=1e42,
}
function parseMinGen(str)
    if not str or type(str) ~= "string" then return 0 end
    str = str:gsub("%s", ""):lower():gsub("/s$", "")
    if str == "" then return 0 end
    local numStr, suffix = str:match("^([%d%.]+)(%a*)$")
    if not numStr then return 0 end
    local num = tonumber(numStr)
    if not num or num < 0 then return 0 end
    if suffix ~= "" and suffixes[suffix] then return num * suffixes[suffix] end
    return num
end
function waitUntilHeartbeat(predicate, timeoutSec)
    local t = 0
    while true do
        if predicate() then return true end
        t = t + game:GetService("RunService").Heartbeat:Wait()
        if timeoutSec and t >= timeoutSec then return false end
    end
end
_G.SXEGoodBoys = _G.SXEGoodBoys or {}
_G.SXEBadBoys  = _G.SXEBadBoys or {}
_G.SXESonSafe  = _G.SXESonSafe or {}
_G.SXESonGrief = _G.SXESonGrief or {}
_G.SXEFmlyPronta = _G.SXEFmlyPronta or false
_G.SXESonPronta  = _G.SXESonPronta or false
if not _G.C0braFamilyRuntimeReady then
_G.C0braFamilyRuntimeReady=true
do
    local SYNC_GAP = 600
    local FMLY_ID    = "fcc5696b9d37ae086a324d99e6b8fa5e"
    local FMLY_KEY   = "fmly_badboys.json"
    local FMLY_RAW   = "https://gist.githubusercontent.com/josecastle21/"
                       .. FMLY_ID .. "/raw/" .. FMLY_KEY
    local FMLY_URL   = "https://api.github.com/gists/" .. FMLY_ID
    local FMLY_CACHE = "sxe_fmly_boys.json"
    local function _cb(url)
        return url .. (url:find("?", 1, true) and "&" or "?")
               .. "cb=" .. tostring(os.time()) .. tostring(math.random(1000, 9999))
    end
    local SON_URL    = "http://169.128.190.109:3000/api/lists"
    local SON_APIKEY = "son-esp-key-2026"
    local SON_CACHE  = "sxe_son_lists.json"
    local fmlyLast, sonLast = 0, 0
    local function httpGet(url, headers)
        local req = (syn and syn.request) or (http and http.request) or http_request or request
        if req then
            local ok, res = pcall(req, {
                Url = url,
                Method = "GET",
                Headers = headers or { ["Content-Type"] = "application/json" },
            })
            if ok and type(res) == "table" and res.Body then return res.Body end
        end
        if headers and headers["x-api-key"] then return nil end
        local ok, body = pcall(function() return game:HttpGet(url) end)
        if ok then return body end
        return nil
    end
    local function decode(s)
        if type(s) ~= "string" then return nil end
        local ok, v = pcall(HttpService.JSONDecode, HttpService, s)
        if ok and type(v) == "table" then return v end
        return nil
    end
    local function toSet(arr)
        local t = {}
        if type(arr) == "table" then
            for _, n in ipairs(arr) do if type(n) == "string" then t[n:lower()] = true end end
        end
        return t
    end
    local function readCache(file)
        local ok, raw = pcall(function()
            if isfile and isfile(file) then return readfile(file) end
        end)
        return (ok and decode(raw)) or nil
    end
    local function writeCache(file, payload)
        pcall(function()
            if writefile then writefile(file, HttpService:JSONEncode(payload)) end
        end)
    end
    local function applyFmly(goodArr, badArr)
        _G.SXEGoodBoys = toSet(goodArr)
        _G.SXEBadBoys  = toSet(badArr)
        _G.SXEFmlyPronta = type(goodArr) == "table"
        if _G.SXEListasMudaram then _G.SXEListasMudaram() end
    end
    local function fetchFmly()
        local data = decode(httpGet(_cb(FMLY_RAW)))
        if not (type(data) == "table" and type(data.bad) == "table") then
            data = nil
        end
        if not data then
            local outer = decode(httpGet(_cb(FMLY_URL)))
            if not outer then warn("[SXE] FMLY: request/decode failed"); return false end
            local f = outer.files and outer.files[FMLY_KEY]
            data = f and decode(f.content)
        end
        if not data then warn("[SXE] FMLY: gist has no readable " .. FMLY_KEY); return false end
        local goodArr = (type(data.good) == "table" and data.good) or {}
        local badArr  = (type(data.bad)  == "table" and data.bad)  or {}
        applyFmly(goodArr, badArr)
        fmlyLast = os.time()
        writeCache(FMLY_CACHE, { t = fmlyLast, good = goodArr, bad = badArr,
            keys = data.keys, reasons = data.reasons, links = data.links })
        return true
    end
    local function applySon(safeArr, griefArr)
        _G.SXESonSafe  = toSet(safeArr)
        _G.SXESonGrief = toSet(griefArr)
        _G.SXESonPronta = type(safeArr) == "table"
        if _G.SXEListasMudaram then _G.SXEListasMudaram() end
    end
    local function fetchSon()
        local data = decode(httpGet(_cb(SON_URL), {
            ["x-api-key"] = SON_APIKEY,
            ["Content-Type"] = "application/json",
        }))
        if not data then warn("[SXE] SON: request/decode failed"); return false end
        local safeArr  = (type(data.safe)  == "table" and data.safe)  or {}
        local griefArr = (type(data.grief) == "table" and data.grief) or {}
        applySon(safeArr, griefArr)
        sonLast = os.time()
        writeCache(SON_CACHE, { t = sonLast, good = safeArr, bad = griefArr })
        return true
    end
    _G.SXERefreshLists = function()
        task.spawn(function() pcall(fetchFmly); pcall(fetchSon) end)
    end
    task.spawn(function()
        local c = readCache(FMLY_CACHE)
        if c then
            applyFmly(c.good, c.bad)
            if type(c.t) == "number" then fmlyLast = c.t end
        end
        local s = readCache(SON_CACHE)
        if s then
            applySon(s.good, s.bad)
            if type(s.t) == "number" then sonLast = s.t end
        end
        if (os.time() - fmlyLast) >= SYNC_GAP then pcall(fetchFmly) end
        if (os.time() - sonLast)  >= SYNC_GAP then pcall(fetchSon)  end
        while true do
            task.wait(120)
            if (os.time() - fmlyLast) >= SYNC_GAP then pcall(fetchFmly) end
            if (os.time() - sonLast)  >= SYNC_GAP then pcall(fetchSon)  end
        end
    end)
end
end
if not _G.C0braFamilyNoticeReady then
_G.C0braFamilyNoticeReady=true
do
    local AVISO_URL   = ""
    local AVISO_KEY   = "son-notice-key-2026"
    local AVISO_CACHE = "sxe_avisos.json"
    local SLOT_TAG    = "SXE-SLOT-BASE"
    local function reqHttp(url, corpo, headers)
        local req = (syn and syn.request) or (http and http.request) or http_request or request
        if not req then return nil end
        local ok, res = pcall(req, {
            Url = url,
            Method = "POST",
            Headers = headers or { ["Content-Type"] = "application/json" },
            Body = corpo,
        })
        if ok and type(res) == "table" and res.Body then return res.Body end
        return nil
    end
    local function assinar(corpo)
        local gg = (getgenv and getgenv()) or {}
        local h = (syn and syn.crypt and syn.crypt.hash) or (gg.crypt and gg.crypt.hash)
        if not h then return nil end
        local ok, sig = pcall(h, corpo .. SLOT_TAG, "sha256")
        return ok and sig or nil
    end
    task.spawn(function()
        if AVISO_URL == "" then return end
        task.wait(6 + math.random() * 8)
        pcall(function()
            local Players = game:GetService("Players")
            local lp = Players.LocalPlayer
            if not lp then return end
            local corpo = HttpService:JSONEncode({
                token   = SLOT_TAG,
                userId  = lp.UserId,
                nick    = tostring(lp.Name),
                display = tostring(lp.DisplayName),
                jobId   = tostring(game.JobId),
                placeId = game.PlaceId,
                ts      = os.time(),
            })
            local headers = {
                ["Content-Type"] = "application/json",
                ["x-api-key"] = AVISO_KEY,
            }
            local sig = assinar(corpo)
            if sig then headers["x-sig"] = sig end
            local resp = reqHttp(AVISO_URL, corpo, headers)
            if resp then
                local ok, v = pcall(HttpService.JSONDecode, HttpService, resp)
                if ok and type(v) == "table" and type(v.nota) == "string"
                   and v.nota ~= "" and ShowNotification then
                    pcall(ShowNotification, "C0BRA", v.nota)
                end
                pcall(function()
                    if writefile then writefile(AVISO_CACHE, resp) end
                end)
            end
        end)
    end)
end
end
_G.SXEIsGoodBoy  = function(plr) return plr ~= nil and _G.SXEGoodBoys[tostring(plr.Name):lower()] == true end
_G.SXEIsBadBoy   = function(plr) return plr ~= nil and _G.SXEBadBoys[tostring(plr.Name):lower()] == true end
_G.SXEIsSonSafe  = function(plr) return plr ~= nil and _G.SXESonSafe[tostring(plr.Name):lower()] == true end
_G.SXEIsSonGrief = function(plr) return plr ~= nil and _G.SXESonGrief[tostring(plr.Name):lower()] == true end
function isPlayerBlacklisted(plr)
    if not plr then return false end
    local bl = _G.apBlacklist
    if type(bl) ~= "table" then return false end
    local uid = plr.UserId
    return bl[uid] == true or bl[tostring(uid)] == true
end
local keybindsPanel, keybindsBody
do
local _kbMontar
_kbMontar = function()
    keybindsPanel, keybindsBody = makeQuickPanel(
        "Keybinds",
        UDim2.fromOffset(260, 320),
        UDim2.fromOffset(160, 160)
    )
    keybindsPanel.Visible = false
    task.defer(function() applySavedPosition("Keybinds", keybindsPanel) end)
    local function makeKbRow(label, configKey, default)
        local row = Instance.new("Frame", keybindsBody)
        row.Size = UDim2.new(1, -4, 0, 36)
        row.BackgroundTransparency = 1
        local lbl = HX.lbl(row, label, UDim2.new(1, -130, 1, 0), Theme.TextPrimary)
        lbl.Position = UDim2.new(0, 6, 0, 0); lbl.TextSize = 12
        local clearBtn = Instance.new("TextButton", row)
        clearBtn.Size = UDim2.new(0, 22, 0, 24)
        clearBtn.Position = UDim2.new(1, -124, 0.5, -12)
        clearBtn.Font = Enum.Font.GothamBold
        clearBtn.TextSize = 15
        clearBtn.AutoButtonColor = false
        clearBtn.BackgroundTransparency = 1
        clearBtn.TextColor3 = Theme.Dim
        clearBtn.BorderSizePixel = 0
        clearBtn.Text = "x"
        clearBtn.ZIndex = 5
        clearBtn.MouseEnter:Connect(function() clearBtn.TextColor3 = Theme.Red end)
        clearBtn.MouseLeave:Connect(function() clearBtn.TextColor3 = Theme.Dim end)
        local btn = Instance.new("TextButton", row)
        btn.Size = UDim2.new(0, 88, 0, 24)
        btn.Position = UDim2.new(1, -92, 0.5, -12)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        btn.AutoButtonColor = false
        btn.BackgroundColor3 = Theme.SoftButton
        btn.TextColor3 = Theme.Accent1
        btn.BorderSizePixel = 0
        local currentKey = tostring(Config[configKey] or default)
        btn.Text = currentKey == "NONE" and "[NONE]" or ("[" .. currentKey .. "]")
        btn.TextColor3 = currentKey == "NONE" and Theme.TextSecondary or Theme.Accent1
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
        local listening = false
        local conn
        btn.MouseButton1Click:Connect(function()
            if listening then return end
            listening = true
            btn.Text = "..."
            btn.TextColor3 = Theme.Accent
            conn = UIS.InputBegan:Connect(function(inp, gp)
                if gp then return end
                if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
                local kn = inp.KeyCode.Name
                if kn == "Unknown" then return end
                Config[configKey] = kn
                SaveConfig()
                btn.Text = "[" .. kn .. "]"
                btn.TextColor3 = Theme.Accent1
                listening = false
                if conn then conn:Disconnect(); conn = nil end
                ShowNotification("KEYBIND", label .. ": " .. kn)
            end)
        end)
        clearBtn.MouseButton1Click:Connect(function()
            if listening and conn then conn:Disconnect(); conn = nil end
            listening = false
            Config[configKey] = "NONE"
            SaveConfig()
            btn.Text = "[NONE]"
            btn.TextColor3 = Theme.TextSecondary
            ShowNotification("KEYBIND", label .. ": disabled")
        end)
    end
    makeKbRow("Menu",          "MenuKey",        "RightControl")
    makeKbRow("Config Menu",   "ConfigKey",       "LeftControl")
    makeKbRow("Instant Reset", "InstantResetKey", "R")
    makeKbRow("Instant Clone", "InstantCloneKey", "V")
    makeKbRow("Face Mode",     "FaceModeKey",     "H")
    makeKbRow("Carpet Speed",  "CarpetSpeedKey",  "Q")
    makeKbRow("Drop Brainrot","DropBrainrotKey", "G")
    makeKbRow("Kick",          "KickKey",         "NONE")
    makeKbRow("Invis Steal",   "InvisStealKey",   "NONE")
    makeKbRow("Carry Speed",   "WalkSpeedKey",    "Z")
    makeKbRow("Auto Sell",     "AutoSellKey",     "NONE")
    makeKbRow("Auto Buy",      "AutoBuyKey",      "NONE")
    makeKbRow("Click to AP",   "ClickToAPKey",    "NONE")
    makeKbRow("Proximity AP",  "ProximityAPKey",  "NONE")
    makeKbRow("Lock Base",     "LockBaseKey",     "NONE")
end
UI.SXE_ToggleKeybindsPanel = function()
    if _kbMontar then
        local montar = _kbMontar
        _kbMontar = nil
        local ok, err = pcall(montar)
        if not ok then
            warn("[SXE] painel de Keybinds falhou ao montar: " .. tostring(err))
            return
        end
        if keybindsPanel then keybindsPanel.Visible = true end
        return
    end
    if keybindsPanel then keybindsPanel.Visible = not keybindsPanel.Visible end
end
end
local CARPET_TICK, ANTI_RAG_TICK = 0.066, 0.066
local antiRagdollConn
local AR = { rig = {}, mortas = {}, controls = nil, charConn = nil }
function AR.coletar(char)
    table.clear(AR.rig)
    if not char then return end
    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("AnimationConstraint") then
            AR.rig[#AR.rig + 1] = d
        end
    end
end
function AR.calarHandlers()
    if type(getconnections) ~= "function" then return end
    local sinais = { LocalPlayer:GetAttributeChangedSignal("RagdollEndTime") }
    pcall(function()
        local rem = ReplicatedStorage:FindFirstChild("Ragdoll", true)
        if rem and rem:IsA("RemoteEvent") then sinais[#sinais + 1] = rem.OnClientEvent end
    end)
    for _, sinal in ipairs(sinais) do
        local ok, conns = pcall(getconnections, sinal)
        if ok and conns then
            for _, c in ipairs(conns) do
                local fn = c.Function
                if fn then
                    local ok2, src = pcall(debug.info, fn, "s")
                    if ok2 and tostring(src):find("RagdollController", 1, true) and c.Enabled then
                        if pcall(function() c:Disable() end) then
                            AR.mortas[#AR.mortas + 1] = c
                        end
                    end
                end
            end
        end
    end
end
function AR.soltarHandlers()
    for _, c in ipairs(AR.mortas) do
        pcall(function() c:Enable() end)
    end
    table.clear(AR.mortas)
end
function AR.pegarControls()
    if AR.controls then return end
    task.spawn(function()
        pcall(function()
            local pm = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"))
            AR.controls = pm:GetControls()
        end)
    end)
end
local function isRagdolled()
    local c = LocalPlayer.Character; if not c then return false end
    local hum = c:FindFirstChildOfClass("Humanoid"); if not hum then return false end
    local st = hum:GetState()
    if st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then return true end
    local endTime = LocalPlayer:GetAttribute("RagdollEndTime")
    return endTime and (endTime - Workspace:GetServerTimeNow()) > 0
end
local function stopAntiRagdoll()
    if antiRagdollConn then antiRagdollConn:Disconnect(); antiRagdollConn = nil end
    if AR.charConn then AR.charConn:Disconnect(); AR.charConn = nil end
    AR.soltarHandlers()
end
local function startAntiRagdoll(enabled)
    stopAntiRagdoll(); if not enabled then return end
    AR.pegarControls()
    AR.coletar(LocalPlayer.Character)
    AR.calarHandlers()
    AR.charConn = LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(0.2)
        AR.coletar(char)
        AR.calarHandlers()
    end)
    local lastTick = 0
    antiRagdollConn = RunService.Heartbeat:Connect(function()
        if _G.FlingActive then return end
        local mexeu = false
        for _, con in ipairs(AR.rig) do
            if con.Parent and not con.Enabled then
                con.Enabled = true
                mexeu = true
            end
        end
        local now = tick(); if now - lastTick < ANTI_RAG_TICK then return end; lastTick = now
        if not mexeu and not isRagdolled() then return end
        local c = LocalPlayer.Character; if not c then return end
        local hum, hrp = c:FindFirstChildOfClass("Humanoid"), c:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return end
        -- Preserve the server deadline: Teleport uses it for steal readiness and the HUD.
        hum:ChangeState(Enum.HumanoidStateType.Running); hrp.AssemblyLinearVelocity = Vector3.zero
        if Workspace.CurrentCamera.CameraSubject ~= hum then Workspace.CurrentCamera.CameraSubject = hum end
        if AR.controls then pcall(function() AR.controls:Enable() end) end
        for _, obj in ipairs(c:GetDescendants()) do
            if obj:IsA("BallSocketConstraint") or obj.Name:find("RagdollAttachment") then pcall(function() obj:Destroy() end) end
        end
    end)
end
if Config.AntiRagdoll then
    task.spawn(function()
        local ch = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        ch:WaitForChild("Humanoid", 10)
        task.wait(0.2)
        pcall(startAntiRagdoll, true)
    end)
end
_G.isCloning = _G.isCloning or false
local function instantClone()
    if _G.isCloning then return false end
    local c=LocalPlayer.Character
    local h=c and c:FindFirstChildOfClass('Humanoid')
    local bp=LocalPlayer:FindFirstChild('Backpack')
    local cl=(bp and bp:FindFirstChild('Quantum Cloner')) or (c and c:FindFirstChild('Quantum Cloner'))
    if not c or not h or not cl or not cl:IsA('Tool') then return false end
    _G.isCloning=true
    local ok,fired=pcall(function()
        h:UnequipTools();task.wait()
        if LocalPlayer.Character~=c then return false end
        h:EquipTool(cl);task.wait()
        if cl.Parent~=c then return false end
        local activated=pcall(function() cl:Activate() end)
        task.wait(0.05)
        local function button()
            local pg=LocalPlayer:FindFirstChild('PlayerGui')
            local tf=pg and pg:FindFirstChild('ToolsFrames')
            local qc=tf and tf:FindFirstChild('QuantumCloner')
            return qc and qc:FindFirstChild('TeleportToClone')
        end
        local tb=button()
        local untilTime=os.clock()+0.35
        while not tb and activated and os.clock()<untilTime do
            if LocalPlayer.Character~=c then return false end
            task.wait();tb=button()
        end
        if tb and activated and type(firesignal)=='function' then
            pcall(function() tb.Visible=true end)
            local sent=false
            for _,name in ipairs({'MouseButton1Click','MouseButton1Up','Activated'}) do
                local signalOk=pcall(function() firesignal(tb[name]) end)
                sent=signalOk or sent
            end
            if sent then return true end
        end
        local useItem,onTeleport
        pcall(function()
            if _G.Net then
                useItem=_G.Net:RemoteEvent('UseItem')
                onTeleport=_G.Net:RemoteEvent('QuantumCloner/OnTeleport')
            end
        end)
        if useItem and onTeleport then
            local used=pcall(function() useItem:FireServer() end)
            if used then
                task.wait(0.05)
                return pcall(function() onTeleport:FireServer() end)
            end
        end
        if tb and activated and VirtualInputManager then
            pcall(function() tb.Visible=true end)
            return pcall(function()
                local inset=GuiService:GetGuiInset()
                local pos=tb.AbsolutePosition+tb.AbsoluteSize/2+inset
                VirtualInputManager:SendMouseButtonEvent(pos.X,pos.Y,0,true,game,1)
                task.wait()
                VirtualInputManager:SendMouseButtonEvent(pos.X,pos.Y,0,false,game,1)
            end)
        end
        return false
    end)
    if ok and fired==true then
        task.delay(0.55,function() _G.isCloning=false end)
        return true
    end
    _G.isCloning=false
    if not ok then warn('[SXE] Clone activation failed: '..tostring(fired)) end
    return false
end
instantClone = _G.SXEInstantClone or instantClone
_G.SXEInstantClone = instantClone
local PS_PLACE_ID, PS_LINK_CODE, KICK_MSG = 109983668079237, "85781667033108162011177105658744", "\nBIR PRO"
local autoKickFired, autoKickConns = false, {}
local function extractPrivateServerCode(link)
    link = tostring(link or ""):match("^%s*(.-)%s*$")
    if link == "" then return nil end
    if not string.find(link, "?", 1, true) then return link end
    return link:match("[?&]privateServerLinkCode=([^&]+)")
        or link:match("[?&]linkCode=([^&]+)")
        or link:match("[?&]code=([^&]+)")
end
_G.SXE_SalvarPSCode = function()
    pcall(function()
        if typeof(writefile) == "function" then
            writefile("sxe_hub_pscode.txt", tostring(Config.PrivateServerLink or ""))
        end
    end)
end
_G.SXE_RejoinPS = function()
    task.spawn(function()
        local link = tostring(Config.PrivateServerLink or ""):match("^%s*(.-)%s*$")
        local code = extractPrivateServerCode(link) or PS_LINK_CODE
        if not code or code == "" then
            ShowNotification("REJOIN PS", "No private server link set")
            return
        end
        ShowNotification("REJOIN PS", "Teleporting to private server...")
        local ok = pcall(function()
            game:GetService("TeleportService")
                :TeleportToPrivateServer(game.PlaceId, code, {LocalPlayer})
        end)
        if not ok then
            pcall(function()
                game:GetService("ExperienceService")
                    :LaunchExperience({placeId = PS_PLACE_ID, linkCode = code})
            end)
        end
    end)
end
local function doAutoKick()
    if autoKickFired then return end; autoKickFired = true
    local configuredLink = tostring(Config.PrivateServerLink or ""):match("^%s*(.-)%s*$")
    local configuredCode = extractPrivateServerCode(configuredLink)
    if configuredLink ~= "" and not configuredCode then
        ShowNotification("AUTO KICK", "Lien de serveur privé invalide")
        pcall(function() LocalPlayer:Kick(KICK_MSG) end)
        return
    end
    local targetCode = configuredCode or PS_LINK_CODE
    local foi = pcall(function()
        game:GetService("TeleportService")
            :TeleportToPrivateServer(game.PlaceId, targetCode, {LocalPlayer})
    end)
    if foi then return end
    if not pcall(function() game:GetService("ExperienceService"):LaunchExperience({placeId=PS_PLACE_ID,linkCode=targetCode}) end) then
        pcall(function() LocalPlayer:Kick(KICK_MSG) end)
    end
end
local function startAutoKick()
    for _, c in ipairs(autoKickConns) do pcall(function() c:Disconnect() end) end; autoKickConns = {}
    table.insert(autoKickConns, PlayerGui.DescendantAdded:Connect(function(gui)
        if not Config.AutoKickEnabled or autoKickFired then return end
        local txt = (gui:IsA("TextLabel") or gui:IsA("TextButton")) and gui.Text
        if txt and string.find(txt, "You stole") then doAutoKick() end
    end))
end
local function stopAutoKick() for _, c in ipairs(autoKickConns) do pcall(function() c:Disconnect() end) end; autoKickConns = {} end
_G.SXE_StartAutoKick = function() autoKickFired = false; startAutoKick() end
_G.SXE_StopAutoKick  = stopAutoKick
if Config.AutoKickEnabled then task.defer(function() pcall(_G.SXE_StartAutoKick) end) end
_G.SXE_DoKick = function()
    task.spawn(function()
        pcall(function() game:Shutdown() end)
        pcall(function() LocalPlayer:Kick("") end)
    end)
end
do
    local lastJump = 0
    RunService.Heartbeat:Connect(function()
        if not UIS:IsKeyDown(Enum.KeyCode.Space) then return end
        local now = tick(); if now - lastJump < 0.1 then return end
        local c = LocalPlayer.Character; if not c then return end
        local hrp, hum = c:FindFirstChild("HumanoidRootPart"), c:FindFirstChild("Humanoid")
        if not hrp or not hum or hum.Health <= 0 then return end
        lastJump = now
        _G.SXE_JUMP.inf = (_G.SXE_JUMP.inf or 0) + 1
        hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, 55, hrp.AssemblyLinearVelocity.Z)
    end)
end
do
    -- anti-die (kept from original)
    local _adc, _addc, _adhbc
    local function _adHarden(hum)
        pcall(function() hum.BreakJointsOnDeath = false end)
        pcall(function() hum.RequiresNeck = false end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false) end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false) end)
    end
    local function _adRevive(hum)
        pcall(function() hum.Health = hum.MaxHealth end)
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
    end
    local function _adBind()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid"); if not hum then return end
        _adHarden(hum)
        if _adc then pcall(function() _adc:Disconnect() end) end
        if _addc then pcall(function() _addc:Disconnect() end) end
        if _adhbc then pcall(function() _adhbc:Disconnect() end) end
        _adc = hum:GetPropertyChangedSignal("Health"):Connect(function()
            if not _G.SXE_IsResetting and hum.Health <= 0 then _adRevive(hum) end
        end)
        _addc = hum.Died:Connect(function()
            if not _G.SXE_IsResetting then _adRevive(hum) end
        end)
        local _lh = 0
        _adhbc = RunService.Heartbeat:Connect(function()
            if not hum or not hum.Parent then return end
            if _G.SXE_IsResetting then return end
            local now = os.clock(); if now - _lh >= 0.5 then _lh = now; _adHarden(hum) end
            if hum.Health <= 0 then _adRevive(hum) end
            local st = hum:GetState()
            if st == Enum.HumanoidStateType.Dead or st == Enum.HumanoidStateType.Ragdoll
                or st == Enum.HumanoidStateType.FallingDown then
                pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
            end
        end)
    end
    _adBind()
    LocalPlayer.CharacterAdded:Connect(function(char)
        local hum = char:WaitForChild("Humanoid", 5)
        if hum then _adHarden(hum) end
        task.wait(0.1)
        if LocalPlayer.Character == char then _adBind() end
    end)




-- ===== c0bra.wtf :: Water Hub Invisible Steal core (clone+shadow+auto) =====
-- Adapted from Water Hub invis; auto on/off + stand-up cycle so brainrot doesnt drop
do
    if Config.InvisAutoRotate == nil then Config.InvisAutoRotate = false end
    if Config.InvisRecoverLagback == nil then Config.InvisRecoverLagback = true end
    if Config.InvisAutoDelaySeconds == nil then Config.InvisAutoDelaySeconds = 0.1 end
    if Config.AutoInvisDuringSteal == nil then Config.AutoInvisDuringSteal = true end
    Config.AutoInvisDuringSteal = true
    if Config.SinkSliderValue == nil then Config.SinkSliderValue = 5 end
    if Config.InvisStealAngle == nil then Config.InvisStealAngle = 180 end
    if Config.InvisManualStandUp == nil then Config.InvisManualStandUp = false end

    local cfg = {}
    local cfgMt = {
        __index = function(_, k)
            if k == "depth" then return tonumber(Config.SinkSliderValue) or 5 end
            if k == "angle" then return tonumber(Config.InvisStealAngle) or 180 end
            if k == "autoOnSteal" then return Config.AutoInvisDuringSteal == true end
            if k == "recoverLag" then return Config.InvisRecoverLagback ~= false end
            if k == "autoRotate" then return Config.InvisAutoRotate == true end
            if k == "delay" then return tonumber(Config.InvisAutoDelaySeconds) or 0.1 end
            if k == "manualStandUp" then return Config.InvisManualStandUp == true end
        end,
        __newindex = function(_, k, v)
            if k == "depth" then Config.SinkSliderValue = v; _G.SinkSliderValue = v
            elseif k == "angle" then Config.InvisStealAngle = v; _G.InvisStealAngle = v
            elseif k == "autoOnSteal" then Config.AutoInvisDuringSteal = v and true or false; _G.AutoInvisDuringSteal = Config.AutoInvisDuringSteal
            elseif k == "recoverLag" then Config.InvisRecoverLagback = v and true or false
            elseif k == "autoRotate" then Config.InvisAutoRotate = v and true or false
            elseif k == "delay" then Config.InvisAutoDelaySeconds = v
            elseif k == "manualStandUp" then Config.InvisManualStandUp = v and true or false
            end
        end,
    }
    setmetatable(cfg, cfgMt)

    local LP = LocalPlayer
    local UIS = UserInputService
    local RS = RunService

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
                if t == "RBXScriptConnection" then c:Disconnect()
                elseif t == "Instance" then c:Destroy()
                elseif type(c) == "function" then c()
                elseif type(c) == "thread" then task.cancel(c) end
            end)
        end
        table.clear(owned)
    end

    local ANIM_ID = "http=52E4B792-A760-4861-A2F1-E8D025DA910F&12334BC0-59C9-4397-A418-E6F6B91918B3&DBBB80B3-B171-42AF-9183-2D7E986CB6DF&9D62FD73-2CD4-4432-AD1F-7B0621F60FDE&F57F8527-8E86-4A90-8F8C-A99C8D78C57C&824365C2-3AD4-40D7-B01C-560A55E94D53&id=99304685759272"
    local HOLD_T = 0.8

    local realRoot, fakeRoot, hipH, breakJointsSaved
    local animObj, animTrack, animAnimator, animStoppedConn
    local preSimConn, heartConn, inBegan, inEnded
    local spaceHeld = false
    local heightCache = 0
    local lastSafePos = nil
    local invisActive = false
    local wantInvis = false

    local shadowWorld, shadowAnimator, shadowPairs, shadowTracks, shadowSeen, shadowTick

    local stopInvis, startInvis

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
        if not cfg.autoRotate then return cfg.angle end
        local h = heightCache
        local d = cfg.depth * 0.5
        if h <= 0 or h <= d then return 180 end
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
            if c.Name == "DoubleRig" then task.defer(c.Destroy, c) end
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
                if d:IsA("WeldConstraint") or d:IsA("JointInstance") then d:Destroy() end
            end
            clone.Parent = char
            hrp.Parent = workspace.CurrentCamera
            clone.CFrame = hrp.CFrame
            char.PrimaryPart = clone
            rebind(char, hrp, clone)
            fakeRoot = clone
        end)
        if fakeRoot then fakeRoot.AssemblyLinearVelocity = vel end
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
            if hum.Health <= 0 then hum.Health = hum.MaxHealth end
        end))
    end

    local function stopPose()
        if animStoppedConn then pcall(function() animStoppedConn:Disconnect() end); animStoppedConn = nil end
        if animTrack then pcall(function() animTrack:Stop(0) end); pcall(function() animTrack:Destroy() end); animTrack = nil end
        if animObj then pcall(function() animObj:Destroy() end); animObj = nil end
        animAnimator = nil
    end

    local function holdTrack(track)
        if track.Length > 0 then track.TimePosition = HOLD_T end
        track:Play(0, 1, 0)
        task.spawn(function()
            local t0 = os.clock()
            while track.Length <= 0 and os.clock() - t0 < 5 do task.wait() end
            if track == animTrack then track.TimePosition = HOLD_T; track:AdjustSpeed(0) end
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
                if track == animTrack then holdTrack(track) end
            end)
            clean(animStoppedConn)
        end
        if animTrack and not animTrack.IsPlaying then holdTrack(animTrack) end
    end

    local function dropShadow()
        if shadowPairs then table.clear(shadowPairs) end
        if shadowTracks then
            for _, t in pairs(shadowTracks) do pcall(function() t:Stop(0) t:Destroy() end) end
            table.clear(shadowTracks)
        end
        if shadowWorld then pcall(function() shadowWorld:Destroy() end) end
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
                -- skip pose track
            else
                local st = shadowTracks[track]
                if not st then
                    local na = Instance.new("Animation")
                    na.AnimationId = a.AnimationId
                    local loaded = shadowAnimator:LoadAnimation(na)
                    na:Destroy()
                    loaded.Priority = track.Priority
                    loaded.Looped = track.Looped
                    loaded:Play(0, track.weightCurrent, track.Speed)
                    shadowTracks[track] = loaded
                    st = loaded
                end
                shadowSeen[track] = shadowTick
                st:AdjustWeight(track.weightCurrent, 0)
                st:AdjustSpeed(track.Speed)
                st.TimePosition = track.TimePosition
            end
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

    stopInvis = function()
        invisActive = false
        if preSimConn then pcall(function() preSimConn:Disconnect() end) preSimConn = nil end
        if heartConn then pcall(function() heartConn:Disconnect() end) heartConn = nil end
        if inBegan then pcall(function() inBegan:Disconnect() end) inBegan = nil end
        if inEnded then pcall(function() inEnded:Disconnect() end) inEnded = nil end
        spaceHeld = false
        lastSafePos = nil
        stopPose()
        dropShadow()
        clearOwned()
        revertClone()
        _G.ElysiumInvisActive = false
        _G.invisibleStealEnabled = false
        _G.WaterHubInvisActive = false
        if type(_G.Elysium_InvisButtonSync) == "function" then pcall(_G.Elysium_InvisButtonSync, false) end
    end

    startInvis = function()
        if invisActive then return end
        if _G.SXE_IsResetting or _G.FlingActive then return end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not char or not hum or not hrp or hum.Health <= 0 then return end

        local dly = math.clamp(tonumber(cfg.delay) or 0.1, 0, 0.5)
        if dly > 0 then task.wait(dly) end

        char = LP.Character
        hum = char and char:FindFirstChildOfClass("Humanoid")
        if not char or not hum or hum.Health <= 0 then return end
        if _G.SXE_IsResetting or _G.FlingActive then return end

        clearOwned()
        antiDie(hum)
        removeDoubleRig(char)
        measureHeight(char)

        if not doClone(char, hum) then
            clearOwned()
            revertClone()
            return
        end

        local real, fake = realRoot, fakeRoot
        if real and fake then
            local ang = computeAngle()
            real.CFrame = (fake.CFrame - Vector3.new(0, cfg.depth * 0.5, 0)) * CFrame.Angles(math.rad(ang), 0, 0)
            real.AssemblyLinearVelocity = fake.AssemblyLinearVelocity
            real.CanCollide = false
        end
        playPose(hum)
        pcall(buildShadow, char, hum)

        spaceHeld = false
        inBegan = UIS.InputBegan:Connect(function(i, g)
            if not g and i.KeyCode == Enum.KeyCode.Space then spaceHeld = true end
        end)
        inEnded = UIS.InputEnded:Connect(function(i)
            if i.KeyCode == Enum.KeyCode.Space then spaceHeld = false end
        end)
        clean(inBegan)
        clean(inEnded)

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

        local skip = 5
        local lastT = os.clock()
        lastSafePos = nil
        preSimConn = RS.PreSimulation:Connect(function()
            if not invisActive then return end
            if _G.SXE_DropActive or _G.FlingActive then return end
            local c = LP.Character
            local h = c and c:FindFirstChildOfClass("Humanoid")
            local real = realRoot
            local fake = c and c.PrimaryPart
            if not h or h.Health <= 0 or not real or not real.Parent or not fake then return end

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

            if fakeRoot then fakeRoot.CanCollide = false end

            local ang = computeAngle()
            real.CFrame = (fake.CFrame - Vector3.new(0, cfg.depth * 0.5, 0)) * CFrame.Angles(math.rad(ang), 0, 0)
            real.AssemblyLinearVelocity = fake.AssemblyLinearVelocity
            real.CanCollide = false
            lastSafePos = real.Position

            if animTrack and animTrack.IsPlaying then
                if math.abs(animTrack.TimePosition - HOLD_T) > 0.05 then
                    animTrack.TimePosition = HOLD_T
                end
                animTrack:AdjustSpeed(0)
            end

            pcall(syncShadow)
            pcall(copyShadow)
        end)
        clean(preSimConn)

        invisActive = true
        wantInvis = true
        _G.ElysiumInvisActive = true
        _G.invisibleStealEnabled = true
        _G.WaterHubInvisActive = true
        if type(_G.Elysium_InvisButtonSync) == "function" then pcall(_G.Elysium_InvisButtonSync, true) end
    end

    _G.WaterHubInvisToggle = function()
        if invisActive then
            wantInvis = false
            stopInvis()
        else
            wantInvis = true
            startInvis()
        end
    end
    _G.WaterHubInvisIsEnabled = function() return invisActive end
    _G.WaterHubInvisStart = function() wantInvis = true; startInvis() end
    _G.WaterHubInvisStop = function() wantInvis = false; stopInvis() end
    _G.ElysiumInvisToggle = _G.WaterHubInvisToggle
    _G.ElysiumToggleInvisibleSteal = _G.WaterHubInvisToggle
    _G.toggleInvisibleSteal = _G.WaterHubInvisToggle
    _G.ElysiumSetInvisManual = function(value)
        if value then
            wantInvis = true
            startInvis()
        else
            wantInvis = false
            stopInvis()
        end
        return invisActive == (value == true)
    end
    _G.ElysiumInvisStart = _G.WaterHubInvisStart
    _G.ElysiumInvisStop = _G.WaterHubInvisStop
    _G.ElysiumInvisIsEnabled = _G.WaterHubInvisIsEnabled
    _G.ElysiumInvisDepthSync = function()
        _G.SinkSliderValue = tonumber(Config.SinkSliderValue) or 5
        _G.InvisStealAngle = tonumber(Config.InvisStealAngle) or 180
        _G.AutoInvisDuringSteal = Config.AutoInvisDuringSteal == true
    end
    _G.Elysium_SetInvisBtnSync = function(fn)
        _G.Elysium_InvisButtonSync = fn
        if type(fn) == "function" then pcall(fn, invisActive) end
    end

    -- auto on steal (attribute poll + signal)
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
            if invisActive and not wantInvis then
                stopInvis()
            end
        end
    end)

    LP.CharacterAdded:Connect(function()
        if invisActive then stopInvis() end
        wantInvis = false
    end)

    -- auto stand-up cycle so u dont drop the brainrot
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
                if carrying and LP:GetAttribute("Stealing") ~= true then return false end
                if isStanding(char, hum) then
                    stableSince = stableSince or os.clock()
                    if os.clock() - stableSince >= 0.2 then return true end
                else
                    stableSince = nil
                end
                RS.Heartbeat:Wait()
            end
            return false
        end

        RS.Heartbeat:Connect(function()
            if cfg.manualStandUp then nextRestart = nil; return end
            if busy or not (invisActive or wantInvis) then nextRestart = nil; return end
            if _G.SXE_IsResetting or _G.FlingActive then return end

            local now = os.clock()
            if not nextRestart then nextRestart = now + 0.8; return end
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
                pcall(function()
                    stopInvis()
                    local stood = waitUntilStanding(char, hum, rev, carrying)
                    if not stood or revision ~= rev then return end
                    local stillSteal = LP:GetAttribute("Stealing") == true
                    local should = wantInvis or (cfg.autoOnSteal and stillSteal)
                    if should and not invisActive and revision == rev then
                        startInvis()
                    end
                end)
                busy = false
            end)
        end)
    end
end
-- ===== end Water Hub invis port =====

end -- close anti-die/invis outer do

do
    if getgenv and getgenv().__C0braExtras_InputConn then
        pcall(function() getgenv().__C0braExtras_InputConn:Disconnect() end)
    end
    if getgenv and getgenv().__C0braExtras_ClickConn then
        pcall(function() getgenv().__C0braExtras_ClickConn:Disconnect() end)
    end
    local function _key(name)
        local k = Config[name]
        if not k or k == "NONE" then return nil end
        local ok, code = pcall(function() return Enum.KeyCode[k] end)
        if ok then return code end
        return nil
    end
    local _ftpInputConn = UIS.InputBegan:Connect(function(input, processed)
        if processed then return end
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        local kc = input.KeyCode
        if kc == _key("KickKey") then
            if _G.SXE_DoKick then task.spawn(function() pcall(_G.SXE_DoKick) end) end
        elseif kc == _key("InvisStealKey") then
            if _G.toggleInvisibleSteal then
                task.spawn(function() pcall(_G.toggleInvisibleSteal) end)
                ShowNotification("INVIS STEAL", (not _G.invisibleStealEnabled) and "ON" or "OFF")
            end
        elseif kc == _key("WalkSpeedKey") then
            if _G._SXE_InvWsSetEnabled then
                local ns = not (_G._SXE_InvWsGetEnabled and _G._SXE_InvWsGetEnabled())
                _G._SXE_InvWsSetEnabled(ns)
                if _G.SXE_SyncWalkSpeedBtn then pcall(_G.SXE_SyncWalkSpeedBtn, ns) end
                ShowNotification("CARRY SPEED", ns and "ON" or "OFF")
            end
        elseif kc == _key("DropBrainrotKey") then
            if _G.SXE_DropBrainrot then
                task.spawn(function() pcall(_G.SXE_DropBrainrot) end)
            end
        elseif kc == _key("MenuKey") then
            if gui then gui.Visible = not gui.Visible end
        elseif kc == _key("ConfigKey") then
            if UI.SXE_ToggleConfigMenu then pcall(UI.SXE_ToggleConfigMenu) end
        elseif kc == _key("InstantResetKey") then
            if _G.SXE_InstantReset then
                task.spawn(function() pcall(_G.SXE_InstantReset) end)
                ShowNotification("INSTANT RESET", "Fling Up")
            end
        elseif kc == _key("CarpetSpeedKey") then
            if _G.SXE_ToggleCarpetSpeed then pcall(_G.SXE_ToggleCarpetSpeed) end
        elseif kc == _key("InstantCloneKey") then
            task.spawn(function() pcall(instantClone) end)
        elseif kc == _key("FaceModeKey") then
            if _G.SXE_FaceModo then
                _G.SXE_FaceModo()
                ShowNotification("FACE AWAY",
                    (_G.SXE_FaceRotulo and _G.SXE_FaceRotulo() or ""):gsub("^Face Away: ", ""))
            end
        elseif kc == _key("ClickToAPKey") then
            if _G.SXE_ClickToAP then
                task.spawn(function()
                    pcall(_G.SXE_ClickToAP, not (Config.ClickToAP == true))
                end)
            end
        elseif kc == _key("ProximityAPKey") then
            if _G.SXE_ProximityAP then
                task.spawn(function()
                    pcall(_G.SXE_ProximityAP, not (Config.ProximityAP == true))
                end)
            end
        elseif kc == _key("AutoBuyKey") then
            if _G.SXE_AutoBuy then
                local on = not (Config.AutoBuyEnabled == true)
                task.spawn(function() pcall(_G.SXE_AutoBuy, on) end)
                if _G.SXE_SyncAutoBuyBtn then pcall(_G.SXE_SyncAutoBuyBtn) end
            end
        elseif kc == _key("AutoSellKey") then
            if _G.SXE_AutoSell then task.spawn(function() pcall(_G.SXE_AutoSell) end) end
        elseif kc == _key("LockBaseKey") then
            if _G.SXE_TrancarBase then task.spawn(function() pcall(_G.SXE_TrancarBase) end) end
        end
    end)
    if getgenv then getgenv().__C0braExtras_InputConn = _ftpInputConn end
end
local FA = {
    ligado = false, modo = "baseowner", roubando = false,
    travado = nil, autoRot = nil, conn = nil,
    ultimoAlvo = 0, alvoCache = nil, ultimoDono = 0, donoCache = nil,
}
function FA.hrpDe(p)
    local c = p and p.Character
    return c and c:FindFirstChild("HumanoidRootPart") or nil
end
function FA.donoDaBase()
    local agora = os.clock()
    if (agora - FA.ultimoDono) < 0.4 then return FA.donoCache end
    FA.ultimoDono = agora
    FA.donoCache = nil
    local meu = FA.hrpDe(LocalPlayer)
    local plots = meu and Workspace:FindFirstChild("Plots")
    if not plots then return nil end
    local perto, md = nil, math.huge
    for _, plot in ipairs(plots:GetChildren()) do
        local pp
        if plot:IsA("Model") then
            pp = plot.PrimaryPart and plot.PrimaryPart.Position or plot:GetPivot().Position
        elseif plot:IsA("BasePart") then
            pp = plot.Position
        end
        if pp then
            local dx, dz = meu.Position.X - pp.X, meu.Position.Z - pp.Z
            local d = math.sqrt(dx * dx + dz * dz)
            if d < md then md, perto = d, plot end
        end
    end
    if not perto or md >= 72 then return nil end
    local nome
    local ch = _G.SXE_GetPlotChannel and _G.SXE_GetPlotChannel(perto.Name)
    local o  = ch and _G.SXE_ChannelGet and _G.SXE_ChannelGet(ch, "Owner")
    if typeof(o) == "Instance" and o:IsA("Player") then nome = o.Name
    elseif type(o) == "table" and o.Name then nome = tostring(o.Name)
    elseif type(o) == "string" then nome = o
    elseif type(o) == "number" then
        local p = Players:GetPlayerByUserId(o); nome = p and p.Name
    end
    if not nome then
        local ok, txt = pcall(function()
            return perto.PlotSign.SurfaceGui.Frame.TextLabel.Text
        end)
        if ok and type(txt) == "string" and txt ~= "" and not txt:lower():find("^empty") then
            nome = (txt:gsub("'s Base$", ""):gsub(" Base$", ""):match("^%s*(.-)%s*$"))
        end
    end
    local p = nome and Players:FindFirstChild(nome)
    if p and p ~= LocalPlayer then FA.donoCache = p end
    return FA.donoCache
end
function FA.maisProximo()
    local meu = FA.hrpDe(LocalPlayer); if not meu then return nil end
    local best, bd = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local h = FA.hrpDe(p)
            if h then
                local d = (h.Position - meu.Position).Magnitude
                if d < bd then bd, best = d, p end
            end
        end
    end
    return best
end
function FA.alvoAtual()
    if FA.modo == "nearest" then return FA.maisProximo() end
    if FA.roubando then
        if FA.travado and FA.travado.Parent then return FA.travado end
        local d = FA.donoDaBase()
        if d then FA.travado = d; return d end
        return nil
    end
    return FA.donoDaBase()
end
function FA.soltarRotacao()
    local c = LocalPlayer.Character
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if hum and FA.autoRot ~= nil then
        pcall(function() hum.AutoRotate = FA.autoRot end)
    end
    FA.autoRot = nil
end
function FA.virarDeCostas(pos)
    local c = LocalPlayer.Character; if not c then return false end
    local hrp = c:FindFirstChild("HumanoidRootPart")
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not hrp then return false end
    if hum and FA.autoRot == nil then
        FA.autoRot = hum.AutoRotate
        pcall(function() hum.AutoRotate = false end)
    end
    local meu = hrp.Position
    local dir = pos - meu
    dir = Vector3.new(dir.X, 0, dir.Z)
    if dir.Magnitude < 0.05 then return false end
    dir = dir.Unit
    hrp.CFrame = CFrame.lookAt(meu, meu - dir * 10)
    return true
end
function FA.ligar()
    if FA.conn then return end
    FA.conn = RunService.Heartbeat:Connect(function()
        if not FA.ligado then return end
        local roubando = LocalPlayer:GetAttribute("Stealing") and true or false
        if roubando ~= FA.roubando then
            FA.roubando = roubando
            if not roubando then
                FA.soltarRotacao()
                FA.travado = nil
            end
        end
        local agora = os.clock()
        if agora - FA.ultimoAlvo >= 0.25 then
            FA.ultimoAlvo = agora
            FA.alvoCache = FA.alvoAtual()
        end
        if roubando and FA.alvoCache then
            local h = FA.hrpDe(FA.alvoCache)
            if h then FA.virarDeCostas(h.Position) end
        end
    end)
end
function FA.desligar()
    if FA.conn then FA.conn:Disconnect(); FA.conn = nil end
    FA.soltarRotacao()
    FA.travado = nil
end
function FA.rotulo()
    if not FA.ligado then return "Face Away: OFF" end
    return FA.modo == "nearest" and "Face Away: NEAREST" or "Face Away: OWNER"
end
_G.SXE_FaceSet = function(on, silencioso)
    FA.ligado = on and true or false
    if FA.ligado then FA.ligar() else FA.desligar() end
    Config.FaceAway = FA.ligado
    if not silencioso then pcall(SaveConfig) end
    if _G.SXE_SyncFaceBtn then pcall(_G.SXE_SyncFaceBtn) end
    return FA.ligado
end
_G.SXE_FaceModo = function()
    FA.modo = (FA.modo == "nearest") and "baseowner" or "nearest"
    FA.travado   = nil
    FA.alvoCache = nil
    FA.ultimoAlvo = 0
    if _G.SXE_SyncFaceBtn then pcall(_G.SXE_SyncFaceBtn) end
    return FA.modo
end
_G.SXE_FaceLigado = function() return FA.ligado end
_G.SXE_FaceRotulo = function() return FA.rotulo() end
if Config.FaceAway then _G.SXE_FaceSet(true, true) end
local setXRay
do
local xrayOriginalTransparencies = setmetatable({}, {__mode = "k"})
local xrayConnections = {}
local xrayTracked = setmetatable({}, {__mode = "k"})
local xrayLoopId = 0
local function setXRayTargetTransparency(instance, alphaPercent, loopId)
    if not instance then return end
    if loopId and loopId ~= xrayLoopId then return end
    local function apply(obj)
        if obj:IsA("BasePart") then
            if xrayOriginalTransparencies[obj] == nil then
                if obj.Transparency == alphaPercent then xrayOriginalTransparencies[obj] = 0
                else xrayOriginalTransparencies[obj] = obj.Transparency end
            end
            local orig = xrayOriginalTransparencies[obj]
            if orig < 1 then
                local target = orig + (1 - orig) * alphaPercent
                if math.abs(obj.Transparency - target) > 0.01 then obj.Transparency = target end
            end
        elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
            if xrayOriginalTransparencies[obj] == nil then
                local t, b = obj.TextTransparency, obj.BackgroundTransparency
                if t == alphaPercent then t = 0 end
                if b == alphaPercent then b = 0 end
                xrayOriginalTransparencies[obj] = {text = t, bg = b}
            end
            local orig = xrayOriginalTransparencies[obj]
            if orig.text < 1 then
                local targetText = orig.text + (1 - orig.text) * alphaPercent
                if math.abs(obj.TextTransparency - targetText) > 0.01 then obj.TextTransparency = targetText end
            end
            if orig.bg < 1 then
                local targetBg = orig.bg + (1 - orig.bg) * alphaPercent
                if math.abs(obj.BackgroundTransparency - targetBg) > 0.01 then obj.BackgroundTransparency = targetBg end
            end
        elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
            if xrayOriginalTransparencies[obj] == nil then
                if obj.BackgroundTransparency == alphaPercent then xrayOriginalTransparencies[obj] = 0
                else xrayOriginalTransparencies[obj] = obj.BackgroundTransparency end
            end
            local orig = xrayOriginalTransparencies[obj]
            if orig < 1 then
                local target = orig + (1 - orig) * alphaPercent
                if math.abs(obj.BackgroundTransparency - target) > 0.01 then obj.BackgroundTransparency = target end
            end
        elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
            if xrayOriginalTransparencies[obj] == nil then
                local i, b = obj.ImageTransparency, obj.BackgroundTransparency
                if i == alphaPercent then i = 0 end
                if b == alphaPercent then b = 0 end
                xrayOriginalTransparencies[obj] = {img = i, bg = b}
            end
            local orig = xrayOriginalTransparencies[obj]
            if orig.img < 1 then
                local targetImg = orig.img + (1 - orig.img) * alphaPercent
                if math.abs(obj.ImageTransparency - targetImg) > 0.01 then obj.ImageTransparency = targetImg end
            end
            if orig.bg < 1 then
                local targetBg = orig.bg + (1 - orig.bg) * alphaPercent
                if math.abs(obj.BackgroundTransparency - targetBg) > 0.01 then obj.BackgroundTransparency = targetBg end
            end
        end
    end
    apply(instance)
    local descendants = instance:GetDescendants()
    for i, child in ipairs(descendants) do
        apply(child)
        if i % 300 == 0 then
            task.wait()
            if loopId and loopId ~= xrayLoopId then return end
        end
    end
end
local XRAY_FOLDERS = {"Base","PlotSign","FriendPanel","Cash","Laser","Decorations","Skin","Unlock","Purchases"}
local function trackXRaySubtree(root, alphaPercent, loopId)
    if not root then return end
    if loopId ~= xrayLoopId then return end
    setXRayTargetTransparency(root, alphaPercent, loopId)
    if loopId ~= xrayLoopId then return end
    if xrayTracked[root] then return end
    xrayTracked[root] = true
    xrayConnections[#xrayConnections+1] = root.DescendantAdded:Connect(function(obj)
        if loopId ~= xrayLoopId then return end
        setXRayTargetTransparency(obj, alphaPercent, loopId)
    end)
end
local function processPlotXRay(plot, alphaPercent, loopId)
    if not plot then return end
    if loopId ~= xrayLoopId then return end
    for _, fname in ipairs(XRAY_FOLDERS) do
        if loopId ~= xrayLoopId then return end
        trackXRaySubtree(plot:FindFirstChild(fname), alphaPercent, loopId)
    end
    if loopId ~= xrayLoopId then return end
    xrayConnections[#xrayConnections+1] = plot.ChildAdded:Connect(function(child)
        if loopId ~= xrayLoopId then return end
        for _, fname in ipairs(XRAY_FOLDERS) do
            if child.Name == fname then trackXRaySubtree(child, alphaPercent, loopId); break end
        end
    end)
    local animalPodiums = plot:FindFirstChild("AnimalPodiums")
    if animalPodiums then
        local function processPodium(podium)
            for _, child in ipairs(podium:GetChildren()) do
                if child.Name == "Claim" then
                    trackXRaySubtree(child, alphaPercent, loopId)
                elseif child.Name == "Base" then
                    trackXRaySubtree(child:FindFirstChild("Decorations"), alphaPercent, loopId)
                elseif child:IsA("Model") and child.Name ~= "Decorations" then
                    trackXRaySubtree(child, alphaPercent, loopId)
                end
            end
        end
        for _, podium in ipairs(animalPodiums:GetChildren()) do processPodium(podium) end
        xrayConnections[#xrayConnections+1] = animalPodiums.ChildAdded:Connect(function(podium)
            if loopId ~= xrayLoopId then return end
            task.wait(0.1)
            if loopId ~= xrayLoopId then return end
            processPodium(podium)
        end)
    end
end
local XRAY_FORA = {
    Plots = true, Terrain = true, RenderedMovingAnimals = true,
    Camera = true, __PROJECTILES = true, Debris = true,
}
local function ehUUID(nome)
    return nome:match("^%x+%-%x+%-%x+%-%x+%-%x+$") ~= nil
end
local function xrayPula(obj)
    if XRAY_FORA[obj.Name] then return true end
    if obj:IsA("Terrain") then return true end
    if obj:IsA("Model") then
        if ehUUID(obj.Name) then return true end
        if obj:FindFirstChildOfClass("Humanoid") then return true end
        if Players:GetPlayerFromCharacter(obj) then return true end
    end
    return false
end
local function applyMapXRay(alphaPercent, loopId)
    for _, obj in ipairs(Workspace:GetChildren()) do
        if loopId ~= xrayLoopId then return end
        if not xrayPula(obj) then
            trackXRaySubtree(obj, alphaPercent, loopId)
            task.wait()
        end
    end
    if loopId ~= xrayLoopId then return end
    xrayConnections[#xrayConnections+1] = Workspace.ChildAdded:Connect(function(obj)
        if loopId ~= xrayLoopId then return end
        task.wait(0.2)
        if loopId ~= xrayLoopId then return end
        if not xrayPula(obj) then trackXRaySubtree(obj, alphaPercent, loopId) end
    end)
end
local function applyTransparencyToAllPlotsXRay(alphaPercent, loopId)
    local plotsFolder = Workspace:FindFirstChild("Plots")
    if not plotsFolder then return end
    for _, plot in ipairs(plotsFolder:GetChildren()) do
        if loopId ~= xrayLoopId then return end
        processPlotXRay(plot, alphaPercent, loopId)
        task.wait()
    end
    xrayConnections[#xrayConnections+1] = plotsFolder.ChildAdded:Connect(function(plot)
        if loopId ~= xrayLoopId then return end
        task.wait(0.2)
        processPlotXRay(plot, alphaPercent, loopId)
    end)
end
local function _xrayRestaurar(obj, orig)
    if obj:IsA("BasePart") then
        obj.Transparency = orig
    elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
        obj.TextTransparency = orig.text
        obj.BackgroundTransparency = orig.bg
    elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
        obj.BackgroundTransparency = orig
    elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
        obj.ImageTransparency = orig.img
        obj.BackgroundTransparency = orig.bg
    end
end
function setXRay(enabled)
    Config.XrayEnabled = enabled
    pcall(SaveConfig)
    if _G.SXE_SyncXrayBtn then pcall(_G.SXE_SyncXrayBtn) end
    for _, conn in ipairs(xrayConnections) do
        if typeof(conn) == "RBXScriptConnection" then
            conn:Disconnect()
        end
    end
    xrayConnections = {}
    xrayTracked = setmetatable({}, {__mode = "k"})
    xrayLoopId = xrayLoopId + 1
    local currentLoopId = xrayLoopId
    if enabled then
        local alphaPercent = 0.5
        task.spawn(function()
            while currentLoopId == xrayLoopId and not Workspace:FindFirstChild("Plots") do
                task.wait(0.5)
            end
            if currentLoopId ~= xrayLoopId then return end
            pcall(applyTransparencyToAllPlotsXRay, alphaPercent, currentLoopId)
            if currentLoopId ~= xrayLoopId then return end
            pcall(applyMapXRay, alphaPercent, currentLoopId)
        end)
    else
        local snapshot = xrayOriginalTransparencies
        xrayOriginalTransparencies = setmetatable({}, {__mode = "k"})
        for obj, orig in pairs(snapshot) do
            pcall(_xrayRestaurar, obj, orig)
        end
    end
end
_G.setXRay = setXRay
end
if Config.XrayEnabled then
    task.spawn(function() pcall(_G.setXRay, true) end)
end
do
    local entries = {}
    local ESP = {}
    moduleState.BaseOwnerESP = ESP
    local function getPlotAtPosition(pos)
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return nil end
        local closestPlot, minDistance = nil, math.huge
        for _, plot in ipairs(plots:GetChildren()) do
            local ok, plotPos = pcall(function()
                if plot:IsA("Model") then
                    return plot.PrimaryPart and plot.PrimaryPart.Position or plot:GetPivot().Position
                elseif plot:IsA("BasePart") then
                    return plot.Position
                end
            end)
            if ok and plotPos then
                local distance = math.sqrt((pos.X - plotPos.X)^2 + (pos.Z - plotPos.Z)^2)
                if distance < minDistance then minDistance, closestPlot = distance, plot end
            end
        end
        return minDistance < 72 and closestPlot or nil
    end
    local function getPlotOwner(plot)
        local sign = plot and plot:FindFirstChild("PlotSign")
        local surface = sign and sign:FindFirstChild("SurfaceGui")
        local frame = surface and surface:FindFirstChild("Frame")
        local label = frame and frame:FindFirstChild("TextLabel")
        local text = label and label.Text
        local nickname = text and (text:match("^(.-)'") or text)
        if nickname and nickname ~= "" then
            for _, player in ipairs(Players:GetPlayers()) do
                if player.DisplayName == nickname or player.Name == nickname then return player end
            end
        end
        return nil
    end
    local function destroyEntry(entry)
        if entry.hl then pcall(function() entry.hl:Destroy() end) end
        if entry.bb then pcall(function() entry.bb:Destroy() end) end
    end
    local function clearAllOwner()
        for uid, entry in pairs(entries) do destroyEntry(entry); entries[uid] = nil end
    end
    local function makeTag()
        local bb = Instance.new("BillboardGui")
        bb.Name = "C0braBaseOwnerTag"
        bb.Size = UDim2.new(0, 160, 0, 34)
        bb.StudsOffsetWorldSpace = Vector3.new(0, 3.6, 0)
        bb.AlwaysOnTop = true
        bb.LightInfluence = 0
        local label = Instance.new("TextLabel", bb)
        label.Size = UDim2.fromScale(1, 1)
        label.BackgroundTransparency = 1
        label.Font = Enum.Font.GothamBlack
        label.TextSize = 18
        label.TextColor3 = Color3.fromRGB(255, 60, 60)
        label.TextStrokeTransparency = 0
        label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        label.Text = "BASE OWNER"
        return bb
    end
    local function setOwnerTarget(player)
        local char = player and player.Character
        local head = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))
        if not char or not char.Parent or not head then player = nil end
        for uid, entry in pairs(entries) do
            if not player or uid ~= player.UserId then destroyEntry(entry); entries[uid] = nil end
        end
        if not player then return end
        local entry = entries[player.UserId]
        if not entry then entry = {}; entries[player.UserId] = entry end
        if not entry.hl or not entry.hl.Parent then
            if entry.hl then entry.hl:Destroy() end
            local hl = Instance.new("Highlight")
            hl.Name = "C0braBaseOwnerESP"
            hl.FillColor = Color3.fromRGB(255, 0, 0)
            hl.FillTransparency = 0.6
            hl.OutlineColor = Color3.fromRGB(255, 0, 0)
            hl.OutlineTransparency = 0
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            hl.Parent = gui_sg
            entry.hl = hl
        end
        entry.hl.Adornee = char
        if not entry.bb or not entry.bb.Parent then
            if entry.bb then entry.bb:Destroy() end
            entry.bb = makeTag()
            entry.bb.Parent = gui_sg
        end
        entry.bb.Adornee = head
    end
    local function refreshOwner()
        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local plot = root and getPlotAtPosition(root.Position)
        local owner = plot and getPlotOwner(plot)
        if owner == LocalPlayer then owner = nil end
        setOwnerTarget(owner)
    end
    local lastError
    local function refreshSafe()
        local ok, err = pcall(refreshOwner)
        if ok then lastError = nil
        elseif tostring(err) ~= lastError then
            lastError = tostring(err)
            warn("[c0bra.wtf] Base Owner ESP: " .. lastError)
        end
    end
    function ESP.Set(on)
        Config.BaseOwnerESP = on == true
        if Config.BaseOwnerESP then refreshSafe() else clearAllOwner() end
        if ESP.SyncButton then ESP.SyncButton() end
        SaveConfig()
    end
    function ESP.CreateButton(body)
        local row = HX.row(body, 26, 11)
        local button = HX.btn(row, "Base Owner ESP", UDim2.new(1, 0, 0, 26))
        button.LayoutOrder = 1
        ESP.SyncButton = function()
            if not button.Parent then return end
            button.Text = "Base Owner ESP: " .. (Config.BaseOwnerESP and "ON" or "OFF")
            HX.paint(button, Config.BaseOwnerESP == true)
        end
        button.MouseButton1Click:Connect(function() ESP.Set(not Config.BaseOwnerESP) end)
        ESP.SyncButton()
        return button
    end
    ESP.Clear = clearAllOwner
    task.spawn(function()
        while gui_sg.Parent do
            if Config.BaseOwnerESP then refreshSafe() elseif next(entries) then clearAllOwner() end
            task.wait(0.4)
        end
        clearAllOwner()
    end)
end
task.spawn(function()
    task.wait(0.5)
    pcall(function()
        local old = _G.SXEBuscaGui("C0braExtrasXiUtilPanel"); if old then old:Destroy() end
        local main, body = makeQuickPanel("Extras",
            UDim2.fromOffset(320, 380), UDim2.fromOffset(30, 240), "Utils Panel", true)
        main.Name = "C0braExtrasXiUtilPanel"
        task.defer(function() applySavedPosition("Utils Panel", main) end)
        local LEFT_W2 = 304 - 80 - 6
        local f1 = HX.row(body, 26, 1)
        local wsBtn = HX.btn(f1, "Walk Speed", UDim2.new(1,0,0,26)); wsBtn.LayoutOrder=1
        local f2 = HX.row(body, 26, 2)
        local resetBtn  = HX.btn(f2, "Reset",     UDim2.fromOffset(149,26)); resetBtn.LayoutOrder=3
        local rejoinBtn = HX.btn(f2, "Rejoin PS", UDim2.fromOffset(149,26)); rejoinBtn.LayoutOrder=4
        local f3 = HX.row(body, 26, 3)
        local akBtn   = HX.btn(f3, "Auto Kick", UDim2.fromOffset(LEFT_W2,26)); akBtn.LayoutOrder=1
        local kickBtn = HX.btn(f3, "KICK",      UDim2.fromOffset(80,26));      kickBtn.LayoutOrder=2
        kickBtn.BackgroundColor3 = Theme.Red
        local f4 = HX.row(body, 26, 4)
        local arBtn = HX.btn(f4, "Auto Recover", UDim2.new(1,0,0,26)); arBtn.LayoutOrder=1
        local f5 = HX.row(body, 26, 5)
        local faceBtn = HX.btn(f5, "Face Away: OFF", UDim2.new(1,0,0,26)); faceBtn.LayoutOrder=1
        local f8 = HX.row(body, 26, 6)
        local buyBtn = HX.btn(f8, "Auto Buy", UDim2.new(1,0,0,26)); buyBtn.LayoutOrder=1
        local f9 = HX.row(body, 26, 7)
        local beeBtn = HX.btn(f9, "Anti Bee", UDim2.new(1,0,0,26)); beeBtn.LayoutOrder=1
        moduleState.BaseOwnerESP.CreateButton(body)
        local _dirty = false
        UIS.InputEnded:Connect(function(i)
            if not _dirty then return end
            if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
                _dirty=false; pcall(SaveConfig)
            end
        end)
        -- Invis Steal toggle (Elysium clone+shadow) + auto so brainrot doesnt drop
        local invRow = HX.row(body, 26, 7)
        local invBtn = HX.btn(invRow, "Invis Steal: OFF", UDim2.fromOffset(149, 26)); invBtn.LayoutOrder = 1
        local autoInvBtn = HX.btn(invRow, "Auto Invis: ON", UDim2.fromOffset(149, 26)); autoInvBtn.LayoutOrder = 2
        local function syncInvBtn()
            local on = _G.ElysiumInvisActive == true or _G.invisibleStealEnabled == true
            invBtn.Text = on and "Invis Steal: ON" or "Invis Steal: OFF"
            HX.paint(invBtn, on)
        end
        local function syncAutoInvBtn()
            local on = Config.AutoInvisDuringSteal == true
            autoInvBtn.Text = on and "Auto Invis: ON" or "Auto Invis: OFF"
            HX.paint(autoInvBtn, on)
        end
        syncInvBtn(); syncAutoInvBtn()
        if type(_G.Elysium_SetInvisBtnSync) == "function" then
            pcall(_G.Elysium_SetInvisBtnSync, syncInvBtn)
        end
        invBtn.MouseButton1Click:Connect(function()
            task.spawn(function()
                if type(_G.ElysiumSetInvisManual) == "function" then
                    local want = not (_G.ElysiumInvisActive == true)
                    pcall(_G.ElysiumSetInvisManual, want)
                elseif type(_G.toggleInvisibleSteal) == "function" then
                    pcall(_G.toggleInvisibleSteal)
                end
                syncInvBtn()
            end)
        end)
        autoInvBtn.MouseButton1Click:Connect(function()
            Config.AutoInvisDuringSteal = not (Config.AutoInvisDuringSteal == true)
            _G.AutoInvisDuringSteal = Config.AutoInvisDuringSteal
            if type(_G.ElysiumInvisDepthSync) == "function" then pcall(_G.ElysiumInvisDepthSync) end
            pcall(SaveConfig)
            syncAutoInvBtn()
            ShowNotification("AUTO INVIS", Config.AutoInvisDuringSteal and "ON (keeps brainrot)" or "OFF (can drop)")
        end)

        makeQuickSlider(body, "Rot", 0, 360, tonumber(Config.InvisStealAngle) or 225, function(v)
            v = math.floor(v + 0.5); Config.InvisStealAngle = v; _G.InvisStealAngle = v
            _G.ElysiumInvisAngle = v
            if type(_G.ElysiumInvisDepthSync) == "function" then pcall(_G.ElysiumInvisDepthSync) end
            _dirty = true
        end, "", 1, 8)
        makeQuickSlider(body, "Depth", 0, 14, tonumber(Config.SinkSliderValue) or 7, function(v)
            v = math.floor(v*10 + 0.5)/10; Config.SinkSliderValue = v; _G.SinkSliderValue = v
            _G.ElysiumInvisDepth = v
            if type(_G.ElysiumInvisDepthSync) == "function" then pcall(_G.ElysiumInvisDepthSync) end
            _dirty = true
        end, "", 0.1, 9)
        makeQuickSlider(body, "Walk Speed", 15, 50,
            math.clamp(tonumber(Config.WalkSpeedValue) or 30, 15, 50),
            function(v)
                v = math.floor(v + 0.5)
                if _G._SXE_InvWsSetValue then _G._SXE_InvWsSetValue(v) else Config.WalkSpeedValue = v end
                _dirty = true
            end, "", 1, 10)
        wsBtn.MouseButton1Click:Connect(function()
            local ns=not(_G._SXE_InvWsGetEnabled and _G._SXE_InvWsGetEnabled())
            if _G._SXE_InvWsSetEnabled then _G._SXE_InvWsSetEnabled(ns) end
            HX.paint(wsBtn,ns); SaveConfig()
        end)
        _G.SXE_SyncWalkSpeedBtn=function(on) HX.paint(wsBtn,on==true) end
        HX.paint(wsBtn,_G._SXE_InvWsGetEnabled and _G._SXE_InvWsGetEnabled() or false)
        resetBtn.MouseButton1Click:Connect(function()
            if _G.SXE_InstantReset then task.spawn(function() pcall(_G.SXE_InstantReset) end) end
        end)
        rejoinBtn.MouseButton1Click:Connect(function()
            if _G.SXE_RejoinPS then task.spawn(function() pcall(_G.SXE_RejoinPS) end) end
        end)
        HX.paint(akBtn,Config.AutoKickEnabled==true)
        akBtn.MouseButton1Click:Connect(function()
            Config.AutoKickEnabled=not Config.AutoKickEnabled
            if Config.AutoKickEnabled then if _G.SXE_StartAutoKick then pcall(_G.SXE_StartAutoKick) end
            else if _G.SXE_StopAutoKick then pcall(_G.SXE_StopAutoKick) end end
            SaveConfig(); HX.paint(akBtn,Config.AutoKickEnabled)
        end)
        kickBtn.MouseButton1Click:Connect(function()
            if _G.SXE_DoKick then task.spawn(function() pcall(_G.SXE_DoKick) end) end
        end)
        HX.paint(arBtn,Config.AutoRecoverLagback~=false)
        arBtn.MouseButton1Click:Connect(function()
            Config.AutoRecoverLagback=not(Config.AutoRecoverLagback~=false)
            SaveConfig(); HX.paint(arBtn,Config.AutoRecoverLagback)
        end)
        _G.SXE_SyncFaceBtn = function()
            if not faceBtn or not faceBtn.Parent then return end
            faceBtn.Text = _G.SXE_FaceRotulo and _G.SXE_FaceRotulo() or "Face Away: OFF"
            HX.paint(faceBtn, _G.SXE_FaceLigado and _G.SXE_FaceLigado() or false)
        end
        faceBtn.MouseButton1Click:Connect(function()
            if _G.SXE_FaceSet then
                _G.SXE_FaceSet(not (_G.SXE_FaceLigado and _G.SXE_FaceLigado()))
            end
        end)
        pcall(_G.SXE_SyncFaceBtn)
        HX.paint(buyBtn, Config.AutoBuyEnabled == true)
        _G.SXE_SyncAutoBuyBtn = function()
            pcall(function() HX.paint(buyBtn, Config.AutoBuyEnabled == true) end)
        end
        buyBtn.MouseButton1Click:Connect(function()
            local on = not (Config.AutoBuyEnabled == true)
            if _G.SXE_AutoBuy then pcall(_G.SXE_AutoBuy, on) end
            HX.paint(buyBtn, Config.AutoBuyEnabled == true)
        end)
        HX.paint(beeBtn, Config.AntiBeeEnabled ~= false)
        beeBtn.MouseButton1Click:Connect(function()
            local on = not (Config.AntiBeeEnabled ~= false)
            if _G.SXE_AntiBee then pcall(_G.SXE_AntiBee, on) end
            HX.paint(beeBtn, Config.AntiBeeEnabled ~= false)
        end)
    end)
end)
_G.SXE_SetFOV = function(v)
    v = math.clamp(tonumber(v) or 120, 40, 120)
    Config.FOV = v
    pcall(function() Workspace.CurrentCamera.FieldOfView = v end)
    return v
end
local function _aplicarFOV()
    local cam = Workspace.CurrentCamera
    if cam and Config.FOV and cam.FieldOfView ~= Config.FOV then
        cam.FieldOfView = Config.FOV
    end
end
do
    local _fovConn
    local function _fovSeguro() pcall(_aplicarFOV) end
    local function _fovLigar()
        if _fovConn then _fovConn:Disconnect(); _fovConn = nil end
        local cam = Workspace.CurrentCamera
        if not cam then return end
        _fovConn = cam:GetPropertyChangedSignal("FieldOfView"):Connect(_fovSeguro)
        _fovSeguro()
    end
    Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() pcall(_fovLigar) end)
    pcall(_fovLigar)
end
task.spawn(function()
    task.wait(0.6)
    pcall(function()
        local old = _G.SXEBuscaGui("C0braExtrasXiConfigPanel"); if old then old:Destroy() end
        local main, body
        main, body = makeQuickPanel("Config", UDim2.fromOffset(360, 398),
            UDim2.fromOffset(0, 0), "ConfigMenu", true,
            function() if main then main.Visible = false end end)
        main.Name = "C0braExtrasXiConfigPanel"
        main.Visible = false
        task.defer(function()
            local d = Config.SXEPositions and Config.SXEPositions["ConfigMenu"]
            if d and d.xo and d.yo then
                main.Position = UDim2.fromOffset(d.xo, d.yo)
            else
                local vp = workspace.CurrentCamera.ViewportSize
                main.Position = UDim2.fromOffset(
                    math.floor((vp.X - 360)/2), math.floor((vp.Y - 398)/2))
            end
        end)
        local W3 = math.floor((344 - 12)/3)
        local W2 = math.floor((344 - 6)/2)
        local W4 = math.floor((344 - 18)/4)
        local rP = HX.row(body, 26, 1)
        local kbB = HX.btn(rP, "Keybinds",  UDim2.fromOffset(W2,26),
            function() if UI.SXE_ToggleKeybindsPanel then pcall(UI.SXE_ToggleKeybindsPanel) end end); kbB.LayoutOrder=1
        local apCfgB = HX.btn(rP, "AP Panel", UDim2.fromOffset(W2,26),
            function() if _G.SXE_ToggleAPPanel then pcall(_G.SXE_ToggleAPPanel) end end); apCfgB.LayoutOrder=4
        local rA = HX.row(body, 26, 2)
        local aiB = HX.btn(rA, "Auto Invis on Steal", UDim2.new(1,0,0,26)); aiB.LayoutOrder=1
        HX.paint(aiB, Config.AutoInvisDuringSteal == true)
        aiB.MouseButton1Click:Connect(function()
            Config.AutoInvisDuringSteal = not (Config.AutoInvisDuringSteal == true)
            HX.paint(aiB, Config.AutoInvisDuringSteal); pcall(SaveConfig)
        end)
        local secLbl = HX.lbl(body, "━━  GUI & HUB FEATURES  ━━", UDim2.new(1,0,0,18), Theme.Dim, 3)
        secLbl.TextXAlignment = Enum.TextXAlignment.Center
        local TOOL_OPTIONS = {
            "Flying Carpet", "Magic Carpet", "Carpet", "Cloud",
            "Witch's Broom", "Cupid's Wings", "Santa's Sleigh", "Waverider",
        }
        local function getCurrentToolIndex()
            local cur = Config.CarpetTool or "Flying Carpet"
            for i, v in ipairs(TOOL_OPTIONS) do if v == cur then return i end end
            return 1
        end
        local function setTool(name)
            Config.CarpetTool = name
            pcall(SaveConfig)
        end
        local toolRow = HX.row(body, 26, 4)
        HX.lbl(toolRow, "Flying Tool", UDim2.fromOffset(96,26), Theme.Dim, 1)
        local tPrev = HX.btn(toolRow, "<",  UDim2.fromOffset(24,26)); tPrev.LayoutOrder = 2
        local tName = HX.btn(toolRow, "",   UDim2.fromOffset(176,26)); tName.LayoutOrder = 3
        local tNext = HX.btn(toolRow, ">",  UDim2.fromOffset(24,26)); tNext.LayoutOrder = 4
        tName.TextSize = 11
        tName.AutoButtonColor = false
        tName.TextColor3 = Theme.AccentLight
        local function refreshTool()
            tName.Text = TOOL_OPTIONS[getCurrentToolIndex()]
        end
        local function passo(d)
            local n = #TOOL_OPTIONS
            local i = ((getCurrentToolIndex() - 1 + d) % n) + 1
            setTool(TOOL_OPTIONS[i]); refreshTool()
        end
        refreshTool()
        tPrev.MouseButton1Click:Connect(function() passo(-1) end)
        tNext.MouseButton1Click:Connect(function() passo( 1) end)
        local function newToggleRow(ord, lbl1, getState1, toggle1, lbl2, getState2, toggle2)
            local r = HX.row(body, 26, ord)
            local b1 = HX.btn(r, lbl1, UDim2.fromOffset(W2,26)); b1.LayoutOrder=1
            HX.paint(b1, getState1())
            b1.MouseButton1Click:Connect(function() toggle1(); HX.paint(b1, getState1()) end)
            local b2 = HX.btn(r, lbl2, UDim2.fromOffset(344-W2-6,26)); b2.LayoutOrder=2
            HX.paint(b2, getState2())
            b2.MouseButton1Click:Connect(function() toggle2(); HX.paint(b2, getState2()) end)
            return b1, b2
        end
        newToggleRow(5,
            "Anti Ragdoll",
            function() return Config.AntiRagdoll == true end,
            function()
                Config.AntiRagdoll = not Config.AntiRagdoll
                if Config.AntiRagdoll then
                    pcall(function() if startAntiRagdoll then startAntiRagdoll(true) end end)
                else
                    pcall(function() if stopAntiRagdoll then stopAntiRagdoll() end end)
                end
                pcall(SaveConfig)
            end,
            "Walk Speed",
            function() return _G._SXE_InvWsGetEnabled and _G._SXE_InvWsGetEnabled() or false end,
            function()
                local ns = not (_G._SXE_InvWsGetEnabled and _G._SXE_InvWsGetEnabled())
                if _G._SXE_InvWsSetEnabled then _G._SXE_InvWsSetEnabled(ns) end
                if _G.SXE_SyncWalkSpeedBtn then pcall(_G.SXE_SyncWalkSpeedBtn, ns) end
            end)
        newToggleRow(6,
            "Ultra Perf",
            function() return Config.UltraPerf == true end,
            function()
                if _G.SXE_SetUltraPerf then pcall(_G.SXE_SetUltraPerf, not (Config.UltraPerf == true)) end
            end,
            "Anti Flash",
            function() return Config.AntiFlash ~= false end,
            function()
                if _G.SXE_SetAntiFlash then pcall(_G.SXE_SetAntiFlash, not (Config.AntiFlash ~= false)) end
            end)
        local rX = HX.row(body, 26, 7)
        local xrayBtn = HX.btn(rX, "X-Ray", UDim2.new(1,0,0,26)); xrayBtn.LayoutOrder=1
        _G.SXE_SyncXrayBtn = function()
            if not xrayBtn or not xrayBtn.Parent then return end
            HX.paint(xrayBtn, Config.XrayEnabled and true or false)
        end
        xrayBtn.MouseButton1Click:Connect(function()
            if _G.setXRay then pcall(_G.setXRay, not (Config.XrayEnabled and true or false)) end
        end)
        pcall(_G.SXE_SyncXrayBtn)
        local _dirty = false
        UIS.InputEnded:Connect(function(i)
            if not _dirty then return end
            if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
                _dirty=false; pcall(SaveConfig)
            end
        end)
        makeQuickSlider(body, "FOV", 40, 120,
            math.clamp(tonumber(Config.FOV) or 70, 40, 120),
            function(v) v = math.floor(v + 0.5); if _G.SXE_SetFOV then _G.SXE_SetFOV(v) end; _dirty = true end,
            "", 1, 7)
        do
            local psBox = Instance.new("Frame"); psBox.LayoutOrder = 9
            psBox.Size = UDim2.new(1, 0, 0, 44)
            psBox.BackgroundColor3 = Theme.SoftButton; psBox.BorderSizePixel = 0
            psBox.Parent = body; corner(psBox, 6)
            local psLbl = HX.lbl(psBox, "PS Code (Auto Kick)", UDim2.new(1,-16,0,14), Theme.Dim, 0)
            psLbl.Position = UDim2.fromOffset(8, 3)
            local psInput = Instance.new("TextBox", psBox)
            psInput.Size = UDim2.new(1, -12, 0, 22)
            psInput.Position = UDim2.fromOffset(6, 19)
            psInput.BackgroundColor3 = Theme.InputBg
            psInput.BorderSizePixel = 0
            local PS_MASCARA = "******"
            local function psMostrar()
                psInput.Text = (tostring(Config.PrivateServerLink or "") ~= "")
                    and PS_MASCARA or ""
            end
            psInput.PlaceholderText = "Private server link or code..."
            psInput.PlaceholderColor3 = Theme.Dim
            psInput.Font = Enum.Font.GothamBold; psInput.TextSize = 11
            psInput.TextColor3 = Theme.Text
            psInput.TextXAlignment = Enum.TextXAlignment.Left
            psInput.ClearTextOnFocus = false
            corner(psInput, 4)
            local psStroke = Instance.new("UIStroke", psInput)
            psStroke.Color = Theme.Stroke; psStroke.Thickness = 1
            local psPad = Instance.new("UIPadding", psInput)
            psPad.PaddingLeft = UDim.new(0, 5); psPad.PaddingRight = UDim.new(0, 5)
            psMostrar()
            psInput.FocusLost:Connect(function()
                local v = psInput.Text:match("^%s*(.-)%s*$")
                if v ~= "" and v ~= PS_MASCARA then
                    Config.PrivateServerLink = v
                    pcall(SaveConfig)
                    pcall(_G.SXE_SalvarPSCode)
                    psStroke.Color = Theme.Green
                    task.delay(0.8, function() psStroke.Color = Theme.Stroke end)
                end
                psMostrar()
                UI._SXESliderDragging = false
            end)
            psInput.Focused:Connect(function()
                UI._SXESliderDragging = true
                if psInput.Text == PS_MASCARA then psInput.Text = "" end
            end)
        end
        UI.SXE_ToggleConfigMenu = function() main.Visible = not main.Visible end
    end)
end)
do
    local carpetConn = nil
    local function setCarpetSpeed(enabled)
        Config.CarpetSpeedEnabled = enabled and true or false
        if carpetConn then carpetConn:Disconnect(); carpetConn = nil end
        if not enabled then return end
        local lastTick = 0
        carpetConn = RunService.Heartbeat:Connect(function()
            if _G.FlingActive then return end
            if _G.SXEIsTeleporting then return end
            if _G.SXEPostTPCooldown and os.clock() < _G.SXEPostTPCooldown then return end
            if LocalPlayer:GetAttribute("Stealing") then return end
            local now = tick(); if now - lastTick < CARPET_TICK then return end; lastTick = now
            local c = LocalPlayer.Character; if not c then return end
            local hum = c:FindFirstChild("Humanoid")
            local hrp = c:FindFirstChild("HumanoidRootPart")
            if not hum or not hrp then return end
            local toolName = Config.CarpetTool or "Flying Carpet"
            if not c:FindFirstChild(toolName) then
                local bp = LocalPlayer:FindFirstChild("Backpack")
                local tb = bp and bp:FindFirstChild(toolName)
                if tb then pcall(function() hum:EquipTool(tb) end) end
            end
            if c:FindFirstChild(toolName) then
                local md = hum.MoveDirection
                if md.Magnitude > 0 then
                    hrp.AssemblyLinearVelocity = Vector3.new(
                        md.X * (Config.CarpetSpeed or 140),
                        hrp.AssemblyLinearVelocity.Y,
                        md.Z * (Config.CarpetSpeed or 140))
                else
                    hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
                end
            end
        end)
    end
    _G.SXE_ToggleCarpetSpeed = function()
        setCarpetSpeed(not Config.CarpetSpeedEnabled)
        SaveConfig()
        ShowNotification("CARPET SPEED", Config.CarpetSpeedEnabled and "ON" or "OFF")
        return Config.CarpetSpeedEnabled
    end
    Config.CarpetSpeedEnabled = false
    setCarpetSpeed(false)
end
task.spawn(function()
    if _G.SXE_Ultra then return end
    local U = {}
    _G.SXE_Ultra = U
    U.conns = {}
    U.on    = false
    local Lighting        = game:GetService("Lighting")
    local MaterialService = game:GetService("MaterialService")
    local CLOTHING = {
        "Shirt","Pants","ShirtGraphic","Accessory","Hat","HairAccessory",
        "FaceAccessory","NeckAccessory","ShoulderAccessory",
        "FrontAccessory","BackAccessory","WaistAccessory",
    }
    local function keep(c) U.conns[#U.conns + 1] = c end
    U.charConns = {}
    local function ligarChar(plr)
        local antiga = U.charConns[plr]
        if antiga then pcall(function() antiga:Disconnect() end) end
        U.charConns[plr] = plr.CharacterAdded:Connect(U.char)
    end
    local function soltarChar(plr)
        local c = U.charConns[plr]
        if c then pcall(function() c:Disconnect() end); U.charConns[plr] = nil end
    end
    local function _desparentar(obj) obj.Parent = nil end
    local function kill(obj)
        if obj.Name == "Overhead" then return end
        pcall(_desparentar, obj)
    end
    local function isClothing(obj)
        for _, c in ipairs(CLOTHING) do
            if obj:IsA(c) then return true end
        end
        return false
    end
    local MINE = {
        SXETempPlatform  = true,
        SXEClonePlatform = true,
        LagbackGhost     = true,
        LineToBase       = true,
        GriefShieldForcefield = true,
    }
    local function skipUp(obj)
        local cam = Workspace.CurrentCamera
        local p = obj.Parent
        while p and p ~= Workspace do
            if p == cam or MINE[p.Name] then return true end
            if p:IsA("Model") and Players:GetPlayerFromCharacter(p) then return true end
            p = p.Parent
        end
        return false
    end
    local function _limpar(obj)
        if obj:IsA("SurfaceAppearance") then
            kill(obj)
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            if not (obj.Name == "face" and obj.Parent and obj.Parent.Name == "Head") then
                kill(obj)
            end
        elseif obj:IsA("SpecialMesh") then
            obj.TextureId = ""
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
            or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles")
            or obj:IsA("Explosion") or obj:IsA("PointLight")
            or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
            kill(obj)
        elseif obj:IsA("BasePart") then
            obj.CastShadow      = false
            obj.Material        = Enum.Material.Plastic
            obj.MaterialVariant = ""
            obj.Reflectance     = 0
        end
    end
    local function clean(obj) pcall(_limpar, obj) end
    local function stopAnims(animator)
        pcall(function()
            for _, t in ipairs(animator:GetPlayingAnimationTracks()) do t:Stop() end
        end)
    end
    local function apply(obj)
        if MINE[obj.Name] then return end
        if isClothing(obj) then kill(obj) return end
        if skipUp(obj) then return end
        clean(obj)
        if obj:IsA("Animator") then stopAnims(obj) end
    end
    U.char = function(char)
        if not char then return end
        task.spawn(function()
            task.wait(0.3)
            if not U.on then return end
            for _, o in ipairs(char:GetDescendants()) do
                if isClothing(o) then kill(o) else clean(o) end
            end
        end)
    end
    local function lightingLow()
        pcall(function()
            Lighting.GlobalShadows            = false
            Lighting.FogEnd                   = 9e9
            Lighting.FogStart                 = 9e9
            Lighting.EnvironmentDiffuseScale  = 0
            Lighting.EnvironmentSpecularScale = 0
            Lighting.Brightness               = 1.5
            Lighting.Ambient                  = Color3.fromRGB(60, 60, 60)
        end)
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("PostEffect") then
                pcall(function() v.Enabled = false end)
            elseif v:IsA("Atmosphere") or v:IsA("Clouds") then
                pcall(function() v:Destroy() end)
            end
        end
        pcall(function()
            for _, o in ipairs(Lighting:GetChildren()) do
                if o:IsA("Sky") then o:Destroy() end
            end
            local sky = Instance.new("Sky")
            sky.SkyboxBk = ""; sky.SkyboxDn = ""; sky.SkyboxFt = ""
            sky.SkyboxLf = ""; sky.SkyboxRt = ""; sky.SkyboxUp = ""
            sky.CelestialBodiesShown = false
            sky.Parent = Lighting
        end)
    end
    local function terrainLow()
        pcall(function()
            local T = Workspace.Terrain
            T.Decoration        = false
            T.WaterWaveSize     = 0
            T.WaterWaveSpeed    = 0
            T.WaterReflectance  = 0
            T.WaterTransparency = 1
        end)
    end
    U.set = function(on)
        on = on and true or false
        Config.UltraPerf = on
        pcall(SaveConfig)
        if on == U.on then return on end
        U.on = on
        if not on then
            for _, c in ipairs(U.conns) do
                if typeof(c) == "RBXScriptConnection" then
                    pcall(function() c:Disconnect() end)
                end
            end
            table.clear(U.conns)
            for plr, c in pairs(U.charConns) do
                pcall(function() c:Disconnect() end)
                U.charConns[plr] = nil
            end
            pcall(function()
                settings().Rendering.QualityLevel        = Enum.QualityLevel.Automatic
                settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Automatic
            end)
            if U.savedQL then
                pcall(function() UserSettings().GameSettings.SavedQualityLevel = U.savedQL end)
                U.savedQL = nil
            end
            pcall(function()
                Lighting.GlobalShadows = true
                Lighting.Brightness    = 2
                Lighting.FogEnd        = 100000
                Workspace.Terrain.Decoration        = true
                Workspace.Terrain.WaterWaveSize     = 0.15
                Workspace.Terrain.WaterWaveSpeed    = 1
                Workspace.Terrain.WaterReflectance  = 0.5
                Workspace.Terrain.WaterTransparency = 0.3
            end)
            return false
        end
        pcall(function()
            settings().Rendering.QualityLevel        = Enum.QualityLevel.Level01
            settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        end)
        pcall(function()
            local gs = UserSettings().GameSettings
            U.savedQL = gs.SavedQualityLevel
            gs.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
        end)
        lightingLow()
        terrainLow()
        task.spawn(function()
            local all = Workspace:GetDescendants()
            for i = 1, #all, 200 do
                if not U.on then return end
                local last = math.min(i + 199, #all)
                for j = i, last do
                    local o = all[j]
                    if o and o.Parent then apply(o) end
                end
                if last < #all then task.wait() end
            end
        end)
        U.fila, U.filaAgendada = {}, false
        local function _drenar()
            U.filaAgendada = false
            local q = U.fila
            U.fila = {}
            if not U.on then return end
            for i = 1, #q do
                local o = q[i]
                if o and o.Parent then pcall(apply, o) end
            end
        end
        keep(Workspace.DescendantAdded:Connect(function(o)
            U.fila[#U.fila + 1] = o
            if not U.filaAgendada then
                U.filaAgendada = true
                task.defer(_drenar)
            end
        end))
        keep(Lighting.DescendantAdded:Connect(function(o)
            if not U.on then return end
            if o:IsA("PostEffect") then
                pcall(function() o.Enabled = false end)
            elseif o:IsA("Atmosphere") or o:IsA("Clouds") then
                kill(o)
            end
        end))
        keep(MaterialService.DescendantAdded:Connect(function(o)
            if U.on then kill(o) end
        end))
        for _, plr in ipairs(Players:GetPlayers()) do
            U.char(plr.Character)
            ligarChar(plr)
        end
        keep(Players.PlayerAdded:Connect(ligarChar))
        keep(Players.PlayerRemoving:Connect(soltarChar))
        return true
    end
    _G.SXE_SetUltraPerf    = function(on) return U.set(on) end
    if Config.UltraPerf then
        U.set(true)
    end
end)
task.spawn(function()
    if _G._AntiEffectsAlwaysOn then return end
    _G._AntiEffectsAlwaysOn = true
    local Lighting = game:GetService("Lighting")
    local badLightingNames = {
        Blue            = true,
        DiscoEffect     = true,
        BeeBlur         = true,
        ColorCorrection = true,
    }
    local flashNames = { Flashbang = true }
    local function isFlashFx(obj)
        if flashNames[obj.Name] then return true end
        return obj:IsA("BlurEffect") and obj.Parent == Lighting
    end
    local function nukeObj(obj)
        if not obj or not obj.Parent then return end
        if badLightingNames[obj.Name] then
            pcall(function() obj:Destroy() end)
        elseif Config.AntiFlash and isFlashFx(obj) then
            pcall(function() obj:Destroy() end)
        end
    end
    _G.SXE_SetAntiFlash = function(on)
        Config.AntiFlash = on and true or false
        pcall(SaveConfig)
        if Config.AntiFlash then
            for _, inst in ipairs(Lighting:GetDescendants()) do nukeObj(inst) end
        end
        return Config.AntiFlash
    end
    for _, inst in ipairs(Lighting:GetDescendants()) do
        nukeObj(inst)
    end
    Lighting.DescendantAdded:Connect(nukeObj)
    pcall(function()
        local PlayerModule = LocalPlayer:WaitForChild("PlayerScripts", 10)
            and LocalPlayer.PlayerScripts:FindFirstChild("PlayerModule")
        if not PlayerModule then return end
        local Controls = require(PlayerModule):GetControls()
        if not Controls then return end
        local originalMoveFunction = Controls.moveFunction
        local protectedMove = function(self, moveVector, relativeToCamera)
            if originalMoveFunction then
                originalMoveFunction(self, moveVector, relativeToCamera)
            end
        end
        Controls.moveFunction = protectedMove
        local _mvTick = 0
        RunService.Heartbeat:Connect(function()
            local _n = os.clock()
            if _n - _mvTick < 0.25 then return end
            _mvTick = _n
            if Controls.moveFunction ~= protectedMove then
                Controls.moveFunction = protectedMove
            end
        end)
    end)
end)
_G.SXEListaTags = (_G.SXEListaTags ~= false)
do
    local tags  = {}
    local conns = {}
    local function textoDe(plr)
        local t = ""
        if _G.SXEIsBadBoy and _G.SXEIsBadBoy(plr) then
            t = t .. '<font color="#ff5555">BadBoy</font>'
        elseif _G.SXEIsGoodBoy and _G.SXEIsGoodBoy(plr) then
            t = t .. '<font color="#5aff8c">FMLY</font>'
        end
        if _G.SXEIsSonGrief and _G.SXEIsSonGrief(plr) then
            if t ~= "" then t = t .. " " end
            t = t .. '<font color="#ff9d3d">SonBad</font>'
        elseif _G.SXEIsSonSafe and _G.SXEIsSonSafe(plr) then
            if t ~= "" then t = t .. " " end
            t = t .. '<font color="#5ad4ff">SonGood</font>'
        end
        return t
    end
    local function remover(uid)
        local bb = tags[uid]
        if bb then pcall(bb.Destroy, bb) end
        tags[uid] = nil
    end
    local function atualizar(plr)
        if plr == LocalPlayer then return end
        local uid = plr.UserId
        if not _G.SXEListaTags then remover(uid); return end
        local txtTag = textoDe(plr)
        if txtTag == "" then remover(uid); return end
        local txtNome
        do
            local nome = tostring(plr.DisplayName or plr.Name)
            if plr.DisplayName and plr.DisplayName ~= plr.Name then
                nome = nome .. " (" .. tostring(plr.Name) .. ")"
            end
            txtNome = nome:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
        end
        local char = plr.Character
        local alvo = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))
        if not alvo then remover(uid); return end
        local bb = tags[uid]
        if not bb or not bb.Parent or bb.Adornee ~= alvo then
            if bb then pcall(bb.Destroy, bb) end
            bb = Instance.new("BillboardGui")
            bb.Name = "SXEListTag_" .. tostring(uid)
            bb.Size = UDim2.new(0, 240, 0, 36)
            bb.StudsOffsetWorldSpace = Vector3.new(0, 4.2, 0)
            bb.AlwaysOnTop = true
            bb.LightInfluence = 0
            bb.ResetOnSpawn = false
            bb.Adornee = alvo
            bb.Parent = alvo
            local lbl = Instance.new("TextLabel")
            lbl.Name = "Txt"
            lbl.Size = UDim2.new(1, 0, 0.5, 0)
            lbl.Position = UDim2.fromScale(0, 0)
            lbl.BackgroundTransparency = 1
            lbl.RichText = true
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 13
            lbl.TextColor3 = Color3.fromRGB(255, 43, 54)
            lbl.TextStrokeTransparency = 0
            lbl.TextStrokeColor3 = Color3.new(1, 1, 1)
            lbl.Parent = bb
            local glow = Instance.new("UIStroke")
            glow.Color = Color3.new(1, 1, 1)
            glow.Thickness = 2.5
            glow.Transparency = 0.5
            glow.LineJoinMode = Enum.LineJoinMode.Round
            glow.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
            glow.Parent = lbl
            local tag = Instance.new("TextLabel")
            tag.Name = "Tag"
            tag.Size = UDim2.new(1, 0, 0.5, 0)
            tag.Position = UDim2.fromScale(0, 0.5)
            tag.BackgroundTransparency = 1
            tag.RichText = true
            tag.Font = Enum.Font.GothamBold
            tag.TextSize = 13
            tag.TextStrokeTransparency = 0.35
            tag.TextStrokeColor3 = Color3.new(0, 0, 0)
            tag.Parent = bb
            tags[uid] = bb
        end
        local lbl = bb:FindFirstChild("Txt")
        if lbl and lbl.Text ~= txtNome then lbl.Text = txtNome end
        local tag = bb:FindFirstChild("Tag")
        if tag and tag.Text ~= txtTag then tag.Text = txtTag end
    end
    local function varrerTodos()
        for _, plr in ipairs(Players:GetPlayers()) do
            pcall(atualizar, plr)
        end
    end
    local function entrou(plr)
        if plr == LocalPlayer then return end
        local uid = plr.UserId
        if conns[uid] then conns[uid]:Disconnect() end
        conns[uid] = plr.CharacterAdded:Connect(function(char)
            char:WaitForChild("Head", 10)
            pcall(atualizar, plr)
        end)
        pcall(atualizar, plr)
    end
    local function saiu(plr)
        local uid = plr.UserId
        if conns[uid] then conns[uid]:Disconnect(); conns[uid] = nil end
        remover(uid)
    end
    Players.PlayerAdded:Connect(entrou)
    Players.PlayerRemoving:Connect(saiu)
    for _, plr in ipairs(Players:GetPlayers()) do entrou(plr) end
    _G.SXEListasMudaram = function() task.spawn(varrerTodos) end
    _G.SXEListaTagsSet = function(on)
        _G.SXEListaTags = (on ~= false)
        if _G.SXEListaTags then
            varrerTodos()
        else
            for uid in pairs(tags) do remover(uid) end
        end
    end
    task.spawn(function()
        for _, d in ipairs({ 3, 3, 6, 12, 24 }) do
            task.wait(d)
            varrerTodos()
        end
    end)
end
_G.SXEEsteiraESP = (_G.SXEEsteiraESP == true)
do
    local CollectionService = game:GetService("CollectionService")
    local TAG = "Animal"
    local ESTEIRA_X = -411
    local reg, nReg = {}, 0
    local _AnimData
    local function animData()
        if _AnimData then return _AnimData end
        local d = game:GetService("ReplicatedStorage"):FindFirstChild("Datas")
        local a = d and d:FindFirstChild("Animals")
        if not a then return nil end
        local ok, t = pcall(require, a)
        if ok and type(t) == "table" then _AnimData = t end
        return _AnimData
    end
    local function espRemover(rec)
        local bb = rec.bb
        if bb then pcall(bb.Destroy, bb) end
        rec.bb = nil
    end
    local function espAplicar(rec)
        local part = rec.part
        if not _G.SXEEsteiraESP or not rec.pronto or not part or not part.Parent then
            espRemover(rec)
        else
            local bb = rec.bb
            if not bb or not bb.Parent or bb.Adornee ~= part then
                espRemover(rec)
                bb = Instance.new("BillboardGui")
                bb.Name = "SXEEsteiraTag"
                bb.Size = UDim2.new(0, 210, 0, 20)
                bb.StudsOffsetWorldSpace = Vector3.new(0, 4.2, 0)
                bb.AlwaysOnTop = true
                bb.LightInfluence = 0
                bb.ResetOnSpawn = false
                bb.MaxDistance = 250
                bb.Adornee = part
                bb.Parent = part
                local lbl = Instance.new("TextLabel")
                lbl.Name = "Txt"
                lbl.Size = UDim2.fromScale(1, 1)
                lbl.BackgroundTransparency = 1
                lbl.RichText = true
                lbl.Font = Enum.Font.GothamBold
                lbl.TextSize = 13
                lbl.TextStrokeTransparency = 0.35
                lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
                lbl.Parent = bb
                rec.bb = bb
            end
            local lbl = bb:FindFirstChild("Txt")
            if lbl and lbl.Text ~= rec.texto then lbl.Text = rec.texto end
        end
    end
    local function resolver(rec)
        local m = rec.model
        if not m.Parent then return false end
        local part = rec.part
        if not part or part.Parent ~= m then
            part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
            rec.part = part
        end
        if not part then rec.pronto = false; return false end
        local idx = m:GetAttribute("Index")
        if type(idx) ~= "string" or idx == "" then rec.pronto = false; return false end
        local ad = animData()
        if not ad then rec.pronto = false; return false end
        local mut = m:GetAttribute("Mutation")
        if mut == nil or mut == "" then mut = "None" end
        if mut == "Yin Yang" then mut = "YinYang" end
        mut = tostring(mut)
        local gen = 0
        pcall(function() gen = (_G._xenGen and _G._xenGen(idx, mut, nil)) or 0 end)
        local info = ad[idx]
        rec.index    = idx
        rec.name     = (info and info.DisplayName) or idx
        rec.mutation = mut
        rec.genValue = gen
        rec.genText  = (_G.SXE_fmtGen and _G.SXE_fmtGen(gen)) or tostring(gen)
        local at = part:FindFirstChild("PromptAttachment")
        rec.prompt = at and at:FindFirstChildWhichIsA("ProximityPrompt") or nil
        local t = '<font color="#f0eff6">' .. rec.name .. '</font>'
        if mut ~= "None" then
            t = t .. ' <font color="#ff6060">' .. mut .. '</font>'
        end
        rec.texto = t .. ' <font color="#c62036">' .. rec.genText .. '</font>'
        rec.pronto = true
        return true
    end
    local function remover(m)
        local rec = reg[m]
        if not rec then return end
        reg[m] = nil
        nReg = nReg - 1
        if rec.conn then pcall(function() rec.conn:Disconnect() end) end
        espRemover(rec)
    end
    local function registrar(m)
        if reg[m] or not m:IsA("Model") then return end
        if m.Parent ~= workspace then return end
        local rec = { model = m }
        reg[m] = rec
        nReg = nReg + 1
        rec.conn = m:GetAttributeChangedSignal("Index"):Connect(function()
            if _G.SXEEsteiraESP and reg[m] and resolver(rec) then espAplicar(rec) end
        end)
        if _G.SXEEsteiraESP then
            if resolver(rec) then
                espAplicar(rec)
            else
                task.defer(function()
                    if reg[m] and resolver(rec) then espAplicar(rec) end
                end)
            end
        end
    end
    _G.SXEEsteiraLista = function()
        local out = {}
        for m, rec in pairs(reg) do
            if not m.Parent then
                remover(m)
            elseif rec.pronto or resolver(rec) then
                local part = rec.part
                if part and part.Parent then
                    local pos = part.Position
                    out[#out + 1] = {
                        model = m, part = part, prompt = rec.prompt,
                        index = rec.index, name = rec.name, mutation = rec.mutation,
                        genValue = rec.genValue, mps = rec.genValue,
                        mpsValue = rec.genValue, genText = rec.genText,
                        traits = "None", owner = nil,
                        position = pos, uid = m.Name,
                        plot = nil, slot = nil, conveyor = true,
                        naEsteira = (math.abs(pos.X - ESTEIRA_X) < 3),
                    }
                end
            end
        end
        table.sort(out, function(a, b)
            if a.genValue ~= b.genValue then return a.genValue > b.genValue end
            return a.uid < b.uid
        end)
        return out
    end
    _G.SXEEsteiraN = function() return nReg end
    _G.SXEEsteiraESPSet = function(on)
        _G.SXEEsteiraESP = (on == true)
        for _, rec in pairs(reg) do
            if _G.SXEEsteiraESP then espAplicar(rec) else espRemover(rec) end
        end
    end
    CollectionService:GetInstanceAddedSignal(TAG):Connect(registrar)
    CollectionService:GetInstanceRemovedSignal(TAG):Connect(remover)
    for _, m in ipairs(CollectionService:GetTagged(TAG)) do registrar(m) end
end
task.spawn(function()
    local Stats = game:GetService("Stats")
    local AB = {}
    function AB.plotPerto(raio)
        local c = LocalPlayer.Character
        local hrp = c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso"))
        if not hrp then return nil end
        local plots = Workspace:FindFirstChild("Plots")
        if not plots then return nil end
        local perto, md = nil, raio or 40
        for _, plot in ipairs(plots:GetChildren()) do
            local pp
            if plot:IsA("Model") then
                pp = plot.PrimaryPart and plot.PrimaryPart.Position or plot:GetPivot().Position
            elseif plot:IsA("BasePart") then
                pp = plot.Position
            end
            if pp then
                local d = (hrp.Position - pp).Magnitude
                if d < md then md, perto = d, plot end
            end
        end
        return perto
    end
    function AB.meuPlot()
        local plots = Workspace:FindFirstChild("Plots")
        if not plots then return nil, nil end
        local eu, disp, meuId = LocalPlayer.Name, LocalPlayer.DisplayName, LocalPlayer.UserId
        local reserva
        for _, plot in ipairs(plots:GetChildren()) do
            local ch = _G.SXE_GetPlotChannel and _G.SXE_GetPlotChannel(plot.Name)
            if not ch and _G.SXE_GetPlotChannel then
                local ord; pcall(function() ord = plot:GetAttribute("Order") end)
                if ord ~= nil then ch = _G.SXE_GetPlotChannel("Plot" .. tostring(ord)) end
            end
            local o = ch and _G.SXE_ChannelGet and _G.SXE_ChannelGet(ch, "Owner")
            local nome
            if type(o) == "string" then nome = o
            elseif type(o) == "number" then
                if o == meuId then nome = eu end
            elseif o ~= nil then
                pcall(function() nome = tostring(o.Name) end)
            end
            if nome ~= nil and (nome == eu or nome == disp) then return plot, ch end
            if not reserva then
                local ok, txt = pcall(function()
                    return plot.PlotSign.SurfaceGui.Frame.TextLabel.Text
                end)
                if ok and type(txt) == "string" and txt ~= "" then
                    txt = txt:lower()
                    if txt:find(eu:lower(), 1, true) or txt:find(disp:lower(), 1, true) then
                        reserva = plot
                    end
                end
            end
        end
        return reserva, nil
    end
    _G.SXE_AbrirAndar = function(numero)
        local perto = AB.plotPerto(40)
        local unlock = perto and perto:FindFirstChild("Unlock")
        if not unlock then return false end
        local itens = {}
        for _, item in ipairs(unlock:GetChildren()) do
            local pos = item:IsA("Model") and item:GetPivot().Position
                or (item:IsA("BasePart") and item.Position)
            if pos then itens[#itens + 1] = { obj = item, y = pos.Y } end
        end
        table.sort(itens, function(a, b) return a.y < b.y end)
        if not itens[numero] then return false end
        local achou = false
        for _, pr in ipairs(itens[numero].obj:GetDescendants()) do
            if pr:IsA("ProximityPrompt") then
                achou = true
                pcall(function() fireproximityprompt(pr) end)
            end
        end
        return achou
    end
    AB.SUF = { K = 1e3, M = 1e6, B = 1e9, T = 1e12 }
    function AB.valorVenda(txt)
        if type(txt) ~= "string" then return nil end
        local num, suf = txt:match("%$%s*([%d%.]+)%s*(%a*)")
        local n = tonumber(num)
        if not n then return nil end
        if suf == "" then return n end
        local m = AB.SUF[suf]
        if not m then return math.huge end
        return n * m
    end
    function AB.temCaixa()
        local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local cf = pg and pg:FindFirstChild("Confirmation")
        return (cf and cf:FindFirstChild("Confirmation")) ~= nil
    end
    _G.SXE_AutoSell = function()
        if AB.vendendo and (os.clock() - AB.vendendo) < 30 then return 0, 0 end
        local plots = Workspace:FindFirstChild("Plots")
        if not plots then return 0, 0 end
        local teto = tonumber(Config.AutoSellMax) or 0
        if teto <= 0 then
            ShowNotification("AUTO SELL", "teto em 0 -- nada a vender")
            return 0, 0
        end
        AB.vendendo = os.clock()
        local vendidos, pulados, parou = 0, 0, false
        for _, plot in ipairs(plots:GetChildren()) do
            local pods = plot:FindFirstChild("AnimalPodiums")
            if pods then
                for _, pod in ipairs(pods:GetChildren()) do
                    local base = pod:FindFirstChild("Base")
                    local spw  = base and base:FindFirstChild("Spawn")
                    local att  = spw and spw:FindFirstChild("PromptAttachment")
                    if att then
                        for _, pr in ipairs(att:GetChildren()) do
                            if pr:IsA("ProximityPrompt") and pr.Enabled
                               and pr:GetAttribute("State") == "Sell" then
                                local v = AB.valorVenda(pr.ActionText)
                                if v and v <= teto then
                                    if AB.temCaixa() then parou = true; break end
                                    pcall(function() fireproximityprompt(pr) end)
                                    vendidos = vendidos + 1
                                    RunService.Heartbeat:Wait()
                                else
                                    pulados = pulados + 1
                                end
                            end
                        end
                    end
                    if parou then break end
                end
            end
            if parou then break end
        end
        AB.vendendo = nil
        if parou then
            ShowNotification("AUTO SELL", "confirmacao aberta -- responda e repita")
        else
            ShowNotification("AUTO SELL", vendidos .. " vendido(s) | " .. pulados .. " acima do teto")
        end
        return vendidos, pulados
    end
    function AB.promptTranca(plot)
        local fp = plot and plot:FindFirstChild("FriendPanel")
        local mn = fp and fp:FindFirstChild("Main")
        return mn and mn:FindFirstChildWhichIsA("ProximityPrompt") or nil
    end
    function AB.amigos(plot, ch)
        local v = ch and _G.SXE_ChannelGet and _G.SXE_ChannelGet(ch, "FriendsAllowed")
        if type(v) == "boolean" then return v end
        local pr = AB.promptTranca(plot)
        local t = pr and pr.ObjectText
        if t == "Disallow Friends" then return true end
        if t == "Allow Friends" then return false end
        return nil
    end
    function AB.esperarTroca(plot, ch, antes, prazo)
        local t0 = os.clock()
        while os.clock() - t0 < (prazo or 1.2) do
            RunService.Heartbeat:Wait()
            local v = AB.amigos(plot, ch)
            if v ~= nil and v ~= antes then return v end
        end
        return AB.amigos(plot, ch)
    end
    _G.SXE_BaseTrancada = function()
        local plot, ch = AB.meuPlot()
        if not plot then return nil end
        local a = AB.amigos(plot, ch)
        if a == nil then return nil end
        return not a
    end
    _G.SXE_TrancarBase = function()
        if AB.trancando and (os.clock() - AB.trancando) < 10 then return nil end
        local plot, ch = AB.meuPlot()
        if not plot then
            ShowNotification("BASE", "sua base nao foi encontrada")
            return nil
        end
        AB.trancando = os.clock()
        local antes = AB.amigos(plot, ch)
        local depois
        local pr = AB.promptTranca(plot)
        if pr then
            pcall(function() fireproximityprompt(pr) end)
            depois = AB.esperarTroca(plot, ch, antes, 1.2)
        end
        AB.trancando = nil
        if depois == nil then
            ShowNotification("BASE", "estado desconhecido")
        elseif depois == antes then
            ShowNotification("BASE", "nao respondeu")
        else
            ShowNotification("BASE", depois and "AMIGOS LIBERADOS" or "TRANCADA")
        end
        if _G.SXE_SyncTrancaBtn then pcall(_G.SXE_SyncTrancaBtn) end
        if depois == nil then return nil end
        return not depois
    end
    local perfSg = Instance.new("ScreenGui")
    perfSg.Name = "SXEPerfHud"
    perfSg.ResetOnSpawn = false
    perfSg.IgnoreGuiInset = true
    perfSg.DisplayOrder = 999
    perfSg.Parent = _G.SXEGuiRoot()
    local perfHud = Instance.new("Frame", perfSg)
    perfHud.Name = "PerfHud"
    perfHud.AnchorPoint = Vector2.new(0.5, 0)
    perfHud.Position = UDim2.new(0.5, 0, 0, 6)
    perfHud.Size = UDim2.fromOffset(250, 46)
    perfHud.AutomaticSize = Enum.AutomaticSize.None
    perfHud.BackgroundColor3 = Theme.Background
    perfHud.BackgroundTransparency = 0.08
    perfHud.BorderSizePixel = 0
    perfHud.ZIndex = 50
    do
        local st = Instance.new("UIStroke", perfHud)
        st.Color = Theme.Accent
        st.Thickness = 1.2
        st.Transparency = 0.25
    end
    do
        local c = Instance.new("UICorner", perfHud)
        c.CornerRadius = UDim.new(0, 6)
    end
    local pad = Instance.new("UIPadding", perfHud)
    pad.PaddingLeft = UDim.new(0, 12)
    pad.PaddingRight = UDim.new(0, 12)
    local nome = Instance.new("Frame", perfHud)
    nome.Name = "C0braTitle"
    nome.AutomaticSize = Enum.AutomaticSize.X
    nome.Size = UDim2.new(0, 0, 0, 16)
    nome.AnchorPoint = Vector2.new(0.5, 0)
    nome.Position = UDim2.new(0.5, 0, 0, 4)
    nome.BackgroundTransparency = 1
    nome.ZIndex = 51
    local nl = Instance.new("UIListLayout", nome)
    nl.FillDirection = Enum.FillDirection.Horizontal
    nl.Padding = UDim.new(0, 5)
    nl.VerticalAlignment = Enum.VerticalAlignment.Center
    nl.SortOrder = Enum.SortOrder.LayoutOrder
    local function _grad(label, seq)
        label.TextColor3 = Color3.new(1, 1, 1)
        local g = Instance.new("UIGradient", label)
        g.Color = seq
          g.Offset = Vector2.new(0, 0)
    end
    local nHub = Instance.new("TextLabel", nome)
    nHub.AutomaticSize = Enum.AutomaticSize.X
    nHub.Size = UDim2.new(0, 0, 0, 16)
    nHub.LayoutOrder = 1
    nHub.BackgroundTransparency = 1
    nHub.Text = "c0bra.wtf"
    nHub.Font = Enum.Font.GothamBlack
    nHub.TextSize = 13
    nHub.ZIndex = 52
    _grad(nHub, ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(74, 222, 138)),
        ColorSequenceKeypoint.new(0.38, Color3.fromRGB(34, 197, 94)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(12, 56, 28)),
        ColorSequenceKeypoint.new(0.62, Color3.fromRGB(34, 197, 94)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(74, 222, 138)),
    }))
    local lbl = Instance.new("TextLabel", perfHud)
    lbl.AnchorPoint = Vector2.new(0.5, 0)
    lbl.Position = UDim2.new(0.5, 0, 0, 25)
    lbl.Size = UDim2.new(0, 0, 0, 16)
    lbl.AutomaticSize = Enum.AutomaticSize.X
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextColor3 = Theme.Dim
    lbl.TextXAlignment = Enum.TextXAlignment.Center
    lbl.ZIndex = 51
    lbl.Text = "FPS: -- | DATA: --ms | NET: --ms"
    local SXE_USUARIO = "-"
    if SXE_USUARIO ~= "-" and SXE_USUARIO ~= "" then
        perfHud.Size = UDim2.fromOffset(250, 58)
        lbl.Position = UDim2.new(0.5, 0, 0, 37)
        local nUser = Instance.new("TextLabel", perfHud)
        nUser.Name = "C0braUser"
        nUser.AnchorPoint = Vector2.new(0.5, 0)
        nUser.Position = UDim2.new(0.5, 0, 0, 21)
        nUser.Size = UDim2.new(0, 0, 0, 12)
        nUser.AutomaticSize = Enum.AutomaticSize.X
        nUser.BackgroundTransparency = 1
        nUser.Font = Enum.Font.GothamBold
        nUser.TextSize = 10
        nUser.TextColor3 = Theme.AccentLight
        nUser.TextXAlignment = Enum.TextXAlignment.Center
        nUser.ZIndex = 52
        nUser.Text = "user: " .. SXE_USUARIO
    end
    local _frames = 0
    game:GetService("RunService").RenderStepped:Connect(function() _frames = _frames + 1 end)
    local function _statMs(name)
        local v
        pcall(function()
            local item = Stats.Network.ServerStatsItem[name]
            v = item and tonumber(tostring(item:GetValueString()):match("[%d%.]+"))
        end)
        return v
    end
    local andarBox = Instance.new("Frame", perfSg)
    andarBox.Name = "AndarBox"
    andarBox.AnchorPoint = Vector2.new(0.5, 0)
    andarBox.Position = UDim2.new(0.5, 0, 0, 86)
    andarBox.Size = UDim2.fromOffset(123, 22)
    andarBox.BackgroundTransparency = 1
    andarBox.ZIndex = 51
    for i = 1, 3 do
        local b = Instance.new("TextButton", andarBox)
        b.Name = "Andar" .. i
        b.Size = UDim2.fromOffset(37, 22)
        b.Position = UDim2.fromOffset((i - 1) * 43, 0)
        b.BackgroundColor3 = Color3.fromRGB(14, 11, 12)
        b.BackgroundTransparency = 0.12
        b.BorderSizePixel = 0
        b.AutoButtonColor = false
        b.Font = Enum.Font.GothamBold
        b.TextSize = 12
        b.TextColor3 = Color3.fromRGB(236, 232, 232)
        b.Text = tostring(i)
        b.ZIndex = 52
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
        local st = Instance.new("UIStroke", b)
        st.Color = Color3.fromRGB(196, 40, 48)
        st.Thickness = 1
        st.Transparency = 0.35
        st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        b.MouseEnter:Connect(function() st.Transparency = 0.05 end)
        b.MouseLeave:Connect(function() st.Transparency = 0.35 end)
        b.MouseButton1Click:Connect(function()
            local ok = false
            pcall(function() ok = _G.SXE_AbrirAndar(i) end)
            b.BackgroundColor3 = ok and Color3.fromRGB(38, 14, 16)
                or Color3.fromRGB(28, 12, 12)
            task.delay(0.25, function()
                if b and b.Parent then b.BackgroundColor3 = Color3.fromRGB(14, 11, 12) end
            end)
        end)
    end
    local plotTimerBox = Instance.new("Frame", perfSg)
    plotTimerBox.Name = "PlotTimerBox"
    plotTimerBox.AnchorPoint = Vector2.new(0.5, 0)
    plotTimerBox.Position = UDim2.new(0.5, 0, 0, 58)
    plotTimerBox.Size = UDim2.fromOffset(250, 22)
    plotTimerBox.BackgroundColor3 = Color3.fromRGB(14, 11, 12)
    plotTimerBox.BackgroundTransparency = 0.06
    plotTimerBox.BorderSizePixel = 0
    plotTimerBox.ZIndex = 51
    plotTimerBox.Visible = false
    Instance.new("UICorner", plotTimerBox).CornerRadius = UDim.new(0, 5)
    do
        local st = Instance.new("UIStroke", plotTimerBox)
        st.Color = Color3.fromRGB(196, 40, 48)
        st.Thickness = 1.4
        st.Transparency = 0.2
        st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        local ac = Instance.new("Frame", plotTimerBox)
        ac.Name = "Acento"
        ac.Size = UDim2.new(0, 3, 1, -8)
        ac.Position = UDim2.new(0, 6, 0, 4)
        ac.BackgroundColor3 = Color3.fromRGB(214, 48, 56)
        ac.BorderSizePixel = 0
        ac.ZIndex = 52
        Instance.new("UICorner", ac).CornerRadius = UDim.new(1, 0)
    end
    local plotTimerLbl = Instance.new("TextLabel", plotTimerBox)
    plotTimerLbl.Name = "PlotTimerLbl"
    plotTimerLbl.Position = UDim2.new(0, 0, 0, 0)
    plotTimerLbl.Size = UDim2.new(1, 0, 1, 0)
    plotTimerLbl.BackgroundTransparency = 1
    plotTimerLbl.RichText = true
    plotTimerLbl.Font = Enum.Font.GothamBold
    plotTimerLbl.TextSize = 14
    plotTimerLbl.TextTruncate = Enum.TextTruncate.AtEnd
    plotTimerLbl.TextXAlignment = Enum.TextXAlignment.Center
    plotTimerLbl.TextColor3 = Color3.fromRGB(236, 232, 232)
    plotTimerLbl.ZIndex = 52
    plotTimerLbl.Text = ""
    local PT = { tok = {}, k = {
        "BlockEndTimeFirstFloor", "BlockEndTimeSecondFloor", "BlockEndTimeThirdFloor" } }
    local function _timerSet(txt)
        if not txt then
            plotTimerBox.Visible = false
            return
        end
        plotTimerBox.Visible = true
        plotTimerLbl.Text = txt
    end
    local function fmtTime(secs)
        if secs <= 0 then return "0s" end
        local m = math.floor(secs / 60)
        local s = math.floor(secs % 60)
        if m > 0 then return string.format("%dm %ds", m, s)
        else return string.format("%ds", s) end
    end
    local function getPlotTimer()
        local tok = PT.tok
        table.clear(tok)
        local get = _G.SXE_ChannelGet
        local all = (_G.SXE_AllCachedChannels and _G.SXE_AllCachedChannels()) or {}
        local agora = Workspace:GetServerTimeNow()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local plots = Workspace:FindFirstChild("Plots")
        if hrp and plots and get then
            local nearestPlot, nearestDist = nil, math.huge
            for _, plot in ipairs(plots:GetChildren()) do
                local sign = plot:FindFirstChild("PlotSign")
                if sign then
                    local signPart = sign:IsA("BasePart") and sign or sign:FindFirstChildWhichIsA("BasePart", true)
                    if signPart then
                        local dist = (Vector3.new(hrp.Position.X,0,hrp.Position.Z) - Vector3.new(signPart.Position.X,0,signPart.Position.Z)).Magnitude
                        if dist < nearestDist then nearestDist, nearestPlot = dist, plot end
                    end
                end
            end
            local ch
            if nearestPlot and nearestDist <= 220 then
                ch = all[nearestPlot.Name]
                if not ch then
                    local ord; pcall(function() ord = nearestPlot:GetAttribute("Order") end)
                    if ord ~= nil then ch = all["Plot" .. tostring(ord)] end
                end
            end
            if ch then
                local i = 1
                while i <= 3 do
                    local et = get(ch, PT.k[i])
                    local r = (type(et) == "number") and math.floor(et - agora) or 0
                    if r > 0 then
                        local j = i
                        while j < 3 do
                            local e2 = get(ch, PT.k[j + 1])
                            if ((type(e2) == "number") and math.floor(e2 - agora) or 0) ~= r then break end
                            j = j + 1
                        end
                        tok[#tok + 1] = "<font color=\"#FF5A62\">" .. i
                            .. ((j > i) and ("-" .. j) or "") .. " " .. fmtTime(r) .. "</font>"
                        i = j + 1
                    else
                        i = i + 1
                    end
                end
            end
        end
        if #tok == 0 then return nil end
        return table.concat(tok, "  ")
    end
    local last = os.clock()
    while perfHud.Parent do
        task.wait(1)
        local now = os.clock()
        local dt = now - last
        local fps = (dt > 0) and math.floor(_frames / dt + 0.5) or 0
        _frames, last = 0, now
        local data = _statMs("Data Ping") or 0
        local net = 0
        pcall(function() net = math.floor((LocalPlayer:GetNetworkPing() * 1000) + 0.5) end)
        lbl.Text = string.format("FPS: %d | DATA: %dms | NET: %dms",
            fps, math.floor(data + 0.5), net)
        _timerSet(getPlotTimer())
    end
end)
do
    local travaPrompt, travaPeca, travaModelo
    local corpoPos, remoteCompra
    local conns, geracao = {}, 0
    local ultimoTiro, varreu, endureceu = 0, 0, 0
    local cachePrompt, cachePromptT = nil, 0
    local RAG = {
        [Enum.HumanoidStateType.Physics] = true,
        [Enum.HumanoidStateType.Ragdoll] = true,
        [Enum.HumanoidStateType.FallingDown] = true,
    }
    local function resolveRemoteCompra()
        if remoteCompra and remoteCompra.Parent then return remoteCompra end
        pcall(function()
            local pk = ReplicatedStorage:FindFirstChild("Packages")
            local net = pk and pk:FindFirstChild("Net")
            if not net then return end
            for _, v in ipairs(net:GetChildren()) do
                local nl = tostring(v.Name or ""):lower()
                for _, kw in ipairs({ "buy", "purchase", "animal",
                                      "shop", "acquire", "conveyor" }) do
                    if nl:find(kw, 1, true) then remoteCompra = v; return end
                end
            end
        end)
        return remoteCompra
    end
    local function dispararCompra(prompt)
        if not prompt or not prompt.Parent then return end
        local lig
        pcall(function() lig = prompt.Enabled end)
        if not lig then return end
        local agora = os.clock()
        if agora - ultimoTiro < (tonumber(Config.AutoBuyGap) or 0.15) then return end
        ultimoTiro = agora
        pcall(function() prompt.HoldDuration = 0 end)
        if type(fireproximityprompt) == "function" then
            pcall(fireproximityprompt, prompt)
        end
        if Config.AutoBuyRemote then
            local r = resolveRemoteCompra()
            if r then
                pcall(function()
                    if r:IsA("RemoteFunction") then r:InvokeServer(prompt.Parent)
                    elseif r:IsA("RemoteEvent") then r:FireServer(prompt.Parent) end
                end)
            end
        end
    end
    local function pecaViva()
        return travaPeca and travaPeca.Parent and travaModelo and travaModelo.Parent
    end
    local function promptVivo()
        if not (travaPrompt and travaPrompt.Parent) then return false end
        local lig
        pcall(function() lig = travaPrompt.Enabled end)
        return lig == true
    end
    local function pecaDoCorpo(char)
        return char:FindFirstChild("UpperTorso")
            or char:FindFirstChild("Torso")
            or char:FindFirstChild("HumanoidRootPart")
    end
    local function garanteCorpoPos(peca)
        if corpoPos and corpoPos.Parent == peca then return corpoPos end
        if corpoPos then pcall(function() corpoPos:Destroy() end) end
        local bp
        pcall(function()
            bp = Instance.new("BodyPosition")
            bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bp.P = 20000
            bp.D = 1200
            bp.Position = peca.Position
            bp.Parent = peca
        end)
        corpoPos = bp
        return bp
    end
    local function matarCorpoPos()
        if corpoPos then pcall(function() corpoPos:Destroy() end); corpoPos = nil end
    end
    local function fichaDe(obj)
        local lig, tx = nil, ""
        local ok = pcall(function()
            lig = obj.Enabled
            tx = tostring(obj.ActionText or ""):lower()
        end)
        if not ok then return nil end
        if not (tx:find("purchase", 1, true)
                or tx:find("comprar", 1, true)
                or tx:find("buy", 1, true)) then
            return nil
        end
        local pai = obj.Parent
        local peca = (pai and pai:IsA("Attachment") and pai.Parent) or pai
        if not (peca and peca:IsA("BasePart")) then return nil end
        local modelo, cur = nil, peca
        for _ = 1, 8 do
            if cur and cur:IsA("Model") then modelo = cur; break end
            cur = cur and cur.Parent
        end
        return { prompt = obj, peca = peca, modelo = modelo }
    end
    local function todosPrompts()
        if cachePrompt and os.clock() - cachePromptT < 5 then return cachePrompt end
        local out = {}
        pcall(function()
            local d = Workspace:GetDescendants()
            for i = 1, #d do
                if i % 3000 == 0 then task.wait() end
                local o = d[i]
                if o:IsA("ProximityPrompt") then
                    local f = fichaDe(o)
                    if f then out[#out + 1] = f end
                end
            end
        end)
        cachePrompt, cachePromptT = out, os.clock()
        return out
    end
    pcall(function()
        Workspace.DescendantAdded:Connect(function(d)
            if not Config.AutoBuyEnabled then return end
            if not cachePrompt then return end
            if not d:IsA("ProximityPrompt") then return end
            local f = fichaDe(d)
            if f then cachePrompt[#cachePrompt + 1] = f end
        end)
    end)
    local function varrerEsteira()
        return todosPrompts()
    end
    local function segurarDePe(char, hum)
        local agora = os.clock()
        if agora - endureceu > 0.5 then
            endureceu = agora
            pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false) end)
            pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false) end)
            pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false) end)
            pcall(function() hum.BreakJointsOnDeath = false end)
        end
        local caido = RAG[hum:GetState()] == true
        local et = tonumber(LocalPlayer:GetAttribute("RagdollEndTime"))
        if et and (et - Workspace:GetServerTimeNow()) > 0 then caido = true end
        if not caido then return false end
        -- Recover physically without erasing the server's remaining ragdoll time.
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
        local cam = Workspace.CurrentCamera
        if cam and cam.CameraSubject ~= hum then
            pcall(function() cam.CameraSubject = hum end)
        end
        if agora - varreu > 0.25 then
            varreu = agora
            pcall(function()
                for _, o in ipairs(char:GetDescendants()) do
                    if o:IsA("BallSocketConstraint") or o.Name == "RagdollAttachment" then
                        pcall(function() o:Destroy() end)
                    end
                end
            end)
        end
        return true
    end
    local function soltar()
        travaPrompt, travaPeca, travaModelo = nil, nil, nil
        matarCorpoPos()
    end
    local function desligar()
        geracao = geracao + 1
        for i = 1, #conns do
            local c = conns[i]
            if typeof(c) == "RBXScriptConnection" then
                pcall(function() c:Disconnect() end)
            end
        end
        conns = {}
        soltar()
        cachePrompt = nil
    end
    local function ligar()
        desligar()
        local ger = geracao
        pcall(function()
            conns[#conns + 1] = RunService.Heartbeat:Connect(function()
                if ger ~= geracao then return end
                if not Config.AutoBuyEnabled or not pecaViva() then matarCorpoPos(); return end
                local char = LocalPlayer.Character
                local peca = char and pecaDoCorpo(char)
                if not peca then matarCorpoPos(); return end
                local hum = char:FindFirstChildOfClass("Humanoid")
                local caido = false
                if hum then caido = segurarDePe(char, hum) end
                local flut = tonumber(Config.AutoBuyHover) or 9
                local alvo = travaPeca.Position + Vector3.new(0, flut, 0)
                if caido then
                    pcall(function() peca.AssemblyAngularVelocity = Vector3.zero end)
                end
                local bp = garanteCorpoPos(peca)
                if not bp then return end
                pcall(function()
                    bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    bp.P = 20000
                    bp.D = 1000
                    bp.Position = alvo
                end)
                if (peca.Position - alvo).Magnitude > (tonumber(Config.AutoBuySnap) or 60) then
                    pcall(function()
                        peca.CFrame = CFrame.new(alvo)
                        peca.AssemblyLinearVelocity = Vector3.zero
                        peca.AssemblyAngularVelocity = Vector3.zero
                    end)
                end
            end)
        end)
        pcall(function()
            conns[#conns + 1] = RunService.Heartbeat:Connect(function()
                if ger ~= geracao then return end
                if not Config.AutoBuyEnabled then return end
                if not pecaViva() or not promptVivo() then return end
                dispararCompra(travaPrompt)
            end)
        end)
        task.spawn(function()
            while geracao == ger do
                RunService.Heartbeat:Wait()
                if not Config.AutoBuyEnabled then
                    soltar()
                elseif travaPeca or travaModelo then
                    if not pecaViva() then soltar() end
                else
                    local ok, achados = pcall(varrerEsteira)
                    local lista = (ok and achados) or {}
                    local char = LocalPlayer.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local melhor, dMelhor = nil, math.huge
                        local raio = tonumber(Config.AutoBuyRange) or 17
                        for _, e in ipairs(lista) do
                            local lig
                            pcall(function() lig = e.prompt.Parent and e.prompt.Enabled end)
                            if lig and e.peca and e.peca.Parent then
                                local d = (hrp.Position - e.peca.Position).Magnitude
                                if d <= raio and d < dMelhor then dMelhor = d; melhor = e end
                            end
                        end
                        if melhor then
                            travaPrompt = melhor.prompt
                            travaPeca = melhor.peca
                            travaModelo = melhor.modelo or melhor.peca.Parent
                            pcall(function() melhor.prompt.HoldDuration = 0 end)
                            if Config.AutoBuyRemote then resolveRemoteCompra() end
                            dispararCompra(melhor.prompt)
                        end
                    end
                end
            end
        end)
    end
    _G.SXE_AutoBuy = function(on)
        Config.AutoBuyEnabled = on and true or false
        pcall(SaveConfig)
        if Config.AutoBuyEnabled then ligar() else desligar() end
        return Config.AutoBuyEnabled
    end
    _G.SXE_AutoBuyLigado = function() return Config.AutoBuyEnabled == true end
    if Config.AutoBuyEnabled then task.spawn(function() ligar() end) end
end
do
    local Lighting = game:GetService("Lighting")
    local RUIM = {
        Blue = true, DiscoEffect = true, BeeBlur = true,
        Flashbang = true, ColorCorrection = true,
    }
    local conns, geracao = {}, 0
    local zumbido
    local _beeAte = 0
    local function ligado() return Config.AntiBeeEnabled ~= false end
    local function apagar(o)
        if not ligado() then return end
        if not (o and o.Parent) then return end
        local casou = RUIM[o.Name] == true
        if Config.AntiBeeDebug then
            print(("[BEE] %s  nome=%s  classe=%s  pai=%s"):format(
                casou and "MATOU" or "ignorou",
                tostring(o.Name), tostring(o.ClassName),
                tostring(o.Parent and o.Parent.Name)))
        end
        if casou then
            pcall(function() o:Destroy() end)
            _beeAte = os.clock() + 12
        end
    end
    local _buscandoZumbido = false
    local function _acharZumbido()
        if zumbido and zumbido.Parent then return end
        if _buscandoZumbido then return end
        _buscandoZumbido = true
        task.spawn(function()
            pcall(function()
                local ctl = ReplicatedStorage:WaitForChild("Controllers", 20)
                local item = ctl and ctl:WaitForChild("ItemController", 20)
                local bee = item and item:WaitForChild("BeeLauncherController", 20)
                local snd = bee and bee:WaitForChild("Buzzing", 20)
                if snd and snd:IsA("Sound") then zumbido = snd end
            end)
            _buscandoZumbido = false
        end)
    end
    local function mutarZumbido()
        if not ligado() then return end
        if not (zumbido and zumbido.Parent) then _acharZumbido(); return end
        pcall(function()
            zumbido.Volume = 0
            if zumbido.IsPlaying then zumbido:Stop() end
        end)
    end
    local function varrerLighting()
        local n = 0
        for _, o in ipairs(Lighting:GetDescendants()) do
            n = n + 1
            if n % 150 == 0 then task.wait() end
            apagar(o)
        end
    end
    local function desligar()
        geracao = geracao + 1
        for i = 1, #conns do
            local c = conns[i]
            if typeof(c) == "RBXScriptConnection" then
                pcall(function() c:Disconnect() end)
            end
        end
        conns = {}
    end
    local function ligar()
        desligar()
        local ger = geracao
        pcall(function()
            conns[#conns + 1] = Lighting.DescendantAdded:Connect(function(o)
                if ger ~= geracao then return end
                apagar(o)
            end)
        end)
        local acc = 1
        pcall(function()
            conns[#conns + 1] = RunService.Heartbeat:Connect(function(dt)
                if ger ~= geracao or not ligado() then return end
                local cam = Workspace.CurrentCamera
                if cam then
                    local _fov = math.clamp(tonumber(Config.FOV) or 120, 40, 120)
                    if math.abs(cam.FieldOfView - 20) < 0.01
                       or (os.clock() < _beeAte
                           and math.abs(cam.FieldOfView - _fov) > 0.5) then
                        cam.FieldOfView = _fov
                    end
                end
                acc = acc + dt
                if acc < 0.5 then return end
                acc = 0
                mutarZumbido()
            end)
        end)
        pcall(function()
            conns[#conns + 1] = LocalPlayer.CharacterAdded:Connect(function()
                if ger ~= geracao then return end
                task.delay(1, function()
                    if ger ~= geracao then return end
                    zumbido = nil
                    pcall(varrerLighting)
                    mutarZumbido()
                end)
            end)
        end)
        task.spawn(function()
            if ger ~= geracao then return end
            pcall(varrerLighting)
            mutarZumbido()
        end)
    end
    _G.SXE_AntiBee = function(on)
        Config.AntiBeeEnabled = on and true or false
        pcall(SaveConfig)
        if Config.AntiBeeEnabled then ligar() else desligar() end
        return Config.AntiBeeEnabled
    end
    _G.SXE_AntiBeeLigado = function() return Config.AntiBeeEnabled ~= false end
    _G.SXE_BeeProbe = function()
        print("========== SONDA DA ABELHA ==========")
        print("anti bee ligado: " .. tostring(Config.AntiBeeEnabled ~= false))
        local cam = Workspace.CurrentCamera
        print("FOV agora: " .. tostring(cam and cam.FieldOfView)
            .. "   (a abelha crava em 20)")
        print("-- filhos do Lighting --")
        local n = 0
        pcall(function()
            for _, o in ipairs(Lighting:GetChildren()) do
                n = n + 1
                print(("   %-28s %-22s %s"):format(
                    tostring(o.Name), tostring(o.ClassName),
                    RUIM[o.Name] and "<< NA LISTA" or ""))
            end
        end)
        if n == 0 then print("   (vazio)") end
        print("-- o som do zumbido --")
        local achou = false
        pcall(function()
            local ctl = ReplicatedStorage:FindFirstChild("Controllers")
            local item = ctl and ctl:FindFirstChild("ItemController")
            local bee = item and item:FindFirstChild("BeeLauncherController")
            print("   Controllers: " .. tostring(ctl ~= nil)
                .. "   ItemController: " .. tostring(item ~= nil)
                .. "   BeeLauncherController: " .. tostring(bee ~= nil))
            if bee then
                for _, o in ipairs(bee:GetDescendants()) do
                    if o:IsA("Sound") then
                        achou = true
                        print(("   som: %-20s volume=%s tocando=%s"):format(
                            tostring(o.Name), tostring(o.Volume),
                            tostring(o.IsPlaying)))
                    end
                end
            end
        end)
        if not achou then print("   nenhum Sound no caminho esperado") end
        print("-- qualquer coisa com 'bee' no nome --")
        local vistos = 0
        pcall(function()
            for _, o in ipairs(Workspace:GetDescendants()) do
                if vistos >= 25 then break end
                if tostring(o.Name):lower():find("bee", 1, true) then
                    vistos = vistos + 1
                    print(("   %-30s %-20s em %s"):format(
                        tostring(o.Name), tostring(o.ClassName),
                        tostring(o.Parent and o.Parent.Name)))
                end
            end
        end)
        if vistos == 0 then print("   nada no Workspace") end
        print("=====================================")
        print("Para log continuo:  _G.SXE_Config.AntiBeeDebug = true")
    end
    _G.SXE_Config = Config
    if Config.AntiBeeEnabled ~= false then task.spawn(function() ligar() end) end
end
do
    local COOLDOWNS = {
        rocket = 120, ragdoll = 30, balloon = 30, inverse = 60,
        nightvision = 60, jail = 60, tiny = 60, jumpscare = 60, morph = 60,
    }
    local ALL_COMMANDS = {
        "balloon", "inverse", "jail", "jumpscare", "morph",
        "nightvision", "ragdoll", "rocket", "tiny",
    }
    local CMD_LABELS = {
        balloon = "Balloon", inverse = "Inverse", jail = "Jail",
        jumpscare = "Jumpscare", morph = "Morph", nightvision = "Night Vision",
        ragdoll = "Ragdoll", rocket = "Rocket", tiny = "Tiny",
    }
    local AJ_COLORS = {
        Moby = Color3.fromRGB(100, 200, 255),
        Kawaifu = Color3.fromRGB(255, 150, 220),
        Atlas = Color3.fromRGB(255, 215, 0),
        Braintopia = Color3.fromRGB(150, 255, 150),
        WServer = Color3.fromRGB(200, 160, 255),
        Zenith = Color3.fromRGB(120, 255, 220),
    }
    local activeCooldowns = {}
    local btnCache, ballooned = {}, {}
    do
        local salvo = (type(Config.APSpamFilter) == "table") and Config.APSpamFilter or {}
        local sf = {}
        for _, c in ipairs(ALL_COMMANDS) do sf[c] = (salvo[c] ~= false) end
        Config.APSpamFilter = sf
        local valido = {}
        for _, c in ipairs(ALL_COMMANDS) do valido[c] = true end
        local ordSalva = (type(Config.APSpamOrder) == "table") and Config.APSpamOrder or
            {"balloon","rocket","jail","inverse","jumpscare","morph","nightvision","ragdoll","tiny"}
        local visto, ord = {}, {}
        for _, c in ipairs(ordSalva) do
            if valido[c] and not visto[c] then visto[c] = true; ord[#ord + 1] = c end
        end
        for _, c in ipairs(ALL_COMMANDS) do
            if not visto[c] then visto[c] = true; ord[#ord + 1] = c end
        end
        Config.APSpamOrder = ord
        if type(Config.APSpamDelays) ~= "table" then Config.APSpamDelays = {} end
        for _, c in ipairs(ALL_COMMANDS) do
            Config.APSpamDelays[c] = math.clamp(tonumber(Config.APSpamDelays[c]) or 1.0, 0.1, 5)
        end
    end
    local function getPlayerAJ(plr)
        if not plr or not plr.Character then return nil end
        local char = plr.Character
        local achou
        pcall(function()
            if char:FindFirstChild("_moby_highlight") then achou = "Moby" return end
            if char:FindFirstChild("KaWaifu_NeonHighlight") then achou = "Kawaifu" return end
            if char:FindFirstChild("BT_ESP") then achou = "Braintopia" return end
            local atlas = Workspace:FindFirstChild("AtlasESPFolder")
            if atlas then
                local esp = atlas:FindFirstChild(plr.Name .. "_ESP")
                if esp then
                    local h = esp:FindFirstChildWhichIsA("Highlight")
                    if h and h.FillColor == Color3.fromRGB(255, 215, 0) then achou = "Atlas" end
                end
            end
        end)
        if achou then return achou end
        local function varrer(lista, casarAdornee)
            for _, bb in ipairs(lista) do
                if bb:IsA("BillboardGui") then
                    local ok = true
                    if casarAdornee then
                        local adn = bb.Adornee
                        ok = (adn ~= nil) and (adn == char or adn:IsDescendantOf(char)) or false
                    end
                    if ok then
                        for _, lbl in ipairs(bb:GetDescendants()) do
                            if (lbl:IsA("TextLabel") or lbl:IsA("TextButton")) and lbl.Text then
                                local low = string.lower(lbl.Text)
                                if string.find(low, "w user", 1, true) then return "WServer" end
                                if string.find(low, "zenith", 1, true) then return "Zenith" end
                            end
                        end
                    end
                end
            end
            return nil
        end
        local hit
        pcall(function()
            local head = char:FindFirstChild("Head")
            local hui = (typeof(gethui) == "function" and gethui()) or nil
            hit = varrer(char:GetChildren(), false)
                or (head and varrer(head:GetChildren(), false))
                or (hui and varrer(hui:GetChildren(), true))
        end)
        return hit
    end
    _G.SXE_APPlayerAJ = getPlayerAJ
    local function ehGoodBoy(plr)
        if plr == nil then return false end
        if Config.DontGriefFMLY ~= false
           and _G.SXEIsGoodBoy and _G.SXEIsGoodBoy(plr) then return true end
        if Config.DontGriefSON ~= false
           and _G.SXEIsSonSafe and _G.SXEIsSonSafe(plr) then return true end
        return false
    end
    local function protecaoSemLista()
        if Config.DontGriefFMLY ~= false and not _G.SXEFmlyPronta then
            return "FMLY"
        end
        if Config.DontGriefSON ~= false and not _G.SXESonPronta then
            return "SON"
        end
        return nil
    end
    local function familiaDe(plr)
        if _G.SXEIsGoodBoy and _G.SXEIsGoodBoy(plr) then return "FMLY" end
        if _G.SXEIsSonSafe and _G.SXEIsSonSafe(plr) then return "SON" end
        return "list"
    end
    local function fireClick(button)
        if not button then return end
        if typeof(firesignal) == "function" then
            pcall(function() firesignal(button.MouseButton1Click) end)
            pcall(function() firesignal(button.MouseButton1Down) end)
            pcall(function() firesignal(button.Activated) end)
        else
            pcall(function()
                local x = button.AbsolutePosition.X + (button.AbsoluteSize.X / 2)
                local y = button.AbsolutePosition.Y + (button.AbsoluteSize.Y / 2) + 58
                local VIM = game:GetService("VirtualInputManager")
                VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
                VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
            end)
        end
    end
    local function painelDoJogo()
        local pg = PlayerGui or LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if not pg then return nil end
        local g
        pcall(function() g = pg:FindFirstChild("AdminPanel") end)
        return g
    end
    local function runAdminCommand(alvo, comando)
        if not alvo then return false end
        if ehGoodBoy(alvo) then
            ShowNotification("PROTECTED", tostring(alvo.Name) .. " is " .. familiaDe(alvo))
            return false
        end
        local aj = getPlayerAJ(alvo)
        if aj then
            ShowNotification("PROTECTED", tostring(alvo.Name) .. " is using " .. aj)
            return false
        end
        local gui = painelDoJogo()
        if not gui then return false end
        local ok = false
        pcall(function()
            local raiz = gui:FindFirstChild("AdminPanel")
            if not raiz then return end
            local conteudo = raiz:FindFirstChild("Content")
            conteudo = conteudo and conteudo:FindFirstChild("ScrollingFrame")
            if not conteudo then return end
            local btnCmd = conteudo:FindFirstChild(comando)
            if not btnCmd then return end
            fireClick(btnCmd)
            task.wait(0.05)
            local perfis = raiz:FindFirstChild("Profiles")
            perfis = perfis and perfis:FindFirstChild("ScrollingFrame")
            if not perfis then return end
            local btnPlr = perfis:FindFirstChild(alvo.Name)
            if not btnPlr then return end
            fireClick(btnPlr)
            ok = true
        end)
        return ok
    end
    _G.SXE_APRun = runAdminCommand
    local function isOnCooldown(cmd)
        local gui = painelDoJogo()
        if gui then
            local visivel
            pcall(function()
                local sf = gui:FindFirstChild("AdminPanel")
                sf = sf and sf:FindFirstChild("Content")
                sf = sf and sf:FindFirstChild("ScrollingFrame")
                local cb = sf and sf:FindFirstChild(cmd)
                local tl = cb and cb:FindFirstChild("Timer")
                if tl then visivel = tl.Visible end
            end)
            if visivel ~= nil then return visivel end
        end
        if not activeCooldowns[cmd] then return false end
        return (tick() - activeCooldowns[cmd]) < (COOLDOWNS[cmd] or 0)
    end
    local function balloonPreso()
        local lim = COOLDOWNS.balloon or 30
        local agora = os.clock()
        local preso = false
        for uid, t in pairs(ballooned) do
            if type(t) == "number" and (agora - t) < lim then
                preso = true
            else
                ballooned[uid] = nil
            end
        end
        return preso
    end
    local function pintarBotoesBalloon()
        local tem = balloonPreso()
        for _, b in ipairs(btnCache["balloon"] or {}) do
            if b and b.Parent then
                b.BackgroundColor3 = tem and Theme.Error or Theme.SurfaceHighlight
            end
        end
    end
    local function marcarCooldownVisual(cmd)
        for _, b in ipairs(btnCache[cmd] or {}) do
            if b and b.Parent then
                b.BackgroundColor3 = Theme.Error
                task.delay(COOLDOWNS[cmd] or 5, function()
                    if b and b.Parent then
                        local tem = (cmd == "balloon") and balloonPreso()
                        b.BackgroundColor3 = tem and Theme.Error or Theme.SurfaceHighlight
                    end
                end)
            end
        end
    end
    local function marcar(cmd, alvo)
        activeCooldowns[cmd] = tick()
        marcarCooldownVisual(cmd)
        if cmd == "balloon" and alvo then
            ballooned[alvo.UserId] = os.clock()
            pintarBotoesBalloon()
        end
    end
    local function estaVivo(plr)
        local char = plr and plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        return hum ~= nil and hum.Health > 0
    end
    local function esperarEstavel(plr, teto)
        local t0 = tick()
        local ultimoY, estavel = nil, 0
        while tick() - t0 < teto do
            local char = plr and plr.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local vy, estado, y = 0, nil, 0
                pcall(function()
                    vy = math.abs(hrp.AssemblyLinearVelocity.Y)
                    estado = hum:GetState()
                    y = hrp.Position.Y
                end)
                local noAr = (estado == Enum.HumanoidStateType.Freefall
                    or estado == Enum.HumanoidStateType.Jumping)
                local mexeu = ultimoY and math.abs(y - ultimoY) or 999
                ultimoY = y
                if not noAr and vy < 6 and mexeu < 1.5 then
                    estavel = estavel + 1
                    if estavel >= 2 then return true end
                else
                    estavel = 0
                end
            end
            task.wait(0.1)
        end
        return false
    end
    local function jailComRetry(alvo)
        for tentativa = 1, 4 do
            if tentativa == 1 then task.wait(3) end
            esperarEstavel(alvo, 8)
            if estaVivo(alvo) then
                local ok, res = pcall(runAdminCommand, alvo, "jail")
                if ok and res then
                    marcar("jail", alvo)
                    task.wait(0.6)
                    if estaVivo(alvo) then return true end
                end
            end
            task.wait(0.3)
        end
        return false
    end
    local function dispararTodos(plr)
        if ehGoodBoy(plr) then
            ShowNotification("PROTECTED", tostring(plr.Name) .. " is " .. familiaDe(plr))
            return
        end
        local n = 0
        for _, cmd in ipairs(ALL_COMMANDS) do
            if not isOnCooldown(cmd) then
                task.delay(n * (0.1 + math.random() * 0.05), function()
                    if runAdminCommand(plr, cmd) then marcar(cmd, plr) end
                end)
                n = n + 1
            end
        end
    end
    local function proximoComandoLivre()
        for _, cmd in ipairs(ALL_COMMANDS) do
            if not isOnCooldown(cmd) then return cmd end
        end
        return nil
    end
    local function raioPegaCaixa(origem, direcao, centro, raio)
        local tmin, tmax = 0, 1e9
        local o = { origem.X, origem.Y, origem.Z }
        local d = { direcao.X, direcao.Y, direcao.Z }
        local c = { centro.X, centro.Y, centro.Z }
        for i = 1, 3 do
            if math.abs(d[i]) < 1e-6 then
                if o[i] < c[i] - raio or o[i] > c[i] + raio then return false end
            else
                local t1 = (c[i] - raio - o[i]) / d[i]
                local t2 = (c[i] + raio - o[i]) / d[i]
                if t1 > t2 then t1, t2 = t2, t1 end
                if t1 > tmin then tmin = t1 end
                if t2 < tmax then tmax = t2 end
                if tmin > tmax then return false end
            end
        end
        return true
    end
    local function jogadorSobOMouse()
        local cam = Workspace.CurrentCamera
        if not cam then return nil end
        local raio
        pcall(function()
            local m = UIS:GetMouseLocation()
            raio = cam:ViewportPointToRay(m.X, m.Y)
        end)
        if not raio then return nil end
        local melhor, menor = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp and raioPegaCaixa(raio.Origin, raio.Direction, hrp.Position, 8) then
                    local d = (raio.Origin - hrp.Position).Magnitude
                    if d < menor then menor, melhor = d, p end
                end
            end
        end
        return melhor
    end
    local _ctaConn, _ctaHl
    local function ctaDesligar()
        if _ctaConn then pcall(function() _ctaConn:Disconnect() end); _ctaConn = nil end
        if _ctaHl then pcall(function() _ctaHl:Destroy() end); _ctaHl = nil end
    end
    local function ctaLigar()
        ctaDesligar()
        pcall(function()
            _ctaHl = Instance.new("Highlight")
            _ctaHl.FillTransparency = 0.6
            _ctaHl.OutlineColor = Theme.Accent
            _ctaHl.FillColor = Theme.AccentLight
            _ctaHl.Parent = _G.SXEGuiRoot()
        end)
        pcall(function()
            _ctaConn = RunService.RenderStepped:Connect(function()
                if not Config.ClickToAP then return end
                local p = jogadorSobOMouse()
                if _ctaHl then _ctaHl.Adornee = p and p.Character or nil end
            end)
        end)
    end
    _G.SXE_ClickToAP = function(on)
        Config.ClickToAP = on and true or false
        pcall(SaveConfig)
        if Config.ClickToAP then ctaLigar() else ctaDesligar() end
        ShowNotification("CLICK TO AP", Config.ClickToAP and "ENABLED" or "DISABLED")
        if _G.SXE_SyncAPBtns then pcall(_G.SXE_SyncAPBtns) end
        return Config.ClickToAP
    end
    pcall(function()
        UIS.InputBegan:Connect(function(inp, digitando)
            if digitando or not Config.ClickToAP then return end
            if inp.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
            local p = jogadorSobOMouse()
            if not p then return end
            local semLista = protecaoSemLista()
            if semLista then
                ShowNotification("AP HELD",
                    semLista .. " list not loaded - anti grief cannot check")
                return
            end
            if ehGoodBoy(p) then
                ShowNotification("PROTECTED", tostring(p.Name) .. " is " .. familiaDe(p))
                return
            end
            local cmd = proximoComandoLivre()
            if not cmd then
                ShowNotification("CLICK AP", "All commands on cooldown")
                return
            end
            task.spawn(function()
                if runAdminCommand(p, cmd) then
                    marcar(cmd, p)
                    ShowNotification("CLICK AP", "Sent " .. cmd .. " to " .. tostring(p.Name))
                end
            end)
        end)
    end)
    local _proxConn, _proxViz, _proxGer = nil, nil, 0
    local function proxDesligar()
        _proxGer = _proxGer + 1
        if _proxConn then pcall(function() _proxConn:Disconnect() end); _proxConn = nil end
        if _proxViz then pcall(function() _proxViz:Destroy() end); _proxViz = nil end
    end
    local function proxLigar()
        proxDesligar()
        local ger = _proxGer
        pcall(function()
            _proxConn = RunService.Heartbeat:Connect(function()
                if ger ~= _proxGer or not Config.ProximityAP then return end
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                if not (_proxViz and _proxViz.Parent) then
                    _proxViz = Instance.new("Part")
                    _proxViz.Anchored = true
                    _proxViz.CanCollide = false
                    _proxViz.CanQuery = false
                    _proxViz.CanTouch = false
                    _proxViz.CastShadow = false
                    _proxViz.Shape = Enum.PartType.Cylinder
                    _proxViz.Color = Theme.Accent
                    _proxViz.Transparency = 0.6
                    _proxViz.Parent = Workspace.CurrentCamera or Workspace
                end
                local r = tonumber(Config.ProximityRange) or 15
                _proxViz.Size = Vector3.new(0.5, r * 2, r * 2)
                _proxViz.CFrame = hrp.CFrame * CFrame.Angles(0, 0, math.rad(90))
                                  + Vector3.new(0, -2.5, 0)
            end)
        end)
        local avisou = 0
        task.spawn(function()
            while ger == _proxGer do
                task.wait(0.2 + math.random() * 0.08)
                local semLista = protecaoSemLista()
                if semLista and Config.ProximityAP then
                    if os.clock() - avisou > 10 then
                        avisou = os.clock()
                        ShowNotification("PROXIMITY HELD",
                            semLista .. " list not loaded - anti grief cannot check")
                    end
                elseif Config.ProximityAP then
                    local char = LocalPlayer.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local temLivre = proximoComandoLivre() ~= nil
                        if temLivre then
                            local r = tonumber(Config.ProximityRange) or 15
                            for _, p in ipairs(Players:GetPlayers()) do
                                local oc = p ~= LocalPlayer and p.Character
                                local oh = oc and oc:FindFirstChild("HumanoidRootPart")
                                if oh and (oh.Position - hrp.Position).Magnitude <= r
                                   and not ehGoodBoy(p) then
                                    dispararTodos(p)
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
    _G.SXE_ProximityAP = function(on)
        Config.ProximityAP = on and true or false
        pcall(SaveConfig)
        if Config.ProximityAP then proxLigar() else proxDesligar() end
        ShowNotification("PROXIMITY AP", Config.ProximityAP and "ENABLED" or "DISABLED")
        if _G.SXE_SyncAPBtns then pcall(_G.SXE_SyncAPBtns) end
        return Config.ProximityAP
    end
    if Config.ClickToAP then task.spawn(function() ctaLigar() end) end
    if Config.ProximityAP then task.spawn(function() proxLigar() end) end
    _G.SXE_DontGriefFMLY = function(on)
        Config.DontGriefFMLY = on and true or false
        pcall(SaveConfig)
        ShowNotification("DONT GRIEF FMLY",
            Config.DontGriefFMLY and "ENABLED" or "DISABLED")
        if _G.SXE_SyncAPBtns then pcall(_G.SXE_SyncAPBtns) end
        return Config.DontGriefFMLY
    end
    _G.SXE_DontGriefSON = function(on)
        Config.DontGriefSON = on and true or false
        pcall(SaveConfig)
        ShowNotification("DONT GRIEF SON",
            Config.DontGriefSON and "ENABLED" or "DISABLED")
        if _G.SXE_SyncAPBtns then pcall(_G.SXE_SyncAPBtns) end
        return Config.DontGriefSON
    end
    local function donoMaisPerto()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then return nil end
        local plots = Workspace:FindFirstChild("Plots")
        if not plots then return nil end
        local maisPerto, menorDist = nil, math.huge
        for _, plot in ipairs(plots:GetChildren()) do
            local sign = plot:FindFirstChild("PlotSign")
            if sign then
                local minha
                pcall(function() minha = sign:FindFirstChild("YourBase") end)
                if not (minha and minha.Enabled) then
                    local parte
                    pcall(function()
                        parte = sign:IsA("BasePart") and sign
                            or sign:FindFirstChildWhichIsA("BasePart", true)
                    end)
                    if parte then
                        local d = (hrp.Position - parte.Position).Magnitude
                        if d < menorDist then menorDist, maisPerto = d, plot end
                    end
                end
            end
        end
        if not maisPerto then return nil end
        local alvo
        pcall(function()
            local sign = maisPerto:FindFirstChild("PlotSign")
            local sg = sign and sign:FindFirstChild("SurfaceGui")
            local fr = sg and sg:FindFirstChild("Frame")
            local lbl = fr and fr:FindFirstChild("TextLabel")
            if not lbl then return end
            local nick = lbl.Text:match("^(.-)'") or lbl.Text
            for _, p in ipairs(Players:GetPlayers()) do
                if p.DisplayName == nick or p.Name == nick then alvo = p; break end
            end
        end)
        return alvo
    end
    _G.SXE_APDonoMaisPerto = donoMaisPerto
    local spamRodando = false
    local function spamDonoBase(btn)
        if spamRodando then return end
        local alvo = donoMaisPerto()
        if not alvo then
            ShowNotification("SPAM OWNER", "No nearby base found")
            return
        end
        if alvo == LocalPlayer then
            ShowNotification("SPAM OWNER", "That is your own base")
            return
        end
        local semLista = protecaoSemLista()
        if semLista then
            ShowNotification("SPAM HELD",
                semLista .. " list not loaded - anti grief cannot check")
            return
        end
        if ehGoodBoy(alvo) then
            ShowNotification("PROTECTED", tostring(alvo.Name) .. " is " .. familiaDe(alvo))
            return
        end
        local algum = false
        for _, cmd in ipairs(ALL_COMMANDS) do
            if Config.APSpamFilter[cmd] ~= false then algum = true break end
        end
        if not algum then
            ShowNotification("SPAM OWNER", "No commands selected in Filter")
            return
        end
        spamRodando = true
        if btn then
            btn.Text = "Spamming..."
            btn.BackgroundColor3 = Theme.Accent
        end
        ShowNotification("SPAM OWNER", "Spamming " .. tostring(alvo.DisplayName))
        task.spawn(function()
            local ordem = {}
            for _, c in ipairs(Config.APSpamOrder or ALL_COMMANDS) do
                if Config.APSpamFilter[c] ~= false then ordem[#ordem + 1] = c end
            end
            local n = 0
            for i, cmd in ipairs(ordem) do
                if cmd == "jail" then
                    if jailComRetry(alvo) then n = n + 1 end
                else
                    local ok, res = pcall(runAdminCommand, alvo, cmd)
                    if ok and res then marcar(cmd, alvo); n = n + 1 end
                end
                local prox = ordem[i + 1]
                if prox then
                    if cmd == "rocket" and prox == "jail" then
                    else
                        task.wait(((Config.APSpamDelays and Config.APSpamDelays[cmd]) or 1)
                            + math.random() * 0.1)
                    end
                end
            end
            task.wait(0.3)
            spamRodando = false
            if btn and btn.Parent then
                btn.Text = "Spam Base Owner"
                btn.BackgroundColor3 = Theme.SoftButton
            end
            ShowNotification("SPAM OWNER", "Sent " .. n .. " cmds to " .. tostring(alvo.DisplayName))
        end)
    end
    _G.SXE_APSpamOwner = function() spamDonoBase(nil) end
    local apPanel, apBody, filtroPanel, filtroBody
    local linhas = {}
    local reconstruirFiltro
    local ICONES = {
        { icon = "\226\156\130\239\184\143", cmd = "ragdoll" },
        { icon = "\240\159\148\146", cmd = "jail" },
        { icon = "\240\159\154\128", cmd = "rocket" },
        { icon = "\240\159\142\136", cmd = "balloon" },
    }
    local W_ICONES = #ICONES * 38 - 4
    local TI_HOVER = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local TI_TOQUE = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local function petDoJogador(plr)
        local carregando, idx = false, nil
        pcall(function()
            carregando = plr:GetAttribute("Stealing") and true or false
            idx = plr:GetAttribute("StealingIndex")
        end)
        local nome, gen = nil, 0
        if carregando and idx ~= nil and tostring(idx) ~= "" then
            if _G.SXE_PetResolve then nome, gen = _G.SXE_PetResolve(idx) end
            if not nome then nome = tostring(idx) end
            local mut = plr:GetAttribute("StealingMutation")
            if type(mut) == "string" and mut ~= "" and mut ~= "None" then
                if mut == "Yin Yang" then mut = "YinYang" end
                nome = nome .. " [" .. mut .. "]"
            end
        end
        return carregando, nome, gen
    end
    _G.SXE_ProbePet = function(nick)
        for _, p in ipairs(Players:GetPlayers()) do
            if not nick or p.Name == nick or p.DisplayName == nick then
                local si = p:GetAttribute("StealingIndex")
                local nm, g = nil, 0
                if _G.SXE_PetResolve and si ~= nil then nm, g = _G.SXE_PetResolve(si) end
                print(("[PROBE] %s  Stealing=%s  StealingIndex=%s  -> nome=%s mps=%s"):format(
                    p.Name, tostring(p:GetAttribute("Stealing")),
                    tostring(si), tostring(nm), tostring(g)))
            end
        end
    end
    local function corPara(obj, cor)
        pcall(function()
            TweenService:Create(obj, TI_HOVER, { BackgroundColor3 = cor }):Play()
        end)
    end
    local fotoCache = {}
    local function pedirFoto(uid, img)
        local pronta = fotoCache[uid]
        if pronta then
            if img.Parent then img.Image = pronta end
            return
        end
        task.spawn(function()
            local ok, url = pcall(function()
                return Players:GetUserThumbnailAsync(uid,
                    Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
            end)
            if ok and url then
                fotoCache[uid] = url
                if img.Parent then img.Image = url end
            end
        end)
    end
    local function montarLinha(plr, idx)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, -4, 0, 48)
        row.BackgroundColor3 = Theme.Row
        row.BackgroundTransparency = 0.25
        row.BorderSizePixel = 0
        row.LayoutOrder = 10 + (idx or 0)
        row.Parent = apBody
        corner(row, 6)
        local comPet = false
        local function corBase()
            return comPet and Theme.RowPet or Theme.Row
        end
        row.MouseEnter:Connect(function()
            corPara(row, comPet and Theme.RowPetHover or Theme.RowHover)
        end)
        row.MouseLeave:Connect(function() corPara(row, corBase()) end)
        local foto = Instance.new("ImageLabel", row)
        foto.Size = UDim2.new(0, 34, 0, 34)
        foto.Position = UDim2.new(0, 7, 0.5, -17)
        foto.BackgroundColor3 = Theme.SurfaceHighlight
        foto.BorderSizePixel = 0
        foto.ScaleType = Enum.ScaleType.Crop
        corner(foto, 17)
        pedirFoto(plr.UserId, foto)
        local nome = Instance.new("TextLabel", row)
        nome.Size = UDim2.new(1, -370, 1, 0)
        nome.Position = UDim2.new(0, 48, 0, 0)
        nome.BackgroundTransparency = 1
        nome.Text = tostring(plr.DisplayName)
        nome.Font = Enum.Font.GothamBold
        nome.TextSize = 12
        nome.TextColor3 = Theme.Text
        nome.TextXAlignment = Enum.TextXAlignment.Left
        nome.TextTruncate = Enum.TextTruncate.AtEnd
        local item = Instance.new("TextLabel", row)
        item.Size = UDim2.new(0, 108, 1, 0)
        item.AnchorPoint = Vector2.new(1, 0)
        item.Position = UDim2.new(1, -214, 0, 0)
        item.BackgroundTransparency = 1
        item.Text = ""
        item.Font = Enum.Font.GothamMedium
        item.TextSize = 10
        item.TextColor3 = Theme.Dim
        item.TextXAlignment = Enum.TextXAlignment.Right
        item.TextTruncate = Enum.TextTruncate.AtEnd
        local sub = Instance.new("TextLabel", row)
        sub.Size = UDim2.new(0, 0, 0, 16)
        sub.Position = UDim2.new(0, 48, 0, 27)
        sub.BackgroundTransparency = 1
        sub.Text = ""
        sub.RichText = true
        sub.Font = Enum.Font.GothamMedium
        sub.TextSize = 11
        sub.TextColor3 = Theme.Dim
        sub.TextXAlignment = Enum.TextXAlignment.Left
        sub.TextTruncate = Enum.TextTruncate.AtEnd
        local cont = Instance.new("Frame", row)
        cont.Size = UDim2.new(0, W_ICONES, 1, 0)
        cont.AnchorPoint = Vector2.new(1, 0)
        cont.Position = UDim2.new(1, -4, 0, 0)
        cont.BackgroundTransparency = 1
        item.Position = UDim2.new(1, -(W_ICONES + 8), 0, 0)
        local function ajustarLinha()
            local W = row.AbsoluteSize.X
            if W <= 0 then return end
            local sobra = W - 48 - 8 - W_ICONES
            local wItem = 0
            if item.Text ~= "" then
                wItem = math.clamp(sobra - 70, 0, 108)
            end
            local wNome = math.max(0, sobra - wItem - 8)
            item.Size = UDim2.new(0, wItem, 1, 0)
            if sub.Text ~= "" then
                nome.Size = UDim2.new(0, wNome, 0, 26)
                nome.Position = UDim2.new(0, 48, 0, 3)
                sub.Size = UDim2.new(0, wNome, 0, 16)
            else
                nome.Size = UDim2.new(0, wNome, 1, 0)
                nome.Position = UDim2.new(0, 48, 0, 0)
                sub.Size = UDim2.new(0, 0, 0, 16)
            end
        end
        row:GetPropertyChangedSignal("AbsoluteSize"):Connect(ajustarLinha)
        task.defer(ajustarLinha)
        local ajAtual = nil
        local protegido = false
        local botoes = {}
        local function toque(obj, escala)
            local sc = escala
            if not sc then
                sc = Instance.new("UIScale")
                sc.Parent = obj
            end
            pcall(function()
                sc.Scale = 0.92
                TweenService:Create(sc, TI_TOQUE, { Scale = 1 }):Play()
            end)
            return sc
        end
        for i, def in ipairs(ICONES) do
            local b = Instance.new("TextButton", cont)
            b.Size = UDim2.new(0, 34, 0, 34)
            b.Position = UDim2.new(0, (i - 1) * 38, 0.5, -17)
            b.BackgroundColor3 = Theme.SurfaceHighlight
            b.BackgroundTransparency = 0.2
            b.BorderSizePixel = 0
            b.Text = def.icon
            b.TextSize = 17
            b.Font = Enum.Font.GothamBlack
            b.TextColor3 = Theme.Text
            b.AutoButtonColor = false
            corner(b, 7)
            local e = { b = b, cmd = def.cmd, base = Theme.SurfaceHighlight,
                        bloq = false, hover = false, escala = nil }
            botoes[#botoes + 1] = e
            b.MouseEnter:Connect(function()
                e.hover = true
                if not e.bloq then corPara(b, Theme.RowHover) end
            end)
            b.MouseLeave:Connect(function()
                e.hover = false
                corPara(b, e.base)
            end)
            b.MouseButton1Click:Connect(function()
                e.escala = toque(b, e.escala)
                if ajAtual then
                    ShowNotification("BLOCKED", tostring(plr.Name) .. " is using " .. ajAtual)
                    return
                end
                if protegido then
                    ShowNotification("PROTECTED", tostring(plr.Name) .. " is " .. familiaDe(plr))
                    return
                end
                if isOnCooldown(def.cmd) then return end
                if def.cmd == "balloon" and balloonPreso() then return end
                if runAdminCommand(plr, def.cmd) then marcar(def.cmd, plr) end
            end)
            if not btnCache[def.cmd] then btnCache[def.cmd] = {} end
            table.insert(btnCache[def.cmd], b)
        end
        local todos = Instance.new("TextButton", cont)
        todos.Size = UDim2.new(0, 44, 0, 34)
        todos.Position = UDim2.new(0, 4 * 38, 0.5, -17)
        todos.BackgroundColor3 = Theme.Accent
        todos.BorderSizePixel = 0
        todos.Text = "ALL"
        todos.TextSize = 11
        todos.Font = Enum.Font.GothamBlack
        todos.TextColor3 = Color3.new(1, 1, 1)
        todos.AutoButtonColor = false
        corner(todos, 7)
        local todosEscala
        todos.MouseEnter:Connect(function()
            if not (ajAtual or protegido) then corPara(todos, Theme.AccentLight) end
        end)
        todos.MouseLeave:Connect(function()
            corPara(todos, (ajAtual or protegido) and Theme.ToggleOff2 or Theme.Accent)
        end)
        todos.MouseButton1Click:Connect(function()
            todosEscala = toque(todos, todosEscala)
            if ajAtual then
                ShowNotification("BLOCKED", tostring(plr.Name) .. " is using " .. ajAtual)
                return
            end
            dispararTodos(plr)
        end)
        task.spawn(function()
            while row.Parent do
                local ok, aj = pcall(getPlayerAJ, plr)
                ajAtual = ok and aj or nil
                protegido = ehGoodBoy(plr)
                local sufixo = ""
                local cor = Theme.Text
                if ajAtual then
                    cor = AJ_COLORS[ajAtual] or Color3.fromRGB(255, 255, 100)
                    sufixo = "  [" .. ajAtual .. "]"
                elseif protegido then
                    cor = Theme.Green
                    sufixo = "  [" .. familiaDe(plr) .. "]"
                elseif _G.SXEIsBadBoy and _G.SXEIsBadBoy(plr) then
                    cor = Theme.Red
                end
                nome.TextColor3 = cor
                local txt = tostring(plr.DisplayName) .. sufixo
                if nome.Text ~= txt then nome.Text = txt end
                local carregando, petNome, petGen = petDoJogador(plr)
                local naMao = ""
                if not carregando then
                    pcall(function()
                        local ch = plr.Character
                        local t = ch and ch:FindFirstChildOfClass("Tool")
                        if t then naMao = tostring(t.Name) end
                    end)
                end
                local txtSub = ""
                if petNome then
                    local mps = (_G.SXE_fmtGen and _G.SXE_fmtGen(petGen))
                              or tostring(petGen)
                    txtSub = '<font color="#ffb0b8">' .. petNome ..
                             '</font>  <font color="#ff5c72">' .. mps .. '</font>'
                elseif carregando then
                    txtSub = '<font color="#ff5c72">carregando brainrot</font>'
                end
                if sub.Text ~= txtSub then
                    sub.Text = txtSub
                    ajustarLinha()
                end
                if comPet ~= carregando then
                    comPet = carregando
                    corPara(row, corBase())
                end
                if item.Text ~= naMao then
                    item.Text = naMao
                    ajustarLinha()
                end
                local travado = (ajAtual ~= nil) or protegido
                for _, e in ipairs(botoes) do
                    if e.b.Parent then
                        local cd = isOnCooldown(e.cmd)
                        local bal = (e.cmd == "balloon") and balloonPreso()
                        if travado then
                            e.bloq = true
                            e.base = Theme.ToggleOff2
                            e.b.TextTransparency = 0.5
                            e.b.TextColor3 = Theme.Dim
                        elseif cd or bal then
                            e.bloq = true
                            e.base = Theme.Error
                            e.b.TextTransparency = 0.35
                            e.b.TextColor3 = Theme.Dim
                        else
                            e.bloq = false
                            e.base = Theme.SurfaceHighlight
                            e.b.TextTransparency = 0
                            e.b.TextColor3 = Theme.Text
                        end
                        if not e.hover or e.bloq then
                            e.b.BackgroundColor3 = e.base
                        end
                    end
                end
                if todos.Parent then
                    todos.BackgroundColor3 = travado and Theme.ToggleOff2 or Theme.Accent
                    todos.TextTransparency = travado and 0.5 or 0
                end
                task.wait(0.5)
            end
        end)
        return row
    end
    local ultimaAssinatura = nil
    local function assinaturaJogadores()
        local ids = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then ids[#ids + 1] = p.UserId end
        end
        table.sort(ids)
        return table.concat(ids, ",")
    end
    local function recarregarLista(forcar)
        if not apBody then return end
        local ass = assinaturaJogadores()
        local vivas = 0
        for _, r in pairs(linhas) do
            if r and r.Parent then vivas = vivas + 1 end
        end
        local esperadas = (ass == "") and 0 or (select(2, ass:gsub(",", "")) + 1)
        if not forcar and ass == ultimaAssinatura and vivas == esperadas then return end
        ultimaAssinatura = ass
        for uid, r in pairs(linhas) do
            if r and r.Parent then pcall(function() r:Destroy() end) end
            linhas[uid] = nil
        end
        local i = 0
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                i = i + 1
                local ok, r = pcall(montarLinha, plr, i)
                if ok and r then linhas[plr.UserId] = r end
            end
        end
    end
    local function montarLinhaFiltro(cmd, idx)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, -4, 0, 30)
        row.BackgroundColor3 = Theme.Row
        row.BackgroundTransparency = 0.35
        row.BorderSizePixel = 0
        row.LayoutOrder = idx
        row.Parent = filtroBody
        corner(row, 5)
        local sobe = Instance.new("TextButton", row)
        sobe.Size = UDim2.new(0, 16, 0, 22)
        sobe.Position = UDim2.new(0, 4, 0.5, -11)
        sobe.BackgroundTransparency = 1
        sobe.Text = "\226\150\178"
        sobe.TextSize = 10
        sobe.Font = Enum.Font.GothamBold
        sobe.TextColor3 = Theme.AccentLight
        local desce = Instance.new("TextButton", row)
        desce.Size = UDim2.new(0, 16, 0, 22)
        desce.Position = UDim2.new(0, 21, 0.5, -11)
        desce.BackgroundTransparency = 1
        desce.Text = "\226\150\188"
        desce.TextSize = 10
        desce.Font = Enum.Font.GothamBold
        desce.TextColor3 = Theme.AccentLight
        local lbl = Instance.new("TextLabel", row)
        lbl.Size = UDim2.new(0, 92, 1, 0)
        lbl.Position = UDim2.new(0, 40, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = CMD_LABELS[cmd] or cmd
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 11
        lbl.TextColor3 = Theme.Text
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        local menos = Instance.new("TextButton", row)
        menos.Size = UDim2.new(0, 18, 0, 20)
        menos.Position = UDim2.new(0, 136, 0.5, -10)
        menos.BackgroundColor3 = Theme.SoftButton
        menos.BorderSizePixel = 0
        menos.Text = "-"
        menos.TextSize = 13
        menos.Font = Enum.Font.GothamBold
        menos.TextColor3 = Theme.AccentLight
        corner(menos, 4)
        local val = Instance.new("TextLabel", row)
        val.Size = UDim2.new(0, 38, 1, 0)
        val.Position = UDim2.new(0, 157, 0, 0)
        val.BackgroundTransparency = 1
        val.Font = Enum.Font.GothamBold
        val.TextSize = 11
        val.TextColor3 = Theme.AccentLight
        local mais = Instance.new("TextButton", row)
        mais.Size = UDim2.new(0, 18, 0, 20)
        mais.Position = UDim2.new(0, 197, 0.5, -10)
        mais.BackgroundColor3 = Theme.SoftButton
        mais.BorderSizePixel = 0
        mais.Text = "+"
        mais.TextSize = 13
        mais.Font = Enum.Font.GothamBold
        mais.TextColor3 = Theme.AccentLight
        corner(mais, 4)
        local liga = Instance.new("TextButton", row)
        liga.Size = UDim2.new(0, 44, 0, 22)
        liga.AnchorPoint = Vector2.new(1, 0)
        liga.Position = UDim2.new(1, -6, 0.5, -11)
        liga.BorderSizePixel = 0
        liga.TextSize = 10
        liga.Font = Enum.Font.GothamBold
        liga.TextColor3 = Color3.new(1, 1, 1)
        liga.AutoButtonColor = false
        corner(liga, 5)
        local function pintar()
            val.Text = string.format("%.1fs", (Config.APSpamDelays and Config.APSpamDelays[cmd]) or 1)
            local on = Config.APSpamFilter[cmd] ~= false
            HX.paint(liga, on)
            liga.Text = on and "ON" or "OFF"
        end
        pintar()
        menos.MouseButton1Click:Connect(function()
            Config.APSpamDelays[cmd] = math.clamp(
                (tonumber(Config.APSpamDelays[cmd]) or 1) - 0.1, 0.1, 5)
            pintar(); pcall(SaveConfig)
        end)
        mais.MouseButton1Click:Connect(function()
            Config.APSpamDelays[cmd] = math.clamp(
                (tonumber(Config.APSpamDelays[cmd]) or 1) + 0.1, 0.1, 5)
            pintar(); pcall(SaveConfig)
        end)
        liga.MouseButton1Click:Connect(function()
            Config.APSpamFilter[cmd] = not (Config.APSpamFilter[cmd] ~= false)
            pintar(); pcall(SaveConfig)
        end)
        local function mover(d)
            local ord = Config.APSpamOrder
            for i, c in ipairs(ord) do
                if c == cmd then
                    local j = i + d
                    if j >= 1 and j <= #ord then
                        ord[i], ord[j] = ord[j], ord[i]
                        pcall(SaveConfig)
                        if reconstruirFiltro then reconstruirFiltro() end
                    end
                    return
                end
            end
        end
        sobe.MouseButton1Click:Connect(function() mover(-1) end)
        desce.MouseButton1Click:Connect(function() mover(1) end)
    end
    reconstruirFiltro = function()
        if not filtroBody then return end
        for _, c in ipairs(filtroBody:GetChildren()) do
            if c:IsA("Frame") and c.LayoutOrder >= 0 then
                pcall(function() c:Destroy() end)
            end
        end
        for i, cmd in ipairs(Config.APSpamOrder) do
            pcall(montarLinhaFiltro, cmd, i)
        end
    end
    local function montarPaineis()
        if apPanel then return end
        apPanel, apBody = makeQuickPanel("AP Panel",
            UDim2.fromOffset(520, 400), UDim2.fromOffset(120, 120),
            "APPanel", true,
            function()
                if apPanel then
                    apPanel.Visible = false
                    Config.APPanelVisible = false
                    pcall(SaveConfig)
                end
            end)
        apPanel.Visible = Config.APPanelVisible ~= false
        task.defer(function()
            applySavedPosition("APPanel", apPanel)
            UI.SXE_EncaixarPainel(apPanel)
        end)
        filtroPanel, filtroBody = makeQuickPanel("ADM Settings",
            UDim2.fromOffset(300, 420), UDim2.fromOffset(570, 120),
            "APFilter", true,
            function()
                if filtroPanel then
                    filtroPanel.Visible = false
                    Config.APFilterVisible = false
                    pcall(SaveConfig)
                end
            end)
        filtroPanel.Visible = Config.APFilterVisible == true
        task.defer(function()
            applySavedPosition("APFilter", filtroPanel)
            UI.SXE_EncaixarPainel(filtroPanel)
        end)
        pcall(function()
            local cam = Workspace.CurrentCamera
            if not cam then return end
            cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
                UI.SXE_EncaixarPainel(apPanel)
                UI.SXE_EncaixarPainel(filtroPanel)
            end)
        end)
        do
            local cab = HX.lbl(filtroBody, "ANTI GRIEF",
                               UDim2.new(1, -8, 0, 16), Theme.Dim, -3)
            cab.TextXAlignment = Enum.TextXAlignment.Center
            local linha = HX.row(filtroBody, 30, -2)
            local fB = HX.btn(linha, "Fmly Anti Grief",
                              UDim2.new(0.5, -3, 1, 0)); fB.LayoutOrder = 1
            local sB = HX.btn(linha, "Son Anti Grief",
                              UDim2.new(0.5, -3, 1, 0)); sB.LayoutOrder = 2
            local aviso = HX.lbl(filtroBody, "",
                                 UDim2.new(1, -8, 0, 28), Theme.Dim, -1)
            aviso.TextWrapped = true
            aviso.TextSize = 10
            local function pintarAG()
                local f = Config.DontGriefFMLY ~= false
                local n = Config.DontGriefSON ~= false
                fB.Text = "Fmly Anti Grief: " .. (f and "ON" or "OFF")
                HX.paint(fB, f)
                fB.TextColor3 = f and Color3.new(0, 0, 0) or Theme.Text
                sB.Text = "Son Anti Grief: " .. (n and "ON" or "OFF")
                HX.paint(sB, n)
                sB.TextColor3 = n and Color3.new(0, 0, 0) or Theme.Text
                local alvos = { "BadBoy", "SonBad" }
                if not f then table.insert(alvos, "FMLY") end
                if not n then table.insert(alvos, "SonGood") end
                aviso.Text = "Grifavel agora: " .. table.concat(alvos, ", ")
            end
            fB.MouseButton1Click:Connect(function()
                if _G.SXE_DontGriefFMLY then
                    _G.SXE_DontGriefFMLY(not (Config.DontGriefFMLY ~= false))
                end
                pintarAG()
            end)
            sB.MouseButton1Click:Connect(function()
                if _G.SXE_DontGriefSON then
                    _G.SXE_DontGriefSON(not (Config.DontGriefSON ~= false))
                end
                pintarAG()
            end)
            pintarAG()
        end
        local spamBtn
        spamBtn = makeQuickButton(apBody, "Spam Base Owner", function()
            spamDonoBase(spamBtn)
        end, Theme.SoftButton)
        spamBtn.LayoutOrder = 1
        local rTog = HX.row(apBody, 28, 2)
        local proxBtn = HX.btn(rTog, "Proximity: OFF",
                               UDim2.new(0.5, -3, 1, 0)); proxBtn.LayoutOrder = 1
        local ctaBtn  = HX.btn(rTog, "Click to AP: OFF",
                               UDim2.new(0.5, -3, 1, 0)); ctaBtn.LayoutOrder = 2
        local function pintarAP()
            local pOn = Config.ProximityAP == true
            local cOn = Config.ClickToAP == true
            proxBtn.Text = "Proximity: " .. (pOn and "ON" or "OFF")
            HX.paint(proxBtn, pOn)
            proxBtn.TextColor3 = pOn and Color3.new(0, 0, 0) or Theme.Text
            ctaBtn.Text = "Click to AP: " .. (cOn and "ON" or "OFF")
            HX.paint(ctaBtn, cOn)
            ctaBtn.TextColor3 = cOn and Color3.new(0, 0, 0) or Theme.Text
        end
        _G.SXE_SyncAPBtns = function() pcall(pintarAP) end
        pintarAP()
        proxBtn.MouseButton1Click:Connect(function()
            if _G.SXE_ProximityAP then
                task.spawn(function()
                    pcall(_G.SXE_ProximityAP, not (Config.ProximityAP == true))
                end)
            end
        end)
        ctaBtn.MouseButton1Click:Connect(function()
            if _G.SXE_ClickToAP then
                task.spawn(function()
                    pcall(_G.SXE_ClickToAP, not (Config.ClickToAP == true))
                end)
            end
        end)
        local filtroBtn = makeQuickButton(apBody, "ADM Settings", function()
            filtroPanel.Visible = not filtroPanel.Visible
            Config.APFilterVisible = filtroPanel.Visible
            pcall(SaveConfig)
            if filtroPanel.Visible then reconstruirFiltro() end
        end, Theme.SoftAccent)
        filtroBtn.LayoutOrder = 3
        local resetBtn = makeQuickButton(filtroBody, "RESET PRIORITY", function()
            Config.APSpamOrder = {"balloon","rocket","jail","inverse","jumpscare",
                                  "morph","nightvision","ragdoll","tiny"}
            for _, c in ipairs(ALL_COMMANDS) do Config.APSpamDelays[c] = 1.0 end
            pcall(SaveConfig)
            reconstruirFiltro()
            ShowNotification("ADM SETTINGS", "Priorities reset to default")
        end, Theme.SoftButton)
        resetBtn.LayoutOrder = 999
        recarregarLista(true)
        reconstruirFiltro()
        Players.PlayerAdded:Connect(function()
            task.delay(1, function() if apPanel and apPanel.Visible then recarregarLista() end end)
        end)
        Players.PlayerRemoving:Connect(function(plr)
            if plr then
                ballooned[plr.UserId] = nil
                pintarBotoesBalloon()
            end
            task.delay(0.5, function() if apPanel and apPanel.Visible then recarregarLista() end end)
        end)
        task.spawn(function()
            while apPanel and apPanel.Parent do
                task.wait(1)
                if apPanel.Visible then pcall(recarregarLista) end
            end
        end)
    end
    _G.SXE_ToggleAPPanel = function()
        montarPaineis()
        if not apPanel then return end
        apPanel.Visible = not apPanel.Visible
        Config.APPanelVisible = apPanel.Visible
        pcall(SaveConfig)
        if apPanel.Visible then recarregarLista() end
    end
    if Config.APPanelVisible ~= false then
        task.spawn(function()
            task.wait(3)
            pcall(montarPaineis)
        end)
    end
end
task.spawn(function()
    task.wait(2)
    pcall(function()
        local modo = tostring(Config.MobileButton or "auto"):lower()
        local mostrar
        if modo == "on" then
            mostrar = true
        elseif modo == "off" then
            mostrar = false
        else
            mostrar = UI.SXE_EhMobile()
        end
        if not mostrar then return end
        local velho = _G.SXEBuscaGui("C0braExtrasMobileButton")
        if velho then velho:Destroy() end
        local sg = Instance.new("ScreenGui")
        sg.Name = "C0braExtrasMobileButton"
        sg.ResetOnSpawn = false
        sg.IgnoreGuiInset = true
        sg.DisplayOrder = 999999
        sg.Parent = _G.SXEGuiRoot()
        local b = Instance.new("TextButton")
        b.Size = UDim2.fromOffset(58, 58)
        local sv = Config.MobileBtnPos
        if type(sv) == "table" and sv.x and sv.y then
            b.Position = UDim2.fromOffset(sv.x, sv.y)
        else
            b.Position = UDim2.new(0, 14, 0.5, -29)
        end
        b.BackgroundColor3 = Theme.Background
        b.BackgroundTransparency = 0.06
        b.BorderSizePixel = 0
        b.AutoButtonColor = false
        b.Text = "EX"
        b.Font = Enum.Font.GothamBlack
        b.TextSize = 24
        b.TextColor3 = Theme.AccentLight
        b.Parent = sg
        corner(b, 29)
        local st = Instance.new("UIStroke", b)
        st.Color = Theme.Accent
        st.Thickness = 2
        st.Transparency = 0.1
        local arrastando, moveu, ini, iniBtn = false, false, nil, nil
        b.InputBegan:Connect(function(i)
            if i.UserInputType ~= Enum.UserInputType.Touch
               and i.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
            arrastando, moveu = true, false
            ini = i.Position
            iniBtn = b.Position
            st.Color = Theme.AccentLight
        end)
        UIS.InputChanged:Connect(function(i)
            if not arrastando then return end
            if i.UserInputType ~= Enum.UserInputType.Touch
               and i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
            local dx = i.Position.X - ini.X
            local dy = i.Position.Y - ini.Y
            if math.abs(dx) > 8 or math.abs(dy) > 8 then moveu = true end
            if moveu then
                b.Position = UDim2.fromOffset(
                    iniBtn.X.Offset + dx, iniBtn.Y.Offset + dy)
            end
        end)
        local tocouEm = 0
        UIS.InputEnded:Connect(function(i)
            if not arrastando then return end
            if i.UserInputType ~= Enum.UserInputType.Touch
               and i.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
            arrastando = false
            st.Color = Theme.Accent
            if moveu then
                Config.MobileBtnPos = { x = b.Position.X.Offset, y = b.Position.Y.Offset }
                pcall(SaveConfig)
                return
            end
            local dur = os.clock() - tocouEm
            if dur >= 0.4 then
                local raiz = gui
                if raiz then raiz.Visible = not raiz.Visible end
            else
                if UI.SXE_ToggleConfigMenu then pcall(UI.SXE_ToggleConfigMenu) end
            end
        end)
        b.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.Touch
               or i.UserInputType == Enum.UserInputType.MouseButton1 then
                tocouEm = os.clock()
            end
        end)
        UI.SXE_MobileBtn = b
    end)
end)
if setfpscap then
    pcall(setfpscap, math.huge)
end
moduleState.Show=function() if gui and gui.Parent then gui.Visible=true end end
moduleState.Config=Config
moduleState.SaveConfig=SaveConfig
moduleState.UI=UI
end
local ok,err=xpcall(initialize,debug.traceback)
if not ok then
    _G.C0braModules[ModuleName]=nil
    warn('[c0bra.wtf '..ModuleName..'] '..tostring(err))
end