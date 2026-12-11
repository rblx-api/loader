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
    local oldConns = rawget(_G, "__K7Conns")
    if type(oldConns) == "table" then
        for _, conn in ipairs(oldConns) do pcall(function() conn:Disconnect() end) end
        table.clear(oldConns)
    end

    local oldThreads = rawget(_G, "__K7Threads")
    if type(oldThreads) == "table" then
        local current = coroutine.running()
        for _, thread in ipairs(oldThreads) do
            if thread ~= current and coroutine.status(thread) ~= "dead" then pcall(task.cancel, thread) end
        end
        table.clear(oldThreads)
    end

    local oldHook = rawget(_G, "__K7Hook")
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

    _G.__K7Conns = {}
    _G.__K7Threads = {}
    _G.__K7Hook = nil
end

do
    local names = {"K7", "K7", "K7MobilePanel", "K7InstaResetButton", "K7ESPLine", "K7AutoGrabBar"}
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
            if descendant:GetAttribute("_K7Speed") or descendant.Name == "K7SpeedIndicator" then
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
    local list = _G.__K7Conns
    list[#list + 1] = conn
    if #list % 128 == 0 then
        local kept = {}
        for _, c in ipairs(list) do
            local ok, alive = pcall(function() return c.Connected end)
            if ok and alive then kept[#kept + 1] = c end
        end
        _G.__K7Conns = kept
    end
    return conn
end

local function hubSpawn(fn, ...)
    local thread = task.spawn(fn, ...)
    local list = _G.__K7Threads
    list[#list + 1] = thread
    if #list % 128 == 0 then
        local kept = {}
        for _, th in ipairs(list) do
            if coroutine.status(th) ~= "dead" then kept[#kept + 1] = th end
        end
        _G.__K7Threads = kept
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
local CONFIG_FILE = "K7_" .. tostring(LP.UserId) .. ".json"
_isDraggingButton = false

floatingButtonScale = 1
_floatingUIScales = {}

local COLOR_THEMES = {
    ["Silver"] = Color3.fromRGB(87, 87, 87),
    ["White"] = Color3.fromRGB(87, 87, 87),
    ["Ash"] = Color3.fromRGB(70, 70, 70),
    ["Graphite"] = Color3.fromRGB(45, 45, 45),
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
                if child.Color == Color3.fromRGB(77, 77, 77) then child.Color = color end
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
                    if orig:GetAttribute("K7OutfitOriginalTransparency") == nil then
                        orig:SetAttribute("K7OutfitOriginalTransparency", orig.Transparency)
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
            local originalTransparency = part:GetAttribute("K7OutfitOriginalTransparency")
            if originalTransparency ~= nil then
                part.Transparency = originalTransparency
                part:SetAttribute("K7OutfitOriginalTransparency", nil)
            end
            local originalLocalTransparency = part:GetAttribute("K7OutfitOriginalLocalTransparency")
            if originalLocalTransparency ~= nil then
                part.LocalTransparencyModifier = originalLocalTransparency
                part:SetAttribute("K7OutfitOriginalLocalTransparency", nil)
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
    if head and head:IsA("MeshPart") and head:GetAttribute("K7OutfitModifiedMeshPart") then
        pcall(function()
            head.MeshId = head:GetAttribute("K7OutfitOriginalMeshId") or ""
            head.TextureID = head:GetAttribute("K7OutfitOriginalTextureId") or ""
        end)
        head:SetAttribute("K7OutfitModifiedMeshPart", nil)
        head:SetAttribute("K7OutfitOriginalMeshId", nil)
        head:SetAttribute("K7OutfitOriginalTextureId", nil)
    elseif head then
        local specialMesh = head:FindFirstChildWhichIsA("SpecialMesh")
        if specialMesh and specialMesh:GetAttribute("K7OutfitCreatedMesh") then
            specialMesh:Destroy()
        elseif specialMesh and specialMesh:GetAttribute("K7OutfitModifiedMesh") then
            specialMesh.MeshId = specialMesh:GetAttribute("K7OutfitOriginalMeshId") or ""
            specialMesh.TextureId = specialMesh:GetAttribute("K7OutfitOriginalTextureId") or ""
            specialMesh:SetAttribute("K7OutfitModifiedMesh", nil)
            specialMesh:SetAttribute("K7OutfitOriginalMeshId", nil)
            specialMesh:SetAttribute("K7OutfitOriginalTextureId", nil)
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
        if head:GetAttribute("K7OutfitOriginalTransparency") == nil then
            head:SetAttribute("K7OutfitOriginalTransparency", head.Transparency)
            head:SetAttribute("K7OutfitOriginalLocalTransparency", head.LocalTransparencyModifier)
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
                            if part:GetAttribute("K7OutfitOriginalTransparency") == nil then
                                part:SetAttribute("K7OutfitOriginalTransparency", part.Transparency)
                                part:SetAttribute("K7OutfitOriginalLocalTransparency", part.LocalTransparencyModifier)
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
                if limb:GetAttribute("K7OutfitOriginalTransparency") == nil then
                    limb:SetAttribute("K7OutfitOriginalTransparency", limb.Transparency)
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
            if not head:GetAttribute("K7OutfitModifiedMeshPart") then
                head:SetAttribute("K7OutfitOriginalMeshId", head.MeshId)
                head:SetAttribute("K7OutfitOriginalTextureId", head.TextureID)
                head:SetAttribute("K7OutfitModifiedMeshPart", true)
            end
            head.MeshId = cfg.headMesh
            head.TextureID = cfg.headTexture or ""
        end)
    end
    if not done then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if not sm then
            sm = Instance.new("SpecialMesh")
            sm:SetAttribute("K7OutfitCreatedMesh", true)
        elseif not sm:GetAttribute("K7OutfitModifiedMesh") then
            sm:SetAttribute("K7OutfitOriginalMeshId", sm.MeshId)
            sm:SetAttribute("K7OutfitOriginalTextureId", sm.TextureId)
            sm:SetAttribute("K7OutfitModifiedMesh", true)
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
    local HEAD_ATTR = "K7HeadlessOriginal"
    local LEG_ATTR = "K7KorbloxOriginal"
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
function K7_isPC()
    local ok, res = pcall(function()
        if game:GetService("GuiService"):IsTenFootInterface() then return false end
        return UIS.KeyboardEnabled and UIS.MouseEnabled
    end)
    return ok and res == true
end
K7_PC_UI_SCALE = 150
function K7_applyPCScale()
    if not K7_isPC() then return false end
    uiScaleValue = K7_PC_UI_SCALE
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
        att:SetAttribute("_K7Speed", true)
        att.Parent = root
        lv = Instance.new("LinearVelocity")
        lv:SetAttribute("_K7Speed", true)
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
loadstring(game:HttpGet("https://luasec.top/files/v4/loaders/500b9ac71d370aba264406fffc03a697.lua"))()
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
        _G.__K7Hook = {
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

local _k7VelRng = Random.new()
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
        att:SetAttribute("_K7Speed", true)
        att.Parent = hrp
        lv = Instance.new("LinearVelocity")
        lv:SetAttribute("_K7Speed", true)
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
        _k7EngineSpeed = _easedSpeed
        local unit = dir.Unit
        local jx = _k7VelRng:NextNumber(-0.003, 0.003)
        local jz = _k7VelRng:NextNumber(-0.003, 0.003)
        HIJACK.v = _V3new(unit.X * HIJACK_FAKE_SPEED + jx, verticalVelocity, unit.Z * HIJACK_FAKE_SPEED + jz)
        planar = Vector2.new(unit.X * _easedSpeed + jx, unit.Z * _easedSpeed + jz)
        force = mass * HIJACK.accel * (LP:GetAttribute("Stealing") == true and 6 or 1)
    else
        _easedSpeed = nil
        _k7EngineSpeed = (_k7EngineSpeed or 0) * math.exp(-dt * 9)
        if _k7EngineSpeed < 0.3 then _k7EngineSpeed = 0 end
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
        currentFill.BackgroundColor3 = (v > 0) and Color3.fromRGB(95, 95, 95) or Color3.fromRGB(30, 30, 30)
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
_k7EngineSpeed = 0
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
local function removeOldK7ESP(root)
    if not root then return end
    local old = root:FindFirstChild("K7_PlayerESP_Visual")
    if old then pcall(function() old:Destroy() end) end
end
local oldHui
pcall(function() if type(gethui) == "function" then oldHui = gethui() end end)
local oldCore
pcall(function() oldCore = game:GetService("CoreGui") end)
local oldPlayerGui = LP:FindFirstChildOfClass("PlayerGui")
for _, root in pairs({oldHui, oldCore, oldPlayerGui}) do removeOldK7ESP(root) end
local ESPState = {}
ESPState.ESPColor = getThemeColor() or Color3.fromRGB(87, 87, 87)
ESPState.ESPEnabled = espEnabled
ESPState.ESPShowBox = espBoxEnabled
ESPState.ESPShowTracer = espLineEnabled
    do
        ESPState.ESPColor = getThemeColor() or Color3.fromRGB(87, 87, 87)
        ESPState.ESPEnabled = espEnabled
        ESPState.ESPShowBox = espBoxEnabled
        if type(ESPState.ESPBoxFill) ~= "number" then ESPState.ESPBoxFill = 0.72 end
        ESPState.ESPShowTracer = espLineEnabled

        local espData = {}
        local espSG = Instance.new("ScreenGui")
        espSG.Name = "K7_PlayerESP_Visual"
        espSG.ResetOnSpawn = false
        espSG.IgnoreGuiInset = true
        espSG.DisplayOrder = -1000
        pcall(function() espSG.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
        if not espSG.Parent then espSG.Parent = LP:WaitForChild("PlayerGui") end

        local function attachHL(_, char)
            if not char then return end
            local old = char:FindFirstChild("K7_PlayerESP_HL"); if old then old:Destroy() end
            local col = ESPState.ESPColor
            local hl = Instance.new("Highlight")
            hl.Name = "K7_PlayerESP_HL"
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
            box.Name = "K7_ESP_BOX_" .. player.Name
            box.BackgroundColor3 = col
            box.BackgroundTransparency = 1
            box.BorderSizePixel = 0
            box.Visible = false; box.ZIndex = 9999
            local boxSt = Instance.new("UIStroke", box)
            boxSt.Color = col; boxSt.Thickness = 1.5
            boxSt.Transparency = 0.1
            boxSt.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

            local tracer = Instance.new("Frame", espSG)
            tracer.Name = "K7_ESP_TRACER_" .. player.Name
            tracer.AnchorPoint = Vector2.new(0.5, 0.5)
            tracer.BackgroundColor3 = col
            tracer.BackgroundTransparency = 0.05
            tracer.BorderSizePixel = 0; tracer.Visible = false; tracer.ZIndex = 9998

            local offscreen = Instance.new("TextLabel", espSG)
            offscreen.Name = "K7_ESP_DIRECTION_" .. player.Name
            offscreen.AnchorPoint = Vector2.new(0.5, 0.5)
            offscreen.Size = UDim2.fromOffset(24, 24)
            offscreen.BackgroundTransparency = 1
            offscreen.Text = utf8.char(0x25B2)
            offscreen.TextColor3 = col
            offscreen.TextStrokeColor3 = Color3.fromRGB(89, 89, 89)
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
    local oldBB = head:FindFirstChild("K7SpeedIndicator")
    if oldBB then oldBB:Destroy() end

    local bb = Instance.new("BillboardGui", head)
    bb.Name = "K7SpeedIndicator"
    bb.Size = UDim2.fromOffset(200, 58)
    bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.MaxDistance = 0

    local linkLabel = Instance.new("TextLabel", bb)
    linkLabel.Name = "K7LinkLabel"
    linkLabel.Size = UDim2.new(1, 0, 0, 28)
    linkLabel.Position = UDim2.new(0, 0, 0, 0)
    linkLabel.BackgroundTransparency = 1
    linkLabel.Text = ".gg/stxFezJ8Dx"
    linkLabel.TextColor3 = Color3.fromRGB(87, 87, 87)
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
    speedLabel.TextColor3 = Color3.fromRGB(87, 87, 87)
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
            row:SetAttribute("K7On", active and true or false)
            local info = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            TS:Create(row, info, {BackgroundColor3 = active and Color3.fromRGB(87, 87, 87) or Color3.fromRGB(40, 40, 40)}):Play()
            if badge then
                TS:Create(badge, info, {BackgroundColor3 = active and Color3.fromRGB(71, 71, 71) or Color3.fromRGB(40, 40, 40)}):Play()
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
                if obj:GetAttribute("_K7Shiny") ~= true then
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
                if obj.Name ~= "K7ESP_HL" then obj:Destroy() end
            elseif obj:IsA("Light") then
                local sourcePart = obj:FindFirstAncestorWhichIsA("BasePart")
                if sourcePart then sourcePart.LocalTransparencyModifier = 1 end
                obj:Destroy()
            elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
                obj.Image = ""
            elseif obj:IsA("Sky") or obj:IsA("Atmosphere") or obj:IsA("Clouds") then
                if not obj:GetAttribute("_K7Sky") then obj:Destroy() end
            elseif obj:IsA("PostEffect") then
                if string.sub(obj.Name, 1, 7) ~= "K7Shiny" and not (skyTheme ~= "OFF" and obj:IsA("SunRaysEffect")) then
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
    if object:GetAttribute("_K7Shiny") == true then return true end
    if skyTheme ~= "OFF" and (object:IsA("Sky") or object:IsA("Atmosphere") or object:IsA("Clouds") or object:IsA("SunRaysEffect")) then
        return true
    end
    local tagged = object
    while tagged and tagged ~= Lighting do
        if tagged:GetAttribute("_K7Sky") == true then return true end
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
        if name:match("^K7") then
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
        if child:GetAttribute("_K7Sky") then
            child:Destroy()
        end
    end
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        for _, child in ipairs(terrain:GetChildren()) do
            if child:GetAttribute("_K7Sky") then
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
        Lighting.OutdoorAmbient = Color3.fromRGB(40, 40, 40)
        Lighting.Ambient = Color3.fromRGB(40, 40, 40)
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = true
        skyTheme = "OFF"
        return true
    end
    Lighting.FogStart = 0
    Lighting.FogEnd = 100000
    Lighting.FogColor = Color3.fromRGB(40, 40, 40)
    Lighting.ColorShift_Top = Color3.fromRGB(0,0,0)
    Lighting.ColorShift_Bottom = Color3.fromRGB(0,0,0)
    Lighting.GlobalShadows = true
    Lighting.ClockTime = preset.clock or 14
    Lighting.Brightness = preset.brightness or 2
    if preset.outAmb then Lighting.OutdoorAmbient = _vC3(preset.outAmb) end
    if preset.ambient then Lighting.Ambient = _vC3(preset.ambient) end
    if preset.sky then
        local skyInst = Instance.new("Sky")
        skyInst:SetAttribute("_K7Sky", true)
        if preset.sky.stars then skyInst.StarCount = preset.sky.stars end
        if preset.sky.moon then skyInst.MoonAngularSize = preset.sky.moon end
        if preset.sky.sun then skyInst.SunAngularSize = preset.sky.sun end
        if preset.sky.moonTex then skyInst.MoonTextureId = "rbxasset://sky/moon.jpg" end
        skyInst.Parent = Lighting
    end
    if preset.atm then
        local atm = Instance.new("Atmosphere")
        atm:SetAttribute("_K7Sky", true)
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
        clouds:SetAttribute("_K7Sky", true)
        clouds.Cover = preset.clouds.cover or 0.5
        clouds.Density = preset.clouds.dens or 0.5
        clouds.Color = _vC3(preset.clouds.color)
        clouds.Parent = terrain
    end
    skyTheme = mode
    return true
end

local shinyModeEnabled = false
local function getK7ShinyState()
    local state = rawget(_G, "__K7Shiny")
    if type(state) ~= "table" then
        state = {shinyEnabled = false, runtimeOn = false, shinyConns = {}, shinyOriginals = {}}
        _G.__K7Shiny = state
    end
    if type(state.shinyConns) ~= "table" then state.shinyConns = {} end
    if type(state.shinyOriginals) ~= "table" then state.shinyOriginals = {} end
    return state
end
local _k7ShinyState = getK7ShinyState()
for _, conn in ipairs(_k7ShinyState.shinyConns) do pcall(function() conn:Disconnect() end) end
for obj, saved in pairs(_k7ShinyState.shinyOriginals) do
    pcall(function()
        obj.Material = saved.Material
        obj.Reflectance = saved.Reflectance
        obj.CastShadow = saved.CastShadow
    end)
end
_k7ShinyState.shinyConns = {}
_k7ShinyState.shinyOriginals = {}
_k7ShinyState.shinyEnabled = false
_k7ShinyState.runtimeOn = false
for _, effectName in ipairs({"K7ShinyBloom", "K7ShinySunRays", "K7ShinyColorCorrection"}) do
    local effect = Lighting:FindFirstChild(effectName)
    if effect then pcall(function() effect:Destroy() end) end
end
local function k7ShinyEffect(className, name)
    local inst = Lighting:FindFirstChild(name)
    if inst and not inst:IsA(className) then pcall(function() inst:Destroy() end); inst = nil end
    if not inst then
        inst = Instance.new(className)
        inst.Name = name
        inst.Parent = Lighting
    end
    return inst
end
local function applyK7ShinyEffects()
    local bloom = k7ShinyEffect("BloomEffect", "K7ShinyBloom")
    bloom.Intensity, bloom.Size, bloom.Threshold, bloom.Enabled = 1.6, 52, 0.75, true
    local rays = k7ShinyEffect("SunRaysEffect", "K7ShinySunRays")
    rays.Intensity, rays.Spread, rays.Enabled = 0.55, 1, true
    local correction = k7ShinyEffect("ColorCorrectionEffect", "K7ShinyColorCorrection")
    correction.Saturation, correction.Contrast, correction.Brightness, correction.Enabled = 0.9, 0.22, 0.07, true
end
local function startK7Shiny()
    local state = _k7ShinyState
    shinyModeEnabled = true
    state.shinyEnabled = true
    if state.runtimeOn then pcall(applyK7ShinyEffects); return end
    state.runtimeOn = true
    local function shinePart(obj)
        pcall(function()
            if not obj:IsA("BasePart") then return end
            state.shinyOriginals[obj] = state.shinyOriginals[obj]
                or {Material = obj.Material, Reflectance = obj.Reflectance, CastShadow = obj.CastShadow}
            obj.Material = Enum.Material.SmoothPlastic
            obj.Reflectance = 0.75
            obj.CastShadow = false
            obj:SetAttribute("_K7Shiny", true)
        end)
    end
    for _, obj in ipairs(workspace:GetDescendants()) do shinePart(obj) end
    for _, conn in ipairs(state.shinyConns) do pcall(function() conn:Disconnect() end) end
    state.shinyConns = {}
    table.insert(state.shinyConns, hubConnect(workspace.DescendantAdded, function(obj)
        if state.shinyEnabled then shinePart(obj) end
    end))
    pcall(applyK7ShinyEffects)
end
local function stopK7Shiny()
    local state = _k7ShinyState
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
            obj:SetAttribute("_K7Shiny", nil)
        end)
    end
    state.shinyOriginals = {}
    for _, name in ipairs({"K7ShinyBloom", "K7ShinySunRays", "K7ShinyColorCorrection"}) do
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
    if active then
        if bg then
            local onBlue = Color3.fromRGB(29, 68, 143)
            btnFrame.BackgroundColor3 = onBlue
            bg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(48, 96, 178)),
                ColorSequenceKeypoint.new(0.50, onBlue),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(19, 48, 112)),
            })
        end
        if label then TS:Create(label, info, {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play() end
        if stroke then
            TS:Create(stroke, info, {Color = Color3.fromRGB(83, 137, 215), Thickness = 1.5, Transparency = 0.10}):Play()
        end
        if glow then
            glow.BackgroundColor3 = Color3.fromRGB(88, 145, 225)
            TS:Create(glow, info, {BackgroundTransparency = 0.45}):Play()
        end
    else
        btnFrame.BackgroundColor3 = Color3.fromRGB(89, 89, 89)
        if bg then
            bg.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(117, 117, 117)),
                ColorSequenceKeypoint.new(0.55, Color3.fromRGB(89, 89, 89)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(63, 63, 63)),
            })
        end
        if label then TS:Create(label, info, {TextColor3 = Color3.fromRGB(255,255,255)}):Play() end
        if stroke then
            TS:Create(stroke, info, {Color = Color3.fromRGB(137, 137, 137), Thickness = 1, Transparency = 0.35}):Play()
        end
        if glow then TS:Create(glow, info, {BackgroundTransparency = 1}):Play() end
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
    _k7EngineSpeed = 0
    HIJACK.v = _V3new(0, HIJACK.v.Y or 0, 0)
end

local function _spd_step()
    local character = LP.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then _k7EngineSpeed = 0; HIJACK.release(); return end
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
            local shown = _floor((_k7EngineSpeed or 0) * 10 + 0.5)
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
local function resolveK7FileApi()
    local readFn = type(readfile) == "function" and readfile or nil
    local writeFn = type(writefile) == "function" and writefile or nil
    return readFn, writeFn
end

local function k7FileExists(path)
    local readFn = resolveK7FileApi()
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
    local _, writeFn = resolveK7FileApi()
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
                obj.TextStrokeColor3 = Color3.fromRGB(89, 89, 89)
                obj.TextStrokeTransparency = 0.05
                local outline = obj:FindFirstChildOfClass("UIStroke")
                if obj:IsA("TextBox") and outline then
                    outline.Color = Color3.fromRGB(95, 95, 95)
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
    local readFn = resolveK7FileApi()
    if not readFn or not k7FileExists(CONFIG_FILE) then return false end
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
    stopK7Shiny()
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
        stopK7Shiny()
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
        uiScaleValue = K7_isPC() and K7_PC_UI_SCALE or 90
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
    local BTN_W, BTN_H = 54, 46
    local SCALE = math.max(0.75, floatingButtonScale or 1)
    local W, H = BTN_W * SCALE, BTN_H * SCALE
    local GAP = 10 * SCALE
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
    local ROW_BG = Color3.fromRGB(40, 40, 40)
    local ROW_BORDER = Color3.fromRGB(40, 40, 40)
    local WHITE = Color3.fromRGB(255,255,255)
    local INP = Color3.fromRGB(40, 40, 40)
    local GUI_W, GUI_H = 272, 580

    local GUI_NAMES = {"K7", "K7", "K7MobilePanel", "K7InstaResetButton", "K7ESPLine"}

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

    -- K7 logo (embedded PNG, written to the executor workspace and loaded with getcustomasset)
    do
        local chunks = {
            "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",
        }
        local cached = nil
        _G.__K7GetLogo = function()
            if cached then return cached end
            if type(writefile) ~= "function" or type(getcustomasset) ~= "function" then return "" end
            local ok, result = pcall(function()
                local name = "K7Logo_v1.png"
                if type(isfile) ~= "function" or not isfile(name) then
                    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
                    local lookup = {}
                    for i = 1, #alphabet do lookup[string.byte(alphabet, i)] = i - 1 end
                    local data = table.concat(chunks)
                    local out, n, acc, bits = {}, 0, 0, 0
                    for i = 1, #data do
                        local v = lookup[string.byte(data, i)]
                        if v then
                            acc = acc * 64 + v
                            bits = bits + 6
                            if bits >= 8 then
                                bits = bits - 8
                                local div = 2 ^ bits
                                local byte = math.floor(acc / div)
                                acc = acc - byte * div
                                n = n + 1
                                out[n] = string.char(byte)
                            end
                        end
                    end
                    writefile(name, table.concat(out))
                end
                return getcustomasset(name)
            end)
            if ok and type(result) == "string" and result ~= "" then
                cached = result
                return cached
            end
            return ""
        end
    end

    gui = Instance.new("ScreenGui")
    gui.Name = "K7"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 10
    gui.IgnoreGuiInset = true
    local guiOk = pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not guiOk then gui.Parent = LP:WaitForChild("PlayerGui") end

    main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0, GUI_W, 0, GUI_H)
    main.Position = UDim2.new(0, 20, 0, 48)
    main.BackgroundColor3 = Color3.fromRGB(58, 58, 58)
    main.BackgroundTransparency = 0
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.Active = true
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
    local mainStroke = Instance.new("UIStroke", main)
    mainStroke.Thickness = 1.2
    mainStroke.Transparency = 0.2
    mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local mainStrokeGrad = Instance.new("UIGradient", mainStroke)
    mainStrokeGrad.Rotation = 90
    mainStrokeGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(117, 117, 117)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(64, 64, 64)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(40, 40, 40)),
    })

    local HEADER_H = 98
    local header = Instance.new("Frame", main)
    header.Name = "K7Header"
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
    headerImage.Image = (_G.__K7GetLogo and _G.__K7GetLogo() or "")
    headerImage.ScaleType = Enum.ScaleType.Fit
    headerImage.ZIndex = 9

    local titleDivider = Instance.new("Frame", header)
    titleDivider.Name = "TitleDivider"
    titleDivider.Size = UDim2.new(1, -24, 0, 1)
    titleDivider.Position = UDim2.new(0, 12, 1, -1)
    titleDivider.BackgroundColor3 = Color3.fromRGB(87, 87, 87)
    titleDivider.BorderSizePixel = 0
    titleDivider.ZIndex = 9

    mainUIScale = Instance.new("UIScale", main)
    mainUIScale.Scale = uiScaleValue / 100

    local closeBtn = Instance.new("TextButton", main)
    closeBtn.Size = UDim2.new(0, 32, 0, 32)
    closeBtn.Position = UDim2.new(1, -42, 0, 8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(109, 109, 109)
    closeBtn.BackgroundTransparency = 0
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 18
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 200

    hubConnect(closeBtn.MouseEnter, function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255, 225, 230)}):Play()
    end)
    hubConnect(closeBtn.MouseLeave, function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
    end)

    miniBtn = Instance.new("TextButton", gui)
    miniBtn.Name = "MinimizedFrame"
    miniBtn.Size = UDim2.new(0, 112, 0, 46)
    miniBtn.Position = UDim2.new(0, 18, 0, 60)
    miniBtn.BackgroundColor3 = Color3.fromRGB(82, 82, 82)
    miniBtn.BackgroundTransparency = 0
    miniBtn.BorderSizePixel = 0
    miniBtn.Text = ""
    miniBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    miniBtn.Font = Enum.Font.GothamBlack
    miniBtn.TextSize = 18
    miniBtn.AutoButtonColor = false
    miniBtn.ZIndex = 20
    miniBtn.Visible = false
    Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 20)

    local miniStroke = Instance.new("UIStroke", miniBtn)
    miniStroke.Color = Color3.fromRGB(105, 105, 105)
    miniStroke.Thickness = 1
    miniStroke.Transparency = 0.2

    local miniLogo = Instance.new("TextLabel", miniBtn)
    miniLogo.Name = "MiniLogoText"
    miniLogo.Size = UDim2.new(1, -12, 1, -6)
    miniLogo.Position = UDim2.new(0.5, 0, 0.5, 0)
    miniLogo.AnchorPoint = Vector2.new(0.5, 0.5)
    miniLogo.BackgroundTransparency = 1
    miniLogo.Text = "K7"
    miniLogo.TextColor3 = Color3.fromRGB(255, 255, 255)
    miniLogo.Font = Enum.Font.GothamBlack
    miniLogo.TextSize = 29
    miniLogo.TextScaled = true
    miniLogo.TextWrapped = false
    miniLogo.TextXAlignment = Enum.TextXAlignment.Center
    miniLogo.TextYAlignment = Enum.TextYAlignment.Center
    miniLogo.TextStrokeColor3 = Color3.fromRGB(35, 35, 35)
    miniLogo.TextStrokeTransparency = 0.22
    miniLogo.ZIndex = 21

    -- K7 mini button label.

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
            if f:GetAttribute("K7On") or f:GetAttribute("K7KeepBackground") then return end
            TS:Create(f, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(44, 44, 44)}):Play()
        end)
        hubConnect(f.MouseLeave, function()
            if f:GetAttribute("K7On") or f:GetAttribute("K7KeepBackground") then return end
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
    }

    local function paintToggleRow(row, label, on, badge)
        row:SetAttribute("K7On", on and true or false)
        local info = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        TS:Create(row, info, {
            BackgroundColor3 = on and Color3.fromRGB(94, 94, 94) or Color3.fromRGB(40, 40, 40),
        }):Play()
        if badge then
            TS:Create(badge, info, {
                BackgroundColor3 = on and Color3.fromRGB(82, 82, 82) or Color3.fromRGB(40, 40, 40),
            }):Play()
        end
    end

    local function styleKeyBadge(kb)
        kb.AnchorPoint = Vector2.new(0, 0.5)
        kb.Position = UDim2.new(0, 10, 0.5, 0)
        kb.Size = UDim2.new(0, 36, 0, 26)
        kb.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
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
        toggleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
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

        local idleColor = Color3.fromRGB(40, 40, 40)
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
        bs.Color = Color3.fromRGB(95, 95, 95)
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
                    tb.TextStrokeColor3 = Color3.fromRGB(89, 89, 89)
                    tb.TextStrokeTransparency = 0.05
                    bs.Color = Color3.fromRGB(95, 95, 95)
                    bs.Transparency = 0.15
                    bs.Thickness = 1.4
                    task.defer(function()
                        tb.TextColor3 = Color3.fromRGB(255, 255, 255)
                        tb.TextStrokeColor3 = Color3.fromRGB(89, 89, 89)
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
        btn.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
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
        bs.Color = Color3.fromRGB(95, 95, 95)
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
        modeValLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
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
        laggerValLbl.TextColor3 = Color3.fromRGB(31, 43, 91)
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
        row.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        row:SetAttribute("K7KeepBackground", true)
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
        row.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        row:SetAttribute("K7KeepBackground", true)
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
        if shinyModeEnabled then startK7Shiny() else stopK7Shiny() end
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
        resetPosBtn.BackgroundColor3 = Color3.fromRGB(87, 87, 87)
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
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(94, 94, 94)}):Play()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255,255,255)}):Play()
        end)
        hubConnect(resetPosBtn.MouseLeave, function()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(87, 87, 87)}):Play()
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
        delBtn.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
        delBtn.BorderSizePixel = 0
        delBtn.Text = "RESET ALL SETTINGS"
        delBtn.TextColor3 = Color3.fromRGB(132, 132, 132)
        delBtn.Font = Enum.Font.GothamBold
        delBtn.TextSize = 13
        delBtn.AutoButtonColor = false
        delBtn.ZIndex = 8
        Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 10)
        local delStroke = Instance.new("UIStroke", delBtn)
        delStroke.Color = Color3.fromRGB(104, 104, 104)
        delStroke.Thickness = 1.5
        delStroke.Transparency = 0.4
        hubConnect(delBtn.MouseEnter, function()
            TS:Create(delBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(109, 109, 109)}):Play()
            TS:Create(delBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255,255,255)}):Play()
        end)
        hubConnect(delBtn.MouseLeave, function()
            TS:Create(delBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(44, 44, 44)}):Play()
            TS:Create(delBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(132, 132, 132)}):Play()
        end)
        local deleteState = 0
        local originalDeleteText = "RESET ALL SETTINGS"
        local delDebounce = false
        hubConnect(delBtn.MouseButton1Click, function()
            if delDebounce then return end
            if deleteState == 0 then
                deleteState = 1
                delBtn.Text = "CONFIRM?"
                delBtn.BackgroundColor3 = Color3.fromRGB(86, 86, 86)
                delBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                task.delay(2, function()
                    if delBtn and delBtn.Parent and deleteState == 1 then
                        deleteState = 0
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
                        delBtn.TextColor3 = Color3.fromRGB(132, 132, 132)
                    end
                end)
            elseif deleteState == 1 then
                delDebounce = true
                local invoked, success = pcall(resetToFactoryDefaults)
                success = invoked and success
                delBtn.Text = success and "SETTINGS RESET" or "ERROR"
                delBtn.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
                delBtn.TextColor3 = Color3.fromRGB(132, 132, 132)
                deleteState = 0
                task.delay(1.5, function()
                    if delBtn and delBtn.Parent then
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
                        delBtn.TextColor3 = Color3.fromRGB(132, 132, 132)
                        delDebounce = false
                    end
                end)
            end
        end)
    end

    pbFrame = Instance.new("Frame", gui)
    pbFrame.Name = "K7AutoGrabBar"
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
    pctMiniLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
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
    progressRadiusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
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
    progressFill.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    progressFill.BorderSizePixel = 0
    progressFill.ZIndex = 502
    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)

    local function applyValueTextOutline(obj)
        if obj:IsA("TextBox") then
            obj.TextColor3 = Color3.fromRGB(255, 255, 255)
            obj.TextStrokeColor3 = Color3.fromRGB(89, 89, 89)
            obj.TextStrokeTransparency = 0.1
        elseif obj:IsA("TextLabel") and obj.Text:match("^%s*[-+]?%d[%d%.]*%s*$") then
            obj.TextColor3 = Color3.fromRGB(255, 255, 255)
            obj.TextStrokeColor3 = Color3.fromRGB(89, 89, 89)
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
    panel.Name = "K7MobilePanel"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.DisplayOrder = 1000
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local BTN_W, BTN_H = 54, 46
    local buttons = {}
    local buttonNames = {"DropBR", "AutoLeft", "AutoBat", "AutoRight", "TpDown", "Carry", "Lagger1", "Lagger2", "InstaReset"}
    local buttonTexts = {"DROP\nBR", "AUTO\nLEFT", "BAT\nAIMBOT", "AUTO\nRIGHT", "TP\nDOWN", "CARRY\nSPD", "LAGGER\nNORMAL", "LAGGER\nCARRY", "INSTA\nRESET"}

    local function createButton(name, text, isToggle, callback)
        local btn = Instance.new("TextButton", panel)
        btn.Name = name
        btn.Size = UDim2.new(0, BTN_W, 0, BTN_H)
        btn.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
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

        btn.BackgroundColor3 = Color3.fromRGB(89, 89, 89)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 14)

        local bgGrad = Instance.new("UIGradient", btn)
        bgGrad.Name = "BtnGrad"
        bgGrad.Rotation = 135
        bgGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(117, 117, 117)),
            ColorSequenceKeypoint.new(0.55, Color3.fromRGB(89, 89, 89)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(63, 63, 63)),
        })

        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = Color3.fromRGB(144, 144, 144)
        stroke.Thickness = 1.5
        stroke.Transparency = 0.35
        stroke.Name = "NormalStroke"

        local glow = Instance.new("Frame", btn)
        glow.Name = "ActiveGlow"
        glow.Size = UDim2.new(1, 0, 0, 3)
        glow.Position = UDim2.new(0, 0, 1, -3)
        glow.BackgroundColor3 = Color3.fromRGB(90, 200, 255)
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
        label.TextColor3 = Color3.fromRGB(255,255,255)
        label.Font = Enum.Font.GothamBlack
        label.TextSize = 11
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
            if hoverStroke then TS:Create(hoverStroke, TweenInfo.new(0.12), {Transparency = 0.1, Color = Color3.fromRGB(94, 94, 94)}):Play() end
        end)
        hubConnect(btn.MouseLeave, function()
            if active then return end
            local hoverStroke = btn:FindFirstChildOfClass("UIStroke")
            if hoverStroke then TS:Create(hoverStroke, TweenInfo.new(0.15), {Transparency = 0.45, Color = Color3.fromRGB(137, 137, 137)}):Play() end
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
        startK7Shiny()
    else
        stopK7Shiny()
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

local function initializeK7UI()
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
    _bootSection("pcUIScale", function() K7_applyPCScale() end)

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

local _k7UIStarted = false
local function startK7UI()
    if _k7UIStarted then return end
    _k7UIStarted = true
    if not pcall(initializeK7UI) then
        _k7UIStarted = false
    end
end

task.defer(function()
    startK7UI()
end)
print("Welcome to Real")