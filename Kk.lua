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
    ["Silver"] = Color3.fromRGB(190, 190, 190),
    ["White"] = Color3.fromRGB(245, 245, 245),
    ["Ash"] = Color3.fromRGB(135, 135, 135),
    ["Graphite"] = Color3.fromRGB(65, 65, 65),
}

currentColorTheme = "Silver"
selectedColor = COLOR_THEMES["Silver"]

function getThemeColor() return selectedColor end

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
                if child.Color == Color3.fromRGB(64, 64, 64) then child.Color = color end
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
    headColor = Color3.fromRGB(0, 0, 0),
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

local function applyHeadlessKorblox(char)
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
    local ReplicatedStorageS = game:GetService("ReplicatedStorage")

    local DEFAULT_RADIUS, DEFAULT_DURATION, DEFAULT_DELAY = 70, 1.3, 0.02
    local LIST_MAX_AGE, LIST_EMPTY_AGE, LIST_DIRTY_AGE = 1, 0.05, 0.02
    local LEASH_FACTOR = 1.15
    local MAX_SKIP = 0.35
    local FLASH_TIME = 0.15
    local PAUSE_TIMEOUT = 2.2

    local STATES = {
        idle = {fill = 0}, searching = {fill = 0},
        stolen = {fill = 1}, missed = {fill = 0},
    }

    local Scan = {
        generation = 0, busy = false, busySince = 0, confirming = false,
        nextPrefetch = 0, cooldownUntil = 0,
        list = {}, listAt = 0, dirty = true,
        watchRoot = nil, watch = {},
        callbacks = setmetatable({}, {__mode = "k"}),
        skip = setmetatable({}, {__mode = "k"}),
        fails = setmetatable({}, {__mode = "k"}),
        holdOrig = setmetatable({}, {__mode = "k"}),
    }
    local ui = {state = nil, flashUntil = 0}
    local stealRemote = nil

    local function number(value, minimum, maximum, fallback)
        local n = tonumber(value)
        if not n or n ~= n then n = fallback end
        return math.clamp(n, minimum, maximum)
    end

    local function getRootS(character)
        return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso"))
    end

    local function isCarrying()
        return LP:GetAttribute("Stealing") == true
    end

    local function canAct(humanoid)
        if not humanoid or humanoid.Health <= 0 then return false end
        if antiRagdollMode == "on" then return true end
        local ok, ragdolled = pcall(_isRagdollState, humanoid)
        return ok and not ragdolled
    end

    local function showState(state, force)
        if ui.state == state and not force then return end
        ui.state = state
        local info = STATES[state]
        local fill = progressFill
        if fill and fill.Parent then setProgressTarget(info.fill or 0) end
        local label = progressPct
        if label and label.Parent then label.Text = "0%" end
    end

    local function showProgress(progress)
        if ui.state ~= "stealing" then ui.state = "stealing" end
        local fill = progressFill
        if fill and fill.Parent then setProgressTarget(progress) end
        local label = progressPct
        if label and label.Parent then
            label.Text = math.floor(progress * 100) .. "%"
        end
    end

    local function flash(state)
        ui.flashUntil = os.clock() + FLASH_TIME
        showState(state, true)
    end

    local function cancelCurrent()
        Scan.generation = Scan.generation + 1
        Scan.busy = false
        Scan.confirming = false
        ui.flashUntil = 0
        showState("idle", true)
    end

    local function unwatchPlots()
        for _, connection in ipairs(Scan.watch) do pcall(function() connection:Disconnect() end) end
        Scan.watch = {}
        Scan.watchRoot = nil
    end

    local function watchPlots(plotsRoot)
        if Scan.watchRoot == plotsRoot then return end
        unwatchPlots()
        Scan.watchRoot = plotsRoot
        local function onChange(instance)
            if instance:IsA("ProximityPrompt") or instance.Name == "PromptAttachment"
                or instance.Name == "AnimalPodiums" or instance.Name == "Spawn" then
                Scan.dirty = true
            end
        end
        local function markDirty() Scan.dirty = true end
        Scan.watch[#Scan.watch + 1] = hubConnect(plotsRoot.DescendantAdded, onChange)
        Scan.watch[#Scan.watch + 1] = hubConnect(plotsRoot.DescendantRemoving, onChange)
        Scan.watch[#Scan.watch + 1] = hubConnect(plotsRoot.ChildAdded, markDirty)
        Scan.watch[#Scan.watch + 1] = hubConnect(plotsRoot.ChildRemoved, markDirty)
    end

    local function isMyPlot(plot)
        local sign = plot and plot:FindFirstChild("PlotSign")
        local yourBase = sign and sign:FindFirstChild("YourBase")
        return yourBase ~= nil and yourBase:IsA("BillboardGui") and yourBase.Enabled == true
    end

    local function rebuildPromptList()
        local prompts, seen = {}, {}
        local plotsRoot = Workspace:FindFirstChild("Plots")
        if plotsRoot then
            watchPlots(plotsRoot)
            for _, plot in ipairs(plotsRoot:GetChildren()) do
                if not isMyPlot(plot) then
                    local podiums = plot:FindFirstChild("AnimalPodiums")
                    if podiums then
                        for _, podium in ipairs(podiums:GetChildren()) do
                            local base = podium:FindFirstChild("Base")
                            local spawnPart = base and base:FindFirstChild("Spawn")
                            local attachment = spawnPart and spawnPart:FindFirstChild("PromptAttachment")
                            if attachment then
                                for _, prompt in ipairs(attachment:GetChildren()) do
                                    if prompt:IsA("ProximityPrompt") and not seen[prompt] then
                                        seen[prompt] = true
                                        prompts[#prompts + 1] = {prompt = prompt, part = spawnPart, name = podium.Name}
                                    end
                                end
                            end
                        end
                    end
                end
            end
        else
            unwatchPlots()
        end
        Scan.list = prompts
        Scan.listAt = os.clock()
        Scan.dirty = false
    end

    local function findNearestPromptS(root, now)
        local age = now - Scan.listAt
        if (Scan.dirty and age > LIST_DIRTY_AGE) or age > (#Scan.list == 0 and LIST_EMPTY_AGE or LIST_MAX_AGE) then
            rebuildPromptList()
        end
        local radius = math.min(
            number(Steal.StealRadius, 0.5, 500, DEFAULT_RADIUS),
            number(Steal.TriggerRadius, 1, 100, 14)
        )
        local origin = root.Position
        local best, bestName, bestPart, bestDistance = nil, nil, nil, math.huge
        for _, entry in ipairs(Scan.list) do
            local prompt, part = entry.prompt, entry.part
            if prompt.Parent and part.Parent and prompt.Enabled then
                local blockedUntil = Scan.skip[prompt]
                if not blockedUntil or blockedUntil <= now then
                    local distance = (part.Position - origin).Magnitude
                    if distance <= radius and distance < bestDistance
                        and string.lower(tostring(prompt.ActionText or "")):find("steal", 1, true) then
                        best, bestName, bestPart, bestDistance = prompt, entry.name, part, distance
                    end
                end
            end
        end
        return best, bestName, bestPart
    end

    local function getCallbacks(prompt)
        local cached = Scan.callbacks[prompt]
        if cached then return cached end
        local data = {hold = {}, trigger = {}}
        if type(getconnections) == "function" then
            local function collect(signal, out)
                local ok, connections = pcall(getconnections, signal)
                if not ok or type(connections) ~= "table" then return end
                for _, connection in ipairs(connections) do
                    local okFn, callback = pcall(function() return connection.Function end)
                    if okFn and type(callback) == "function" then out[#out + 1] = callback end
                end
            end
            collect(prompt.PromptButtonHoldBegan, data.hold)
            collect(prompt.Triggered, data.trigger)
        end
        Scan.callbacks[prompt] = data
        return data
    end

    local function holdDurationOf(prompt)
        local original = Scan.holdOrig[prompt]
        if original == nil then
            local ok, value = pcall(function() return prompt.HoldDuration end)
            original = (ok and type(value) == "number") and value or 0
            Scan.holdOrig[prompt] = original
        end
        return original
    end

    local function prefetchPrompts(root, now)
        if now < Scan.nextPrefetch then return end
        Scan.nextPrefetch = now + 0.05
        local reach = number(Steal.StealRadius, 0.5, 500, DEFAULT_RADIUS) * LEASH_FACTOR
        local warmed = 0
        for _, entry in ipairs(Scan.list) do
            local prompt, part = entry.prompt, entry.part
            if not Scan.callbacks[prompt] and prompt.Parent and part.Parent
                and (part.Position - root.Position).Magnitude <= reach then
                getCallbacks(prompt)
                holdDurationOf(prompt)
                warmed = warmed + 1
                if warmed >= 4 then return end
            end
        end
    end

    local function fireAll(callbacks)
        for _, callback in ipairs(callbacks) do hubSpawn(callback) end
    end

    local function getStealRemote()
        if stealRemote and stealRemote.Parent then return stealRemote end
        local found = ReplicatedStorageS:FindFirstChild("StealAnimal")
        stealRemote = (found and found:IsA("RemoteEvent")) and found or nil
        return stealRemote
    end

    local function fireSteal(prompt, callbacks, podiumName, attempt)
        local methods = {}
        if #callbacks.trigger > 0 then
            methods[#methods + 1] = function()
                fireAll(callbacks.trigger)
                return true
            end
        end
        if type(fireproximityprompt) == "function" then
            methods[#methods + 1] = function() return pcall(fireproximityprompt, prompt) end
        end
        local remote = podiumName and getStealRemote()
        if remote then
            methods[#methods + 1] = function() return pcall(function() remote:FireServer(podiumName) end) end
        end
        methods[#methods + 1] = function()
            return pcall(function() prompt:InputHoldBegin(); prompt:InputHoldEnd() end)
        end
        return methods[((attempt - 1) % #methods) + 1]()
    end

    local function confirmSteal(prompt, generation, timeout)
        local deadline = os.clock() + timeout
        repeat
            if isCarrying() or not prompt.Parent or not prompt.Enabled then return true end
            if generation ~= Scan.generation then return false end
            RunService.Heartbeat:Wait()
        until os.clock() >= deadline
        return isCarrying() or not prompt.Parent or not prompt.Enabled
    end

    local startNext

    local function beginSteal(prompt, podiumName, part)
        if Scan.busy or Scan.confirming or not prompt.Parent or not prompt.Enabled then return end
        Scan.busy = true
        Scan.busySince = os.clock()
        Scan.generation = Scan.generation + 1
        local generation = Scan.generation
        ui.flashUntil = 0
        showProgress(0)

        hubSpawn(function()
            local outcome = "aborted"
            local callbacks = getCallbacks(prompt)
            local duration = number(Steal.StealDuration, 0.05, 30, DEFAULT_DURATION)
            local origHold = holdDurationOf(prompt)
            if origHold >= 0.05 and origHold < duration then duration = origHold end
            local leash = number(Steal.StealRadius, 0.5, 500, DEFAULT_RADIUS) * LEASH_FACTOR
            local started = os.clock()
            local stopTime = 0.96
            local stopRadius = number(autoGrabSetDelayRadius, 0.5, 100, 9)
            local stopAt = Steal.Mode == "NX2" and 0.80 or 0.90
            local reachedPause = false

            local function alive()
                return generation == Scan.generation and Steal.AutoStealEnabled
                    and prompt.Parent ~= nil and prompt.Enabled
            end

            pcall(function()
                pcall(function() prompt.HoldDuration = 0 end)
                fireAll(callbacks.hold)

                while alive() and os.clock() - started < stopTime do
                    local character = LP.Character
                    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                    local root = getRootS(character)
                    if not (humanoid and root and part.Parent and canAct(humanoid)) then break end
                    if isCarrying() then
                        outcome = "fired"
                        break
                    end
                    local distance = (root.Position - part.Position).Magnitude
                    if distance > leash then break end
                    showProgress(math.clamp((os.clock() - started) / duration, 0, stopAt))
                    RunService.Heartbeat:Wait()
                end

                if outcome ~= "fired" and alive() then
                    showProgress(stopAt)
                    local waitStarted = os.clock()
                    while alive() and os.clock() - waitStarted <= PAUSE_TIMEOUT do
                        local character = LP.Character
                        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                        local root = getRootS(character)
                        if not (humanoid and root and part.Parent and canAct(humanoid)) then break end
                        if isCarrying() then
                            outcome = "fired"
                            break
                        end
                        local distance = (root.Position - part.Position).Magnitude
                        if distance > leash then break end
                        if distance <= stopRadius then
                            reachedPause = true
                            break
                        end
                        RunService.Heartbeat:Wait()
                    end
                end

                if outcome ~= "fired" and reachedPause and alive() then
                    local finalStarted = os.clock()
                    local finalDuration = math.max(duration - stopTime, 0.05)
                    while alive() do
                        local character = LP.Character
                        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                        local root = getRootS(character)
                        if not (humanoid and root and part.Parent and canAct(humanoid)) then break end
                        if isCarrying() then
                            outcome = "fired"
                            break
                        end
                        local distance = (root.Position - part.Position).Magnitude
                        if distance > leash then break end
                        local finalProgress = math.clamp((os.clock() - finalStarted) / finalDuration, 0, 1)
                        showProgress(stopAt + finalProgress * (1 - stopAt))
                        if finalProgress >= 1 then
                            outcome = fireSteal(prompt, callbacks, podiumName, 1) and "fired" or "missed"
                            break
                        end
                        RunService.Heartbeat:Wait()
                    end
                end
            end)

            local delay = number(Steal.StealDelay, 0.03, 5, DEFAULT_DELAY)

            if outcome == "fired" then
                local pingS = 0.1
                local okP, seconds = pcall(function() return LP:GetNetworkPing() end)
                if okP and tonumber(seconds) and tonumber(seconds) > 0 then pingS = tonumber(seconds) end
                local gap = math.clamp(pingS * 0.6 + 0.015, 0.035, 0.1)
                Scan.skip[prompt] = os.clock() + gap * 3 + delay
                Scan.confirming = true
                hubSpawn(function()
                    local okConfirm, confirmed = pcall(function()
                        local result = confirmSteal(prompt, generation, gap)
                        local retries = 0
                        while not result and retries < 3 and Steal.AutoStealEnabled and generation == Scan.generation do
                            retries = retries + 1
                            if not fireSteal(prompt, callbacks, podiumName, retries + 1) then break end
                            result = confirmSteal(prompt, generation, gap)
                        end
                        return result
                    end)
                    if generation ~= Scan.generation then return end
                    if not okConfirm then confirmed = false end
                    local t = os.clock()
                    if confirmed then
                        Scan.fails[prompt] = nil
                        Scan.callbacks[prompt] = nil
                        Scan.skip[prompt] = t + delay
                        Scan.dirty = true
                        if Steal.AutoStealEnabled and not Scan.busy then flash("stolen") end
                    else
                        local fails = (Scan.fails[prompt] or 0) + 1
                        Scan.fails[prompt] = fails
                        Scan.callbacks[prompt] = nil
                        Scan.skip[prompt] = t + math.min(delay * (2 ^ (fails - 1)), MAX_SKIP)
                        if Steal.AutoStealEnabled and not Scan.busy then flash("missed") end
                    end
                    Scan.confirming = false
                    if Steal.AutoStealEnabled and not isCarrying() and startNext then
                        pcall(startNext, os.clock())
                    end
                end)
                if generation ~= Scan.generation then return end
                Scan.busy = false
                Scan.cooldownUntil = os.clock()
                showState("searching", true)
                return
            end

            local now = os.clock()
            if outcome == "missed" then
                local fails = (Scan.fails[prompt] or 0) + 1
                Scan.fails[prompt] = fails
                Scan.skip[prompt] = now + math.min(delay * (2 ^ (fails - 1)), MAX_SKIP)
            else
                Scan.skip[prompt] = now + delay
            end

            if generation ~= Scan.generation then return end
            Scan.busy = false
            Scan.cooldownUntil = 0
            if outcome == "missed" then
                flash("missed")
            else
                showState("searching", true)
            end
            if Steal.AutoStealEnabled and not isCarrying() and startNext then
                task.defer(function() pcall(startNext, os.clock()) end)
            end
        end)
    end

    local function tryStart(now)
        local character = LP.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local root = getRootS(character)
        if not (humanoid and root and canAct(humanoid)) then return false end
        local ok, prompt, name, part = pcall(findNearestPromptS, root, now)
        if ok then pcall(prefetchPrompts, root, now) end
        if ok and prompt then
            beginSteal(prompt, name, part)
            return true
        end
        return false
    end

    local function step()
        if not Steal.AutoStealEnabled or Scan.confirming or isCarrying() then return end
        local now = os.clock()

        if Scan.busy then
            local timeout = math.max(3.5, number(Steal.StealDuration, 0.05, 30, DEFAULT_DURATION) + PAUSE_TIMEOUT + 1.5)
            if now - Scan.busySince > timeout then cancelCurrent() end
            return
        end
        if now < Scan.cooldownUntil then return end

        if not tryStart(now) and now >= ui.flashUntil then showState("searching") end
    end

    startNext = function(now)
        if not Steal.AutoStealEnabled or Scan.busy or Scan.confirming or isCarrying() then return end
        tryStart(now)
    end

    function resetAutoStealState()
        cancelCurrent()
        Scan.cooldownUntil = 0
        Scan.dirty = true
    end

    function startAutoSteal()
        Steal.AutoStealEnabled = true
        CONFIG.AUTO_STEAL_ENABLED = true
        Steal.StealRadius = CONFIG.STEAL_RANGE
        cancelCurrent()
        Scan.cooldownUntil, Scan.dirty = 0, true
        if Conns.autoSteal then pcall(function() Conns.autoSteal:Disconnect() end) end
        if Conns.autoStealCarry then pcall(function() Conns.autoStealCarry:Disconnect() end) end
        Conns.autoStealCarry = hubConnect(LP:GetAttributeChangedSignal("Stealing"), function()
            if not Steal.AutoStealEnabled or isCarrying() then return end
            Scan.dirty = true
            task.defer(startNext, os.clock())
        end)
        Conns.autoSteal = hubConnect(RunService.Heartbeat, function()
            pcall(step)
        end)
        return true
    end

    function stopAutoSteal()
        Steal.AutoStealEnabled = false
        CONFIG.AUTO_STEAL_ENABLED = false
        cancelCurrent()
        if Conns.autoSteal then pcall(function() Conns.autoSteal:Disconnect() end); Conns.autoSteal = nil end
        if Conns.autoStealCarry then pcall(function() Conns.autoStealCarry:Disconnect() end); Conns.autoStealCarry = nil end
        unwatchPlots()
        Scan.list, Scan.listAt, Scan.dirty = {}, 0, true
        Scan.callbacks = setmetatable({}, {__mode = "k"})
        Scan.skip = setmetatable({}, {__mode = "k"})
        Scan.fails = setmetatable({}, {__mode = "k"})
        Scan.holdOrig = setmetatable({}, {__mode = "k"})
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
        currentFill.BackgroundColor3 = (v > 0) and Color3.fromRGB(75, 75, 75) or Color3.fromRGB(24, 24, 24)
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
ESPState.ESPColor = getThemeColor() or Color3.fromRGB(97, 97, 97)
ESPState.ESPEnabled = espEnabled
ESPState.ESPShowBox = espBoxEnabled
ESPState.ESPShowTracer = espLineEnabled
    do
        ESPState.ESPColor = getThemeColor() or Color3.fromRGB(97, 97, 97)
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
            offscreen.TextStrokeColor3 = Color3.fromRGB(77, 77, 77)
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
    if fn then pcall(fn, accent or getThemeColor()) end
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
    local color = getThemeColor()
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
    linkLabel.Text = "discord.gg/yout"
    linkLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    linkLabel.TextStrokeColor3 = Color3.fromRGB(185, 185, 185)
    linkLabel.Font = Enum.Font.GothamBlack
    linkLabel.TextSize = 22
    linkLabel.TextXAlignment = Enum.TextXAlignment.Center
    linkLabel.TextYAlignment = Enum.TextYAlignment.Center
    linkLabel.TextStrokeTransparency = 0.2

    speedLabel = Instance.new("TextLabel", bb)
    speedLabel.Name = "SpeedLabel"
    speedLabel.Size = UDim2.new(1, 0, 0, 30)
    speedLabel.Position = UDim2.new(0, 0, 0, 28)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "Speed : 0.0"
    speedLabel.TextColor3 = Color3.fromRGB(97, 97, 97)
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
            local info = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            TS:Create(row, info, {BackgroundColor3 = active and Color3.fromRGB(72, 72, 72) or Color3.fromRGB(10, 10, 10)}):Play()
            if badge then
                TS:Create(badge, info, {BackgroundColor3 = active and Color3.fromRGB(58, 58, 58) or Color3.fromRGB(13, 13, 13)}):Play()
            end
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

function paintFloatingBtn(btnFrame, active)
    if not btnFrame then return end
    local bg = btnFrame:FindFirstChild("BtnGrad")
    local label = btnFrame:FindFirstChild("TextLabel")
    local stroke = btnFrame:FindFirstChildOfClass("UIStroke")
    local glow = btnFrame:FindFirstChild("ActiveGlow")
    local info = TweenInfo.new(0.16, Enum.EasingStyle.Quint)

    local topColor, middleColor, bottomColor
    if active then
        -- Active/pressed state: bright white-silver instead of turning black.
        topColor = Color3.fromRGB(255, 255, 255)
        middleColor = Color3.fromRGB(235, 235, 235)
        bottomColor = Color3.fromRGB(205, 205, 205)
    else
        -- Normal state: black and charcoal gray.
        topColor = Color3.fromRGB(72, 72, 72)
        middleColor = Color3.fromRGB(41, 41, 41)
        bottomColor = Color3.fromRGB(20, 20, 20)
    end

    btnFrame.BackgroundColor3 = middleColor
    if bg then
        bg.Rotation = 90
        bg.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, topColor),
            ColorSequenceKeypoint.new(0.52, middleColor),
            ColorSequenceKeypoint.new(1.00, bottomColor),
        })
    end
    if label then
        TS:Create(label, info, {TextColor3 = active and Color3.fromRGB(15, 15, 15) or Color3.fromRGB(255, 255, 255)}):Play()
    end
    if stroke then
        TS:Create(stroke, info, {
            Color = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(13, 13, 13),
            Thickness = active and 1.6 or 2,
            Transparency = active and 0.12 or 0.18
        }):Play()
    end
    if glow then
        glow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TS:Create(glow, info, {BackgroundTransparency = active and 0.55 or 1}):Play()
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
    if setLockUIVisual then setLockUIVisual(uiLocked) end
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
        instaResetPos = instaResetFloatingPos,
        progressBarPos = savedProgressBarPos, lockUI = uiLocked,
        floatingButtonScale = floatingButtonScale,
        bodyType = bodyTypeValue, cosmetic = cosmeticValue, outfitIndex = currentOutfitIndex, themeColor = currentColorTheme,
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
                obj.TextStrokeColor3 = Color3.fromRGB(73, 73, 73)
                obj.TextStrokeTransparency = 0.05
                local outline = obj:FindFirstChildOfClass("UIStroke")
                if obj:IsA("TextBox") and outline then
                    outline.Color = Color3.fromRGB(81, 81, 81)
                    outline.Transparency = 0.15
                    outline.Thickness = 1.4
                end
            end
        end
    end)
end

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
    savedButtonPositions = {}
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
    if pbFrame then pbFrame.Visible = CONFIG.AUTO_STEAL_ENABLED end
end

function getDefaultButtonPosition(btnName)
    local cam = Workspace.CurrentCamera
    local viewport = (cam and cam.ViewportSize) or Vector2.new(900, 600)
    local BTN_W = math.clamp(math.floor(viewport.X * 0.0833 + 0.5), 64, 128)
    local BTN_H = BTN_W
    local SCALE = math.max(0.75, floatingButtonScale or 1)
    local W, H = BTN_W * SCALE, BTN_H * SCALE
    local GAP = math.max(4, math.floor(BTN_W * 0.055)) * SCALE
    local layout = {
        InstaReset = {2, 0}, DropBR = {1, 0}, AutoLeft = {0, 0},
        AutoBat = {1, 1}, AutoRight = {0, 1},
        TpDown = {1, 2}, Carry = {0, 2},
        Lagger1 = {1, 3}, Lagger2 = {0, 3},
    }
    local cell = layout[btnName] or {1, 0}
    local col, row = cell[1], cell[2]
    local cam = Workspace.CurrentCamera
    local vp = (cam and cam.ViewportSize) or Vector2.new(800, 600)
    local gridWidth = 3 * W + 2 * GAP
    local gridHeight = 4 * H + 3 * GAP
    local yStart = math.max(8, (vp.Y - gridHeight) * 0.5)
    local x = vp.X - ((col + 1) * W + col * GAP + 12)
    local y = yStart + row * (H + GAP)
    return x, y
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
    local ROW_BG = Color3.fromRGB(215, 215, 215)
    local ROW_BORDER = Color3.fromRGB(145, 145, 145)
    local WHITE = Color3.fromRGB(255, 255, 255)
    local INP = Color3.fromRGB(233, 233, 233)
    local GUI_W, GUI_H = 272, 580

    local GUI_NAMES = {"YOUT", "YOUT", "YOUTMobilePanel", "YOUTInstaResetButton", "YOUTESPLine"}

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
    main.Position = UDim2.new(0, 20, 0, 48)
    main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    main.BackgroundTransparency = 0
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.Active = true
    -- Full Christmas artwork behind the entire main panel.
    local mainChristmasBackground = Instance.new("ImageLabel", main)
    mainChristmasBackground.Name = "FullPanelChristmasBackground"
    mainChristmasBackground.Size = UDim2.new(1, 0, 1, 0)
    mainChristmasBackground.Position = UDim2.new(0, 0, 0, 0)
    mainChristmasBackground.BackgroundTransparency = 1
    mainChristmasBackground.Image = ""
    mainChristmasBackground.ScaleType = Enum.ScaleType.Crop
    mainChristmasBackground.ImageTransparency = 0.08
    mainChristmasBackground.BorderSizePixel = 0
    mainChristmasBackground.ZIndex = 1
    Instance.new("UICorner", mainChristmasBackground).CornerRadius = UDim.new(0, 12)
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
    local mainStroke = Instance.new("UIStroke", main)
    mainStroke.Thickness = 1.2
    mainStroke.Transparency = 0.2
    mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local mainStrokeGrad = Instance.new("UIGradient", mainStroke)
    mainStrokeGrad.Rotation = 90
    mainStrokeGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(234, 234, 234)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(187, 187, 187)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(141, 141, 141)),
    })

    local HEADER_H = 98
    local header = Instance.new("Frame", main)
    header.Name = "YOUTHeader"
    header.Size = UDim2.new(1, 0, 0, HEADER_H)
    header.Position = UDim2.new(0, 0, 0, 0)
    header.BackgroundTransparency = 1
    header.BorderSizePixel = 0
    header.ZIndex = 8

    local headerImage = Instance.new("ImageLabel", header)
    headerImage.Name = "HeaderImage"
    headerImage.Size = UDim2.new(0, 150, 0, 60)
    headerImage.AnchorPoint = Vector2.new(0.5, 0.5)
    headerImage.Position = UDim2.new(0.5, 0, 0.5, -2)
    headerImage.BackgroundTransparency = 1
    -- Embedded Christmas image: no Roblox asset ID and no separate image file needed.
    -- The image is written locally when the executor supports writefile/getcustomasset.
    local embeddedImageBase64 = table.concat({
        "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",
        "O/8AlBX1ZoJaDNlwJyGkKwk8/vRjJdj3FlhqS8Ebk8k+dB0tt1natzlwDg1fsrhu2BaXhuk7fsz6GqtbsWS7m3ItsDT1m4KVbHFt",
        "91AmnNpW1RNJaHCXAlLiWyStXc8DvS46V6OSmMbtOTuKhuQSMYqR1S1r9XWs2+M6Qd2CBzxXOrA+qNRr1Zr0RlOkMjKFJHIOD+9C",
        "kpten7mFqyEqVlPNedMpB1a0+r8SipZ+Jq21A2i/6kgwo6cjcEk9+aqe2Zel9oHSL2pr+q6SElbSD4pKuwA5q06sX1xyUNN29sht",
        "JSQEefNMexxoultCtMtI2P8Ah++c9xxxQxZdNJvV+N/nRipB4CCMHI86uxzqX0t0Q3ZYCZsxO59Z3pJ7pzTHbRvW4HEY2nAOe9c2",
        "R4UQEeXYV+uqWphRz7/4a1WL9LsVpwockJbUPIigHqVooX+H48ZCfHJyFDufPilzre76vj6zcLC3A3vGMJxn96a2irncblpht65l",
        "ZezyVVN9uvx00Ta5Vl06qHKUVFeDg+VW01O22yWvNSOKmreS4pCh+EYxVbJd8R8g8p7UTbtmy7Wd2T1Cl+INu0gjjOaadnjoc034",
        "RaDboOE4FRteWBUWYi7wWFHe4N+0Z471aaZ2XIi5sSkNoA8NSF9wayxI56YdTH9PXxpt59RbSrBBPata2y8WnXFiWY4aUst4Vt88",
        "1g+6WOTCdNyitLWwj3ndie/xo96W9T5unrshIkKSzkBSSf2NZpmzI15ol2yPSXEMlbb4KPDxwkEEVk3VOmHtM63E5HERYBKkjgEm",
        "v6PLdtXUDSiZjISsrSTtzkisz9VNAhDbkOQx7pVkGskNlRF0Kb1DbucqWUI2/dUMhVFMTpYxLskgwrh9olOUthOSf2q/tFolW+2s",
        "wJiFLaKRhYGAkCqnTd0m23qaiA68ExVPAAqPAFYb2UV00Xc7VdSmfDcbwceKpP36N9M6fXcZTURYygcFRFa41F0kiartqnvEZkpW",
        "ncnYOM/rSw/wDM0ow8yhsl0KOxQHlk1Rbosbz0aZnXJi86al+HMiY3IaHK1c80fCyXi22e1O3OK4haljxlOHlXlzQ5Y7rfdK6hee",
        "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",
        "aJegdMi4aRYjLU0gf/ZSQT8Mg5om0xdF6i1y7KgW5uYpppTIWU88cf0oB1jp6834Tl6skvWiK26U5Srjb5cflQV/S7Uy+oVn1RZd",
        "RtRG5TzXhoS02OSSntXeVYdO9CdBPXNptPtsppUdQcGcccf/AIVK3ptp+02nqY5Jt+o5Ko8Z8LcJJwU4HFffSC1X/i3XMu0wn1Li",
        "NO7wlBwDyfL8v2qcgo3pc69Xx28SSSnxDgn0zkCrxM5SJbTaE9/PNe9IW9SLiIslGGiMn503I3Tdp55mchkFpAySfjQZ+kSVrvzq",
        "D5K71dtOOMoDjZ796JNbdPnbVcjcoaVLS4rctOMBNDjKkpWlxZxg8j0oGh0+aajpRf5h2stnB47/AJ1orp9qhy7y/ZmlAtDjPpWT",
        "VXj6xhC1W5W1BIUpTfBJp09PdUQLXDREblD2gAAjtg1luhquJJLKQ2e3rUt7etJCOyhS2sd3ukzCtgKfXNFTV+jsgsyHtriBkjGa",
        "bC01rpmBG1gm9LbBDacKOP8AfpQvre3aVgQmLsHnAtKd+Ar+QzTJ1JfIU2G649s8BJIKttYs6gX5MzXjSU3N0wmllKwFZAFNhja+",
        "vsR3p/HkN+8lSSe/wrJOqJ02a7saG6Pu4Oe9MrXWvGJFkZtUdweAyD7yeMjz/lVBoHp7eNdajbXEiKcgFWfEB/X+lc8+XrFyKjQW",
        "hbrq+6sxLKzlDnBURxmtFzPoyuWjSYnxG1rmJb3nJJ5p89MOm1k0faGXGGkLcSB4ilI7HHajlE3T90W7Ajy0PO8oU2PWvj8vmfy+",
        "t6v5e6rYuVrvL1tnoU2tBwTjioVtZgMWwrlkh0jANbb639FIuoLKZUJn/i05WoIR7xxWJr/aZVmuK7JdGyy8hWeRzgfCvd4vlTKa",
        "tTcAwZC/GWynsSefSr3SLFul3JTlyGEtkbfP51xuzUKFasN+84RlPlVRDZlSDtiqUnP3sV9C3aRlq692p4G3Qlja0cjAx3qm01ZW",
        "7s7404HwU5wcenf+lcnLS3AQl6Q6S4fvJNeVXZ17EGCjuce7xWqkE13uyI8f6otaAEkYOPKhl+MITBLxytYPerhLTVrt5ffWFu/z",
        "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",
        "1IcUpYC8Envj4mhLQmk7Za5ZuE9aEMBOQpfGcZNFV011pWBpt68tXmO6tkFvYD59v6VxVx8Vyu0Z/WNgiawi2FXgyH3lEEOoBx27",
        "Z+dCHVHpjFlzmb7BjAtx1eM6AnIA+FQ+ktod1LfbvqG5NrwiSVMrX3CfQGuf0gtfi06eas0B3w1PgtrUk4VzXbC2N5vDnJdyM+62",
        "mT9Yat+oNOtoeZjuJeS2g4T37Yx8KcumeqDGgenzlj1XbIUGWcFKdqTuSM89h60pOlGr0aG1QbneLG3LaWnYZD3mfnmr3qzqy3dT",
        "dcRYlotzcdpTSQp1BPcBPFezG7ejh8b8eq7dMNFzOoPVhy+eFugJkFSlA+7g/wClFP0leqLem7AxobT7yA5ywtCSAR+g+FFNiu9s",
        "6X9GJz6kttS0sgp93lXnmssN2a+dRNbz9WTEuCItRcbBPug13kkm3q3sXdInI+mrciVeW0+0OHZuWATk/OmnfuicbqNpp2aygtSS",
        "Psw0nGR5Z/SlJAKYdx9mlIzEH3XieN3lzWjuleumba0LHcVp8FxWfaVdkAf+a4/7FxsrlYwvqPTd50RqKRarrGU0pKilnd+MChub",
        "ZjKQqYyjL+PeQOyflX9EetPSC1670q5craw2JTDRW0tsZLh5O4GsLSLNcNO6kds92QtHhnCtwxuFfV8byZl9RYWJQrurvmvsCiXV",
        "ttEaWZLLYS0vttGBQ0FJA944r6WOrNxFj9r6vPiI/ir6unVIx1/BjxNVNQreUlgoydvmeKvRL9j0U4yCA4tvtQXD9oud1EqQorUO",
        "Kke2ypN6Zt45Rnbj1rkoY6P099byoq3k7iXBmnvOvy9KpFhtLimUoAJ2+VBvSu175MhSkA+AgqHHc1ZamYmXG+KfihW7b7uRigk3",
        "N6Y8gJmOh5C+T8KuNCW9u13EzEo+zKtyqAGLvNaBh3FYUQcDHpTS0W7Gk2p5vcCc8UDC1hP9j0p9YxFhAeSfzHzrNl0ZF6hOEEeJ",
        "knB86aXUfUZtOmIFtWUhtxXhgnzpc2SMiXqFcNr3k43/AD4/0oFy1pxcSK8+7j3VngimjCaDvTiYEgZDHP6iqbUUctyShKPsRnNF",
        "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",
        "ClEc8+tAxNOW5iY+LhcRuScbD8aLbmJR0hIene/tO1sdsJ8qBtP3NU66sWJhR2DCyoHB7/t2pl69mRY2m0MqVtUG05/agB4Oo4bb",
        "KhJyQkcc9qHLxqEtS1yYSlpbUQAPWqufJaQ0VsKIWfKh6XMcTGSqWralRwD6UD46M3Z+86nbbSoqG3OD51phmEx4Q8YpCPPJrJ30",
        "fPETqtFwQfsQnBNMzq31VTpTTUmNGfAkqTkA+XFAc6hvVitgLgkso253DxB+VLxXU3RkST7XKTvzxhCgf6VkW86xvF8nOyUzpADh",
        "ypIcIFU5nyEubVyXj81mg22OoOi7nPTLab2DGNqlD+1Vc/Uem7hdEuOON4TwnLg7VkKPdJDJ3CQ6P/vzXN+4ynTvTLfGPIOH+9Br",
        "i/2ey3+2LXBca3oT7vvg8+tA9qRK0+X/AK1O6OtBQAeOSCKT+l9VzbbLacMx5YHcKWSP3p2/Wlv1RpbfNc2YBWAj1AzzQLly8uWX",
        "V3tcJwiISSR5HJp3Wq7uXRiP4bwSlaRkKrOF1nOvvveGMxELwXPxcE0w7LrVo2DdAc3uMjBGcZxRlaFgXhpaGocaS0hSPcWVLA48",
        "663S4W6OCgrSo/BVZAd17eBqOQ608vxivlO/irJjqHd5U103ElKyj3ffzzgj+tRokHPVK6RmdVNPWlpbryW/+WCojt5Cmzo/qUrV",
        "EW3QJsWUj2VAby6gpA+HIqq+jVpO3361r1RqUlctp8hDTgC0kEn1+XpTLfjRjdZBZjMstpWQktICSc1i5GTOrE5U3qZLYcO5uI8F",
        "NjPbvVrFv06HotEsufZrBbCT3HGP60P65O7qtd/DyrDmTk/79aiu3FYsNvbX7jKZCM+fmKBx6AgMaS6IXPWMpH/Gof3tqHcg7icf",
        "tQ30f1hAV1bW8UupTJkgu+761ddTdZwB0e+prG62666y2SnGOQnn+deOhvTuPFSbjdgttUvCwU9x+dAV9epV26l32DpXSbT6HYzw",
        "JUpslP69vKjHp19HfWFthsq1TLjPJSMlLagCPh3p5aQ0lYrDEauMZKJC5AAKnmwoj9fnRDNucKPMUlbhI+AqchQs6B0zDhJCYysh",
        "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",
        "mmRZ9QQr3B2BSfHI8zQDLUiDcmVtPo+0/wC6hS+6ZUhxS2VJIPIxzRVq+zeyo9ugghwDdgcAGha0XN1chabvwSODnzoApbamVkKH",
        "FeUL+0zijq7afEtBcYSFJUMgigyXF9me8PHbzoPvGR619Ub7H419Qagk3fVdnYUUwS6nz3q/0q2iajsU2wuNX2FGaeUjkKHNWVzU",
        "4874JQVpPfFfi9OW9baFvMAqIzmjoWdv6eWPU+oZ4tk9TJA3JDXHPPx+FDOpdBal0u6UQXJDvOASon/xTHa0rc4V+ku2uQthtQJG",
        "zHNcLo5qCMoJlMPziCckDmgVUSbqCysFcyMeDnCjmup1wVIJcZbQofhxV5qLUEF64IYkxUJ93kGhW/O2bY2qOhnJTykUShy9TInK",
        "ONqT8Khe1rWOFZrm3CYeTuSlDdTWo7LbeFY+dEujTKJkYshZBPbFcvCdtslIUolIPnXBc32d7xGVBRHoasWSi4wnC6oBwDgGguLe",
        "hc5SFsDIzmja2vMNMiO9woUKaPjvxysKaUQE8VfiDIdmF0oKB8aC+jJLt2bS0MpPnWl+mocww3s4xWetNoabuDS3eyfOtKaDlNLV",
        "HS2gDGCSPOgaGtrZHToZp7HvnNJGAgG7FA4GacPUm4ON6Di+HuVleDikvFdU1diUnvQHduKmSCDmrOPJ+3UVgcnPNRLayFx0rdwD",
        "61YqEdttSyocelBJVc4sVG5ez9KiPa2tqEFClpGPPFDF2edmOKjw2ytfoKELlaLszlbzK0D1xQMoXyFcHfsVDb6iq+4OttBRCs0r",
        "UXGbb5BDO5We+KLIFzMyEnxyUrPcKoJcNKXJLiiPKpkNSxFUED3gqucdhTaQpKfPFWbbCGNvvdx6UHz81bcEtrPJFB1+fcNsdIV9",
        "4EVfXxTmwKbSo4HkKW15vMgykxi2spKsE0ETS9wDV+MVR4A7UZTlpWAU+lBFmt4Or3HEKSQUijR1j7pSsKwPKgo7k0fZ1qHnSwvr",
        "S/GUVCm1cEgRFAilnqID36BZ3dvOaC7onDaqObz50BXdfuGgbPS4+FZZKvUCiG5vKXIhpP8A1RQ70wRvsMjHkkVfzR/xcPn/AJoo",
        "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",
        "X1Do/9k=",
    })
    local function decodeBase64(input)
        local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
        local lookup = {}
        for i = 1, #chars do lookup[chars:sub(i, i)] = i - 1 end
        local output, buffer, bits = {}, 0, 0
        for i = 1, #input do
            local c = input:sub(i, i)
            if c ~= "=" then
                local value = lookup[c]
                if value then
                    buffer = buffer * 64 + value
                    bits = bits + 6
                    if bits >= 8 then
                        bits = bits - 8
                        output[#output + 1] = string.char(math.floor(buffer / (2 ^ bits)) % 256)
                        buffer = buffer % (2 ^ bits)
                    end
                end
            end
        end
        return table.concat(output)
    end
    local customAsset = getcustomasset or getsynasset
    local localImageOk, localImage = pcall(function()
        if not (isfile and writefile and customAsset) then return nil end
        if not isfile("YOUT_Panel_Background.jpg") then
            writefile("YOUT_Panel_Background.jpg", decodeBase64(embeddedImageBase64))
        end
        return customAsset("YOUT_Panel_Background.jpg")
    end)
    if localImageOk and localImage then
        headerImage.Image = ""
        mainChristmasBackground.Image = localImage
    else
        headerImage.Image = ""
        mainChristmasBackground.Image = "rbxassetid://102580072904027"
    end
    headerImage.ScaleType = Enum.ScaleType.Fit
    headerImage.ZIndex = 9

    local titleDivider = Instance.new("Frame", header)
    titleDivider.Name = "TitleDivider"
    titleDivider.Size = UDim2.new(1, -24, 0, 1)
    titleDivider.Position = UDim2.new(0, 12, 1, -1)
    titleDivider.BackgroundColor3 = Color3.fromRGB(127, 127, 127)
    titleDivider.BorderSizePixel = 0
    titleDivider.ZIndex = 9

    mainUIScale = Instance.new("UIScale", main)
    mainUIScale.Scale = uiScaleValue / 100

    local closeBtn = Instance.new("TextButton", main)
    closeBtn.Size = UDim2.new(0, 32, 0, 32)
    closeBtn.Position = UDim2.new(1, -42, 0, 8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(162, 162, 162)
    closeBtn.BackgroundTransparency = 0
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(22, 22, 22)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 18
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 200

    hubConnect(closeBtn.MouseEnter, function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(232, 232, 232)}):Play()
    end)
    hubConnect(closeBtn.MouseLeave, function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(22, 22, 22)}):Play()
    end)

    miniBtn = Instance.new("TextButton", gui)
    miniBtn.Name = "MinimizedFrame"
    -- Un poco más alargado, con fondo azul claro y esquinas redondeadas.
    miniBtn.Size = UDim2.new(0, 132, 0, 52)
    miniBtn.Position = UDim2.new(0, 18, 0, 60)
    miniBtn.BackgroundColor3 = Color3.fromRGB(187, 187, 187)
    miniBtn.BackgroundTransparency = 0
    miniBtn.BorderSizePixel = 0
    miniBtn.Text = ""
    miniBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
    miniBtn.Font = Enum.Font.GothamBlack
    miniBtn.TextSize = 18
    miniBtn.AutoButtonColor = false
    miniBtn.ZIndex = 20
    miniBtn.Visible = false
    miniBtn.ClipsDescendants = false
    Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 19)

    -- Sombra inferior para dar profundidad al botón flotante.
    local miniShadow = Instance.new("Frame", miniBtn)
    miniShadow.Name = "MiniLogoShadow"
    miniShadow.Size = UDim2.new(1, 0, 1, 0)
    miniShadow.Position = UDim2.new(0, 0, 0, 5)
    miniShadow.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
    miniShadow.BackgroundTransparency = 0.48
    miniShadow.BorderSizePixel = 0
    miniShadow.ZIndex = 19
    Instance.new("UICorner", miniShadow).CornerRadius = UDim.new(0, 19)

    local miniGradient = Instance.new("UIGradient", miniBtn)
    miniGradient.Name = "MiniLogoGradient"
    miniGradient.Rotation = 90
    miniGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(218, 218, 218)),
        ColorSequenceKeypoint.new(0.52, Color3.fromRGB(187, 187, 187)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(146, 146, 146)),
    })

    local miniStroke = Instance.new("UIStroke", miniBtn)
    miniStroke.Color = Color3.fromRGB(132, 132, 132)
    miniStroke.Thickness = 1.5
    miniStroke.Transparency = 0.12

    local miniLogo = Instance.new("TextLabel", miniBtn)
    miniLogo.Name = "MiniLogoText"
    miniLogo.Size = UDim2.new(1, -12, 1, -6)
    miniLogo.Position = UDim2.new(0.5, 0, 0.5, 0)
    miniLogo.AnchorPoint = Vector2.new(0.5, 0.5)
    miniLogo.BackgroundTransparency = 1
    miniLogo.Text = "Y/OUT"
    miniLogo.TextColor3 = Color3.fromRGB(255, 255, 255)
    miniLogo.Font = Enum.Font.GothamBlack
    miniLogo.TextSize = 29
    miniLogo.TextScaled = true
    miniLogo.TextWrapped = false
    miniLogo.TextXAlignment = Enum.TextXAlignment.Center
    miniLogo.TextYAlignment = Enum.TextYAlignment.Center
    miniLogo.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    miniLogo.TextStrokeTransparency = 0.72
    miniLogo.ZIndex = 21

    -- The slash in Y/OUT is the angled stroke between Y and OUT, like the reference.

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
    drag(main, 98, false)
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
            TS:Create(f, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(225, 225, 225)}):Play()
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
        l.TextColor3 = Color3.fromRGB(24, 24, 24)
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
    }

    local function paintToggleRow(row, label, on, badge)
        row:SetAttribute("YOUTOn", on and true or false)
        local info = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        TS:Create(row, info, {
            BackgroundColor3 = on and Color3.fromRGB(154, 154, 154) or Color3.fromRGB(215, 215, 215),
        }):Play()
        if badge then
            TS:Create(badge, info, {
                BackgroundColor3 = on and Color3.fromRGB(127, 127, 127) or Color3.fromRGB(204, 204, 204),
            }):Play()
        end
    end

    local function styleKeyBadge(kb)
        kb.AnchorPoint = Vector2.new(0, 0.5)
        kb.Position = UDim2.new(0, 10, 0.5, 0)
        kb.Size = UDim2.new(0, 36, 0, 26)
        kb.BackgroundColor3 = Color3.fromRGB(181, 181, 181)
        kb.BackgroundTransparency = 0
        kb.Font = Enum.Font.GothamBold
        local kbCorner = kb:FindFirstChildOfClass("UICorner")
        if kbCorner then kbCorner.CornerRadius = UDim.new(0, 7) end
        local kbStroke = kb:FindFirstChildOfClass("UIStroke")
        if kbStroke then kbStroke.Enabled = false end
    end

    local function mkToggle(page, txt, cb)
        local row = mkRow(page, 35)
        local toggleLabel = mkLabel(row, txt)
        toggleLabel.TextColor3 = Color3.fromRGB(24, 24, 24)
        toggleLabel.Position = UDim2.new(0, 0, 0, 0)
        toggleLabel.Size = UDim2.new(1, 0, 1, 0)
        toggleLabel.TextXAlignment = Enum.TextXAlignment.Center
        local toggleKb = TOGGLE_KEYS[txt]
        local badge
        if toggleKb then
            badge = mkKeyButton(row, toggleKb, true)
            styleKeyBadge(badge)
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

        local idleColor = Color3.fromRGB(55, 55, 55)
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
        bs.Color = Color3.fromRGB(128, 128, 128)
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
                    tb.TextColor3 = Color3.fromRGB(22, 22, 22)
                    tb.TextStrokeColor3 = Color3.fromRGB(73, 73, 73)
                    tb.TextStrokeTransparency = 0.05
                    bs.Color = Color3.fromRGB(128, 128, 128)
                    bs.Transparency = 0.15
                    bs.Thickness = 1.4
                    task.defer(function()
                        tb.TextColor3 = Color3.fromRGB(22, 22, 22)
                        tb.TextStrokeColor3 = Color3.fromRGB(73, 73, 73)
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
        btn.BackgroundColor3 = Color3.fromRGB(156, 156, 156)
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
        bs.Color = Color3.fromRGB(128, 128, 128)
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
        modeTitleLbl = mkLabel(row, "Carry Mode")
        modeValLbl = Instance.new("TextLabel", row)
        modeValLbl.Size = UDim2.new(0, 116, 0, 14)
        modeValLbl.Position = UDim2.new(0, 56, 0, 20)
        modeValLbl.BackgroundTransparency = 1
        modeValLbl.Text = "Normal"
        modeValLbl.TextColor3 = Color3.fromRGB(24, 24, 24)
        modeValLbl.Font = Enum.Font.GothamBold
        modeValLbl.TextSize = 10
        modeValLbl.TextXAlignment = Enum.TextXAlignment.Left
        modeValLbl.ZIndex = 8
        modeBadgeRef = mkKeyButton(row, KB.CarryToggle, true)
        styleKeyBadge(modeBadgeRef)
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
        laggerTitleLbl = mkLabel(row, "Lagger Mode")
        laggerValLbl = Instance.new("TextLabel", row)
        laggerValLbl.Size = UDim2.new(0, 116, 0, 14)
        laggerValLbl.Position = UDim2.new(0, 56, 0, 20)
        laggerValLbl.BackgroundTransparency = 1
        laggerValLbl.Text = ""
        laggerValLbl.TextColor3 = Color3.fromRGB(59, 59, 59)
        laggerValLbl.Font = Enum.Font.GothamBold
        laggerValLbl.TextSize = 10
        laggerValLbl.TextXAlignment = Enum.TextXAlignment.Left
        laggerValLbl.ZIndex = 8
        laggerBadgeRef = mkKeyButton(row, KB.LaggerMode, true)
        styleKeyBadge(laggerBadgeRef)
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


    do
        local row = mkRow(mainPage, 42)
        row.BackgroundColor3 = Color3.fromRGB(169, 169, 169)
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
        row.BackgroundColor3 = Color3.fromRGB(169, 169, 169)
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

    do
        local row = mkRow(mainPage, 35)
        local fovLabel = mkLabel(row, "FOV")
        fovLabel.Position = UDim2.new(0, 0, 0, 0)
        fovLabel.Size = UDim2.new(1, 0, 1, 0)
        fovLabel.TextColor3 = Color3.fromRGB(22, 22, 22)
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
        resetPosBtn.BackgroundColor3 = Color3.fromRGB(154, 154, 154)
        resetPosBtn.BorderSizePixel = 0
        resetPosBtn.Text = "RESET POSITIONS"
        resetPosBtn.TextColor3 = Color3.fromRGB(22, 22, 22)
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
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(127, 127, 127)}):Play()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(22, 22, 22)}):Play()
        end)
        hubConnect(resetPosBtn.MouseLeave, function()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(154, 154, 154)}):Play()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(22, 22, 22)}):Play()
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
        delBtn.BackgroundColor3 = Color3.fromRGB(215, 215, 215)
        delBtn.BorderSizePixel = 0
        delBtn.Text = "RESET ALL SETTINGS"
        delBtn.TextColor3 = Color3.fromRGB(38, 38, 38)
        delBtn.Font = Enum.Font.GothamBold
        delBtn.TextSize = 13
        delBtn.AutoButtonColor = false
        delBtn.ZIndex = 8
        Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 10)
        local delStroke = Instance.new("UIStroke", delBtn)
        delStroke.Color = Color3.fromRGB(128, 128, 128)
        delStroke.Thickness = 1.5
        delStroke.Transparency = 0.4
        hubConnect(delBtn.MouseEnter, function()
            TS:Create(delBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(127, 127, 127)}):Play()
            TS:Create(delBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(22, 22, 22)}):Play()
        end)
        hubConnect(delBtn.MouseLeave, function()
            TS:Create(delBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(215, 215, 215)}):Play()
            TS:Create(delBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(38, 38, 38)}):Play()
        end)
        local deleteState = 0
        local originalDeleteText = "RESET ALL SETTINGS"
        local delDebounce = false
        hubConnect(delBtn.MouseButton1Click, function()
            if delDebounce then return end
            if deleteState == 0 then
                deleteState = 1
                delBtn.Text = "CONFIRM?"
                delBtn.BackgroundColor3 = Color3.fromRGB(127, 127, 127)
                delBtn.TextColor3 = Color3.fromRGB(22, 22, 22)
                task.delay(2, function()
                    if delBtn and delBtn.Parent and deleteState == 1 then
                        deleteState = 0
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = Color3.fromRGB(215, 215, 215)
                        delBtn.TextColor3 = Color3.fromRGB(38, 38, 38)
                    end
                end)
            elseif deleteState == 1 then
                delDebounce = true
                local invoked, success = pcall(resetToFactoryDefaults)
                success = invoked and success
                delBtn.Text = success and "SETTINGS RESET" or "ERROR"
                delBtn.BackgroundColor3 = Color3.fromRGB(215, 215, 215)
                delBtn.TextColor3 = Color3.fromRGB(38, 38, 38)
                deleteState = 0
                task.delay(1.5, function()
                    if delBtn and delBtn.Parent then
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = Color3.fromRGB(215, 215, 215)
                        delBtn.TextColor3 = Color3.fromRGB(38, 38, 38)
                        delDebounce = false
                    end
                end)
            end
        end)
    end

    pbFrame = Instance.new("Frame", gui)
    pbFrame.Name = "YOUTAutoGrabBar"
    pbFrame.Size = UDim2.new(0, 275, 0, 52)
    local autoStealUIScale = Instance.new("UIScale", pbFrame)
    autoStealUIScale.Name = "AutoStealUIScale"
    autoStealUIScale.Scale = autoStealScaleValue / 100
    pbFrame.AnchorPoint = Vector2.new(0.5, 1)
    pbFrame.Position = UDim2.new(0.5, 0, 1, -24)
    pbFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    pbFrame.BorderSizePixel = 0
    pbFrame.Active = true
    pbFrame.Visible = CONFIG.AUTO_STEAL_ENABLED
    pbFrame.ZIndex = 500
    pbFrame.ClipsDescendants = false
    Instance.new("UICorner", pbFrame).CornerRadius = UDim.new(0, 10)
    local pbBorder = Instance.new("UIStroke", pbFrame)
    pbBorder.Color = Color3.fromRGB(0, 0, 0)
    pbBorder.Thickness = 2
    pbBorder.Transparency = 0

    if savedProgressBarPos then
        pbFrame.Position = UDim2.new(
            savedProgressBarPos.XScale or 0.5,
            savedProgressBarPos.XOffset or 0,
            savedProgressBarPos.YScale or 1,
            savedProgressBarPos.YOffset or -24
        )
    end

    local pctMiniLbl = Instance.new("TextLabel", pbFrame)
    pctMiniLbl.Name = "StealPercent"
    pctMiniLbl.Size = UDim2.new(0, 70, 0, 14)
    pctMiniLbl.Position = UDim2.new(0, 12, 0, 9)
    pctMiniLbl.BackgroundTransparency = 1
    pctMiniLbl.Text = "0%"
    pctMiniLbl.TextColor3 = Color3.fromRGB(22, 22, 22)
    pctMiniLbl.Font = Enum.Font.GothamBlack
    pctMiniLbl.TextSize = 11
    pctMiniLbl.TextXAlignment = Enum.TextXAlignment.Left
    pctMiniLbl.ZIndex = 504
    progressPct = pctMiniLbl

    progressRadiusLabel = Instance.new("TextLabel", pbFrame)
    progressRadiusLabel.Name = "StealModeInfo"
    progressRadiusLabel.Size = UDim2.new(0, 120, 0, 14)
    progressRadiusLabel.Position = UDim2.new(1, -132, 0, 9)
    progressRadiusLabel.BackgroundTransparency = 1
    progressRadiusLabel.Text = "Radius: " .. tostring(CONFIG.STEAL_RANGE)
    progressRadiusLabel.TextColor3 = Color3.fromRGB(22, 22, 22)
    progressRadiusLabel.Font = Enum.Font.GothamBlack
    progressRadiusLabel.TextSize = 11
    progressRadiusLabel.TextXAlignment = Enum.TextXAlignment.Right
    progressRadiusLabel.ZIndex = 504

    local track = Instance.new("Frame", pbFrame)
    track.Name = "StealBarTrack"
    track.Size = UDim2.new(1, -24, 0, 10)
    track.Position = UDim2.new(0, 12, 1, -18)
    track.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    track.BorderSizePixel = 0
    track.ClipsDescendants = true
    track.ZIndex = 501
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    progressFill = Instance.new("Frame", track)
    progressFill.Name = "ProgressFill"
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressFill.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    progressFill.BorderSizePixel = 0
    progressFill.ZIndex = 502
    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)

    local function applyValueTextOutline(obj)
        if obj:IsA("TextBox") then
            obj.TextColor3 = Color3.fromRGB(22, 22, 22)
            obj.TextStrokeColor3 = Color3.fromRGB(73, 73, 73)
            obj.TextStrokeTransparency = 0.1
        elseif obj:IsA("TextLabel") and obj.Text:match("^%s*[-+]?%d[%d%.]*%s*$") then
            obj.TextColor3 = Color3.fromRGB(22, 22, 22)
            obj.TextStrokeColor3 = Color3.fromRGB(73, 73, 73)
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

    local cam = Workspace.CurrentCamera
    local viewport = (cam and cam.ViewportSize) or Vector2.new(900, 600)
    local BTN_W = math.clamp(math.floor(viewport.X * 0.0833 + 0.5), 64, 128)
    local BTN_H = BTN_W
    local buttons = {}
    local buttonNames = {"DropBR", "AutoLeft", "AutoBat", "AutoRight", "TpDown", "Carry", "Lagger1", "Lagger2", "InstaReset"}
    local buttonTexts = {"DROP\nBR", "AUTO\nLEFT", "BAT\nAIMBOT", "AUTO\nRIGHT", "TP\nDOWN", "CARRY\nSPD", "LAGGER\nNORMAL", "LAGGER\nCARRY", "INSTA\nRESET"}

    local function createButton(name, text, isToggle, callback)
        local btn = Instance.new("TextButton", panel)
        btn.Name = name
        btn.Size = UDim2.new(0, BTN_W, 0, BTN_H)
        btn.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
        btn.BorderSizePixel = 0
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.Active = true
        btn.Selectable = true
        btn.ClipsDescendants = true
        btn.ZIndex = 10

        local savedPos = savedButtonPositions[name]
        if savedPos then
            btn.Position = UDim2.new(savedPos.XScale or 0, savedPos.X or 0, savedPos.YScale or 0, savedPos.Y or 0)
        else
            local defX, defY = getDefaultButtonPosition(name)
            btn.Position = UDim2.new(0, defX, 0, defY)
        end

        btn.BackgroundColor3 = Color3.fromRGB(41, 41, 41)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, math.floor(BTN_W * 0.25))

        -- Mantener la imagen navideña anterior en los botones; el fondo del panel usa la nueva imagen de dinero.
        local buttonImageAsset = getcustomasset or getsynasset
        local buttonImageOk, buttonImage = pcall(function()
            if buttonImageAsset and isfile and isfile("YOUT_Christmas.png") then
                return buttonImageAsset("YOUT_Christmas.png")
            end
            return nil
        end)
        if buttonImageOk and buttonImage then
            local buttonImageLayer = Instance.new("ImageLabel", btn)
            buttonImageLayer.Name = "ChristmasButtonImage"
            buttonImageLayer.Size = UDim2.new(1, 0, 1, 0)
            buttonImageLayer.Position = UDim2.new(0, 0, 0, 0)
            buttonImageLayer.BackgroundTransparency = 1
            buttonImageLayer.Image = buttonImage
            buttonImageLayer.ScaleType = Enum.ScaleType.Crop
            buttonImageLayer.ImageTransparency = 0.16
            buttonImageLayer.ZIndex = 11
            buttonImageLayer.Active = false
            Instance.new("UICorner", buttonImageLayer).CornerRadius = UDim.new(0, math.floor(BTN_W * 0.25))
        end

        local bgGrad = Instance.new("UIGradient", btn)
        bgGrad.Name = "BtnGrad"
        bgGrad.Rotation = 90
        bgGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(72, 72, 72)),
            ColorSequenceKeypoint.new(0.52, Color3.fromRGB(41, 41, 41)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(20, 20, 20)),
        })

        local stroke = Instance.new("UIStroke", btn)
        stroke.Name = "NormalStroke"
        stroke.Color = Color3.fromRGB(13, 13, 13)
        stroke.Thickness = 2
        stroke.Transparency = 0.18

        local glow = Instance.new("Frame", btn)
        glow.Name = "ActiveGlow"
        glow.Size = UDim2.new(1, 0, 0, 3)
        glow.Position = UDim2.new(0, 0, 1, -3)
        glow.BackgroundColor3 = Color3.fromRGB(181, 181, 181)
        glow.BackgroundTransparency = 1
        glow.BorderSizePixel = 0
        glow.ZIndex = 11
        glow.Visible = false
        Instance.new("UICorner", glow).CornerRadius = UDim.new(1, 0)

        local label = Instance.new("TextLabel", btn)
        label.Name = "TextLabel"
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.GothamBlack
        label.TextSize = math.clamp(math.floor(BTN_W * 0.115), 10, 15)
        label.TextWrapped = true
        label.ZIndex = 12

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
            if hoverStroke then TS:Create(hoverStroke, TweenInfo.new(0.12), {Transparency = 0.1, Color = Color3.fromRGB(78, 78, 78)}):Play() end
        end)
        hubConnect(btn.MouseLeave, function()
            if active then return end
            local hoverStroke = btn:FindFirstChildOfClass("UIStroke")
            if hoverStroke then TS:Create(hoverStroke, TweenInfo.new(0.15), {Transparency = 0.45, Color = Color3.fromRGB(122, 122, 122)}):Play() end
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
    startYOUTUI()
end)