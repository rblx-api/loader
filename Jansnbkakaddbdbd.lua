--- leaked by https://discord.gg/nN2v7GbjNu
local SunburnSource = {}
if _G.RivalHubRunning then
    warn("[SUNBURN] Instancia previa detectada. Se recomienda rejoin si hay comportamiento errático.")
end
_G.RivalHubRunning = false
_G.__RivalHubMainOriginalPos = nil

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local HS = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
if not LP then
    local _lpConn
    _lpConn = Players.PlayerAdded:Connect(function(p) LP = p end)
    local _t0 = tick()
    while not LP and tick() - _t0 < 15 do task.wait(0.1) end
    if _lpConn then _lpConn:Disconnect() end
end
if not LP then
    warn("[SUNBURN] LocalPlayer no disponible en 15s. Abortando.")
    return
end

local pgui = LP:WaitForChild("PlayerGui", 20)
if not pgui then
    warn("[SUNBURN] PlayerGui no cargó en 20s. Abortando.")
    return
end

local camera = Workspace.CurrentCamera

local SoundService = game:GetService("SoundService")

SunburnSource.MVP_REDRUM_URL = "https://file.garden/algLafWA1jk8WMfK/redrum_spotdown.org%202.mp3"
SunburnSource.MVP_REDRUM_FILE = "mvp_redrum.mp3"
local mvpRedrumAsset = nil
local mvpFullRedrumSound = nil
local mvpMusicRequest = 0
local mvpMusicRefreshers = {}

local function getMVPRedrumAsset()
    if mvpRedrumAsset then return mvpRedrumAsset end

    local assetLoader = getcustomasset or getsynasset
    if type(assetLoader) ~= "function" or type(writefile) ~= "function" then
        return nil, "custom asset functions unavailable"
    end

    local exists = false
    if type(isfile) == "function" then
        local okExists, result = pcall(isfile, SunburnSource.MVP_REDRUM_FILE)
        exists = okExists and result == true
    end

    if not exists then
        local okDownload, data = pcall(function()
        end)
        if not okDownload or type(data) ~= "string" or #data < 256 then
            return nil, "could not download redrum"
        end

        local okWrite = pcall(writefile, SunburnSource.MVP_REDRUM_FILE, data)
        if not okWrite then
            return nil, "could not save redrum"
        end
    end

    local okAsset, asset = pcall(assetLoader, SunburnSource.MVP_REDRUM_FILE)
    if not okAsset or type(asset) ~= "string" or asset == "" then
        return nil, "could not create redrum asset"
    end

    mvpRedrumAsset = asset
    return asset
end

local function makeMVPRedrumSound(startAt, name)
    local asset, err = getMVPRedrumAsset()
    if not asset then
        warn("[SUNBURN Music] " .. tostring(err))
        return nil
    end

    local sound = Instance.new("Sound")
    sound.Name = name or "MVPRedrum"
    sound.SoundId = asset
    sound.Volume = 1
    sound.Looped = false
    sound.Parent = SoundService

    local startPosition = math.max(0, tonumber(startAt) or 0)
    pcall(function() sound.TimePosition = startPosition end)
    pcall(function() sound:Play() end)

    task.spawn(function()
        local startedWaiting = tick()
        while sound.Parent and not sound.IsLoaded and tick() - startedWaiting < 8 do
            task.wait(0.05)
        end
        if sound.Parent then
            pcall(function()
                sound.TimePosition = startPosition
                if not sound.Playing then sound:Play() end
            end)
        end
    end)

    return sound
end

local function stopMVPFullRedrum()
    mvpMusicRequest = mvpMusicRequest + 1
    if mvpFullRedrumSound then
        pcall(function() mvpFullRedrumSound:Stop() end)
        pcall(function() mvpFullRedrumSound:Destroy() end)
        mvpFullRedrumSound = nil
    end
end


_G.RivalHubRunning = true
_G.RivalHubSession = (_G.RivalHubSession or 0) + 1
local _mySession = _G.RivalHubSession

-- SUNBURN / Normal + Navidad. Original anime backgrounds are bundled below.
SunUI = {effects = true, animated = {}, cards = {}, scenes = {}, modeButtons = {},
    tweens = setmetatable({}, {__mode = "k"}), backgroundRevision = 0, width = 360, height = 560}

function SunUI.new(class, parent, props)
    local object = Instance.new(class)
    if object:IsA("GuiObject") then object.BorderSizePixel = 0 end
    for key, value in pairs(props or {}) do object[key] = value end
    object.Parent = parent
    if SunUI.trackColor then SunUI.trackColor(object) end
    return object
end
function SunUI.round(object, radius)
    local corner = object:FindFirstChildOfClass("UICorner") or Instance.new("UICorner", object)
    corner.CornerRadius = radius == "circle" and UDim.new(1, 0) or UDim.new(0, radius or 12)
    return corner
end
function SunUI.stroke(object, color, transparency, thickness)
    return SunUI.new("UIStroke", object, {Color = color, Transparency = transparency or 0,
        Thickness = thickness or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border})
end
function SunUI.text(parent, text, position, size, fontSize, color, z)
    return SunUI.new("TextLabel", parent, {Text = text, Position = position, Size = size,
        BackgroundTransparency = 1, TextColor3 = color or SunUI.palette.ink,
        Font = Enum.Font.GothamMedium, TextSize = fontSize or 12, ZIndex = z or 8,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd})
end
function SunUI.tween(object, props, seconds)
    if not object or not object.Parent then return end
    local old = SunUI.tweens[object]
    if old then old:Cancel() end
    local tween = TS:Create(object, TweenInfo.new(SunUI.effects and (seconds or 0.18) or 0,
        Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props)
    SunUI.tweens[object] = tween
    tween.Completed:Connect(function()
        if SunUI.tweens[object] == tween then SunUI.tweens[object] = nil end
    end)
    tween:Play()
    return tween
end

-- Shared seasonal artwork, palette and presentation. Gameplay state is independent.
SunUI.normalPalette = {
    ink = Color3.fromRGB(247, 247, 251), muted = Color3.fromRGB(164, 169, 183),
    gold = Color3.fromRGB(245, 76, 101), coral = Color3.fromRGB(255, 113, 133),
    base = Color3.fromRGB(12, 14, 21), panel = Color3.fromRGB(23, 26, 36),
    edge = Color3.fromRGB(83, 89, 111), secondary = Color3.fromRGB(245, 76, 101),
}
SunUI.winterPalette = {
    ink = Color3.fromRGB(255, 249, 236), muted = Color3.fromRGB(174, 192, 184),
    gold = Color3.fromRGB(229, 69, 86), coral = Color3.fromRGB(241, 186, 107),
    base = Color3.fromRGB(12, 17, 17), panel = Color3.fromRGB(24, 31, 28),
    edge = Color3.fromRGB(72, 92, 81), secondary = Color3.fromRGB(74, 185, 132),
}
SunUI.themeMode = "Navidad"
SunUI.backgroundSets = {Normal = {"102515656498348", "127901468063635", "105961625407461", "116596355964145", "111435012367478"}, Navidad = {"131684826599709", "140272391850646"}}
SunUI.backgroundNames = {["102515656498348"] = "FONDO 1", ["127901468063635"] = "FONDO 2", ["105961625407461"] = "FONDO 3", ["116596355964145"] = "FONDO 4", ["111435012367478"] = "FONDO 5", ["131684826599709"] = "ANIME NAVIDAD 1", ["140272391850646"] = "ANIME NAVIDAD 2", cozy = "ANIME NAVIDAD 1", market = "ANIME NAVIDAD 2"}
SunUI.assetCache, SunUI.assetErrors, SunUI.modeButtons = {}, {}, {}
SunUI.modeBackgrounds = {Normal = 1, Navidad = 1}
SunUI.snowEnabled, SunUI.introEnabled = true, true
SunUI.configFile = "SUNBURN_" .. tostring(LP.UserId) .. ".json"
-- Read presentation before showing the intro; the full loader runs at boot.
do
    local reader = readfile
    if type(reader) == "function" then
        for _, path in ipairs({SunUI.configFile, "BLESS_VS_" .. tostring(LP.UserId) .. ".json"}) do
            local ok, saved = pcall(function() return HS:JSONDecode(reader(path)) end)
            if ok and type(saved) == "table" then
                if saved.visualMode == "Normal" or saved.visualMode == "Navidad" then SunUI.themeMode = saved.visualMode end
                SunUI.introEnabled = saved.introEnabled ~= false
                SunUI.snowEnabled = saved.seasonalSnow ~= false
                if type(saved.modeBackgrounds) == "table" then SunUI.modeBackgrounds = saved.modeBackgrounds end
                break
            end
        end
    end
end
SunUI.palette = SunUI.themeMode == "Navidad" and SunUI.winterPalette or SunUI.normalPalette
-- Remember palette roles so already-open windows change with the mode.
SunUI.gradientRoles = setmetatable({}, {__mode = "k"})
function SunUI.colorRole(color)
    if not color then return nil end
    for _, role in ipairs({"base", "panel", "edge", "ink", "muted", "gold", "coral", "secondary"}) do
        local value = SunUI.palette[role]
        if value and math.abs(color.R - value.R) < 0.001 and math.abs(color.G - value.G) < 0.001 and math.abs(color.B - value.B) < 0.001 then return role end
    end
    return nil
end
function SunUI.trackColor(object)
    if object:IsA("GuiObject") then
        if not object:GetAttribute("SunburnBackgroundRole") then object:SetAttribute("SunburnBackgroundRole", SunUI.colorRole(object.BackgroundColor3)) end
        if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
            if not object:GetAttribute("SunburnTextRole") then object:SetAttribute("SunburnTextRole", SunUI.colorRole(object.TextColor3)) end
        end
    elseif object:IsA("UIStroke") then
        if not object:GetAttribute("SunburnStrokeRole") then object:SetAttribute("SunburnStrokeRole", SunUI.colorRole(object.Color)) end
    elseif object:IsA("UIGradient") and not SunUI.gradientRoles[object] and object.Color then
        local points = {}
        for _, point in ipairs(object.Color.Keypoints) do points[#points + 1] = {time = point.Time, color = point.Value, role = SunUI.colorRole(point.Value)} end
        SunUI.gradientRoles[object] = points
    end
end
function SunUI.trackSurface(root)
    if not root or not root.Parent then return end
    SunUI.trackColor(root)
    for _, object in ipairs(root:GetDescendants()) do SunUI.trackColor(object) end
end
function SunUI.applySurface(root)
    if not root or not root.Parent then return end
    local objects = root:GetDescendants(); objects[#objects + 1] = root
    for _, object in ipairs(objects) do
        local bg, text, edge = object:GetAttribute("SunburnBackgroundRole"), object:GetAttribute("SunburnTextRole"), object:GetAttribute("SunburnStrokeRole")
        if bg then object.BackgroundColor3 = SunUI.palette[bg] end
        if text then object.TextColor3 = SunUI.palette[text] end
        if edge then object.Color = SunUI.palette[edge] end
        local points = SunUI.gradientRoles[object]
        if points then
            local colors = {}
            for _, point in ipairs(points) do colors[#colors + 1] = ColorSequenceKeypoint.new(point.time, point.role and SunUI.palette[point.role] or point.color) end
            object.Color = ColorSequence.new(colors)
        end
    end
end

function SunUI.decode64(data)
    local alphabet, lookup, output = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", {}, {}
    for i = 1, #alphabet do lookup[string.byte(alphabet, i)] = i - 1 end
    data = data:gsub("%s", "")
    for i = 1, #data, 4 do
        local a, b = lookup[string.byte(data, i)], lookup[string.byte(data, i + 1)]
        local c, d = lookup[string.byte(data, i + 2)], lookup[string.byte(data, i + 3)]
        if a == nil or b == nil then break end
        local n = a * 262144 + b * 4096 + (c or 0) * 64 + (d or 0)
        output[#output + 1] = string.char(math.floor(n / 65536) % 256)
            .. (c ~= nil and string.char(math.floor(n / 256) % 256) or "")
            .. (d ~= nil and string.char(n % 256) or "")
        if i % 32768 == 1 and i > 1 then task.wait() end
    end
    return table.concat(output)
end
function SunUI.materialize(key)
    if SunUI.assetCache[key] then return SunUI.assetCache[key] end
    local id = SunUI.assetIds and SunUI.assetIds[key]
    if id then
        local asset = "rbxassetid://" .. tostring(id)
        SunUI.assetCache[key] = asset
        return asset
    end
    local remote = SunUI.remoteAssets and SunUI.remoteAssets[key]
    local embedded = SunUI.embedded and SunUI.embedded[key]
    local item = remote or embedded
    local loader = getcustomasset or getsynasset
    if not item or type(loader) ~= "function" or type(writefile) ~= "function" then
        SunUI.assetErrors[key] = "El audio necesita acceso a archivos locales."
        return nil
    end
    local function validRemote(data)
        if type(data) ~= "string" or #data < 1024 then return false end
        return data:sub(1, 3) == "ID3" or (string.byte(data, 1) == 255 and (string.byte(data, 2) or 0) >= 224)
    end
    local ok, asset = pcall(function()
        local cached = false
        if type(readfile) == "function" then
            local readOK, data = pcall(readfile, item.file)
            if readOK then cached = remote and validRemote(data) or (not remote and type(data) == "string" and #data == item.bytes) end
        end
        if not cached then
            if remote then
                if not downloaded or not validRemote(data) then
                    if type(requester) == "function" then
                        local responseOK, response = pcall(requester, {Url = remote.url, Method = "GET"})
                        if responseOK and type(response) == "table" then data = response.Body or response.body end
                    end
                end
                if not validRemote(data) then error("No se pudo descargar el audio de la intro.") end
                writefile(item.file, data)
            else
                writefile(item.file, SunUI.decode64(item.data))
            end
        end
        return loader(item.file)
    end)
    if ok and type(asset) == "string" and asset ~= "" then
        SunUI.assetCache[key], SunUI.assetErrors[key] = asset, nil
        return asset
    end
    SunUI.assetErrors[key] = tostring(asset)
    return nil
end

function SunUI.asset(index)
    local set = SunUI.backgroundSets[SunUI.themeMode]
    local key = set[math.clamp(math.floor(tonumber(index) or 1), 1, #set)]
    if tostring(key):match("^%d+$") then return "rbxassetid://" .. key end
    return SunUI.materialize(key) or ""
end
function SunUI.backgroundLabel()
    if backgroundMode == "None" then return "NONE" end
    local set = backgroundImages or SunUI.backgroundSets[SunUI.themeMode]
    return SunUI.backgroundNames[set[backgroundIndex or 1]] or "ANIME"
end
function SunUI.scene(parent, z, options)
    options = options or {}
    local scene = {snow = {}, bulbs = {}, useImage = options.useImage ~= false, ornaments = options.ornaments ~= false}
    local root = SunUI.new("Frame", parent, {Name = "SeasonalBackdrop", Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = SunUI.palette.base, BackgroundTransparency = scene.useImage and 0 or 1, ClipsDescendants = true, ZIndex = z})
    scene.root = root
    SunUI.round(root, options.corner or 20)
    scene.image = SunUI.new("ImageLabel", root, {Name = "SceneImage", Size = UDim2.fromScale(1, 1),
        Image = options.image or SunUI.asset(backgroundIndex or 1), ImageTransparency = options.compact and 0.28 or 0.08,
        BackgroundTransparency = 1, Visible = scene.useImage, ScaleType = Enum.ScaleType.Fit, ZIndex = z + 1})
    SunUI.round(scene.image, options.corner or 20)
    scene.shade = SunUI.new("Frame", root, {Name = "ReadingShade", Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = SunUI.palette.base, BackgroundTransparency = 0.48, Visible = scene.useImage, ZIndex = z + 2})
    SunUI.new("UIGradient", scene.shade, {Rotation = 90, Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.74), NumberSequenceKeypoint.new(0.45, 0.55), NumberSequenceKeypoint.new(1, 0.05)})})
    scene.garland = SunUI.new("Frame", root, {Name = "ChristmasLights", Size = UDim2.new(1, 0, 0, 26),
        BackgroundTransparency = 1, Visible = scene.ornaments and SunUI.themeMode == "Navidad", ZIndex = z + 3})
    local wire = SunUI.new("Frame", scene.garland, {Position = UDim2.fromOffset(0, 6), Size = UDim2.new(1, 0, 0, 1),
        BackgroundColor3 = SunUI.winterPalette.edge, BackgroundTransparency = 0.25, ZIndex = z + 3})
    for i = 1, (options.compact and 9 or 13) do
        local count = options.compact and 9 or 13
        local bulb = SunUI.new("Frame", scene.garland, {Position = UDim2.fromScale((i - 0.5) / count, 0.18),
            Size = UDim2.fromOffset(4, i % 2 == 0 and 7 or 9), BackgroundColor3 = ({SunUI.winterPalette.gold,
                SunUI.winterPalette.secondary, SunUI.winterPalette.coral})[(i - 1) % 3 + 1], ZIndex = z + 4})
        SunUI.round(bulb, 4); scene.bulbs[i] = bulb
    end
    for i = 1, (options.compact and 10 or 24) do
        local flake = SunUI.new("Frame", root, {Name = "Snowflake", AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale((i * 0.6180339) % 1, (i * 0.3721) % 1),
            Size = UDim2.fromOffset(i % 3 + 1, i % 3 + 1), BackgroundColor3 = Color3.fromRGB(255, 252, 244),
            BackgroundTransparency = 0.25 + (i % 4) * 0.12, Visible = SunUI.themeMode == "Navidad" and SunUI.snowEnabled,
            ZIndex = z + 5})
        SunUI.round(flake, "circle"); scene.snow[i] = flake
    end
    return scene
end
function SunUI.animateScene(scene, elapsed, strength)
    if not scene or not scene.root.Parent or not scene.root.Visible then return end
    local snowOn = SunUI.themeMode == "Navidad" and SunUI.snowEnabled and SunUI.effects
    for i, flake in ipairs(scene.snow) do
        flake.Visible = snowOn
        if snowOn then flake.Position = UDim2.fromScale(((i * 0.6180339) + math.sin(elapsed * 0.4 + i) * 0.025) % 1,
            ((i * 0.3721) + elapsed * (0.024 + (i % 4) * 0.01) * (strength or 1)) % 1) end
    end
    for i, bulb in ipairs(scene.bulbs) do bulb.BackgroundTransparency = 0.1 + (math.sin(elapsed * 1.6 + i) + 1) * 0.14 end
end
function SunUI.tintScene(scene, _color)
    if not scene or not scene.root.Parent then return end
    scene.root.BackgroundColor3 = SunUI.palette.base
    scene.shade.BackgroundColor3 = SunUI.palette.base
    scene.garland.Visible = scene.ornaments and SunUI.themeMode == "Navidad"
    scene.image.Image = SunUI.asset(backgroundIndex or 1)
    scene.image.Visible = scene.useImage and backgroundMode ~= "None"
    for _, flake in ipairs(scene.snow) do flake.Visible = SunUI.themeMode == "Navidad" and SunUI.snowEnabled and SunUI.effects end
end

SunUI.embedded = {




    ["song_bachateo"] = {file = "Sunburn_bachateo_preview_v1.ogg", bytes = 127236, data = [=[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ui7LtrCrrmvbpurKuivLdFm1Xd/2bbrquravyq6vu7Js667t6rJu277vmaYsm6op26aqyrIsu7Zty7IvjKbp2qar2rKpurLtuq6uy7Js26JpyrKpuq5tqqYsy7Js+7Is27bqyrrs2rLtu64s27JtC7vsCrOvurKtu7JtC6ur2rbs2z5bV3VVAADAgAMAQIAJZaDQkJUAQBQAAGAMY4xBaJRyzjkIjVLOOQchcw5CCKlkzkEIoaTMOQilpJQ5B6GUlEIIpaTUWgihlJRaKwAAoMABACDABk2JxQEKDVkJAKQCABgcR9NM03Vl2RgWyxJFVZVl2zaGxbJEUVVl2baFYxNFVZVl29Z1NFFUVVm2bd1XjlNVZdm2fV04MlVVlm1b130jVZZtW9eFoZIqy7Zt675RSbZtXTeG46gk27bu+75xLPGFobAslfCVXzgqgQAA8AQHAKACG1ZHOCkaCyw0ZCUAkAEAABiklFFKKaOUUkopxpRSjAkAABhwAAAIMKEMFBqyIgCIAgAAnHPOOeecc84555xzzjnnnHPOOecYY4wxxhhjjDHGGGOMMcYYY4wxxhhjjDHGGGOMMcYEAOxEOADsRFgIhYasBADCAQAAhBSCklIppZQSOeeklFJKKaWUyEEIpZRSSimlRNJJKaWUUkoppXFQSimllFJKKaGUUkoppZRSSgmllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoBACYPDgBQCTbOsJJ0VjgaXGjISgAgNwAAUIo5xiSUkEpIJYQQSuUYhM5JCSm1VkIKrYQKOmido5BSS62VlEpJmYQQQiihhFJaKSW1UjIIoYRQSgghpVJKCaFlUEIKJZSUUkkttFRKySCEUFoJqZXUWgollZRBKamEklIqrbWUSkqtg9JSKa211kpKIZWWUgelpJZSKaW1FkprrbVOUiktpNZSa62VVkopnaWUSkmttZZaaymlVkIprbTSWikltdZSay2V1FpLraXWUmutpdZKKSWlllprrbWWWioptZRCKaWVkkJqqaXWSiothNBSSaWVVlprKaWUSigllZRaKqm1llJopYXSSkklpZZKKiml1FIqoZQSUiqhldRSa6mllkoqLbXUUiuplJZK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]=]},
    ["song_beretta"] = {file = "Sunburn_beretta_preview_v1.ogg", bytes = 131102, data = [=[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ui7LtrCrrmvbpurKuivLdFm1Xd/2bbrquravyq6vu7Js667t6rJu277vmaYsm6op26aqyrIsu7Zty7IvjKbp2qar2rKpurLtuq6uy7Js26JpyrKpuq5tqqYsy7Js+7Is27bqyrrs2rLtu64s27JtC7vsCrOvurKtu7JtC6ur2rbs2z5bV3VVAADAgAMAQIAJZaDQkJUAQBQAAGAMY4xBaJRyzjkIjVLOOQchcw5CCKlkzkEIoaTMOQilpJQ5B6GUlEIIpaTUWgihlJRaKwAAoMABACDABk2JxQEKDVkJAKQCABgcR9NM03Vl2RgWyxJFVZVl2zaGxbJEUVVl2baFYxNFVZVl29Z1NFFUVVm2bd1XjlNVZdm2fV04MlVVlm1b130jVZZtW9eFoZIqy7Zt675RSbZtXTeG46gk27bu+75xLPGFobAslfCVXzgqgQAA8AQHAKACG1ZHOCkaCyw0ZCUAkAEAABiklFFKKaOUUkopxpRSjAkAABhwAAAIMKEMFBqyIgCIAgAAnHPOOeecc84555xzzjnnnHPOOecYY4wxxhhjjDHGGGOMMcYYY4wxxhhjjDHGGGOMMcYEAOxEOADsRFgIhYasBADCAQAAhBSCklIppZQSOeeklFJKKaWUyEEIpZRSSimlRNJJKaWUUkoppXFQSimllFJKKaGUUkoppZRSSgmllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoBACYPDgBQCTbOsJJ0VjgaXGjISgAgNwAAUIo5xiSUkEpIJYQQSuUYhM5JCSm1VkIKrYQKOmido5BSS62VlEpJmYQQQiihhFJaKSW1UjIIoYRQSgghpVJKCaFlUEIKJZSUUkkttFRKySCEUFoJqZXUWgollZRBKamEklIqrbWUSkqtg9JSKa211kpKIZWWUgelpJZSKaW1FkprrbVOUiktpNZSa62VVkopnaWUSkmttZZaaymlVkIprbTSWikltdZSay2V1FpLraXWUmutpdZKKSWlllprrbWWWioptZRCKaWVkkJqqaXWSiothNBSSaWVVlprKaWUSigllZRaKqm1llJopYXSSkklpZZKKiml1FIqoZQSUiqhldRSa6mllkoqLbXUUiuplJZKSqkUAAB04AAAEGBEpYXYacaVR+CIQoYJKAAAEAQAGIiQmUCgAAoMZADAAUKCFABQWGAoXeiCECJIF0EWD1w4ceOJG07o0AYAGIiQmQChGCIkZAPABEWFdACwuMAoXeiCECJIF0EWD1w4ceOJG07o0AIBAAAAAAACAB8AAAcGEBHRXIbGBkeHxwdIiAgAAAAAAAAAAAAAAIBPZ2dTAABMWAAAAAAAAJdxH5ECAAAAPUbGJSxwYnxaXltYanBmVWxwdnltV1xPX3RcYF5UamthX1pZWVVoZWlWXHVuWFdSbb63J6c9wnUEea8ToAJQspQqSz6/W3qurZ/neP7VjZQxN/NTKWv1PZvtVCPVMtnhwoKZOevAxMbNMBrFgPJPnS/23XpwazDu+/RyCZm6UaqhFn92A/Tee6prU9/vbiwxNeW+GCO95V+5hRLlOGMIKw2+sYe4NrTqYl2VVpazfnIECZsWS7pt6czT+q35bW+WnUt7K3di41xOceg+F/b2XhLmVih2xuLMGoAEoFu8lDaV59ljBZbXLAc1PuAEQgHt8Rr3JoVtqbKIt6gJNh42xr7mA669TWtWXETXY3H0lUqSpgowo4+VMitR2jNz9Pd+SegtjFzueWMzIopdIV91xl80Y2f8Jn/n+F6TUxAd4pPStiq0h1hS+Jgkd01mMYyoRHl5bVIl6vuNJgOpJA/xb/OTsQIkv1FKEsssPS26lF+VOGscdDkvORBi+NENGAyux/vaOjFBGuGsdBh0D1A9pqmpUqNc61lp1YQwmCeXTePJbrgWO06du3cX9V/Q2xWisPtMoKBqNo2GGV0GMPEBwW5OPgRF0nA/kou++6ZrOk4TOa2TWEQwZgKupWN0FkBWjXTA6wegGxwla67qWuPKHHv+apeDnYYu4Fyl9yXvFN+eWER7WPeWCzc3Y+EadOrSY1jOvKVskIfftxmFCYCLhj8hPmfSHhTo+JpjzDAcfqw8NEAtCqkDpnmttr1qPdoKvfO9PjkswbwhcPW7r1e3RJ41tUW18tSn1kRV3yseBvM0LTseIzJmzrXb2EuhJWA7e1AawOQb+FLgevvFdLoIWFaZeUkzkPiPWZgv6QGhjRplAp6Dc/RY5D0YelKnXxsgAfGDzdW+rtG169N093xJNq57rE1x9pwRhWorWMlaJ0xXcMKs+LkCDRS95SknAJDCN1XgOIurJjNqw1aQ4PRtfn0LgJ2sxdOA0AOadfvCr8waxSZGZw1HAih1zBee0+xvk81xa5Z0nzP6Z44niQHCzlRRJT/RkOVd7wQ1xrxZmQB6S/vLWFBAMUl9d85lKpETgyZVM97Mnn1dvGqc2SdpJzlzkoKbPSDESpFSzJfcP8N/gzoAdp+CUKMpl/AMQBGedQGe2kT1jlXxku20T2Xrun9Pt4k57z/ekm9lJXpP1QpiY99bTOHIsjmaO8zLRzx9n3g8lkOEGlOlEcT7IIuzTbsaxlBtWxWBaRYAymncH4TXnSr9T0o/YW0M0R/Kk6BDBs41El6dnqjhrXxXBFvID92gfI1U1VPyzlmW5W5iftOkM9N9YbgOWHOKoAtjVvl9cUunzdwTuoUo4hZwXL+XK2KNGjqn9bzTp2FJ9tUGa9U6QJudMKG/b9yQ5udWTOPEdbdhDWHz4CkFDU6blVL7m3zNXkCPsQ/9hrJSzTydmUrNr1+We6pu3RLfE2BAXYypMOw2t9VtujawJ7St8LZ/qXK5rgH4DcemgskZzwR4m0sNTje8+FL3awlk9JEOADQ+h1zocxGnzqxFXfmMThnRteDBVuoqnkksv+HI29R8S9KVlPV2b63Vq0+32zvtu+osoCtfWolnhwg51IuiDoHos2R4aUkBQZvUe65krqZLxLgGoOkt9mD5COwxxcPiW0VxoDq8V8ROzHdEXQIuh71sxh06IGh8xt62CUBpCaXMTLTX2S1rk31/ot2yaO0cukkmsxO9cDSmp27V1WZMEAXqMzzIKXDx1NTjEEpJe3vfvSYnQK5bDMo46PBj8fZvlzTfYPJXDMVFh5G+OxM3JEVaiuI2WsVUimVNuagANpmTwgzAAA/vZKqChz2+JZaZOM73v1n3tJz/Ofje4VrktquOb7ax9TReRyhcjrz3njoMxY7dpvdfj1Q5Vrq7VvruPyVpQ7vwMDftTxquDtHoK35FX5vcg6kEPQhMLt6399cdi+JNGyhG+khdKFM2UXrMDH6dB7avCYAEGvBc9dmRVI9JT2lJ09+nf5+nGpHd8qkq/hVjzvBZD5lrTxk5rboNhp+5HoHhK/Si/bt60ZHcrG3mtmQnsK26VLu6WUytfP5mS82KcnQpSz+zNzsaUY0Uy45ZajBjPlxY0kWXJh/q+JNlhyVfzCq58BlpfAG+p6mSbYthQpLXvSy/AEfJlJdZTnNtzf0W99lPU8tGV45k7G3eENvfku4iH1kSzKd6xdiS0NW1DZwxzY1t4tMIb8QavivmxMtLTX0h7TNmluvx7Ev2VlilPFGvz0K2aSvxyB0xrN+xvGBnMnQ6vpszNUqCCEb1+pEkyZC7ctNpt0Wl6fN+FUc3dBU+px66ShHTZKdS9OJE+ftEj62stzFgGgNqf1WGOaClsE5vqvI0fW5WOjuAAhY7uIWCXhgqnSW8ZQIewotb2G4AgOVZH5Ok4rCrPFl9t/XMmmd9XJHaZswUHsRrhOFkCHsPs4h5+2GIswK70dIgxrRGWZixr8AUay3mBPkMB5awXc2HdUdiujre7MItOCPLh+FNHNZ3ixOydwNYA+BVGV6JYSgEMFpTlrKtqt1n9r2OPIucUvsS8pQL1U55dyQ3QWLG2Pcj1Va6LLAx4BvI3AvXehRzEtCTN4I4/D066Nw7BdS/2SgAwpNb4HwApBFOurEgQOrASwlVYo8vb47nTHOkJnpK6wHsSgtab90S+jWVQJ29L7JP8JxVyUzgKgYrzljQUyv//v91EhGgp6as+/8vA7GaxYhjVAlggueSJ/ItHCn7iwG2qYs1ljuCIOb1ibBnxZkfhVPKm2vWSs+R/frs+taod+7u9KVoszbra6vccvW1OBvfKZ/ILZXBtwShxJzjR5bY11mhpMyuQyhBqVPSxgj7JFnpoJJ3qiQ08G/bVtbW9jdDbd0l0ofY/2YdxT63JGcaOr3SALK1I1dKuuCWSL3u4dAIoGSqXO2erkyTP8t/2f6zaVDPlbmfDM2j0nePx5drmzpNyOAjaH4JjSuxv7qSsKmNA2YxxltMmDZrlgBknzZrJgCt3I+x7LvTzunM26cBorEdV0a6NkkjP99ZITUsS4ShJFVTI5vqU/qWW/VR3xgZbj2xkH9K09RYuzulsHIwbJhymqI0T2HQXbaQGgxZEmsy9OH/86E1WyfAMecevkJTNMCGIsxpKWwsrrj7qhEApp8DVbaDknY6n7Mu4HUSjpJB1dq7SHm0v9ts+3K+rLJfFPQDFx9N76/J22zg4bfEMKS9OZi6B3onkfOy2+9VQw+A6mizpBYz0UFpdejOdht6qYcENqjODh7uHbWcAKJ3DRt3E9RRpZs7fb8eSVTUQEmVM2Jb5pbW53/4pTnfK0wKsT96F8uR12FJmJE5PGXr6in0MHbFhCVzBNM+HegpbQOU7LrlmPa9PjpdzqC4bQUAHYqfgSvZ7SCgH89Z+TQcT6oHWqVwLjVfRJ2q267fOknyVL0lX8/dPP7VhagrQ13XDKG9zNQ4hka1n0B9K/5vpJAAgPib2kO2bBPjC/+DmWprAyM9yhK/8odMKpMZENyVY1yjjmYIE65sIA56r0GCqwJg9M6ShvcCpage41nk1WbVp+qXpH+P0/vIYeadoBh/Yu0oeq7ETg3unmeVi0zdqbW8uAqXrwfMjQDUzKpW53XcQj22Sddt6otaBy4s5JhJJ7demTBbS0dBiQWb5nXwz9mB3tz0A2qtLApUIKATP3TwUugUnKGpAgECT67zW/xLc9sj2n8fH8t+pea698yy8rpKvcecHmg2hUT9XZ52ou46hrvvWadsDwA19X0zDNqO3ssxKvEU3y5iardxG+A00xLoAorf6XlWq7ISmRjG0wkP/WMBLTqNEzgAcUhyxXMcbXe9yvTxYP1vkayNkdK5KpvXyZz3zNt1+XSRrbP94hZNgOwQp7pkBqb9kLLwJxgCrc4kwfTlAtPvs28YxHT0yZNA2P5KAlatMoocmjKOnrMPZSw2XqPDCQ6AQJFcEcv/vrZrUidNIh1at545KwyYy1Lc250Vzn5WLm0YNknTU9z+vstQqC0wtN5PC4F8+1UA3om8hM2mRQKhMyFOgJLzAVavnNNcNNMsoZ+8h/4IL6B0OGEBAAqTK5Lziu8u1jcJ9f6MI+FbEkdwUxSbwzTVdZAW613zX7+HlMv0AcDXNurOlhjHLzGmAEwtLExPe7sJgFwnGJY/mPI5Tp9Em/hy6+pFGT0+Yf0Sft4ESgblKbr999Xv1mhq142vt6lonTTljVWiPsVSF3dqnXj0JPoC4L3P1A4ARretLj9Q1OsmcHSusDj39rN6TxIBgAa0D1THNABGd6aCd4B1Ou4ZKzkG2LU5kzr7vtZ97a/XtzJzbRVPyzOUh8zJO6kLHeRpNnfTj/12mDN29AWMhBs2zUgAtm2MBcNOYIaA11Aa5MkD2xsMJwCUjnAJLl+4YKoKTFUwYzijLzUjwV7bMzkVj2cXZzbPuZJvkfQ55mai92aHkZYMBr1rboYeOXIyfMzfS+LMdxZpdvsShvAAmE/+412AAdItxcYLFBnpC2LIVebddgH1K/g62/S7aLaVYYwViwEumYK7+Cz2YJ2D3hnatk0DKOU8C08jZc5f+96aZjlskV/TY7TTmyjKhti6o9tHXkRaB1TkN1WBVdze848GI6YRxjgmYgU+t/r8fXVwYmFxfP5/WctkUPD/yv9efzIlU0eTWZAaAEKngE2LoCgrQZXb91Aymr5aACjlVF54EZp7L9/ycMwqPpmGO9HTWSF3Go8lyHryc0I35ugKF22nkzLxm/auMTQBSJdvjjFn3u3SEXF0yNeVStkvvr+wTuHRAUjCI6Q2zo7UnYWSs893AUatOjrMvYIFOGNdJ7sHQMlUFd/537fIU+P77+dA2//aWXZPbG2jupcLvx7pPQ1gB27wdITUttUI8BQbF9O1VvcwyNmm4Cinov8o4ACtvVY3s4Bjo9IAVrFRmku6RLgkj14Xqe8E5lOL4pqsbSpf2n45z7xmirp3vmeu4yw62Lk8XG+tKJZFrpJyFHAogzH1uB62hWwU3UMgtAgNyGgOYZ8fiweflrOuAz83vIzSwZyOXgBKsRNkKs0VQAc8FPJ/IsNOX8dKSTRnu9xmUc+5G4Y5zX/CdSiIvqnVp3raNU876rHevTIAp9zHnubGu9T9ycbWVwTzK1ITHLlANYKplLYmZ/wS4tLOvp+4dfE0/w0TR1tNmbacfLEbJVDC/6gMWWFukDanAQBGrT1wtHRBg/mdoavqeKJhnhs/S6K1nLnR2lvYQFDez03c43gUT3OEm56cHYahxlb7mEZ1BTXrpsndVzG1p6ii5JeRJRoIGaEGzWoaCIv6+mk+uIAdElXFuqr0+FWFiEUzX5OuFpFMz7aN692oBzajW8xxDqCrM+t76BaNqIFduYpmybfrv8Xsd6tJGL5zrSJbK+WNjIjgOjl/iULsa90MeUpMo5Kv2XwgkAmMvQ/FNAwBL/pMo6jNYWkqEjA8C17qmHShSwA2j33neLsDnUbr4Tth3d+FhERJDamY+5F/1y2blLJU1+e2fZIKvG1qbVlU4T0FnRC7jAUOyt9PGz90d6aYpORMdHq7zY8K3fqWBNBGpg5J0RQMpc2PAgAuWxOq34pWIe2WT3wnaLJf4p7CUK5S7X52a5o5uzVf0tqO69zeU5cuZ6gDP5nEUc81G0UaAsrGk+pQceSA+R7SnYZjnKADyTdw5KHkWb0CADYALp8TMH8ATMXgYcUyMABKZ6UUXtB2zfza3z3uqZ/Ymv7ZOjGnK/D/nu53L3ZeF2TYPRynIvgy4i4A/OnkR8FNVj5Up+R/2Hw6AfyxP4SegpgvMX/KUsYp+VfhwEqwnyarfzAAlPkrM1o9NU5ZAE9nZ1MAAEywAAAAAAAAl3EfkQMAAAChIBQDLHtdWVxZXn6BYGBdXGJaV1Vub3V3XFVtcVViZFlWYHRjW1taV2ZzZV5paV1fMqdTcCwAgDO2NwPCXsePlcKZ53be9l+fv+3RO/AzaHTrGZSYC7tbOU/1kdvb3enyxUJurc6oSjnV/aTrzKpr5N6TGugue9hKens1rbuRWxU7X71017hK392WeawcavHdsyfUhpIvypkrMbp0NNzKI+EJm8SVH6QkVKlmRp811Zk4E92Sh76oCXSarB5TLof+l7JFqO3LqlTiXXSqzwqhR2XreaKXofaCxPdy2IaI3fhL7VN/RUBnKI+B4d5ldm/bG/TAbEsW3ZKJ7IjQTIZSOegAurDLiiYAPqErwky1wws9YnChn1H2GnSGBAxMyeUSePv1OnpL459q3TGJ71GqNKZmdNOfMMm61gMCXN2WmfU0bY4AgIRJDYktXqToUgMouuXPxZ69/EW/xbahAVJqip5GmVMkdq0xe5Gt4V3oSpaBLXBIwMCQJ2dUvP8Uqz6lo18aS8YcVCTRbHaq3kgstH3YtSvC4Eo3TPf21/sJgGoyI1dyERzu+hw0p5OpaqylE5OkcxkSzFjEOv10B0afUyRS/fTBYXSxvl+wQK21BCDkPrTQiSfv33IXj+YmZdhEXVF5+iVIUK93RRZtY3dgkSEHCtLzlBkADMYyWqIYvrWQyLwx+/fTIbZYbF9US+7TPiC4JlQ1Qps11nn1DpWe1XChTyxQVhgkgJHcZBzP2d67WZv13JarT/nkboqoXLa/EZmGBZE6bV0BV3CH1Iy+EwtZA3r9hEvCpNEobXJ1lwYdYrlk5Lum672+e0VVNnRBd4aNAE67E0yhFTQvTj3W37NAiVSntNQ5S+ptz2Ummvxfde/je0+j5nqHqQuGfM69aDwrcRwdWSueu8AWHtn67/n+B9RKJnC7hzvVUGo5PqwYMSVuEJhht8+emTtdbK1lkJ/qjW39WVmn9Ja0O42E/MiN85fK6RgnpdhfbFBM3f4KHVLDPIphBsoTwxkvjwUvxR43VmYlcTstdaZpmp8UvLRO6yaWrV5lvb/3eD0YpuFmzI59FKZCTlNn5/mbWDssitujZmf2FBjYzwsZHm5V6MUNVw+LdSlXFI1fwLaj9ia7emc2FnrKrPkd7teA27y/YacWgQHc6leSm2aDC9GCYcg+ADKZdc+rXzU0jDryGeuhDtYwz3mmyTxXt6y//MuWPpabQwEQGaRHxDB+39S9k5C5ZxcZgJjL9bGlCa0/B8RU0Bp1Sj8rgh68MNsmAdBL1eK3MTsnSrVPgHCLTCVQIQYHAErFVqqra5gV+1t6RlWaBwLxY6Y8qf/bH923yf+RFkW1ul1+QenIeHs2tTp2oOai9KVZRQwvi2QFGLNvP0FaS4y5bRI/bGlFvMvsokIAJI1Tp7Xu04c8Nnp6w9ExCuYlAErHhCsoBW2JEZ5ZXWcCDZRGJOXJU+/t6EXl2XFWZyCeCqpm/nE/JN8MKnuh3hTWy+QmxJrCJWBEbkHode0Tfw/O9u66tq8ARaM1Ya57z0WmR4tIbXsxzr7gXh8KABbFBVEqmp6Y1PEJ5BIklMpbnqmq7m3bW2uOeJ2Ewfa1OcFw8RX2C3TQC14TwnoXI7s0AmgY1cU2RbDrDoT6U8V9pn0KE8D0DX10OLZT0K8bkhvHK2F3sH/DoC8KJrsT5trSQIPww6pgVVChZG3Kk7DcWs3vf2/O/62ul9z5zr0t7HynC9x0BZbaxFNiDhstHsf1llCcRdQQEoYnpetsgrjlbBsMZj3rjUlrAB2vhkuqfc7PnnntTTfgltdQpAFOjxUz4c6XGRLRh7aADHYzecpVvnmi4vcs9UubNuj4d6G8cY2UNFhVvZvye1UwREuLG7Ej1ZWRUKCgzmWycfFuqKiQuYgsiTTNUIBj5L/o72ETdc51lsDTfRxGlZnRuXgHSR5HnQgT16JK/bbf/G7h+S//deqNuCns5SnY/bCq/czy5l44JZpzQ4lGd9php6hNIG5IpQa3QwjeNQqG29emS55A4YzRigkg/a42mW/q3gESY/6w0LWM2pacBlefBW2m6PP3Tv831hcKr2sx3WEq0fC+nxtD9IsjY+vmnNjfVw1I77qCjhx0i+sSrTX4xuhphLNE0veA2Cw8/baN6VwxPSB8SNEKFof9ggIQ6PDAYgBKFl5mFmtqlre/Pdn3T9He6p53nseX1dV1NaOL2gpal49ux2c7Xu6MNsTxZHQaOdyHVDxqvAJWKfxxPn0H3xj54++/ajHGMXXMG8z/1Q3asUzsX2MHWDEISm195dH6r1qUAQtamwUFw0EEPFZ5ZZV2bGsU+kx8T1/tsr/d+UsxK144F9GrutiT4mBFpTaeIR7Xt9CYBum+aXxJ3tmtBkXbLeeUOOni+mvrj7XT4svBZTbDIoLJoQhDtVOMB2y+lc6XNTq5FzMiAR0A4kKO7ZbmoQNOrVMwc7tisO7AD30WF3owBwEAxHjJTBzv6Zvrt0Tk/sY6qQikGgbjd0Md8zW1nvKCcGyzye1X18mYe07tLLTpO7OKbfWYlvSL+/2+C5l6yfhpezVCpDplDW4Nr9qaTF2Gok+jZdznu6mh/9RMVOL6xkNc1AFSrxXSSwJFoBMe+r0eFdzhAYEA85zSwhNHE1W/PaXtPbdlyx1vbmYPk5h2nq5/+vxuxk1MYRbzI20VN7HeVmAOwDlM4k02BVad02iCeFUzcLgo6i1/tm5BIRWvu5RCRjfhtcizaoqT0FpAFx6nu4pG3C0qX3RRAE6hWailmalebtnZj5W8bF/SgF1jmnja9szalNXmag2bpjG7I0OkwR7s4CZdgy14KrVJAbGkaep0+YGuA7mr4VvrdDUEgQUL3A5Y0QPsYZgixubDrMLzNJOAtckaRpVZiKWY0F7OoB5KjP6BA3uriq5u93r27EgxaS5sR7+M3nmOaTJ5lm7ZGiUXC+S1gKTTy9Wd7r3G2G8EgolLXSch7MYUjA3jMQcageJDfKDGvNUnADp7PWLay0RxdXjoHn11APG7LnVJTPzja375lWcVVXNE72dM5gxiO3XEGDBLKouXOE6F2Y0sRJPNEcLKF6pbUTu/metcjUzfms60PTWLPp5gf/bsrO1r41vqqCtIuvkbf2ir3Fu+UB63BtnooAFGqxFcPukwnWJkzhBtc22CPTirOVfOq6lzPadLmUfrVk46Xz9ylVpfxzPmb0eZ53mHDqjDfn6dug5guHbjXTMAYs9tmdRpwhK1bVawyBjdbMpZiO7S/v63eiK6d7MZUxteHMDcZuKX6nGWY2JhvM9YIFa71jtKugLgoc56VQKUxphy8e3d8p4HmltXnzsX+nuo53l7byajOx0gyxzaXChfUCxraMH932tio0FMCVrHKEipKR1eX7wsaqapB+DYi9vmAmhFdwBGtRV1zeIFATx6qVcHgJJDi+K8HffvfWTr2R9xFp1djHi/bK0d2WWeTFSnrnyuWliTxu4Fp/Ra0ruWu55SQmbm5KoATQ3xsfWDeSmRMUST9tYjIkcDwuCm6yeYDDJat5QmBEqxXLu6Vn1YDetaj/K0ZREwH5TexP/+m4na/5snDRkZGdroMGU9tLPt27vTdHZx6J1Mre3Hwx5oYL3gdvVSA5ypksNMhV2sB5CGN23m3LqSegx8sGIcEAB23Kh/bnGZe/dIDwBOh0ApQSDaYjBn9Av6UQFQKrcQSbf3zW8R31R0y13tr8HBY8/LT9y1wMSteWC9yFx/1T5YUnIbSLwogAAQS+/t2+kU2UBsYu8YpuHXXFXSLgMkvZBnpX4CAEZ/QAWD9cNmXsc9o1RqyhCSKcEsRJYsn/772pF8ZXlWMFNZKdLCVFKWVyyMydNVs5qW5hfj8OBGp/2HAziITM9xBEqUAsJpjUNiWuJhKQGoRoQzrXQATpUGVOtKjcj1Uz6jz6TTAijlVnGT43pKOvYma9cvnSYEqfio6Xpiw9QteE+ugyiUaDtUnipzAG4oxqgQWYDzr+RJYl6FEJzb0EkU2yzRLOEY+2evXwFwsKkcN0XGUcABsq+dAVFjApN6vG1bG1dFdXpSSknmnurct18392O/pq+LdWX0cR1Jd8fNt1fuzF1P4/MsCxuCHo+QYRwWgb+9rTWd5trOAWYX3KWKxbT/Otmt2+nfuFW2bl0NWqpYxoVS+vOPz1dX9lPuNMLC3k0lfHUwiAa6v2sEqkIFlm+94AC5x5SrbF2P82xSltrvam/Dabo8Hey0mbmTAmcV1vRiqrvnoaU01DT6s+h7wQJKZ4ectOc0ADa5qDD29Lc2TFB1AyxmXUZNTNarK4psTsHydFI2WnmeegC+vRuuOUABzvosMl6jQLVItwAE5VpblpZ7pMq0TyuLJU209c8blacyE5PXxFYmffT3+xiUd6+PctPvq0s1QFGBRlCKMidMzTtMfqULXd2LtVpAV3ATyDl10zoBurszGAnACuazfuM8WEN1lRaznmaSJWuWt3nv41Ko+JNq/eKDvP43XE95Z7I3Ybrm68K3Z5USWg6+009dfSDgp2uTxsbtLgllnnOwTg0iqsUD7vT9AH3HDPEVBbajM7cKwG2yrtelwFgDzFq5vKrL4ql/e82ZSurxnvU0jU2xBzc3O4awFc4EXYfEO1cZlOXfYhTM9EHZx3fnumXjO794JpZ3HYDBiMsrP+MqLRoAHi4BDW9J776DM3cXA2JPBz7rXqBBApSUy1nOOUfc57q9T7ypVv4jEmoXMads72QD4pPQ9c8IjczxTqfR+fbI78nEca2JIhO5yCKYjk6g2QxFNG8sWvW8xEmR53kAKLaPG+RpSau0hejrL2qhCFQPYRRzmucx1iO+iHyMGdZqqtPUnoeOzEKSK2ot6LTDw7GZ2wFkHvegtk52qbTbm31ZqO6UH7Xz3h7rVc6MxgoEUxIs/anubhxdClCcZKNvMuTxq4vKBKqjo3Rn1Uxgot9/3YoELwKUpMULpbGcM5feyo6f2GtdD+3OGz2+kXPH7e8vJz8txCXwLjRd5xR1zOOZAI5eNErCAOB7dDR5shpXXBOS+fhkQEZc3NGY97z9oYlAHfeD1TZfxoiQuV6wkraYF/QwSePqNACmm3PB/cuPAjyve+WLJMmDU5JKUddafbfKVOTvvmX9mVyL8rpps0/VATyli21X2zVNN2mnrHe6zbuDetFyxnYAi8HsdH/sPGHfck9EvCcC4Iw/T/8wfZWO2JE1E4BpQ22hFUBKCZ63C1LG4STA3D/irC8uJG8CcQJPi5U1p9xtrWP5SPRpKF70uudT88Yb4Vyoi8E6vTLozCiA8J/NA6lghhycG1euiNpUN+EHtgDo33YT+yqVivCR4Ue54EJKKr5pFgCKv406ASQYvrMsTPoBlM4slnRlT7/M1YdxzP/kzMrXvKR1/a5bk/ItrTt7vPyS68T9TF+mRfsM4N+fqqA5ZwWKSM/KIhPbP0pXYh2rx10bHmKsJLrYYUwuynoO/HL0b/0Twuebcl6c0ih6wRhsAABer8AAP0qIOwCxTF5ylt2zfm+dcVZ/e6fpzVWqxizRdgyGPJyccu7Y5JLs+ivnRZ75cQ+CTvfMPpdtXqGYqtwx/eDojuAX1ZkTi01WH1SbqTokRik47JwYCbzZDuYswzeqNRNms1yKSusAEg9/jiHsq1NzfsvS2n5rE8u8+1dQVak8Lmc6pr7qp4gxn0hbNf8YpqpeQOZ6dypIAF8f2Yu6ayT2gok95kPZvafoePhLJ0BEt848zZVZTe+g6HQ1hjVKl7lyWAcNpM7QKy1yRcw+eBoTY9r7rcsmfNvEi99LqXNcYm44/lKI7Wtgo+55KE+O70yAley/taBTX7R2dVKDANXcYbC6yiGAdg3wzEnSnGY2rt9Mtsgnmj1B0AAUAE9nZ1MAAEwIAQAAAAAAl3EfkQQAAADMPhROLGJkVVpye2ReXGtyeV9ZV1tbV2dvblthW1dUbW1gYVZVUHNuWlZeXllZamhpSok9MCUAKpyhUIIzQElKi6Z43vx073fXOmFqo+8V64B6JKZVI/DMO+1R94g+WqCXPJX5p0w/kyrY6bMZyzWYmD8Buvg7M1VV21SqxeIdvVMrrJVO2NE9vJHRrA+bOI+nGwMueytgMgBVA5xBuZfhII4DnSAAVMnTTKRuabM8tfnRbVrTz/fHVJo0XEFZ5B/tkS2jc8Bc1IPT3feRV+hJCMmE3IXqJmxFGtQfCr3cdEUcWZ3ZXgF3IHTdIq8Xv43jv4xBQSABMot943AxQ5VuyUNUvUUCm6mKJn3H+f32aPKrQl07NsQqdfGU79gIoYsgDaeuBBaYOzugflYK19t2SKA1NpmIxkZ6OQH3EwRIzOyxuKo382yzJgArJjaLU2WiqQGYTN9DH6+EqBJQsrl0XJz9EVc+b2P5GOoX1R2bQ089nDELDFKAh6giKsNQMdAQLOq651SHWOjDDfD/E4DAPtwQ+ahLe49Q9hllEoqnYRwSAQTAd4qpwEwMAQVLk8eqKhgwm0lrVtKsbz73LtauiW//37lzeLurvtMxTOa5Q7rflc/WHSX7CryiGtu5PixekidpWqbgUxq4/QZDBIPlk4ICOHfhEe58DonqzQmvq3GZSdz1VBzjVBzjlLgxzoUp618nUxYcE7qxHQBtEID5rVTtDwBK4/MYfcnq4v80tb6xRFR7r7JTIbtq6JtpbO/Vgzlss6mzD8ze3La/rCPcJpOKPvnNF5+7HQ++/zRIYXY0bJ4tyyUP5jzcI9XR0P2I/rVyA7+GZqRbhkWl1fb+oebt6MpUX9oVTxslh4JjoaqdA7qpa6SkNgjAfNZngUhqJJTGuCWz/hHyuKcv1vbXvDLBm1TjjapMOXeu2RpYtcOyJdA8vPmme52adtSuO9eUew1MAJmTrto91jwQVXtmEE+13XkldyZ7IQlTg3jhmYlrW084RQeyj3vgJSoEGMxzVpdAjQISSlMterImZbVsffRH05Y3I8HY+l/mrLBEbiDVFmIUPD7FLPSWI+SSnpUXTDfdqJu0EJ4+Bqrd66+Qf6uHmABlo7skwHP0UUWSkj42BQoJunsnZGwoSKMRZ/0s0LCGYedaZNOMuMun3vT0aaNsIHWTa/ulvTuVpvOZeoM1nx3k7mmapmGnaevjBAJt+x3QDM0Y8cGlcSXtvJlt+gitNXZw5KaX2QMK7AFc2i66l4ex7XA0aM7rL5IlQF+X5OZk++PQtNusrWetrO12HUOfi3nzcMz+KkxbTU8+jlWuOGj/qPQ+K12YM67285XxnQWcqVsB0/D9////n/rWxIK9MeWGFwPH/x+DVrdQkl+hKD5giJV/1H7yAJKzCkBhBJB5faAkCSRAaeGllJx7qia3nJmlX1TXxxfO1TFv1d7U803epbUkpbsL2qvRh40Zv08OxVjA/2Dcf/wdxGpwsee47//fQe3+/xUYp3AxgZ6MsYgJkcCRZvnSYQmQnkx9/lSc0yvX2P3//ZcBHa7BpfSAgECHJF6fRRLDE6X0pZRSarulZTPft2/tfAuPXlWovJM2STc93z1lcuKgGV5rheCX6uhCmqWsrKxO4GR0HgkDIb9MNzOIt2awGMWj8Qo2avbKHrQ2x+uw4J4gSulLaKJQWLVNPnFUUoW3YtpMN34O7knEMgKqtQb5EGyAjsXrS1AhsBQ/WRatrF3av/xttZGlqezXuNbmfCUWsmSuaj5cpenih2Fhqg9UJkRa8Nu4cvlDYcdl6KKZdprlectJJHV6em4iYZXwwlRa4WkK68QGBHtIAJadTHqC9tQJc9q6sgSOYykMAg+Uoqp1P792ar2Mdk1/VJKWbpp+CdpugdSSQ1lHd40YOx656xgVwqa3IQAMU4nFKSwJ5XpNgFDVfFv0RWpOSMCkdCBbXTIBjqMgPHpps4boSF/fQWJQtGlzc+Y322181Uj/VnpMzCOBG8uYJWw6CDfFpVT+GPddQruXxflduwMcevlxtDgZ617tQwNj1lTHn1XVnWECAP1+stMzJIgafo1CcpY8QlWUsz7rxgKA+NzkOlce8lrf7PeLthJanH7T8p2Vnllej5zwvkrWtBNa72hD35iAR7YujwFyk1Ic9GKVjbvSRzYpcN4S2Ks3R4VsAYDOuObBLOa3B2qLbqpQgLbJPjz0EwpAfHlyKVx9yrejujyr1LetLk6109r6SHOWlUVFRlzVyOarzS7bJLGwagMDcyHAJ12sxEWohVBsjiFlySIFCj2W678aPi4gAeA5SpFMGAFmj2HCxInqruvMiM7QH4MCghknciLe333k61LHvoiH74TITZ/j+1S/Jt5sqTusvDQvMd00GIBMu8pgZojY1rBfjGj6wOY9UIqNmZwBcS4oMGJ549IA0BJSmUDNozLR9OV04zM6faOXAKUlJM/EmT3rev9pzi6+0wnvSiazm9CSEvKF3ZahELxKntAQogpE7r9ZRxZKUeLg6GvWcTRcdbq8a9XtKqUdHUyHyuq/PGURK2H+6bNSUbC3GgfAK/oJWqXEixygUenoOWMllabM4thr+uRZsGb5cx8qmxmHRAfz8uGFFbfFvgvFyri3eQqUehqvGCxwi9QqmTYDH8ezrgpM2BHXh4rGpoyvC9QK3hXvnNsUQLcu656mvcpyxRvZK5ai0RblDZBgICcrgAYAQpOxchTMStIWyTvjpambALZSSknxvev67/as+rzOqayhF+Re2/NQufPV7nDpedBKY2G4A92e2cpxZ/a+OM24niU5284rXKmuT0PJajZQyetpFP1+b8aAangqhbThOO9JWlzGtSolpaRzLir1zgRWpbkwAYCJyeMlUQx1AJRMIld0e7Y3X2q/Rj+xfXWa5cEWpYInjGrogWKdVBxdR4e2uY3jl1wonj2clZnJ2BB6YELZYOxkMhmjKHPqYhYus5iCkmCGhi1vjggAdqsompklCTrz0FqsAShZq6rOeeJ3/fpIru378qU4ntvjhrlVsdCMEouetICp7tK4ZpJ1DMOC+KEwY5d9qwdVdqyAPpvGs41plm3JYVUMUerBlPrORXkVXRE0EjlpNqVWAL61gwAOIli/Z416CIj43GKm9azb8t/Uvlh/H/Js/qjUocqkuqUvf0e7ljSUZxdbXDdUmybD7Vm0gQuAZqqB2U9d9wPKIDkZovWikdQh5FuIsllECsJ5vF1AAwDCpxuiuQMN8s56BR4ksLWZpvvS6PejnSzm9rWjC7f8YnTIq83R3obeHHRv87tUPlgMyy3RBf2j4B9m3oKHROe1kP1hhB8PDp0Lc4KpXKIKToiQRIIAAQC6l52yxwCA1Otv0KAwguopVzb9Mo4Uz/1NvkarI59jt6qnCMiuTX8e7bi1uJFhZhhsXyg/MwhtFx1NAFUBXCchZLr6UsfHriigVzudoWqkV+Pt9Ou6kaOwdwJVqdEBr+8kWSCgZMwsyee3PnUov9r/+TQRHeZJVnearvNwnNpOu1KUwo/VsyTmTcXKgQT7Xd92vEsUTJ25qeazv5yKyz7jSq/ip4u/8hiX80Tuvzq1qk4JMRynkye2G8phlcp/x6EApqMNY8x2iKmK+0CfFUok2COfVA8ha7k9tUOmb7e+i/Sbu7T7j76dmrFfXk5Rr1bLLpEghriv3c/cwOsv++2VcgZeLIPQUj//tBPUJMWbZyr62cQf3Mu4YOr7CnGROlrnl00bbbkMpdhV+lFUALaho5VtdlZPY6qLOeszSSAQP7Um1lZr/TRXvt5/dfsx4iri3+5cKilN+SYsIhWnuzUvpDqgIyX5bdFmkLICfjODpPRlq1OytK7rs3e1Om1Y+DM660z2QP1WfSFpkHLFAbKPJXUbwIHV60tQIeEo2Zyn1q8WrkpbLG3ersUbpq+WaYchp8smAwaOy/1g2tPpWtqOnZZBpoH69vMpKnBQxrZ5V0sAWYERHif0eZf09eJ65WGPwljfbRY6WFd/j3hAgQmqb6n0MAAQ4bUFuiMhHCQhAKQ8GdTSHI1979Y08p+IJx9SYkneQuMB1zDb69zLyHRcZOi70xt+YA2fkbSmkb2Ez5aFGYf3SnkNCYejrtGw32SqBUWCBJ5rCXX71iGN8PobdAAN8XkwxRzPPH06v9S07kdzsChO0lXUsbrf7kxkqLD54rvGnRD7VTfEfK06wjRG9tGpOiGm6FM/XbHs2A0cnMZCGqPMvMIEKACWZbO3iqlgxYSzbkk3cQPxUxXTJnWb/ayJ6bfTHZIrMmmGg2+TaPWDSgu9TW2tFhRhz3jvasiqaAgbAP8twTRZZmZo7VQmsd3oabp1NADqAYpnC7UaItiZcLYipREApXWspi8p69p2M5OuXzNbUpfYeKmFxHgYh6aDJFIC4x8tGLzn7sGcy6gYqM5imJHR7FIdGYn1h2qKJpOCNY29aGYnxqubJWztZchkiPSVR+bIifnFrNDc53N//w6ITAn8lfHJ3glugU3rAAzwagRVAJR24bPO2u512+NI92lvXdNeCEtUqXPrkkjnY/MGHQaikSCGpvYjk/fe6/N1hhYQh5siux5j7P1HuC8vmudNRDFx8r8OhVUuqW8/bJn87w/Z2v2/v2tBl8IjaksdErdOqwCoD16RpnIBUEDeQ4u6ZGihJOeqvqbtxtE8W1xdiLN5Tf3lbGOdi4nBJ69wpLZEXbLm+ZqVddTDwpQdbiw4JVY2EtA4gcxYP1I+gYLxD137IJmzL10AKDrQ7dubDFqZpucAkCJ5D11J1jU8UZqqSqHNRLusZZlEo287tqy4RIt5WAU8i64NxUsRPHz9mZMQ9it9yRJaTmAJSri+aKw3OL3GTV3ZHTClqncr0bAOvAzDhqEBVpfQMzP5iImWfkQ81h+gL1AKfTBYJJ6sC9Wc+LdsJhlu6vKRkZrLdddXuvK9Kzf+Zbp6sknTwJoWO3TpCiawMsPa9cVAfcFiAa8DFGPxnoCYVyN5D2eCnHD93jDQAVKbiJuVcVyk6RmKBfRnKI3SGIXGFNb/hC9/SNmP9RTvoZx0nDYx34aMhdBg2z3CG59Yw1uPlD8FhGLnWAJi8ueeqsmoeE5pX8cJBQC7SUpadv06XhbKq7csCiQAF/tSn5Hp9iiHtATTYh76E96HJ2ezcBYTz3ya839wBq4XCwStmXvIqN7a3HKInrdkNC6MP7SxhFAAYpXfrzaYfo5nmkQBMGFaIQQScA9tFwqRxTWUX+9pRxQAOC6RWnoVp3CbRpkznmpN40BpFlmROPrjt+/H71ZtKyrPPCvTZwze+K3qnqQAbBt0TT5ObCQ0sTvsMDvgEbqIPmlmG/sJQ4HwwLhQ4KGNLNuPLGtfEj9UAEwHFmfaUx5pgCXVKY0ZZjwz/DLyjak+rBrt9z5t8rQRvjgulmL3xG3MJpZZPInvaRSPs5O2BeqqB53uOlspdRzPpV6MCrP3whnfbHrdPt08alkhmoSCVQDTfBCLZvOqfmITsyVZ1z1RbnJJAS6XUyWQ9kvFY0mHrj64MZ5pzv1fxW/Hvs7boi937ngR88krX1UbGzP7q0JmtTXGte02D1fhc9/Hn1SmrFAh9i/wrCwasf74y9/WZiuuQMHKBRoEYje8WmLcP4cCvzVkRn0hDuv+S3YAOpVbiRrxOSbQhR8KKKAs6AtFnZkWE9uW9d4tP9a6kNxqw+XT5S01Q/aGrELBFXpmog9g7nlZjQ2OIGOJ+CBQKKeWsU7KqedRtYrlVTUh8Va/BlOxq5juqBb9zioko3ypCNI4YNlepyIAT2dnUwAATGABAAAAAACXcR+RBQAAAGzNJ0wsWFt1cV1ZX15dW2BUUmZqeVxhXFxbWGxkWGdrcl1eVl5dWldaWFdgYWJcX1dChavYxBbCAXPDYw07S8QymEott/++tGv9+miP0SFLKX8vRGEa69oOU693f9UhH+nvTy0ItsqAWAp0Q3egd7NK3MlQJenm/M5JB8rmzStkBzrHHxw44hIFSoH9CFy3CvIenbKRuAQlM1MZJv+l99uv/ren/c65uHV7qM8dNzmf6twgMVALhdNB7mFXShZ2sdcS/uJTjud+y0Fwp3R6AHpfVVeXHmwrTlixRX+zydgvTBpoAE6ZPQ0ABQznoeRlawPs8UcppaDvu1+7tM12fE02vIPSuC5EnrSa7OOyf4FW9XJ8vg3/6gQ9lN3K6jufxPS7EfRu6eC6oLJcYIhRvHM6AunRrMpTX9o60ptEXBk3fqXR+vxRdtVxVaZulYmTcsf9jZKr8hcDAF6xhRFwisikQz/etZIqGW4fPG4pBWf911vdftm63FZu5nyO6LuKpyIZXFUZSYvuvMnYB5oYWm6HnXq9p8E0Bt72Gpw5UbIr3NMHWQ1AaoJeXz/7CqS+JV2yG0PGY7qjkB3pHIzOzkJ/UuaCijPXujIANrEHykQDnYX1haiEDa8gIYFdjaVE7ed3P+K3xHqNK5qpIJu+cib2qe3aW6Y8Fa4ZSgFmWmJ1HFsu2tIActEEsTZphxheN+mMhsJ2Pk61QUgGEN+bZbET/AZ2cBMAMqMT5IqAiRhbZ9AHBYl7IAWgmDwZRn/s/f3WlGwS7WNb8UuWifMnJ7XpWorxP6FvLExyDM1cU4DLeWlaAscUTAeTm2pBmsNgPXbOzUq7PebYIxQ5uNnYFXhOgxUXvdA+Wyf10CtzSx4sdm5yhTW+x5on1t4p92wOcXCtVG+8c7c3b4/ptL3Fuc0jWddgs17kNw3nfvcVDtDVV/NwwlYt4nShvQDo84LG4MbU8MZNJoDSVtRUdRRJAz6Jq1Zl0zIByzP0HU8J7JolJU3Xnt37W7N1/WPyb1+wrmZStlUPkXF1PUTWETutylJ3LTND9o7k3BBZIADrYonu2JH2yRScMTaKQNa/9Pov7SiMEbVyAxe+rQKA/gBClxcEzanqyjQJP/SjyyegMbOknNGY7ZhtWVJK9db9ebPRWZiznoad+UK/y/1u+6mnuRVqghw8FRl2kDiPArdN8ug+Gmdy6zqF+zIBDdrlBqQw5DAB0ESsuJVNCQBOmdsCFAEF6w7m4vUjEhAAHOblPGVMu17/+7fd+onp6j6prZSuyc5na60cqMl9zDGNJSX1HsAp6R9Fmb1coRQm6/PPnaNpzM4DruIaHM0wg5adc+HmBJTUag0ARpOrFJhGgOVyHr3cV1tSN5QWkiqTbf+rtlRNLN8h35Ocpq0rp5iek1ffJgN+mBm5bhw0fYdFzaxtB1o7PeeC2Q9XveqiLrYhU6SqonCmUhPv9daibcSXrhRR22AYIFwFQokVo0QDh67mUWuqBpz4qTwJT6Tlf29c2XE8kT1+M03C9H2BWHdRtqf+y1JUsahJV6NciurH6UxSQjeUcclfpGqClwwfTCKZVre4TjKaQZEoutB1KlV9rnqqdOs6hDOoh4OZmmqW5fl3v35pl5SW0X5LTdgpHzAUQ7j0qU9/A+SwGTB5R5GLJ1TzwVCUdAQIuYLjO4qArth74vuJ0llyNHaqkQngARaLGUQDtCVhOENTwooEqLOEUjjW/vl02b9t1jNrRWkbGs9bb+jcFGHpUy3ef7cW7hLqR8jxYvjH12rs9YHRnBp2NwbOtLJ7Fnc/FuHaczX5/Lj/toAr90SUz+eYbPlY4Sr+D+F8AzahE3CwyByQnXhYoIqEWeElS5r9mX5fj/z/rmstqa5fVJIXRNoMH7XCvqxI5H+eEAOIKaNXQkopLIL5dv4KZzI6xsyNXxSCyfG1NEwFKf2Qpb+yMYj3aIC4v+HJN7SVwzcRZbz4K1SnLx1WwX0MTgcaRB96wbp9hOolVmYlaZbUNPtzuy/5tEz58vcYGrU+OdyC48yYp5hP9bpuSu+yAe6VX8rCYKC6m+bn0sAXVTgm8WNLNIxj59Gd9DrOxagbkW2AmqbwcfIgqQ56ZKkL/hkXfreRxVV5uB7fDzd7aUfbX+BNWr8yqgA0B2fouwyjPyRE9SrlivU8w/x+qWptzQvLpOzp2KFy7o2pz+jn88Pz+XBL3lI9ZrR0zapwGQBWPZkkrvqAmnIMhTFdBJNLZ+DJSYshlHUqgk5Iomloqw5WpZ47drQjki37D32XWSgR2m1Q8JJiujZWqZXW1BUiq4YeqLp5eadaDgjNOjCduVdyUZzZczZDi41A3S3k0tPCyQObGnWAetjuTO68nZtzFyRczbnPYLYrShkWIii4bkIHUqUUO4DoKqElqyHAHih4URAgAGRc99CIdOQhkGbkX0fudhi5jY84K34EsEOPKyy+ohOgqk3mBOfzV09Bjn81jS0DwpHeP0DNX80YR/sMNS9C+5oxqCOIyYUJnRFSnYS6YAJdQgs89KUEZFnMbuBFcd5uy75k59JHk4Xd1PNNf3Y5ak9i2bRbzGC7nGSD7OkGvk4Hc/vhhLEEc6yj6mECmp1bSuP8GVz3cCfKS6sSmgNvONAZVAUUAl6bQjswDjycoetlWVmsEV8ecRNf3zy1yMJyZkRl1b/UDSAzbiuR1vjU93r32tcDozYt0sCIBJa6ZwGQGC54BUzDzBxldkIPv6PY9bl3ktfHJq1BCYCb1kUAiARal86bEAYseCiJpE8MlGbKU2TlrWOkZc1MmTYKUcfr653KW0wgdpW8E8KoPNVhsk1fNJYIBNYR6NBb9UXgaYbpoLyh6nkvmqS1GpNTPK/3xxMhIwIkggIaVpVUimoRYMGj0y8HXQpIKK2KleSJv3tVm6eUlqq+vw6Dum/rU5gnFA1PLZiEww2yR2A0vq6sBEtK1qJngxj7hr7PvviWdCvcJ84oQ6yWeuc75f+/nPn8PK5KTBSWN9wRQFnzKFu2lGwA3NcBRp2F1lkAwONdRd9YUj1DySC+Z+/ivp22rI3j8bHa+87q2MXOHVTVZgz13RbJyeSHkkiH8cekixbs1oF7ZJ/RPXk/1YHU/KuwYsWdd5vH00VqPX1xuQr4aSskCsZv3nd9WwAwAUaXvWguACzB4yV0qAFbmjwZbunqvmxZrnsTZzF7HVfNr4wZGvU4S3+mpfepxqfVzOJepe2UAN824QDLHwFKDaPJWDnp0QmbGVvlB4pHlHjTNwCY58voTAVWkTk6GkDocLGmX5KNA4BIFlRv5Smq7s+Zz5VS0y/92U5URL5FvVXx3XaIdyG3KvK6kx9Q3TpCg1WKj6f9pw78/tb74mByAzAV6yVpkgt9R9uDNuHtAq8dexNTUlL4hn2XWRaW0WkASpcToQMIYHAPXUquEugESs7zYlWi/o3/Uy/fKlTuzlPOtYtPx6W3L9Gy7aGCJpiG04YD4GTuwXZJRE5i5eU2IkXrhlFYiAidym4JbFVeoWdWZnFTEg03BIm+ILTFOOINF6mEBotDt7RIbx+6qaUB3aLDcvLOqD4BsRYlYzyWmRzSFvf9rX7/35rHvW42SvPo6cVctazuil5NTL1TDxUz7NzITF/jel1bFObqzYWVAlxXT0w1ohvyQB61/0jtfLzcV9a9jTVcL5W8OCNmT2HhCm9SrUjtDFpJbK5PqQDCuytGtu5kgqXl697AGSpxpOAlHd1yzHb0bcz6/PM1nIbadLkzrwfZBhL+/oHcQe/zygZr7cU/3a26MioWwcpNkorjcIknlALszu0n/UBJP+9czlkpXGkV8Xw7gAC2y0tiF6MA1ryScTopASVtM41n51a/TZulWZzNw7Djuwpz/TTrXEt8cftdpLgNKBFI9K6HRZserUkeXYhses31HyRUjVjplniSz5k22zEnGW192XlrB5T2tGnFqIYOvsurpV1SMOoivCL4BZilaqZ9Wa+1Wc5nydoJY0tMGfW8peMNSdqrSDT7as+uPQSoGm7tMyIkFB5YMJqKJfOmk5SzhNl4tHrb1KfUGo2L6WZTwjSq0QG6xZvgPRpNrR7j4CsZQZEAM015xpdMPaf+u7dVWWxEn3RWqdCT1cD9zv5oxsVKxbFNFUovflHizOjzWmDBEty0zDg4OjttHkg53UzpB55ukdTBULktja3yHhabEAgAwr1b4CwN1FoBzsqBYGBv5drG0u7bcx3NP5fWGcGdiTCUiU2z27iz49lTHj/qkcrpDoUMmLnrf/tUHB+2WQEBSBuBy1NXWEOh+dJTQcJwXsXjN8IZod3Oj7lhVR4AwpULd+f2IrV6YBqvYgQMexyTE6er9d8265K3vvyX3Hb4DKrqcSnRU1/ndxWRO9UJ7GdOJAdifZdbeLoJADzQYHlV5yXg0ggg0SdzoBZ/oVcA3Jv1V3KiUXoAspkLdtvwXapNo7+4s+4EHwKUBmoG4vWxZccR6djSk5lHcmzxLp18T8dQe8yG7kk7Sb/mJ29ho4LUXTY4dQvAZn6iX2UlBAAnFc3mfpoSAGd3xFG59hQAsp9nbiWuarLEK+6sA7IAoDRwOjl7muv40jzXUk2zXMvAXKMlP5Qcjw/Eurh8GIpl/sLq5UOcAA/n5gbULAEAJFtiqhokqxPA2h7tgw7MrqQSUWs1WP1+xUsApqdHZgwt6kjOfN6cdQP9DMBGQU053bFyeJZvli9syW/dl/kR8i/ko3YScTl9/x3zSoVX88yZpRowgLMWvx5KX1LOBgAtN4f6IsBmjIy6z45I8X9hr23EA6arF4gcB+JEznvVO6sJ+pHANyoFkzsXaSalNZa80uGuDexpzmz72Kyz5tILMRRrumavf//LXP+ri9UBwPXwHI1BRcsG+EWtXhxgSb+1rC9V9MfQKyboAJqvCyYlIFT46PhgnJUFLxmGPfCkoMVinWYpXbuP6RrXQ8PBD2yW/FOvHbszf8Rcx1RLOyM2Ou4VEzSc9n+aATpMwtFSGRhwvm0ku+vQcPcxS2MrzpoWswMzm0ZwGzakAb6xIwFJpg67Xqkv23bY2alO5anasnb5Xdl6Hctz5RWz28dUjLkjp3kupDyLYYoRGVPCU1Go8a+BQBesT6apLnQeANSPfwWeL7v7gHQ9KxPZ2n9nxNNmGHB6h1nRf4ZeBADCt1uYZGBxsqKK1FmVQOJQyrlFm9+V8l/82seVnW1WYUoRfZT6oOEfv+223nSY2CqRnFxS3vdimRJAMYkNRAJgAsDLEVmZizQmKCqQJTa7VzPN3NUrjWnT6JdmE5Y0TB2dAsKvG6K0SYsdNhV1Vs44UuihVFPuddRzd1ueXZu/lXijYjK17/5Njga8yXwl2WQgqbCzuc4vOgf6cJXedQ08qqmsfnLBCPSBAfybeGFCXym8GUP3fSpCxlupgFcAwq9bYJRZURoCF5h/bSSKuOqcIk3bLq1H6M+UtfvEfVJ3xlmoUJfzpoXvhWGdylJMvW+GVRwOb0YKAfbtyyubQJgvytXOcltNCh0ontIc7DTDiRq32MqK9YM20F5d8QDCo3usjYmLqovmC8ZZAVgNbJK2uDTZ17zX9v2uVKL1aT88ISyrxc3N3WhymMlp9mSr5OvVdDWRKBhi+boZRhKhxyDiAQGAZjYUux3w5iFk5d1rsEdTdABPZ2dTAABMuAEAAAAAAJdxH5EGAAAAItIRKSxYWGpvX1tbWVdZVGtqcHRcVklqfXdYXFhbVllcb2xcfHJfY2NeY1xSXFJWbMJ/e+5sabJo09wn+rwGD4LEPJeO6yTbfmvT8n9mW/pSl3KAlCJd1u6PWm/3abDd3a+SRMVIPUjn3ljKFaADMFClLRQKe1AALH7xeg+zfZY0ANYdpQDY9Q6+d4fAewgdA5FJ9XtFI+CJ+Jpcuutr1yyWuFpX028xyO0B010tqz4mhN4cIf1t9mvyAWETg5JBTr6N9kVjcIYnzFmlt/fNSjEBYB36BcOsywmAs8cGj0cyxpsn4j1EcMPMmvhfOwEHSjm1FJ7HrOmtfVnb5sgjUo+r+4T83vM8xJsJ0+BmPXk0G1Hr5ZUTtsskQUTi3ATnlMzGPCfTcR9fmv/yGAdggL9/9ZsxznE+dZVQ8P37cZk/n79/f4w73yrPFLahG65x9e4FtCj/UsAnDEryUJcs9W+6aZfU/tOxvlnkDh09zUPMhS3u4X3XiovUbL1VRZG6Lk55+7hpAaxUfgbjyzY5WgME6j4+Xw6ca61OFfG0ntloHYPkdVtOyfVgs+DUKBgoVyTkAm4GyOrZD7aVpfTgRo+AswIQeDDPk8e457Pcq7RPm2/NXslVMH/wbc/6STIfIzrpCaqftmzW6YSke0cuGU7KMFJhfU12xIBk4yc6jZHEJm9MeEIv3w339jYuD35C3GFOXoYqD9ABrolD4RYT9WwVfq3jp4L4nRaVpab6p790/zG/7Ki0Q059gNNkRupUtlRPPe//w72xYjhYgTFs+nMbkBq/LHQj+Hj0gLO06+gA9CuM316Bbi5Aci1/kfZ1kw4KAKaXqdXEXBQ2H5m8IkhCgpLNuWZqnZe03Pb7ca4pOrooirgYm+mdO8Gj03/M7IXQsGjxCqdDk/HVLhmhU0mVoupoFK4K34p+eVPlNvXyTZFpIlFASdvHlXKGDgCik4lUEDMa1vzHyB3Ym3POtKf8rbVb27yt997I04U6tX5PHzN2XLruUkV+DsxHgsRiyI/DpA/dxy5sA0DqK1FhUpoKhJJXE0ilG/CfAMq3YFVI0O+LDWuBAp6XxDgZLlSYTV8BIS7x2AvhLH3a7G3z737OXmbppef/mlXn7nhSiUKRHdgLyZ8CAF5Y5BiXNiwNwyOUueHGpujzNREkzDu/suRhk1rpEhUAEFqsLMDjCo6VDGvpqtaIL+BfYwhysDfP1GnmaZa0xpL9e79fhD67pMw/NTdDM27wPdmgv7AfCYDKupIO5tovK+MDdqXIjtHk7l1wWaGrlcvI3hyUxu7wUACs6UImHtQDkomOyhQ9sd9qyfOSJWyJ2mBK9yzSsl7r+vwnCw6aLtAFxj9n0HNo3NWbtn3SK4r/TsKSNuyBw1rtfrOKoK+TxLN5Irji7CVafMNVDQP4uUuyxTALfpMCyyJiKuvbrQtf0icJB6U8xim1OMR3pXVu3XWta9N5JbuOpzlPhUJo6FhOUQsPy+/KJTlwDZ4JTOL4czKW9GDH5JYBWpWAFQ2OyUQmZKBtQlW3+rkekbNQwPHrfJ3X7ZugxBSf8v37BDJusZ6AYTawlTxksGIzFSNWeMmc4JnX8jvWbl+ox/RN1WQoyR6nOOu1JmtuhnzfYQG/2OnvJNz8dLj23s8J1UGA71oM7Zf66HXXjbYZGImxUH1VJBAKtVixMV5q4KXAmw0UzQFhvwYdayYAuqupAcOFjq6Vt3cppWTqX436r+rCnm6Lha/rypg3pvHSNOc0VjyOqux59Zj1+a23eMIMv6vCXGqfujNqptvAE8KzOsx7rsv3mC9lSTPo+7H9L9F4fu6UGeyhcRoHpnOXGOwDjZFCulSvV+retZsjAMKjg5Jjg2idxmflkUgN7BsvmRl9f91u59dt1Zdy+FobOfIJalVx3dQRxxE757TzLzHNQ/UkpymnFPsWciqoe0puwsUht3ofwbiAJvN4M9mLsEjYLf6SRfGXTaai4SvsWSqMtXMVQQrpgCa764LU2ydVp94BuqUbpTVI6EA7fz1CegKbhlKce32pnedq/svP6XjYGNMiquxc7bTdeqhMGT37G3okujCbxFFXwLaCmx0TjUBVdrOAsxlz4BLjMknMJ8hAEcSDlFGE6QwwfAV/TADCi1vMWiZcxWqk9nulnYlMMJSnft/K8977W3Y1bTRXWwidXhT1UIo6P5uLp/smn63ohBCGBhRVu/Y8xSSCaZpcug6B7J6BKLPaFBpQHQOH4sMYx3+ABMJ1i3KX4gK2dCX/CkIN2FqVlery2ZZMuponmVvUU/II6sBZpM95HDh5oaZ5RMKcFX/viQQwHMY0B3PyG1aE2aeqPBqBpqHBBADClwt4r+FlKPs5ratVMMKZpOdLoed5Pts/jn8zdf0qU09iYe8sdSnye+Na7Ws/uH4PwCbYU/+LDaZi/hYA5b+/dOz79/9GS8jwDQuBthinJMSgrULGpMDlxygYvIXNpL51fn/RwS0NAEQ5ursJdrOBAolf64YqwR6Xl1lJWarln+rYZ8misrn+fHmQ0Xal3L4929qx2W3ezvdenirPXeIpbOq9/cy66dMNViXMgAfEKmztLryh27CRsbRSLC7esBCP/FsXSzWnk6aL65KLYMGNq78YYFn5t8GuV/gb3Cp3/2w2UermPh2uwUvUAAB4JRpJpxwEpfS8lJKpTb+27yZ9tzyZ3Hz5bqGYvWNtymn6DH0x3+wVub/9Z1oipTaq67cpnDxUtZxcIfRIoTiWOvwI2FFcLEph2wS1C6m63aw32cFyYiPHr8TLyNs+iRLuzILzhjq7YIMLdiLYzdU1ALadOzCISgiw3Vv3PwR0YJRywlV56qPtW2498VRMhox1Gqbjz2INCF+GW24fpta3CrBCWFzNlLy5aV6G1c2EYUDP+YysN/2/3JHQo20TQa8Ui/0TWbwG6iSym0fqBB466A28gnuidED8wLnJ3y5r1isz6Z8RzegMdnYtVjo/x8QamUtNE+0BisvbjXlinj2nQacrAzA9k8lrdtMo4OqafmE3jTb8pGmLHbi4BccsBQCP7LfTCKabewsMOmBJfUJ/ZU1iZaGKLzc18nnXLI33CKlpa6tOXoxV2ZXvzH6J8ATl9qfe/fEB7AGNZyGhUvg/4HiGKyNLoHm9rsxyNVOvAKTZM3GDI5gAaJPWZwGunWtucJJYQQ/Ar+VYv4Z9PshTn3u7n2vyPsO6NtV75zDFPGN2lqUpYkVPmd2mL8nHNOC8tmQTQFEVwcRMoO02pw6AG9x3OLJbrRU1SXPw6bpWxp+AOvDNNloBpqPGeOzNXl4qxGWavtKAkgweYqm17HvXX7PSZl/pc7yfr6k2q4U2Unbg3m/jBLfEB/0HYAzAysbE+TdWAYq8IU1iXXFfH5YASoHFNmsSV22sQzFt4ACanUS4S/p/f8HMv7JEL1GgTnlRa33NhNux8uA4cTM2dnpxmzIsz8R7pBc6syXAE5YOAJclwN3QqkyWzXjIg2FNe+Rc4FbPtsZ/Zb2elt0D8KObNqn7OgkKAJKjIRgb+3VKZZ2T9woOS5oglrwkMWZrN4u10aenwjT1RmhT5+uxSHhP3iXY9dyfiHr0wzbM3cubOL2XEtjRJDBJN2Bjs6iQ4KkoBpLuXd690IXu4aoY01Czo00egncD8pFEx6aZ8y4IVCSULDV94WlZ9335k774LxbzdQFoaJd98Mcp3KRsZ1BQ6tnHisUwmITUaAUFjn2pjiT/zpDqZge6G//C3+lWdAO9a26SbWE+j5FpCEwJmf5Rp0cvpNYFWa32h6GdIJmCOxsBcnWor5Bi6KB85xXB4sInflNaF/0qXSp793ubr/dvs0quIOnrLp1HL6MBLTYHHcP6FTNTayjit4HJ5KyK4CLmzXFR0KgbFYaanhqb1rckSLv6SbvomkHxB9mYb0uTb1WFrQGBDhOarjk5SCsKXoG+YqRLRlg2vKHgiZTiZ5Hr/JPb5bZM/+mzZSdZP00pq7rnrFpNTpYDQBBa1oxTjEK4jovkHAWMZN/U2XkmJGpwtnNCD5cHDz8ZZ0PM7AzWQ2n61Ca/jsJsIgCqqwmhHaDB8D1UAVS4rQHAMgwASimzUjTNmfpn7+LL//P9u/zJqkmapkkVZckjBHVGQxt3sutpfO7tnXuztBPTRC6suv4rqXof7k03AlB/VSJghT/Ljc4iEK3L31Zu6vWAcWGPjT/4BNf9x2aw/7LlExsk32n9O3zHDX4cvqkjYg2gQSd+ddnmpEzYWdgByBgpPHOy1B5Zn+mW52jSNnnKI79rpf6x3IoZ9ZA3sZ12916vl1Te8x2SUTK9Cz26kF2O8WFP/rI7fo6+yTPwVjoPY2aKUPpuD+LCg/NO7Txn1W/O1i6IOOftVpltN6XywqkzUgpAgS79ysLIQeeckgTQcNP0zJdlj2+y7hdXpG+5umRfq2LK6l5puaNdj0mv1Qv6Ocqp88EA7tyc/rWIgtmI1gvm80TmBAZDE4w6zG2gqaocHQ01Jkgn0pdDCx2+pyPTCkClTLd45YxAQufTvQKwmqfJrsObmr3avtnSdUxXs7T/aaMmJqWvlOwp283hbqXoIetuMWSaD0QVTug6KsnOkzkLgExCpCB4XXMXmJwLBrT0Tfm8egi6TmCDE85yXALCpbOyAQTQyZxfA4Tbz8imCgAxLdpKfdf+U9O2c9j6595nt/WLkjLWr042LXX+YMF3tZpa2qSN7npcZa1IdLmfzdidCTxTS9dLnxsd5YThlx5tqLkc0sSTAyiAOS2RiTipoAG+o2tkM1shgLyzgpMcL606lyfh75E1R2nSPbOnSiY5eDspJuhrhzq/f1TYmDTBMnqHQ+0ORZPPOk72rBuwSrDFYqMUzaJpMQWoR2Lhn+J89GpP21A5AGTBkWQDMf0BwqkDdjpAAX4NIFnDXsvj69M48+jnydb+F2N4SkNPk+v4kPV8+C7eV6rahJt2Z3NW36P3rJhL86m4F+t6KAUePEgUCAsgDAIYujBHOlF4cfZr8vbsLlwEFIAVMqDtj04helwBwq1jsIfSI9Cx+LU4UNeJkm1yfa6Ub5f/sS/d/9els9ogxUaZ1qbD6XLSrpJiBCYCbczoRqe7M7ZIFbsJJNJMV7QABkMwf/g1fb3ExkAqtZBanZoOLk0HXoBxbQDCfTNNFFcm6EleaY/T4tiWFn1+a7eX5ibNkkovWdgYnhLZtSSfkg7cqpOInhaJDGDQhpmHb/T3G+EjA76YemS2fQKxxIXPKpjODQCI1S9kAigTtncddUoz22wnxb+ywNiTyeYxrbXmXs3vqeWNDEWiuFH/DLY1XleuqElL8r0ySCzDkN5y8KNmNolTW/A+pdToUZpkUSI+m1y4OvvZoF6fhuo6YNHkO6HblCDKozyye4P0DsVrdut6gLMCIQQkQznXWLb9mva/T8QbaWpxQXaZYRzTZdRVLnH1KpUSt+zsYNZPaFxjdMTWF+gHUIRXGjNr0ljiV1gQFOgfgM9ZgAcPqnmDNMRcstvC8HfyYEu2Vq6alP3OrP+W9UmZ2YKOedO1AguDLETSiZdhJuzTioE2zH30Mt5E57A+twiM/6RrKrrb3yjR5hebfEKmoaoAA9umDlC4NgGmkaU0lgEDk3dWZLAA1QACAKXMivxaXE8X1Wz323WdsbE+sSI1FePLUE7Af92zrZBsjrWu5v7id0DJ/im3CTfEKT0txt6GKqNhr6JoPVUP7BmYyKqE8MHX8K+TuKkpa69/gEmExkoAhH8dVwpPZ2dTAABMEAIAAAAAAJdxH5EHAAAA7fEZvyxoYF5ZVV5nZ3BcWnJxYFtcdmddY19VYnN9XGBYV2ZzdF9aYnh6XVlfYF1eYZ6niTS4WAjMjc+vObSBVvUOzbUmPceZom32Svc8hs/jni0vDfDirD/HW8+Y6+0xrqeEtdZ+VS71WWerd0vmz86UdfpwmINaxMzs1TvU5vRE0dxizQwWkWrNkT3s58iC6QvQdaXOqFYAhqkMg64B6Lj/UoAH7owBQDHlLk+TPV1quTcV2dWSunbRBtMYuTfVMTmbi3PXmeGjApyydZDwg2OWbG9TX6pgghTqW1CK0YjHaNnBA1qxSJmX9F9ktrqaVHgiAOaU16gBfqcMAECDLuaVRUABmhNWFgIYFMmLZy1Xc6VQU+s4WZb7LV/sKtebO7YcOC5u+Hx4QOEpN6p37CP06L2mFQs91E6JzX30ZhWnB0CjAVnqRkQPeLmyUKdEx1GqYhJQAH6pAnMACnQwv2SBlYP6xMpnIIFAknM2PzNvLOsjpWZ9xLvk/droRqpX0x/wlGv6nBp/sc8q2Rxm1LNu/npIPVNUxaW+IkGgAUDhTkzRofDhtLQUy7lukDYBapME4FUxDXrGeTWdwGpAaSBNiserNGnN2rdvZntjqp+HKnLAFjbWpwspd2pnv/W4RNen0t7IgHpHLDwCGFvw44UHgCsJpm3bVVkuAoBl3gRmeKAjAEp/CMSmabp1g8QZutogOShdNld869lEe67N7Vpa9k9Xz/aBKbiLXszSVAnvtOxkW23/qWrkW95FepHAksZQna1GL53FrdUoPzF/bgZQcj5MWXEsvTkZHgDsfAFwqjU+YdgzIjCrTO6MXgnk2LGvOlbkzHF03e9TH6aZW5zwZ5iEeJtbSmTHHKvDUzFlzBOmfalOIac5LAo6JChKimOQ8GVN6wJLJXhoPwuyH7RZ1iCIeUv2soRngITZLg/ATHvUAwBJ1IoALpeZm/Owq0HcB99nvCB5YnYKsnhJsx5p/R1Z/9v/+S/iy/LUPqJ1K2u/vjdsHoec7c5zNteZfnH/BGwNXYJDnbnKxZdxm8FmsHnRIKDbOyerG+O+6PjzDxiAMcfKFo7y1iAE840vAVab1LrIoWG8TUc89LtG0zQp7fRWFQvLsf1K/a+8qWdSF8w+oyMKrnbIyuL5g15LQZ2bMutu+5vzbabgE+MzSb980j9iJFgAwFVi/Dr60sWkUoAirtuUQx/1ZEP972gEfZMiS5kPvA/Q1AoFvJA4lgEyh7nvtcwaCjScoYjVJChZNJW2trnWbu37LuWtKATncHBrcxWDv0ux8S7xKeaVzCsNPeE61VagXoRHhoI9paYMWvF62ITxfS72kC+EXnzZrAQ4xU7DevhrDkDRAEaJRQbuqmasW+CMt6TIY1tqppDfb+3UNvt9/6VZNmi2whNLYsjCF6TNjnl9r5kl4xV0k5K1wiJ427ZGWFCjTJ3olvWcGi0fsDiNnhMwRk3OvopF1qa9CB7vAFatHsQmZjTTsiMe71ofCD+SJwDgM05fSuKofq/snoJIJq+QhglqKnOHzbrzTyEzjms8TWyzDarus4s+JwfOeBWJGBXPLvUmS6Tq3PEXNeFTAHsov0n/Hvx80cnU/fOVw/m0NQHHX3b4GmPtX1k4n8aKC06x/URnqHSRjnmsX+03Uw6cgQNk8/ilJOpInWfJ+mPm0E6k9UhMMEclj8LMTlUo8PgaRGQT7MIKxaAlvyIMaNYj8yAYM+lVP0OiCM2Aj4IdMSRuXmsNgcUi81oI1QePmpK1yGKRwOMU8/6Fk7XY1EkPWqlVUNkuKnJZw7vQlz40UEgISAAo2ZyrOL4jt5x9libWRd2vG44Ujkhdl5CvQ0Dj0hMGZCPWdbr0yL5Fk9k+mUDXjOeJwlw2Mwl06w2w+1rXA1Rb1yh1PWAuJqu/A0IAMpsrwiXdLBXLxRm6l2NSYmtDSfE0aeun7fouZmH0+RvVa8gsjm0p5vjZgKvRcCyYoE0TOnVvEZhsXLig0doHMLvreeBiRzUTcU+V8HjJEqSF8xwtIo6rMq0+AV6TVIoLwMobVEOA+LUWBQkAKC/icRiMytRyVOYiGcX1hMtF+685FcWB7t6A4Pnxp2ObYZWYl7rn7gShQiGxAooSaxq6642E8lHJaSRXJWkm4aF0gJYICqA3mcMJToke9A3AS+BCv+4eIvMJAAfiVI/VRY6juedZn9X9Vk1qklpb1llV6pG2E6aKpPmpc6jH5aZUTl3XMa9lnoU6luw3ZgzKQMBM7ttPHfXoX6enbtdF6gMxr6u1HLcaLGFe53SXnwDXS5jCNbrBGWUzCwANlyrWJWKp2NJgsrQZipyhU6bkAiiNTxdmhKPOf5ZSd7Vt1mapxcT1KZvGdnnOP//E3M6xJf/eikegu9A1Mo1sc+pGT+PtYdYNlBhdJmyNM96Sm7stFy//beY6jtpc8295vUGDosEEILT8jRFaq1I6wAXh4LF+3SbdAlRPLYqn/2dr3P9bzT3FWN3iWp6u502X683Lk96hOERdjlY8+EZPqH1J5+MyQycwppjtIOCgWxitg6drmaQhE9va/x2dUQWgCeDMUmIKhg9So147WnGNypOwPkMZrlL5GphPHVyk7d2OfalrbyemD97gvyJ7spg5h6zHD2Kaeuj2x4U2K1SpA7v9W3Wa6bOATk1FyarhpoEtfdOBlr1tfOaSm+KkGoyXAGeSdwEmir74UDhSmR6bSnNRzT1Nes4+eusSVQugtCbJlVmX95/fn2jyWg2zVqiLHmemHG7xIycdjXmE6Quif5AEQPNc0cIxQIVKgRF3KSRqijkwI2yEs6hFPMsThysAeumsNQKo2bbpAUqR0YmedMcmnNHTigrHtoK1MuuyNfd8S3uaxE800+Rl8VAoOQtvaolu3fZ0PwHlwIAFyN5+8yBZuk8RsSSn6TGpQ2e60FJR8VvnNcEDgEMLkyvYowY+l5VQx3BhWzfJPHp5chzT4IWOPpnt97vOJpvuSplNTCfed4bjzW5fUtnGQ8k7kbA2QQBoH7t9niZYS9CgGmMik79oJ8h4pf8mXCb3AD5KGYa33Aoun/rng/j7YT+mseFLAFq3NRJZILKInqHMJrqXA9XpS0n6gvd/61P3axK4m2SlGse9VRzzePd0m+Y57PjonQoWt2fp8D/5/I77D3hlnj3EuQpy3Cg+U8LUlMA3Wv+ayePnn08zTgkZpgI3hD8Y40rWP4TGSNQezz58/2PcVx4tCAJWwX0AtysKRB86Sd0bBKX0dSklpbp/v9u6PU+TzbTR3qNzEqGHiJ7etmmOT+9QK/ZX0feIi1T6ultCmo0go4mySVW5BD3SBd2nqy8Z8OxA1HXx6MY50ULxtQe7SqKSXlv72knObrOaC7Ofz8zFi8Mu+rJbFZme/hFcfKVVAEarh5C+Np90rmadeegzhxLg8YvKZTzfcr6/imN1D6FCaszDNK68e22edDxxZZ01lNTMyC1EtX4Ac/JBbmMQmw6h6zbQTZh9NDUNnVIfkSQxIUMWphVs01FI1iYARpFTKmJONG/UwbnQluRYmQIBAwB9fHkq1R7NtzTPlUfb/Gnb1CekNEvcpVUZ3cU75UPwLNZlvdOr+Qzg6eFvFlCY2dG/bLgGEpeC0XRjci/V01vfBjnr6TOE9SyKAgANIodTqmNEA9s9Uh+aRqwWEAuk5ZLObZ38+fIvjtTmTpMWx8+Zhb2Z5HdL/VfkQvtgTjDTtO0+iglnIOyxseFveEZAZ4OCU0Pn2MD0h5yhSaykb50mKJNoABp5fQRcAJhwhjKhckBpKjeR9+e5tG2YSMV0blnjJqLdIpsELmPQCiz2+9In2+VeLkHMmGzM2/VkbSoHHr41HT0O9Pa+k8B4hbfZ3mNRgmYXo2AOrV7mASKffUfWoIKxzJN59J2hZjhKSyikJLqjPX6f5Kd6USlRznU7vnNXJ1Dh+0F7/yLZvAAOy3+KAy49mIqpK33xIyCQWdzP+IM/ZpyKG382JQDf1KzsCTCRG7RizX8MAh03qcTxn6YVDzKrkZpHtwg8xme8H0VUFaA0vk1pSOboqo3mvm2rlZO1ljYf8+MLp92cm463x2NTzR2kkQ9XJ5hDBCaCch7Plf2GTLEdAEwrm/YqFItrOlPSpQ2fY5tqjZSSNmWqvneFCP+us4c+ig/ILjbV+kah0WJYiQZKj1aaAUQ5HfShrxTRhlDeW8FTAkyW+Moc1z+lObfm3nxd9rbp22bR1ZkGuWfkltVOt85651mGzPF4iqrCz7tIKIpaXcleR7ReumMC4GNgZH+96N12BBDq59mGg5zEtt0kvw6t+SJpcRcVCLBcftYA6MoqAVKZngvM7upiptunGgJUlySXAgaAiHD2OmmZBse3qpUtVm2hpqKSk+sg4zjrwo5HXMyzQUhXKXJCLaI89FwqXkaZbx+luerzSherg+oeJHbSVp47m3J/rTTw9wSn4VkBSoleg0hpwXp3xEOxFCtCfKbJlUWzfpO2+7Gn95xvD1vHxnTMMJwxhVPQ/3ipkOPvKrSJQd1yhW2iWhIsncJ2BJp4K0FpqTO9Ct2SXUixbtFo0AEKoHda7fIBSo+1NwMQJs089B1QIat9mFxOetMvLev6tV/cIjjFLKZhXn9+Xfo8eqfredZ62KzrR3Uz1JM6YOsGz/ScKahnN/6banybXq+bXCBN+aLwxfMkYBgzpW9TyW4QNNwEwJkv+jVKqxNsAmBMlnehKYOLKg10hwRw+4zTlyyoK2WzN5eUXbdkdNnFuaqZph6Gm0qbsYv9coq9fl/gdrNzWcHh35Sl5zNXWtKoPdvyXEqh2bnwejfIaygQ88l/z/7UFJSoRCQbvv8widvrxshXvsoT82KrsjKJI9OTOABGrxNkAqA55nehLpWuhkgIGDT7ximNXxJH3W+V19ZMlqR8LP+Rjtcs8X86dzlyAthSr/eRAFHoNT422TGUEu2Yn/BZtNdfk1xGVDLmQZEudK/2Yj4CRFh49OV6GSz/GI9pnK/ddWdAqSPnF9c2oTYbYySxDEtwWH5aA0qrFTgABIkuuXhdBgVaWAIAvmEGQCBpJo5vbaNb33my+iTqDueiYib8PL0C8iF9BmpWT0Z0+0UIC1o++zeHmfSqfSDJU3Ud4svJQhsei5EQbIOiaKPFMrYGMlw7Dk6rGhxFiVqJ9nqxHwplCCuJPPZAUi5Mm1W+5dGsjITZV8EeB50j2YbTqzdjTl2PRe4bveRWMa4HOveBYIUVl9oNYBymAwW0knH4a32hHiCEuLC1HZa8oicASqecmptyVZHjrPXY+om6RE+nJA21wrnUc2/Xiq2NI0tXF6wRXKfQVVcbmrFS/Ea0le3WEQb1YNrE3juNb0QCSuLfvX7iLW+LDZMUdIWTpt4JibQn69IbTbCrmngIoQFSsVS7DPFCbEm05KEtaQQlg6C08LaIZ/+ldN3a5tbKLTEn77quz53rXO3QV4609/vdaAgr8e1tDUEIbvyRUPnKAFREAa3r5jbOtQEXvk3g3W3UwdednAOfz5a6ebiangBOpbV1jGbCRXjoWmmeDYOSLbeImXzTplscv+0zhL07tC1ytlvCJhVUpWa9K6ehMsV4Wzn0jYxCWN7szS2g+cOoNXUNCYmIEObpmkyjJxXAU1kb48IFkCcUQK10GgA+j5X34soEsOTxLnV4A8Q/XgIAPE3RLsve/q5wVdyrwxpIaI11GJ6HEGW6IoDezfQL6zQauoWsVYBR3QrthCxX/FEeNfqYSEAxYI+YYEZVCbg3M2ADnZSmUYwpTQMTWn3cUmY6wZaRzRnKUMMADxxAtS0AgFtMNP2kvE0pYmtVPClJRA1sbeKCNoWwRL4yeo5f+pZ68lGgCU1jM/NoJ8C+BV0E1F8zJuTHNQO2JaB2eDU8oQBQ9A6QeH73AAicB09nZ1MAAExoAgAAAAAAl3EfkQgAAAAUELkiLFVXZnFjYmBjWVxrZ21wXFxdWVFwa2p1XldZaHJ4XFVYXW5rbltkYnJyW2BdPnNeqg5mgNAZWbZKxzHfmor8Hss0kb6UOfyPtaXc6gwrxPmNfV1MpxL5kX8Vso3PQjAa64i0GCD+jVnj3BK90Z1ZdtIQXcXpnrHkwSUAeBt8AIqdA1JZPBLXgDSIdMijb10EHAccAFpVpn6/LN1y75Nmkda085BKGjdFfLxlfWMjUt8Ix0UeE/1iuNSL1R95UkEA5bOlbq0jk++W5yAYzktpogPF4mhBRwMOAEZ1FgnurmAVHk22QJPsg3P65Fj3rHMtebqP2NB5/pr+HKaYh47zzUPoGRlpKrNBW9FqQtq1xM7ppHVlHRhDg7kkYqx1DDENJr5AkVEg1X/edjfm5qiCjhODIBd6w6S4X3zDW8MpFIKzwpnKpBGxLD1yRjt4Hiit4oV+luK5fbcuau/6fb0y6Z+f4zSVr6B2/2epGbFj6xjT3Bs4gk6B7sIjjgAL9nOhTkGxKQ4Adz45VrFw+d8nbpyKE7I/TfOwtqv385m687N8Y1jrp+wY4yzIX7kMyu8DvrMjAoETQGe/6quhCYg9zdTa1yVr3izuV3Pc5z9k3JSGobfu7BhS7/Trak1OURO7svusfC4imrqa9hen5RmHHKpsP6lH60qRZx5xrKTQ2e3Ee+DJ2nyjotOn0C4lODbR1ZMdwquLVQpAg8QrTfjpgTM4AEUtfl3f5q7jtu1T6zLZF2H5Op69mnGWhnpWzDxfmIbC925P3VKaCKILaqrQbMUGK87IAK7AB9jNPin6AhSeG/NkcJ3N9c6/P1IaSweQTdAnHwC+oYt0JgCwfq9kHmaeUL1Wi+8/u+exhuXMHb6qGPYsW8bZ+E1h7KPnQvR8UQ4urJimKUOwauUkrHELTw+OeUzbmAXA86kXm9yOsfVwwuR5NBqtl0XRIPFX4ZUWB2CHRge6ozuqFYAGufMaJ9BJvHptWvTXpJk2ZUuX0hzsykS6Tkh4ZqK3vln545Xx4t5hIqQO+gWXPMZKSzMtqpNfBvfYAMM81OvT0DnZb7AYXQUA/gm4G0zF0O/pt2YXzILm7evtdADClyfpbAEoqzQ+K5qFC1B9KSm2e1ra75+dk6+2eKVsoypxUnchsiidTZdDV8yeDCPE3BPfHV69jRZmCBpSJmCdqhM7pXPl4ZlMMOti0aLaiz19WVECTNggAbp1h72nQQftWNHd/xpLINnknKepUt7MtrdnX9FcJYbneQ6mw9bD9bT9bjFtd5TDNKYL6rVKvzqZ5sPHtlKFA8Y5/+nUPYQnvCFcRjHJGL0keZJ45/EKrBMwAUACwoFn6VdMZTg+nBWcBBDfupSSz5Wd67He53hu033fsq1mSZ/eVTksB+Vh0sOH9ddFCS1xUygqiwv0UuNzLrIHtCGHwYqSWJXiStbQJEdxhGcQz4lu6n9hKxpzDrDKoWqV26I8yg1aMHLOrwC2rYe5MqI5Azb8ijivrIGqFKg+qFWc86VfZtZ8znvKzEpz2v6DMrpj4Taj3WaMP50LmutavCiwYaDrSwDp5b1tsAvsrantkY/zu8Nwlm90JAA0z8wDLhrvUhMAXDwY2oU6ghFn/fQIuqU7qTziaobQOM5rgbUNqBYANRRexZPP1a6x5ul9K8LZepLQpGki66Ua6HOVQDi9pz7b05NFZIz7RiBwUk/xD3vn3oCWahxD4kR1wshNqKX0YmqYwbRIhoTI9q7gzYH9ZmMxiYaGncIQngheErKPzftjIsGxmKNnRchMEOLPSinpd6y/ds2WLK3HE1dM0gAEqrr4dP9QM7lAF1bKLmmh75+NHePLbays7UkJY3bu8vESp0FKFQiEvYe1HVlfRFybTm/ScTzm069aYIZn9X6A31lr5i8UynAftQwA2gSul4n1mLuYwraj58/gEEzJU25t7Rf7kvKq5/inXzPtPjL5PN0XpXFuOn4uNvvq4vBlCAmIumvrNaBFeLg0lYTWM09qnpsnB4Wb+Cis8dYeaNb+j74ShAh8fh0xAaKpBrRWHAhMJvgKOFYFUHLYnLts2dfcRPcs/bFlaa6m65Y/x2wNHNLJFTj6l0P6KLBWnaGX/KoL0ZBsnBFMMDJROp+TNl28i5IAFPuiMc5h60nBYSccdwnAxlMamq8O8dQ0Amb+NQBdGqg+z5OCqxdpqeiP85qodG/xieGgyNDbrfAbMdupcWb6esC2r1pdf8IAALeu7EcMNBgIvYxE6MV1EjpKA8KxudtMMRe5bjBUTaUy4pYb0CYNnqkNLKqsCWydFVET6UDJJkno89jqan7Hs99S99ZUAN8/Y5fZ4dJN32QsK6j0F7LpKRBM0DZqMzVtkCi+lcl5j8dKaK1r4DEV0css2mAtAuXRv/N4w7OBCQCSaU5aI72g06BVDM6vcQnHaOXJjjU9c2Vxb9p30VRSUNMfzCx5tVaXFzxU8grHDJLYwLCVAPAhRsWPSsEJ9eD17p2m81852gc/bimakqnBHgCGjYxaxUEHRucHAIETALDN80JflXWob/vu77pGxZdmXWZdV4mVp9dnTwtfmF1s0Pbp771l5zvVO56stImI9JApeHzdzDhgIpnJ1JVhEgcQc9+//5VrEf79Qr52P4dexp3PWZO0Z4qEIeyXIQhMBSgAbp0FAM2IsJV7DUSg1kDJLoVnOhd1X+/n9sR6b/J/J1yH8O7TqC5eviXBbeoz6f+EUQQWve5dpGuhM+tsKy4ycHZ8VQz8s3Pxlve/ohhduLDLOSkkmMDl6LM2H3tcTc1K4KnjZdWXKNB0IgN2p5aAKgnQvLmgFQjoATDYYnzGS1rTbYvz+j9rc2azVhakL8w6AxaGdFzSeXl1TvNEXc+JE4Lkmcp2NksdYJbV0pVxtNPbzSISkFGXoOPseaLMYM1PKmtlSPZKr+kh8TdZKBMa/rVjSOUBvq1DAlLUB+adO6uqbDIJgNKS9KVk5dvTZmeW7Ve//mocLvxBMFO/rlVV1KEakX124nq6684OOhtzd+/m2cPy9lGb9aS2OHNyaKvqafd0zilJRsyJauur98oiPUZT6xvX4WzOeyrO7hcTwUjBhvOo1k/61EICxqPbji8X49UmDa8cKS0ASnIzzfW2fbe+m/e/rf/tvuos6p08Ow1TnYY2NdbpH8FGvNtkl+7NntGFSa5CsLxTheJQoHiGVjvRclPJgH6JB6ipTkF1SuX8gehctaE3ALqZi3A2BxrMd355Uph0xG+D6juyOLJ5Y0tnatsiqKGeWgzdrAzCK+mViLe+RXYTY1qxcUVat6cmc59ZHFQ0raEjPGTreltvin5YQ6FgKLBpp4x9QX6kDsJ5C3bfTaiGuH69ssYNknnlcnae22jvx7/LU2TrM9VbD9MNf3REhIis5/cOpkobcz/VDsVVl0p+8WDFL2pEEglMV8zFmaydBNcEbcwwT0e3plEETeI99A8AwnkHyD0ABRie10LRsWS+5qVwutH+F9k8S8q+Zp48J5rp0lNZZI6MQsZci2SfeFFpYxX1segDR6AwvZY/nk5ieahU/x70Xip8kiPt+/VPqvFdar1zNIz4YqNOn+mC78ap758puX+Ngwy6p2tqk0CD6FnRSdsApTUvpeR3X29Jln/vr6u4df/20BiHW+FqbubqhrhgQs4Hx9OxWVDD9vlcAv23Epn8NjhOCY39/ew67vPjAP7+JxYfXxmmWvhU/MD4968ZhQaYTMX9v/73p+L+/mNIHuP+NLKfFQmyvwm12A4USPwrA2uxpDQWm9Ulp685Xt1aZ3rT88u5rrrkBhFL7F2myzdJjYrF2uZ2RfTlbkkJP6Cz50Q3zzAXa8eI0dLoOb2XStoeV7MxaFxws+oaSy5SfnqFm1IY+ydYhs/bhDGeu4EEM3HJl67t7+Y9GNocdHS2v0a48wMCBV4JDtSw6kVjGnnWN28zTdqbSq567eUywHZn0j1w89VYDEV98JsVDSjz83bwlhWYi3S2wSiYi4H4YF3FTeIJDsK8fzf7Gq+7bJ16IJ1gB72NQW0oAK6rTviF20BAZ36NIHjfMEpjPDmz9pTne57mnAXfPahMSKC9LX+7HdL6/7S3XQOeFOzs2CmTZXQSegINXuccT11K8R04MyMb+lLVtjs3DhqAhU9EdgCuqYlxh0e5dqvpQdwVjUDXEhISgPjKk/l97T+yXNU9Tyttwo0oCRPJDuH2atUs+MvHCF8FbmBok5sAzD7ukmZ0duCo9Sb9Fw8JP+MrYxuSE5IDzrbAC0UBppUDtticCXTof2kHK52oKTnjPJlttlfExnJOid/AFjakjJKt93SWjby0Z+MojI3VOcQyrc9MN+urc4oVJg8sK3AAgCexHDXMpNGKytvc8Hi9zNccYDZ8WFe9yyABro274IPiHdji/AoCQ6I0OafPPN7mltde5/eui9vlA4NsOHqHrla3lfbRB2gviH+fiQDaOSriHkIopmVnc+pKh25qy+HXWR6LSRIp6LvXduj8BLzpiYsXK2imEBZCOvnjaruBhr7YeQFM6orNGAamlTvn3ZOiW7fuhLMCIIH4My5P61v67Ip2iX1/j6gl0/zckzFNLyd6Qy3UnRCyip83uXNfzXMxyKLalzs76iIGVy2O4xRHyUU3rc4mgCErmukt6tVK5GWTcgpU6i+FlBsS+s9FUlpom0QrBJKdbHbGD61egH76a33wlFqUFh5imZW151sm3qllOnXdr4rNzSY1lqis4e9v/CbbnylyNO6swxlWJ3WoEHN5lRDMTqbj6nt1BSSEy/pa/fnHaJnBL1Z8cmY/wSLl4dj+PTvMZkqHwjnPSpT6LjMAip9Ab1F0UAGvyGBOJcZ10GXbOv9drf9oj/r+aY7hbrSFNedLbU79jVQGLSvZSboUOn2Z4Mf+FKMzmewZxbEPOM1aaxvmCYvb3v8j47s+HEdicQ4AYM9PYakJAHaJpAZmogLj/zgR4QeltTzGnTylOeR7Hse1fnF12kTWr3fHx+dRfeccqWa6P3l/6ECAaK2FMHbRYC5oTE4qBy5pfMUyXyDoMGqo7ddKx35ov1Y81T174tUp4kZ8qO4FeQgIoQOCj6TgyryAVSPOAsWUgGoAAYBlSX1Wyy/LFn0W37c0ldIFAyhtWq9YE672lc1K9/OmJOPxdTZ4xzIJoA07VxVw1pgyJPx750Xazy/1/1VBXelybT1Q9MI8TaCJrs8woaF5HVaXNVFzuBCtjJAzKBbFOfY6cEpLoVufc1vX+1rZnuoS7f9O/t7wmKrrzOExrG3cN6f5CAKw1C0Zrbt4QG//esC95VawiM6zkJlcFGHa5vWB5XJbsT/2Lm2IZFYu93pclUeI+6poyTDGvlFc7I9PxcVAALatLgWKxQnrXrxnkTFioHrhsZJJs535L8m/NVpXIbceN+j+eS0U61Nkmm+LbI/Rz/QvV3mUwcF+Er7krbBxbphKqfSnF9TYDDYfJ0+Y7vq5Lmqpt/Ve2I/f7sW6HmBnXEcxhT0d7bOJIjXYbqaifezvG8Kxi5A5aZeL9ZizXhCBwbYQrNW6nr///Wqy55iSHM8PLUKXpXhxEFl5L1fD58zcarq5Ss2aOqrghLpAI/Wc6BLU9pkBnBlJ029+7RRYWT3a2lH2u1ZE6NIazAK+rQvTShB0B6v6l4abg42rtNjV5VeWrpkza8827h25p+m6HXen3I5B9vHFqqGPb7LVJePzGsu6gIZbLj4VJQNaA0rVfNrW1FIevZtLfRzd9iFIKL8kHq3ww4pa0gcTaQK6rTvCUxxhAq+4s1JOUj4BparF95ddoatWVYuvW1c8H3LmSEpTDT1seuKmmh/Mlt2V+i1jMNnUvN4/ASL0sPk+GFPXQqfbfAVknxE6AJOL5arRSrq4UZlcKJaYBQBPZ2dTAABMwAIAAAAAAJdxH5EJAAAAQe63ASxbWFxXVm1xWltfVlZQXFViY19jX2BdW1hcXWBdUVJPa3p6WVNQVltWWl5da7qj29LO9E2E0fid1whnB+LTMuXMMrvrtp6tSllT6X6Kav4+s6zjCmTYW4kTuLBvL28xiMWF/htTbohHFrQj2epV0KurTSKFKL55QjNoutU0QGi9v9fbTuQE5QW+j9va7elFYT1u+JUzApDit6Z+V5u82XHV0i3fZo5eW0jTHDfTiDgtlZ3dlp6ueXO5mUS5Y1USMQVq5lSPzXpk7qx6dhgD4IIxl7Q4LnRATM0ogA++VHQAxoOHohttIm3S6fxrJ8Axa9Pi8a3t1Jp9k/2Prp3zG2FP2X02xW15BLxdEbVXXHzP0gpUmXpeiQWUJl1R0vkEma7TOaUIpekCAZeh/XRYxkx/FF3Vj1wF6KeZGwG+dQc8KkWD4zRzfgWhAomSK6isfk23Xv/1S43SJI/Ep5rb3HdvRIRyKosc2o7Y46j7kVjDPkPLBuk82BoGnItCQTEUWmgpe3dpS39KIbRqE2bnXisdJhq+cSfrQ9fAli1eWYPkEH/J1eNa/t01Fbdqt9QtdTFvejcyp/TupAh54jR8MF7WtJDHSPzboGsg+FueE43DCJMfcHAoMTXpgqvXGeWG1hQeeIAITzNNAK6bJ+XtFZizWs9zXutGgyVTKDx5VrRVT9raFOmXLYu8o4J+N+7P8hfpvD1hv0WdtefgJpbZqhLdVAcrs+neUyVuXyrTm9WcXFZfrp1miY0IXVwmU1NTQuBPwUoFE9pK3P///385gIapKQGOKwCmpSPzmEuo6yzjlWhbGgHbjJeklanS73sz+1HX8bVrMEx1CnVmluorUe8HK0VXXepFmnFjaLmAQs/MSVZQj0uqFyrXLRBy9RVlgx8xBOH7NNWYcjGXfDS7QMDF1Uui37jCV9Z5lr35wMvRNH1g698UAKKhs5eYUCcweecP6LUJ4qeZOnnqNyna/q3UNLHB06XgSeH8NEijZc58NSHnlmcSpySFlU5GB/Q6tA0XDQsacHsp1o5NzlBgIF+0LQtKzgLMW/ihKaPQEFJoAJ6hY8VEOeiw1dmvAChbxMVPMyVvZe8hre/5i+TI59owxO0a5PX2ae/umMydHYCtopgLLDV1KB6PyBrJJl1BY6HfpwarrpPgmnLMEbiux+poKBCfb/Hi3nUFFBqWoWnm7WKj02ira/8aQF1mJKpYkGeSaRzHpFRZZCx97NTXwO7t7Z1LjqOPn96Y/I+CzYK6MxyXBd0T7yv7Ui3ghvwElsfWE0j/LtyPZmGUgTSBooAstnEaLzSRgPWSDo6jZcF5iWjQCb9E4v0asnpEapvMv12bJbGolNJS6D4zwRZvXk8NEtEO1LnEUbq9a/5MxaWGbEyvIzs1KpaAUhuiWYjyZ7M2BzzMxK9BGk11E4wBS1oDhqGpBFqJM+jQr0ai04dAzDgpSjF/yxeJ37cRfzaHbOqqYbxw+a6ZVklW9ri03xSNvVKwSgJHZio+46jDZ+IvSsNB6K8y5YqDw5z66J4DXr8GII+lNwB+n5rx/SNqym90Mf/giT7LBDELhFYyj3u1T0bpE22PvlADG0ATCYnX7sCLl2avQ5s1w4Q09Ypc+NRsD1CQxD613iLe2dT5DBPkyAQJINS7DlaZmYr+lqFXipbDV62GBvpSGhdfeep719wnPf/3zTVnUHj3vFj8yAlTFMmHSHyz+IBM1xuN5675nKfEDWNZKa7Kna1bB0BIPM/jkeBEknhCJzAuVUcBY3wBOi12Qpdae8G1GYj2s3xCxaBNrficwuSMyPZl2dt1uf3+t38JkjtewYkByKsfsCkjZqKrWXMo9pwsylVNFgHwJ9YfNB02qqvAku9/cEoApAA64PoGt3QqAkKlNTEF5XPpKdVbLTMXXYI6WHgnAADxYxTFlHrLkfWmy3+3/xGCetbpvnUkFpyaOpQ/2Z3fZneOFwjmYeNlqg9pAqtJZBsphjNKqNSC42i9vVngizmEm4RsHDBhukVXIQEFVq0V1mMaRC+w1ZEfK2NLkC0onZlmEv/+dqt/WrpvneYPes6YjhbLxUEIrr6d+CsNaX9oEOpuEnP+rVtEt8QbjJi9OTe4Z38eqYZTFcu17LMqSLTr4H8rkSxSAoAJgnvtxMABVrs1FYLiIO03DyWi5r0qUKq8ZBr/fbrSx/HPr35sm9N4Tp728p0pwgpbkCnDPddziYsUxFpM4c2Ofu0DOobm9rEYcyAIVFpJAtCw9y2fnqLJnR3LZIIEsnliUedMAgBGvVPiiqIDcEbyeHWeaMLe3DEnjrU/58azOLrRVVNNPVSdujAyFI43gu7N3p1i/pKTzzm0AFbVX7JrijDDb3UXyh+rShTCqQa2A6t6WKOrtRi6761rmbRDq/NUshYCWuu7LgBetZXQUTRwtjvg8fLlwg5in5enovs3e/3f29QcvRj/ONeZcujKz8sTt7IfxsHel+lv0AvYElunnAIA/1V0zfUIvfkGBrNrL5fMuOsAkKmXiq3MS48yEsBkHmDsPyy4BL65nQDJVAQd8t5mpUKTsGtR577Mf/3PkrfZ23brSVa+xzZnz8H5OvfYtCdSyr5YxYclLcxdt0FC35wpYMkmsw3wdCYg7M/iDGlx39KWk8uVAYKUGRT0AUq4NkArBvo+AMK3K0ij8xRcf3bnFykRPpg3S3Kbrb5b3Na9afaaqq4spn4Iffb1uO3GNAuheRITtl2taZawAnvapgNMzWEnA6NAcAG5iKqH5hASgNM5sRH4KUcDDUaQnn4kJZRWA7qtA1H84GvGdvNKJHEaqI3Jue0vya7/tD/NRCenaejtOjf692MiS0X19GfyEE2Qqm4qW5kgBADZY1l9QKPZDbRhGsXi9NGf82OTt4t4kFq2HYA7Mye0CGNgmAm6qYuQ5cXSV1jK+s98zjMYxlRd7bTH37F2/5SvTmMzMZ0qsZVfimGOPzHetx7EYmeAx2C7VPYB6lZrtVCs9O81GunQUxnwxQV1foBw4dO+Bszi0DxX0XkmsrUjU2TiekLMKwEP6DuwG+QaWbZn532tdY5DTN9mRx/3mJkdLYLDbrYTxwdWmE2AhaBGUyiIqdZwslbaXmcGMyknuvyvUmT7rzsx3RJy3esu7kyFdot9FBGXDQCyuwMypAJSgt+dgL4L2OS86PFLXbLWUU/K1xQU5Y6dxbvTlKzKirBqFKvfF7og7IV6zF2ZkIBpf0Nm+EwBUmh0RmApX3zyhsisF1//XiAZpu63wxb8zihWxw6sDgC+u6vYkkkCRUR8VjRA16BaVgMAXcq13ZP22OKL5opq8XtapklplUf2BHD2dg7vV2wSdvaAeBiZF1Vps3ShKqF+m6kghSullzIYOkfc7UL9CcGY2Cxl5Hn+jS7HRnR8CwC6sdtg+MU+NCIG/xqgSw6bzXla0n+5ZjpPPY0pTIZ8XW+fLNPZx4RJZzLdbI7jVK8DRuqPiXpw1XtP7+3n8TUeNPymkkjguIh33TrhDN72qvLy9kskgHnWDcD6CAC6cxvrXVIHIji/AOALtqXqcXW/tfb23jbXL9fUJHhTBK6KYXO6qDa/mzZw+f5XTHhOoYspAVtgPQgIEbBPwIzemPMomjRLNKZLAPgJZ2QTOgC2b3vsGe4AmPAra6RDMMm5sudaVlcW56K579GIYRiOTdeIqHO+WGLNfRlog8oyAIZvjMOEvKGlS2Z+i4hHbjOfdWSyB36JnuVq3DCLevKACRoAsmkn7e1RBCu2+LVOGo5NMxmm2jbaZh7LvW9jHUxDTzH3zjF/TitXdpdX0wrxPQtLsU0fBh1KHZgdrfdm6HCw9w9tuB9bYfArBHzKfA0PCqqhGxTRnABbRmdFQQ3ahJKFF/qS633t+/qlJvVuWzsu1fc2H9d86pYySqL5NHM4TS+jdzxjlupFvojVoAtLetCoW5rO/zs0ZiDKcf9llIs1cQDc//8/3d3AwyXnpr4y2gj9lfkDvjLApEIAmr8E3AghwjJ8PwzWQMWAJ1BKX0opOZXu8aVWnPesby31LZMl5chiTPoKoUOK7ubaRg+5QfcQw3hr/k0f9U9mljZX2SLI8E0ttUqgw3RcrgwOqyuRl7y1VYEudWqslLIBw8948cbKRc20eqqnYSZLfxvO+cfkFO10PQGWvwTsI0qwbotXcAcBlMZGoTRW3iw7pmvWVPc2/VJ92jCEdPMiTuNpjkRfPFd5sje7rioP+kYmFWVmWq9al864VjZiZ+2GQeQ7Km/myQOL9rJHdXt+u2OzUFmfaFXQcTlpp1hoFlVvnPcW6GtaLOhzcBWQjcwOkl5SAIqTlHmu3VMP6+tszf4agHVLxNJMxZmuTHiORa6P5gbhJvtvOYtodPquXtg3lrmfLHSJ9WiCI0LyNxrQi+VUSk4MghyFLBejh4TTVEdVwqR0iCSMgXLADd0DhpuYeeZrvByWGmV+RQjoJELTMnVd2j7aa09lCUOhLMjAvgrP2vC7LyQ44DE1kw7297DA9UahMR7g+8BSHRppYVgNnCNmC0wLzWAxaWASykiRoEh2n5LY84v/FKw0UVhXjQd0wBIORnBwi7Omd9qpqPZIgTeDCypl4On27UwAdkw6wGSIZ6KOjj26isMFWMpfMumguMZ6m8oCRMHwb+B/jd8vAFahRZDTSzwOZNfUP9ADRQimFs+V9duydf6/BTEae1uJ68h9AYKe+Wt7BnDj6pQA4C+2LbzUrpkzTbcLZRbNqO0wAXw37YK/fsV6OkCe9pPy+oCiSQkAOpc1ohF3mFiWnEH/CVAdKFm4tjh++zKW/7Wk6uuHbjLxYEmc9ePpa7Lw9mD43M2gJcYJq5V3SattCXqq6L0K7agGl6qZDZSfSnyGp2hJXte1uEipAx/Qqw4gATqlfWLKZl8ueT2ddYZO/8WqgFq5Kb57/4TlXtbvb3W5oOfir9KSLl3pem7l27eoKDQM4SqO7kFdHqirrsIQUzhYlBo/fF2BTgF+n88p6PjE/vhmmtQBTqcTgNx27WIyVA0BJgu3SmgZQED72zOPl/p7ks45zaT+Bhxn2npQ59ad04fdlzOgAxjXbEAD1IvHRRlUZuNgjE0mR/bMSxMA0H5TVnsqjZENYEeb2zp2RDIlSql9rqqHKPgIF/qfIqpEHUgAoDRLcjrx5VLTtJWaqZzngLSUWClcG6cadR2l04bbGccCQjAYlqBBA71Up0LxpUpXYZNribyB8J69aaeX0KGDxVh/XrHtASCetFfBATaT/WjCoTpCPHSlnYGwZWoKk75zTfc2y7+t1F0yPkyzIV3PCrPs6Nv456YQdRpa3qBzp662VOB7AZK1YdYWCmlBx227HkKzJYIiQ13JkWJNlv2exFHjYDIVBwrJAUKLdXb1dNVmM5l76HeTErB1rGSK43fP/sfS39/s1dvj8/DtEBvitOLguNtpZQdOu+effS8osL5mUCKPbQUkv7YKkUpDXOpRte+MHxzQrGGDlfvFI9ERyE+zaOo1fcpiaauhR/HxPTEDWLAMT2dnUwAATBgDAAAAAACXcR+RCgAAAOQ9+J0sdXleW1xfY11VWFFvcXRbX1ZfWWZxb3VaU1FSUmhedXBbWVJVeHlbVU5NWm22qQmA4UBgMnhnvCVxwbZmsVLKrNrjyH7dnEef5811udf7xHn8b5DHnt3kEGedc8Pvbf/2AW7u4nKEbuqFnURRG3R7ghuvnbcYphs15N9M/tClxcw8+1t9dHX+Y/++9dH4Gvxgb2IHZ+iBVI/OR4d92nVdmgy+sU3xoqyKrZDEi9JJYCB+FaWF0pK1uh3vfmbnsWwhTcUp9npsp6lw6a20ywgtr6Q06/HzF6wIouyCFV3xMEcD0OsNzoDT/Q6nIwYTUTHpodbNeaUcMUYdEdayoeZSpbBSvAzEwME+MhHL/Ll6DEvXta7mqiq6KRYBvq+zklQtHtaRel3AMTjmCQBdVKea+Cb6Jdvbra2UPJl1ap1UtcSZI3AqddstxlrC3tqxux7xCdKgY4zZRZe+8AzV3S8SplymfXehh5dE1+b09NNoTTPKxpeKgsSkmbqni9S8KxEkBV4/wKgiMG+WNOuYuD3zq27+eSR7xLQ6+kn/Ed1732DDpDHceNkaD4H6vLASAGD0vjJgqO4dlrmUSyXpDGQej8VwC2XWtAw3WjodWuNvLjIjwAG+oTPXCnwCVZvXBbi1MJ8zTUc1S1O/o6L+Ka3jm9vHwuDFoLI+xu6AnlGO274MYAxR7TqLl3rAgvJdT2HGiAOirxOu2vCux2wJT2HIIU5rmizAZAs1aQhfRzyAHranTjkJlgqIeV0jSbJmj2XzkqRZH81K7Ldffv+ys97bcsz2dgqFC+PeSWA99Nsl6xu/5WkHV5gWncBmJ0C3HlJ1SwFKf71pET/DeATL9FdwOTICaWKyWSyyMzQ8XSkAuquB+EVzomA2eKUZKSBRsuUhc70sW3y3PLXV3E7H97/ujpX5WbU3soIG18SHevLYSBOYiAx2dr/3RDAteAIUWS1VUAqtinzeLVKQ2Nj3401mU9jS6/V6HU1gAOr6xDdRABAArqGM+KnT7gnLLv3KSEMEaBefy+VGPNV68mdR69qlLO1gczpVFWPIJhZVPnJgPW0ls61ViGkP+0Gn57EedQBmreiAD4ts+mSFmQCAafWN3RXrBDA7F4tFaiK/ACc8tpcz8YQmdVIsHx2vSBJwxOcqBWv3JcXafE80c7va42Lq80PqqmFjc8wj+vTV0I9b3mrzQSwsNoQ9eHl4fweAD/qtbURCs11qCNBKbVgNQHjeoXAoAK6DZ+U2rRw4JLxSICExUuUui7nNsVypu//a3J7ciWH1Pu8WxqbFrol99Vmf+pbF6y3Yi8kQJWnNu2dm3yyTV3qUZA3JnGbeA4HXALoARmTARcvY1DipCwCqe2fkLWDC0ZKctZwkKphPVdt/tLdWk7vv7b3iZ9K9vZh8dgDWWVVm9mK38rF/j99LiUdklA4N+MQy0DPg3QMFiw/hSNd1PDjPRflSBcsXCgCieRvnn65OIM1ZedKZhPkSK6Xkk66krbNmydrlaadQHhMfrvXt4eYepo4Gbr16WQESmzYjNCXMmo770jGwf/L4sHJ1HV0njuj+TTLrz7QFQz4fzEYluRuUEqP4DFn9t4DhdtW4f51s+ZjbYe3naQC6rV0AjYULMFeflQylVLkeV76/2YWvh0LW/1UV7iPj3AT4j7yIFb+scx7kqmxiZR/qE5EhwPVAIi131ZI7iWb8ve3DZK90F8yQsRU+sjRlbZVLcSVrKGNcmFZJ/Wx9sZg/lko/x0dUPScuV/+hxvjeAcKnTVksPkUEMmcvea1tJKB6qUvJFNnbn9e6ZW3E0XYCf8fL61UnyzTrqZ3qgpEO0Z/sJb8wCARQITzubrNxMVy1MHpzmsbldSVSLHkjRlqTqm/h9S5HXHMzPMfqQUuUahibknArfNeor1G6eC58xMO1a4YBqqeBALemGRIir19N0AA548rT+vfrc4+6TxzW9ApTxvPl1+UUmXGzDpfOMW8wu21ZJBz7bWyCUm56kwsYa20ZONMkFJhIbW4r+0zEjthJNK5CJQdd/RScaYJhALqjibJJa56R1IKvdMASqAbXwHWKJ6//npovO2eGuYuZPb6VRnVxWcksSndazA+kRwy3cmg9z/wZ6OrvEKCEtjl8PLliHfitHzaBMnfV9333cJh9v5kKILLJvLbpIN4Dwp8d8aDc4YJHC69v8CTQxudEuRNPyJ/2XKOv3X2qs7Zb1XE6kJuAO7cYTJed11xwCvXwhhKQjPgVOYorIwa1EpuKhFYH0OwpqnUCaRgAlwfefpVUAJC+lQ17wI8Khu+sfBoNEGKFJ1fHrZ3UXrdFikr3puCJg+2FqO6jDRPhflf/vVnUp2s1Tc7vVZE2G69kr1czAC43yXBaS0rY2QMxvG3qAGXtJezt7IIJBLpwiuXcAnC+CrKLKXGDz+VA3JFfMYwH1MS4qmmdtDZ106j1l/ofU2QPdlJ/FK63hTFMVzfZ+as+Wl8uHrXsmnYhO9mzcgCGuaS12trpGP19AcWFsW2T8roEBM8NPSZIypIHtrO70gn2ywXJLjjrlgSBJogVS9JK2a9JvUjVrvd/pMu6AfhTM0z3nkTb+yT+tjt2W+AlkfWNDKum9ZHDYAOirxr7ldJmgvz5mt2ZOgaZ5POtFKY0BOVg4cJLCZx7o39/qCMvSrYAsrkXhMeFhKv1re7NvD55WAAoLSULT/2xtOv2rGnaJuvmeJC3tnimuMMzCOSiKHDZHkBvqQaAPqZd8i7gxNEXSUIKjVqaCZVmYxIqHUothWxruQio6bhB/fCy4VnJUPVuyyZu1oLbqM/gpvOq6isjNh2mvXvhnQOXwya8foYzB+JbOH2djjUX6XvPpcvSeezWlamH+st4xLmdHBTEPBtktp/n7DQz3MY9B7/ni4GDyvlYR+y0LQjbxHj+RAjpu+/XN99OvSbR2omUtlHx2q06s25JiQtLyv66oxALKc79bAGWsQn2kDrBlnXqFdKTRAVK52MxXopDOt5obq71WyfpQtsh7G15KDSIL+pbEj7DIieXZ6ukIXfakVTQE1zNDhsLBHCF6v6Zk2X0UrIDxXHVDbfD1MX2S4wRs/VeWMW/K0juTMdzIixvvCAvydeVi5J4TpKUgyqal2nWUkwI7E/n1cBp+UZyrlltsyx5vt+bqUnnVjVoU0zTXKhqpVmypwsWbCKDc7pa0+4y+28wecBuOxdAgu1R5gSqsIn3Nm9kqKHmxgWMcVmbAeSJnQQZEA6Ck4xrw0y94OFl8bqxBwTxqQnPJNNHvK2z9c5afR+JeO71JUD1y3bcXYT9nlLqRNJPvT/AD6VBDcTUm7bilZjiBhpHri4WwUE2VYLbahNYbGphAlaDnuFU7EXwSKvyxpQAktzqoHTauW/7mVX9b65iGU4hfgd8BmDOPUV/+15yosB6pIAJKXZLNwJQDoizzmvLmlGaRLfL1ogHY8cLiYbz5JhdKD55mYpDYwJpnvSqbDdI1Cqn05HN0R/3NXm3NNkOUj4lT2nbGVD0jTegUtwm4IbSbQQ+6AsSp2dumU0d3pTDXu/Mg66aJs36UsnrdbYpMGmu6wBGWYUUlok1Ik49fFnh+IyryVT63n7Z00slx+1cJx0bP+q6bfewyysojF/dlK0Zkg07dQeCiddvrj711o5U7FCXFGngTJiK6uY5ERBcuwH6AEADJllTbT6RXQPTM0TWdQxs55yenpsuJNN/TddYPn1deEt7IyjsOSkjQjI8l1M9dDMhe+jLjAO4EGsTCcyxmRUGl5LBVQuUglkpMs0Dq6yN3gStRSZDxujDusffz3OxOU38a52pGyvABQAid72pFzO1ipVI9AydNa1rE/NdZydDNdM337EuGwk3Cb2VG1anr5xjDvJLJl05QHXL6PGPCMAAkJ7d/WyW8TfD6VctjVKySrCfmkv0Z7qVdnHmA7b8kgzHHfqcdAkAoqsBqQzMGhicYVUlYYHSuulLSXW7/dL3/lKz5L/7V6Qml1+IvygBNKgkl2GYSmVJd6VToZD5j7qm6uMKA1VsiHSK38yxuRXs+Mg3FOGAXhB+fbm/zeCnf2Vu+OefqhU3uHXlLzb4E+sfqlhaMuqscYu92XgAwqVLUKzR6rBJ3lnVNk11eLA9eSmZdf8113fEmn1nvnXfpar6nKQlfYRBb/dh7kFnxzhb7qUFUbPPc1qAudA0GxrAiaUiUsh6TbXKkhR2R9Vm6XSbetWOjFmUxJMTUacNJuHnqbcpStFbwjJwpRrFB76jRyOHqfoCTM76EgQNjxM/5UWru09NhCfsZy2cq6Zainfr3NPbVFNtcQg0Jk/A+A0d8kMARm/xKUXmHh2CGg8g2NXxF+bBfanCtmD3JVF7mpE2FujBtzZGRwLCjwfKKELVCDJn3YOgSAPxVXXWL7X5MpW6f2orJkrblrfaRg3b8CBU3ShvEg036lpwERPLOps4Nlcvr8pgTOyjOsb8rhem1QFrNZhjvZkYi5jDLE7o3roKALpze2wtAICrbBK+qwGAgylVFWuseX98lzdFTTPrq86FWBfq5FrM2pqrb5Zb65qQa2kxQymhUDQa2gK97bDMLbU/71zuHGo0TkKkDuhBZ/IkEAC+c4eINQAAXl84DxrYOrmyWm5LLVGxpHbR58UYr5uYPcorJ+7KOFfoOeRtQR9rkUxRz5Gdrr0xelgAW03W+Nvwp3enmGiTFGus9YcltD4BdIABAHkAurkj9QkJtL104vXNiZiEvZRZlrRva5PL4z2yJRY7H98/jduZjDl3Pq6cO2Y7nKt7+hzn6UKIOYN5fPZFS+HzS6d/fP9lJgKTlimQcesfiHujR1pwYVIiVhb4G+8/fH4c2Nf58wn8DQ+RKe7/v6xMtspWmbq+T9cArr9L9tbuCnVG4qwrSVrQAKX0pdSlmEpNU88c7TWRsLFGpM4p9C5uWlOxG7yIrVp+qdpqZ9OnFlsSDi+umgIyVwjgMptV7I3W9wqv6mogpPYXauqtVsZg72qeOHddU1XywNyFgrOfROHBM7X1b96txDFna4acfBMDAK6h6+idij6o3pKclQ5jYMzLU02Rmshn3iWe5l3TeIOS2GSUkl+X9TWqE0N9e3Yjn0AdFxussdIECkpfwHWdbHYZrVKTRB0bHzSnV60FxddKjW/QsNN8DR8dDwCuf12VedDmWDNEbpHXD2YSxxYMrJn6snae4w2pnbCyzjF6Lpx7eVMt9VwoLtOjP6ZM4NZ9VZMG+gi73ZZYNABulFsEPhtZoXY00ZFZapvb39ThmQ0Iomld7U81erQV66TXZ02QSGzBlmn5rW2+XVXpiEYyFQaFwHTQ17GXaSfZ5FyXW0YwZneLUIB0eyQVANZ4T8H1EXBX7R3QAfrqEo4rJrMAkl9zzx9F6+Cssclrw4MEbG3L4L+mK8XZp1LLmzaH3MKg632Up5gGPQzFsMOkPIsDxuxsJCgAS6pNRAQAfdOF9yjrMFyS4q7ZBhN0YHaCZ3PtpwA4Kjgrm+5GwtatOv0Wtd091ld2PD6DOVrn38+7qWJ8imLGxtmWa3uajYFlrO7d01ELXmfQLXR8hIg6d6i2934BveRbHF/E7IED2LYghwgQxsesBAB2eyFTd+O1IeQ/xauTWXALszqU5Fm/3zxf82i6+/7kzdickVm3z3t9rg70Zo9o4zmbj7rfAOvN4oFZ742a/7b+ADynv/EtQrEVmBtX/1jASP9P4tKBqWAWXiFXNv5ftRi/9zvumz51JQP2Mz4BT2dnUwAATHADAAAAAACXcR+RCwAAAL8KGFssaGxgZWBcX2FbXVljWkxSUWxvb1lYT1BYXF5mbXx3W1tTW15cVlZsYm6BWF9enZ6YUD6XjqzHqjNPAmgZnKJk0TQ179rf+61J+201TkzILn4fNcXJeHQLe/IqsbFYoV/J2QVxldaaKGloGy77+acuw5GJNc4TNynF/E2W+hiNUxripPspffwtcWBadG3NUkfJWDpAAVKpfULV9NGSSkX2T3iUTSsiNIVys0AtmcmbL9Ylqk3y75ZDRg9Xw3j12NTJbo2G1ZX3OfzZtzXU4BJh1q0RZvjk7lnYyVHr+1W+dChFvi3rWmRPjqwZwWiH1E6B/ZwmK2qkAfTdZ61VJafpJla9tVHjLdBZGD5WhnnF2mQWV62SaiN3/pv6/m/vlUqddVzP3bB1TP6z21n+niP/f7UyBePnvK1KCNhITsl4EQAatJUK30xFn34hNYFr2yoH8VVy4/giE4EggQv9/H8HAFavfWpiABEZvoc+O0HwLuwzg5nw/564jlizLRaVm25KKYvhZIPdeS5m9PS8xj7Ozji7XK/dYL7/9jxrvjambm+6DIqLBsa2+g5+Ulc2FqdbiLRQQOsH3TDzfyE5AvBqnD7sM9sAqrNOAwcOOuDRpvaZ0Nq43Jbv9ntu99/SNfOPvY/rR2WEro93x9TyNut6kjrX8NGj91Sc4TRtYtEHeN8S0Dto1V4hO8ifxCiQjrmqaSuSbWXjod9pbx9RqynoJrxBKXUAurGJIWWJVFh2zFuhrtUIQKmZmnVbfm//LJGNtl2zmG6mv9OU9mzQUjWlVb8lgmCrzqEpBsTYk1GmsA+YXbzLzYgA5KgzLICY/2vr5LQeJvxth2l2E7pNdgRPAQmytSWxcFiALV6xQNJNRmIzLeqLWtMTd3nKpL7SVO8pc/bxddHOoeu6R60Wen26jy5QXJIM1hVY1KAJ06fXJbJqArzRRyHmzGkN3R12A9Nzog4JqlOXThS2xZKpm6MCAbqzHdWy2wa0bpHXDyTpFcTPKm46+z8mW59jPd/GVuP13OKyzunmIj1Q7yY1zQb7p3YjrD1NdUK4uuIA0M7PI/0ge/iijd+2MMEziRQJ4De8OfY0naSrnXTFBA4dTGPsAgC+nzPVWmClwpbsVz7h4Q2MlJvW0aUzdUe/tunUv2M3YepitM+PoUgi3Xe1svDkgz52Vu+QSGoTaNsBpFv1tEdgA9CacT3CxiMjHBtUBajeeZBEK42vKUyTRi8Kqq8dkn64dQDVcFZiGML7DMwb0zSJmnreiOP5VHOP1T2R6hu+ZtqngpxOgeIahpQeL7jsVymdFgYAPv9h7bOSeoLrdIWvNCjC74PpKBWYBMgybWgGO9PRWWZwJEYAuqujVRrAQOJ1A1hZONEEEsBUU7NHu1VttcyCNS2rmbdiJe31L7BnKTMrsXsapLFoauwmGrxPQPWL8leamn0uYXumuhoN/z1np6DB769sjdMdSYFIKRVxBQCyr6O0iWQCSL8+OehzcDocIHXhJXVdc3V1Tuyf63lOVLonM9alU9nCW0f9PIWul4PqbDwTCb0zRensDCFR7JNwKV4KVbComDqe/KttZTpNWBmprjuTzanSdmqDLkmYZusqAQCqszPl2QGAs+7hzBqIavnqBMDkPLXu6djiW792Y/tX3H9uREs8Mwv2UZ85uoB/4WSmcfi1Qnme1S1WVQGGh49J6/OiigeAsbGdsZ8naDQxDnoOoANMjuXaOgCihw3sASBDhFdIB1nDiKmpZuqW78+jy/bYo0yqn0t5FoVtQm9oqkNLcsfzVwhH8n3oAczyA5QHGgRgqBBMwORMLuVZWAsQADDumSYBomkldY8hwjOhmbMuIJKAWWotq7yLJr+9UfY+5jUWZdW27PSvQ7RSKiNl06vIyLGpT7uWAO0l9gOdN2afgPNma8veFRSb5e9lJIYPhaZBBKAIAJZfqbTPJLWnLeasB2okxA8Ghd/iaNtf2zrv0QZP3pfbTrqXQTNpsJwO+ul2tbyKOtW1pECxgR3oMM+Nb3LQlXpXC/WNky/cN+bAYJJMiugSAIKtKdPOpOlp09iWr3xCuoD4oRRe0t6ko2meOObJ/3lz3DuoTTyqhkJQpCcxaofDpnflzFjQvgvMMyu4JXU02lZsqQnjyifAH1psiv//cSoOekqeVSrgT4e3cIIfVzLw9++PFs1f9ZR/RTCECW6vXgD80DCP7sIawXdWAQAoLaVwXuouuX9rs15Pk9rfMl1NMk1a9nZrB8qPUWnQvvXFkWjc3bbbyS0MeiY+OThUuBldJIyS1/qtE0+GZE1wCW1V0XA/kItpbl/GZjWWXb22gUBFB+w5bXvHeiEKClKdfUtftRttU1dGH1Zy6AFKq5cS44nan8bMi/b4TExJG21AjiKE8sschgHgkoZJjWjOc3nax7YNqyC4G7aA7W9TyiuuRUKIJrtC/KWfAliHq9/eaIaY9NKvbqjaE/u7Uy8qx0v0sVgxJEROeGtIAlKT/QIv2hOivywbHnQt8VIwC1xT6N778KtAfQiR+P2CyZjic+iXvppkW5bWo1cwAyjmbbvuhbFQfHLmEoVU0bhDKHBcI4Cx5TJuSNyJXCpG0TzlkAKpjG8JQqGrUjiCz4Sv1skF/VFAN5AAtNicAqcT2ubLZs4EwAHTJa1tLfsQTlEvGCVtCxoVuJT0shVpYqrEvu6gf8FeYQensmuGdKwrF08ZeX4IMWafbYumDwIuDkabU05fuv8RIiudeHi/CCgNMeMBBIwmKWb9V0rznWB2MKHqTa4NXUBXSPBA+X7q9dH1ZqBGnedAzeWlic8f7ACC9GsAymeuJA5wzQ9AhwRCqVMizEes0UvndCAXlBFegANQwehWOjqI338xRxdoAvUEZ5/QsQOXXevdW9obMa1sgwRqEkc6d7v7jMBkEYFvZEr14AETJW+S8pCcLf4NGUahlRZR7g5fswSrIcAwOUlBBADlPeZPw7RI9siyGaSvHuhHFWcDkP710jVtYw8NaV6KDdw2H8BjV1IVAJbcdVvbPDu5BXVFCromZ4YUVW8H0NioD7cJmABKpQVVSzGm2KSYFDhDtzIfVJLH7+SmaL77qPP6fjV35mhC4eFArCOvNY3uKiMZ8Qk4OlF1CvuXXwGcXtBvEZ8OK0wXFrD4U+K4OscMFOqsSKf4NyhNo0krFQ8YBFatFaLCskMQLa0e+iyDsSJejF+p4qY4uqxjWaRJZ3J8N+jDWArghzAMhNwzWG4bhbziUtgrTkXY1YmPCNBUAa0XyRI2bmVu069ZRPMsuR8OterjUg4TK5Ni3Ak0dwBOlX0syp8m8ozvoS8lYInI+RG/hEyc7f+/7oc0cwSnrwNDttioux+x3UJAnSdxyIg5t81RmC1GKfSDCpsqZmrVDXaCw9nEuDT7ZVVk4rPCJBwF4+NoYreEHI+MRkqP6bVxUL6UKg8+k3XlUACxTu4M/exKwHPsVU3Pk2Gub70tbx239zm+aCQtPTk8vpk5Bz2dqhWGg+PP0lyV80pr3nrXR6jragBuqKUwyYTG98YIm4Vos9gqiHruxa7syd3WcvKteyJqOcG63BemfKbJxHWw2EYAQqsrWM9h1hpJg4f+6jRAomTO6GezxHPL/td3NWmJbva4j8eN15OKc2aee7cWHMKThf1dPuyClNLWkX84Ngyx4VevpaoeIyyS2ZSKzAlWxFzntaMm3WI1BXL+I2dJgm3/XW9NhkzVxqmK9XmoyckH8mvu/99nDFNS+vsHBz6z28yMCKlgu/EZqrINVDCS0vilFFjj6tdntvuSXadiyxt1eF5rkvFzZJvkxk3Hn00PdpFzS6h8Ng17jADBV3/gp92/ljmhEaG3EHmDvgT1XXxSRd8XeWbJfjwGnpzWnsOxF7+IhB1yTpA93xikYsC3IYFEpGIATrV9YaIavTNH1lwPXfrsUqMHu8nloqT/Lxa1k4yG7+PMw/MwJO9LzqhBmscG+TYR0It8WgFeABLDEcNSNxOAGbYShysG02hyPdYKShlp84UcLKgnJql5/oCmeUalPXCozkL3a5KHtnwZSkRi741bxDzf93OcXUrEB/rsQnbKEfhzfxFmrHhHmjrRYBi0mzWNAmjU9V3AjJSS1s0HNZ+y3D6O/YrOstsMU0fBezqkiKyCNDELLwBKq957yatFcro+D72u11AOYt1KxCzn1qTU7hLjI0kXxnQeHwzwRrCp8aRPCuxao9kuVS8zAFjcvps8iwg+R2ZvSH9/Gs+ZpX55dST9oReFLPvuAEKpq8TUg/dUmWiZhyhbRi6w0VXagufezPF9Vx+/y0XmoSbvPFdd7s7RP62zMtezu1YczumtPoyawjoLIE6nerQS6FDvu33CfSwA+Fz31G1LzN06rYIDe+iAogFOoVsgIgqRZTv1WB+zCKhqSh1axOOoWzxLNOf+jHR9W5D19nEdVTeTCGKMxXxJ/I3Ejjtn8SENSsil4igZM48wIliBsKynwdhvF6BB6TCdy9G8D/QmkvpIRgZJM5QHNp8XkJlTJIDoQ1Hc4KekppwQx615ruxrunVp+6fy0OJ2Lo2oTaaECb8ZPgdz8ZiLzDpvgOTKhos5r2iA4bbZYUCBJzHb3IZ1AdykpCaKYWvfzN3i0KFQU3Dto2lOh30ABQgwer5U+hCWlMzADYRrRxP/SPvZn++xyXA2CH8lkodEe2fmyOw9JZPeWjLYjXqq66XdT3g01NOhMttCd/LjLS8rMDXTNzsAXFb6m99ERaqxBk5d2VKZugSkDZ67MjQHtlaVZTubPdOsmWx/Z/NU5/MwnCK37uws1+kAAdqOC04h1CXSuHPGIW25AVCUR851e8zEpN5mLVmq0JloWZISgpFJ6zUUQJIAKlk9bVYA7Z4YnKEpXVKZhH3Gw6wwjO5YtqxvWBg/FN6f+jqPcJBDzwgphpdn2cO8dhrD7irRqyo6vOHn/Q1HmDZCKxQPORgvfmujtJ/3eTpDmTUdm2mFzrRb8Y0FuUbHb0w1FY3EqiLZohMAGm1TK5L03OlYPXTakokBW+E8fmFoo8nf/eu6pKYOw/YT/ViLYaRMkymi+B7A1M0SMj+GdktFx1IG16sofFun9d/jtIY22F1PzoZWoNHJwzVy8N8XpFPkiW7TkBpwJBRugAlWr5YjNqBskTjjrayQMF94yVmq5jr22z+L+e2aOOY2OYdBl+q6UB+fqwwr5ztfin55MomYkcRUnKD///6VuX+/BPbHN8L3D3DjlBz3/++PU3D/bX1lnRIddXoHsvycR0rO9/9fNkzgb5yaEvYGAG7BEYNtRoPoc1XcgliglNJS6lIq2sn3M57+afctz4+7avTZPBdTdmWEjzGTO8nKuI5JOktZcrW7HyvQcVChYXR+azHgUR3rBoEsmzy8H7yFQGxmOf++ZJxL5CF7YDdzd+YtOEXq91uslt7Gy5ITbvGKmbla+t28LoZLB3FBOn8+GF7BNQKDAsjjLWWghr5aoLTWoPp7u6GaLLTbfbKPTi4xjkUphDPxGTqy0hDmofEprGglBuANiQVOXIGNk5LS2uClo2825KShjXKR0voUsggIZk67OJoezAROr1NOwACmns+Fl9Dg0HcC1ED81KJk082xurKUZtkmkYpr+xKTMKtW7MCdWuiuZtu5SL0k6ekAFJvSrgXshsO3ybe5UjS2CkvpAE2S+7WKGHMQdjLvILO1r8Wc6KROA09nZ1MAAEzIAwAAAAAAl3EfkQwAAAAf3O4LLFtTV1paWFteaFxWWlJPaH1cUlpTcm5oZlhSTGdoW1xdXF5dW1ZjaHVZXl5gTqt9rnxpb3AvXc2FdYc+EwZAwkhL4XoTvyyf48sS7wMPtAbBXIqr7nX5ZtEp+HjbooGx0qFZjWlXrMNhKDwxskUHRnYxMNTxis8vUTLGibydViDMT9Qh9ywAHkqbU1Bedapz6HBBfwR9JhyAgG1tcjWs2UezRCJOeBKiWhyDIupHstvrmXEHyBFoyLFL0En3CHaZvcEgzGhN0RuQOtCZSvpbQwjDoOo46sx6QNIARpF9Ki/dezqC2aiX8oXyfQC6BBQBJIxrFibJf1masCcsXcucmFtGvaww4G39pIVm6Wk7VBVWB0tLyxSdLV9gS1ggc3R97QJH5OaalUoDaI7l0Cl4qrd5SpV9SsLk36tyuHuPqyEAp2teSIIIAGXxvD2j6L38ZbFlfl6FzzH2s1CH4zJNZ0SHrkoGOI8vStpZf7hJtGIYpPS1jbr7LpMfbhVQMcN5z8QpAFwt/ehhgYkHSqOVFukxBDH9ne+hVwawFHplB12bSq3d43H+JrXLPc5nxnZe633F6WK2OMFl89u65bWEA9pZfkDW3jewSAMkdtU2w7f5hjTBkCH9+rMsOkInNEBbomt8HToBQrfUAtcQWHZ+zuh1NWkCCSXNVHF1d2bPJ7tdbYpwzwu6fcsb4+mtz3BuQi3GDoQVLJq4DTnQoC0XohiWlUBR9DNmgS4mwMji+JzkLDlx5TCFdvqkFH5Hfy65uGITQECX59HtEQFAaVBT5qm8X9val2q2dLjzKefd03zKwjAPDBsY6kTkXzdtS5CYJ2y5W0vH1hGSmKEAXt+nnx2ZmQlek6WU0DU66odMoUJpPdZitIF+Imkus7V14K4hWn951XpnPFdVAPFrnnJR16//lvW43aIr7ias8EHepMKE/GN7WBiGnqCWvb5JG0OrriZgxFrqcGXo6BAgDLs4xKhKWwS6bLuGnlsAEZY9yKKD00hoa9EaSqe1NyVAAYMzFuW0T45D9wEAVVoy8W5dE2lSOtPh9iS3tEcKqsQrqKO33/SWZNN2ruenc4Wsklz++1s5y9IRKJ4BqCYaBhU6Jjs7me7rv4wxrnMX9sao1nBlQq12O/TQZx3aYudiSAFOtT3Q2/KS0Qpd+ozOsrMaHCWHXKXe72mz3/TL42r3C9G4jb8CgwbZ5r7BJ5o7PiLsDvTSaV9impDWzV7WNgEEXhyz374PgGpkO5SjzFo2M2gkaubRXpHXuWQSEkKrfWdqw8wEGh7Z0aQloGRNUiXdp323eG5tcubRTf6OeTDF3DeMTeIApC4VtKCTTr/h2Edt1o0xudeSAtWZKnO0aRbJAV7r1qmjqgat1kAp3DZnFjoAQpkFMbVilmjdvJ7n6nehDolducrZbrXczqXXVaWYmn3qmx7pSLH9USWLRT2OSsUjTNdA0+zxEridZvclFGyEog/rEBBgenVjUtYTz7UGjDssmqIWxG7nP+gAMoN9ou9m1qScTJzhVb/EQUzKlZma9D5tPfHkMbndXvDBaQXOJNS7bjIndxavp5krugBWnh0O3ZwSyGJLd1UwgcAuaTGrTSMCNGMeBz+UBPYYCjZP/aiv1GEy1rqaPvTe1/yRIL5mMmC6Pj/OPGrPrBvw19R3Skt9d1sJE52WgzfIooR1mI3OebqlIGipE6H1KkiMaNjwN1ZRNBpeNyBlowAuc/1Kx81At+ShKd2vZANmYVbqLJjrl7dPbiLWdCbsftuOO+KazYTkG9NJlg2xhi0MfwkXmCu7p4wziPulLeoKE7QtGK3sB1pOrdtbtna1ujGekxGLKQuHg8+fAM0Q72L8k4n7dCKnIDZ7q9ZEc0GxTAwfVrrPAOYwAODbiLaSqKzbz0pL+32/f0omWsA4Ks/GIp2F+UvIjJmZ8VJvB6pumuD6cpKFRPon7mvqFi1Z1GMA8YSz+QTry4BmY2imwFxfLAZM04Yh7djzsE6vhbdJ04AfKypcs2fVCEfeX99J1rz10bIALm+9noPUcU7G8qFLVcbDEX/Ii6L9dVezvEvc3pppiOZm8lwsbi8l+W5QUkq8bYmTIGopuLbuN48arfZExzLma3V0OxRQkF4nmeBpxiUM9kmURG6gefgaXmNXEwASUSuVK0VHS+QeslPm1cDFT3lKIO7b0qevtdziFs6Yni+ev8aV5bgflFu/1Sz4Bt0CMdQCy1XynKYPAuAjfs5X6HqjAluFjlj4DQ0wQeBCAMQODk11TVeAltMpZ3i3JEHuRVOxbG373m723tnVB8nxbo9jaVuzN7Vs7E0/77wVIwfTnlIkdWL26SO0SgQqXYVN1LFMq43Smd9LZ1tNlRi8HROkBKcoRCeSDqADFlV1ljhFUNfcPPx9ZQDx1VRw25e0tnE0/XUTjbq3r6UIzQr9Bad8LPfwgYPq/dW3E7LRP2cMhR6AbgDNBPcKWT/al9J2Qc+8N/VmXzjghOIFQABOmzi4YIQZWO7xk5dZSZsvbg5fjH2pelF5+6X47YXrvQy1cXGdu97UDakz1VFH33gxg+V7sr/lQBmsN+e95dkuiNFhcL+qxm+uakGcg6nPn/x4mL8VInGHH/dHx/0z9edPrcoT+atafFXr/KnPn/pUnga+q10HkvGKSO5Mm80EsKS0WEpJ33tda57ivr7my670dfd5kV2p2rjeGeUvn0xd5dVJYF8e5N+MqnvpE1Z19fi+aO5pfHm4YAfqLkWz0t+FWjRhu6Ue1nU0k+pPMk9BQ/y0S0VMoPHy7ZvOlb8BDbqf24jloHUFDWe9EnlQIaHUUtJ0Hnm6rxFrP3NrNr8qFxxM2lAdetcpk+V1MF+rnE2VjmdqZZrF5HNlCNw/E2D1jzDGUcbMmeibiXgu2+mL7Wjsx8s1NNVWxVRetKllFwbsDdSsR4twspmzV26oAKzln0VJ0qDlAaVyXpekayXL0U7eqqgWd5mOp91gHKSq3PLUsEGHxwOslOJsEWLGDbfeSvLJA0gCe3p93w8Cg+BCYjPrq/wHuyV/z4zVzjQqJiQK0j7Xep6ELvAw39QAvouztN+pAuD1sUgt1RzxNaj175Jfyp7/mh/LKjKZxqM4pQodVQyxJzhkCWRfI8GJ45fW9j3WZiOrj04hoLEBxQZr9fuBI1J95rQ/fYNxd5JOKDxKUgU6AL5z6+gxgLIFZ30GIT6Akt2qde+Huc+75G8asssMBx9wE74d+0Gq3Apya3qxJJrmG9aB9Et39LdIB7bI2WSbHa/rZVbDqLMmCkhjUuF5aOFD1wCucwO33EGwI3JWl0DykEBJ5clgT107ze+syCRkTuPqm1E2GyAsJKC90M0/ZzuhgOKwvgZUB6cqE8cyTQg9ygfqQYlwugKC1FZFJCQAspNr8G5FL2nTlgfE67tAoADEHzyl57N/lrPNrV1ereaGq+PdwsdU2rh2uBxooIFFC73DlBn2nRGnAMLoUhO2JWgFci32A135dwZF81Ms7HORyAmA8Oe39T/m+UQA9sWVNCn3X7UAAKqhR2wM820g36PeWT+SZDEQn9tZcvLlST/1pt+NtWR9Pbj4CarWZKWWy1f9z6255dKPp0P0qHxWxXxHIcHuJ8C2wZLxpMw6Xu11z2uWUMjZlRgHyySNVIRvl4mi2U2tSnmulOo4yJZwlq8jxRld01C02gheFIeG8kE4hgSvoKagk6SzfdN5XBH/LXypwZZmz1x5Q5Zb3BDq98ZGsKBcPDosZIGuUnWMCLQW5cTQqWSjDyA6jGuoXkICbfODnQrqJEoBAJKtA6ds1lemEnFbZ30mJOs6ixPggYA8TWsqj6cW0rFKffpS3HaNdd49QRzAEJl/lm680eYebwE9d3X4fSHqQB1cnr6rP0Nd7DaABJBvP1+DUND7vgw4xoRGEecAhpso8gzAQMc96xJHJB0Bpcm5Wm9+TOu/Jrd7nj+zzZgiJ/j/vqlJ05ulNjZXR9rgpimoEqo0W4YBX8IvzQTs3vMhmKM0fYv6FlQbmZRfemP52rnQLy8B09gcmwABfpEyAtcJoAOfQTBWrKBkZ3I129Ndza1pWjX7UmJ8cSJn0Xj/dMsqGExKYtn8pX5sHUBN+22eBTHfhGtpFp4eMA7qAQp0fZqPLi8gypWZOSs1Cg1jhZSIzc4GMHVSl32p08zBuNmd+Ay9Mo1Aj73VlPH7Pbcvi3fJ9jzB0xfsy+VA73pnFItn43uzYHa5Lg85B8A9OyTVj+vVYkBcQ6mjQ9qouMqjNgGtlDtFu8hdUnGJ0GSvgAOYP5D7Upc9rpIikdPX63so32WZ8ELGz5AWUc/2nyZlS93+u3C+7sg/yYb2IzIxvSs02e1QXxgEM6eo/F4bh6Gaq9K1MXVW9H79K2iWwgPPSDnSfO/RVOyBb1E3qQBM4EF7TourVMQYnW49v4f1wScNLH4hacrof/vZZpep/qqtua5Nr0eVYu5b3vL083REuKpXwiCgrdiPRPz6JmqvDhj1JWnx703vyzTM5plusT0SSHIJ599BKGRWdA+mA0aTE6RiAheWLYMz9PqqEkhAyTalE5VuW2qys4+J1pD8uDn56VRfico8EkACvFzPYQE46talAqwwXZKAsMtbksdA1sqH4aKlZrfoG8MMxePxthhID6BzOo9TYkbJ+kJYs+mDvr4mCNhraxUzb8ry6NJ+SOcqpzadK+i9N74d1zmtz/mUohi9O1n9kQB0960Ebi7h98zg1EhTAPyG9/sNOmTM/5pyrpjEXId7wzMHtqVtAK+1PfVwLIIOTpk9EKeLT42ubskFfdaJIgg4CNA3L3VVEun8Nf2i/ntMqnyKFmLpQRkz9WfS5HvgANpC8FMCR53jAv/bGguMq/vSkOJ+E41Ha39a22T83P+LF8JQGCfblQv47cUYILyyS9dEc2A2xQO6rYkCmhNga3yX6nUzgAkAErOa16Wkc433bon7e6b6fdbaIzV5UDONudXtymrK4nOFuDohh1pndcqvMyxAQ6rQLQMKK/Tw5SGlx3B6l9qH4i/WLT1tf8dPJlr6oX5zaiRFuwp1n3opVKUTXN5j3K/eq72cQgO+qR1SQnBO0Vac9zpFhmoBM5NrVhZ3kaptv5QW8yVIaYjjCiPZ3BTLzeaqr4I3kFrlUAiUi4mDu3Q8wNRoSHn0GCfknWZtdIrSq7QiR5oaAkLohy2PGOgoALqjMxgogwiz9et3kqxFEt/kJbPeJoV43sZydNWeJTKNnb0sMky+DNUv9D8qh03/cGZd01RjPuwBzOvUQacxKKo7JB4PmW/OGObpgfC2kgSZuUhhMVp43QmP91SABjy6iYeQNgAAk7O+BIHSDJQm51msW7dI0z5vm6Y/+PGgNWfRg3njy6YMWJ8uTJhG8rAwjPbw6KKkiAFY0pmqmkBu7aFCB9pBV994h0Ahsahe9/ZY5PEA4RGWCYDdIggArndnbDRXKTBzViwJUnxA/CpeK5OlW/tM/rxH3kZPPsfxo29c054p/EnILNnaqjUPXGxvTVG6W0WS1iiRXbus+1SG6VEB/X2l6/5j9vh2ulCouyim+i5scfotFkhAgQQAT2dnUwAATCAEAAAAAACXcR+RDQAAAFB5lQIsa31gYVFcXltZaHlygYNuWGFYa3FoX1ZXXV1XXF5aW2BjW11idHN6YFtbYWO6qUfhTCHM1m2N5qzvYDwASmtjlpz/u84vPdWdKTXZEyVOtpdn9v53d2vy7GPs2bWWJE6heLwXQ3/anyqU/vozpMqCGZQ0fbF/ShBXFyu7hxRC2Mcv3c04Rc9H/6o/o4xDcpd+YrhDWak0ALK9CbURoCFOvX4kLQKckvSlrio91yxCv/a39xDXeTdP81S3aR7mqGfddN49pFuFYB3XckfXS9aRW74CcXSJ+zT5yltWcAiwsuLrx9k/YNVxjdd9X9OYLDG4s1EpmxJTx/MuiE7zdsxvZ57tdWFcLx1MScb5x6LqDV2tD04SnsOp1foEALyqRAZroTpPXriy5pqTyq5bn97lYBx7jtqUuHwcN6fzL2+kYSYh1tAyjaYfJmV+nMm8YTAnbbwxFETKwMY1R35StrPVI1n6giEpmrtqtfOzsu09mcC0Q4kCnqvBGpNmISC2//pMDopwsoABhMwiRR3NGhNRkfqkTfXl1bb6LtCN02HiNug4rnHzvnyRzuVv3CHqwlxvUCKVUlHoR2KgRhBqbiOjHsmGsLKLpa33Jg1MYwtl1u4Do3wHC46tCDsn4BrVaf26FJBQgKcGLYDbal15pAmX3y9R/ALtBZXbi3Ct6Z0LARKWDh+NM0lBZf14QPqEAqcaBXWkT9vYZy/2Igjg91isPs1QAJLiA4avhBkHCJOVp5Lufi9QgSKcCYgEcJZZtO8lz7Wp3cE8oc50SzhatyV4w+PyBFxARZT9Kk/a0VWXOFYBfowN8NALSk1MJgZnd3L9W1U9fQoYNcPe4DcbcJcLABY7eqOEKX2yakSJTN5rgvaIQXUDN/nsO/3VRu6/ivWrMTglnsPWt2PRQ78sDhgb0wpPHWj2iQw2cAjY1DbSPbq5p5UUXRvjiiCpmwDKVUPn4oI52bNQXd4JpAQEIGFkG0qfGnR1tdBMkcYPTb8Ke2I+qGlr5IfVueRLE98l0eeiTXO9dNx2ZXx+PU5XhrCXKsxCELcvV6lPT90GIjqls2nO8FDS16lzClCgLM3iGSlRtvo0YLLPYB2gmRVKr1HpvYOuJO8E6z+FTuI/EDVaCEGeJtyXRVTXJI4/lb56tvRJqKRNMCK6JhThD4zRfLrPOQ6TpwC2iAWcTcNzVqcARFs9dWSTd+Kmqx1OmCTKAhJ8XzLVA0qdEsw6eCmB5wHvDN37Grw0fA+8lOSYNytrvwY2JrhUxDT0WApcDl3/Xg91PQ3YTnv7qEKPwiT1oexJYaEEYPO+1ONAI/UkfvagUocfNi9Sf+PHi0UpcVtz1C2n8oFozBoNDZG3Z+08Nou+pxKBAM7QjzeIAErrQouSpSSOJ0vPZP+vSW1868c+bKPaoiEGVfkDV5Xp+yvOWyRbSBBq275x2vVja6MbLHN7h2/YRQfH5PXUt0Io7Luw7/QXlONYsAtq6JyLXG+XI8PQ0bki5Ow6lcmPUESm3m5aVJWjizIkADaD08JFMEvHLKmHtlwGRpzS+KGUFHNvsnb+6y/r71fOKd7rNDbEUN/2wfHjtgpeyV1IDEyAS1C2g6wpQXMW9/ZqIcz9G+iMcIvR7F4GLYK2H9vUUR83bMiiRr66M0s6kbEU/PR9yiY1Qq5EijifTEGWBkqdPW0GIByc8SiztdS2cJAWAKw6L5Rm4sze35r9u5tZo5rq+mUx66jGf16pMjeteCedIoeYhuFXRUU318wpUzk2xrKHDUO+RYIMEILXFCx+pdjBenauIojIMmfIvKSCRoZV/+LQp/gw4YlpFO0slWzNqJp55GZW4er1lxdNCeYKAL6xjQADEVieWRUZSSRip7RwSmfp/LX/6bcl34+Qt9N/2OgTUmI4VpVquRem6eb1KfrsYrFUVZynwnw7xWke2oAdp/hWj05ef7VFEcSpvMhOIatwztVfeHLLYJojVy72uwo0vijsar5I/Ac6CpUJarVlXpIPrtiZ+2UkbDrl7nUWfZMAuqMdI1k1HUBnXqdseDIBlJZSMktF96Wjuad3WddWuxdD7FjlaXeuKujnGVlv2IPPVkN3XriiLCrGgdDyJBMRrt6qrn0XYTrKYmY6tUU1IUdQULeYPkD67SG5pSmeHXpWMNONxkc7hdE9DifBicy+lwNYFACYvLMuBSocqJ6mWr8sUt9q2vbIs3eZmHi/8Nw+XTHbmDZUT32Sgm5UL9NQbRvUAXrZJjB+TQLFHrCKW7HaYTBRbg3tHwphmGdgR+eGTfrYu0kAupEjNcoA2BTmtSWQKAqong51lr3xZb5bnq9Za2ParosZB9vbm8EU9fyyNEWxYGowCYmhYPZYE40jGUb7Leq++HD0rA9QtXJD8R6EjnRu9vtTmHaAOYeyYz7fDEcRunIJCL5/M/eMpQPgrO8g+DgoNYss51snzmZZH9u5vOOl7DB/bXoT0fKXSo5vdrZugIcHILBHPoQDBdlFUJJ1WMM9i9vmxHHTc04qbNUlClNHuknTkHmxHaC12HS+dbP3boUWqjcuNa9b0soHQGnXcWY6+z7tJosocZUpssk0qD5FSED4UZtp6EH4w5NrgLkvtDvufWd6dK0FulCCW8qmoExnApotvVyHWBstty/scD1+a6hR5ybzZkyeMmMpBhOYW+mtNDQIEK6ZhNjcolfAq4oMBFAyJ07JLHW0rWkt2Zn3WZpvJnr83O3clYG86slAa7s6Net6y5sL6OXV/vRfA8th8UtrTXhSP1jmzgSQCejf01atCULovqD579nYo9rn4Q61OefET6wqU3UrEe56aAfIZ0hl/EEAsqMOvA9tgXVdi9cnjkj4rMTooyor9Wtt06a828bnhE06nw9AxFKsFi/dTLbXJsB5u6Ht3EBXbLYBknmh4kqLB5DwLKayUcSq1lmPkxB0G/rXl8UwGaaIHjaEiyu7DCKKgNxE199z+giml4rYdA8T6IirDmoIrCwEAOJmJk/rzGKlaZc7zdtvo0rin4X1n+nole6mGYsDZlEU4Hu8glhgmXX+xBtrj5kRmyZA3mtyiC4hZ3uBZyVVbBU+YDBki3AAlqPFER5CAY6bhoHujFdY8roXCBzSUIs52VrPr7ivs57xo+fCwGnouK0whXb/PhaervsVzeqcFj2w9nRozUYSCAWGf85e6BzzelWJxpdFm0VeOPOSDni8Vpcmgy8AhpsOyxLdM1gnrx9I9LcIOZSu1umXZZQ5tinn1rHXHNZZZY/7CKfJmk5p96Dy8urelZS+PxqJHyJWAKsEHUlbZEV6dJJBjMXivj/qa1eM6UQACo7vNzUAaptcArcvETXCWaRX6PWxAkpNnqmvU4vSrW9Ih3FwlIZNXrifFicUe5u9amDSdI0KALTplV4WNwAyNVQAT9/qixq413E44HDIkL0vs75GKABToa2RgsomtsqYWQASVp+15C/VJ2p3z5J+WNdgAcPkdVptmjek1nf0rePrxHGN+RKh7ttiBvVy25e/vswMJUaMhuaMAfleL2EQAhS7AswmS7irAEyW6mf8JDKBi7KOr7HZFFi2gFFgmm0CTp0TYC/VGXrUIzxkmR8UYDOlV6aao0IzV4MnOJXgzwqnipAgdP2wWZ/pRpdIU3a0MbT9pWkzQKKchflFx04SqV3pLjZO7w5vpU4eeWBvJXk6d8oEaNYFRpsrnLxEN3NwSaOH6EPgBZgPSp/C/cvzVNeg7sCpIPk+J8cjUACT7ekbKdW52FezAztLWnVjGFXQnrGp+OCQkSIvGBd6L9XtxEwGr2hxkBcvKNocFZb0RROkpgNOn30pL5N3j9Liy35oSxo5beDzXAuXI85ff5Qt17ouzStfJmE+iGN7kYBgEpnkW8IG8DSf9PS3bEP7z4ZBmmf1FD1oUDV3CDhvsPY7u1CSi/arRIfjOL9UK7ekAaAATpmVFuLh3Ss/3rXfQ5R0aKDhdqro/m1Eczv2NatuxETPGfVrPcefaB3rlZxyu4rL2ZhLR82EMIA2NWnHoRvirsSlqhkrhcSk2NTPbLbaxk4C1NvDjbsFCFMDOrmW6EQ3AXR9HsoFG6T4acpN0uMX8/37durWYyfbZ9lRv3Ix5zGxs9B//Vou9FpT9rS4rUEoABtUce+ZbbdrNUcXgtoyCVqW3Hrvrh+9m3XoERd0veUpJqIoAB67hQJG0LDV8fNoBAbET7WYmrnHLMvy3p9HM7eJODflMJSmlp7YHrcCeZoceWSLpI6GVWkmSyQ1FzIxiFNgqeWX6cR9/zkofLgTWgCl71yWXSQViSeaBZcudjMdFjRdAha7BaNmrRCqKx3sGd71ZMDWcouporluy3nbUiVpOIxEH17+pHVb29lB1bQ6RC62Z0X3bLWfpDCXV2BBvF6nSc0w27o61/j+qyDZ6UH9oWlo720KT8IUVyEkDBRtxS1roDHtADqnkbrUF2eYkLY+w0qWaDMQX5MnM2z7xbqceaTxBfwYulk2tUmeP3CExmxVae+KVSbjYQjYrzMEgFKwP5oEK+4+pfjuU6FbSBslVvziJ8ZECkQ5e6AvlNvWTQBKkTaq/csZJy45uYcuZRgK0H2LmTyFrmvLkkqK/oC9FrGHRX18vQkeiRybmNxKSWq2exA5Q0c67Pwu0AuYbI5cwVXZeBGhWZx2IYBvpmsIXGaGt8M2BTRh1QFaYxlKmROgUVCT6rWTh7b/Z6B0oEdppjyF7Zevbfzy1fNWhY7jGtXN2ZmE4U9cEseGbnRvUaCgX7LTo1eyPba9dg7szPTWSWK/D2RvT2i+99BFqeOECVWxtqrB3wb+yoYGG4DWAVKXK1gA4Bw8lC9p4WCPjUI/S1R+e9q0rFlXs12CjfGC9vz/ia11bnmvgY44u7tdjMpll+2XveHVz94Dr52i9Dkm4RsHOfua9hEM6rxcsNf7zJ3bmISfnycs+7KREBoLEet7Aje+jjNF9aUCoQmyXi91ADgJWq81EVEMzZtM3kNd0gS8FOx1oZ+VRM3vbUN9KnenEOtjzGn3tRL9FpE5VmLlsJ2fnUYPhKjX6eN4QDHfxlCBkwk7juJdhMhRZxOvxzFbQHGyXfe6kV1D3dQY6btQzsQ4P/ih3KUWsUaxWipbbM7Hgo2DAEaxfWymGxJ5LB9e0gUrgVB9dIySs4TfP7U07yJPfyPWVmTE5Qj2425n/eJgYs+yRqej1xHwlPGHls2JenAvTW8BDbZCYSfpxkhIJ9b8TsWTZvv6bRZ6COxfLRaGpZ+HKTNd3t3wyE7brjSVfc4y6xoddla8lW0b1ztVUq8ZOQBUjvnOeFsOaxvSzk1TXM/VrvOe90bXBSrcMhb1jtVX5en9q6PX45vijqUWY9egBCsGI7PpElDcnjMKNfw3Q0EfwdPLbjAmXdAOmh5LQgnWBxMb09+5wSHA77kJUr8+AEAAHZ3HXytyNPbmXKWa231t1og9zRXd82qGy49JbtxGqJr78ZyeU719eDPGHRbSM3aiAIbt25CYGPRfGwCQ3wjk2nfBWNcXBF4rTqGJKt3iHnM8GYo+ATLBFYgAHHRwPyhDDyQ1SnJNLmbb9cfWNdJvvcMOz6Ee/ciFp+xvSteJsJzfzancJnMHs5eD3n1j8isxA1AWhTeIHgZ7vxm3GNz0cIRg21BoOnQgoKlNGSNa0QEiuVvUAcBB531Y6aoQBiiNaXLh+57+atdqGvHchbpPTD0Uu5ZpzeNfeEZDr+hEoyavaMfjSDlMiJsg87x6FCBs+QFOUpgG2DjahdlhZqdOZxuAv4XlD+BOcozouk+o/lYAOqWr1IUADOLJXHjdBDoNEgBAaQmpzKQ6Hf2kL7vM85xp4ss0TZO3Cf+qm9ug/flTXdngI8KEdMbyiQ3TSofuXeIPAGP53fiedgHE8L3rvmiaZorv8kVKzn0NmwjrKBvV5iYAT2dnUwAATHgEAAAAAACXcR+RDgAAAFzmvN8sV2FWT2h/el9VU19YXF5XXlhgXGBbWV1eXGBWXnFzc1teW1hXWVRbXV1WWVtWo5Ga6WCDDnuhLUAEDwAkzLhyLvHd/k2t/30Xedta0pKpqdFMk+6UiTeygt0u8nT8nsGHn6rGS69dArAD61HKbEXGlBrWiYZ+XsTeAQCa4HWmYBAwPXROgQWhDGDA+KJbxJIHAHBAyZmmUnm651vS/CPrYom0xkWtkdOarNIHynclbz0StR4no7dm5UofQlSx2MMv95hW8sHlmIJLb6splLGGCzb7K4VmluZSO3ZrwW0m0I2BKFwCKlt9KYgSYkxRTQudQTnJwbxaZOJKqWv3/9rkTZuaek3fgtkDFB4yomrYmbNOY78/kkcvRfXBb96wySQ1koNi7siJdzkNmVE06Hg7jzWa6ek9FNcE0AASSyvalEo54lSI6vfwUkoDzGKqwGTftdz36peQzznM3cLx8LIcuWGhhu2fHeLS1ZvNhGevI6MR4aUjPz1sozUJTbdD53c6zdccna7haCB0Kn2ZIWrSrbpHog9t1w8gfrHMSrKuWeO3rO0V0lSSCHE6Wow0MeqhtIfCsEO6z0lZsYL5/1Pgzj/fDC9Gsyinuc9ierbY+/9f3ksNcIPuIc0KxEZGmapAdkxNHfz9lzFj3Or/H8c4FQBiu5FCDaCsihPPM2ABqtOX2SxuWq9mjj6r3/Wu67r29fSqzyGyzoieW31TnG4L49R3yl+K07h7ZNjTRJCLBV86lyzuhxc71WRRoCuVLf2DcpxCHzzuCewaTWxY6j8cI8z33Mi5R3zgdBx3ckqKpRvxPFyikfyQJvTWYCkuLDg6csEkAswAcfjhRaxksOp1KaW05UrxXx35r43o44LpdLGn2O5h+yzemfO09bI9DUM0668qxSJfryjvjXUf5J/C70jK29JiTqbPHmAvT2ebF96WnIPtplWrthFZpVbg7TbK5fDKTOHNwxWQ7atVpy3/ktLOmmaxxw0MDwBao9GLXVvdrFh/+a7z8lgfBAFASGYlM9W5efPgO7PEdCFMmNTc/xvVYC7mjb2qlBdr5gC7nhYyQH2lP3oA/aPboO0EdNfINxgdQOYZa0tnFljZ7KaSAPmxXTXBWO/pAFqZ3pq786j9VZK9zQnWL0HfCbvdXDozsdUw24qjMorGxgwcicWSyubVwz1OCdBlD6BrTeEnJqGi51g15YMlQd/digmAEWNBg+tlZ6nwPMKqFRC4Nw9Sodaae+GG3zG60Jb5oVeEBADEt5srnF/LN0vOeiRAVk2KSicRQkCtnT+ZGZ3e3zI1cwKi/dEBZtrFbNYl0TjirANwPHzYxxhpAGg5q7XrPjQPAlKnrO8FpSVyqIYAuyu5ggQApAkZuoA6DjX0IRNX1Kkm4pnM6VmBuofOLXQm/Y7uhLTTaZYJOQLs3zmwc7GAzcDZR43hCuwvuqVXE8CxcD0F4UUWagCFUw+5eHU3RyYARqVo4gWTAof4Qr+7YyUHCQCI70quqEzwBZxF23ShZimPTJxiUe5qXvr90EpLtGtxdajgt+MLbCg5vi8AZvYLNNrmgcXbDwCIycL5wPKmgSUA3GIdbtIKAE6juDIjFkhQDQHiuzhXKBkApH/tSJz07AYUJ5ht3kEeZtTSz7oz3CGEFc1Z9rh4pdvEplZSh2OcsocHU7gOuB0SpEmdp/ll3Q8QoDMOnSSDHG4gFnRAJVYC6jxISrUFNesbwMOFXhlI1vVAkwgAxM8lV8z3buM7/jSnZtxjWCT19vxHrZ48ieS1/zlUkhFCKPyjTZ5K7U+NmFuCEzYSrO5N0joUx6qCuDvc0cfn9wCsYgCmq6PgwlZqJkqxq0jwGyTIPfQy0mso+daxVuG754u5TYr/L3DJiA4CeTueaj7vZW66jX9J7CvQgDlSl6uJkDBdiO9GpSNphZ1+gxIbPyQAFCtMEjdsBd5csB+4xdYUAFKzPTBn0hFmkmoCQEACW8p5ChIAxrCMPONJApbtRlk3KFJIEYo2U1epa3H8OudUx9yyN28qlvbhfxIhAdR92kaYsNJAH4dS5PENKAFoJMMUMWh/mS4iA/Zt2k4N6AA+r4eVXgqAZYuHupyCNdDE72AYYo7Z8syZzNHL3aMXalFzLSxZKH7KXVCu1d8by5lnKQ51tWHWWSa1+MBzwaJATTqadSgejmbmjbQzoMFHBYCew5dOQjoAoqskgMJ0h47VQavHmZdrqq//u+S5F+em4vnK650e8rUm01+Zycr8t9fVIX46tZDDIE8fYGegN9LqEgqsrOOgO1a6JrpixXFBQIaJq0ZXoWKQ4tmqi+wAWWkUIsiYwTwAvq0DYkzOGkCv4NcpG9GQEpKStqp3/fq8ybOmqz693dBDF10LW4pWz5fV7vtphXNddAdGtI6qHdiimFGtAMxB6xSiggXVCvMVTqz7zcIsxZzCJFAKpk6PD5akBwG+qWssM0qAaYc9604y2mBZnaua+i11zfLL6/zPrDdPQ+rpvWQ1w3qnsdM0chOrt83Kss/yOmuooedKr8LcUP0qwOIiVYuEqq+XjHUzp1Y/0SR315orBK0fZm6bvnVSkgC+v0tiFQPROs2cdYWgJcCWpml8bUpvNcdzrk1NvFc9Az+dpYiMTRiDoFzSXN3I0q4JHpmDy3RUelN9Kp+9yyDMJMzGMzSTebQ+vcWEgAvrTTtlJBY6pZmNJUECwsGribMkEFt0+rxyYARYqfJs36X9p3Vtm/yt9lBvZ19346zL14jewOSEz62MqllTpxPFsFrJodqEaKZ8ci5hwtK7wThAumLqKNDeUKeg5JDEqbXZD6TRaADCwRvlaQNYXaTD+6w8KJAB1VvlOVut97A/dbRJPR9hppf6qU6g1tc5Jxvi84bxZEmLaA24ydM7Fd72HnVNp4xchTr01NfdpAQg/XuKNu2MJJZDSfL8eMxapYLQSQC2rWtwSmV4igPNvH4SdqhQPVWe1xG0WRtpuj3+LP0i95oz0XUd2y9eVZnXIkU3w8fChQk3AAtevzGyWbEtgTiNvl8Aq5jDWRYlDW3aCW4ag7EGvc2seLmAKdw7cOMCrpWd567pbHAA/aPn9YnAHnh1Tprr81z17fL2/f03c5tuoh/l2u5EnzYy8pfxeq6Phdh6MWLw/JAEU29PmAedaYFhcIo1GmeY4MDTNe1IlGk+y5a1AGgYbBpg9gauj7vIUry4YyUtt2fdGJSGqc7l3DzWWf7LHO/tXlVf4r/+B+1YrLhkDrFtSOHmMeygF4Uy1p4oiAVCaldkPw8KzPJ6ucd83Y8SVgmqSp9Sd1QSzIpnnQJg5VCfiwQA0w6yk2fiTjFjSLdVOetCEN4ASlVOnL2aiaVNx32YLn2Ln/W+ZSTm+htcQyIN1s+eCMJaF0vkYL3qVeiygPNYdfBl3fvGO6U9OPp7LxcpgUJ6IykarWuFA6qJJ+QjaDQ7A87KWksggdLU1Hie5RbXeqS4tdEkWWTqpfuESnZN+fF/DlZkOZ4Olvq035XhrpBe3c7iCbojO118ommEmn+lRUOCS+KJPHRd67GNnde7Pdg2P7xCoQCig2vs441NxZFHEmelGUkASutSCs/0TfquY0nN/jWx7rJ7QAoXqicn/Ln+iM41i1z3mXewbD6cBLSyF52GKUrKlUuAyYys14ZMaX+Uv1goWdwXNSX6x8VPm1ASFdMXazHILEo3/PdVJY4//WdS+vSpA66tjaIsoCywNdWrW1VKKXtk7ktUmufxfnH/hcqai4+XH1/GQc7z+Fyfq91+/eWeJ/mPucSysgi23zTh2/3Av+BMhUk2oHnt2zsBYutvtPxv+BXlIZdu1n7s81mVTXPWGEexIXFmDN945k9/opul4psfZwC+ryNCc7VoiMzzutf14Am25PR15pzds7vv6+23tDXvzbp5PRXiaoqujIK5auvp5eVhp+ksbZc3OIoapkYneinoTV9ONTg6F71XbrtiKZFZ545gd9VeOi1c2AwsfuauhrPW6z1B4geymaKq64v34eH0vDQBvq+DkEtkD7DdIa8UoBlU1Wtrlk5qvm6uaPuvb8sTpo2BPZzztJVtNnDKT2ujXv8Szc5xd2Xgb8NmFGAa+5gLgAijwhKFea0ndED5h9pmd7bVcrZhFE7rpA9GAb6rqXGWwadQCW9lB/01TvCAiG+amfNNVU2lX5rUXku02zHZz7ljKyZWsIavxXikslRvjDfva5kBMLL5B9QUV9qTIMrcBzHmpwO+QDJt+KYSK601CHeXAEdtO+9awQG+rWXqtodWB8h7ReA9aGOmSme7p9v9+N46JZPldfg9p6JkY+rs1TwnWuGNT/bm5ZdQDzU5HF0pUwtg7Impn+wbZlrrzYBenQU3YrEOirn2K0vmPwCxMY2znugAwquDcbJpXhDhP0gCGpNpppWn6xR50ydZc6bmfF5PLkTocSE0hbXDgtay2lwExLB1oem/khpgKWubmYObIhYIzYk6EnXPYDRKRzdQF5meqv4aggIa7piQAKajpQNO5Io0/5KIA1CbpZYk55HXOr26p1muN7GTratu7taFLhqMkunWM483qU2+Aat1ew7UJdnAGHIYqpB2cTsgWmkAw753AwKzXhI81Gw3K6lbJ2o5BraZI3FiVv9Cchm/xkANN+OmRTE/T/n9ni2739qUE13cnsfvtlZTOykH50+LzS37g8NmFAdugfBLKLpl/Op0Yib0wOPFA9dtZgTgfYr6QAKAM6lKiFbnQSQAupdr5ClKUxe8QLbvV06CFpipmT5n2z1PaM+/Lc4ubOp5pvD1nURRzs7fuPSp26n1BVMSyE/NPmw3QTCXNgH4OnueAKN0HBgd9tz3/w8AKdHBwy0CupuddTN5q4hkt+aVdjAoU8zXhqTz+63nu0Y8z71dlq6Nfa4H10GaLhZnp2CTDnT1ZEU1BV90HOY8cBxD5BzMKzpdU+9C2pCmXBlFPIxv7BecRM/P9kKRABMAKLKrqXZzuCtIss+0FEr0z2/0j7Pb2HpUIfxq5NzR/j/rhugmWx6yLVhZIVje+TtzL2Z0SDwVE/U8mtXUFZKq4EMomF9vGzWkFykEkV2pOo9V2TmAr3idDSiUtQc0AK6dqbcBBMArwC2Q7EXO6YzZ9khn/ftsjrM/RoaqmsB7DlWPkfmUj6odY61HZQz2klaiZ5JHV8xBUJmvLzgcXptd8m4Shbo5YakzsTX1E6n6P78S4RNPnIDEywzvAJ6RIcsUM1i17MS/M+cAJWuehI6UtE26dd+2PN48xdDr8iT6x3BcDLVsF5MtgkE1/0YwQ7DxkDrVkUla8/iwJrhpHNMw2SwIyKcC3ra4aTqhQgnQspctnqmdl9YBVQL7+oq2EIYIL2EA3QfnFIxcPP8+1lvjafODDvMLwE1sMYvUt8V2NIyF16MXgPXq1WHyeMHudKHpAO9CJIZvV0zDMkwDtM1uM329aegliP5drwOeqQFpDojA8l/zQELtPTCAzVM5T3L80nflhzXep5p1qRO+DVsyDRsqmT/merOwJj9GD7Ql5dOMRAQbiNFdPZssRTdqH6zvkWoUADpGa8H8urd1iZ8AwDHUcb4GT2dnUwAATNAEAAAAAACXcR+RDwAAAPDLg+YsVlddd3VcUk5naHhWXFlZV1FrbFxZd3tdYF1YW1pPSkxPVFlcXVZdXVtcWV+OlSbaaNMybHev+/kHPVIkwhgm16OLhbTPf3lS9LHZY4p2K9NnVSlmbSTj6z1abKzjYnYA30WrMl4TIDWuXHk1MnsAumZuOQCvY1Ql2xY/gAAOUAZPAH6rKoOqyAbtpXkNkehA6ySxABAMMuuMdo2n97Wz1p4cE7odB+bafgqT43706hX3RX15Uwsc0aNmMALYb6PfGDTbgcq5TTV0kzrT2pKqaTi/OPBp6lT0AnKtYHmMYFhMB/ySPgk9vEQn0CUAKlokk/ltvO3TfsdI6y09xbw5Hqx/ztJxbBR7+tiilZPV3o1Mh42ISUf1c8C0rjlwG7eBC3siC6UrV74Yv1lXNF0ftRjQoUxTAIarlJiWMJQls+19qzk9pYXrF4V7X+7Mt0fv3bn3OQzHzPOXeV0L9bDty+601+idg83fbPYsJPba53YiSO3gaMNCOZjb6QCVmMeO3T98DkA+h5xXcudzRGK+lwlBNSfuN0m03nrq+x+nvn8lTFkvSo6vhDwa8cEAvq9dyUuh1BUYnL3YNJcCmNVySkuqR91jW/dYfnHvv/mrQGo+9OGq2VllXquco38K3zosbWO2URrXasb6qWg2snsfscTEQ57L/r0oCQKan0LYuQp92afB+PIzzqZ7dYT5d28JKapd0uPCKtHktvckKlV2feYExqEbZxQRw2HT3GLOOqQgDuKnpvms9yZrryfmuCaXp9MUwmXMH9OKVRtNCqmEV/tcPWoUhTVdMbhgeDL10LWygxpfCGoHVXtdgx0S0xMoVRptrdFt86D69OxQxQPCk1vO2JBLBIN7BeME1OIrV5t3Wdr2flypZ/2pTFV09ndZdYLy1jT6fX5vpCGHwz5A6lXsHlPIDtVO764ArTdP716sV4AerZBMqI6qhtMx1AQAwnsbZg9xgHUdi18L6YCq1iKb1PbZXPMsbXtvqioLW9Td/VxJJ44cbxyAzzkD2rZnApr8WEbDQVUzMCEgjd2OIBRROWZQT981l4AHi6UAvnmL8RRxpbiVDmdeaYcKUFVznrP8nvX8nqPJJ2+vdameY3CzQclm5s5oNo2E8dQDbfVSA0+bSCXbx36BK/vtrCxat62cSWUl7HvNd6jhT92ggxUFBWfvz74xmHLsP+TYF/vf8B2hAMK9CzglMgs218l9ZYQPAGAB88kzS9Za7/H0kS/F2TRNw6SUzFOR5pRb9XGnLdgbJn8fsdNdx4H1p/axMgTQ6nw6Tk0J6Dg1JYAV++NjamoyNVWZKlaZKF7hlO9/tP59DJJhakr424QAtsUJOEuKAEteCRBeSDCjVUqsZLNv+Uy+1vymIjMMzy/PdESc3dacdPg6+0JyypqhX523jqEusZUwfYnBQDE6H4omnVf8ipQStNuuYCkslEKidwlZS7vaQnwJPbAJIa2X8kPzmrxePzfQxdWwHg6LVY/OtVxAb/0Btr0BjHEzyE46mt81YHVag9LWmFmTetdS7tvN01uPUnMYbDQZesutlXE9sfWZWDSGKufYAJ9Pt6OTQBCvN4NUpGlRPV13CuwMJfllXvoDEOzkxLiqgQeuuwH5qMe4gIj4KtEGfUOJGADY7aw7r0mec1PHErGHVJGxbBPSumxZjc4pGZPhvuiOErHQSDz0vMRfwIdNlODecaAUjBMTuA+8ZS8QhHrtN3MuTQGAQyck7A7FBLKvCfWEtz21CjjSC/lfAy+Np5latJb0n2ZcWarUtOwlA7m7c2CDileyRBWvq8E9MVDecgPsj0FZCTsTUL8/NjWU3qoAtUJkxdkXiGrXV700ALxtA/w1axoSrqeBOsPbmIuVrN44/wLQCyxtmZbM495sb61r20d6dPw5BgjaBr43GVZ9NhZLC2vRgYTsJQsaML5SYNAGLB6tVsFNgLp7jFZQMkR3376FHwAAfZcN/jsARgCql3uwe0FfoGe9z8oazh2UJl1qHvflS217ZOutzo2vG84D4nXygSzhLlEYwg9P6CRkgJ4tueaRtoH3rASWlVddA85NoJ5uzQkf5nBucAkgjFBY4FIp8QCed6Pza4O84KhoyZ7XOnnLJZaZqrZttdn5PtkT0ydFKzwx98AqD1nvPkmdUh7U7ysdcwQwFJC7YVEDzxK5aE4EQXaA9k0Ac9WrigTgQ9fRwUySpbvCLt2wt3V6bp+VHDITsHNeZSnrb731Kdve/TxvZ/4Kolum2hwz7qRTqZ6z7nlQaxHvFJC7GdOrbCr4RkpTpYYsChXh8wP5WmPcnrNaaOgAnyiWY08fbrRKMbi1joMVqVvIR4Y62fpGAIKdreBqJtrAA975I9EUUVE9UFSV5BNtH9a6T/PG2jS3XJaP0iGz2qlwivmp8lwtupagZbmSjFMit3IATZ43uxyOn5jdY23KNw4YJUpVBwDt1r/Nr6anadX5rpTtx/F1ruRwW9SKbDqgXdqlAIKfaR9U12JgdGdBoHzKlSV+UdNni/ei/ip9fTMfRZcfoSayTWhd9SQE4rmj1L+qK63EGJRKgTXZmitdompIABcrob+VSgirCCcBu/siNF3Xa1Dn1wCtdR2YNrABdpPQB8XVBeQ9tEEnkcxz5VqvOvvT86b96E95jdp1tj6mIdzJqZfOeWVeqhBf25kN4ZYgS5uW810VoKTZohQ7JYdtfNKnwDaJYvRFMA7XH42jyMmnxqJWdAGCp8zriQmBEQ8VlkSw08spLUV9/z6r5//7p/uxVE/zbGxI5+oU05O8bnFT3U6vyuFmpKgDOjGvRIB6UmSjrBG8j6DZH4rqkgV4/2xOAmMx0+P98hsrDK3tCmOe9dC1PXb3f//1Xsoj4xTmSlc6/sr/mnN2+d8HAL6nAwYADckuOau+jAZY2Ol5rJRS+5LO/i6y9rr+ebvc1VJC+QT5PG2f5sjjURvfRxemwlw1XeO6xMjMVGT7O+0BZGJ9SJ4GQeGSglVfnzEuaGDeBXsGm6L6ZltVLRI2ye11PueugCsSeTxJMufRBcNtVu42+0KoP7SGBsKns9YSkKBLzkoT/gXOGVoAFLn6RUprdx5fWjTfK63c16afYDb9N4zJlM8V46cLy+cJJOfnPHzs/kWu4C7BCKjrPLQmBqgdaozTVMPYzdAaWkZHNCXRElP/jjmmCr6fa+lm1qoRo9d/pZwEgvmUZ/o+cS1znku3xrz32JzCrBg7vPX8GA89VHXamETfvTCAYYACIcxNQ6SRVU+gb1oyBUUohrVDPELdYEhcyouyk8p7TQEKxfOa+Iigd3aQAMKVg/B2J0ypWvJrnGDAVpTrrHOb55j0xGy/f75xinln+/ziEtNA25wN2xvT1p7rT87HdtdM8SQk7wEydcLLJQ4X2JsmdMrXRQe6KVmmxl9aa2V1Y0wwS+9llAOfAMKfHfbQNBQweEXbgkCHuK1cry/N90z2lpjsKKo5PmA4zcucD+Mb7dJNoXsRGczgIyJaFZpsOFE8tJvWGlwe9LlSeoD3cxbZ/X7PnkIhhp8Aua23O51UKADCoaP04XZRGkmjf42xQA9K2hZtpX15Ng91/pamfjGmhyo7X4ftvUGqYBt8yBwKTheCSNCstM2Bxc6GgZ6N8QB0uduf9fUZgEIn5zle5wqJGA01gI2zG6uXHEYBwpOz9ki6EMm60vwCeCCJdVr0ucW71n6//+V7yU5V6Iyuy1YOOxOSmWL5197TpYLLPKJ3J4Nhh10SFG0v2EAVyo9pilX3gMLbM2B30SKLD6EDwFjbYPV5AKkAuncD9hN3BbKuxa+sWUagh62DtMTbLjNP5PcZx75QRgrfEwn43qsRtRd5qXHPsTIeDdBcQ95N3EiT2tew2FrxlnI5+YUJtcX6smIQYwcABbpxA/hJcVGQq1rkvNYBJGMFOcNUe0XfP3vj+6Yk8Sf9U4ZOOhqk/hFGiaKPCVILBIhBIFjJWIgY60IxwRQW7EXSb7nq4QoSwYEGsn8d8gnFFWxK8YpizwTJZKuu15p/lcV2RaoGBZwttyVMuuhCBurwrjEAzkqOwZAm1KLIq12dqgZoL7kR9xhtmmil0fF0Dc+KHALyAK6Pg7IlfRn2SP5nJHzJ1KrMkv7HtrXXs16V0ROmiT8FiLAm5cZ4gHdgAozQ4fBsY8mOHc5X1WC/UVeuZ0hKmqyjFdefVkbDvAZebi31VA6ihw1rFFcqaLFfwQGJUzIzk7lsXZomZf9uWSq5F8eHWkZ6i1Rg6Z5Xd7jwVHoPAER88sW6HaAQ+4uFMqWtBlx+rWr5UAcgZ/f3V24lAAIqjkIoKgCinymXcZlit5QcvPMaoBwC8c2smdMvS3o6R/48l2W50dAQ1ygB1Ux0b8jkFK7M7/KWok4dI2DFF5C85ELISOBvcKcfu144YCqUNFV7Sm6nfqmEAvSBo0uUCZafDAzbdD9A3q9IoJByiG9mYfm9UiObI7fk/zYZbejHhzybJ/PcVnu/sbaCUjU+d40vKuBXQ63AMa3pBva8o2aEHQaKg0OuWXpwoBeXTqnPKLdXEYBPvFNShg4LkqEKK2iFDn3uqFcNdJBlAoCBWZVZiM9n+edZc5VoKvFrx8FIWcTk2Lb8qr/HTJ9QhNiOmBBmjhO042vSIBRpIX0vglczCTK715iFwBy5wrhzKYJxQii4b4VSp6E7fp0ESz3Zc7c42eE5Pxjq4B1imql1VLWp3JZSWbhdR0ZWl2EpNFVqg5tV3neX9sDipjlHaroZj5yWnUuYYJ7vCFHavDni1EUT+293n5MtADSg62PAjQFymYyS+OK+ztbi5n4NDdpgZaS6WohzRt2NZm3qPYNZDJ1ix6Tbu4U8rt5URBR3YhgnCgI7IncNb8lSRxLdHsMgrUY5L5otsz9tlt7YUGVlXMkOc06EozuAWxI6xwRemRhT8TD65N4l+6HzUCIa1AU2zcKsNuX3FBFTfnmTtgoZu5+TvJIOxy5RrMyOYxk9tjLnSjf+RyIa5tyRXGAC0KxCdL8LNE8pA9TJfKsr3r54GJcA2i8btTlkoQNOnVTq8WBR+7qm6Sf3jL7Lo0YveCABBLNAuCbtuZl9rZSeVP2qWaxmklpL/9RrXIxLi1Yf1GNRJxBiDijV6Qe9TtFVMKuLIKND6nZswgV9ioKNTTQFYYFmkfAdUqWgTarTopgb1S/PUBIooEp2rvSKzqJZ1dZFyxH6iSm5pu3qbB/q4rXKsIXVa5Jyn4lOCa46pHoggtbWE9YHVmsI3VaLegR+xfLXmDFYYHqSQkYBmIHpSKFGnw9Gi1CbqaIb6GPx6DQMS5xBnQC4dSq13Jbu/Ef45aMsnqy7a3qebV4ObHCWJ1OkyPQtAl05VqJD22uDB40xUHswk0w0u8d4no2jKJBBrbpHAUDH/S8VTFxuAUJ3qFYxFwx0fB59nk6LGpSGWHKlHJN9p7jeas7qWsw55JTDRpjvxXp7F7RB0qRlgBH6sS5nHaTojKzfnV5ZAOdJadjVt9/3kxaSNdPx2YCRM2uv2PZmCcA3iKkjnXkAT2dnUwAATCgFAAAAAACXcR+REAAAALYzv5IseHB2WVVdWG90Z3NaXHF8XFxfWlZTZ3BbXl1iY1VTb3lhYFdTU2hzbmBVZ2hSjTYDNxtYCo9OOc/iqRilXc8ozcQnT9l7/Csi+5Xqob52R/F2FnWcayhloWWXQbmP69PkiAXCCa9GmjKItZ/xbmmZ+k67NTWpGxesENTbCBiRvVuBfUN8V3swobjkt6w6bl9YSLV+xGrhLyo+bkQXrNfj95oIwANGm9mb0S5uoAMeL1MhRVIFOz0v3ILrPJcsy6z3z2zdkXWKd7FzqAwr3LyoQ9bsUIodahJBTuno/gv8qNIfrXIGCUvZQO+XCkTSdvx2wxflS7FIdpHa+UMfdcDRm3Uk1BYEdUdd1/cTV4Z/n53GvigARrMFNUnQmwbze7xkxdAFnWAvnNJZSdz2JR2/1Xz/NHGNUAxZ+CJaQb6YZF5upuarAh9jTFPNYBnafjWMCQoLpGa3BtTPkQrtB/SkIbtGnakzgPBBr68f7TIca+WoB/QpCqwJxrinkENo3OeZ+m5VMBeUPl9VB06z2VAtHRxIT95Fp+mnDACADWxqKrWtnZsun7arOdoqAX9qXR3P3Y4TQR96DyvxUJunGMSrZpV+N1L41hSTEuZvm7Qew9fGWsY+NytQ0x2zCvy+V3TKKg4BTr++FAYu/pLWVuc9utRVSgj2Zlwu1tvTtNPGZJE5pZFEVhWCYlKkXwaCPeE9kZBEjPTa5vjA7O4mDPThougzQWUOs7WmpOLwCjyIuo2Pli98hih0ADLBdaJuUfUV6cq60HZEnGgAcGDLkvLkzZpbl88xk67R5mukgpelXymY4jYAH7ZEASs1uAsCqclNKX4Aclt1tBSpstwEsFMrDdEdqU+ZsyWtPIHuQiyf6Q4aNSUaAC65PWcexuMBhB7aQkgpsJmm4netp+7b1vxb7dBhZj8y7dBJDj4EOFXd/B5PNtUNrUguRiYT5CXIwguCTIuzTFdNrBTKjRW3u6jTdBWm5gEb5DrxIXjpa0xej9oDF5VGxPzQd+MvgUB8el5mnIOY+/9K6941TX3OTF3cHekU4qZSEv4fzcLPlgzzVDDcqWVK2W+YZyQjVh3+IgyRL1suulYUYn91Of6rf9H8/xUOnRwiWlNalWEi0+T65XLOJj9kmBTOFZm6Zg9GkbV1KcM1ATxeerIsiyB+/CyFF0Ys/+zK4s3zyr3lHDFXzbe9Q6lV+g9IExQXqx9aScpGJ28MM67HQd6I5halRTjPgrBUpxdntjb65ZNcR2vp4VQOhIQrHnELf4tm29y5NNnECumjmsrnoA+cKYUP8yncH1a70pgyHXEGPKrsCBwoWdOXYjLt+Tzreua3lLVRWUxpR7b+GXsyV4PR48n2Ecuf0iORkmSXdzV4ntAJDr9YhzpZNUdwmsKpykeg+W4SvyzQLd3W6oZbYmAZYwUadRp6//113PkUSBNGvTERLfV6qW4RkTMPbUTUDvE7YyV+Ul/Sp9riSvlafqLSj1sDV0Bq10WX5aTcxyZnAUHr9SCcsImqBEsVDzuRAXcWR4Hq8mlVF2S7xdx0IfhEr7A/RLxeZJO9tGYssNnuQ7Yr4qu/f2Vnfp6dCyE6S1d0LsG9wYRT87e7kjpD0w/qa469LfLEcmz1PLPcj1oq2S8EaGfQ3UwHfzeGTKa4Dvt5QwIMri4COhRd5NNxouZc6A9iUjdagE7txgEq8MWJoQuGdvXQSdB04RIAJsH91OHDwauXR3jQx2I2OEbLY0Ucy3bL9jP9bykxRp49+EhzIbjWo9dpbENR5CyTa2SmBhm2SBqMhgearqCwuyidDdF6x+42s3KksHJFTNOQqYExklyyLT0eSAA+qxUxMbx6t0VVnKF7aW0mMKPPWVVJKuu3aPK1WSKXGr0h71T3yiUnPG/S91audr9caB2P0NOsf6C3/pcmBwgZ3KdNutFKlkb4pySnKKto45Zr8Maheb7sjL1GEbZV8CLnYueKr9KyHHLmae3pxUcJElbDhQXNSwrSiUdV9P5Kr1CdPpQZfdL06bkntzn+VNX0+/fR0+4wDJG2z52Ke6Prlvdm9cDl1gFJXjmmtrIr0UMTKrfWpWwP8DZuRhPtw4jTXVHEz65Tz5mXY3AgE/g4eSCoNhK74eiRk5tvIIk5pDXbA0nlsG5SjPyCYAJewTKraBWY8OiUyCv0I6leq0pd0UzzJrK+mbKOOU2FeedicztQj3ccrXQTcwT9xluIhVm1ffZnWqzM38n8WiMg4QpgXI3hiV0NSuKqlkeFdfphGi6ZGENZ5zq5BFKZdaYu1d2VJbbfQ8m/LGCYLxbORPrV03xNyWPxMQ4Rx2KaojBvHb5fMu3dbZ0DYplgaXFPN9lkbJIkewrJVaH80w1B9h2HuiTIpJ5yfbbL1ZDFdE8AbxYrhNkAVqM1xhE86GWaePkeva6OIrpjj29yJp5Y7v1vuC0clwFzTv31ttdzdhdRpIuLawxndBN7NxZLmRSlpwPsijOo/gNIZp06GGbaDRhgWphNIxZFZatgDAQFBpCRI0aMOAFepTWSh/ZD+1zciR8vaVEKTTLFNwtLZOlsU99yZOpUEXAiDqrIPVntFjuYP6ihCo/FfKa76bDHvrTRnCtA0cwfhiz1xOiDOwMZWsS5WFi9/B8iABOcfRa7EyRamwVil+A3B6+ko/uizz7AWtQYQCCpR0jOxHvL5humKSUBkTPFJ6p1VpI3JChyCQOt42pjJX4JEjRsj7WjzUl72BrGM2BEFxbbpsgJZEA2lVCK3c/1AVaXGahr9fToKelmHn2W4zUrYJ6bnElZU1wv7z/Ul6AxF7iO2M9AkQ7mgZ/fgtIn56sI4lO4+BTAxBGXBJukrEBpdTei081+trJPpiOQKSdTsTgBRqsZmZh8uoHlu1iJPOhADQCY59RSeFKxzJcnX/sPzSRNot7wXGncRSdz2GlXsicq0bDAmGHTR7S69G9/NyWtO8c9Ln0f67FezpYD5urWXzCZI+Duz5l0YnflQiBniMkkJSDB6qKiAFK9TGAYCKBzn/clBZoASkvJUpLrd0/rMk+bp5a96SGj66rn87eFHVsHnUmh/AyyrSei65mw0Y6uxG6I9PIlQabzRi/aglZrchjHOY25usWL0KBETRgK+pjSZ25QF7TmVHho03bJTv69Tncxl9uCeAA2x1gAcyUgO+/pFQDats2lqWmaN5psX9fvH+cti9t782yQde24I7sod4iZ+cu8Oxs6etpPYYgpuN5BGpHMVyYgFlWJRTp0RZiLrzsVZeakt28Fg+1VVvs5Yg4SMsU1A+kSFLJzz0s5JthmyVOTI9xjuX3xrRXLMKoqu85wKlTWus7R9jP7Qp9FnFj/nw+pz2eMWYpNLym4zeaCcWI5gPBokNPbdjqgWzw1c/Z4fQSOJhpH/TRG2OxkA06xBVVbmhAQfnRXPqRwULKY8mS6M3pNcz1Xbe1WZZ+5MDmr3JyOw/OjPiwpeEwc8Dk+gSb+DX8SMQBfRyKBi96IqUNzgVWSnA/85QfcfAdkAyGxaL9JViHz5mGtAU610ZobQIEu+9zqEFxwEF4DYF5TOfr/8f2afG2//JDtbl8aVeLB9Zioha1gTc7Ojz4uOA1Jrf3/dYStxh+AIn6TGZDI04hHr85fBiX2tKLtkFhUi57UkRjQj3YKG4u/xiAJOrMFNidgBpZPI/qm9jwOQwJgEB5LuSftkvZMNw3fUoukMhyIUqQr+z6gk70cVVVDNQ0XFrn6ePYaz875+Rx68BuDglhj1zPgvCchBHR++5UIm9jFnmO04YJXwLTR+00+CjoAPp8a6SZmIljeUyM1aj1QcshV88v7d6vcu5459Rh6+ajZ4k7JbvmIXAXfnaIivYDhpcdvmKn0fAqAhwZX7VDDQfF12A9l13DIaLQ07hTkrNGb6SYHADaJVtAaV0IKDO6h7qQOmmRvgzLv9ixNVt9MuifqIibpX+vxoU8n+Ax2oA8yncoMCdT1GQ10jNjKAvz5MYDANOYUCnObJ2ywk6CNW3OQnjXAHtEBGmk9r0bzUjRMjB+qDC2WbLFAa1YS72tdf4vm15Jl6qHln1nLOHVYN0UEXgmvKEQ3GfovigPT0T2hRUAbXBj0ljkLkBhCHaVwAvHfuaF2bqopXGhLmsp+5ccEV0r9FleLc9Tr+OUxjm+toVRyLDABFn8XvE6KVEuWhg/vJio27POFflZEu+bdVcnzzbrrcH2uJDbdHkZPka5pHk4l8popy+xtM/fWL1bk5rodnzMjxRd18QwxKaxqMYlelvt8+HQDbM4yG1pl9Z/OgRDKwS/XfLySpfWX3yV3BHVfZWg0/orsSCx8Y2kdDjqFE08jQkechYf3n5KB5knJVZspdH2sV978j+bqhin4G5yqmM8nhLJc55L9bSR/GpXJYryEJaSEYafTZkXIBscOQVOS+YogZKCUx7kedrbOWJeObMh5syIai0yFEqSxhwMqff1CBeAsTB/KlwSHYD9uAgCghqKor/vfI7Xrsnbv/HHHJCRjc3CcBY9BXscwsB/zOlUVVz0X9u7Mo4gbGLAVM6V60qALJOZ01gTbJWgvpVHzRlQBoxbO0z1hsWGcqQEqgQXVDWrO/IjdGUr3/ygVgWM7HgCAaIoUz989afLKm5SwIKAEindfRVFg2L5MvihzQp6/yCbKlUIxnMIaqCYM93lMPe7nLTA1Txwiv8GPbtBFNzX0CAkie31qQmgKJytzwvvulwsBDbalmjgqq71vat3ziNqrTdht5eB6hp+iT+O4quNJMN/JJibgPQcSSh+LmZQ0mcIK7zAliUJMVdNgVJQSJJ9GjKVMACJ9FTVhDmzXyFBP0K1/SEeT7KqFDm5PszfrEj3zMN+qE/t7bFzGUFhdxnHyAxtYELbwxFdAMXHNiGIlRWeB7252kCAzDGNCtfI1c8Yjotx6HxMADoWrxESaMZaB0UOnf9U5SCi5Ai+zRH3v2mWrdMs4njFs+lG0MiIjNna3gBg8F1AA/EtYDVB9cwhMM8w9KugUdacIXSnI6DZh8Lf9w2XZz9GHGH5Mrh8j0XGkRGoqpuA++jbaq003OgC+rbMCCTrogKdtKwMwm8+6lJwvrvx9t/qf/+5f3TxMQ/Wdevu09azeWiapSokFdZdkkq2hJV/IDmZhCLZzQIgODsjF2CD1L5RyjN/SsDfrmKHu69JpLyYlLsSP+vcZukSWM3WXU2FNzqk6TdRUZM21LxUAxqk7rxSAsgVnkZJLA0qrLKNk011r9uvON37f9WLzstDJSZQb+yNFGtj2D6ych8QRhTUglrYtqwWFAoGlVc4Qx/7k7Esrrp5DlSomDUb3RW5cC3FzQ3uL2GxixcILKrhYvS0KUsVk/KKl2PR6nQS+n0u0WtTAFtZn5Uh3mTCr5Zzb3tOZtc1W+e0WaxQJ/EJFvJNNN847Z6hmmfwtLici5xFrVVZvLy7yvkccBpSps5Pdc4+ELOMIz/Ts9uAlUAL2M8zwADDPibXozbEuDQDGh3vvLAAHy/nPSODMWq501bdqba/fn3RMDT3dRrSOPHB8sbgJ0cjDoyQDZvWA2HDiGE3bwWZqRw0ob7eDYTEPFEzg6WXRlXWfgF51zFe4TSZtBbuiwoWHvI0mdSG0vrMCzkCba9XFwpcu+3fnbZvV+GSDDwXiNYBKsdTb9b6sFfe0qfWXrMtIkICNh16eSWnhiLX705VZ4hDvp2N5b44YArnJQR20wYUyY74vU1vl8+/fL1kxtAcQ9x+IAbqfhyrJVfMN+id7XgMB6sLqaoEB4KHK5Ha/NHtKq6erbV2l9vZGNlI7FUlmP4gMlvqMP79im/hp70wFc8dUcP+YAOiPmc9cvnrxsdSxHPwglE0AHIn7BUNEx7pLrUzAA3R1cmpFPKJ1T2dnUwAATIAFAAAAAACXcR+REQAAAADc8MMsW1xaXXRzYGJTVl5qd29cV1trd3ZdWltUWGZnV15ecW9ZVVdfWVpSVl5scFi2n6c+uNoyEPGgOysagUrTMB8okrO8/mklT6Z+xyW24Vh1JyfZAxv3ilOdwxC9GUXd/e8FgGzUe80N3E2KQyNssCSZMAY2SwdAZvYzR3729dhSTkMAb6yu6hMAwqfnnlYudBuw9orzrx3JgwYlA0/1mNRObdlc+2K5Nz0XVtSMZSvkB7MXwFuwUBC+xNDBbOiVDSh29bzO/gJQAAq6Xd/J9TWzKbOBVzcalrywdURqoJkj4Cx6HQC6q4crnwYYzkXq/FKYdIBSVbP+Tbc+SzfH+77rVf67rgZJvfGnIAGqgVYRY7jKdOPVQijOPtjSaz/n7OQlHO0CZLNthvlAV7pZ+mK0j64Bpr7cRrZiw50BwAG2j0NOaeQyOee6ZZ2VNSORmHHlxfNavuZZ07a0z8+eDg3m4dJ1pdffP0SrVMPz/nplV/OlS61UPH0tkE/GI+ZivLlU7CNxzVTEFE9i/2XTGG5tGj9E9ngiqKlIACium6X0gAmF7Uyd1zppEENpLFayFNHW5L9sW9LR3L/mFalrW/nAfvRvldZmouruyalzoIrAcsS4Qv2lYJCOn8U9VLYdL/UPv5pFjZ965MUDVuRr02aTvAgmrVf5BX8sdwHh21uKsk5P4gJ/GvnKAP8QgJ6yAKKlgfLiLghMJveKgD0Fe81LKZl659qu0S/d0/TrcZp2Y89yOo2yQ7FtVjYqO+Y9Vq4NcSlZZyD1xgf28sLEkMxKDAYJ6vcnzUCUknvSeHKGeuSLWUs0Wc1gfx37RwhrUnMXFVHHyz+ymJMwXaSz2jS0ZSOeny5K02CATvY/jCtN+F5zWSqlfr52zvS0KW9uxSLXGJgr4Kwmnqt76Kwmdux1z+oie3eemRijV4h1l5fUt9KBBEDimU1cnyXhIXTNRk/Wa+c264qlIwWUUt1WAmjxBgCWmSoqdAMNuj1XwQU0ibUwOKhe7QAAJtc3svPN5decyzu1Xjnz4jkTcVaHSCQN0iUiejjIia3p9LMcjus6FuGZs/tlIosB9OX8ic4/znB90wEQHqUe/BQEUXpDJqNtEtl4AI6XBstwkT0i7vz8GhyWsNlynXKkWNvn38dj6tUwF7je1NQvr4FOEIx0f5mZP2yiRg30MjwL0DoNtVtrwaTdMukZYyiqPMIieG5ohknozGbyoPsChpeCc09zE0tas8v+Eglvj1HL1fm3aa61O9c4r33fO8zjb7yLKOZuKmrBw3wJGKfOPUAuHO4vSoe2iqwDfSy1XmAiYxwd+8koeLHnto2+B14jpAUkMyRypR7AUNHQ4Q56VnM4PPdZ8tTZLSqypb+17bpfdA/2v2VTQURsT8MylNT18fI+ZBuoZVK/yM1aQeCGHyoQgB4IgwM8dJbugtVB1c85dSaM4EyKlTRO6wJc4il3jOgIYqWFAMPEBMxn6PWIQK+21zEeN/PNqHS0tYSpyFMNRx9dyqhnBroHOnSWp/Qe2MSm0xjFxTeZTq3IzTYcqYxHcRc1GlPQOk0t61BelzhFcbq13xanGRG9/PpYzicI8T0DDkB32W0KjrSFBLqtpQPbRWbkT27fsi6lpL7/4P/PV44Pn2eFft45O4pnlXPoYn0zK0W9mXpYzyPbedO6hnRXb6rTS1ovvszaYPl7Eefuvu06fyO4vxbURCebX1FjblS32b+Ot1+1kv6N7fNxZYxe9DP8VBFMLIZ0ql4f0tx6kWUAwqGrQY5GhQN02lc+qaUESenMkmZznfduO7I3a9o5jm6OmO720D2MyZ6m1m0frDylRhTTlzcVOYgqT0StJdEAAbnKDZjkYPLXGPOmMKPXqemHXfMXFxlAV3PKDeV0VVVURZNhUTtHstTcGvQyevoDvp3bzEhAtc7yzutOSJeOvQ2mc6s8X+M976FJ0Qann3R/xCVJXcfmfgpRCG2jeyTm6GWltrqZWiI7bR00jztLTg4zrB3jHjj9Yx52kg6bEk2DnRCFuUhtwg+9MDm+iTNzn4OuQqPyvdJOOCRbqvo967E898Z6T03XOKsyq6/traeWHXMYNisnB5vRvcugJA22nhZCTkPfuVbAgUY3b7Exk6z6RcnbYA3Qhk08l3baefioegDGnzvlPBMoYHJ+BaHCkvnWNo9psvX45p9S/vxmZDl0IWPMnewIUx5nYPXnDSVItD6y0F2bUDP1L7FGr5wG4SpWuRBgYx1fp8B9ZfmuCiL5JHzi7F3n/8sKYEADwqdr4cyGAGSmdFYwQ+VA6YzHCi3PZ/maZ2nTf66+WVYaCgxXlgY21Q8a5mK/4zxgVBS+S2CttubXwXnjx/lggJW3dMsndt9oTYFrzs0FNz3IFOQ1XasE86yfbQIu3ms0HAV9zaKsVavqIQC+uwnyxoGGrcSvddJEACXpS8mSom3f2uLZ1v54t6GqcjzI0/n3aR4SejzBxLvwyHX8c1xr1HXoqeCDaQsvIuN8x6Mg8HWlFLfRiw6KuO7kP6bujBXba7aAUGaLwdIPRJlnjdIlNw5urTfrm2wNW3yx+MMlFvbRAbbDa6upqwKAVyIkg15Skr7MSnHtUld9lufy9d/0WRbczEP0pGP6aowpMl1nYbEGhq2NDXmsbi8HkbTqG1BOrtCmEAPaEZgetRfhPCiQYDcYv7ZQebmUaB3bdrur+pshRJI9RbcrkKCLZgYwpug2A/qvLxvGZgC6m2tpUYGi0Pn5zyT25MVnRGIg0mREav/Nlouny5rJzse6zn3mjMckbWl8FY9TZM+6KLYoo+fhncKUdqIA8ChgAQS1Xf9GY966yRKtdyFhGsGkazG7bQpSwaRFtGGunbM3qEBA188rwcHgpU9IIwChDXS+fVaz59rl7Nd5s0Ytrfb8+WfTeUa3qSqnzKKg6Oy2alMnYy9pQmrthAKQwDNMaWsS0qSVP22wC+rupEa74gdzIADOTAWunaP2MPM0iLv1ndeYxKAnfjA5c2J+s7WzHJlm/TfWO1Pe0fdPNG9T3dTXEJnNinxo7rU72XYUR7Z/7OqzABaGAtj32vV+EJ3QgSzqvbvgPixtWgIFy7ZS6NoBrokb7WbSNKAH+c4rh0QLgZKanPnc2j77tenq+lhmRswB69n69cF001vynbBiOO5at5VMOwIO+MaVT9BHSIkS3Tz/GQCeCewRt0uq0lkSMCnseGoArn9n7T00pSqkOu6rfRAYlColctnzX2+zh+WWIp5+PWVfOWW2c69D67O76hvwMI+kayL4aHud/iJ44KobG/QCuK3Jr+eNOgC8eWa6pKadut2iBoAbXdTtEp6JA3fSvWMAfa17p5QWL1z//EZ/v3etrHvsdvz4Vxdqs7pWd3i8qHR7R9q2QMc/aifkbgv9qS0bogGRO56OugBgkXEquEkxYj0ViStWi5tMMYnrOEyBc4ZIT6zJVJAJ0EMB+sSLBI6ThCvMnkkj3RFXgcASbdM6ABx9CaWk8WbrPTWmS/k1TmueorJa59EubUU7oExWN310DjoQjDA0gePECfVxUiB199u6QH+DgMUfI2OM/fx0dq1ZzSZn6UZfnn17vOQlJ4yIUrgEJHB6j9EqmETBVu53YDgRS66FlZT949b029LWXecSuTo2b8/mA1MG08XK4lLPsmGipAgnis8XrjOh/MohwAlTjoD2dQqdTBY/cI6CeZflTkrODwWzLa5quQBuj4UEy0EAg/crMgE0iZItl7OvTe3zXW3qwnJlfen5VmRVYWy+qWVhsJVk5QnF3ljNf+VgE8TC1bux2WmSQxbUBIilB5OeWMaQldGUo3PiZrFR0xxpyUTFZKqeOeABZpl9AZaDCMvlPXyR9aHogAPAvIVTOBdXpCy7i+lXWYqlEAmY0h28Hp9n0210Z9E0dlZIavIQvExaWlD21HeCIh3GelGFygN89fBaXMwE4AgNCcki0N+Wsdd+AwroALapqrHmoprw29kBj1XOExe/lFJK0TS/NbvyuLJz+UerXY9mTB+nGh2cyK507PjLHg8THUXmzZ0RnowLx55UBtiKOgOxUgsSGzqX/zASF3XW3yY6WDJ0nG8xLEo2pzG/vsqx0M1g3uJusH8upp26UEcAwqVlaWSw6gE9PXhvZRuRKUFvvi48eU7ft9+a3bJsWezfbSJuxgRfJURintz2MMy8AEmncQPLlIadXbews0lvE4wD/BBbuXxIfmSFWKM+dgh2h6IsJ6uLje3cq4onxmLaJpur2YQuy7cqZvq15cIBxp9rYVkxqWopPXlnDcyBz4qpHtny5ss70a/tlc+N2WJQambiFNMdVpce+Vr8Aw09nbVEqXTox9OCy3ARih5fqwLURMBRlHZCzod7iLNN4c0q6P2ExFjnhwHCnXtmFDMDMJ+VMwJAlVrS6/L2x5f9+r69Jq3Nf1IgcsbME+4e05HXwwyYaIhW3ileAZizq2OOIBuNrwFgzFB9+4BHzCNQKLJNZ7h39OIkE2fREnEAwqEb7FzNAVYtOb820gDzZiaxjfQ1teT/Nu3pXNdMWYFjZ66W5n0bUmUJGA8X/aJwg22+ffi6qQEU/v8YAnzRmM85GitRem64YZpn6XVkIXHg6Ya2RN4Bvp1b2kNx0QHpmV7BSSoE8YtZ63vLzNI384/kHlNPP0pTzjnkkJundqZVI4tYyoUeZ+e+JHwesit8g7W4WclMYN12PNt2ZmXFAubqEHQwu4cqeAV1AOgTB8QNzJFdPwDCoavEyTDHjmRNnNcAWJVsaUrBpnTte483O99/Oz6YLDY9ZFv67d1Xeo7s7ee3qs0+dVLKg6u8GVKPFu1mp0gO6mek0E1QycpA6ZDevr2myYJJdq58ZcYHAMKpO+yNo2tQfb9yxEmEEL826Sh8bm2+X829i5p99mWHaYpZ5MtIW/0AqwAt/sSH8tJXErmu+YLQ2aUq9FuvNmCdJpjZiPF0OU/XGZdK5KRHUGYvD/iu2NIBHr6Fh7jHu9axsyV+pR3OIE5rkX2/tVnXLG7Tbr+abHupx+tNskfNQk5OId5dw4d2lqAtBCDnT50EK+C6BnIUpWboNQWQxfBg2jieAOhTOItcMgG2dzvwy0CAbJ/zKyMMpOopLzJTS63t0hZnui0+1W1fCZtVlA4cnlZrZttVZMIUC2Fb9mXHoQDtowIxezHGbRLDOuVNWIf8vHmOOx7PIU4hBB16FayVCbJxa+GfAEmd+KwgCccwZShFNO+2dSr1k9ovTTXjW4ihcZ0g0XsG02+Ys/bbSURB9Fo5G5klI+IHpblE6KWn9c4ZxqzMtDt3FBdcYbfH882vELNL2znvdaGz7SgC6ACqnx210RaRzhb/riEgWBV3lqWUNKnPmzzO5nY/z+1feXyuMnYeN6+Yv77Dyuq7JZ7TbmB/gAMIJv97psBo5X+fMvzv9QPEfLpQh/YUf/yojFZjKENX+KqHG1f8qTAVBwCYfy23k78wwt8qjgmen4TaBI0IS/MrGji0DaUzXkrx2j1PFm1qF21bze/tf5m2ddwU+qnlLKvOkqFxg9rs2Eaxxdqq+Xr5ADA6mjRijyFZ4rxb44MTi1Th1wUNidryEKsoznVOfPZNiyFLzSppZc5RDZV58y2uX0k2ADMFppmE+qEMAkj9aw6Hnr1Y5B5L+s7m3URaxtlMR/bjaAaVZuqzz3lqCSQRBxqsFM7PahajVMAEOlmpmgmyUSCM54nSSpMkRhab0vTR+pPAE6h6/v6sAZx/AE9nZ1MAAEzYBQAAAAAAl3EfkRIAAAB5UK2ILF5YV1lXa3NeXFZcYmJUW11fVldZYF56d1hQUWRrXlh2dXVZY1xcXWFjWltWkp1Yegf8iEA1/gUOKghKxuRF6+q2q1Pzvo4UmUdO51L6NB0XC6d7+oJ56QdLzx7RzMymZgvmyxla3Nbq9KgB9N5lh8+5+E/iMiGPZ+eAcSE7F+8WhAOtwZyq/QCUAoaVmnqCjrVivJ26V9YE1kCx5ibXo1++EIulj8Y/c8r51YEb9bSfhaO6bq95O6Pd8YwNdIZBmNVjEwA/gpAfY14uqP56kY0gZILVX5VBn4pILNs7JgA/qQFqlRlA9aszkt33r0VgEOIrV3bd26eSpqKtOd/+XNnfaemhs6e4qX6txJiol7wtqqPIW1w1bKZODiyvoVM6ivdVg14ZmWhweZ28Luo0aO60ZlK6pfh2iwR2uwEZRAsNs1PvpZ0dUKdq1s2bbel/xdWvWdsOQ69pmgxn2VUvq4roFK+L5v1Iem3o9e3bJ2LQrbFtu4LOm0pg7DJwfthcrFU43yRMjc6mlKa8puK+8gGSAi7JVAFABOv36IIAoCRXZRPNdbRrni/50263bcXlW1M9TFuu+zTLmlLhabByYYv7BiCOv+1GD7qhlyJwO5ilDeh0XlNRacofjs1pQNfL6yHc5P8t62s1ADqvlKhldqoLmNwZ+i4TFkj74KXwRH57+yze+6T1WTd9tE+2YivcVR07b+aSuTYLtXdjYSmvvlmUVkeW2v0R66SDS/+eO5jFCF7U7BdiflMkqYtcjSPAI0lJ1kNhDEW8bfDeKCybDba3o+oBXptQOHj1pnOo6oyV2dJIi6fq9Mb2TCz3V/L+fvleieOyuurG2B/ljXmYOitXb6Kct2G50HDk1bKZ6j8a5r46+YMCAMjbt4Bpqr8MHgmXuCWsDMBc09Owm5H7MGSXW56Z9ThDlbQzuBA9dD+c7Kkvxg4AA1qVuqdycQPLevAeygxUyWvoi6Uwmf6I5F/XGXlbp2t0HcPuZt2flUNRCJU2bA3cuhwBa8FR11yPML+A3s2R8LR+mbjLB9Gq4tokDXQdIkZjfj3ZBUPTAGYWnW6B/gdWr5GbsnhRWFp+zohaq0IE83KLieP93dY+XHmfthQh51SKnMQAczBBDHpqjou9xaMEN1pnEQVz5jzd0SbUL7lZ+cOv6Pj6CedW4RsbVwkxzFEgJ08TS5iWqlQfAEK3FZhEXDqYkNAZMotaJti75crRb6m7z6Qn9na5LBrqJdKTYrsQnI0FgW+WqCtiAX15d8vlQMdFaycBBQStd3qzOW92piUTl2tyPt3jCaNlfGaBSaAAlrkmVYs71IHZeU+b3qYF2JVrNnP7rff6nb97fP/d5t5+OTpnb1KvqL+eZI5NqdnLOI0gASN2epJehqFTewVXTMByuUiUUwl/i+fKI4VChZwUpTstBWaPsHFMTAC+sXMC6jUNsOZ1Xz0Sg/hF6XWORb72WTPRZ9Vew2kz5/5eLOzOfTNOn5pWzFGpL27TUNaEVZ5f/vGpKbiTpWkiPBTBok0RE5SLNhMkzCbKLFs0lCNFo9X3nMkSwZtpDsAVALqtg1ISMAPbrxQBqQ48dgCWFq7xy1K/ns+5HdvnWdpp/7f0avtkYolT9tQmw0B3xa5StfXLciIJdoNBJqGwP2srtDZ1uuiePXsyhztPEFYDYFflVdOVDMXHZRLzoXASwLMDuqEnr/krhgO1+9dzbgw2uy7qTGmL/mhT9rzLVTZ9Dq6LCM08vxp04h12hVLy9TAKW2DNIwcwE46nIx2EKwReWhGmb6NykG1vTBfGUDw/fMnsmQ8AvoU7aQMIho75rERIWIKSLVdTt275tef59vt1lSIA7ErOhZy0Nv7rPkjlw1MLnr6LeTNLmySGAjVWwWTOUcAQKwQPOuemoKzBQl2Hs906eS4CLMIcbcml3VB0ALJ9pfZIcRCdy8TgPyMdMJR3+hyt+s7j/lvU3jZZ2Mx6PN1U7J0LdYgadi63flsgMUNT3O2Q1oG2aQ+QhUF0++MDgdQKy6wAwrzgeshyeQrU2CuPC3oopdZ1aDmhA7p7M/VQXFWwHnLEvBLiTkBCyZQnzyXlfRy3Le1L33Zd1VPLlo5n0aWgoWhQX1PUEh4zpwByL4+Es0AxSX4yXYJOmzAk9Ab4Fp/KOfOQmjHVfkInCPUToj0TadcXGpIAtpkj89CEDlGSXyM8JBLxDYVLZ5Wn86579j1LZ3N72FOeNcWkx1oI2zZqn+a96JHbtaOe8JhAIkEldUCyjmzKtJTZS5jXehL8KxNBmXTgVn588Y3/NQC2m074R1OosOWM+hWNAGjmuarf1+5N5DXb/UpvHoXsc9mt6m5R1lrNdN3P6N6wxWQo9SokNaVs7UFzDK7Q4GySoQFbvtiiYjqa7v2gDWsOIPXB1wJgWgG6mU7Fqi1iVSzSef+1EyQe9hjh6rGvNZVHk6ypWRf+C8B83xjfC6iUTpG6MBHP2sxuFesBnWBp9lufrBL2x1F0g6U0ICJt5PIP6M6F8CfVOYCkcoOTODxVD7KdQfgDCJDdrf4rCA/0OIEGgCEvWltzm5Sn617xpTy+4EjVzD+wJzc/kw18Toi9oXYSmSrdfcaSZbRqh06M0gaMzGEfBsz9S2BusXXhC41YIcFHuxwjizQBvKllN4GWAK6bu1ojurohbufEWQHQ+MsXzYoms/mW/qxIdU/H/l/a6X1Zs0pXsqI9tmTVt5wkhUzlXO2Y22kwmjGpdZYWlpoLICah97k5mQkyDCW1pkY3kQsjZZqaDh0M+tOkvgaiuY5aOFCQlTjvDu9LBXZKS5116tN5ZOOKr8S1Zm/rppqktkHarWvjOus6bg5knv2J7uNhmvWk7nqQLZOUsHuFrhexFj0mKSW4wSn+lP9/hbRk/Rn3vo2WW5VBJlP8M06JChY63EsyK6v2EMuPK/FXNm34q8Z9ORgKAJbFiVVIL2jAK9EG636gtJQSK912nm/b531vF1NRn/36fE7OhJqV54TM6rqmNOLVvlegHMS3Wku+mIkB2zVfZl6KZ9zD/MXqYL/PJOe8OV6mXaF6ArtKfIpUVibLysr2NV+THitSDyd7eKu4JGPnmmu+axLmwJQAjqsp1oa7moJlzZxfo5joC4ijmdzJ0m7LyndUFrTyTf27PAyh57t9w1dNffHhItwGDB9pMuyqimsmlJq7mV5/gld0GAt0mCaJug2heyCAWaWoluTsl4wLAJKRJcgbQBrgLHgRykJQUpWzJ4s3NdOm6N+fJjHquZ3pVBX2c5dB9FiYLv2x0V3vFNuU9QE05ksQ/E4bQwOhv2+AbYSe1mVcEjAYN2tt3LwEhospGAUA4DX0nejA1HLlHpdar9Qcb/LGG+Xt45g4ENLuMlrq3mDv1cFYMglDyli4hk+NLWDkiNbqNQMk8DQhCOme5pVWcCdqSgIML2oRAmACdpUBqAYA8JJuCYFEqbyU0kdmUjXR3K941i0NZGiHOz4e9TyfClcNFc/zOXnbo0IQCepp44KHQQe0ac/z+8aBCxbj69dWKT5fpbJTR3M4d0QLab2sFOJNUhYYFMBUpiatigAHAFqfUok0RmGZcIZ+NVGGMOJnqSq8sfTN4t9u4W29LJScnv1jw9D/yRq1R70ZQst+5nJQMnP0Dy7KoHqKACL0ktWwXO0xcYyNKcjktMJw35oM7vzsQuDNFOzO3GiHNdptz+vUT177PghbKKwATo1Ym3AW4ZE8o9P/Bv0MBJRqzRVPnqfnHHX8G82nYLv0z67cAFryDfNE7O0nVU+AthADSi/UPjWs4PNGbGnoF4c1VknXz2invjUl3dmWHDF4/gpLrgET3EG5VMLOPE6BhAOIngFnvMylXhkBlJqpos2W9fpmue6qNTwruN7cUInJw3waE+8sKp57KrOQEkl41YuYQDk+CQ4Kiz9OLYGHN9ru5JuxYj4FjtjVbtxogAKaGAXU/wQeeRWoKKVP1uGxeo8GEcSvs8xK8rzPc/T9euT3fCr63XW99WljK0sZDdTxmlwQN5sckSnmgjR7XYhV6QdqYkxcvv9x1F25hVfsb45KbaWG8PlTjJaL0ZyX8oTlWNcqfU6vThBc9bTj5o+lRIoHKXpfdGIPVxt0Eovb3oQBWPCQUcnA61fPQl8KHd50z5csb6Nff/0QKaf6qSOzkHWhM/R+5hfFgx6bvV7AtQkCzHtEXwghBkqwZ7DWvMv50l1PlrpHt5mHGMZX06vSEfk5PM/zVzGjW3ZTf0M0UpV0yZFj5dqJflHiY/mWbykALqkr3AFA6AxftaAr1j1JidL5WMmSrLO5/l2Wlp9sfv+W/m1nm1d6Iw2K7FnBii82Lk66FIF8fp32znibjYfslUSvDBdTNOhv1xlRdC19wD+pXO2NZzMkSnTUJu0qwrFJhnxIef/SUCot6cUrk/yW7kw041AAkrGMguZAw3J91belcnn6jcrily8jMb84vv/+VzGZLKfNkWTvuV0zb1qn3V9n3kpAjMZBYgDGdzkJEPSVMmFi5cLKim66RWGJhmbCgtKuFzqOLiZYXbIEKAC6rSUHShJgufVeW79pBMBW5Mmdt86jX/doUvyWb/t77cw4O78d8oiwH9s+I6qazWt4b2aI1c2aTG8edl5wurEQ0F6af43iGJtrkh5E+u0WcbzlTWRHA/w0Xi2gFJG/6JofJnnCsaWwwJoirOd6ZRktB7Mil7PK//GXbl3exvpkMw1nOwwyH7P6ehDtJbXsYdUpH+SZrmJTYOclXOAMS/N0AHpN+3cO9hmPOnF62YnCuqoA4tHqBvtzQ68ivsSlB76pHXYulyjQZV9XQcXAPFdr0xLxszz7+ps1f/NT3d1RnHa4G4VTe5k61JodzM/5d85Mx7GBnYaQc8cTSMBjIKIkL8rSv21k4LVa0H9C10ERDNivRt4JQC/tlBAJwqur1jAjomzGW3dWluSExHxMLre+VVZ1v13/kHKyRY26OUWMK87TPNWSlrpLsqeo/gIle1Ms0JgZYuOjDYDlbgo8n9hUNATPiLv1SHoYnTiEVsSzL+KAAJPqKToAvq+NefKhZLKKjnVWmpEJiM/lXFOK+VmPLf7z7U9+g59+fIpPXVn+OTQzngd+eF9t8Mutnta9xi/tHwSSXoJhBdx6Da5H799b46PQMq2ddq21nUPJOh4jVUukAjAszT7pNLKhhnjHk1YzQuazMtJ4AGvjFy2ZcT51Nce+RfqWec6GTimY5r1HbMs5gylJ0kRes/59O4WVgmji8lAFhl1xaQ1AyjJeA0uyFL7GtKxjk9JbvM7BkSRP0hxpHATWFDcXJQEQALaJKTjVCRTohFciSYAojZKpStFuy7qk2VPq1v3e9dvyqdhMJEXBIN7VqscVwTaMtA074CYCSQUWoawNhVKSF4xlkfjbdNY26GwABxN6bx+7eLjh0mBCt7Y9HbZz+8qTBXilgO2zUsweuDDTwhlZwv6L774v2XM2/8XSNi9c14r7NlnHR1MOWD64dO+iaVd42bwSGzE7+qatUqV7aKkb16ZwYDh+ujRMF2Ybxb6ITId0IQDz4xqubfvaG7EmhovR/c+6E54JiM/lydDeo/7N/ciayFLfQ7NEwbiiicbwsrgBGfqxLp93wyLyFgi1DjWEh4XTgVLGWKtfCUyBSCBZNW9wKxIUX6wLIrMCAE9nZ1MAAEwwBgAAAAAAl3EfkRMAAACz/Pm9LFpXbnVgXmFdTkxWXWx1WFxbTmhjcmRcW2FYcHdWYVtYWFRZW2t5Vl9daXNoqm2niY+IRDknqnrlSYZD/FouI0+6aM93OX7H5FkZfMyZcz1HPZwb5lTXdYpCw6rlL9JgLtxgLqmBFqh2sp4QH0kTv9CDrjV5tT0OlxRQ+dTsG2wLe0qgu5v7pmv7Ve+RQA+0s1WvxygAaaaFS1Hj/0tH25xfdihzUtNT13Nvlo23tVJVDjze/LbEGo3RqQBicTfYlgLo6YuJ0l+UAJz5LlM54DNMGCWMjAYAJGAYqK4Brp0JKOphohDy3Hc23iKgCko5L6Xk5EfW3vLsvDdNU//7I9wvco+/21gpyweH5NufJdvd54xke9UlYDJo4a62QBT8KUCYuv+y8imrwN+/EptMxUll6v51MmXRlbgp7v98eipOAHpq5fP//6/7QAC+rc7IsjkazPVeN5H1EhA/vqGUnH2Td9/TpeR+d1yn14ZhGvJObIeJb69Jbbzb6lLTmFu3M0vInZ6zSDZoma0LwTmtzpLQXa3P4zVloe1UL/bLguuv93svvPPz2rj6/tjjOivZyRMha9j6WFp1RSlelNa0FwC+rR0xSpOoVM1NX98nGRKU1po6y315ulnONnuztY56Nh6u9ulmmjJInpiLtoxYFp44bFUDBdtvu/ZldqvGqkwKTA1txtHXWC5emt/IRj+MLuJOwjikjhf6cBZnRdOWCQDCsxuwMAmgA175dNYAZlyeFFlvpWN9377ilmJphqGYO3F5KB6IoLb52LzXvrf62xLE6wd7NPovIMCysGpHG3wkv8ioxtt9ESjkWj1c9EwmXWhFf3g0WfVwNK8MaRQAvqcbcKZoiC068utqgCIJ8Tt5Ztoq3rw93bO3WYytaifyMbycZ4XU0n3YlxRle3nrFrp0o9vGtbVMp9PcqGP6aoZ14Wh0W/hShCs0hewlBp9oIDCAQHeCQFVBUfMI91mgA76HB8i2QoGd9eC9vsGTwayTa872OHvH9W1vW61QnOMaxHw+uzR09a19JJFcSLZnVWDfyIieF9VzTkO/BwHbuZMCSns6TSOSmjoMSZqCssO6Csem2qtyUGZ7DweQAL5xZ+5UDrAlwFn5NO4OlLZcwHFL2rY9z7oOb4pMV0MaE2v1BKubUyXhNeT+s5AF4FGfXpiFzYBqxRT6Yg1OKy13tMCotSg1EuSum94oALZxe+QZtwpW4awYxgPMrC0C6Zn2y7arjXTU+ibdbLmygrWvb/genZaMw7Btgm/oWN6+aGdLHQ4lQAtQFlMEdY+jZYNWS5zV7aU7BQCycReYTynUgXPCWdeSoDBgPksR0G+xrmnWt8mOtp28mKdjdLOwuZ7Hp0z2mtlTP1Kx7T3ALlLzjAMK/FCWJuHgHP1VrhZNrZIcO4RgdsqC5wwGTdFBAapxJ/AUB1iHs77MgwDEry1FVPcslWe1fFmflvRsNjn2dVvx1ZLXdV2pUYE0vK2Z36v1Z3qM34+LVFOXgo6pWHBDx0nc/DRd+J5AiU7PFvHBSRTkDxz/zSSug8kEAKJ7Lfr40qfDFpz1MxynAkpr+lHUuada82onpUYaBvkzmaERNSAzJXzMqAbPkd8hDXNdvWFxg8rMgE1s8gc3NDC0YzyRaoG98i79zJ69Pf18trxwi5IiJavBH0pZYprSrrBwd0yFVVrSSAkdApaBITtxEwrWVq9UeoIKo+SMxygt+kc6btk91vNvzX9Tb+uNzPMHWweQe5NVlbTmcI+5KlYwXas0xId8sVAAyYf/gjNhrMkR035bISgmIUD/WtCjcjg9snUnJ6ouBYmXK5djpdlMpuUA4eKFlviSEorX9FkgAZKfiaafiN5SS471rAZWSTz+FqRLa2K+fG+2/20L6XADm3Jhc8lAjRbTzPleDdyXTxGvOjUaTynBNXzNjgSPgbJocCVtjjpQp9yWAvzp6VSFK85+dyroywCGoQaoW5uCIO6HfR2ZsgcSgIF9aXLdYtme7uoOEbHc1iXGXCNVTcBTTKFjGPLzgUJ5w2lKBDpZzD4FYLWXBWAagI5uP+pb24gHF2PYshKAedd6uHXUAvDdgg6vA0qhnri8lYMIk8F7UNw9EuYLlWfaJsfZvvVmzdbFczurO2rPxHiBIbljg17rdT1kpWhbkAKB1Htlu3bJngQH1ghcJwwnv0k7Mq1cgQE6HEDPedsFw7MDmt0YGgBGc5mLAwAIPxRfGARmqYyL2pfrTevWpKqUkj6L9A6AzMCMPjDV+EqnNBCiM6Fl61CgGVZw2aPsSBPdMTovcRTbgF5WN2AgaSOPDAPRaQ8uc4U0PZGqpHFOkYeepsaDbfJSOE+pUpfXmnXuuXXfia6zsPuRCw6lObb1wE26zIstmamWtbeqAKvs6zLtWivoqQgZnGQmJePHGC8Rxm/4byhfGydoKMWV+fofKE0+hPEbBAWZmBIrAT6ZPnq1i3MW0KPvM0x1VFWwaZWZmiX9rrxJqa7bvms0jmx65zVZzHPx20vsuJ2zY84nxv4i1LWVoOMHrwJg77qCdOxA8Q/hrcq4SoDQ/NcRvreFLzZMxgAGs9sWY+YoBvuUAW6h2LoyWxeBSEc+w35Mg/nQpWSy5tntWttme6/fP5UGuQJi2AFZ9dDD2WedeZIRN4VYpXFblfKmwDLNLWZRdA21GjO7qxnKZlscFY7lWOxLzzkHOk7WaGFlSlRcrtluX5f2T0sO36aX1ifU17quGZ4eAL6vDYA20KAT3rsvm0pCqOljclV/t93/R5feePd2O5+Xh6pJZ27Mjz9jkbqm4+WicpQ3zHTQyp83v4oUd9jLc1d9tdapgewCAzsBZcvGByOL/NroykAv+DkFHxCNgXPXjLBuTAC6pduKNFfVBDrkRZFgDOKnJbWyptpnWbJU39ZdT58XJsWchpGcXBNof4EDd299llpUnzsn3oU6cNZV7tJHSx802J1gZh8i7fQ2aMaezRNwVTXQeodm+kW55goNAL6TR6I0oQhg8s76zXAWoLQNan3nPJtzjW1vc2svgsgomPJd5Z1Sl0eTbb7QiSl9j4O3wsOc7nJJXdM4+tMLK+Y0H2V6u4iu4oJ6O11tJw+YE8wMvcgqX2AXCAfCpwdMaQAFzK97gOSw8+SFq11TdVt77dFtarVDmoeI/hG2LrYpMkaYZNZyt7q17lanespFFB3GYDGOJlB3gncdhxa9I4SWFLEoXfox2p2pwyYMJuE1dxvFrfYP5DI9+QIAuptDajNInBGbz8omHINZmpwzNbEue7Vze6KJddLDkheIbpyeylwIHtBmkkJySm44uBo0TCzp/xHdbdMAyZf/agfA0M0J36xKVckaeOIJgvM+t+dvaLUOALqrJvHYKYkgcfWFgwckAIDSwkspWXNbKq+30+/Lxpqk6x/Fkiq8y0+4Js84Pvr+qvIfSbpo4oQ/cvb9m1glxikMAXvu/LbKwF9pEqenu9Io45TIuFW28nhVSynz+c4H4dP/QGxKuLChZbT+NEbFfgK2x0749SIQbVry+uYIT6CUvpRSlP/WM1VKNSn18ZwP9TCkct0VWW0w3HsMh36wIxscbqvoQ7u1hdlipXkrmLmMnCOLWTl+nwrT6MSSUEKL9sVCCik43QvFnmK30HvyI4LsSkTj1d0lN6Nd6c3KFRZcnT63KZreA6q1gXviNkWFOPq6kiTB8JkqT2ulc1HW7Uvh/MaY3GEkp7AFuVGGVt/99lDVxefNXO0alAJLwRLAtqGwJhizRDt3s0DzJnsE82Mi4YG397ZR4J1FWwMAqolJ9HaR0+ToEZOz0mE1ZMDOladpyetZUrutv/37zSif7H3TfaoXnilts1BJ19fh6SoiqFcilIfexCyAR9cjpgHwt45S/cUOc4s360IodIYkXBY245CEcPGiMDUIFKYXAKqFrfZxrUVdq4W65deNFYw4bNqcadZ4+vZZNVdUzTDXrjEx18XrC/eCnaJ1Ps6maNYxgx0uq4AOzfJ4NyIBfeBZpfi0ZmvsotHLbWvXAZx2cMnrKotAAQqIPgGajUPfSge6DtNanHVYAQLMODVVx903UWv7vEsQfEi3suzCE+xUFfUuXdsdjFZg9InWp4YCvx0xhddPJGYDPxRiUqFUAc0tWwiHC1OTVz/n5lQAOsCmA0QUhrFGgsMHA1v82iAgsKC0kOZM8vRfWPV78397nirpKBZyunc8jf+D7kA+HcG76fASATeZKMo4MKY4eJEFsH3YVVfL9o3UzcxzclJho+fnql50gBlC4AfmCnahSBvzbKGssVWvoRdosDLagm2SOdLUPtP8Fn5HkAU8Y1vvn4L2TsxQ9HUq7Ql3UjNdUueYJQrU4eHcktmrpiOxd+A8rP1rw1eS10NZmuNwQLHYB06XnmJ68Vy6DeG+9zxEkqXRCVuwmLZt0qXWtjXm/hUflXiduh7FcDdxlhjQQxBPxhhXdwOgZu24WUxVAIjm9rETaUSdkUwtFdOlYpJnU5RanE4Cmk2lAwANNpP9phPuekXQkdZnKD2aEzJnygudCd+aP3292/7bFuZeSZbzqIRYg/x9XNO+3LStILX0zrM3BHCVIT4qqQIIK/VAdCwiac0QkYnFhIO9ZaNMZIfZ4QDZNLdKADqPq52O3/WCYWnw0HeDBxqxIZ9VcTz9vZ9j+6X4rqOKvBxUvf7qcrgJCuSaFEu9rmG0h0VOGP8IQhr0hrNK+xl82EQ7EDcZVyQMt+21jQswwFk0tk4qSlKB97ZvEnkx09tSyy6h4whOyCwDTptTUBkiM2fmoe/SsAJQcsbLbJbMM45smj5f8/N7iu2hMDu7Vs7DnNI5GA6N7V40sMXgVG2lFDsFXbqykCsADdvcOjjja6VQ2k0fKj8Xc5rlzCbmd8m61igYWSZvZ0YvqYWLWV1X7/ZegnpqbiQbYkP7VDKxLjUQAFahW1LkFgCM5kHZii1gVkxl1oru+N70vj9NzLtxukdk1Q4yqR06EEubTskMqs/eubWdeMpvlPCdy8kF7hfAyFpJBVeEbr9MBX3qYIn9s5kG0M0sLzIAtrMJgCYATCbvLdqoGwnJPLekevP2eq/lNovqfnGWY8N0Vs72jmbn+nbHTlXbkVJ8DCmc1Gk2xccwlNleVGawOFFtCgJPgu8UxDDwS6pOtB3+ul48TZpFQYrr024KCgC+pbOQK0EHkznrY00yBChZzNTK33zqnrZ0ffm69LUy2kxU/oeqqDnELASvH6v+UTi/UwEQw4uXdhfBITsfP5CA/wAUTiKQSErUjODCmXMzMNyyQTuKLMpFUzRnQgK2kwsoCwBY1ytd8KTlHCUDL6Vkmrw5G2cz4RdHiKqU/6RTlQKsrMh8aMXEse/TijG9uYtNmjGgchqPSWFxJ6fdeZiYq4fqHVlsit9mKaagXu9Q03p5j0lAEZdKKI+mVqJXyT093MawKTq+mQM1ygDaCl37rB9Ikgo2el5K8snXiGx/znRb/a3wUHl5JziNuo532/uZO0zlfrnJjmv9/rjB1Fb5tx9pkh2uLX5hbk1C91bDJjpuRYcGQb54+YvxF0dp9XWKeulnK//8lv7ZIh8g+uJ6nS1FCaytMy4LupmlM9rJviYscjCvj2nca7AnDzO5t0tP25xdnX1r0liL8bvXGLpTDNtb2+nDtrDFWgdTSWYA+FZz2JlA73/2mAH0kws+RbEGpNM1bB7W+oZbeOLGvJOo6V6bHFThKGaMOUBn93qdiVhPZ2dTAABMiAYAAAAAAJdxH5EUAAAARq2zRyx0bltTXW1uVVZcWlhYb21ZaHNxd3FaWWBjXl1WdHB0fnhfWF9aWVZya21vZLKXs1V2A1bV4KwYFsQDxC+cnt6S1qkvn3d//l2qbJ1mN5yE5b0hhcWY8HBj/eS6ESXfam7Z7d0nfwkDjPyVrb2JryP3Vrm4AamTP7WcJsvJOHOeXKxYtLL7z8mzqVhFsXLzNIRFgOsUvG4nC+YK9nZSYm0AuoVzYa3iUhXiwbxuCBpOjdI6xkuq22PySlfvzOfXZc9Fp5rqw92b47SZQlIx/hGohxRbO8oefHOnkIIgkZwYemNp7qLF9EXyVX2J5rtm67HLVKbHzwXgrYDO+2U6NTu9GFp55III2nLvGnQt/ASyg1320HQERpN6fU7LgoSt5Zypf3RZavOJM/3+elY7M9anD6Gnuj7fO0izHN7UdpUeM3zg3NmjmB2YfTfPMRQ3FbDDtJHYdklwnaOIuRwViWo906WAAJjX58IEqocddpdlJlSKhM76GQ6cysYZ54zCsV+tJt9Klmd/DOieWIUf7WvmeKs1QdwMSuc3P+OpfgMIwBTeMLnhYXpnTBNWMnUi8ohu1iDHyGsAMO6VlQqeew15l6aiHhmMOCskPAE95EVd0S95f0uTcs16emjN3tr2hL1Ye1FyQtNCr/dyLNmm2B5PCALlRDlZgQVL0cDRcHsWi96koB6KV1vk2dNqvJBjhn8CpjfSAN66ugOei41pZwKddkvLV4MaUYWMP3jcYtaVZZWad08p//InG2acnirDS5Iwyza3SgmWdlHu1Emfauzu3Pvu0Y+7pv77I2VQ7Vlu+ghHDE+Ms7NToUuuV3J/1W/S1kQ+v7daAvBWgFXifRkthO/HX9EBjqMSa9yGDthaqjrrxmBQKuMHQk9p5vSL//J43v4+55oxMcb81dfSF/SoxEdFTH6xVPVSUPeVfqCeemy17ovVrQrogJfODgL0cgO6X/s8ueCASMO4jC+50VAa0tgkFshljuKv14LuzfEZ+w3I7gByn4U0QvpEMK/u71s64dCKhZCqs1lTzPs8Szi+oP8VMdKdw5cZPnVzW9YqfcxbnYIlDtCjdywlwL/sMABGqtHMwdDbbZzdMb1kVqL3A2igTK1j8RQARp2HuKKIALrmoUf60FR83pSp2nWpvenmY541uF7EVI19Co3wy7E/P5XDxYR16vsrtYBmRlKSlMAWgy66JdK5bpCDH29JLw6K6zENZ1s0e0Ep+hyV3wBCoQeaWfCr5IzYeuiVIClgZelj8jrFZNkWtVWE9wtchqpAl2hI/1zFWuXTGgRZ5bydiMLUDfNZXt42AJg296ZDnFqwJmEuRHfsDFdM40+fE2JtPQRBBkD0/fldAUqjU8pC9CFI2H9QZtZhh2Jda0mh6Zu82s6sac/lUrhsc+9NNkG77418vbQLhfgOfAOM/USMo+fRYOEpNvpOclpZpoUcURn8RmeWeDV5/qjGjb9TxwE4zPMOADaRPW1m8uCw7LpnaJsgE3UdP9U08bRXnje3c7bmXOn7RPm1F78uj/WqGKyhaIJJCIPTrVRA7UcMWsF2QYLm/MIS1wMfrHoadlU7qkAX9JmLAh3wYC3D7QAqXUUEzcQEs+EZvUUtwe1cribzPO3WtWvbL2fTlMBmchb0n6y15aI9a0PnWh1BSuLZynqqIYh1SzMzDwAfban7QNAG/axizrOt18dUgzmgGX00l0CbUlcILoeaA60QgeGjV/28RaIkvVl4Jqtf5am9H+rLlrrrPtwN8zRnH+e4RGuChlMrfb1mWhl/9vq4RqHSCx35tGRmt9ZSFFvPBMDeo1tjx67s/+XNXPEmP/9V8zdKuafoOGXfscJkaqVTU6syPWVhgPQATp1cmmU2roF1mXXld4b+jDVr9zRPy/mSnKV+2ppzPbfbLd2v79zHvdWqO8XjdrgxXpu32CFHkvU+KmdIgFaYJjeXtQASYESWejaInAg7bRcSUQSjTg1jPCqsKanJQ0gj4B9z/qA+C3Ch0MHOA0qRmppztgMokDZ8znjNBCsyzylSZfZ8X9/vX891m+Uz+ZNyUY5SNZ2q9ubyV2NSD5wxQD73bo2Z4JKKF5EBWmH5xQvPgJ0wTABTXtUuOhQF5EHZoHoIQNMAOl1ZylGAgq28Mwq1CIC4dayUZMT736/nfaetthvdJCMf+bEywdhusGzDrnTyTg/1VpHh4Rr27VtzzyD7xQwMx91aaRzpcw9OS9gAo389tGD4MH4Gl9MhF5TeimmnoOS+snTxsGGLFwA+ff0Mli9V0YgzUruAOLNSVehLUud6tkcXVfcrb35xMtwvEhMacmSCrCTN8WH57bdJh1FKKWmLgx+DbjZwrmCQCPHRi3h1tAthLLkbrKwUaxizlYP/akwaPm0YTkmODAclpt8YiFsq0eGfxsTwg4sFUUdIQpH96IIBAA/vHmkAJatipZ4xNV8d+1Lbrdti++Z2ezgXDfXVYIeZWlfA1DZli2Tz0cooRq65HoZKUVjmUzE1Js2wPzCKLacdzeI+H4vH2Y4CP4pVc+QHN8fQM8/+VeKTC30sueroPmLfqwii/1giBgFesVMDCo2G/bwzRIn1DFT7jMeZlcLoO3ufT923Z/lMmTbgXxO6pukW+pgsccqeLk4Rc9KBCDtZsPvEIoGnE6/JewD5QaaaTkl18G3bP3tB6oy5r3M5OGCja0k+uk2nmhgXI1ovkTKZwdEPsfWkHlJDfO2QK8lxAD6p285ElarCZPgeVpdNEto4dYjFLFKV97nF18VkdRu1Z3EdCkylHop+VJKbNRoYXjLfoEncHLY3FwTmzaw854dRIE+qlt9Ptf0lBhbNcqpWKErXLsn9YS++XUYdapXT6qGV4ZuTjTt0JSSXInRfBZQDRqnbAYAyYyvNFxRKfMThAQCYuBZT0We3du+bW0y3jIlZDunsF622GESH4931qhNYZuZ6AiAxa9IGicPkGLHTdxS6dMMouMebs1cgCfPWOYZdyrSIzlLUdHYAPqFbqU6UcWau+1vm4WUsI0DENJPLPGPJtP2mPdt7x3F7STPKhTmdK+1Tv4bPjdy5ThazGT+O58xtQ69pAcAkqZJrnDOQQI5O4Sox2wWA5xMgh72bDMr5BAAyqRdK0D39gICsC1WW+TnURgBA3DQ5l8W6L+e5ZXxLPVvTtEuptlK7bE/OrmwM5L0XOw2xi8SxX8UH4q4vtIEwIHDQ7VMT4wCOxp85TNapYMVlzNcHd2xN04R6BWKLCQA+qVsIaAMAD62SrToCSrWkSUrnWmvqH+m/5DeXvK/6rD6jvk4GVW/zhS9MFM7PkaZA6sbYTnAxRC40DkPCTe6iL90+0+O6ahizoQqRK8wIVQkdtBUHAdi5/ZXfpzc5st1jAgA+n31qAqDB6B5q2QZ4TckqeRJmaos8v6Vb3kx7ziuGXTmt0oYwfEH3+VekqWyHfnSpVsxrnvWKOYyIFYvDptgu9gHQhk6DcJsULhB4MbvP2tjRan21MVAATosP2noNUpEZAADAIymbaqD6CFyT5nbvrl/autmX1EYpg5u13ya069bRWnk4ncXwwtD1W+jRHKOgqypp/AP2DN2Lw2M7NUyCiryHFY+oZ96uWugmLuEXAdKil6IRdkq+lTIBMp99Zi5J6+EgJM/wl4HKpWAbmqra1La/T7t1+d5Qj0mA3XwFghS2lNtjbM5ab7Ueb6LHTQKOB4wu6ZAN2HmGB+fh64ExTZMW7QSGAwAdILFHbbKBDgAuVz1rAgALA0rQAOLVAIAR6OsiNAmALFdSJe03NAnlE4c5fKeR0WHRUFhkheGgcVn1HIbFYi7o6TB7hEW7anV5yOQf2DPXAubANWlyGu55utDpwICELPintIjnLbxLu6Xr6Jx7XNVdB8drP3U5pbYJREh4ABqfU2TaRkN2s+yYh+hqmW7ANgullIJZtvM42/ukWKJKkvX4vB+haDmwc12zeufTfkhbFRvD2X4PYIDb6vv/D1Xq0T416Pfz97vAlYmr4v8FyuCYcj/RcQp3/zSMvz8lDsefCX9+C/7HSCiX4PwWdwpCn5a7FHEFGHQwj1WJNnmiNC6vSxWnWZYtW/9Ndlvub1vPObezs/Axb27Ib2wkbS9ifjyhli6h6pjBwt0St8g/OB00nOUqSdPlxRBl1rSh+tws9MBQCbvH2jKkqGMouTGgKoAL+2dOTUohpDK+KvN3hgLBKVbBFQduQoHoI7vgXcFLoZQ+Vs9Kkm79TdYk19bmzTVGKowe64ym7s0/wL+ZHJGhOf3xoe0o4rwvkSh/3cDFpHZE2XYJXPUvqk1R5hHrU6JH24vNdGFu8kq3oFrseUzGZDJ5ONqt6qlv3cn1+y3YqUoY/tnyc/61ySnayoqpAEK/hVUBCOAMD2RB6ttOqaWUnLB83ajvfm2zB54yIVcu77b59qjcyyPzFBnTWGFjx/plearnaHcPiKazpEwr6UzWcNJnqOKSoaBq41JtQ9J6sYiw6Ixkregy1O1XLihuYTEp8bZoo5nbN6AMvO0zSdrHWhYdw+PWAE6bVSGguUTRvq3H+3MZk16gyeqqKSq7N/HsMWn6YOeY5/nUheFdnDc2cjqbIiDnj3HbYxV0hvaojgH6UiJ1VZTVISjatAbZ5U+bXBe2/17rQvno2vfSmwU6tLLujwQOPpV1NlckimV7+x76ixUg0bc8FdP9v2bLYknPmTwdwTLLnesi9cXfGX0e78ShgeijcxC7FkVgsG1K/WuAGsrUiwLvrtqzGoCNG9xD6Y3zodYBjgKaDy0KAEqZWrrEpsTK4UCd0evCy4VFMguWeRP3JZ/rth9Pe/JHB4mrxy8vZQ671Wkgz43Tworkb2GoD8DATXpMeUAB1ttvCoC9oA0h2Imdcp56hJl2Y6LOAoBkXb0SmBHdCNABTpMsekEZBBbb9+hnUOBFqobSNhPJs63OfzvXzdHXwRS98024iclcr2fTUZZ6piUvHsYWzFyw+PRlMxUwVqKKBwTIq8U0dGCrJRpUh5+hQ73XyUFAIruUEwECPpucutRkXIBqnFGgk5RiNUoWZmFJ06TqOM+q7XmMgZGL9drvuivmMdrNmVelyq4RPQyRU29eT6c4AInbeSUkUFoVdtEA4nTp98oA6Y4pCZregX+/p7KjAwBCm1Wps9GvoOmjHF3olOXMNFM6rj3R1UwcPc9Dz+cLM/Uca85iHeu6qN0Zlw4ZXErGX8eMHWg/3Iz1AODeqcNVg5vngV1f/84zK/wXiW8AULCfRFSjAD6RfeQYYnlD9uQ970I/6TLGrC6FF46tvnPPtmetvW87TGPhdD6n0j1DbB+yWintN4JmYHouZt1Xz50RVv7C3v17wSr1+bEvSHrEYgyZOC/XeAvzRX7fxqhQ/jRZXovDVkMiRMFGpL8YxXLzBV+yJLBPHE6T1JvuqJRtxVIPPcpSKmVDQGlslDpIc0ZE97SX/c+NzmkaOJlP/zeWIidKm2xsVvnIlQPmu4S5LgkgqzUjcpO9tmPdocP85x5Sj9appdhrflDNdUUr1TOz5Bu8T0AAo2umO9n3llKAnRo0QpG8dnHRASY8nbCGSIH4PMStqhnPXzrbJX7p3jVdGILZdDv+Z2w6xcAtqDQ4Xl+/NHZx1/7uNxygK7hXQqnjrm7wtrBMMMf63pA6DlOBEdokKdkfqs2Tc+ijoAuNDbtgZ7dPXVt/60T0VuY2AF6bnoN0KI1I3jNa5TA6LSVndZoMcTvW7kpp2Y/3VviRc6gjr2dFVXHN67AE35byWnxWZO6dMyG2FAeRpiegf5r346bXE32Rlrd957fk0UKhQP02zdT+37Qq053QBrTpevGbyq5owOzT8kIUmV6HDlq3FQamF6AanXtBsVc7cAAAJTwAIMZLKvesaZptifT+W80eTZLapeJLvr7N2lUzOZOoSK3JgnN5e3FPJ0BO1HIprQSLEwTLDBVmyGOdGGkAsQbrlXbwF6NRSI/J7HiFReEumABPZ2dTAABM4AYAAAAAAJdxH5EVAAAAOzJ7LCxhWlNacHpXXVdcam9kdGlmbF5aWGVxc2BcXE5SYHFvWGBZZXVxXWBgXV5UWlatBQEJOujMc8uuigCrvlEUlYotP9p8/y9psVTVa6d/09QyhtMUxla/w1YyVUqDcSX7viwZ9IzFQGCxU4MbTrvDhdk+sHMnKJgDNPUkQe56TztT7SOwbsNMXvyNmNG8Tnhao5IBVCJsLd8z09fDEoKS3JjKr9rb8bhl0zj/W3FadUGfMqMuD4nGYupBoBqvbsNtIOiIZWcXBWyGqBDUgUaBvz24JiSYwjwPTmM9DIoNCjrV/iA0RbftuAlCjZUQbHlFW0oO7gyir5mEo6Saqva4vni2iMneeGGIvuSJleY+TSlUpihG4aPAdA1IwmOiM1qYl1RRptOpMvk1j/W4JATe9gHoSUG4qtfQ2P2DBEZ9FRKtqUxWLG09tNG1O2ImtaT0c0u3exOTrGG4tdP0aThFzzn0QvqaVTO+0kddAAwsEnTeZOWWRkkaDdCmVlmh3Ot5pTMpTEQ9cKZ+ZrzhQnaFwcP8yEmQADJxE++w1Iuytd3WD8+SEzQSpaWUQq/H00x2S/f+uEfme0o9lnEahmv3tJRazg0yB9JXADJ5QyX5a0fhA8yZfyVg40/+aCs4yg7y45GG5TdX612kWFitXI2uDcVzoM5UP56csN+w6jNijQh6R/HM4gFCf30PtlcUIsYP2rIM3h4GANgGrVkpxvy867s2s8ZxxlazH0sB6Rl/qpz1I2Sdpml6svjskGSPFWaw91KdCfXFiYrBYlM9f05tkb16ODFGyynDpxJTlX755YO11xlyH5SgIeP7OHMYVzz0aq6Uh8gN03/G+S1YOZYdDiZ7q5UrzUGiJlMPe5eEj1nLVU94m+8fa7TH167dsYZi7FMV87rMJ6YjJpJnlXjTDDxrRye8R9nWqMnCHvVgnWhKFmNo497weBhrBQFiAvYY6vCsu3lVAB5n02ym0AiMeNjLOCBtLS8yov5b7d9ibY+uiY3Oq93vW5lVa2dDqO0exNDzxm+83txXZ6R7aXSX7oppPeYneO1DvX4K4FTpqZw31swwbtC4C819M1leVMJAAaycFQp9fSliAA7O8CppBqqnpnRYjq775lrb4/fLLSsd03uoLrSnvInt0MPmYy68WekmnEHsctraDOlVwylEw09Nj9S3OmDCtSmSILHJ15YDgM+vBw35ftWRAAqBNQcGTCR6BnWbAJQsXDkdnuf2z36/ebf8y2nu881VuzWeCEOD4JPeth6t3o44rpfZ3BWPGTFZ461jQMEVvH2kCYFpgdQ1ISNOp/CTBwq/9DxElNpO11n3VDkAFoWaysNdSI1l3hne9usEoLTUhVGa0N2eZs1WS5ZdT8kSHK/H3R92mi2HEiq3f6yUZNDQzD2pSCtwFNIVXKJLRLOrj+ScreyM+axA3m/OP5xh6dcrAVh15kXm0hHt/eGRU4Bcq8vOjRh6AL6p3QCSqCvSeWe0rQqgnZWMlZLm66r/L233tXFs57c38iaNCtCkr/+H0HXSdwvTFhqNxe/PgBn8tqIUq4vFCp8yyJbOxScu+H+UrFV0x1n/Sr30t9HRGlNH+S7K6FwuWWc+VX+jzdip/HNRZ8FWB8Kjq6nMLeMXyDvrrfZEklBa5FqmP55UZx9PJ7Z+ec6eiMTm2bwtaVJlu9jDCnJpSnCrjW5fP8WittsFwY5clHmwBMRhVhFjmuEXICk6RxTiS0mHzUYVXcxxEY92NndmTSUEpiu6m3srh0LUsJZ+/UWVjI/qvPBYnVPZ2Lt57u1yfEe6LYgtHPft1urj6qjV3eM+hd0hYuQeaIb+FdrbJzrJjlByQHx8o3KiObWzK9E5sI3epF5327m0SaLResjRijAHkb0sphbeVeyvrTukNmatUmDWObQvD7qPI3eeQgOsef0okihwxOdNX0rOvkyij18zsdXUvbKHjii6MORVyoKtOfIxuGD3D7UPpOc2DWM+V1Ct6YlJPR+qhWjJGagXP/2Zo12p0vyQZ7Y8sdtml2i5d4m/QtYeAY9zDywNUiioArKzC7IGIG3R0Z5FiYRYMxC/68ySzvZyRXJ/8jeNhYcJs+3SppzioUs9ydSWRl/w8xTCXPTB8wx0+9bQ33Co2XrNnzU3ZgIb/X5T90y+4aPkXCwHoQl66//hDF2nx4rVMhXny+B/Arq3W8yZAOzofM76TFqWA5SUZ5asrk3V1TrvN00eJfteSH2b2V529YnWJj63y/pRzmwkNrY3DLS+YNhPnFbblV72hH2zibAnLX+bfU9T7jHYJqFicZutSTRF/DC4WtjrEr9fj4t/m/CIYgelALa9G+XZS81uk5bjrC/BkAOUlKcl6+2Wiba/+k+lNGk72/StAK9Umo2CfIOo7HXV92OhKaPKRIHYAh1KV5EdukYIFmNcawEUJtc8JQLHTnKlQOl1ujScwCds3JEnHQCusYewcmIuoUoLtjJ+bWFuUhWYN1PONN7m8Mu6WvuYbyPEZDOqnqXxDtHqTV++mYu+3OAYOyca2M8JUHhk4NWxlr0B7124BA0dHKmJehRIJdUMSYvLai7XngmmoTspWzVbQbSNvs/6jplOkNgW1HRmf+KzTmvZxq/vd2KaWQfmdLv2rGV1OJUoO2FdEtBtGbllYzypMAHN13NMrRQtVj0fgCkVIT9aH3ubEjsFHODbwrEPmpkLZj6JmYj2j3jdUtyDB7ZilRU+lY78nFpmlotUkj2Lm+4cYi4ezzaSST8XxwyD8cnWXasDGbeQqKikGRhS8gXg0feX9qZ8AxYpbMheewTwlmKRPRYlEHuL9ThrksCaxJ6k5gCme2XtwYAC4ztbrkkCGKWFlzq5pb5712ZfLrbz/B0aZE1+c2MuLmT2BWmXu/83zRe7CQ0TTerW////oFDbUj+EEKisgBnHVsvedFX+WKKH+WL0au9/ub5cg2Tu9vj/o/xD/oc0XRG8fP0P0Y0xsnM5AI6HJEsTUAFnI4OBUA1QRwBQl1Iy7Xm62jr++77P2jdx9tl9b4tFVZVs/mUrd7P5KpXSYGbFz64aZ6oVM7+mFFxVFrZXfPxvApIgsoHgRhr+RovZjpo+v6O3/tfVvlW8uBAbDq6bDW3+FhL/kS0NbQT7BwBaiz6bwEQFuYd+nPhx+6yTc6n5N7d2v+5pnq4tOrueFWbOoWjkdjJsj/dHwBbiZ94ZGzYBqa0nL1EKAJ4ukY4xk7Egobdf7aLA4x2OwoFzZDYmotyS0FWojTsAop8FOg1enzI6wAS8NQ/dyqykS8DWypvAv8luaX37quZeG266aId5x7es+J4VTnEmarBnneyAcA+joQWYZh9GFRqq7jJWj/59U5+nAMIFM8St9wzZuduFbRGDdnWvU5sJAEqbOboALYrK/B70V4WyQMnB0xaO5/nn6bxWLdHXnJwVz7Z8O7RD2cTdZd8iMfua8nCiF10bCoB9Gr/wAjgHJEvXd25MR7cdLNGuAzBB2VO1kZ1rBcw3AcheV4gCQp2Fd0HM6fxWdjxn0JQuy7rA3mRQW1R670dKTztG5VR3dFIsm3tmGtJpLoLkKV0XCDvVVaBQ8VWuwbM5y2UoGpYmamBQddsBQACwq2UDPpm1doiLWnlmqPHD+g91OdQwRSFJC9HUJp23JjVsvTlEa6Vr3XVz28McZbX1ctbnALDfaJhBBvaNoYESXTOJcAxxXXMWcZhgQ4wBAG2ZpgFJAj6ZlTaLC3Sb5vAZ9P8sFBmIX0LKheP3HdEunm2dYvNbE+2lSy/umUEjk53H0Y3eNBqtXDslsSys5PYbjnG4Cq5d0f7k9N5fPNRKABn+AQiwR2V5A4ADi1UotKnvssE0AbariQANaDC+R1UFBlCadSklOfeUv//6dav5X9W3xeO6nu6Ma13Hl9CvzOOVKX44pP2iUH/vSuuI26vWkr7QGirEOR6ze4Ws3V8q2qVaaEthpXxDWWqNJU7v32CO8v35n5mUjjF1/8MSyKacN0P/KGYBvqkjYyXw0EHj9xLJpcEbSutSzCR7l+69xW8dW7WFYZdhJG5udooxU6+0fmS51KpRjyEoI7QW4+OzaHwn0kituKIJKLSddG/h+agsdYu0eSQEvUq3/YJd7fuoLR+Sm6AUkGGTqnJvvpntHX19pWsAsq9rUByT7oDXlCQ9lMaZpWbqy1q1TT2pqSPL70zmHmzRRsTLbRgHC0VTDpcgznbJmgsAgy8Rk6aXrnSUBrMsfRMAC7p9IcGlsaK9VzxilFk7361TQiomCb6hJ655EOoMXOqsfIlULBjiZ+Byuvq6tt0daxfZpHoM5ThBVjfb+MKxOup277reWwsnWCvHEdIhcXh/zW3CZtDUR/3puU4F2yFqTwvQCf0WZwOprVkZkECp+wFRE81JKL6XJ2aMFIOuHmZQOOszOWsYtpQrXZ3dF5fNVdtaxXw3Sg6vil7WHQq3B5MIOU35OT+HmuoChTVvSSc0FPkIfXKJcaUGeJc3gTz5xwZVHui/XSjvyCdpkYYMtpEXmeamgk0460uBsRRAydLFkjXtMlNrets9xQi0Hoe7D10ImdSutOMtqpJ5OMxabp8GPSXb5W6AWIlJnNxKsqh3orEdspE1xl91YmWs0H/lC9AfsjEohPuH0dJxSr5/Ffi0AwC2uwP3hATaXjLx2gINS4DSOmdZ0rvUeY96Zs9mmpj73PVex9w7mzNyJE1Hrfbs1jbpJjdQ6Rj383Zjp6T/+I5bq0xZwPmfzy9tCLh6PRuhkWPHvy/6D7ip86U8/mTy7K0TK5SY/P2bYYmlv/I/HVe2ytRFcxKqx0vUwAGA118kss9SgXleCn1xzneqFbK1uSKlcP5isbbT1mrZlZF5sVJTWU855ePq9bWZ7soYjVol4YnHQBUXbe3qQgFkWSWpZMzCdrDxZB/YJp4mrZDtx/ARxfOl3ZAoDPTMrCYE2Z7NdpX1vok2AZazwUoAAOvXrUjAik3FAy20gaLqZDm9Zdp0rt+zHpmIb1/H1XWs/w7RhbDz+LzEO3UqJN5Fdn3s350yTegKpny9Dj5v8yGNMVDONzQDgNkNMgonoigbZwJaM5JPB56vAnlftNGxl7T1yhdJUBo2buHcypvW06Qnrf9Va4/CWvs5d5q/mde8uVsR01v3ztTkYYubLxsZTkyqSEIDGFxThYO/J/udpwMMCeATvK5tkNTKtd6BhnlFrZj9qUKC9I6pAN5Hd8/aVqzXfn1BwBM2bhatrJ3laGs8t3XUudy2I1Y9pif/BldiEObYjPYQ2+s4sHE4j3MMGdjkCYhufwAUf1x5HGmwbPOpjKQUcztiIWTaBowdKNrIoK2yXzoJAHKZBXESvXkBtq8MWgiowwFA3DaLzLFVW7OINZ/225Y4Y+5p0tprVtHnXlPLVQ2HAro8tnyYHivRCS7lVgiA+wI+l+ZzNM5IP2ciLdbY3qvja3MloQCYNzBQhEq7B16PuQR+LSBY2nqQiSSaiM8tReeXeb/t0XdX9r++UrSNSZQOSn3WJ/6uuCfmOHCL1iMuxS6du9jUCiCYUvFzGkABt+MootO5r6xkspKJvL+/vz9JBEGaAFOaKRWjFA1OqSspxWI2S6iFD333CX2EjB+zSCcmFfHkV9LeKtBPMz1cA0URMiwaaELzCavCLpMhf7ACUhjkfwHQqIwTpQ4Arrq2rAZAEdUhc/3P/FYPEIoDs0tGo1Mm8AGhMGJVDQFmJQQVJACEKFrVPOi9mmipY9kDezqf6AE3kykAaw3ut7rX7Wp1SsJSXlvEkcHie7VwAJoaLD0sYCahc6Q/bVYA2plRyjP8ASA2D4DYWR1PZ2dTAABMOAcAAAAAAJdxH5EWAAAABDZrhixcXlxycmVfYmJcXVlZVG5udWBYUEtWWmpnXF1vc1tbXnJ1Wl1ZV1hueFhcXUqV0DchInAazRk6ZQh1g2X15LzI0NyX8E0bpl3659Zh39+64TBl110wW4S2wVq2A4Up2I0LQAVKQDH9RiofUjwxYZmSGi/2u4Ahh0hOxyI7Ze/J1ucEfmT3xVYDLn8rfbOnmZo2OuSM9S6QWo/PTTWxvPezXZpv+9/+91ZDD4Rfz4Np/zykSm2wn7fu04LU0d3cz0H8IRmh1kfVmmL2PVtAINxo9b8cXKARaGMtdObDtLjeKUDCFBaHAi6F27ULAgLIO2NtnxIYSs6IKp74xbFv2Xmv7xg0Xcf1OgeXEFR+Dt6IZQXPvvQ0qlgnesM5P4c/2ubRGbvn1tA6oNGRlOFxEKxpTdPmCUG3Fb6DeetNQuhJI+ABsq8NA4AA6zPetm2qYNU+Ai+zZO5N1mzt/5at9ft+2cN2ogobjY+wO8dp9NABWdWfJQN0p0GiJV6mN+wLr11k44bBrrduUW+3C8dzQ/xhvsHzp/4mn8/3+vuffP9q/vhV2umvEs6f4v58Qfy40uTHR5cFuq3NGNkEO4D5rRd2AqC0ZKG0pO5Lx3Rn9I60V99nxi6X9sYsYyO8btrUk0xh9FQytAQMLFW4NK07V8f1Tc/cWaPVxISS8nGa81s+Gkgmz6IihFnhMQedCZdVzr1e8ZWiJ32hsA46TqNe+V2w+nmhZ2cHsqOzBAESYTd6r99FhtqOWVpS6xcp1krzq6xpU7zncOqu4zR1FoYdf/moRhjKfXhRY/v7FZvS6s8/+KA1c6Gbh23MMfvM4yQMWoJItEXlciJDvrAzTKfMKyzKorNgE98WNkqSJAG6rSOxvCp0CM131m8cBdBsRS1ZXzfTLxX3r9bI7qZzvzHlK25oNAx9/Tk+dZVdbc9lEi5X/dqJUIAgDDhonUlCYjrKvDS36d0/pwdcSFhiYFLMygEnn+oomB/K/jEIDbLBs3GWAgLoyK9LCYw1HHuqPKtts6nKNYsz0jLrebo8iXJv5tQn23roqswPhtlcecgidaY9q+wSPDovi2hvapHthlCKBmludddLC2PqZRHmieYoYqQ0OXdY+cjo0h916B0AusFbwh4JVC2m8eteoGEJUNo8LTkx1eTTp18r9hByibzWeVhkGBPnputZHvT0rQW86mLAqZx3Q6w7pvxL9gaWZsnrQIDQ1zzRiLhIABup6ZMn1NytUhHlq+czaNWT6BpLAQCyvyNyt6aKpJ2exq+/qFnCxO9Uc7LnIWKZ1dH8zpLkTb9WNiQH8TjpF6zxedf7voKubjROmXuMB3XHMwXgrKGJBG/W17GaDJ4027R1tLAYW4oa+toX7DZM04AmAa6hHbJwEwI63NcUaQDEZhYKLuqsOZu8mu9/tDfbvBByB1NGXocY9sV0Ox59mtvQB7KbXYIu0CcYK4z/FACWKesDh4R88uy7x1sRQBEr/+mFdksKrbpAgsliMx1oALKdC3UWNxdPGx35rJMUkcjGUjUra682W5q10/W3fvUwRhXSLW9v1Fpd2T9P2ZOct6vA6m23BJtmzAwTF++aQCff6Ep92+dDahxFU8a0Blhf45UESqCsWtMApp0DcbYGWtppfNZBBcC8yRPWvZvl1+Zfepb3d+664DMz4tqXCjlU7ZxzTFUXB/pvQkEJROsMw0hnS2IflwQhjGYDOnvUwjEvG4pIsGi/Cyi72hqab2CDagKKa4NVCgBb8LJAC08JpampLM31Rv/EbXOrN9rUs16P3KxsW/JqimuRTfUvYUhplFT125fXFDACX8pRTntSh6A3O0IbPGd7oGnyL4tuE50uvIdLwAR+czOy3YSOTTjrFegg1BC/Y3UxZ/l79r6ePaKNIQYuy+Z9ustsLT7zMnjHSkP7Q+l4i3baTfEpaj7IuV86zfTz433b2Nm31ySNacEq20ZmExJ/m7B7VAUvUECRzXDbyCksz0oiuNVY2houbXjxBFqpiacFgFXsnwl+KqB64bzEcn57l2V9fv6bR9P517b5On6Ve2hPu59DTrq31m4sI2GoyW6NMnxjHt3+11QqA95+HQySdnF8ysa8kMDmd6klnX5l8jhlNeZ8nG8yWhaJTVYlJ9RSGOLW5TCRtwAASqUem+LbhLAYvYd+CnottJSWWKnKTEnTH5905jfL1t2TcTvO1M0dhWqM8jty1PXb05mopF55eYNIKtRrq2gooaWfmgZflAvN0uo3jixY5c1tpQVFiBsyZfGVBSU+3Csm6H4dsqCay/yXbzaCNwxXdq/oWAIAUqUFdcRFiDFkqxMuNCUNQLfEEwBAaW0xxaJfWLYX55qYI/CsqWmKtVxeMrtHaKt7aB6Ps9aXPJpGF0OG3H+AAtx0ga2t6cEBkF9GqzMiuLGpFICa4L94Cw10u43UB/AAVq0V1ufiHUNs4dHzUPehoEwQl5PCqugw2TOYe86cA9WY6rPzU3fGDBrsrrGl1iSvET9AG64DbZKmv4FpnbAWBwEg2zy/qSpgQlENC8Mtb49MsDhJx81WAEqx06DG5X4NUmQwD8rMRK80FG5IE25fh0PCc8AX6EQdBmD35VfqglEwTCPYJ/mBDPgwFjoJUsFFXFtn5zMKzRw/VACTjWEA9k4ie71fejMASqeHSjqX97VK+et7yDIo0HcFMVulg+2f87QffClgn6DBgPOIq66WtEdHoxDqQcUMdssI0AjACM3GsGxWqfmqNTuaZw2czYagvBaiNpFT71hbo6TRsts9gZIevGwD8U2uQpNLdfZHpXlbXJvnkkDm+Jw9HTH0xRjpL0068wd0gLSUXqrA0ZeCFYHyjbBs0wyFX1fbRKMdwKrT1850S6EXigdOfXgqjsJjuo93v4f+rW8ogviByxXH/mZJWpeoZhuD3cm+LIYoZHs1htQgnbftvbOhVsZ9oUHKADLofuiAEI3ckK0RrSlU/ioSNHJahDLGZ4gTGoCnGTSBnTFqh0kfqZlb0K277WoIQCkPhZ5OGBEArB1ng2yZth6id3FYE7XrKWX0NRWrK/8zSCUSWwmR52yh1sHerz0cEmiMZjMQ4MZDl7DaRYb4QEdQthULx6kxpdnLZLPZbm1neeXLCJDqbqOgT20QVqVc31mDd4U5/l1yhv4oURGdMM9HKXRJpa1bmvx/nz1b+gcM8Fy5TzwdBQBJfUWp6hM2dVK3/3WSj7KvS6mNFpm67xztCjqEvRp/PS00KDEuH56pbPLlPcj2wpvBYOCy6Hp/obNFAE6VvjDx4qaymO+xfuBBdRl3qYrI2lj7/Wj6Pt2UC7WosjsFp/sSJ7ysjD91PJ+KIoMV/WJ8reaK3ioF8yaB6Wd8Ic1+oj6FTvui2fq7d9sUaLqiuZoTyi17DUEDPoer0eGACAbvoUuEJ5JqIAgApJpiTa/YlrY7NmccbaXUYShRaGcdh3Z8kGlKFs6BGinZVeUe/kLMx+8nXEXK1wwyDGdj1MzFpohio174OugnKjkmQ2yD7gGBidMAQqFTqgIQMHoPvX6BDsw+YiVL4nmzp4kv6/v5hSn4Lqbx3muR0PqmPn1M6I0Y2yf+FRCaInOy98TMrmKIpv16bYIet+pT3brZOVEkDKmBAzQOv/T6v5zW+1fcEPrn8mjt9BiLCZOpKf6VyRSw5+MDUrM10psRFNWkE87Qd18DT24PhdJZSUx87bakmUe+0BEzw+v5k40z3F7HzspNMrX32OAZaXtbbRKFQww/s9xfhZ2JA67KvLGDWo6VrCVenCgAmVC9+vXxs4CKP1mHi9Nrg80jBIouFMD+6jgKSXSraj4iAFavNpsQuhkdZ0w1BKCkFhUEEAFlJyeTv3Fl2osBYXctPoMKO/paKYGpBh4qu34LdbWtAylmS4/3oGN4GLOBKka7LieAVhDsyCWnydOAmhqUGJxkp6YNZX2kQwJGqQV2LaJjVDrpGdYfD+iQtsC5tfDNd6lmy21LVdUXOt834NXVNq8b1+p0tvV4fUlLyH/T6R3TNc5yuKZQQHGcxQCYrCHhsUrAMUEDTbNe/FSS3jcMNapMJkkHOos9ai4GYNIpZ3j/fyFYC7shTVHPrU95cmvbLlUefpO2iImhNRu0g7FHE9lTH+Zx7kiKTnqlpUw1ZyWGDvt0qDGrW69tYhjEFGQdk25O7SWKgRrzqx40l0LRTdCsAUJ9vUJ3B+I6Ju8MVR+mhgRKxniZyVF98/tp/vcrpUq29j7ZsMoamtitl8kl2Q05R307PI6jjqzHJaMFfOXpcVq97tIugl/Qc930QBxlHB0oU73qn7smGwmUK5i129Mox3FkUUvS4CdLolu3RRQC/GWzAkKZB8TchtlgLjPvDJ0ygEXNs3r8Ukrh8M+u1C3Lb3nuWVD2QwU/mpKaez01HYOn0HXdy+vBoCJmTjJiqWQPOoOuq4ZiHsVR4JZkmtcWQ3EXzs+oyZWnWr8gDPkI/27jVy2qMDElM+AIdsd3xNoIZlcY8hajAFatFTaTNHDw0FdK5+ZE2ri8MDqc+ZN973s0x9yYu/d8lVOrEMENd3SSw/t1XafBq9SZOg3SEWQUZrTiOAO+0TmFMQ1VY69X5ySyJ5vR2OvXa2uIegUQSoUUI1KnhdARRuBE57vodK+0pV2NSAABY3FeGB1q/ql54tA1qapL5cV+7MakKyc3bVbf/4ivnupYMwxddRA7kBD+ZAENDIRAwXH3j5P9duZoPjeuc6NNjlFyHRDIyUYfAFafUpgSmomlK9fvDCX590qhgDrlyRLXcj+uJuO/qCclBpdHY/Hexomeulh2vrZZa4/eujiJu7e2JEwSYJhi8S4URXjLBnMQuv56E9GTaqW0BiCEnl+zSmACVpNYuT4uEOR06UevL7t+JFpirc3E8f6OLf3a6pu8zWuKXBE3B2vrynJU3+8taZvs1cX4czaDxrU24Ul1E51aIGGzgLVA1FrWfsquGQP6uBpAOdESmGUfVpsOuWCYtITJGe//Q4tOoFxSUi43cd6btDz3I8he+kOtc7gRQM50TGRWDPuaopBl0ZAB94DBUVPpEsA0WPVkb4DPCBoqzYIVWnff/h4fIPYbYPfsxylAAFazGXS1gZaIPnQrOZR0XPXiLEviWadiqWnMeY7vnTtf35nnOVHX1s6+JKfCo/L4uHL3/N+Dc4fgIk4367//8pWVfx/sOQErq4Isv+QcoMXfvw/N/TMlpHsqoIKB77/8/Y9TU3GjNVqcP05NgfQNXsc9BLYJJcIjHlhfPVBaSqlnyXdvrZHS2TUomAw7Mg31zTw+D1GEPJuAYu8YD/lOjmikD7PoRhjaYH8vFq8mhh0wsmTSzwz2qyn8p9/2WdkgTockITu5LncW9ahFc2wwTB/g9SHFYj8b1hTEelnc2d1pERfazXYAPr8TLFI1kFtz4W3Slm4AAIf4VSaXVfIcZxZfFs0a6iHNmUM42qWJQh+QN1XiGNbYtToKX7na7KwsCMxNOgJUoUYnoVRtjI+YUQgeCtUnaSc1t9ihIT28Bz6Zfa1nd0aDkVP40NZo+pGwFc4pks6s35aJ2bssMWc2exiYplees96PAmGCtLW1WuYVU6+3JGdBlBM6nViSggdM22xEEVeGO0vtNwCwFXYh0bIIXAHlpRYTc+oMUodaUhkUlHWWdYZ+8fGVhr3w5MpkZ/+01T7ZxEdvghf/vE7lE8uYJmLYwk6aj9AJZBcTj9BKpxFxotpnowEXgs57XobSXc84DkCgb5adC9Q27jjQntGxJQ5Xhe4AT2dnUwAATJAHAAAAAACXcR+RFwAAAFnyZvUsVmpyXl5fXnB1YFpLaW9aV1dZWHd3Wl9eWEtIRGBvWVdoYVlPcG9wYFxcUmtWedhTaSBrIbqcM3rNHBJbmhRMlfql+n6J35VlZ6v3iSJgBSSWMllho7DT2r5qikg6+Lg6x5yBH2r9IycfQr0oywtvSWkbQIOg5ILReVZuDb114CbxAFqN3oDNqMD6UZUGQNxaenqLqTf7LVfculC3mxX2evv14XbmvAtN07OgNyzQGyLjWKB/v2izKmmxcfyewqusv/GB8ji8LjM1JRmwBMfz/90hxgdMvWqebWty24pHDl0AiFweuX9/nLJgtABGndupKhkvE9Dsi3zIcbsAWIL5mDFKS+Gc/751zxdNdP3NXI4k6v2tVkjM0lw18bk/6KYeWx6SXI0LRe3JtL06TcZLAFjQ5PfhUUCRWrnOxRhrzNlQkdfNt2bmBhqiB5e626z3fgcQr6cxO5f11igJmQFOmQWoTN71wjJ35nJlNlhKRW0AEIK43FRVpa+t9Pz2WJc6lrer8USbrXkj1XFgfYx5l+AguViDTdPnU3nMLpM7ANcjA/cMXFDRdDvbFlnQGA0MkISm77YS8CFwVDEBToNFVJvTaOuWDQ/dy7UGiJ/ylI5KfXde/5rrfnkm3Xrn+b2Xw9CWkj3CMFKuXKb9zIWRqSX/62rW1I9x5npJIXkMFRq/TYqZDodtyxs5AabgN42ZmPmY6NE8HldRBUp7vawXo3qwTvk9lCqzQIPzAQd0c86EPE9d82+2e8x69Ckm7ClXNEd1GDwXHZw3yPX8hWIjIDTkh8vWVFISMByMfDocBcVaCQ98qSwaDx9+oL9LoNrV6RjowOPTmxoHWoc+6q0SDWFtHvrsg86wxS+GQidq345bNv9N838un50GGT1+ILficrDExZoL9sLO7ZrDzo8RxzAQ5nASjezQB0zb0Exp6hGspNXXXcQUb24Me5TLWQHzd4PFQDOBBnKjlIlNAWCbx6ImCFR7SfoyS9bnfrV930U/bbOHYZ7e5rOBa5U8I7LTCEXqaxd7UJeApZDYOMwGmO/CUL1dpjuLS2XFEygJMXyJWgVV1m/wxynLjR/nwqrcU1b7tIE7lJ+v5d+H0Rrl/lXHON5K5QG+qaMCTphhntyZ1w8JQMlSQinpNOek2/M+v/O6z2thgl5h2r7909vmqpXpTiijPWd2X7JDbMwiwXT1rGw789py0V0hhxDduU6WuFImCorvAz114gkPVlueeUz2oi/MknOUfRmdVYJgCMUT7a2E6vQk1+f8GhO+qxvChpJUK2ZenzPGHfGVl1T801x+qZ/7rZZ03PvuqnpqO99WRZuC0JM8qxu9rvhp619TPldKh+IXHWFX4I4C2CYa4SCp4z/34IJbWLsgpFLJEoeGaDR0k9aUD3NSHAC+lYswXNEEW7aW73XnJOVriK9cbd9w/Mznv5gxb+qrnqqu/ToNU3bDE7kfcemy9CRuEpsmW1ayC0C1lpDd6CtplgkFHF6eH1WsNUUghyWzVrzSVbO6A9uJBwDCgWtwNgB2cFaeUXHQqjrtMf9+vrdu0T0xrec+ipbah82Ny3Q/+HYXzGVLRdHG3CIenAagPxAvAWzwIe265vHbNdQahNJvXA0wEwS6nxtsjyYYtWLWhF8/CRpaQMmSJWmVo8N59tUfT1Qrb9khHI9NFXKw7bNcPVWaD0BniCintptJtICIy9Adxz8WME6Ez4pRdNz3709wPSU0/PljoKfgAFB+z+Xn55PfPSy0///VAHDKlAW6r2vqRAgAzvrkJAHi56wk7+c76j7Wq7lHc966jrOYt1EGWU2Gm+3umDz0fKy1hTCNV80/Mroy2QACq05oEEF5iGVAGa3aXM3Zhcpm7+/8RFQ66FyzU4kH2ORWjHmzwvOe10npAhePjq97W9uA0wG2qalzIjxMiHndSIBsjEwNrJ6Jrpk+X6K+M/3uRDKpz42d3X5mnFVn0SBj7+apdm0ONoGKuWkQFQvso+lXsx7GcGEpGrqzh8b00gig7NgskK55dXaFRsqAFgC2o670Cc2YKmJd+bpKIED1maps3US7PL99nO25b6XYQZ8br13rjE7MeDr1FazzeUko5Wi8DTUhz7atJQ1IdDEMhpoFpmJACxy69fLryZgO8NGq17cN9QCyjWPwkyVnMmpwVhYEUCelyrUS8xxfe/zvlV33Y7kpZMIhtP3mXEsVjWwcBOCwTJ0tz7Gq6n6285v1aLKABkWyJG0quC5ujakQOpLZeynhAKCmelnzJgCqb2vvKYsw1wzYOivtSQJhVnPOGdJ/jlvUf3Vt1eTtO4qhJDTjc/kj9iHfyqFAp28KqcwSvovcONlY7JiA/HVk3QCwl3UHXdavgdTluG/YtAZNidRn7dfQAKZrc+WTN3SvFSKvvLMC4UWAjVNwzlyaOdr1OKZ577qoHFzoIlNhmt14npyyc5rJ/vizVddN1Z0fH5kEBq+OEeLl5P7i6MuBC9nqENCA7IjViiUlvgAdAB2imxtu2KJ0REifXwuHFqrT4py+ZHuP/9ec7XFbbkdnNg87quoY6uyoY/9kK0ZN0RpialwnFsD1pERD1ZXDEisFvqpmAW5LZlc4Ty99TtOV6tYf42/lyY+fOw8fs1ZKtFPz9/LE+venrtxxDhf7o+P+qnGfbz3zALqrrmRtGH1C4EXvTPlmGuBQWnislIzbl5d73q7b0Z/1fPikJ0iev4eF7F7JrVnGu+2hfhWvNU/SON7XMafmx+fmNqhIqrs5mLpxMIaFp072urTbFdKbHyzaCXWdKHj9pBNEab3KHP/mhYdNR73OX6r2rKZjfmQAwqupsxnOSwCd+HWPgQQ2rqr4lr5+tce3jGtxU+tiePdN9Y2hTbmR0dtzhFKM1KKhQTimS2VefVr8AISHiTbLEq2MCSE3PTK/J8rXFiWHUgOty30VYTJ3LTABwqmj8QZJh+Xozq+NJAFKOedy62xVaq+JtMUibRKyrSgcbpwXbMmGb9z4cHELXVR6hXLA4IVpXU6y7QS7UQDChl06yAY/VHsI2eUcWQN6k5GSZCZP3e3qnW1ThuYENAC+qTtppyJa7JKde1YCVIZjXrncpc3y7P3ed2/m1lj+UZH1PD2WmS5zHbODuU0Z9TWG4hHfMHMGBsujsaTDaCG/adc+aBKwSeyjIAwrMgNtah3goqvqXrFxEzPS9CgAupE7cLaimtmkw/7uBAzimzy1finU77q/9bTpe6O7NjYN9mnSfbpnWEGuwdcDfcoshBXXaBGlwyyG6QC30AECrzQwzTJzkb7BReA5XE46jMm5B3h7MBsSAb5ve+721MH6OVP6lWgGFoivSli7peV63m3Rzp51M7VJoVt+tjRFvSKlhcSJkbTUA15tZGM9vGlB2lNwpFMFGpOV2cEUIMCkzQkIAb5zh5BfJjVDlJZ9fi0tYTBTLiDSFu+StzPLpF5OMzUyBlPnqcNjEEft6C8okfYI4MYKl/KlvofclgCSAxObXMChN7PTLaxoAMJzByS2pCvQnNJnBSdh0KoEz5V136GdmtnjSV4OrSQaQe483r5hLJ30t9s3m/JeholYUscUNIhlnY6JRcSb5gHTAaEDsm8b67dTtIBzp9GvrJEgEb8LL8kWy0FF83+PmCZ1d1gU/6yJRI2SvFXFm6u/ZsH1nuhhaiwFA7Oz2AuT4NJM+FcoUlKZWCVF/zVMxUH+/////wanLGf+/5VMo94KKwF0tnObiT+OUIkR+bWQBIn50oXS4rTtF3u3rv0SWXs2HXWkSdzeS+1pd2s2T59tHsbeWgMTi5W2mxbDaRnmYjvmqRVp90S334HrSGb8eKza4DPUXItla4QbXHBw/Olq566j8lLmqXedHrzn6A40O6ADrndl5XQXQ7dKb/UrgjgqxO/kqeuxbim/9+eZ2btqpTtZZ2Z9fx0RYzlQktaomXn3Fo6uU8E5dURgtqbPHTva8IFLnV5Hxpj75RhysI652pc1PIAODzrujweuga0yzBwEex1mj9+a+ucpz45ve9S50aWzsehUG/KRmcN4dEHcwjwh3L0/vvCq9OFqz7CxqxW6pRMdppiGsx3QgF80rb+d8qzW8oadYtd4XRJnqW6CAgGei4w7GWYSlvO8guOLABcAMCwBUIcYL2zJsuua4/zn9/m+/66ylBw1JqMiiC4BkI4vxHWec77Rlbp3jrHigMsdJ5dAqpe5MLsQ4XtzWemcufqr0sURRTkrU3KKkoapnuL8798f6ThgApajhEuKjsG6dfi8BiSBTrvTsjhjek07lS3LFdvWX6ZWtYTwAX/XhCwiS6sn+jP4CQBL5swJgideVSlaJrVFAJvVLDsTflAyqubl4kxjknNLCweNQ0vYbFw3UhusBcVMoACCn1yCIZaESevMd0UOHlhiAFjznFvY+m/7s1/6tq58kdYK6/o1NInKi5L0J+hkv5sh8C5YmgY2vZz83YMCgCIKJLFjDYAx9oALwPoSHNQT83ahaFbHCbbGAY5pilpK6QO7bY/eq5GPI1CnXNnzpHfbzjomn79gbHs4wzOKZWLoq2XNvvLmzSKQKmQeaCtr0bAILADT5GlRYoMq8TCX3Dt5FUBacw+eYQB2icQqgj7Eui01/A9GQGCreaG0lKNVaa9f13rTekXOW7m3WRu/pnKzm+pahAj7Waav8XY2GCsvasDGn8RGRjSD9r9hVgp8Mf4JMEo9rizWj7tJI25wbMHVsjWuII6pQ8RxBt+iLVPmtAT8hXEqDkEAWpkFZRiFwZb5xS32AfZYoC8l539r1vuS/lktzdnN7VyvmHf+M2iloNnHkpPtg6MYejsBS/aRoW3voUgnMQDLbt+MexdbNJc5NnqLqqJ4KpsuFM9M12Lmdt8rdTP0T/Vn/BnzyKYsjQFu6K3+Q/EAtq1GgSGi0LW65OxtdS2AqpillJz+yFN70z5nvvTLN+rw3fv6L9Kq2Mr3lMuia/y6/LmQiDQbzWZUvWGk6+u+mDpHV7SBc37vtuOVxMC6WKL324lfojlVcbl7P84EO5jHXm2egnDZNaM/h6qn169VTcKpqbFwjoatTnjdiGxJYJaWNCvN23e3X78s8jZLw1gMMel5qnCm7iKpXD31CGl/jl/X7jWEEKkXtNH0M5va6TiooWZDvhBaHc2qEECsUIgmvSgc1BHTkoveWexEDiSNCcK5s7FbY1Eh0OWclXZGAltqpuu3lvmdz9a3lt+b8gzTdqleQOutjzXsIMy2fo6Lkl0JcQoq0zUEoBu3ugNJiuVaNn0bhS8SBjVEVVEKcM6NRHMQk9/0afA/TSQPxsNbqb1F7NqmuU+a8ysIVQKjU3keS7358V/+Wfs72mZa8bptvZpZm8rW2ypWbMLPREgvH3oQjLEI1IlfUsFQFP1uRi94vfRw15IijWIGJTlMyAltB706cXVQ3APCw+vmbs1BsNORHcxZWSMlYLWpeR7LpGOr801v80tjZh+t/sHQwQ31U880buwS3CZABWzb4bUVKdFi0ykYFOfxRq5bAYp5unfCR1pPMeiNmOwAwrOridPM4R3L7OxfCwnwUUoppUyl/7JW+sX67et6fUmgPogY6nO1cq3h3SsKhAUm0kNATU68ImV1ZRMIW1X2xg1yg8CHRzkWDHGwu127EC9IkXFOYbHeLxvsjHtcEScMVWfMZRbXS+oJJwBPZ2dTAABM6AcAAAAAAJdxH5EYAAAA1KUqQSx7XFZUWlxZV1pucXB2Y1lcZlteX11XVVdaXWBVYlxcWVpqcnB1dVhXaWqAX77BAfngQAHOipA4nFL6WJnNcr3W37xZfrTZMluk+rxpskT9Xcbr5Sk4CNAcl3s+VTFIfygnHbNlQsWF3z5wHSsaswQde2dkqZ759Y1wv6uIizpracs2rMoeZGok1BF8PvxYIptd2t1BuLm4fgshXdpsRcfbrknIrRevAL7FHY9Ht8Ee7mcOEgKAgOppFm5llY57dKqrTAWkFCpNm2r5/oWkk91pmna1qX98dYgyTLX0APapyfanKF61o0YNh1dIOLoqpopNwDuxYW47U2gTNoRleALFYwwAspWB+HPx6I6O5ejsKiEODDoBAYdz5WkuKU/LL1vC3jSNf+ABR4w5qibMNNU/Ech24BVp9pG+AjN8LwUmnaV6WUMRCzaLuCIuyzwmeK2Z0Nfe/MYJNAKqi2OhcfW3BH4FntcgsAIerWlaa8rSHnTVW25/YcHb9JdY4l2z0Kl8m9nIpL2DhVKGgGJ/MYCNm5mYVfSBnN7sn6Dca0jdoNrG+G2/rgG2vW2FpwOuk3NhLeV9DOCM9ysa6FKAHC03+D31b7IsmmYlXdspZrHyPXTo11NxAeJ8qI+fWJ0TT03JeaWaJYFpiAKgzmpl9U3AEYl+QeHZ3lcNDaYviq9ulhXpiCk+gAeinetVObrd38CZ3emlHShVMfG5adpu6yHLnNPM7dym2a/e1G5XbkL3/3lR4NDHSX2WLeiLaw2QXe6fWAVA37BZilOEHyxtrJXCs2GfswElnE8ux6E5GjE6RdAcDaqn656BFmjUFTn1zq8AbYPu9hDS9Hib2z8L2iOmvQ2eYzNdEWAoXrGfB517GMyNDkTSfxjzxY6oyi3NngRYiRjbnyFGULYZIdAnBbAnb1PF8zDAw9HMUMIEnp9LbSeiKeCAeAUa9CSrxecm1/qW/l6Ltstifk3KHZsmrfv1WXRfAwx6fHClKas0a6289yGBGh4PJxoAv2jx8G2kzmUa4YEXmDPGTsg22IAEihoufwQAlo1r7yzCJ4el/vS7JyKB6pxCnk6fmrPV3G7M8hqJ2GufbNyML3uv7YSuatl5rPOA0dK361BXBXDFKfKSEibsJ2RZHBpPNFzQURYrNNNzlH2XzL6HA7CcZwoAfmld9CMo8wykz0oELpG2LHxW8jrT7d54upRFl7LV2PEE59N/qjxn7ooBtiu38Q8u96Cd/+oFybhBWBI3SnAWU6Lw8f/XYlXg/9V8w3F/2s8FaHf8u7oLTMm3VydhNFXxXeY1GkKlUo8El4wavAdyf6hSEEHPBNgplZ5Tmr5/yewLee/CHRcv8a7LMR5zH4f2ImeON2ik0V1Rh6cdwIYFso/YsBlViQKZq4r/sb0wrWNGtgZlyvIoaJsZQa+3ucJObpHVCSoi782GNSYvnUF+FZsyceZ4o7WFaR6/31LXAFqnUutFASp1+AdC2zI4RAIAWUrh/PzC+V9ux1rvk+6VzJrSytogYlqtD1Ittrcsj493nuc9Wx3zv4peD5dCaI5IKbtTxQzVnKyegHx4d8dU1phj/DN+iP6MlqvW7ChBjQt66EDETREHpKK/gIkt8Qe+tzMDSiwVtjjzdnAGShYei1+cr29ju7LjuL/fsh6bfXAxBT+ny3l3w6aw2ksdb162H7DCmqOupsj15c1unsGto7QyTzPMNjGlRJ2Q66mgsJYh/gS7+dFQdl3UJedvb2/25WrTot9vEp3bMwmns21lnk2S3YgDwrGdUnQgYbY6aZNX1dwlUJ2bhdv8/u1+i9u6bW37qoNsW+s7147hmvMlnFYH2VMwJnC6VKkxqumL6GHQZOuqFYCOS1X+xcvq9IDGWOcOjG+XLJMz9pV7oq4Q/8Ab5nCbENMEvqkpsWJQdLW+1bZeOSNICVttqtflyeMfZ7NHynIva+mxZL6sVO6hpOEsu87ZyAytZBqQGqJA+IWGGVDA3HLJdB1nlwHF1MI2wibpRsX3ScD3j1mo9FKYHQC+pyVz92DFajO29a+NhDw2zaJtk75I8sr/t3sk/2AYF4Mvhf2QX2vmDrbtdcFnsQgzLeqMLZikjzY5oLF6uTFluSqpgEkb3Sicx3gYggs5nXdasTgmCbwua++BCb6ZA/abZu/LYSHL1lWCUxvQ1ACAGSeWdLlnffb8vLW1a2ruT0rmakttJfle689FUthxDI3R5fgLAm1u9yfU1RaG5C9HFhC3seuQVn5Tq31Sj3HKkDQlNCG3R+4hrBDofbhDV0udA76Ti7aZnfMMyc6c1+AY1lfqxU11kqw9u+QlvfenUqlULQ+ygU7T7d36y/twYpZD9F8gYpYfDEX244oBp/l5LIoQuFz9FSSzRbGd5qBZVD4UhULAMR20BlK3qAO+nXN0ggkFrH9FI0h0buNamN/TfrLU+DXRRp7NJ2nrmF5sndl2oL+Uhvp4O6Prpm9GankLhrAfvCvJ9wCJgkP1z6ldgjZn37rgGn4oqrpqsj2RdbQ1sRQCWGibtNQkwpuDdafpSErsx33tBMmLABiw1SZnHt96vJUva9auldc6TTApilQpKtNWVQ37vUidZrsS05rmmpLOUfOEzarkjUECDWE1bL9tCTTTzYHFxXTdFgWvEy6KBsCrlV73wQO+m0v2Ni1KQ9wOwfkVEEmvoro8C/N4m9u+Ziltaa3/jHckKq+WGQxhqzLPfhuTITnGuyn4sD+RjuDoLrc7pAaAV7EJD7Z7qwDPwDE5gt0ulbJNCF1HJAC3nFFTsie6gwP2Vs2M2dQFvAKAByhZBznz+Jb+VnPlbVuz0zOuG94Fmsiv68A/qgluDtkGaaTNsBquzs5rKCh8UjipNMqCfIlBqzdha1kTRDM7bcvZBLTWLmkMMwGucR12U3wZNUGCX+smnlQYzS3SyVJTM3kTjtTTRfTKP9vd4tTVy61jlFwB44j3AN+Obhb0t83uvbzTLGf3dNPacHQP5G6Oreg9mdEFjYCLUkzH1gABpn0d90brAEvOSrR6IjDE52nNWNtZsqfJU/LN8u0N0uD48U2/6vFBTtdN0OOP40yiNy6ACaDcfiyXqUSAQTjUBxWTG8ReUVPaxcZaxT8jpxZ7r3gogiEAooUqephsAszd93+IZPCkZGYmU57y+G9fv6Y2lltj9q+zdqp7XR6/FsGNCQJRXDHFo0oA5Fy6UjEsYAHahuqqBBBopznszLH3oE70lxI7JtBZSApcmP05ra0AnpnA/RGLaAXzv+Bk0sJmtRbpjspus3W3OM51lEId032HdFbi540Y5SN6ytRfvP5djBRmELuEKEIZixdzzIB3QzPIi1Y7DUxUGicFNoOiLjZEru5aXauRAMSYlVULkoma+kjaRLD17hrTAlhADQAl5+VmPt08tbQTa7c3TQ1qfqjUSdUyFy7IoJFUzrXjZWjPAzR81OiMCccTjZ4yEwLC8HTKcHAfIUtr7+Ba6/ospSHd5x4DMKuk50f5HHAAio0cuyftIVrXI/vvlxhMsPiL1KbztWvzr9x1rrl67mD/BuYSsOi8PkfXrPL2nYVTkPARNq+BHS0fRgdPI5/+BuC+Ew1tmPA0lupHNL7KAgogCDsAGnKPWdkaz3FB1+HgdJVmDSSUTwANiM/l9HTaZnmuqnVuW4r6t9I8LanaDQBFW3VH2dDs4Jtt6ZCUxW3AaT3GLrAJSMq9QyRgdMvszaGAkVWTBQFGNF/td/xHNBY55QFc//EBWo89bNStTMGih6SvEX+sHBTw0rMil1GcWVvrYXGOWq/e8ie22E/QUwQzG+42fXl/xeI3ZwJQvLDfAf36dRQAyzqz6LUYekA/sZDM6puKBrNYsK3NmZ1O5nN9ewFSmZVkfRld87rEofGgpKID/YyNyzkdBSzN/6plJn1rCDuiMDxN6AnsfO3VT2kj/89gxqUSZ9umYSCYZLVKBhybMUra7gZQ87oeJ2M9oQvZhUNKrNM16UaB2aXsBlqPMaJvpWtNxJndGetKSSY1qjKipHLpxLe1WViyafZlxz22+8nG0kLr090yojCBObzrQC9i2fsWTWDW920DQLyVVhCb2hjAzEK1HAYJ6R+QX88t0vB66KYOUoU8m+MCwtP9PrqXPNGgLi1+WmQyt61P9dy3OSNLbe9OUz0MmU198lzh/kbyXQyXHrrMnLvErsEBVn39AcxpbIfdgk5XBYCnsryMphnKVa/qYVFW9UNqHgoBNnWaAoACnNE3OaBByYwV+kLHdNeXfW3rir1J8rj0gIVPBLZp80JntNT51XXWQ5DUJ7m8wk0EoFsxuK9XlSOYppvE4y3U/KHNlektcXWrrRBurUL3IpozgT3//2tmKvL9l/1jnCqWQRmLCSKB/UKnmEJELPDohggGlOas0BeJ+/Vd+f2/PGnr3wsxZ44PXbjeRuwqskw2h7FDWdHt5YwBawlqw63HugXcDU6C6KoTGJYMg5KSmBrDaphvfUuMBFIr9JtdPOT7PrW9W8SMmHOSfJqVO+ye/TSLmQ0OAD6PdeEKAMAZlNlABT98AAAllrqUQpp1+m29fVdVe4tHvtMlVatZkzizH/cwrtPaKqujDS60Glo43LR05njY2A/kkOUKcX0TaYzVBzMWfela/BfvJWDm3bQO24YcDrpohyYE17v0aWTIoQ7ixqyOigBOrzUyVzcRmNad8PD+nEIn4UQCQF1zSktJPPf7z7++aSl5x7Io1TLZxRo349RnWZvrxv+dKwhiy6Yo5nsDvM1ftQQSZ9LFFT9g9Ycc95DFsYiuPbuxf28+W8t+nF+683NbfIbYFztzqvqz0fX9Rwmjo5lbAyROs9NUZ5nlwnp4GVwolCpCaRBwANvg9JTOEjX3Sfdw3MI8OzjjWI3q6rX6xxwaStW3Z08U5U0tmQeBlVjccFz7CoheC8HLtL2mQsJZSGKxudYuEGXI/tWohrEdF+eybnRCVBBXl/m1YHADO867hOuqsmndOgk6pRNmxnUqsjrhoS5NMxmgZFpUHLfq1vsaITU1ZYwNq0JxKHDts0RRrwtY/IyPpAHoZ1p89wEF5bOgX6Mn2atyaCaHQMoaNEu2A2hKEWE1izEtcqRz+kMHIperzuTm8Ip4eBcyQz0DAB/YTa5qpe9fT/a/nom2/VKpEDxhMrKKfQM84ykBUEz188DIbmbuNy4JvGhwPrQdIUHiWXx7TfEETTEu4074Gr2dvOr8AB8ANmd9JhaA5CTMj3fvnzJ7DLaVZUZPB9s9tvNNI9Y5q1fDTdkqdAhMCfgq8TEnpGd276XpU7E3rkAiuaZqzJNd/yJHnojmwCJLoTgTrSuUuvdu0rGEcTWTM2pYyfdm8euU+sbrYNFb28ciJp996kiABrYeupVPS4NZ8yx1YuIf+RL58q/tnKMunAb6dDTX2LKnqvt41nUQeHRnwS63ztxk18ygnfHnw3e23E2A/6rVcY0FKaxScVDaGo4bLf7KZcIkiGfxGysJW34cp0hvjXFl8LUOADqldXRBAyBo66H8gkjGwQwA4nehdEZHVb+n5hbZ0f2a/Ppl0cxIKlJmnco55fjccfopzFmrI15e4lwoVJ/le1y/l4m/FJs4u8Wbg84iDCOyjpbIMoWam0fjPteP4fIm4tBOloO3Y+lTiIaEaEul2ouLyys1vOCow6ViCXbfUMAAQpt1dgEgoOt5LNoILCNUV1M66pbf5r6r7pf33WHYcDsMp2LWXYw7t/0xHD2+yaiPMzMu/mpm79RsYN6s49FvrKxxhm2EXRoZJu3u4jUlNYXZPbeYyQ+8ZQUcQMkLdwZPZ2dTAABMQAgAAAAAAJdxH5EZAAAAJSFxfyxiX1lceHNdXF1aXFpdW3B2d3BaWFt1d1xaV1RTamdeXFloa2NfW2FbXl5ZWEq1FpmtEnoVzHxnlI5uLIB9ZVpk/eX3Nv3v91qbvUmjvwc0lP7E3JcZ0k5Rm1NPZ+kzQNjgUSAOxDYSZiOmJtU5yK6Ai+9O0bU46s82xSIFdDa2+KexmLWhh7BW/Ne1mXwCRsFR6aUItdqMtGw/p0pPGuydXFOdv9/e7NF1fZ6KgvVcF81hDleSfZ1TGpBz+mgaoI1OrXYbjWHmtQRHVNoik9ONKE0nG9gvhZ+tFFxPz25KdiM025bokxwKaaPkBAAew1PlkCaGCOrfQ3YJO7Ct5JpF6o7JbzfNu1qOZxvX43TdePfQSPk9M9T05CPAM9RIZOgNKV1b8IfutVTAOszeOkZTVD0ZsJVXELrYhX9QXHPLhj0FdVRfAiLDE+Fynr5aoMd5D+96ox2wtTylw3Nuqc1+R4o8trmYW/dZsZ8G3XNvoBsW5fA+gAOV9cd+Ug02LvgUQ4cCZUH7tda4pm/p55l0V33OAXNJky8K0bk2oMkICUpJTr0TDgoAJB6qroTgier0pZS60DT5778eld0zmi2/+FO+oHeIWu88d0GtxnHXUVc3yRdeccT+e+7UVIkRLPxI08ra6sIKwu31mUCcL9D9s+Wj41iv5JTA5+fYuKqWsIC4+0qYmfRnlvcKHaY0tfWvEDeYY6HEGBAfSsM9aSISoOrZXNiPPkHCQQIl61JKySn6/ej6oxqLSqlN7aWoBTiE7keX8ykDr13rtDZuhmzqUVIyCPJX+CVJuYgmz6AvAdz7kdD6JlUoeHhevYqNt/J2UnXP51GYtl3o2VtcUwihW4Nb8sy23M2ZDQzZE1KdOetEbRbJXKJnWJfzYgG2mFwu4rzkv2v/Y5wkqZvbvycsZoUmbqZgN6eb1Sm2eeGY3J6Z9Qn6V82y1PiNDjCmxgvn3NB1iNGHOc8thnLMoqCUdNw01i3KMIpDA0qbUTpy4uJ+sbb/UL5soK8DSga5XNR9/fM+P6amm4Koi051TKehqryKoR2/kMndcjOp6wsLHIjOta5ISbRFFB+MqurA4vp9BQZafeoaySkao2EoBSCgkza2U3cFTpM868vEHKw8h+qhzxKhdMIspirq9v/X+v2ahdZYZWdyc/sRNz2t7Glq4LGdrvjEN6EoH47kGkFM0UOPG2pKKQBv/nL9rR46G+sxscS2blsDLn188B0n8UPBOlU9VpG0Z7qNh8VPTlWP9W9FdAWYcc0Ub5xrc1tvdH0teUuWzfXq3qgsSZAiLS7eLxI/kH+Jw/ITjmghxn8FoM3LoW8VcH14GUBzURnK9UTjQsVXh4qm24mcCTgNTp8yunDxY8hpHXtGpw+ibsJbqtsmnWhfye/t594fm9RTNa0Q7eHboT67v3JDLW3U5gGLcE8MeLNefcfThDRosw0ALO4bwZLYphAc/A/LCglfN8qnnR1MFJ13yw1Om1mL8xSBRevsPKoiD+DzVlKlrnus+xfR9LOlCvOd1oXizsNWVt4WXB9VOndFm6OKaquQSAfuN9b3CZa62f1rHlSRT8fcAN0heb23Wh+7HYna66YKgJ+l2AQ2m6uEzNqPCey/Rxd6NXgtbvLkXOZeKc1ujbm+VL+mXv3W31ZxnHuaDZzCVjkkYZgsZELuqhs3gxOucgDAzl7E0CNbhmm9CJi8GY2Xy30JimBCyK60x6m4uWFpAgA2m1sO07DQsLUVj270ElTET1tajPM2yy9mqune5Kmcc5V9WaWzDXhai4pt+4sW2Vmi+MeFokQbIo+aYOA6GpgqDVk9tkXMpjQcvH5mDGpqH1CNtJYGF6kPpxEkOoMVB9urMjRh8ig6QkYy61FKSY7m3v33vl2a/TbHuWL58lhERB+vuhaAaRNl+FDDhy4tkVMNWKm6ILI4Nk5wzno2LjyEeWGb2E1Ef8tbUPjDaBitZr3k4SHlM8Etpt/blpR6hC56q9jvkpl58zLAPSKNq94FdwEkeRQt2gMorUuhtMjaxeRH33bN0lz/rcodXyEL5e2IUfMJk9OF4NYrCms5M0DShehdSJGDTS5Vk1UCIowxKolCKtdj1yuevHSMr5j7HXNyiRdqRL6goLlVo++HXVZc2Yi6tabaxYZDNMc6BjlvEwBGr6tM5zajYDS/R+geOVjY49fxS0nqa37rL2+Sd3lTX4LP8ye2stnUl2X05dDob+eCp/cYjaZ1FxpauwhPT3Sbuc9WCOR2eQteJwquyjkoD5tz4y51NPWvbIV+a/gnMFmVpyCPxJEZOZ+4CZTGn5E7X2hLFRsXA0qrE0HVFIhWNe6O/Kg1shueUHKez0oW0v9fk+VPTZqmfkxEyGnPzdRssoQiiQe4tgjPRcA1xFliwlcFOoBn62gePgBV2izVPh5lh6LxwMdttgrvFDLLi4XGzdXDY7cHaJcRswx168dZQ9QzbDDskwNGpz1Dz13hsGprnkesUxt62Afhmiy3v6hmHcedo/wL2Iv2S5C2vQNVqOzt7xNm85AyBnWJMeOlmrdSRK7HVtP2Y3SiJ63Z45KY7ERCLFHQlPlBbzHZPILpwAFSpVUHOuEFqjI/a6JuwPkukSvP1W+Xf2ZmnW/If8fZEzvvl7GYm+Aj5VSjqtNzYNjMZWZmiy+iLEkxmeVtOu/1xQ2RFEW2ix2JzP7WUlnCe6ZDy1ZtWioAPpN1CjBxwLblmU5CxeVtQYt0PMfz5uvT5uf17/xRvsxpPX709GTqEKKYBA56vIc5vtvVv6CX4hpGoygaptN5muSJb5NsY08qfYlZFh9Zi2H50SaA+cOebAP2ATqDU4vYRCLMBs9kpMQQP37Sz3hR1ce94mrWZY2jPuu2tzl4PF2bmiis3b8N4dnZmdBvVZoezhlBx/BsUg8SCM3Pxr99huhIHMEhX6iQyqTuP730XXl1SHVNiSsv1s7XUtx/LJ3QhmAT3WnYQeEk52RXsVJgDjKFWxIk3QE8XDG7MZWk5EZf5utU69KRXXvzu0+6jdxpvg/yhLHqiVVmT9unhEwrpCizNQT/ipBcO8MKo2boeJXOW3YkIZPX9uxXQSCzVwj55uhSTD0HWcyNZEhTdeSa7i3pxD1kU3VcRo81T3hAK9TJsk+Ra2sANpE9CxSNwNL4QZ+54fFTcvEgl7aOrN7j3jZHW7dT8TLjzbNpirGByq7xo9xMYWLiqQpFiHZkQBUWmjqv09akJF2hSkIuC5eCw4mPu0J8CwB8Lvk/nRIA5XUCrwM6iVECEUiwmjOsXEjcbMcZAAAFTyVd61Zvt1n7Z9oLs+GJYfwVGvIRzTNo7VTb+JEbO5BTc+/kKgqwEeYoSZwwVpg9OQ7s8DhIJMl0FBOAeYZ3zJqTOozdvwkaexMwYcLFEUmd4f0p8zj25lyuYW9uv4buzStMvv/DVwNU0d0P8pfKdC3TZ80xuoTGRR0duCSZn889JJIdsAknGjk85NsfJq0r3KEGxIWf2g9GJv8aBAAOhVvEYaKTVmSN6wzvSuYgid9EuZgl9c1yRfvLk6uhIRN7UTtdkgVfowHFj/Q9MRN0g9CiCLzLX4wLI+ZvCzu2wWDoQxxhCQsAR2i/zpNwgCOBhQYWiVOikw6ECg/ra0JiyaYmF/Nrn3aJqifYojBf17e9UospeGMDdfxLzKAwYtojUHdFTRGQhtBMU8eUDYzEyFNSunEtblEBbv54za5WEEc+CphaAZKpRoFBS4RlZ860eEtVBSg5z8uspO/W3p77uZ9pvXPm+bImJ5GJW3tkztlUl53vkf4EDah/NGABAEqvy4C9hyLQMlowWenfaAGj5X/Drbm1AnB285Whp8BRvvL5XwsdV4aVv6quyhi08gDCp2vg7iCAwTvrvrqWKQLMZsZK5pxpMrfNnrvu96S8rnrntkP56s0Mzj5hBbqn139E30RNUqrlTkhoI9Qmh+rN6PhYQqvS65zeS4EWFHM+gEW8LgSPJ5JxZi4OtIQmWoDbGScqu/IAvqfraCVA2WP0ShFmTQZsQdVZ4ssnLXPd8l5Kc8xxeyz1VNmX750vne1gPHrrwTjxe+OMlYJSNdyh/ZnmYij2xqDR7SJKoeZO+LKl0Jvjx+JJSh7BkK4zPI9nOMQDAL6XO22UaE/KKrZ/d8IAW8tN55cs9dX6i9SeqSmoz6borXMoD3N/tZ3WlCc5lfA5O/d002weRXHAxl6lA2XYf8C7p8/ripKv0J0wrsQsvWYeMpdUddoUVVfFrxMAvnUH3iqCLtZD5rMSIf1I5ltTU5ay/pjnuoXopgyTzKjH9+5T2E0RN17pnEWplumEYUOhWpZqKYBZk8ZLSgHbWnqvLymEK9094htbjk4rOsCjlV5OMHOaAgDCjQfUDWBYx3z+jASCqualqmS17dpM3mfj7Pqu+fdvPW4HuoIygQdEDm5P4kD7Pu33mWIvizKJmNUIDZAaN0vvcOtSuMZeWEObLESuUbsK+RYNoUln/r//////fy0F8vn/MX+r2vDJBLqXTnjrh2RDsn97XwlOgqeoHkJm5tJnFW8T7Zraa/vXF8POeZ2Lx7ltY+6e9Aoek1NQol68rc2+qu8Anxlf62KTQFJcZz0fMd64FRtdpkWj6KZeT6WUO4NenbhJsamYJTiubV1pK5qSoHQAtpspuMNbQwGVE++8BoenZijlnPOkY7L8jC40y/yzrkr9+F1l1lpwfIswhUtmb+VqaBfyJqe1igM4XcIZCADHaSQ/cyVOSudPhRFIFi0JcbxW2437Eu/O+qtZWtDNYeOt5XcAtpONWPaAK2gd/IpAUCVmM8JNv6ftZ6JtPds2y1KI/ahjqLpNWYhpZaXHHOe3to7RqcElnRZEAw2t24xqiq0u4+SYv9Usmgd+XowHAK6XRmDx7Zu4vWWcsXJxA5pIEhK6j6V2r80u1Wqy1vvXDsFqzLhmevzXJk1W71NpryYJojLsxXPnzomWoJ9DdraxmO/rVWVqoXxCyeSmJFyscPhcWcAqoTeTqQHQ8zo5ChQgiV8Y0yk5he6agNIBspfNW64EFbFlkX8F1C2ELTnPtJ46l7WLX7uPtq+6zrTF8eJcVB1dfENkzttOtV6+6xJ6sI/hV9hrAdRbNBw+D472Q9eZgNZQd4IZIfVD5qKMJ4mhx/BAatC3NgPuq+gFAKqZiTcQMwJbea8AXBJQMrlFm2fLz6uZav5H059npNlwPB/rqN89YCSU9xDKr/iMx1gCrIeJqoDB/p4lno7oDPrkbaxYF09QeAB2YbfDgMVfolemomYUgGO2bQCenYgZGE2A1t+B745kGlAKALAvnqaV0ltblt651mdb0r9hqYY2vzVi0qC3K5mCvliHZ4gG+oAuY0pIW6r5hQfAdIKnaLGAJrj7WGgS0L1ymgNteWMlXLX6AiQgbtQDkqfEWHPkTNZtT+6VaIKkc8Sft5heTNq//hez36jhAHsqeMfN31rD0bqSLWChT11iHjGWS5A0NpnprH3AStOgq68u5o/Opi2I8MOdA00G0RqnBLzI7RYSKLk1ABR6B5adIhhA9Rlb0iH/GgPRYFtyk9SSVtYuq3qOVpwNUFWcr+PzzV1rT4P8sJ0Yxnr+lrzgIzBh0ehsptHY1kH3LYwmILvSJZkjLTGroPuGrG0nzNvc3YMC4y4VhqXIKNZc8hWPTP4FEOwNemlJmzaWWbM8Lant+mUZ1tSnKYaPadgYur7w6v15RqPnBZ6h0YBBuwQRooV/xjiAmjw0JLr1TeYilzTb5g3Oy/MdADRtk8n9A09nZ1MAAEyYCAAAAAAAl3EfkRoAAAD58JfILFhbdHRiXlFXb3hXTVBbbmtvV15ebnBeXVtfYV9bYFlibl1XXVpdWVducW5hgo2Iu72ZlUY8fK9B6wGYKVePMy7NcTWROfO/ecg13vZeeYi6MBP+XIjy483yqMSAbiV49vNmSb0O9kdXAAs6lpDzR3Fx9/t1HKtIHDC2M22zsXmQHd8KAGqjEjNPF6gS9Ag7JdtS0sdRm4WjFb898O27cNwqUT3YUpXt1Q3zEAexYel0yAJ6hBNaYLGzzu604dZgIHDAUXhF2t61sqiJsAc8opm9oaV6I/itp5EEOGfCKwWStSZQpXiRjkEaPwvZ5gHVO2OUllS/+zPNdlWzfvM3VNZRz83P7HoYD6ClHQk51HlqauegD+8yz9BS11TS4eK5byjnY5H+BwfajXG0xWGuSuq5yL+fKWJ+YIGpJkMuCez3P0FjlMdifLdXgTj5Hx7iW1jRAMKtYwq2EC6I9Me8F5sG4lBRWkopmSrr+/+WYj+3d2n+Rbbwelqn01zVcxjHxLZYlax4n1ZgQcrQ0ZPlfPAxJBWgxi5pRMzaRSVtsiY7IZLJiVRJ3EidZz/FE5CD83IXOfHCS6fmaBJzQYqpJmGtQ8rF0k8CsqlrCYwQQO7fZy0FkWAbpno9v9jsb9tn8egf9Y6PpXl4z0NWFYc2uO5HdnbotPSB5EU2Iz86XVz20tRRe724CG6ppUMhMVsVRazebSwUXO60xdgma/NlqHagth7oovvwOgDGmRuwWqF1t5XklTXSEJjncovntbxt+zbPr4/836Rp2LGYr/adSXGuFSKnHtJjQ6yZa/ZugxkHwNNaTaOSDa/NOQKQ1/Oph+dCngti3bGGauHyCt4goexD7PjwXtUEvn8zcu8CcFM4r4URDPNL1bVt22X9r/leTaS+ZM8G4UFpz/Qk8VDMsyJxaiNBtWbeU4TbwATMc53gQ0B50EF5TUvN8artGs2NeSag+ylYA3oHwnEHyB5uEhDzSruHBkNzzov4nrWm2qYf/ZuqKZ52rnd1lctvHQ232Iu1r4wWpX31/oEscZdJlNKCvtVXKfWas9iudOFpbSlq6m5fXQKYac65CAgOveEBvrcLt2kAWyTOryDMOJQWXrLOmrqlaeM7f913rcb/P12hNSHft4d5Lvsdk7f3wfF0L04kCNqrToH17/PnX0+JS7ghTOT7/1fgrwx/Zf7KfP/QU1NTcUymLM0FKxkoVlm+jHFQGuP+GKem4G/P0wUAusMJcXI6CIBXANiBUlp1KSWbd+vjytLryZe6p/fotNOjMqY2y+koMgacTnmP5EcphyP6U3PbFEa8ZLII4gH8UC1IbTz1aa7AMbCmym7fvh/njCSstVRdbdaZrhZqLtPDhdUcfay2TWblFrM/YO+1mHPnX+hDK5MCsrMJ8bmYNWO3hujvDigN8YMpt/bUtX5xT+m/UpVF9PWrMf0UgQK9mTYvhc5PDHNCo3m64qynCFC2sby4JDNoUcCVfnQKTppcSiI6NP27l+d7ao487AEArqEO+11qugRDZg/1KtEMXsMAGAyVQlsp2s3yzjyoFSTwoKNjYSP7u8g59FJIUmc5oMGFzpav+NTT8qBGOHiqTCtZDgEYKnZhYxDAx3yunY17z1M6JutZ3NcALwUCwBJRmkRF/l8uas1TJL4dlpQcTwus2Wtj2pJgArCorIRmjE6Qni26dVUOvFnYasb3NFkKexRnKh1w1TRSvlwHmK6He/BHSSDWuvgXIAHM0qIeV/Z7jqzd06+rvlU1WZnXjj6NYGdt3CWE1AeD2SmVGFFXEuOBhkYx2yUb0NJkEvPaY37xHll+A+O5PBy/XeEKw1ivuo5O2iMUJwCmcYvwzy1MOHIkf2WNxMdQkhdeOH/aJaU2luw7nyP/sjuDjI486OtGdPE+lXDaHEVCHfljDgAs/Qvd6Rd+yfrSVgal3icbNu5+3VAQ9haMSSNwY2o1/Pt4bmWGf2KN7qxkq5q3ohi6Sd1WKBkcBp6fQWqtuC/K8nprzfNagDZZxIqhJJ+r/d48iW+6rvn1UDzl/vHYfCbN8A29Km329yOJTB7A8I8Gx3c3SEaCorHvN2dp+xO4vN5C13SiOMfWcC15HINX9tYxHfzB+kzQBraKwqJg0bTzwSoFip+KAuX90tFS0ipnJecQhBSLS/is5PqTtXlS97y+Zy2paUvbUtN7wlK9eqhzv26b9p2NF+C6/eaUOAw+W7DzwDM8zq+WgugghdDrYwf6vl1yczqHbIzxJ79ysV1884NdSjGmwpWndkF8YxoV/UYSiqnOakVEgCX/geGNid/EQrSk/Gy/b3+2s2/+R0fm9tlA+abUOwnj2/mI4MKADUEQitt0n7FTUj4MOjLDyqj1E5rbFu8JJ4VE53XydGcHzsSvznqH4RcAhoeuL0XMsSLCCzxhkvjN5elsy+P89bfG+2bHUl23yq7XPHablZF+uh4QRy61zqU8Ukm3W0Rv7dIINxcmQWNZ3QIwADAcIlhy3tyLJmy2DAofIL9SzDLN/HJwrugKAGqDsoDCgbZgwjtStpAcIAHQyrnHiV9+01u/X41JZ55KJWAs66rLQ8dud/3o1PWgOB+0Zt0/fby6uAiGq5wmYc4xouGxXcRVx0BqbtQUNRQazdomPApuDq3pyFlQjweCpUKpxV10BZPb9/mMlczu26+HCpV1fefLl/Fyr7qeP65K4o76uMMO9brGxNKj6+zvoxMAwR4EVU22O7pqXPwqxstrt7duobSHr+OU1ZM4TFb58KempuLgXydMwfevMMaNU/C4IQLH/d0/e7OQALqpSQBOesexs+Gs+mongFkpJZZZ+7MszZkt+1R7uWHxWVJTSjNd/yzRaLNeDn+9hMYzGQxu43xssmPs1WJQSuLqkg243b0tJb25oqX+dQSvUmQcRhKXWkyG02wt2C8kLQZX1DKLAYVexl5XWZlFlQTGpSO2RMsQrX/+6oRXmvAL0G5FnuaX5e3eXOct/y8LDUV35yv/ssdJmWZDFujgKd1xb93DkWBaY5luNb/Adw+Y98z7anH8InyTVdYGCJuq5ToBDVQlsDhXbOZrOrMBwp8ddqN5ONDPT9avlDMDqvjcLPq+2ZU9u7Rdi4p9Vu5HXGuFouPujKAVhjV7VRhfvjrAPsNOzPXaz3zymEzvp3UQrtGgr9XlExM3tvu5nTrX4kpqDrkeF84JpXgAvpkJ9piyakR+1/41TrjAXnOeqdZp0qa9sjzITpHH11j7nKebwo860xRjUc8tQ9EXdie45msQbBNf04kmgAfpDzYSXoOdEe0vTJTEzZ7OK2VKSicbASYIgVzbD8Khs3QyG2iYO+IVzYKEWvxhSTrbNb3tu2eRVc3z3x9dXzSZx+o0TDdDA/KyBXWGpnfq6cBtKmI694jdOEglUFa2OG3m1W04aQV7La4qLuWuO77mpcZRCqYUOnA3a6oAwp87744XGQKSk/evMYbIjI3L1YqUZ++efm1b+8S/Ots1u6rr7CFrVX1Q/Fld2Lb1texyF3d9O2/Vi/mDTcsJIqxRQImzGG62xYqZpRO8oELN8PWzzSZCn6IA7DR4JuXaA76b295QE1Cgk55fgITyyU7gBxBfOaM4ruw3R3ZN8t3yZ2J57yGuWNeZqMR0mZfNWprcLdNn+3tjeYpZqHY3LO3asXXMCMrENZT9kTWm8y9Ijv+Nc2OflMJlAECm+1kAtp07ZnkHAjrY88oaGUNm2KpUKZZ2+VS3v/7NrXvCKNj0UgMKHpp7uji8HIoGuaL7Dn2Mz6WFCUCXkivLOTU4Eqhq7cq2rIEpmLlIYz2X1ZwzrIaUwB8NmiDwALaDR/BpWptm2nxGvxbaTMDWFq5zpTXWW/Y0X1Zx9qd5KIoVH6fss/E5ute1XJyZ5xxc5JaeZlD0l5mo6WM2saTrhwYmu+G0AWhiVQlkJj8/CVNckhKfugaAoTAmPfeYALKHJ+0uAO1ImdQrCiYwTNoyivVK//R8fX+tdr+pZOdcjm9jGirmgmI+wqUeaeo4qEoCGZvlK3MQ4nNDigYAcxdbN/V1Ogcy1zEm8dFbU1F3Kp/LAqDcVioDsoEb6U0CZc8o9r12njOKP98Or/SOVI+4HX0K3UFZxDwcFxlpsZN9jrUxm2InxcN0CjSFnNjUf9Ad6n6F+gUrAbQcv9NT8bBYqAMRamd+BTFWQZ2WRGMa03BlyaYEIGBt7wOqibue05VIrc5M/AqOCDyg5KxLkS+RnZbn/D+yo59dzRDNHKfqPbWQbu0kGop972UUuW0N2oMbPPeqe5DoH1C6PHZzKUVRb0vTFuNtBkcj63I9XF03rI4V/ZO2oq+tyBL7V51WOQCOABjSNWu3A5qVSLpZOhq2836NAZJejpjJ5VJ6zPItMc1W9xSnXb6unYvuGGJndt+Nr5V5aghnyw2ey7iLu8q6mrkIGGgM2Oba3raR5jZ1Y5SusPiXrGLZqsuIAoAGuHstGYh0BpqVWHujnAi2uo/lXxEEUJmCNvFbfMu8V1hSxPRU3O6Uvw6n42k81ZsuKJK1j50CEWrW4g4+1Lt7rakdwALq6N93urxcsnQJjuOSM4yB4WwONA1ASYa/F4qVEryr+3WFSD89/9IgSJIYl3M9sjUb6/i6tN5m/fJykOx0c61yVk4olTdsvV8XNn736YRNUFgovnsvQAcarl7LOTVuefEpNACdtt37zl2tIpAm0CYwe7mm0MxyD4KhOPGvac0zJr9z/9WChoCbV9V639zamz5mj9tej50fVuvj8cdZRhC5epC6FLleORU/qhDrYV3QatfRoelDNoGRoKHNjZVBCNmm0sW/u0p0YYLWOP7maCZoJna3zvl1pdQLUWzwmhEG1OKrJXVG6/5/ojnXun7pVNVpz1ac/TIo0MZiKtzuOWv+WdcpyLJrWIj6WjsAfZGX6K704uzUgNMBLuVeUsWVi/DbcGlk+MZM0jB99KoHAGKpJPEG67iAD7zqlCpX++zn5Y/7i9W3awtfnTsMpw5JM5+3+UVqqkybOsfs6f415ggihkfd4WvB0APMftWG++x6h1zYzgEwyXWWjTohiC7SNcgw9R+cffMAMpmaAAEdbMdT0wBAaaqmI+K535Zs1qd7Oy8v1wnTh7E6z0If2m5ANLNKnYxRCLrmlPBT+isLbuftUJw1FO/IYlzIDcYFYBoOegl/SlSDAuxRqCPqHSgALnsWFAXAOuyUjG/hmU5f9ef97uXZncNjdT1uEERdqtocu867j/ZgnMN3zBvP9dplo+dZNVLCKABDKKFYqe+3mkJ72wbNrDAUk8O0YmeqR/1eU+NGTkZwNzO9In8Lv/aZ4tFEFZn8MxYPSQCk3AZKf7aWGOlgFp60UgEWUCotSuMXOWNJfds1jl//2NtY0ZH/3Zkx/kPadRajMsy9x1MNR1hwASscK/sJRjZ2o/0DRsJRkh27kpufp7CBgYcx/z9jLIkoqaSrrRu3MvtDSQk3STmLQcmDQjd/MfQKYKDQAVZ/vgJpJiCdeG6dgpbdVOej8CJjya/nyW3X8Vu6rnvneb6N51b3rYPErNY7y+svvcj3wFJjK1l5W2FWZJ5PFmX3dBcPHdUXlhZ9JXQKxziKc6vVN//uHNtnRFsxapSWLimSczWK2f+sNdCdyaMDVoe+UsVcorZqFjmjkLUoiwweAFC1lpSl75asu7fyPG+m1nysqQstUfkpUbavV7bVpi9PhUQC+6fLmYsFl6mM6Alk1WMbbjsmtWmLKcIo5xHJfsC5RndjZ67FKVyawPyuAE9nZ1MAAEzwCAAAAAAAl3EfkRsAAADXOZrVLGd9YVpVbnBWV1NQYXZ3VFVccWxUVm91b22BY1tVVF5gWVhYU2d7ZFxYX1tccp+EmlYwgRWT4ZyxtibRYp8PpZQ0Nd/vVnG7xfUtqsq/1VasCxu5kB3vekFfrHmGBjwyuFvgCgDkpGKvRABqJ6l3kwhXs1A6dn9Dx/35E/pPf/zG0FjZ77hDuX+9tsCfWJkp0Y0eALq3g0FpusyI6KK38q/yELAVY5SWrO2X9tsR/t+/6bNrqof3aWQsMwad8xSZVfN0uVzo6TSNb7T0dV0LKb01MoSC9Y9ZuM4ZnpeKsq+IIilJ9jo2+7Xc7QPxiVGslZMop+arZodDk3Mb4XfxvM2cL9eD7cKmanDVi9+2ehQAwr3bhJu52gT081n3kPkzEF95SdO1Nre4n1PLzlYBePLZlLs/+GnS7hhzPMLSm2vfhljsB5ucYsYkS9cA6yWZkww65CGpFkqOHsMjlbQ7ai4SiXfsStESUWIgmJciXEk0AMKvB0rxYOJq1Sh3/oy5APNFTattl7StJcvvfbOtHqy+W4zWx4CdxDDFlM7yyUopocBlbteFS3kzSXqBSRGwGHYjZYIdm0KVYHh9CU8hczJgu36Zww5YVx0NAMKHR2IjZtXt4RWM0IiETlUW2/bPapt7v2+UqbbjVTqmjMuXS5spESKfLdQnmHupfgbDENLCN4ESetffVA9S62VS3+oX6LolxZX8zToo9rCUArBdMQG2jSN4VHNBOxomv7vdEpiVusxK1j8lz9k93bY205TJ5jykuDN44GbQl1hUWz/SKGay0kH+aBiTp4REiu6/pFs5tUFvUe4UZriNxmLReK+qec0G3hXytTEDY9AgYhCSt5T541SYrPQrh7/JDytBB7qrg3G25oJYZ29eidDCB0qWUJJWpizdUh33s9Gu65qUM2KaeDrffTZHmAhrm3/PNXgOSnTq3NhwPHzjSqKshCDeOPR9ujdAewIjc4JoMYmrZtIr4n15yJemnBfMXRFIieGGzrxdiFG7krp4291LowO+s1tckxkAOH+QzovYWlNrTffm/M05c/4SFRPvVlk42/RxQWf/Pjp2Gk7Xq2ZfsWTWNxrdUivKMkEJgEts5GcHpoUtJdCNn5x4gIXbE8bMrnV7BMBleraZGzCosgrgFZyElUb8KjV9u6yZPqum3qlUae9OpjTZaerBGeNqF2Eg924QTylOkTINwMYvVyTrLQqHhoccjqChY9q1NjHFHrUCgCepCNA1rY+tTgEaKLqNB9jP0kEgInReY2DAFuRJnGaW899P/2juWbMuHTw1rrmKyrrZsPlIFqrS90wdMY6PwxwDNmMcWBkN4OpCHeMR7YyhzmbTJcq7KQFmY7EJzs4DuoWHsE8rrgYQn9fiwINJedHn3va/I7XvktZuj8lnW5iv0h74txK1pnBt3gUaoEqrozV4quiAUZje6tawSRAsz0ZDIzNrecPLoANokzkBoB6yaxeoj7sDTYaz0kAiEL+Ukvr91nf9luZm/f1FyV1vApX4zL0yY1r1Ru2K/nb+sxYVjRW/zrssmBtZwcuwASHPWLgcJrdNMyn2j6GZChXjJa8r7UJWM4tJD9l9AtJOEAkcoqMNJKcJBaL/yoCqAkopLXWpi7We+tYm2v+65bGeLly4FnU9dbYWU90YlnbG0MjxtNAJN+lSwn4HF97xgMmRFyPOQE477p8W3/INnKVW9Z3WXRyvXI37IM7dsFC1/IlAxvRzl/lnnNr6n6ywfBpTnjASK42iAJbDGFk8DhSIvhKCQZYBoJR+lKqS8eX/5m1GxS8wVO/lIT/HrQ7pG44f063hFKnX2/cwPnBb+9OUHL5QzFxInd3Djqlou+9RGkbWrkn6Zf4zqWwSa30l+AMmncegvE78tDFVJ9ju+V3BLb2w2VhWDuu+FO0XZhcAksNcOeWmCDDid2SgVwoo1ZRbkbZ024N2X5gvJSicR734tYth63XVYxW26tluwGxXUFgnewT47Qpcle0KGRZtxR4KLtH0HdZmVyj4d5p3uCDXJAoAfp+EASdEkPyVaAKaBuLXFKmu2i8qRMrvwXJ5os86I4eLuZ2OiOLnA79CbLTFcs26u6UM0BvOuPbhasVj+MZ93cCOm4RtJ+g4/GTMVm1JAtkBqJtLAIqhqbfWEKp6Tsga/3/NWujLDko5T/VY0vPERPre56xSo0MeXmH8jPLLh6dS7Ur1iZtHBDTULA0474aLviigAfzm+u3I6Y3jXkJ7flrc6ylgk40zH1B2reaLowsHcpUiExukUsGyOT9QhAKYFVqlzLIiYtp+Xet+i/PWIGGsaS2OyLEuNuBoLd5veCzvj4gDwiuBySPsQvz0V9DYKxiV6Y6SpH5rM2TpUM16yDxgdAJb25Qca3KJtfLnn7ufRs+5HGsFgdEiFglgdERxZQJWoRUV9EdWkJW4EEV0QaeBAID4vNA7y/lFtVmq51mW5pfQPsGgFkWZ7ngT/VhLG55OzhhA3W2VK+0ZGmnTCjzpL3mZi8KOtZP3aWEliqdjZblAFvQAAS63Bs+xQaZJlrQYl592Ysb6wd6eER1Sp9EK08O6YmXz0H8cSkAXKBnUFOmdiIhIa9vQB0HnQNHqVgYiPNDh/Y7wXBgAFhUTwso26oDux/DBjyqYwxdWp0HKsgJC0/MSsuVtMT19JjwxmQJKl5S7VOdKATVwxiJ4w5tAaVBTmvf3dz+uSN31j6rRssejLmmRmV1WHW9iNvglq+WCWsDG9R+AD/aBE4B1VQ3sUZPQblyA7fKOUOC8eZlFBaSDpOwCADJt2AIBCmzpGRnTYLDXpcwsUpN+73GPt33WbXI/Gu/Gi9vjeejTnPZwu6auu+frR2UPDZvD8e6xkpl5gPtHR9G9PgFcENvY/A/dv63LokcfTPIkZ+hhRyHfdcrO/8YvrbBKGJ+9J4IgXxn4fP79DCZ7Ew2aKR7IkjxDkG9ZFW38Ukpd0rUs6fcsx61/1zbdTqNZbWCZvPEX/H6TQKdzp//rTt23giPmvlIcoFvV0kRciXP+2BZTIzzrYb4YdGpj4kVzaRUrmW8lwY33dND8Zqq9Fcp6sarXS1OxO9VT2TyH0nv+STaD/WjCRNUR89Cyykm2OjZiqXWdbN+q4r673aqKuZ7yXRtvbqOr2fmUb5l13fq+ZPVCVFiYzsK2yCBELcyiOQojodKX/es3N078FUjT7rr+oiiEsLbjiul6/0JY5biPt0SR+lgZsWCTTmVK4Jq6OkqTPWlO1OAoceKhClJ12LZY4UWLmO7M/k3U4pssyON9yoxmYx52Pp27/6ZrO1BfbvTZbkRZPCacS7YBZkLNtknKF6GwrdhbrMxLRgjY2HSR3lByLgQ1LSCtMpgaM38Gvv72G1393+JZUbji6QC+sR0DgAhsnVmVIQB/WAOgnueB0vhZzfa+V/tv03X/suvIp6rJtZVa5uimXLL8lS4ndeI8VQchxLXezX4e7FDcjmkK9DotKw+CKLIsoL1c6KZZ1O2mVK3b+XjVW83UFSeWlhdqyU+j1izTZKVn1GBLDoKWm9rkk4HVGm1n+pC+aADCp7PSSlWIYPRe29i0OFBaJTedr4vln27TXPdkXS9EzjE2RORcOXMjY11F7Yk9HljiJVuFacQby2VkX+sKyqJ+iHKJRfm0McrO/bUC4CU9ASyxVHhNBvp3pooPN9N2/DFTwwOypS01xjDHA8vmlcAJIWFelhbj3d27WvyPr6l14pyo7w21rGtD3g57wvMQ1nKTT28/dug6K41hrek21qHk4/4DcQIy9Z3+Zb5QPsxKFpoNxjMrNLN/pEJMJmgAupdzsJqIVKuWnJXISP7ALNXC0rnML9Wad0fK0xKLnN7rziQxUIwrqM2NFimq6jW7iE/mDzw+hc22nSIAgil2cQluPW7CdUX5oTS2APab9ybMPAGJBrqba+JMB9oKvBLAbmBLkySLtNa2P8vNZMv819ycc1bwXnHKTSd5E1m7xtoKyz9N1MmrBtP3X5eWrgCahwtD0BWLSaY0/5rktXhtCROITVQcC/bmALqXAzU41VARqTdn5UhC8jbEV03b+5K6vtb6Lctx69tHnrV8cjOdqsnlc3APvaw2Dv3ei3yagUpbcBZnpuvQ11TnoFHMvmw4eaKuJQ88ZCnpedIuGn0K0HTmxbCuhQO2iV10xwUAHfmsFHiiASWHmi63Wo85UtPWeQvnyuMbhA4qKg7Pm/qpBx75znTNy1MZAzFRo8g3M9veyEKjQJrWoFMMl6lo/Wa8E762NvWmPE+qtaoktRJoDcAcyrwOa1u2h7uJpVOiwT6fdZ0Ae1BXb5Mz6tXF8W9qWu/9n87hL22Xu1e26WJGO7pjMbRtPqGu96IAsahjuthtTBvXPo0APQHS+VfojLNlwTs0pROm4Aex6rYBoEuHAbZ7Fw75GYaHjBgVG6886dkAsQULZ05+XJlzu8fsW14rXVIv09g07Nbyw1AlWjdT5c0jsmGSNkBWmMRfwKCJAvY6rgW9m2sJAJiiZ4wkSnbu1wNoQH5ZXAOuf/sVb3FDTTWRtIro9aiIBGxaOLMW87f8mnapTNsHh7CZm1NdSJ3v8gqLuPXkPkKMRax4vF2+acHE5OoMoOFiF5cFEqXzDQB1dFWj0l61fnE9gAFg0Vl5roX7VW9pMqjxcPz5WK0uBEsWPD5Xzpy3nW+pLePpyyGPHvmlUEJIxw5mJL+oSlVMUWqgcjZycgLyvcfpsy90acyYfSGQEiu+SqlSXrQtAEgQF2ueh6l365MglvBsPuvmqAE2Wq6QvG7PsWu3ptrm1p0dIv1fT4VrLs6RpU8k8qmxYfeS0hMHE84udDIivn2i4+xWdOhaHc/ZcbZ0YltpJc2Cc1fP8LIqJmbwgvto+JyrhOhXKcBobb2gtrHOgSVVAPrlm+p1DHwojUlPacn6Tt0vfc81juN7CkNhrnc6Fd/DrZYC70edWlcF92tjtXKHVIOyT0aQs/ZLtFpoRc/7LNnfTWaXGojk8UAiKaG08AqLVukS8z5KNddkV06qaUXkpZ1JFl6dI+vY2ZXPWEObSlizQAkJvqkp0twNsGpr9F6WMSQtYFbkmrP0+Zy9WzTp9mxdZbnua9RTnx3fFuppUOudSdnKvcpW2O2YJjltkx037wamRzPQ6AN4W72LbmRnG92AOX0itjVxIl4QEmZL9Krb7qv6zBjsAKqjHQLBIMAyddZ/OYLDrPCU0z3zPtWkrGoObbUtAt1L/2J7Ooo40ZY9QgwnUmOFqkWitQv1dRKAZz6lcrXDw6mDwbSYajYBl5Sa3R+kslaQGgiRlSOjlbOC8WgAuqFrcBrWEW2GnqvOupLOTkB8SZHTefpUKSbO5ZJpBfW7HMRQya5lGdoJRjO/Lv9w0sMgPXHBosVQPyfcW66Qm5082UC+0ihzHq2j0zguwiLjdT22bVarA76T28y2JGh7E866GiTF1AKlmfJktjaWrK6s6zoTlFBDtos3AVHN1dXXhMuwr/jltgIlYqPZCi7TQht2WcCbBoHCZHfZtoAxuxqcazervC/GP+88EvMD7jR+eG4cauwBvoVHYkuhcTsTzvpmSAbxU5Moe+Ldl/364m2WVY7pz9jDUytTqakF2sjQgrhU1h4vXc3c+61i5uGyXggr3YTXW/O05kz7rZPKeCXtUMTWVIBB5t6sGKV3cxZnArp3J+btS5ywleSsj2kcB0omL8rMLSWpuT/TVtborb9lTJgdTjLJ3TCRqeUW7cEjbWhIuF+SllZH17MvBgyPM16F2nSzS4DR3ZXznsCNpqYLZmnPYkg+jI2htk4JT2dnUwAATEgJAAAAAACXcR+RHAAAAE+Gvp4sTVNma1xbWFNbZnFlY11damV9dVxYVWBrXFtucnteXlVwb3hjX1phW1laW1yyc2fkXLfwglUkz8qFhQMWX1MgNdN++XLemnQcefswTcwkKOEqJdyE5Vje3nxy/M5e0ute5UjaeBMjWgENsdhGi9lh0IIUrdc0dJMCALJvV/BeRagg5nUtCQ9A/LQIuP+yL6Ujqnmr2Wokk74ZWmVBndlg+i80GVWum9pmnZS7WCSYQiaUR2vblsPzSxhuzHoXuEtk0/E/6RTzwC2QAuUBpnHrwrsV9XqxnuSsLxxxIH6WUrSaY6ktm+Vc/m2dD39gCzcUMLY86/lU8mthg9D6K7GS4X/9D4DxFZiK40/hrwwflMepKfl8vn//yqrc/z/532cyJaPEfLqyiP4maVUCujxDMBUAmoEu+1F0Oix5/QxPg0TcOoQ61a1J9/8q5uvcurourK3qGOayYjJ/G268KGz2nJAXfVXfaOd5O8OGi9utgwkdwTb9nk5Ut/Q+7Wowp8tKY0uMri6SeUqsDRYkouuPXxdwmLjCri0OoYGuQACOocGzYaZQYDv6qkSIEHj8VovebJ66bvd82tRWNxZt6Hozhqo5n5e070NCQ+2xoHV1nLqa9Cx+4w3M2kriCN6ztI5oE78ob5RNGhroTmLSI6MMyn+ZUoYMCqsEAIalwqIBCpjfVbOhMBYD4ICSK8iK9cayPNHu72ddz7dqUmovJVmToZN38473VHH7mXTalYktkRibp8yNbPqaOTABCoMFNL6MPmG6MDWYDWsT4va9emsNAJBK0x5unRirXJyzAnkPq7CjbmZpOsi8i2f2tfajUrv9D1Oc1cfslPQ57bOeWJvj4SvvpLbeZCUAxY+ilWaFZqGmA8bAbbJEC73WgClMQNHFWDs81Xo8Zc0xFAAaRpkROfSLRaWz5Ie6VxxdEuo0CT2B9Pdb9y0T0iuJrXWqTF6uIWoyx/dO31NRnnjs50lVGvS5+o4OkG1i396s3JxzogGAKkT7FtyigX+NVqEHQBRGg9abB8AodMnD+w91jcPepinmSX6eJstVKpSwZ2FP8eogo0TOw3K26WK9dUZg4XuuamxQVYKg9WyLApD29Wg/lbMyhjd13wvZZVtmFhMGJmOOaInSG00tIBoARptceilXpXp24vadIfpqCWflgVJDMQu0x3JELX8mJsnk246Vf5wr/E+yjIG6Yce2i0VJxDk+5oHdggU6GtFiFNq7kB4yT+q/lW+4Es4noATFZuvmKgF/5b+YIAA6n08s0HH8a08ASrE8e2UCKcJDVTqgq7DPdylF1P1qslm/ydCFreucO9RxPALvwoAfQtcx1+Y5uuYpOT4X8RgjhtU7jvT9vlkE6Mb3SLCZAhvQ8Mo5C/vtiGO+BeP2+iLWel1eCK+IF5eWiHA+Y72ytX5dDdt+pr6xEiS+vSMCzawCMDnTtovWnbFlh2L6uvrW23G1Zz3v7wqgFRSJkE3VXbmq51rx9dhB1FVTzg2Kb4J6EeOMeZm3cFUiUHpsBrg570TmkpVh/bWGDoNsbl0NoWRnUTl6t92CVGI5BQMVAL6zW4y0NMtkFbmzfiKWaRLzasmc25l3/T/blje9kT3FB8Y3ra/xJJ4HemtZ2BhudtqXzm5ZXwPshuqJtp7uYUdO0F7NGI6aJcyPt2/OSzG9LZfssYSKwQ9K3xVKOKIFZqYOAL6bR2YUE2IFkzsrm4aCkIeSyuX6782zRZA3dVSvm9yPP8Nnj8P7tZiE6KvENY0oM+tOYrMXMNcKdG6L5YI2hkulzDn1RieuovmXPrXdbMlMzsNImY6jNYo3jwsyHL6NR6QNgAZGr0/GWrpA9ZZnsY5jvkjOY/n1rdRzHouInf6ljlt5hpGIU2ZkK/aw2FqO6OdiiW1WahJshykZLzsmU8BaCeSZxSjAPL88GGo4StTAIjxyC2sBhnmgAb6d28G4BQATzroHSBqgZEppKalfU8qytd+z+9euvQ61OCWAWIvzjDBLwC2pldcgrjuHCAktMGDAUSUmJQZN04GSP3La+bz/7/+TbuQDBSv0lHzVqSlTgvv/96eO8xktPr+hp+D/ALRVogG6tYdALq1KBO7wK5vO2YBSeUne2kX7pbOP35JSNWEY2xU9PJfFNLnrg2Qlg9/VC4DDw6bEoXfg6wAlsIPLn88/ad01WbxxG8NunV169uNfAa50EaXQ5i92IRRMXTj2+t/a+yl/Orq/A9cEoK1Lhl8XDjolCzwAB/S8zGZZ1SxnY22qlxe1pDl+FVPWddbg+F0Vw7bI2bwXKs/tfEeHjvpcqE/VM8naqu+lpC0/SbLgbBrIMp3aUixua+OXMmPwjelGLU+M9MVUIeIC/GGkI+0a1trcMMMhuDg/ji8Wrfq0OacHssH7LPUFADGvb4B1D1SPX0opahfLbrL62jUlp0IPu2MznYeJm/HZ2fc/xZ0GH2MJf1G90THZpCjVUBNsqHiGHenksjzKmrdLJRzVInjYhDzXC85LbEuwidnLjpW8LDgYWPbmgpdzQG4lUH1JolBjXi7T50gHqqeNOvVhHViCs/IJgvKwcZ7KbU06+3720LfFv9i3rjpm17PVn8dsn7/Yc4/fJIff0K11HbN1AmONc2FovNkmgfqvXTp3W9kzhNKSs4IJHaDBy0F1CWCLM8MSrwWem0a60XYUsFxnpcOSQGDjBjlpv1RPafb6fms7mjkq1OhfsH4GnvY6DRmmmyzdbADLMXAzQa0Ajwy9CA2g+PudcjWe31VvN81Ia4n+PDD5xry8fhcAuz0Cpnuz99FVid0+NPfrhgBvEH9Zy2SN70pnPNdxNYhJMbE3Y0Ofv0hjFKx60/CyOGl6ujaxBGQDKHOgURoAfznDq0sdaQe7dZfir6qjUHQlQaMDKL6MB45hy8SbiIhN9KbXZy3CcJjnFlX7m3z85dE+zT47Z8oOxvoxYiJtVV53yKdpB2tMdX9RwqyqSRXXbDzBbKvWIMFu8TGXs+1OXKGqOe3YnWXl6PTZnVac9ZsluY29M+E1l3qZtDF7i1VVCgHO2iBQlToTv7vUMSvb2+Wib/Nj90bWrmccdlZzSF7XouppdbEns9STGcCgjYVHbFK9qRZESJlDsHJ+ia7wB1bsb/36hw4N86kXVuzvtcO672LWOk+thoL6kr3/WRm0Dw80UpXTRrdlfNeKMP2UzwIF9FlWWAxDq88/09q6cl/uvnxG9csf+/LyDGrvbqln4vO+6Y1McX8MT52jOXvmniaAulh5rWnQtDsp4IsKdCubygJhNiLmPxDxcxb/IDxSmZaZ25GuGnjW99AGy8AVQ6cqTzxr+sWeftVlnc4G4fLYae7fC0OTqpBXvwovtjeU5cTbhN8um5sziUwA8q/db3/+7AkRdsVOa8ycXBFgiic1Gj/mY3hMkoBsQmVEkwZwwKNb7SxRo3TxUrJIdW/6WGu6mvrFzYo0T5Pn4tlIVR6H1/1s/Ke1COZIR1yyGs65G4VcmtaLcQ6hZ1BAS0WwwY1+KlG5Tco3uXOaByXa4SrO7tfGXSWWYZcKv7pLTLEF9Q7UuKdQtwEyfVUF3BwjxBYPbQv5tk2zGC/xi0mbunM/mnW7Im2Fz8N558yuO3oKdIT5w8ZRXkn+/BCnbW2UWJl/H7Qq3rI4PCb+zPDvY9CAKfNTrm/5ddkfdTlYxJWg9fyj3LhkaSfKW0ZkqzxodeobfzCFiqk3wXc6p/3oCsCB0cOVS0RIlFIaStySqRq3OJrzPO99de0+Ze7W3fX13PHNzqpx5ouX1f2aX3xD37vJBoLQ3nBnM2OCFHhYXs8zwgpE+XZNuK7eEoxFsxkHCb1KX/HIvd3eyMKi9mTIUUulEblxsjfwKcLQiuaLtVi+s05T3Eayt6UEAAd5+1Y4V+Xxhes3zxe+VFWOnftXPnc7nKvcW+TTNKTW9Rxb1UzTzcf385ZOdl/CWSRoFh7eH5npA9Ea523DRrVj/+t80JJ8m+ymlYmky5gfpXcgPI0f1PgEvq2jYC11unVyZy+dMmBAKTdVsd/63z/tcUXT77nPcs100LzSNSPqe622BYu0m//SPF1rjWkMhh9v1jYd9rlUtVimAoVjkTaY1lbdBscUae1KRQN6zY7mLTH/d4SjA8KhW1grAAGdeeWTpGGwB1Oto9J3S805maVdu95rUJF8FwwDbugy0FV9/VvFVtJhQaMhqJpxQj9uaqGBq+ZEPwgllvvUumov0M+lPE0rHBE+CvQPHQDCi2tmbwOSMuZXOjwpctibx0qmTpxZc/1SdkUszyrig732UnOqedGazvEu/ikObuuIeaxnYf2BFv0prVXzYw2WbNvMviEjwptpinJRS9feXRhuUk/EWywSr9CKex9Ivgp61emd7jf25NpOhOl5IaUOwqEbam2B6erMPK9v8ARUt5RZKdOt0eTf0f+X5pg+DTLXeNi3YNlKw8d4ncdq42b6mSxSJeHRyd/aNAOnFc//Sv76AzBx4qKvS+E14QyGwa6TQsyyF1kzZ0RYb9pR32sqMqlbOWidTlEJRsBx/FYCuqNrazB7A7B+5dP4ANXpS6Ev6bwlcRzz/Xvrep5rMecHuN26sn463VxXMZfddicrh0UD6czbBddjgsYarLNHCYIrGMNcFJ6Ls2o0c3126azkTng4Kbjpxd96OOGi6pW6lFAXKzHqS7UkwW2Fm/Zavwte7uAe0OgNsp2pNpgtNCwNrmIYQkAGAJj4cbVoetb2865581mu/YkzmmUsTZZE/Xb/BJUeU/7Uao9OQ3E7mu6tcCgIl3moMeqAWTOgK6RndtKEg+UYeg7VXcFVQ0EWWmIktHfp10tsBgLwspOJt+kKCszvdS1BQIb5jSJV/Ra65ayn+U2WL/MejwyTHoauN6I+PJZCm9hrnQveal9VLgy/BwgmuLpIutn/4gTHQ5bp0q7wcNjAATZq0RtXtOicOTA7v6SJ3qILeJiqjWXh5HDqBsuesq8vc44MxA8Ucq3bE2229k2zLjntx8GU3R3D7hTD6czXapwoivd4YfGE707jHyA9xToVCy7QPGLfti+eibh9wDmaPVJca7PoABqMJLTzYQKmnx1xLiWRh8CkyznrHg4eAUo5T5N79+tIyzWu/z/uoav+9vJ3fbGfTZFagjD4hm5apdiGURBXNgneTCjs96IEwGH80UOl0oj511WkhjeEJDlNhYOpFYZ2lW8IChgcXxkBlredcY5G60vmzvxeqcQ7qGFe09TTTPS1i/yXhfYu3MYU8SeHSYwNmSloq8v9stWSaOpbZJeMybPln00DsjCBluhtUZntaKB01Z+0LhL8Y1P9jcZ0YYm4HvokAJK9nfFeSTE9hJad9KyrgAmYqXLb362O3C++JluizU1A0eH86tdaSWobu63UNr2iklxPv9U7W9DoaaQPskJrNMA67FdsQADF0b37PzJSENU7FSdnz0pzQuEAfsElM3aKIaSNfhOvG2hQw5aZ6qwbqenap9kWS4cwCH7qwVZ22GtrrZgHexYy3iqFtPXIiQ4jxJseqidyF/ugG+MRklFpNLT2trklRshL/X7qgyEpiHx2jHkcXrecAtGIwPbZkmcCUFq0JJ1/l26tW9tENuuqMW4xU26SJlEFGxtCWXobDdsUzfKFvv3BlEAgNo4NsgCY+//0Xjqd5dMPXJo3Y0sRckk261k5SWobe1CgynlFAEqfEy1eZr8erGJyQZlLtAEJ4GA2yTlniPbZFvX7thTtGDWJqVpFMKe7pZmk7RsH41dJMXlcvQEdal2KBWCELjDn2BhBUh/ms6DPjYxQ2STw2EWGgAPHMz9LrKsAT2dnUwAATKAJAAAAAACXcR+RHQAAAAxLkYwsWl5UWVZSUVdbdnVYVl1scV5bXmJje3FgXV1XVGxsY11ednVdYF5udntgXFk+k6uRvXRvqmuiqoemU0CTEDfITWb4/543ya3hOQ/PtD/FvakaWp1o5bsw1KUpspSws2mDNfC++5u1AjQdFNMqKxrG2g4Uk4ILCwzapbEq/q8m3qSLmMVY9QBKlxPgl+jh8Jc+Mrmgn4mqCAEAiJsmTzGznPdF36QkAtYMT0dKVdLYe3fT/utBMS0DGbETD3aeYbHMl+CVfniihZXmD/MNzFebsn2YzyQI6n6tdCFX3Y6EblRrXk8AVpc9o1xrvHzFVI1ohof3HwKdxEZbeIryX5dUXZZ4buENtxUghbp7Ledq+jIgGEHwDLOxoYOAjkT4JMcUn/bciU6jxgnxA547saIogFBKZ1H9/kYAUpcVYxflf32Ncl0y44VO/wRdAksAB/TF5EykW3cpt5bKEnSY2NBgQiZ2S2jIFe3KIuEgJ/EjLXRSLsMBCoy0qxdNS+SqkhSvx7acL+lQIgEDJgH3QvSLhA5GlSuB1st9/Q4BOqgaAgxJJouBCKCg7FjtqNL0txeh/F0VHmNYcJYWWfJz+StUhbTILJqwoQR9OX8JBqsIL6Ml0ApFtd54MWCh+FFeQ5pg81IVAEHtU0afW4kgH+ty4RjEQ98lQolQGJrJEs96JI4tVRxbgeMjgRpou7r8eJ9U9tv8aFE8LllZIWB9n0B3bLnhSiFCIINmFks8hcaQpqJzUEk2xq0FOgBOoVNDy+N97RKje7z/FvESscIIxGTicK0cXRrHGjxmdHUkUccmJcW5Ke9xmEZ1Qgjq2o4SnZPUmSLNi2pxyjzJ/9bv+xwlAJq9XN0E9ox/CgBSoT1K4Ywo6lvmx/tvolfEXobZLHE8VzLHUVFXpewy+l4l5uSfbyL9+X9lGC2eS2Zfa9A5ydABmFJq9u9NyVztunv7bcGF6w8aMkdiTmlqBAbsN68aOgBGnVNtxoQQmMncQ69kxaSCeku5imf+2zLvdqyVtojeGI/2+hIF4XGhkqDuKVNh6twFwUqXCTYBR8nXgu9sDuIuXX+En1hCf45Kr8Z9uLdQFDnhFaCQAbSmF6UBRqsryAxAs+iAh6ZtZgt4FQBQJX3JxPzXeWbyrtHWmnWh1jB5pWxtPhJ9r3baa8aeTpcsR3Fzyc658zG98drDaDRirowW2zGo00LZMcIkdaH+11UISncnePdPw1+M/Pdft/IojjKjFbgy+ly0fp//h6OMotIyAU6vWZjoAhPToEMeyncpPXY4GwiAOlBaSqK+fv1FikkWlTJh3ZOiOC7LnCKcFCvO4kbhi0RCP9PVZmeMnU2O2JOpcR5yTvu6NodeGgYXBX82lqXQcNd4otITIanzEC7nSDyjSja5sAueHLPx0C7SW1DZWJyoAkqjFXKhsjqxIh3MQ5e2jEdpeAsYgKYpjuV3P+P53iRhn+IDQV1GP3OaspL+HM9B5CZtw+7o8kmqREDosrE6Z6DInedwv8g57+gU4SEa/X7F4AVZNcxzHQA+mxXyageUFufVh/chS0qJYb02saVpCs//TPM2lYX4pQr7HDo+Jxnlg8B1AssaT35ADTyCErMt0xwK4BjS41Z6bXPQh3fHManR6MyYxW2WDxTuORMoAFKTnjhG5AFxy32lL/SzxBIQJQI4HFCymCYdnq7de1d79urcAsc2pK5orkTctpDZUPWcVgK7PvCIFtgkteNUn6IQ8SB1vdQB+hwsABu10fbDD8imQ1JYAoomm6GIAU6ZPWROraE4a/ND3yvyLomMU7KUkHgyTxtXdatZ5tkOeerjQtfqFz0abkc97g2NTLquJ3FDpiLCroObTFlgJA4qQ+IWrVLwPtwYR+ZT9fGN0CufvfR7MRMx+/boN4JVSdfnzlnRW+uYr8gBBUKXW8RElHSmLS703RRahzcsADhKi6XwZJ7z6m/VxaRmuy/N+6SUmjTlyI9UV7Rqx8Ys6DdEhWNPVIygyJjOprVJE+tDWLKzTYtvv62e/zl88gr2BtepxGYVWfQ8PCGofsdcLylL2Ti6nlQoSq8REHoBMp0XmY6SVNiyfKiUiw2IW5uamGa9/d81Oe5t9qp7Y4V6ZvPmZp+n3ZgNEmskswHGhcUgAF3YtC8t5njThVghRoAOzDNhMoWu6aSYrml6UbEwW+iBe4nQMI/rJwKACUaZKwxEW0fY/lkfbUQJEMxMU15hur1Nz9xv/6XZftOd0WMFnXmNIa/HZ95PsqsOQgV+lGjaYCtfL6KP2DgKB8Baq266vPI+uhOYoMnc8vbTBGatbnwx3IZsmwxSq1mAqPQZseWj71aZij50tweiXNzaqzLHE0vXjs/7e1DFKXsHnt4Fn8Yz2urelzL01iyzHnIe/Bnue1GQee+LqWzlfZqE3y+xol2Y/vpsP3tRJ/RbuoPmVm3xAJoKSqcem+iWPmBjflTlBAjqWcwsPHEcXz3/yPf70t0uDO7O5i4METlNUeHJv2BKwLFScKxBogVxLPIwd7tGzI4CdDI40LrpOsezYrQT7iM6SiqqqYuRdUI5B5BffasUJTAAEABioRwAIILxeyhJDE1XKtXiIlKboJgmHXVt+WfSzLo+3XGk89ufzO03tazt+Y+uGbqrQj1F2q/Zpet7j7zguDms7TwNADR+pJsjPHSZFdIeZsvR9sB5l3jGvCUM4Gv3K77qCQBSuzUAAwokLt61IjrBuuNtAuAMfAGgD7MsifN7mjjubeb7tU3c462YESxripk9Nk1v2tQ04V+T/M8l/NBNxynuL4qHWztL19E9WXl7m42Zqx8Q2P/lagpQShMr7h8Yp/i0pyRh/FyJq1kd56z/G7TKhsmUoaesMje+ogNWx9GCdDUQ8/ASsa7jQWkppZSUol9v1ab9vrd1ew+ZbmY4qzedcUwPlJMq6iCWLxStVejq9IUX4eHY1HyZ2W7gZFq6EMCz0Xg7Yz/JY0YlWhIb9oSkLlrLZ2xCCPWaHQoDBNNanEU1RdQ9x6HT8KWRAEKv2TpUBdqXcKEp8wWaIiQAAdWLci60kzP/tUgFWUKbi7WKU/bj28P5hoy+VhG47NbFD4n7+BUTAK9fUcapidnZovdSur+BkJaV2THDxjPGxaRwYsxE9B1L4c9R8Q5kAiab08LFAYC1PHS6nqhr2LhBLkxb3VO1JbFHTac5rpf351YoXqZf/ualAza2r2t8zdq1KDZ3YwASO9HwVqqoNoZhljsNfsKaeqKWwhPOPM+DVS/iLYlMEbuhJMoOAEpreiIUrWi80v5xXzUEqB5xuYK0AEDvIT+YW6Rs1V070KocW3KvqWouZTE6oDLrstXcXNErsRRhSEYIAAdhGsAKcMgj1bpePwmXmwU4wG32eZ48MiaaoQDPWZRgDT5VsZCYPQdb6JCHkifhgFKVp3Blx3zb9R3V1E5jm67NXBJ9cx3brkwu3yvVIyA2PwRnZgK6HT8bPDmhVkoB69fGyDVUltM9OYfsUibqEeiiB/6mf+HAAQpLkyh70K6zVXi8xBEASrYqY85fkz19pX3t1qWq5xA3U9+56sNCFFOZ7Hxda2JLnYTQ2m6j8wCxoEoYenBS17OaBdzGJtxkRkRDm4JGcXoZhqbRABqRkZq5GDG5SB/U6tUDLyVT3ed+dff23p3Dp1dd53FTl/lilzJRvnO0+d4sa3PKuT/iLXwD1YJV601YWb5qaSr5bNBSkGFcThyjTOXPR0ZxfikO8+fTwuczkT+NEz6EZn9xBZO4uD8VspWKB1KdlHrhYihj0keeM9SB5aMNZ3yeANzkpvI07+L5dW2e7sWapj2zNaaNSO0fsRoBk9lauhrROQFP6Uex1QCGsmeojIR9YGOK12L+dPIhyWKKWdCg3y1uri5zij0yi41GmHTDTdXVmS+SOB3qAFaXXot0W5xJz/081gfQQ9WHcOYAgJtKJyx51Nw3ld+7K2rdtLWEZLEsx7+nPJ6Yq1KPYQwlWH8mOSWLAudyUh/84ram0Jl9DnP1YpQ3SE2nMyulDs2W0ahkm4MA0w8ly88wAD6JtXYQDTQsO3guVnSBOlgCoIbSIE8Znnbu/zWv7vvPzJEcq0lZK36phTPYwz6zpMBakyMPAoW/LwaOGDkvGDoUmNOIuejB7jLpfmQIs1tLojqbUKaXhgG7SPk9AD6LU2vCdGa8OsfvsWK+Be1R2mYqlt+Wbm3niO7+v9dzb9Z1HV8zd00kd/uHMNzQ36ePsIAw2JmWqGACZbd3Hco2ljx+QkmEG689nQGB8yfkQXmTTI5p0oaQeIMNYBBWqRVW03Q0rDljWVQAqAYSABgdo3SW6G7Hnm/r0ebp1rzVWq1Dg4jXV2B9ofhxDqystdXaMiWpTxXV2QXBofFTbZG1Ly2y+YyxVhCYNvS4BM6+1BO6lZC2fZbsv08eQ49o8wlQyPMoZZyA71+FnsIn7piKgzMJXrG1AMIIsO6EMzrqrsm71J2Sg9PXJfFsv/t5k7fVLEfpFi5t5t+v47myZHmqMO8MXXGK2nlpDGPRXNJciZEonw7UTXCayHzJTs7+en77zVkEpL3sMZcrZmotf/Op8EUOGysghW32zWS3zyVOKjYsAY0+b1QBXqc1AlpDwbpLHquyqwNEfA0q+tS9b3bLj9jeswsKvYW8DmP5WTmW0tgZeDuLZIB9/RPy6wFJZ1RrPXMxwE9X+ta1pjOm6MT8HCpGtLMLTVHTFao1gtMMFnZmQ+IBWp19ANqNwHJ+j3bK3kDE68EBoDfldEy2ZHXenmpq/t85JR2ARFXhvWnY4TRE/hjqqHiwL86d9NuYaHqoDPv7N3oFOPRucKsUfn05BUDjveRlA7UecShITTrHQ1KVVC0jUpU9DKKNw3ZH+2hSyYtgZQ1OknM63JYsfukv0i89FabRdIYqxaq7G+FoueZf2d3upinGjM3+BujiSCSSJyuu3M3f6m+eO8FkJZnrokhTrzk1qPYE0NkZp54LYeNFBVaPdQBOo6D5Wz/qK4GjTvGTl1lI1n8f7xmHp6bJzp3P3r0xnO1BYbLrcaXpk7D6T36Wokgb/qoa6kouLljuFjhdV/Wx06te5A11z8msyGwQy/wCnF+ROb87e1tkUWBYiXadrr/ZJ4dYEM/T9QcATou1BMUEsOYRz5KD16p9DPr4JXnPI5Kjcxxv2v8UjiPUferxq0lPSfssp8n2zi8uhKhrgLnVwB3Uq2txLI7GWlkekf/nJjJ+FIvTgfaSBM1pnu/0HPTRz897fMsXDRbiXdxd9kK7TXClwhipufk+Gq2XbmwjAE6BEw6GHgJCRo+gWxpAya0Oe52sa9O06/VFfN92PGJspz3b6fjuuWnopZ02hyXd174ccUoAeTUBF7kZEn6ZiW637Ra8GoUuakVO65qodeZepseYpozdaZ5jHczD2K2Dq8LO9WbIkNLZK6ZuPdSEjDprWsPUKnVqStdMBzaFEy1gDIN5q55blhgBqprSlqdyC9lyzyec6/fbe2Oznjjrl3O9tRIqna5bXS0v3sP3vL2T4QXxspXocpSrcijuh2fXFGaGUHVHoZSUeNImdw0tNQBezbfeuiIpWeBJACaRPQSURAGe2t5wSPFTU82vnMfuuGbpYn1x/hrDvN07lnlzhsHYitnM3m17/HsaGpvaCwva+joktP0joq7TNUCfBP1Cw1CzvCRm477Z7dsGOhSb2NgLsOk2+oIHEo89AAAA700QgKNUbqqj/ktqqzFnpObMiy1iTsVzMY1ry0dR0JRDgU4pGkRB4Sc2T0/nUkBJvuCFDhBmemtz98bIK3YifP24SmRJECXDmMVjK3CzXZqWKQBPZ2dTAABM+AkAAAAAAJdxH5EeAAAAs3CPASxTbXJtaVBdWFlVVFlfXV9dX15RaHRdXVhicHlWVVJYXVZbbGxXc3NgWl1WWw6ZNdEAIMEZrm/BYSuqdCw0v/2/pCtFv3q+dauM/1THXhpSnnbYsQLdcaOFRPU0c32tGMHOp0+qCkhMUAIdp37U1MhBVyjelSbBktClDowEmXANgp9sNOGoLyC3x09LKcnp/ul//3/vzp15nm+//v+v7925M+64rrHzfOfkMx48DpuktVXdItRNwcSAvxcoMxcs6kM362BRPY0Gk6kp/tIKcP//WpuaggPoHjLF378ymRK+fz3Vf5iastiVydE0Ab6vYwONx2/EBk/5NyFJEL8kp7SkY2vbvGmqv7Xp3c6h11nZzZiNaWyMI6EwfP2y1ZbsMkJ1ocuNcT3bNtHEeXw1TOZW8lBF7HuXaSDeOumtG2ai/9mzzrR8x+gQG8BgUUgUJXI6EfCqhWYlwXS1qtrzAL6de254oaMGtd5ZlkAHBSSU8lLS1C1d+zVP5Hmtl1z3sWzngbTJI5saWlQvCA+bG/NcKxSOGteE3M9yS2zQQFuUaxa9Qid5azCF7x95lwq+cTK9Fq3mgN28B4qRNoJlVa1hW+lCIjEzuvg5RQO6letobAQNLOW/7iVwFDkoLfJSnNgb+XIcv5Q1daRiB3vaLExdV1cVNJwqQbZjbnvTrQ0igsPiHZyJmIuLNQ7HQYB6Eeu3kFqIvDrBXN6syOexYLye8YNttlG789t7AbnVs0KZ04lyhjm+j4u2TwCAs74xXgP0LVc2zzbz1nY8KVtSu/huNW6g4gm+rDRFs5/sp+beHSii1Ks7ZB0H07ejHZ4DBGii5xmOmNYwW3G6M2p2vXzDhFaof7aRC7cLwGsaea9bkcsDKNktKXyeUY3Nbe8in6jpoqHHYsRQ9yy7s1z6fMZXOxVGkxj01tYxAmn4uSYMfwMdeHe9VlrdrmCnn9TBj0XrtF/Rb/P99iUDABOycaIpHLaja9BKl1rBVtd7VhUZVBj6YiFJ6qo+/rM/2b6l9b3J+zgiT4Mz73SGKQldLFbT1qtNagmJAVrqMY2ZSQroDihs5ZE13yBNQ8uEGMjPj8Gtob/outQBYACuoyPi9uKsEfTv96xPB3Sp+BZMk1TbHvGb2KOdteKmO0kgkXo0Wi5EvRE1elpdtFYsKklDysyRLNJ9W7E6AL7ABEVTl9rNbbZpHIBu2DC3pFtwcyRXogCgAKadQ6FxeILBpL2ufXWBRFqdYSbhJFkdKbaGJeJp19NkkVMqXrKun8eZIWmtJlLz76ZpqF4B+JEhFWJgAY4J2fRMsZxH4oKJXv1U0sDbbrVvT60BgAKiqXP0kIoX2FKR/HUvWCBxpkDkdM621rdXem7rVrbqejqh93mYptjp6W0jrR21t1bHNGm5Dp4+tPhgBDTwsW0xywA0oZC4ymNIJ23mM55x9CNRoAGSm0thiabAigFn/SCSCkAp56qzz7JnTd+L5nm6c8KKd35kLKNAWv3fDZ0d49eHSi4pyPI1Vobg7x+BEoCVOP7UAnAV9q4jMS0aAhLRSac2t6QuAGHVq8ILBXqdOBukqgEiL4rOEiRKpryop6v7OZN1qVm3W4yKjOm2asprnE7R9G/WCSw1pZgtzHEvphlJbu9KHcxhN3BMglL35UT3EyvOhGjNRY1DtmG1SlUqaTKYLwcvORpQKpMHdqtYAlQAnEFFWBXSvjo5s65+PJPf95j+jGKQrjCZrYc3MoQey3LeRm/YYvwXf4ahbrBMXmx0AUBxe4hOffqcZuG6RgPOJNm88xX3FnljaaHyrI+e5rzjFbk4bkkHYq9emnEdZ1laP0ulQZcCZiNwnvIsKf2arTm2NT3y+51pGrM5rk9150ZHW5UlJ4gYlu6JAjy1z9yMGZ1AFaowGBEceuGcFYuVACmNE1E/LVbImoNQ9LceTN8B7La0Fh5arT2jUwRmTl9aPmqFCHRg11AUW7b+rol2/a5JeRqH/bZSwBUFY7eHDMGNfYf+mAloLteWtEw00dvX6BZZax1ah8KC5f3lU4wfRMxQXkOb8Mmfm+b1eglImibY1ABSn3VQMd2vTP3a+qKndKknnSIJ8ADipzxT5mh//zMLcav7RjsxUqyiUnGA/v16PCkUt0ol0aFDbo66gxJfVA9rvp5hxgAwVF20CydQ5OUkTOfUNthNkqmUYVdOgKUCNDafU+QiaWrdknlSZ1z1YjKgJJebMurMmna5pl5vxV+2t03uz09Z9SXJ7AdgX48iGSCjPvs3hoNgL10SwFjAagOpxjFG9FUDAW1XAiAbLrXg7M1q0WG2dWtXg4LpNgE+dT2iYpQKVpaVOuPru9cB2Liq8LV+53Z6mmtwsW4vjJtuptclaI8h5qCNXKXAXGsaqPHlqHB45YF9zpX7PYkLpoBHvF4aHo1N40vmsHpwDQCCpwxAimawvuUeVzmrIH7NS1almnt/32Lq/XfVzZevv567N2HOPccw4hr7GVHO6XkliXNPkq4wisaMm8R5++n9Ljv+y6Ccz9+/+SnHGDIVB185LsMlDv38XzcK+ZwwV6SvDMj3P6pBArq5KQEDAHjPqH8QxIzzQuks9dM8V1PNPa+8n3/U9VlVGOlYMZzqPjsZEivnL/W3xblnRs5tig5knrekMb406W4DySa0XoUwbj+Lv6tNX70aPkZe66ReZ2oLDvsHZpCNjj/NMtjLabPd7EPwUNRGI142j24CtrUjAhhBw5LXdyAJS1Bq85LOPy3xy5K+j6CNLEzkHozXpvp8hHDB+BpatuU+ZUWU4+jICy/pAC2KZaH10oaRngy5c1Eo6pznxZlAkvO8opBQVwiraAFaCSd9+CAEsp9HAFWrEWiZs/4mQ1IjfmYwfd5lpHK9dc/6qZnlQ5OH0l/Ksr5g0hpKciSvtV471XDv5i4p8e0mK3GPPB47ABZLtLRs5kg3bNv1vP6Fnq6j53USbxLClNNsuFEArod7ylaVOGyZvG4lciQT4qSaTiS6Zv+u1dP1KVddlMV5+7hy3+PTb6BSXP2Y8B8ArGiO/3L3/PBYoegojzawpLkC+FDlFVfa4duwl64V+Rg0fZgicAmBCb6RJ6z5ldEwZO9EnZUvkvKQgZKGmtNl5U3vJur8xdOtjf/EaK1cwwo1peSeriHIQME+y0WyNJgW6IqR+mgAxEv/2d3/9I27fItdnBDisEAJ9O0m1pETrM+G/HqvpSsQecQaoq8DBiagIR08618IELDRZymlHP35SpHmdtyXLKqw9f9zp1TIOK6Pj893V411V+v8332QEbwuw95y82kRt4V8rYNaT4l/9m8ITCbfP0BPMTk/zZ9SHo8J42cLXPm0p6y4P/7/feJMOaOWrxP+fEMJAKbHpTZiMaMAry6QCHUB1elLqUtW2zVJLJNbm6h2h+muYejsQedQD8/Zs92UtcrdEqVk2lCwzgqi+232g+atYCaoy1uDjPuoJ5kNmBeoIe9ddjYmVpEkMPmKZ/zcT1dbzqHT1k8haC24G+orr6s5+lLMC/2QDiFm7wCmuQR59E0j0OXc1c8CAXoBAQ4wK6Y63W75pHbjCRpw3HaAtSwc+9dTEp/35BJlF/ZchHSGSi8DhYufmEqnHiQl4wFqGrPZBsoLRZNefyRLFgtJke+pAZ6vDHsmcYJNS4PXjwToQBdVZ98e654qW7pk1ffgUTTVnguIQfIiK41GvELlpVLLUpRRbpsBwINCbhXl9JNs52WTC51+LUXdqaNZ4X492hQJ6Fl8MgqCrYDseU5ztWLmFUqkI9GDoVpF5JXSvNHMdSbJjk7hkZb/CtBJzpX+R9pAonOFdkybejkgiEasKWcY9CYdU/4ZLha6SsMYfDqxd8p2ymc3iEkBhqsCOGJPWLfkdZIfSgMlDZlprdXqz1ubv0s+ySTp59wQQ9iI8vcxj4FDd0bUCUYiq1AE/ANgl4efBrX8ExEypdUUY9ybsGjzFtzpO+aFG0hkJAxDQNUuAHKRitLD+XHAHHlDJaiSFD+Dav3TE9u+VsU9zaYrxcxTzzE+tp1VzYdLkx9ofOHeGwqhUi1NL7NxBCxfRr+ayXrCXGm2f/xtJkF5YMacYgq8jcV+n8DaLDTbAFdnMUqRnpjK1o4jbRT5hOmDD0onKb5cmcxcTUqR3psuameaoDmFccU7ggA/4dPNlkcxFde2tgFK62zHF704MCRB+L5m2NTqQIM1XfufU7us28KKK7NB7180Vq3WOUpZg8ptffEZ7/UJ5avAzJonk1qa95eJV3umVOtQMvJQyTExFliY1kffPnQSQQA/PpXTFFgz61fOKYL/k/5TgpmtKPlVLfhXhK/MCIno+gKOhtybIcbnAVq32anY3oCYLfKYvo8+u8EwbmxWxdGmc8nUd4+mlEPYaqe67y36Ytf8LnxBYsStFKTANTKgUO9bPS6yegjlPDhBRzZDmI28dfUyO+PjWs7xUlemIw6FNrx5oUbpK/IOLGkfHCib3riFE5cbB1apWYphMkCpY/No3ufQKRHilhkvyVHH9o5mf3Lh72zlZb3+jFsonri4M9O5J4gWNM95LzmUzEk8XA5GNqEkKnZz8poO6/ro/3UMChl+teTHaMgqZK+8MRF17QyYzHr/LKA704yy8TcRXnwNAEajE+9CZwSWjs/Di4EVYRSiUqBvf3Ut+a8709YeF4djMZ6b/VWT0pjoub9lb9i9nujUw4328MiTAe7VxTqAvqEtSuR6gOGi6cvsMVFkMNdqgdOcZ9rmAUalE+4KQIDJAxGoYB+hxK/iadb4svb+T8f7j6s5Vyi2Xnl57JvnsslIUbj+TJHBUPSeLVj184L2d5+muJ5/hGiXB/+tNrThpB5QqoWy7NX/TuYM3I8eq7kc7G/swmlK9yWDltYYmtqedVC0FaNKcuCs26+6sakBQaMDy0v3bCaAOQCHOKVj9CV9Z3/991T39Tfx/c+s2qWVMctYDMX5l1SLooeROjuSSSyzmJBFVyBehFkJYeSxOwUKryUxH5nHjmoN56lvlnkT0Um0U2zr0RhKZ5+ehPmVKlpHuwlGpatJ5FWf+dIEuqWJUCxYVKuWmeslIqgGDkAAJYty9R55+u8T+//r+loM3iaJ5koqWXscepAUKjseemULOeg2rfF/sYo6PI8DGrGIOsam7Io5JVEzJTEtqxE9CiHUKEtciiXSvFqKhiQAspmBaIhBAIkXJdKgHaAvpqbqW/ksdXu/txnfi0w9TdOejcBX9LK9tTqsgV1Gc9NI1YHN69hsim9cIB+k0dSGmUilegEUzJ9gBxILcWr09ZHaBpkEnc0KOrMAuo0lMfai9GQFXh+L1Mg54sdMnqz2Ls0y6bn+90OzRU4Rz5N52M6bApuX4pcJ34Ro75MohD6oUyNQRNHKrhgwdg0YTMASiH04CC8QQLjRkVzWZnGcM8ZgHq3pdCcAvpGzdrYBgk14fQYNpwVKuarV94vbE+vxv03SjbtdG5Sm0zAnYnNPL+YMbPWkKnmCkLzB5ZgdFbfL8WZHCbCmwPvSFcSCwFTwyovCorlfB0DIVYkEMAGulS1brQFgxKtLoMhDIKp3sKh/OpPpjvyXGrVm5Oz+YBod9ZKZ2WEuFXXYDvnJBFRjbu/GHTNA89lQ7G+V0TfSKcogBl8yF43UMUQ1p5xTIxUlJwBnIGaJCZgFT2dnUwAEHBgKAAAAAACXcR+RHwAAAFriW38QXlFVXFJUV1VbWF1UW1hfcKKxCQGTogFZrz8XCDDYuyRnPt0uurJl3741R12YyHtTzIM5hilfxO34+JWQZqfd46l4IGEhdcItNw6JASAlDWjiTU4yPJP8tlcamA4fx7EsuP1IGGAYMLsSmGYYsQ+qqR0ougMg5vUjaeEE1YIDsJTTOfdltKxb09/zVH3J0t6m1qSxuYsNwT4vG+2VWcLMYWG5mkd6bBMgeQCmVgNvh1SA2RmjkrzHkiGABSgd2gGepSlVqIwGyS73RZHyUDGrFh4ApMnVUe3zlyLbe2uWwvr0pwmRhBkXuc8z6lm4wj6PREbgSDaOqRFeA1+A21MjcFxZcQBTh8N5bMkPOACEhJbnaDYBmoVNy9ItDDTzOkkDQTBfbK51NOnMnqaa6/pWbVFnj6FzKptg+u1XkZmCVYS3mz5wqyHFj7d3sJW1d3UxAuqXAvxF1dzReJbn8EjIcHK14mN91wAmBTXlNcpZ7wB+e4lXVpQ1QtfqQXldQmdYGpsMzRmpNsU3VD7rf59P7BRTDIiRbnVX2/b1mD1kl3QbCB9kh4Y27GUBAF47zvbfZ/XggErHnCJSyiDM9W0E4JQVYpEchFHk6xU1zdnDDgu0m8pVPXX816kzv3e+W/q23Uo+B7ryNpYdJ/dQ709Y+AnQJw1ZOtEmUMezsHK1lXuJBZ+USSuOCWsx+dgcRgEQgAsrZp0JTqM9piL2ywv9t5OHLIMSvaOKqZwJ8WWjXW+xS4m6aJ5/bRGsl5z3abS+/Z6dmSBFbTjrMGejLb8Mn3VEmio6hbRv1nnZGccyZ0Q07isxPgd+36Z8PToATqvbBvaR88yZ8NDf8tAn1LGiXOE8lOUXT19HBfxIg6ZJsDpo+ElcZ8dqfXEm+Xxj5opyBs+k+GojwhtaPyZZ7ppJdFo/5NeVNLpwMVYOgAlan0ttAF6v24K1txutwaQaAtS1cjpBAg1AtFMYC8LwmmU7W15AhQjfZ6BjFtVRj+6HIQvbP0dKxcqbE4oO4gYTBQAsHKYfb4U2pd7lPPpUhyC3/9X3SXKlmAJw2vh1AgBKsYcclW/3JQRRhAt9dh26Aj2QAMzsIp20vgip0T/d1IL2MEkYqQlZvgg82MdQW9cSgE8Pg9XWAXi2DTeNecmck8OA5IEmygunwXRtua5+tAFwfdaK0f4ARql9puLO+SJVJdUQoLYtjIMMAGV5oYlFccrfl4tG2tMTx0U9PG7Gk+hkYlO3Kp8qT0qeEHC7PgNlPRtI0y64YIdB16IDpp5GsKbkVq/sD3w+c8tl5iIkMN0qhB0GTqE+NbfLXRrzcIa+S0SnhoivZkp907UT6erDLzeEVfoWHw3+wbaCKpKKC+2VRBdshVDcb8N9tiuABoAlmzjMcqMAuCEFVyt0wlNKuxpAAZDY4K4KUqGUuOaLoSc5bV494/0tos8ixKapHEd2JrW9TUzqubIcy98g6Mkcevwg83Sd57lnFsQ5oA9YAFXNZ9sHMAHsIQhvmax7NOBi9pLhafdKW2/JQBRQSJ5xjWjwAVKnLLqMWS06L9LWtWfo79ApEWxBORNP+jHLks/E7oL3mTJHeSd9vbkZq//FRt/aUO2yLoQIzT6Lrw8dmFAcDTMh5qaerQlFTNOTdqxNHltGgen5Dtvihw9GneC9PJPg5HXJNvc83n8L6JQccldeLDjOe5i0ndargV65BxG6ybM5C/syl+ei1VWYkHex3Tqx67URHdYUO5iM/WpM6/BqmN0ZAu0oCNs0J5VE9EMHwNkQkmzomVnRBD53jMODRAPOUCcPoPqMl1Jy6smaI+7xMNG+zGLrhpZMelIc2Nd3oXOKaXKmgP9sLtr6E+v3OUWxl2kC5peUW9xBWV0L2wuoyV4oorl+Zk3Yt5AomsF+JNdfCq1FDLw8CwloW5BbsOdt7/ECj5wHXAI=]=]},
}


function SunUI.refreshBackdrop()
    if not main or not main.Parent then return end
    local bg = main:FindFirstChild("BackgroundImage")
    if bg then
        bg.Position, bg.Size = UDim2.fromScale(0, 0), UDim2.fromScale(1, 1)
        bg.ScaleType = Enum.ScaleType.Crop
    end
    local incoming = main:FindFirstChild("BackgroundIncoming")
    if incoming then incoming.Position, incoming.Size, incoming.ScaleType = UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Enum.ScaleType.Crop end
    local veil = main:FindFirstChild("BackgroundVeil")
    if veil then
        veil.BackgroundColor3 = Color3.fromRGB(5, 8, 10)
        veil.BackgroundTransparency = 0.72
        local gradient = veil:FindFirstChildOfClass("UIGradient")
        if gradient then gradient:Destroy() end
    end
    if SunUI.shapeRefs then SunUI.shapeRefs.headingPanel.Visible = false end
    if scriptLogoRef then scriptLogoRef.TextStrokeColor3, scriptLogoRef.TextStrokeTransparency = Color3.new(0, 0, 0), 0.72 end
end

-- Procedural Christmas scene. The embedded clip begins at 00:56 of the supplied song.
SunUI.christmas = {duration = 18, sourceStart = 56, rate = 30,
    volume = "AFHBAAAXMICSLJIGAACTMIKQJHGIGASXTKNZYOSXVZZUOEEZRQZUOOVZVGAWWRQPPMNSPEBZSMGIIIJTVLNSGEDDCCESWVWZUQJHHHEDBABXJIGEEBAAAAEZIEDCBAAAAACYWSTQMVXHACHZIGGHDAAAAADSKHDDBBADGANZPNKHGGFKLILSOMKIFGHKIFJZLNGIEEKEAANXHHIFGHJFAAGYKKHHGDEJIIKVJKIHJKMHKAKZUMLKKONFDBIZNOHPTMOMMEIZRMOKHFMYKIRYTNNJHIKJLERZMJIIIILNMKRWLKJJHGIICCJZLKJIKKINMJNYNOLMMMIFJGRVMNKJNMNOHMUSMOONMLMHBCNZNJIIINVKNGQUMKHHHHJIKKOUKIHHFFFDCDOVIIJIIHEAAAMVIFFGEEGOBALRSOOOHQSLNHNWMLFHECFFFHOOLLJKJHIIBAKXJEDDBALNGENQKFEFDCHKHJTVGEDDBAEMMFYOQLDCCEIFAAPUHFEECBBAAAISKHHFGGJFAANXMJGCBBIMGMONFA",
    bass = "ALNJBACTRNGNONNNDAESPNNQMKKLKEMZXPQZZMTZWZZYSKIZQSZWQQXZZNHVPOONNMPOICBYJGHIIGGGAADTKKJJJJJIBAAVNMLMMLKKDDDZMKJJIHHHCDEZLJIIIHGHCAEVHHGFFFFEAADZJIHHHGGGFAHWLJJIIIHHDADZROOONNMLJBIVRPONMMLJIBFZLOJOLLOHBAOZMMOMNMNNECIZOONMLLNOLCGYLLMMLLLKJCIWIIGGHHHIHAKYMLLLLKLLFAHZNMLKMLKIHBLXMLMMMMKEAAIYLMMMMLMKEAKZMMMMMLKIBAIZQPNNNNMPNINYLNKNMPHIJHMTKLJKKLKJCAHRLKKJIIIIBALUMLMLLLJIBAOWNMMMMMLGAALXOMMMLLMHBAQYOMMLLLKFAALYOLMMMMMTFALPKKJJIJIEAAMVIIHIHHHHBAOPKIIIHHGGEANYJJIIHHHGAALQJHHHGGGGAANWIIIIHHHCAAPNKJJIIIJHAARXKKJJIHHIGAPVLMLJJLOKEAPWLKJIIHIFCBNPHC",
    treble = "AHGEBABXKHGYKIEDAAGXKEKURRNHECXOFDDGPSPOONJKHGMZPKIEFCDCAAAEEFEFEEDEDCEVPLJIJGETPOOQICCCAADKGFHUOMIFDCBCBACFHIHEEBAAAAKUKJGGCAABAABHGIGEHHGFCAIZQQRTFBBAAACPNKFBAAAACFPTPOIGCAESYWZWROLHBCJMKOSZSZOKFEPQLOJHIJIGBAAAAAGVQRMOJECHIHKSLJIGHFGGFGLVPNKJKHFHFEGIJMJGHLVMHDIRPPLJDELNURNKKKFECEIIJGQTNMJIDDDKMMIIIHFFECFECBJULLJIEEDFGILJKKIIIIHIJHPYURNMKJPXUWWTUZYZYTZLFFPYPKIKGGKPYZZZZRIEFFFNYXSUMLJKHJFGGKKJNMKGFGBAAAKKIJHGBAACAAKOONTZTZZSZNPXOMJHFEPQZZVMPVPWUQRUHAJQSJHHCCZZYZZZTMGHGFGPSWZXNKHHCDGJHFHJKFCBAACCAAJMKKHGABAAAAAEFEECABAAAAPULKGFBBAEGGFFBA",
    beats = {0.22, 0.609, 0.998, 1.556, 1.966, 2.355, 2.744, 3.153, 3.552, 3.941, 4.35, 4.749, 5.148, 5.547, 5.946, 6.346, 6.745, 7.144, 7.543, 7.942, 8.351, 8.75, 9.139, 9.538, 9.947, 10.346, 10.746, 11.135, 11.534, 11.943, 12.342, 12.741, 13.14, 13.539, 13.938, 14.337, 14.737, 15.136, 15.405, 15.944, 16.333, 16.742, 17.141, 17.54},
    strength = {1.0, 1.0, 1.0, 1.0, 0.482, 1.0, 0.588, 0.785, 0.577, 1.0, 0.727, 1.0, 0.77, 1.0, 0.55, 1.0, 0.759, 1.0, 0.663, 1.0, 0.797, 1.0, 0.527, 1.0, 0.57, 1.0, 0.602, 0.884, 0.368, 1.0, 0.553, 0.921, 0.701, 1.0, 0.856, 1.0, 0.507, 1.0, 0.576, 1.0, 0.487, 1.0, 0.574, 1.0},
}



SunUI.christmas.villageWidth, SunUI.christmas.villageHeight = 1080, 720

SunUI.assetIds = {
    cozy = "131684826599709", market = "140272391850646",
    christmas_village = "139766706931083", christmas_flake = "111479335004565", christmas_glow = "122392660806866",
}
SunUI.remoteAssets = {
    christmas_intro = {file = "Sunburn_Christmas_FG_v1.mp3", url = "https://file.garden/algLafWA1jk8WMfK/All%20I%20Want%20for%20Christmas%20Is%20You_spotdown.org.mp3"},
}
SunUI.christmas.loadTimeout = 12

function SunUI.buildChristmasVillage(owner, softGlow)
    local cfg = SunUI.christmas
    local layer = SunUI.new("Frame", owner, {Name = "ElfVillage", Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(4, 9, 18), Active = false, ClipsDescendants = true, ZIndex = 1})
    local scene = {layer = layer, windows = {}}
    local asset = SunUI.materialize("christmas_village")
    if asset then
        scene.image = SunUI.new("ImageLabel", layer, {Name = "VillageArtwork", Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1, Image = asset, ImageColor3 = Color3.new(1, 1, 1), ImageTransparency = 0,
            ScaleType = Enum.ScaleType.Stretch, Active = false, ZIndex = 2})
        for _, pos in ipairs({{0.503, 0.350, 44}, {0.386, 0.536, 34}, {0.620, 0.558, 38},
            {0.220, 0.425, 34}, {0.130, 0.568, 34}, {0.786, 0.430, 34}, {0.837, 0.550, 38}}) do
            local glow = softGlow(layer, "CottageWindowGlow", 0, 0, 50, 50, Color3.fromRGB(255, 185, 80), 0.90, 3)
            scene.windows[#scene.windows + 1] = {object = glow, x = pos[1], y = pos[2], size = pos[3]}
        end
    else
        -- A local illustrated fallback still shows cottages when image loading is unavailable.
        local canvas = SunUI.new("Frame", layer, {Name = "NativeVillage", AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(1200, 800), BackgroundTransparency = 1, ZIndex = 2})
        scene.nativeScale = SunUI.new("UIScale", canvas, {Scale = 1})
        local moon = SunUI.new("Frame", canvas, {Name = "Moon", Position = UDim2.fromOffset(910, 75),
            Size = UDim2.fromOffset(52, 52), BackgroundColor3 = Color3.fromRGB(170, 189, 218), BackgroundTransparency = 0.12, ZIndex = 2})
        SunUI.round(moon, "circle")
        for i, spec in ipairs({{125, 385, 200, 185}, {465, 307, 260, 258}, {875, 385, 205, 185}}) do
            local x, y, w, h = spec[1], spec[2], spec[3], spec[4]
            local body = SunUI.new("Frame", canvas, {Name = "BlackElfCottage", Position = UDim2.fromOffset(x, y),
                Size = UDim2.fromOffset(w, h), BackgroundColor3 = Color3.fromRGB(17 + i * 2, 23, 31), ZIndex = 3})
            SunUI.round(body, 9)
            for row = 1, 24 do
                local p = row / 24
                local rw = w * 1.22 * p
                SunUI.new("Frame", canvas, {Name = "SnowyPointedRoof", Position = UDim2.fromOffset(x + w * 0.5 - rw * 0.5, y - h * 0.80 + (row - 1) * h * 0.80 / 24),
                    Size = UDim2.fromOffset(rw, h * 0.80 / 24 + 0.5), BackgroundColor3 = row < 4 and Color3.fromRGB(118, 141, 172) or Color3.fromRGB(31, 43, 62), ZIndex = 4})
            end
            for k = 1, 2 do
                local pane = SunUI.new("Frame", body, {Name = "WarmWindow", Position = UDim2.fromScale(0.14 + (k - 1) * 0.48, 0.20),
                    Size = UDim2.fromScale(0.24, 0.29), BackgroundColor3 = Color3.fromRGB(255, 186, 83), ZIndex = 5})
                SunUI.round(pane, 6)
                SunUI.new("Frame", pane, {Position = UDim2.new(0.5, -1, 0, 0), Size = UDim2.new(0, 2, 1, 0), BackgroundColor3 = Color3.fromRGB(41, 25, 18), ZIndex = 6})
                SunUI.new("Frame", pane, {Position = UDim2.new(0, 0, 0.5, -1), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = Color3.fromRGB(41, 25, 18), ZIndex = 6})
            end
        end
    end
    function scene.fit(v)
        if scene.nativeScale then scene.nativeScale.Scale = math.max(v.X / 1200, v.Y / 800) end
        if not scene.image then return end
        local w, h = cfg.villageWidth, cfg.villageHeight
        local aspect = v.X / math.max(v.Y, 1)
        local cropW, cropH = w, h
        if aspect > w / h then cropH = w / aspect else cropW = h * aspect end
        local cropX = (w - cropW) * 0.5
        local cropY = (h - cropH) * 0.18
        local scaleX, scaleY = v.X / cropW, v.Y / cropH
        scene.image.Position = UDim2.fromOffset(-cropX * scaleX, -cropY * scaleY)
        scene.image.Size = UDim2.fromOffset(w * scaleX, h * scaleY)
        for _, item in ipairs(scene.windows) do
            local px, py = (item.x * w - cropX) * scaleX, (item.y * h - cropY) * scaleY
            item.object.Position = UDim2.fromOffset(px, py)
            item.object.Size = UDim2.fromOffset(item.size * scaleX, item.size * scaleY)
            item.object.Visible = px > -50 and px < v.X + 50 and py > -50 and py < v.Y + 50
        end
    end
    return scene
end

function SunUI.buildChristmasIntro(parent)
    local cfg = SunUI.christmas
    local cream = Color3.fromRGB(255, 252, 241)
    local gold = Color3.fromRGB(255, 207, 100)
    local red = Color3.fromRGB(255, 55, 92)
    local green = Color3.fromRGB(85, 255, 163)
    local muted = Color3.fromRGB(222, 241, 237)
    local view = {lights = {}, flakes = {}, branches = {}, gifts = {}, ornaments = {}, sparks = {}, closed = false}
    local root = SunUI.new("Frame", parent, {Name = "ChristmasIntro", Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1, Active = false, Visible = false, ClipsDescendants = false, ZIndex = 1})
    view.root = root
    local glowAsset = SunUI.materialize("christmas_glow")
    local flakeAsset = SunUI.materialize("christmas_flake")
    local alphaRecords, alphaLookup = {}, {}
    local function setAlpha(object, property, value)
        local fields = alphaLookup[object]
        local record = fields and fields[property]
        if record then
            record.value = math.clamp(value, 0, 1)
            if property == "TextTransparency" and fields.TextStrokeTransparency then
                fields.TextStrokeTransparency.value = 0.24 + record.value * 0.76
            end
        else object[property] = math.clamp(value, 0, 1) end
    end
    local function glowAlpha(object, value)
        setAlpha(object, object:IsA("ImageLabel") and "ImageTransparency" or "BackgroundTransparency", value)
    end
    local function circle(owner, name, x, y, w, h, color, alpha, z)
        local object = SunUI.new("Frame", owner, {Name = name, AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundColor3 = color,
            BackgroundTransparency = alpha or 0, ZIndex = z or 5})
        SunUI.round(object, "circle")
        return object
    end
    local function wire(owner, name, x1, y1, x2, y2, color, z)
        local dx, dy = x2 - x1, y2 - y1
        return SunUI.new("Frame", owner, {Name = name, AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset((x1 + x2) * 0.5, (y1 + y2) * 0.5),
            Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), 1.1),
            Rotation = math.deg(math.atan2(dy, dx)), BackgroundColor3 = color, BackgroundTransparency = 0.22, ZIndex = z or 10})
    end
    local function softGlow(owner, name, x, y, w, h, color, alpha, z)
        if not glowAsset then return circle(owner, name, x, y, w, h, color, math.max(0.75, alpha), z) end
        return SunUI.new("ImageLabel", owner, {Name = name, AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1,
            Image = glowAsset, ImageColor3 = color, ImageTransparency = alpha, Active = false, ZIndex = z or 8})
    end
    local village = SunUI.buildChristmasVillage(root, softGlow)
    view.village = village
    local stage = SunUI.new("Frame", root, {Name = "IntroStage", AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.51), Size = UDim2.fromOffset(920, 500), BackgroundTransparency = 1, ZIndex = 3})
    local stageScale = SunUI.new("UIScale", stage, {Scale = 1})
    local tree = SunUI.new("Frame", stage, {Name = "ChristmasTree", AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromOffset(245, 465), Size = UDim2.fromOffset(340, 440), BackgroundTransparency = 1, ZIndex = 4})
    local treeScale = SunUI.new("UIScale", tree, {Scale = 0.9})
    local floor = circle(tree, "WarmGround", 170, 425, 305, 19, gold, 0.96, 4)
    circle(tree, "GroundShadow", 170, 429, 230, 10, Color3.fromRGB(2, 9, 9), 0.30, 4)
    local trunk = SunUI.new("Frame", tree, {Name = "TreeTrunk", Position = UDim2.fromOffset(157, 375),
        Size = UDim2.fromOffset(26, 48), BackgroundColor3 = Color3.fromRGB(102, 61, 41), ZIndex = 5})
    SunUI.round(trunk, 4)
    SunUI.new("UIGradient", trunk, {Color = ColorSequence.new(Color3.fromRGB(255, 230, 170), Color3.fromRGB(102, 106, 93))})
    for layer, spec in ipairs({{48, 125, 113}, {112, 210, 135}, {199, 286, 149}, {283, 325, 124}}) do
        for row = 1, 32 do
            local p = row / 32
            local width = 4 + spec[2] * p ^ 0.88 + math.sin(row * 2.5) * 0.65
            local y = spec[1] + (row - 1) * spec[3] / 32
            local branch = SunUI.new("Frame", tree, {Name = "PineBranch", Position = UDim2.fromOffset(170 - width / 2, y),
                Size = UDim2.fromOffset(width, spec[3] / 32 + 0.65),
                BackgroundColor3 = Color3.fromRGB(40, 157, 95):Lerp(Color3.fromRGB(12, 66, 47), p * 0.72),
                BackgroundTransparency = 1, ZIndex = 5 + layer})
            view.branches[#view.branches + 1] = {object = branch, delay = (407 - y) / 350 * 1.15}
        end
    end
    local starGroup = SunUI.new("Frame", tree, {Name = "TreeStar", AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(170, 34), Size = UDim2.fromOffset(72, 72), BackgroundTransparency = 1, ZIndex = 12})
    local starScale = SunUI.new("UIScale", starGroup, {Scale = 1})
    local starHalo = softGlow(starGroup, "StarHalo", 36, 36, 126, 126, gold, 0.32, 12)
    local starInner = softGlow(starGroup, "StarAura", 36, 36, 68, 68, cream, 0.18, 12)
    local star = SunUI.text(starGroup, "★", UDim2.fromOffset(0, -1), UDim2.fromOffset(72, 72), 53, cream, 13)
    star.Name, star.Font, star.TextXAlignment, star.TextTruncate = "ChristmasStar", Enum.Font.GothamBlack, Enum.TextXAlignment.Center, Enum.TextTruncate.None
    SunUI.new("UIGradient", star, {Rotation = 90, Color = ColorSequence.new(cream, gold)})
    local function addLight(owner, x, y, color, group, order, size)
        local halo = softGlow(owner, "LightHalo", x, y, size * 5.4, size * 5.4, color, 0.48, 10)
        local core = circle(owner, "ChristmasLight", x, y, size, size, color, 0.08, 11)
        SunUI.stroke(core, Color3.fromRGB(11, 20, 23), 0.48, 0.8)
        local pin = circle(owner, "LightWhite", x - size * 0.12, y - size * 0.13,
            size * 0.32, size * 0.32, cream, 0.08, 12)
        view.lights[#view.lights + 1] = {halo = halo, core = core, pin = pin, group = group, order = order, size = size}
        return core, halo, pin
    end
    local palette = {gold, cream, red, green}
    local order = 0
    for band, spec in ipairs({{128, 112, 5}, {210, 195, 7}, {294, 267, 9}, {370, 305, 11}}) do
        local px, py
        for i = 1, spec[3] do
            local p = (i - 1) / (spec[3] - 1)
            local x, y = 170 + (p - 0.5) * spec[2], spec[1] + math.sin(p * math.pi) * 16
            if px then wire(tree, "GoldenGarland", px, py, x, y, Color3.fromRGB(215, 182, 113), 10) end
            order = order + 1
            addLight(tree, x, y, palette[(i + band) % 4 + 1], band, order, 7.6)
            px, py = x, y
        end
    end
    for i, pos in ipairs({{154, 101}, {133, 172}, {204, 182}, {112, 254}, {235, 260}, {76, 340}, {179, 331}, {271, 350}}) do
        local ornament = SunUI.new("Frame", tree, {Name = "HangingOrnament", AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromOffset(pos[1], pos[2]), Size = UDim2.fromOffset(14, 24), BackgroundTransparency = 1, ZIndex = 12})
        SunUI.new("Frame", ornament, {Position = UDim2.fromOffset(6.5, 0), Size = UDim2.fromOffset(1, 9),
            BackgroundColor3 = gold, BackgroundTransparency = 0.5, ZIndex = 12})
        local ball = circle(ornament, "Bauble", 7, 15, 12, 14, i % 3 == 0 and gold or red, 0.08, 13)
        SunUI.new("UIGradient", ball, {Rotation = 35, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(130, 100, 110))})
        view.ornaments[i] = ornament
    end
    for i, spec in ipairs({{81, 433, 51, 38}, {238, 435, 61, 44}, {286, 414, 36, 32}}) do
        local gift = SunUI.new("Frame", tree, {Name = "ChristmasGift", AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromOffset(spec[1], spec[2]), Size = UDim2.fromOffset(spec[3], spec[4]),
            BackgroundColor3 = i == 2 and Color3.fromRGB(27, 117, 85) or Color3.fromRGB(158, 39, 62), ZIndex = 14})
        SunUI.round(gift, 4)
        SunUI.new("UIGradient", gift, {Rotation = 40, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(147, 126, 130))})
        SunUI.new("Frame", gift, {Position = UDim2.new(0.5, -2.5, 0, 0), Size = UDim2.new(0, 5, 1, 0), BackgroundColor3 = gold, ZIndex = 15})
        SunUI.new("Frame", gift, {Position = UDim2.new(0, 0, 0.32, 0), Size = UDim2.new(1, 0, 0, 4), BackgroundColor3 = gold, ZIndex = 15})
        local bow = SunUI.text(gift, "∞", UDim2.new(0.5, -15, 0, -19), UDim2.fromOffset(30, 26), 28, gold, 16)
        bow.TextXAlignment, bow.TextTruncate = Enum.TextXAlignment.Center, Enum.TextTruncate.None
        view.gifts[i] = {object = gift, x = spec[1], y = spec[2]}
    end
    for i = 1, 10 do
        local spark = SunUI.text(tree, "✦", UDim2.fromOffset(0, 0), UDim2.fromOffset(18, 18), 12, gold, 15)
        spark.TextXAlignment, spark.TextTruncate = Enum.TextXAlignment.Center, Enum.TextTruncate.None
        view.sparks[i] = spark
    end
    local titleGroup = SunUI.new("Frame", stage, {Name = "IntroTitleGroup", Position = UDim2.fromOffset(443, 155),
        Size = UDim2.fromOffset(400, 224), BackgroundTransparency = 1, ZIndex = 16})
    local season = SunUI.text(titleGroup, "A   C H R I S T M A S   N I G H T", UDim2.fromOffset(3, 0), UDim2.fromOffset(396, 22), 11, gold, 17)
    local letters = {}
    for i = 1, 7 do
        local letter = SunUI.text(titleGroup, string.sub("SUNBURN", i, i), UDim2.fromOffset((i - 1) * 49, 37),
            UDim2.fromOffset(63, 78), 69, cream, 17)
        letter.Font, letter.TextTruncate = Enum.Font.GothamBlack, Enum.TextTruncate.None
        local shimmer = SunUI.new("UIGradient", letter, {Rotation = 82, Color = ColorSequence.new(cream, gold)})
        letters[i] = {object = letter, gradient = shimmer, x = (i - 1) * 49}
    end
    local greeting = SunUI.text(titleGroup, "Merry Christmas", UDim2.fromOffset(4, 124), UDim2.fromOffset(390, 30), 23, cream, 17)
    greeting.Font = Enum.Font.GothamMedium
    local credit = SunUI.text(titleGroup, "made by cry", UDim2.fromOffset(5, 164), UDim2.fromOffset(220, 20), 12, muted, 17)
    local track = SunUI.new("Frame", titleGroup, {Name = "IntroTimeline", Position = UDim2.fromOffset(5, 207),
        Size = UDim2.fromOffset(335, 2), BackgroundColor3 = Color3.fromRGB(41, 66, 60), ZIndex = 17})
    local fill = SunUI.new("Frame", track, {Name = "Progress", Size = UDim2.fromScale(0, 1), BackgroundColor3 = gold, ZIndex = 18})
    local bars = {}
    for i = 1, 14 do
        local bar = SunUI.new("Frame", titleGroup, {Name = "MusicGlow", AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromOffset(247 + (i - 1) * 6.6, 183), Size = UDim2.fromOffset(2.4, 5),
            BackgroundColor3 = gold, BackgroundTransparency = 0.25, ZIndex = 17})
        SunUI.round(bar, 2); bars[i] = bar
    end
    local cable = SunUI.new("Frame", root, {Name = "HangingLights", Size = UDim2.new(1, 0, 0, 80), BackgroundTransparency = 1, ZIndex = 4})
    local hanging, wires = {}, {}
    for i = 1, 20 do
        local core, halo, pin = addLight(cable, 0, 0, palette[i % 4 + 1], i % 4 + 1, i, 8)
        hanging[i] = {core = core, halo = halo, pin = pin, p = (i - 1) / 19}
        if i > 1 then wires[i - 1] = wire(cable, "HangingCable", 0, 0, 1, 0, Color3.fromRGB(82, 100, 77), 9) end
    end
    for i = 1, 24 do
        local size = 13 + (i % 4) * 3
        if flakeAsset then
            view.flakes[i] = SunUI.new("ImageLabel", root, {Name = "FallingSnow", AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0, 0), Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1,
                Image = flakeAsset, ImageColor3 = Color3.new(1, 1, 1), ImageTransparency = 0.13 + i % 3 * 0.10,
                Active = false, ZIndex = 18})
        else
            local flake = SunUI.text(root, "❄", UDim2.fromScale(0, 0), UDim2.fromOffset(size + 4, size + 4), size, cream, 18)
            flake.Name, flake.TextXAlignment, flake.TextTruncate = "FallingSnow", Enum.TextXAlignment.Center, Enum.TextTruncate.None
            view.flakes[i] = flake
        end
    end
    local link = SunUI.text(root, "discord.gg/sunburn", UDim2.new(0, 22, 1, -41), UDim2.fromOffset(185, 18), 10, muted, 20)
    local status = SunUI.text(root, "FELIZ NAVIDAD", UDim2.new(0, 22, 1, -64), UDim2.fromOffset(270, 18), 10, gold, 20)
    link.Size, status.Size = UDim2.new(1, -175, 0, 18), UDim2.new(1, -175, 0, 18)
    local skip = SunUI.new("TextButton", root, {Name = "Skip", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -18, 1, -18),
        Size = UDim2.fromOffset(112, 44), Text = "ENTRAR  ›", Font = Enum.Font.GothamBold, TextSize = 11,
        TextColor3 = cream, BackgroundColor3 = Color3.fromRGB(12, 32, 29), BackgroundTransparency = 0.12, AutoButtonColor = false, Active = true, Modal = false, ZIndex = 21})
    SunUI.round(skip, 12); local skipStroke = SunUI.stroke(skip, gold, 0.60, 1)
    skip.Activated:Connect(function() view.closed = true end)
    local beatIndex, previousTime = 0, -1
    local function envelope(data, t)
        local position = math.clamp(t * cfg.rate, 0, #data - 1)
        local index, blend = math.floor(position) + 1, position % 1
        local a, b = string.byte(data, index), string.byte(data, math.min(index + 1, #data))
        return ((a - 65) + (b - a) * blend) / 25
    end
    local function ease(t) t = math.clamp(t, 0, 1); return 1 - (1 - t) ^ 3 end
    function view.fit()
        local cam = Workspace.CurrentCamera
        local v = root.AbsoluteSize
        if not v or v.X < 100 or v.Y < 100 then v = cam and cam.ViewportSize or Vector2.new(844, 390) end
        local portrait = v.X < v.Y
        local w, h = portrait and 430 or 920, portrait and 790 or 500
        stage.Size = UDim2.fromOffset(w, h)
        stageScale.Scale = math.max(0.12, math.min((v.X - 28) / w, (v.Y - 118) / h, 1.5))
        tree.Position = UDim2.fromOffset(portrait and 215 or 245, 465)
        titleGroup.Position = UDim2.fromOffset(portrait and 37 or 443, portrait and 527 or 155)
        for i, item in ipairs(hanging) do
            local x, y = item.p * v.X, 13 + math.sin(item.p * math.pi) * 32
            item.core.Position, item.halo.Position = UDim2.fromOffset(x, y), UDim2.fromOffset(x, y)
            item.pin.Position = UDim2.fromOffset(x - 0.96, y - 1.04)
            if i > 1 then
                local p = hanging[i - 1].p
                local x1, y1 = p * v.X, 13 + math.sin(p * math.pi) * 32
                local dx, dy = x - x1, y - y1
                local line = wires[i - 1]
                line.Position = UDim2.fromOffset((x + x1) * 0.5, (y + y1) * 0.5)
                line.Size, line.Rotation = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), 1.1), math.deg(math.atan2(dy, dx))
            end
        end
        village.fit(v)
        view.viewport = v
    end
    function view.update(age, musicTime, loudness)
        musicTime = math.clamp(musicTime or 0, 0, cfg.duration)
        local fade = ease(age / 0.45) * (1 - ease((musicTime - cfg.duration + 0.75) / 0.75))
        view.fade, root.Visible = fade, fade > 0.001
        if musicTime < previousTime then beatIndex = 0 end
        while cfg.beats[beatIndex + 1] and cfg.beats[beatIndex + 1] <= musicTime do beatIndex = beatIndex + 1 end
        previousTime = musicTime
        local pulse = beatIndex > 0 and math.exp(-(musicTime - cfg.beats[beatIndex]) * 9.5) * cfg.strength[beatIndex] or 0
        local volume = envelope(cfg.volume, musicTime)
        local bass = envelope(cfg.bass, musicTime)
        local treble = envelope(cfg.treble, musicTime)
        local live = math.clamp((loudness or 0) / 600, 0, 1)
        local energy = volume * 0.75 + live * 0.25
        for i, item in ipairs(village.windows) do
            glowAlpha(item.object, 0.91 - pulse * 0.11 - energy * 0.025)
        end
        local reveal = ease((age - 0.2) / 1.7)
        treeScale.Scale = 0.90 + reveal * 0.10 + pulse * 0.012
        tree.Rotation = math.sin(age * 0.7) * 0.6 + math.sin(age * 1.6) * 0.15
        setAlpha(floor, "BackgroundTransparency", 0.88 - bass * 0.05 - pulse * 0.05)
        if not view.branchesRevealed then
            for _, item in ipairs(view.branches) do setAlpha(item.object, "BackgroundTransparency", 1 - 0.94 * ease((age - item.delay) / 0.65)) end
            if age >= 2.5 then view.branchesRevealed = true end
        end
        for i, item in ipairs(view.lights) do
            local chase = (i + beatIndex) % 4 == 0 and 1 or 0.35
            local wave = 0.5 + 0.5 * math.sin(musicTime * 2.1 - item.order * 0.37 + item.group)
            local brightness = math.clamp(0.40 + chase * pulse * 0.60 + wave * 0.12 + treble * 0.16, 0, 1)
            local on = ease((age - 0.15 - item.order * 0.024) / 0.35)
            setAlpha(item.core, "BackgroundTransparency", 1 - on * (0.58 + brightness * 0.38))
            setAlpha(item.pin, "BackgroundTransparency", 1 - on * (0.54 + brightness * 0.42))
            glowAlpha(item.halo, 1 - on * (0.20 + brightness * 0.53))
            local size = item.size * (0.97 + pulse * 0.12 + brightness * 0.05)
            item.core.Size = UDim2.fromOffset(size, size)
            local haloSize = item.size * (5.3 + pulse * 1.8 + energy * 0.5)
            item.halo.Size = UDim2.fromOffset(haloSize, haloSize)
        end
        starScale.Scale = (0.72 + ease((age - 1.35) / 0.7) * 0.28) * (1 + pulse * 0.12)
        star.Rotation = math.sin(age * 0.8) * 4
        glowAlpha(starHalo, 0.40 - pulse * 0.22 - energy * 0.07)
        glowAlpha(starInner, 0.28 - pulse * 0.18)
        for i, ornament in ipairs(view.ornaments) do ornament.Rotation = math.sin(age * 1.5 + i * 0.9) * (1.3 + treble * 3.2) end
        for i, item in ipairs(view.gifts) do
            item.object.Position = UDim2.fromOffset(item.x, item.y - pulse * (1.5 + i * 0.4))
            item.object.Rotation = math.sin(age * 1.1 + i) * 0.7
        end
        for i, spark in ipairs(view.sparks) do
            local p = (age * 0.085 + i * 0.113) % 1
            local angle, radius = p * math.pi * 8 + i, 14 + p * 145
            spark.Position = UDim2.fromOffset(162 + math.sin(angle) * radius, 48 + p * 340)
            setAlpha(spark, "TextTransparency", 0.18 + (1 - math.sin(p * math.pi)) * 0.62 - pulse * 0.12)
            spark.Rotation = age * 20 + i * 36
        end
        for i, item in ipairs(letters) do
            local p = ease((age - 1.0 - i * 0.075) / 0.8)
            item.object.Position = UDim2.fromOffset(item.x, 37 + (1 - p) * 27 - pulse * 1.1)
            setAlpha(item.object, "TextTransparency", 1 - p)
            item.gradient.Offset = Vector2.new(math.sin(musicTime * 0.65 + i * 0.25) * 0.15, 0)
        end
        setAlpha(season, "TextTransparency", 1 - ease((age - 0.45) / 0.7))
        setAlpha(greeting, "TextTransparency", 1 - ease((age - 1.05) / 0.7))
        setAlpha(credit, "TextTransparency", 1 - ease((age - 1.35) / 0.7))
        fill.Size = UDim2.fromScale(musicTime / cfg.duration, 1)
        for i, bar in ipairs(bars) do
            local band = i <= 5 and bass or (i <= 10 and energy or treble)
            local motion = 0.55 + math.sin(musicTime * 6 + i * 1.3) * 0.25
            bar.Size = UDim2.fromOffset(2.4, 3 + (band * motion + pulse * 0.35) * 22)
        end
        setAlpha(skipStroke, "Transparency", 0.35 - pulse * 0.22)
        for i, flake in ipairs(view.flakes) do
            flake.Position = UDim2.fromScale((i * 0.618034 + math.sin(age * 0.23 + i) * 0.015) % 1,
                (i * 0.371 + age * (0.018 + i % 4 * 0.005)) % 1)
        end
        for i, flake in ipairs(view.flakes) do flake.Rotation = age * (i % 2 == 0 and 8 or -11) + i * 23 end
        for _, record in ipairs(alphaRecords) do
            local value = 1 - (1 - record.value) * fade
            if not record.last or math.abs(record.last - value) > 0.001 then
                record.object[record.property], record.last = value, value
            end
        end
    end
    function view.audioUnavailable() status.Text = "FELIZ NAVIDAD · AUDIO NO DISPONIBLE" end
    local objects = root:GetDescendants()
    objects[#objects + 1] = root
    local function remember(object, property)
        alphaLookup[object] = alphaLookup[object] or {}
        local record = {object = object, property = property, value = object[property]}
        alphaLookup[object][property] = record
        alphaRecords[#alphaRecords + 1] = record
    end
    for _, object in ipairs(objects) do
        if object:IsA("GuiObject") then remember(object, "BackgroundTransparency") end
        if object:IsA("TextLabel") or object:IsA("TextButton") then
            object.TextStrokeColor3 = Color3.fromRGB(3, 13, 19)
            object.TextStrokeTransparency = 0.24
            remember(object, "TextTransparency"); remember(object, "TextStrokeTransparency")
        elseif object:IsA("ImageLabel") then remember(object, "ImageTransparency")
        elseif object:IsA("UIStroke") then remember(object, "Transparency") end
    end
    view.fit(); view.update(0, 0, 0)
    return view
end

function SunUI.playIntro()
    local screen, view, sound
    local connections, disposed = {}, false
    local started = tick()
    local audioState, fallbackStarted, audioEnded = "loading", nil, false
    local lastPosition, lastProgress = 0, started
    local function connect(signal, fn)
        local connection = signal:Connect(fn)
        connections[#connections + 1] = connection
        return connection
    end
    local function cleanup()
        if disposed then return end
        disposed = true
        if view then view.closed = true end
        for _, connection in ipairs(connections) do connection:Disconnect() end
        if sound then pcall(function() sound:Stop(); sound:Destroy() end); sound = nil end
        if screen then pcall(function() screen:Destroy() end) end
    end
    local function silentFallback()
        if audioState == "unavailable" then return end
        audioState, fallbackStarted = "unavailable", tick() - lastPosition
        if view then view.audioUnavailable() end
        if sound then pcall(function() sound:Stop() end) end
    end
    local ok, err = pcall(function()
        local core
        pcall(function() core = game:GetService("CoreGui") end)
        for _, owner in ipairs(core and {core, pgui} or {pgui}) do
            local old = owner:FindFirstChild("SunburnIntro"); if old then old:Destroy() end
        end
        screen = SunUI.new("ScreenGui", nil, {Name = "SunburnIntro", ResetOnSpawn = false, IgnoreGuiInset = true,
            DisplayOrder = 10000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling})
        screen.ScreenInsets = Enum.ScreenInsets.None
        screen.ClipToDeviceSafeArea = false
        screen.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(screen) end end)
        if core then pcall(function() screen.Parent = core end) end
        if not screen.Parent then screen.Parent = pgui end
        view = SunUI.buildChristmasIntro(screen)
        connect(screen.Destroying, cleanup)
        local viewportConnection
        local function followCamera()
            if viewportConnection then viewportConnection:Disconnect() end
            if Workspace.CurrentCamera then viewportConnection = connect(Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), view.fit) end
            view.fit()
        end
        connect(Workspace:GetPropertyChangedSignal("CurrentCamera"), followCamera)
        followCamera()
        connect(view.root:GetPropertyChangedSignal("AbsoluteSize"), view.fit)
        task.spawn(function()
            local loaded, reason = pcall(function()
                local asset = SunUI.materialize("christmas_intro")
                if disposed or view.closed or audioState ~= "loading" then return end
                if not asset then silentFallback(); return end
                sound = SunUI.new("Sound", SoundService, {Name = "SunburnChristmas56", SoundId = asset,
                    Volume = 0.65, Looped = false, PlaybackSpeed = 1})
                connect(sound.Ended, function() audioEnded = true end)
                local deadline = started + SunUI.christmas.loadTimeout
                while not disposed and not view.closed and audioState == "loading" and sound and sound.Parent and not sound.IsLoaded and tick() < deadline do task.wait(0.04) end
                if disposed or view.closed or audioState ~= "loading" then return end
                if not sound or not sound.Parent or not sound.IsLoaded then silentFallback(); return end
                sound.Volume = 0
                sound:Play()
                sound.TimePosition = SunUI.christmas.sourceStart
                audioState, lastProgress = "playing", tick()
            end)
            if not loaded and not disposed then silentFallback(); warn("[SUNBURN] Audio de intro: " .. tostring(reason)) end
        end)
        local accumulated = 0
        connect(RunService.Heartbeat, function(dt)
            if disposed or not view or view.closed then return end
            if not screen.Parent or _mySession ~= _G.RivalHubSession then cleanup(); return end
            accumulated = accumulated + dt
            if accumulated < 1 / 30 then return end
            accumulated = accumulated % (1 / 30)
            local now, musicTime = tick(), 0
            if audioState == "loading" and now - started > SunUI.christmas.loadTimeout then silentFallback() end
            if audioState == "playing" and sound and sound.Parent then
                musicTime = audioEnded and SunUI.christmas.duration or math.max(0, sound.TimePosition - SunUI.christmas.sourceStart)
                sound.Volume = 0.65 * math.clamp(musicTime / 0.16, 0, 1) * math.clamp((SunUI.christmas.duration - musicTime) / 0.75, 0, 1)
                if musicTime > lastPosition + 0.005 then lastProgress, lastPosition = now, musicTime end
                if not audioEnded and now - lastProgress > 2.5 then silentFallback() end
            end
            if audioState == "unavailable" then musicTime = now - fallbackStarted end
            view.update(now - started, musicTime, sound and sound.Parent and sound.PlaybackLoudness or 0)
            if musicTime >= SunUI.christmas.duration then view.closed = true end
        end)
        while not disposed and not view.closed and screen.Parent and _mySession == _G.RivalHubSession and tick() - started < SunUI.christmas.duration + SunUI.christmas.loadTimeout + 3 do task.wait(0.05) end
    end)
    cleanup()
    if not ok then warn("[SUNBURN] Intro: " .. tostring(err)) end
end
function SunUI.hidePreviousInterface()
    local names = {RivalHub = true, RivalHubMobilePanel = true, RivalHubSpeedIndicator = true,
        RivalHubBootErrors = true, RivalHubESPLine = true, SunburnSongs = true, SunburnPingGui = true}
    local parents, seen = {pgui}, {[pgui] = true}
    local function add(parent)
        if parent and not seen[parent] then seen[parent] = true; parents[#parents + 1] = parent end
    end
    pcall(function() add(game:GetService("CoreGui")) end)
    if type(gethui) == "function" then pcall(function() add(gethui()) end) end
    for _, parent in ipairs(parents) do
        for _, child in ipairs(parent:GetChildren()) do
            if child:IsA("ScreenGui") and names[child.Name] then child:Destroy() end
        end
    end
    for _, sound in ipairs(SoundService:GetChildren()) do
        if sound:IsA("Sound") and (sound.Name == "SunburnSongsSound" or sound.Name == "SunburnChristmas56") then
            pcall(function() sound:Stop(); sound:Destroy() end)
        end
    end
end

-- The interface and floating controls are constructed only after the intro is closed.
if SunUI.introEnabled then
    SunUI.hidePreviousInterface()
    SunUI.playIntro()
end

if _mySession ~= _G.RivalHubSession then return end

local RIVALHUB_LANGUAGE = "en"

SunburnSource.RIVALHUB_TRANSLATIONS = {
    es = { ["RESET ALL SETTINGS"]="RESTABLECER TODO", ["SETTINGS RESET"]="AJUSTES RESTABLECIDOS", ["CONFIRM?"]="¿CONFIRMAR?", ["ERROR"]="ERROR", ["RESET"]="RESTABLECER", ["Keybinds"]="TECLAS", ["Carry Mode"]="MODO CARGAR", ["Lagger Mode"]="MODO LAG", ["Auto Left"]="AUTO IZQUIERDA", ["Auto Right"]="AUTO DERECHA", ["Auto Bat"]="AUTO BATE", ["TP Down"]="TP ABAJO", ["Drop Brainrot"]="SOLTAR BRAINROT", ["Hide GUI"]="OCULTAR MENÚ", ["Normal Speed"]="VELOCIDAD NORMAL", ["Carry Speed"]="VELOCIDAD CARGAR", ["Current Mode"]="MODO ACTUAL", ["ACTIVATE"]="ACTIVAR" },
    pt = { ["RESET ALL SETTINGS"]="REDEFINIR TUDO", ["SETTINGS RESET"]="CONFIGURAÇÕES REDEFINIDAS", ["CONFIRM?"]="CONFIRMAR?", ["ERROR"]="ERRO", ["RESET"]="REDEFINIR", ["Keybinds"]="TECLAS", ["Carry Mode"]="MODO CARREGAR", ["Auto Left"]="AUTO ESQUERDA", ["Auto Right"]="AUTO DIREITA", ["Hide GUI"]="OCULTAR MENU", ["Normal Speed"]="VELOCIDADE NORMAL", ["Carry Speed"]="VELOCIDADE CARREGAR", ["ACTIVATE"]="ATIVAR" },
    fr = { ["RESET ALL SETTINGS"]="RÉINITIALISER", ["SETTINGS RESET"]="PARAMÈTRES RÉINITIALISÉS", ["CONFIRM?"]="CONFIRMER ?", ["ERROR"]="ERREUR", ["RESET"]="RÉINITIALISER", ["Keybinds"]="RACCOURCIS", ["Carry Mode"]="MODE PORTER", ["Auto Left"]="AUTO GAUCHE", ["Auto Right"]="AUTO DROITE", ["Hide GUI"]="MASQUER LE MENU", ["Normal Speed"]="VITESSE NORMALE", ["Carry Speed"]="VITESSE PORTER", ["ACTIVATE"]="ACTIVER" },
    de = { ["RESET ALL SETTINGS"]="ALLES ZURÜCKSETZEN", ["SETTINGS RESET"]="EINSTELLUNGEN ZURÜCKGESETZT", ["CONFIRM?"]="BESTÄTIGEN?", ["ERROR"]="FEHLER", ["RESET"]="ZURÜCKSETZEN", ["Keybinds"]="TASTEN", ["Carry Mode"]="TRAGEMODUS", ["Auto Left"]="AUTO LINKS", ["Auto Right"]="AUTO RECHTS", ["Hide GUI"]="MENÜ AUSBLENDEN", ["Normal Speed"]="NORMALE GESCHWINDIGKEIT", ["Carry Speed"]="TRAGEGESCHWINDIGKEIT", ["ACTIVATE"]="AKTIVIEREN" },
}

local function localizeRivalHubInterface(root)
    local dictionary = SunburnSource.RIVALHUB_TRANSLATIONS[RIVALHUB_LANGUAGE]
    if not dictionary or not root then return end
    for _, object in ipairs(root:GetDescendants()) do
        if object:IsA("TextLabel") or object:IsA("TextButton") then
            local source = object:GetAttribute("RivalHubSourceText") or object.Text
            object:SetAttribute("RivalHubSourceText", source)
            local translated = dictionary[source]
            if translated then object.Text = translated end
        end
    end
end

local function rivalHubTranslate(source)
    local dictionary = SunburnSource.RIVALHUB_TRANSLATIONS[RIVALHUB_LANGUAGE]
    return (dictionary and dictionary[source]) or source
end

local _tick          = tick
local _clamp         = math.clamp
local _floor         = math.floor
local _abs           = math.abs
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

NS = 60
CS = 29
LAGGER_SPEED = 15
LAGGER_CARRY_SPEED = 24.5
MEDUSA_COOLDOWN = 25
BAT_AIMBOT_SPEED = 55
BYPASS_AIMBOT_SPEED = 55
local State = {
    bypassBatEnabled = false,
    bypassBatSpeed = BYPASS_AIMBOT_SPEED,
}
CONFIG_FILE = SunUI.configFile
BAT_V2_HIT_DIST = 4.5
_isDraggingButton = false

backgroundIndex = math.clamp(tonumber(SunUI.modeBackgrounds[SunUI.themeMode]) or 1, 1, #SunUI.backgroundSets[SunUI.themeMode])
backgroundImages = SunUI.backgroundSets[SunUI.themeMode]
-- SunUI is initialized before the intro and shared by all visual surfaces.
useVenixCarryEngine = false

backgroundImageTransparency = 0
backgroundMode = "Background 1"
backgroundSelectorLabel = nil
miniBackgroundImage = nil
floatingButtonScale = 1
_floatingUIScales = {}

TPBatState = TPBatState or {
    enabled = false,
    connection = nil,
    hitCooldown = false,
    antiDieConnections = {},
}
TPBatState.enabled = false

function applyBackgroundMode(mode)
    if mode == "None" then
        backgroundMode = "None"
    else
        local n = tonumber(string.match(tostring(mode), "^Background%s+(%d+)$")) or backgroundIndex
        backgroundIndex = _clamp(_floor(n), 1, #backgroundImages)
        backgroundMode = "Background " .. backgroundIndex
    end
    SunUI.backgroundRevision = SunUI.backgroundRevision + 1
    local revision = SunUI.backgroundRevision
    if main then
        main.BackgroundColor3 = SunUI.palette.base
        main.BackgroundTransparency = 0
        local bg = main:FindFirstChild("BackgroundImage")
        local overlay = main:FindFirstChild("BackgroundIncoming")
        if overlay then overlay:Destroy() end
        if SunUI.backgroundTween then SunUI.backgroundTween:Cancel() end
        if bg then
            local asset = SunUI.asset(backgroundIndex)
            local opacity = backgroundMode == "None" and 1 or backgroundImageTransparency
            if backgroundMode == "None" or not SunUI.effects or bg.Image == asset then
                bg.Image = asset
                bg.ImageTransparency = opacity
            else
                local incoming = bg:Clone()
                incoming.Name = "BackgroundIncoming"
                incoming.Image = asset
                incoming.ImageTransparency = 1
                incoming.ZIndex = 1
                incoming.Parent = main
                SunUI.backgroundTween = TS:Create(incoming, TweenInfo.new(0.28, Enum.EasingStyle.Quad), {ImageTransparency = opacity})
                SunUI.backgroundTween.Completed:Connect(function()
                    if revision == SunUI.backgroundRevision and bg.Parent then
                        bg.Image = asset
                        bg.ImageTransparency = opacity
                    end
                    if incoming.Parent then incoming:Destroy() end
                end)
                SunUI.backgroundTween:Play()
            end
        end
    end
    if SunUI.art and SunUI.art.Parent then
        SunUI.art.Image = SunUI.asset(backgroundIndex)
        SunUI.art.Visible = backgroundMode ~= "None"
    end
    if miniBackgroundImage then miniBackgroundImage.Visible = false end
    SunUI.refreshBackdrop()
    for _, scene in ipairs(SunUI.scenes or {}) do SunUI.tintScene(scene, getThemeColor and getThemeColor() or SunUI.palette.gold) end
    SunUI.tintScene(SunUI.hudScene, getThemeColor and getThemeColor() or SunUI.palette.gold)
    if SunUI.galleryRefresh then SunUI.galleryRefresh() end
    if backgroundSelectorLabel then backgroundSelectorLabel.Text = SunUI.backgroundLabel() end
    if _G.__MVPPingLaggerRefreshBackground then pcall(_G.__MVPPingLaggerRefreshBackground) end
    for i, card in ipairs(SunUI.cards) do
        if card.Parent then
            local stroke = card:FindFirstChildOfClass("UIStroke")
            if stroke then stroke.Transparency = backgroundMode ~= "None" and i == backgroundIndex and 0 or 0.72 end
            local badge = card:FindFirstChild("Selected")
            if badge then badge.Visible = backgroundMode ~= "None" and i == backgroundIndex end
        end
    end
end

local COLOR_THEMES = {
    Crimson = Color3.fromRGB(245, 76, 101), Holly = Color3.fromRGB(229, 69, 86),
    Snow = Color3.fromRGB(219, 237, 249), Gold = Color3.fromRGB(241, 186, 107),
}
RIVAL_TITLE_THEMES = {
    Crimson = {top = Color3.fromRGB(255, 245, 249), bottom = COLOR_THEMES.Crimson},
    Holly = {top = Color3.fromRGB(255, 250, 231), bottom = COLOR_THEMES.Holly},
    Snow = {top = Color3.fromRGB(255, 255, 255), bottom = COLOR_THEMES.Snow},
    Gold = {top = Color3.fromRGB(255, 250, 231), bottom = COLOR_THEMES.Gold},
}
currentRivalTitleTheme = SunUI.themeMode == "Navidad" and "Holly" or "Crimson"


scriptLogoRef = nil
rivalTitleSelectorLabel = nil

function applyRivalTitleTheme(themeName)
    local t = RIVAL_TITLE_THEMES[themeName]
    if not t then return end
    currentRivalTitleTheme = themeName
    if scriptLogoRef then
        local grad = scriptLogoRef:FindFirstChildOfClass("UIGradient")
        if grad then
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, t.top),
                ColorSequenceKeypoint.new(1, t.bottom),
            })
        end
    end
    if rivalTitleSelectorLabel then
        rivalTitleSelectorLabel.Text = themeName
    end
    if saveAllSettings then pcall(saveAllSettings) end
end

currentColorTheme = SunUI.themeMode == "Navidad" and "Holly" or "Crimson"
selectedColor = COLOR_THEMES[currentColorTheme]

function getThemeColor() return selectedColor end

function rivalHubGradient(c)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, c:Lerp(Color3.new(1,1,1), 0.55)),
        ColorSequenceKeypoint.new(0.45, c),
        ColorSequenceKeypoint.new(1.00, c:Lerp(Color3.new(0,0,0), 0.35)),
    })
end

function rivalHubGradientSoft(c)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, c:Lerp(Color3.new(1,1,1), 0.75)),
        ColorSequenceKeypoint.new(0.50, c:Lerp(Color3.new(1,1,1), 0.25)),
        ColorSequenceKeypoint.new(1.00, c:Lerp(Color3.new(0,0,0), 0.15)),
    })
end

function rivalHubGradientDark(c)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, c:Lerp(Color3.fromRGB(0,0,0), 0.35)),
        ColorSequenceKeypoint.new(0.55, c:Lerp(Color3.fromRGB(0,0,0), 0.65)),
        ColorSequenceKeypoint.new(1.00, c:Lerp(Color3.fromRGB(0,0,0), 0.80)),
    })
end

function applyRivalHubGradientToLabel(label, c)
    if not label then return end
    local grad = label:FindFirstChildOfClass("UIGradient")
    if not grad then
        grad = Instance.new("UIGradient", label)
    end
    grad.Rotation = 0
    grad.Color = rivalHubGradient(c)
end

local _lastThemeUpdate = 0
local _lastThemeColor = nil

function applyColorTheme(themeName)
    local color = COLOR_THEMES[themeName]
    if not color then return end
    currentColorTheme = themeName
    selectedColor = color
    updateAllUIThemeColors(color)
    saveAllSettings()
end

_uicStroke = nil
_uicAvatarStroke = nil
_uicHandle = nil
_uicLine = nil

function updateAllUIThemeColors(color)
    local now = _tick()
    if color == _lastThemeColor and now - _lastThemeUpdate < 0.1 then return end
    _lastThemeUpdate = now
    _lastThemeColor = color

    if progressFill then
        progressFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        local grad = progressFill:FindFirstChildOfClass("UIGradient")
        if grad then
            grad.Color = ColorSequence.new(SunUI.palette.coral, color:Lerp(Color3.fromRGB(255, 238, 184), 0.3))
            grad.Rotation = 0
        end
    end
    if pbFrame then
        local border = pbFrame:FindFirstChild("OuterStroke")
        if border then border.Color = color end
        local fpsNeon = pbFrame:FindFirstChild("FPSNeon", true)
        if fpsNeon then fpsNeon.TextColor3 = color end
        local pingNeon = pbFrame:FindFirstChild("PingNeon", true)
        if pingNeon then pingNeon.TextColor3 = color end
        local divider = pbFrame:FindFirstChild("Divider", true)
        if divider and divider:IsA("Frame") then divider.BackgroundColor3 = color end

        pbFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    end

    if SunUI.speedStroke and SunUI.speedStroke.Parent then SunUI.speedStroke.Color = color end
    if SunUI.discordLabel and SunUI.discordLabel.Parent then SunUI.discordLabel.TextColor3 = color end

    if _uicStroke then _uicStroke.Color = color end
    if _uicAvatarStroke then _uicAvatarStroke.Color = color end
    if _uicHandle then _uicHandle.TextColor3 = Color3.fromRGB(255, 140, 0) end
    if _uicLine then _uicLine.BackgroundColor3 = color end

    local function searchAndUpdateText(parent)
        for _, child in ipairs(parent:GetDescendants()) do
            if child:IsA("TextLabel") then
                if child.Name == "DiscordText" then
                    child.TextColor3 = color
                    local grad = child:FindFirstChildOfClass("UIGradient")
                    if grad then
                        grad.Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0.00, color),
                            ColorSequenceKeypoint.new(0.30, Color3.fromRGB(200,200,200)),
                            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255,255,255)),
                            ColorSequenceKeypoint.new(0.70, Color3.fromRGB(200,200,200)),
                            ColorSequenceKeypoint.new(1.00, color),
                        })
                    end
                elseif child.Name == "SpeedLabel" then
                    local blue = color
                    child.TextColor3 = blue
                    local grad = child:FindFirstChildOfClass("UIGradient")
                    if grad then
                        grad.Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0.00, blue),
                            ColorSequenceKeypoint.new(0.30, blue:Lerp(Color3.new(0.15,0.15,0.15), 0.25)),
                            ColorSequenceKeypoint.new(0.50, blue:Lerp(Color3.new(1,1,1), 0.55)),
                            ColorSequenceKeypoint.new(0.70, blue:Lerp(Color3.new(0.15,0.15,0.15), 0.25)),
                            ColorSequenceKeypoint.new(1.00, blue),
                        })
                    end
                end
            end
            if child:IsA("UIStroke") then
                if child.Color == Color3.fromRGB(180, 180, 190) then child.Color = color end
            end
        end
    end
    if gui then
        searchAndUpdateText(gui)
        for _, row in ipairs(gui:GetDescendants()) do
            if row:IsA("Frame") and row.Name == "Control" and row:GetAttribute("SunburnActive") == true then
                local track = row:FindFirstChild("Track")
                if track then
                    local knob = track:FindFirstChild("Knob")
                    if knob then knob.BackgroundColor3 = Color3.fromRGB(255, 246, 222) end
                    track.BackgroundColor3 = color:Lerp(Color3.fromRGB(43, 29, 38), 0.27)
                    local edge = track:FindFirstChildOfClass("UIStroke")
                    if edge then edge.Color = color end
                end
            end
        end
        for _, card in ipairs(SunUI.cards) do
            if card.Parent then
                local edge = card:FindFirstChildOfClass("UIStroke")
                if edge then edge.Color = color end
                local badge = card:FindFirstChild("Selected")
                if badge then badge.BackgroundColor3 = color end
            end
        end
    end
    if SunUI.refreshAccents then SunUI.refreshAccents(color) end
    if SunUI.layout then SunUI.layout() end

    if _G.__RivalHubRefreshESPTheme then pcall(_G.__RivalHubRefreshESPTheme, color) end
    if main then
        local titleFrame = main:FindFirstChild("Frame")
        if titleFrame then
            for _, child in ipairs(titleFrame:GetDescendants()) do
                if child:IsA("UIStroke") and child.Color == Color3.fromRGB(180, 180, 190) then
                    child.Color = color
                end
            end
        end
    end
    if colorSelectorLabel then
        colorSelectorLabel.Text = currentColorTheme
        colorSelectorLabel.TextColor3 = color
    end

    if _G._rivalHubStealSlide then
        _G._rivalHubStealSlide.BackgroundColor3 = color
        local sg = _G._rivalHubStealSlide:FindFirstChildOfClass("UIGradient")
        if sg then sg.Color = rivalHubGradient(color) end
        local ss = _G._rivalHubStealSlide:FindFirstChildOfClass("UIStroke")
        if ss then ss.Color = color end
    end

    if miniBtn then
        
        local stroke = miniBtn:FindFirstChildOfClass("UIStroke")
        if stroke then stroke.Color = color end
    end

    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") and btn:FindFirstChild("BtnGrad") then
                paintFloatingBtn(btn, btn:GetAttribute("MobActive") == true)
            end
        end
    end
end

function SunUI.refreshModeButtons()
    for _, button in ipairs(SunUI.modeButtons or {}) do
        local active = button:GetAttribute("VisualMode") == SunUI.themeMode
        button.BackgroundColor3 = active and SunUI.palette.gold or SunUI.palette.base
        button.BackgroundTransparency = active and 0.04 or 0.25
        button.TextColor3 = active and Color3.fromRGB(255, 250, 240) or SunUI.palette.muted
        local edge = button:FindFirstChildOfClass("UIStroke")
        if edge then edge.Color = active and SunUI.palette.gold or SunUI.palette.edge; edge.Transparency = active and 0.15 or 0.6 end
    end
end
function SunUI.setMode(mode, persist)
    mode = mode == "Normal" and "Normal" or "Navidad"
    if backgroundIndex then SunUI.modeBackgrounds[SunUI.themeMode] = backgroundIndex end
    SunUI.trackSurface(gui)
    SunUI.trackSurface(MobilePanel)
    SunUI.themeMode = mode
    SunUI.palette = mode == "Navidad" and SunUI.winterPalette or SunUI.normalPalette
    backgroundImages = SunUI.backgroundSets[mode]
    backgroundIndex = math.clamp(tonumber(SunUI.modeBackgrounds[mode]) or 1, 1, #backgroundImages)
    if backgroundMode ~= "None" then backgroundMode = "Background " .. backgroundIndex end
    SunUI.applySurface(gui)
    SunUI.applySurface(MobilePanel)
    currentColorTheme = mode == "Navidad" and "Holly" or "Crimson"
    selectedColor = COLOR_THEMES[currentColorTheme]
    currentRivalTitleTheme = currentColorTheme
    if main and main.Parent then
        main.BackgroundColor3 = SunUI.palette.base
        local veil = main:FindFirstChild("BackgroundVeil")
        if veil then veil.BackgroundColor3 = SunUI.palette.base end
        if SunUI.shapeRefs then
            SunUI.shapeRefs.headingPanel.BackgroundColor3 = SunUI.palette.base
            SunUI.shapeRefs.brandCaption.Text = mode == "Navidad" and "CHRISTMAS EDITION  /  CRY" or "NORMAL EDITION  /  CRY"
            SunUI.shapeRefs.brandCaption.TextColor3 = SunUI.palette.muted
        end
        if SunUI.shapeLabel then SunUI.shapeLabel.Text = mode == "Navidad" and "FELIZ NAVIDAD" or "SUNBURN" end
        for _, row in ipairs(main:GetDescendants()) do
            if row:IsA("Frame") and row.Name == "Control" then
                local grad = row:FindFirstChild("RowSurface")
                if grad then grad.Color = ColorSequence.new(SunUI.palette.panel, SunUI.palette.base) end
                local label = row:FindFirstChild("ControlLabel")
                if label then label.TextColor3 = SunUI.palette.ink end
            elseif row:IsA("TextBox") then
                row.BackgroundColor3, row.TextColor3 = SunUI.palette.base, SunUI.palette.ink
            elseif row:IsA("ScrollingFrame") then row.ScrollBarImageColor3 = selectedColor end
        end
    end
    if SunUI.titleGradient then SunUI.titleGradient.Color = ColorSequence.new(SunUI.palette.ink, SunUI.palette.coral) end
    if type(applyBackgroundMode) == "function" then applyBackgroundMode(backgroundMode) end
    if type(updateAllUIThemeColors) == "function" then _lastThemeColor = nil; updateAllUIThemeColors(selectedColor) end
    if SunUI.galleryRefresh then SunUI.galleryRefresh() end
    SunUI.refreshModeButtons()
    if _G.M4RefreshMusicTheme then pcall(_G.M4RefreshMusicTheme) end
    if _G.__SunburnSeasonalPing then pcall(_G.__SunburnSeasonalPing) end
    if SunUI.modeSelectorLabel then SunUI.modeSelectorLabel.Text = mode end
    if persist ~= false and saveAllSettings then pcall(saveAllSettings, true) end
end
function SunUI.modeSwitch(parent, position, size, z)
    local root = SunUI.new("Frame", parent, {Name = "VisualModeSwitch", Position = position, Size = size,
        BackgroundColor3 = SunUI.palette.base, BackgroundTransparency = 0.1, ZIndex = z})
    SunUI.round(root, 11)
    for i, mode in ipairs({"Normal", "Navidad"}) do
        local button = SunUI.new("TextButton", root, {Name = mode .. "Mode", Position = UDim2.new((i - 1) * 0.5, 3, 0, 3),
            Size = UDim2.new(0.5, -6, 1, -6), Text = mode == "Navidad" and "NAVIDAD" or "NORMAL",
            Font = Enum.Font.GothamBold, TextSize = 10, BorderSizePixel = 0, AutoButtonColor = false, ZIndex = z + 1})
        SunUI.round(button, 8); SunUI.stroke(button, SunUI.palette.edge, 0.6, 1)
        button:SetAttribute("VisualMode", mode); table.insert(SunUI.modeButtons, button)
        button.Activated:Connect(function() SunUI.setMode(mode, true) end)
    end
    SunUI.refreshModeButtons()
    return root
end
function SunUI.bindSearch(box, content)
    local results = SunUI.new("ScrollingFrame", content, {Name = "SearchResults", Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
        ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 4, ScrollBarImageColor3 = getThemeColor(),
        Visible = false, ZIndex = 12})
    SunUI.new("UIListLayout", results, {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder})
    SunUI.new("UIPadding", results, {PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 18)})
    local empty = SunUI.text(results, "Sin resultados. Prueba otra palabra.", UDim2.new(), UDim2.new(1, -12, 0, 56), 12, SunUI.palette.muted, 13)
    empty.Name, empty.LayoutOrder, empty.TextWrapped = "EmptySearch", 9999, true
    local index = {}
    for name, page in pairs(SunUI.pages) do
        for _, row in ipairs(page:GetChildren()) do
            if row:IsA("Frame") and row.Name == "Control" then
                local parts = {name}
                for _, label in ipairs(row:GetDescendants()) do
                    if label:IsA("TextLabel") or label:IsA("TextButton") then table.insert(parts, label.Text) end
                end
                index[#index + 1] = {row = row, page = page, order = row.LayoutOrder, text = string.lower(table.concat(parts, " "))}
            end
        end
    end
    table.sort(index, function(a, b) if a.page.Name == b.page.Name then return a.order < b.order end return a.page.Name < b.page.Name end)
    SunUI.searchResults, SunUI.searchBox = results, box
    local function filter()
        local query = string.lower(box.Text):match("^%s*(.-)%s*$")
        local searching, count = query ~= "", 0
        for _, item in ipairs(index) do
            local matches = searching and string.find(item.text, query, 1, true) ~= nil
            if matches then
                count = count + 1; item.row.Parent = results; item.row.LayoutOrder = count; item.row.Visible = true
            else item.row.Parent = item.page; item.row.LayoutOrder = item.order; item.row.Visible = true end
        end
        for name, page in pairs(SunUI.pages) do page.Visible = not searching and name == (SunUI.currentPage or "Speed") end
        results.Visible, empty.Visible = searching, searching and count == 0
        if SunUI.shapeRefs then SunUI.shapeRefs.heading.Text = searching and ("Resultados: " .. count) or (SunUI.pageTitles[SunUI.currentPage] or "Movement") end
        SunUI.searching = searching
    end
    box:GetPropertyChangedSignal("Text"):Connect(filter)
    SunUI.refreshSearch = filter
end

local HOMERO_CFG = {
    body = { 10725826963, 86500008, 86500054, 86500036, 86500064, 86500078 },
    aplicarCuerpo = true,
    items = {
        { id = 103227700418, offset = _CFnew(0,0,0) },
        { id = 84952305140948,   offset = _CFnew(0,0,0) },
        { id = 122465238537030,  offset = _CFnew(0,0,0) },
    },
    shirt = nil,
    pants = "rbxassetid://78591690208112",
    skinColor = Color3.fromRGB(234,184,146),
    headColor = Color3.fromRGB(0,0,0),
}

SunburnSource.TAG = "LocalOutfit_"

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
                    c.Name = SunburnSource.TAG .. "body_" .. mp.Name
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
                    if orig:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
                        orig:SetAttribute("RivalHubOutfitOriginalTransparency", orig.Transparency)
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

    H.Name = SunburnSource.TAG .. "item_" .. tostring(entry.id)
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
        if d.Name:sub(1, #SunburnSource.TAG) == SunburnSource.TAG then pcall(function() d:Destroy() end) end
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
        if child.Name:sub(1, #SunburnSource.TAG) == SunburnSource.TAG
        or child.Name == "AuFfitAccessory"
        or child.Name == "BubbleSkinChanger_Hair"
        or child.Name == "Korblox_RightLeg" then
            pcall(function() child:Destroy() end)
        elseif child:IsA("CharacterMesh") and child.BodyPart == Enum.BodyPart.Head then
            pcall(function() child:Destroy() end)
        end
    end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            local originalTransparency = part:GetAttribute("RivalHubOutfitOriginalTransparency")
            if originalTransparency ~= nil then
                part.Transparency = originalTransparency
                part:SetAttribute("RivalHubOutfitOriginalTransparency", nil)
            end
            local originalLocalTransparency = part:GetAttribute("RivalHubOutfitOriginalLocalTransparency")
            if originalLocalTransparency ~= nil then
                part.LocalTransparencyModifier = originalLocalTransparency
                part:SetAttribute("RivalHubOutfitOriginalLocalTransparency", nil)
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
    if head and head:IsA("MeshPart") and head:GetAttribute("RivalHubOutfitModifiedMeshPart") then
        pcall(function()
            head.MeshId = head:GetAttribute("RivalHubOutfitOriginalMeshId") or ""
            head.TextureID = head:GetAttribute("RivalHubOutfitOriginalTextureId") or ""
        end)
        head:SetAttribute("RivalHubOutfitModifiedMeshPart", nil)
        head:SetAttribute("RivalHubOutfitOriginalMeshId", nil)
        head:SetAttribute("RivalHubOutfitOriginalTextureId", nil)
    elseif head then
        local specialMesh = head:FindFirstChildWhichIsA("SpecialMesh")
        if specialMesh and specialMesh:GetAttribute("RivalHubOutfitCreatedMesh") then
            specialMesh:Destroy()
        elseif specialMesh and specialMesh:GetAttribute("RivalHubOutfitModifiedMesh") then
            specialMesh.MeshId = specialMesh:GetAttribute("RivalHubOutfitOriginalMeshId") or ""
            specialMesh.TextureId = specialMesh:GetAttribute("RivalHubOutfitOriginalTextureId") or ""
            specialMesh:SetAttribute("RivalHubOutfitModifiedMesh", nil)
            specialMesh:SetAttribute("RivalHubOutfitOriginalMeshId", nil)
            specialMesh:SetAttribute("RivalHubOutfitOriginalTextureId", nil)
        end
    end
end

local function applyNoOutfit(char)
    if not char then char = LP.Character end
    if not char then return end
    for _, d in ipairs(char:GetChildren()) do
        if d.Name:sub(1, #SunburnSource.TAG) == SunburnSource.TAG then pcall(function() d:Destroy() end) end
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
    for _, item in ipairs(char:GetChildren()) do
        if item:IsA("Accessory") then
            for _, part in ipairs(item:GetDescendants()) do
                if part:IsA("BasePart") then
                    local original = part:GetAttribute("RivalHubOriginalTransparency")
                    if original ~= nil then part.Transparency = original; part:SetAttribute("RivalHubOriginalTransparency", nil) end
                    local originalLocal = part:GetAttribute("RivalHubOriginalLocalTransparency")
                    if originalLocal ~= nil then part.LocalTransparencyModifier = originalLocal; part:SetAttribute("RivalHubOriginalLocalTransparency", nil) end
                end
            end
        elseif item:IsA("Shirt") then
            local original = item:GetAttribute("RivalHubOriginalTemplate")
            if original ~= nil then item.ShirtTemplate = original; item:SetAttribute("RivalHubOriginalTemplate", nil) end
        elseif item:IsA("Pants") then
            local original = item:GetAttribute("RivalHubOriginalTemplate")
            if original ~= nil then item.PantsTemplate = original; item:SetAttribute("RivalHubOriginalTemplate", nil) end
        elseif item:IsA("ShirtGraphic") then
            local original = item:GetAttribute("RivalHubOriginalGraphic")
            if original ~= nil then item.Graphic = original; item:SetAttribute("RivalHubOriginalGraphic", nil) end
        end
    end
end

local OUTFITS = {
    { label = "OFF", customApply = applyNoOutfit },
    { accessory = 10159600649, offset = _V3new(0, 1, -0.2), shirt = "http://www.roblox.com/asset/?id=9683332638", pants = "http://www.roblox.com/asset/?id=93182020184041", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "Outfit 1", headlessKorblox = true },
    { accessory = 1744060292, offset = _V3new(0, 1.3, -0.2), shirt = "http://www.roblox.com/asset/?id=9683332638", pants = "http://www.roblox.com/asset/?id=93182020184041", headMesh = "http://www.roblox.com/asset/?id=134079402", headTexture = "http://www.roblox.com/asset/?id=133940918 ", korblox = "none", label = "Outfit 2", headlessKorblox = true },
    { bubbleShirt = 18552805597, bubblePants = 5414143509, bubbleHair = 84008082880128, label = "Outfit 5", headlessKorblox = false },
}
local currentOutfitIndex = 1
local outfitSelectorLabel = nil

VX7A = {
    index = 0, mod = nil, loading = false, busy = false, pending = nil, label = nil,
    labels = {"OFF", "ALIEN", "OUTFIT", "OUTFIT 2", "OUTFIT 3", "OUTFIT 4", "OUTFIT 5", "OUTFIT 6", "SUNBURN", "NEW SKIN"},
}
VX7A.src = [==[
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local InsertService = game:GetService("InsertService")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")
local huiOk, huiResult = pcall(function() return gethui and gethui() end)
local CoreGui = huiOk and huiResult or game:GetService("CoreGui")
local LP = Players.LocalPlayer
local OUTFITS = {
{
id = 10997283529,
label = "ALIEN",
hideOriginal = false,
hideOriginalHead = true,
clearOriginalWearables = true,
bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322},
items = {10997283529, 125085889448130},
},
{
label = "OUTFIT",
hideOriginal = false,
clearOriginalWearables = true,
bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322},
items = {125157548394108, 123231522991173, 74827642361405},
},
{
label = "OUTFIT 2",
hideOriginal = false,
clearOriginalWearables = true,
bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322},
scales = {HeightScale = 1, WidthScale = 0.85, DepthScale = 0.88, HeadScale = 0.95, BodyTypeScale = 1, ProportionScale = 0.85},
face = 86109936998865,
faceMode = "decal",
items = {136644276218918, 132022106987543, 131740907052260},
},
{
label = "OUTFIT 3",
hideOriginal = false,
headless = true,
clearOriginalWearables = true,
bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322},
scales = {HeightScale = 1, WidthScale = 0.82, DepthScale = 0.85, HeadScale = 0.95, BodyTypeScale = 1, ProportionScale = 0.9},
layeredPuffiness = 0,
items = {119331031817124, 84952305140948},
},
{
label = "OUTFIT 4",
hideOriginal = false,
headless = true,
clearOriginalWearables = true,
bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322},
scales = {HeightScale = 1, WidthScale = 0.82, DepthScale = 0.85, HeadScale = 0.95, BodyTypeScale = 1, ProportionScale = 0.9},
layeredPuffiness = 0,
items = {18902416696, 17739456422, 116750288839357, 12842417046, 122223069519702},
},
{
label = "OUTFIT 5",
hideOriginal = false,
clearOriginalWearables = true,
items = {13935333090, 16110951997, 10632503818},
},
{
label = "OUTFIT 6",
hideOriginal = false,
headless = true,
clearOriginalWearables = true,
items = {74891470, 4390891467, 91274263831244, 128424248603010, 91151766440767, 17044638424},
},
{
label = "SUNBURN",
hideOriginal = false,
headless = true,
hideRightLeg = true,
localOnly = true,
clearOriginalWearables = true,
items = {76479271580913, 1402432199, 140627490971265, 128912609563885, 17449551560, 5796531729, 139607718},
},
{
label = "NEW SKIN",
localOnly = true,
preserveRig = true,
hideOriginal = false,
hideLeftLeg = true,
hideRightLeg = true,
clearOriginalWearables = true,
items = {70414871864071,14863917259,133498027006138,82277826177074},
accessorySlots = {[70414871864071]=Enum.AccessoryType.Waist,[14863917259]=Enum.AccessoryType.Neck,
[133498027006138]=Enum.AccessoryType.Shoulder,[82277826177074]=Enum.AccessoryType.Sweater},
},
}
local BODY_PART_NAMES = {
Head = true, UpperTorso = true, LowerTorso = true, Torso = true,
LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
RightUpperArm = true, RightLowerArm = true, RightHand = true,
LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
["Left Arm"] = true, ["Right Arm"] = true,
["Left Leg"] = true, ["Right Leg"] = true,
}
local PART_NAME_ALIASES = {
["Korblox-Deathspeaker-Right-Leg"] = "RightUpperLeg",
}
local state = {
enabled = false,
selected = 1,
visuals = {},
hidden = {},
wearableConn = nil,
headlessConn = nil,
headlessLoop = nil,
statsLoop = nil,
savedWalkSpeed = nil,
savedJumpPower = nil,
originalDescription = nil,
descriptionCharacter = nil,
connections = {},
}
local function currentCharacter()
local character = LP.Character or LP.CharacterAdded:Wait()
local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 8)
local root = character:FindFirstChild("HumanoidRootPart") or character:WaitForChild("HumanoidRootPart", 8)
return character, humanoid, root
end
local function restoreOriginalBody()
for object, saved in pairs(state.hidden) do
if object and object.Parent then
pcall(function()
if type(saved) == "table" and saved.basePart then
object.LocalTransparencyModifier = saved.localTransparency
object.Transparency = saved.transparency
elseif type(saved) == "table" and saved.properties then
for property, value in pairs(saved.properties) do object[property] = value end
elseif type(saved) == "table" and saved.property then
object[saved.property] = saved.value
elseif object:IsA("BasePart") then
object.LocalTransparencyModifier = saved
elseif object:IsA("Decal") or object:IsA("Texture") then
object.Transparency = saved
end
end)
end
end
state.hidden = {}
end
local stopHeadless
local enforceHeadless
local enforceStats
local function clearVisuals()
stopHeadless()
if state.wearableConn then
state.wearableConn:Disconnect()
state.wearableConn = nil
end
for _, object in ipairs(state.visuals) do
if object and object.Parent then pcall(function() object:Destroy() end) end
end
state.visuals = {}
restoreOriginalBody()
end
local function belongsToLocalVisual(object)
for _, visual in ipairs(state.visuals) do
if object == visual or object:IsDescendantOf(visual) then return true end
end
return false
end
local function hideOriginalBody(character)
restoreOriginalBody()
for _, object in ipairs(character:GetDescendants()) do
if not belongsToLocalVisual(object) then
if object:IsA("BasePart") then
state.hidden[object] = object.LocalTransparencyModifier
object.LocalTransparencyModifier = 1
elseif object:IsA("Decal") or object:IsA("Texture") then
state.hidden[object] = object.Transparency
object.Transparency = 1
end
end
end
end
local function hideOriginalHead(character)
local head = character:FindFirstChild("Head")
if not head or not head:IsA("BasePart") then return end
if state.hidden[head] == nil then
state.hidden[head] = {
basePart = true,
localTransparency = head.LocalTransparencyModifier,
transparency = head.Transparency,
}
elseif type(state.hidden[head]) ~= "table" then
state.hidden[head] = {
basePart = true,
localTransparency = state.hidden[head],
transparency = head.Transparency,
}
end
head.LocalTransparencyModifier = 1
head.Transparency = 1
for _, object in ipairs(head:GetDescendants()) do
if (object:IsA("Decal") or object:IsA("Texture")) and state.hidden[object] == nil then
state.hidden[object] = object.Transparency
object.Transparency = 1
end
end
end
local function hideLegSide(character, side)
local names = {side .. "UpperLeg", side .. "LowerLeg", side .. "Foot", side .. " Leg", side .. "Toe"}
for _, name in ipairs(names) do
local part = character:FindFirstChild(name)
if part and part:IsA("BasePart") then
if state.hidden[part] == nil then
state.hidden[part] = {
basePart = true,
localTransparency = part.LocalTransparencyModifier,
transparency = part.Transparency,
}
elseif type(state.hidden[part]) ~= "table" then
state.hidden[part] = {
basePart = true,
localTransparency = state.hidden[part],
transparency = part.Transparency,
}
end
part.LocalTransparencyModifier = 1
part.Transparency = 1
end
end
end
local function hideLeftLeg(character)
hideLegSide(character, "Left")
end
local function hideRightLeg(character)
hideLegSide(character, "Right")
end
stopHeadless = function()
if state.headlessConn then
pcall(state.headlessConn.Disconnect, state.headlessConn)
state.headlessConn = nil
end
if state.headlessLoop then
pcall(task.cancel, state.headlessLoop)
state.headlessLoop = nil
end
if state.statsLoop then
pcall(task.cancel, state.statsLoop)
state.statsLoop = nil
end
end
enforceHeadless = function(character, option)
stopHeadless()
if not option or not character or not (option.headless or option.hideLeftLeg or option.hideRightLeg) then return end
if option.headless then hideOriginalHead(character) end
if option.hideLeftLeg then hideLeftLeg(character) end
if option.hideRightLeg then hideRightLeg(character) end
state.headlessConn = character.ChildAdded:Connect(function(child)
if child:IsA("BasePart") and (option.hideLeftLeg or option.hideRightLeg) then
task.defer(function()
if state.enabled and LP.Character==character then
local active=OUTFITS[state.selected]
if active.hideLeftLeg then hideLeftLeg(character) end
if active.hideRightLeg then hideRightLeg(character) end end end) end
if child.Name == "Head" and child:IsA("BasePart") and OUTFITS[state.selected].headless then
task.defer(function()
if state.enabled and LP.Character == character and OUTFITS[state.selected].headless then
pcall(hideOriginalHead, character)
end
end)
end
end)
state.headlessLoop = task.spawn(function()
while state.enabled and LP.Character == character do
local opt = OUTFITS[state.selected]
if opt and opt.headless then
local head = character:FindFirstChild("Head")
if head and head:IsA("BasePart") and head.LocalTransparencyModifier < 1 then
pcall(hideOriginalHead, character)
end
end
if opt and opt.hideLeftLeg then
pcall(hideLeftLeg, character)
end
if opt and opt.hideRightLeg then
pcall(hideRightLeg, character)
end
task.wait(0.6)
end
end)
end
enforceStats = function(character)
if state.statsLoop then
pcall(task.cancel, state.statsLoop)
state.statsLoop = nil
end
state.statsLoop = task.spawn(function()
while state.enabled and LP.Character == character do
local humanoid = character:FindFirstChildOfClass("Humanoid")
if humanoid then
if state.savedWalkSpeed ~= nil and humanoid.WalkSpeed ~= state.savedWalkSpeed then
humanoid.WalkSpeed = state.savedWalkSpeed
end
if state.savedJumpPower ~= nil and humanoid.JumpPower ~= state.savedJumpPower then
humanoid.JumpPower = state.savedJumpPower
end
end
task.wait(0.4)
end
end)
end
local function hideOriginalWearables(character, watchForNew)
for _, child in ipairs(character:GetChildren()) do
if child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
if not child:GetAttribute("VX7LocalOnly") and state.hidden[child] == nil then
local property = child:IsA("Shirt") and "ShirtTemplate"
or child:IsA("Pants") and "PantsTemplate"
or "Graphic"
state.hidden[child] = {property = property, value = child[property]}
child[property] = ""
end
end
end
for _, child in ipairs(character:GetDescendants()) do
if (child:IsA("Accessory") or child:IsA("Accoutrement")) and not child:GetAttribute("VX7LocalOnly") then
local objects = child:GetDescendants()
if child:IsA("BasePart") then table.insert(objects, child) end
for _, object in ipairs(objects) do
if object:IsA("BasePart") then
local saved = state.hidden[object]
if saved == nil then
state.hidden[object] = {
basePart = true,
localTransparency = object.LocalTransparencyModifier,
transparency = object.Transparency,
}
elseif type(saved) ~= "table" then
state.hidden[object] = {
basePart = true,
localTransparency = saved,
transparency = object.Transparency,
}
end
object.LocalTransparencyModifier = 1
object.Transparency = 1
elseif (object:IsA("Decal") or object:IsA("Texture")) and state.hidden[object] == nil then
state.hidden[object] = object.Transparency
object.Transparency = 1
elseif (object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam")) and state.hidden[object] == nil then
state.hidden[object] = {property = "Enabled", value = object.Enabled}
object.Enabled = false
end
end
end
end
if watchForNew and not state.wearableConn then
state.wearableConn = character.DescendantAdded:Connect(function(object)
if not state.enabled or not OUTFITS[state.selected].clearOriginalWearables then return end
if object:IsA("Accessory") or object:IsA("Accoutrement")
or object:FindFirstAncestorWhichIsA("Accessory")
or object:FindFirstAncestorWhichIsA("Accoutrement") then
task.defer(function()
if state.enabled and character.Parent then hideOriginalWearables(character, false) end
end)
end
end)
end
end
local function loadAssetObjects(assetId)
local insertOk, inserted = pcall(function() return InsertService:LoadAsset(assetId) end)
if insertOk and inserted then return {inserted}, "InsertService" end
local objectOk, objects = pcall(function() return game:GetObjects("rbxassetid://" .. assetId) end)
if objectOk and objects and #objects > 0 then return objects, "GetObjects" end
return nil, tostring(inserted or objects or "unknown loading error")
end
local faceTextureCache = {}
local function resolveFaceTexture(faceId)
if faceTextureCache[faceId] then return faceTextureCache[faceId] end
local objects = loadAssetObjects(faceId)
if objects then
local texture
for _, root in ipairs(objects) do
local candidates = {root}
for _, object in ipairs(root:GetDescendants()) do table.insert(candidates, object) end
for _, object in ipairs(candidates) do
if object:IsA("Decal") or object:IsA("Texture") then
texture = object.Texture
if texture and texture ~= "" then break end
end
end
pcall(function() root:Destroy() end)
if texture and texture ~= "" then break end
end
if texture and texture ~= "" then
faceTextureCache[faceId] = texture
return texture
end
end
return "rbxassetid://" .. tostring(faceId)
end
local function applyLocalFace(character, faceId)
local head = character:FindFirstChild("Head")
if not head then return false end
local face = head:FindFirstChild("face") or head:FindFirstChildWhichIsA("Decal")
if face and not face:IsA("Decal") then face = nil end
if face then
if state.hidden[face] == nil then
state.hidden[face] = {
properties = {Texture = face.Texture, Transparency = face.Transparency},
}
end
else
face = Instance.new("Decal")
face.Name = "face"
face.Face = Enum.NormalId.Front
face:SetAttribute("VX7LocalOnly", true)
face.Parent = head
table.insert(state.visuals, face)
end
face.Texture = resolveFaceTexture(faceId)
face.Transparency = 0
return true
end
local function applyLocalFaceStable(character, faceId)
pcall(applyLocalFace, character, faceId)
for _, delayTime in ipairs({0.2, 0.8}) do
task.delay(delayTime, function()
local option = OUTFITS[state.selected]
if state.enabled and LP.Character == character and option and option.face == faceId then
pcall(applyLocalFace, character, faceId)
end
end)
end
end
local function findCharacterAttachment(character, name)
for _, object in ipairs(character:GetDescendants()) do
if object:IsA("Attachment") and object.Name == name and not object:FindFirstAncestorWhichIsA("Accessory") then
return object
end
end
end
local function sanitizeVisual(container)
local objects = container:GetDescendants()
if container:IsA("BasePart") then table.insert(objects, container) end
for _, object in ipairs(objects) do
if object:IsA("LuaSourceContainer") then
object:Destroy()
elseif object:IsA("BasePart") then
object.Anchored = false
object.CanCollide = false
object.CanTouch = false
object.CanQuery = false
object.Massless = true
object.CastShadow = false
elseif object:IsA("JointInstance") and object.Name == "AccessoryWeld" then
object:Destroy()
end
end
end
local function weldPart(part, target)
local weld = Instance.new("WeldConstraint")
weld.Name = "VX7LocalVisualWeld"
weld.Part0 = target
weld.Part1 = part
weld.Parent = part
end
local function countStackedAccessories(character, attachmentName)
local count = 0
for _, visual in ipairs(state.visuals) do
if visual:IsA("Accessory") then
local h = visual:FindFirstChild("Handle") or visual:FindFirstChildWhichIsA("BasePart", true)
if h then
for _, child in ipairs(h:GetChildren()) do
if child:IsA("Attachment") and child.Name == attachmentName then
count = count + 1
break
end
end
end
end
end
return count
end
local function attachAccessoryLocal(accessory, character, rootPart, assetId)
local handle = accessory:FindFirstChild("Handle") or accessory:FindFirstChildWhichIsA("BasePart", true)
if not handle then return false end
sanitizeVisual(accessory)
accessory.Name = "VX7_LocalOutfit_" .. tostring(assetId)
accessory:SetAttribute("VX7AssetId", assetId)
accessory:SetAttribute("VX7LocalOnly", true)
local option=OUTFITS[state.selected]
local slot=option and option.accessorySlots and option.accessorySlots[assetId]
if slot then pcall(function() accessory.AccessoryType=slot end) end
accessory.Parent = character
local sourceAttachment
for _, child in ipairs(handle:GetChildren()) do
if child:IsA("Attachment") and findCharacterAttachment(character, child.Name) then
sourceAttachment = child
break
end
end
local targetAttachment = sourceAttachment and findCharacterAttachment(character, sourceAttachment.Name)
local targetPart = targetAttachment and targetAttachment.Parent
if targetAttachment and targetPart and targetPart:IsA("BasePart") then
handle.CFrame = targetAttachment.WorldCFrame * sourceAttachment.CFrame:Inverse()
local stacked = countStackedAccessories(character, sourceAttachment.Name)
if stacked > 0 then
handle.CFrame = handle.CFrame * CFrame.new(0, stacked * 0.15, 0)
end
else
targetPart = character:FindFirstChild("LowerTorso")
or character:FindFirstChild("Torso")
or rootPart
if not targetPart then accessory:Destroy(); return false end
handle.CFrame = rootPart.CFrame
end
weldPart(handle, targetPart)
table.insert(state.visuals, accessory)
return true
end
local function attachLooseVisual(rootObject, character, rootPart, assetId, textureId, targetPart)
local clone = rootObject:Clone()
sanitizeVisual(clone)
clone.Name = "VX7_LocalOutfit_" .. tostring(assetId)
clone:SetAttribute("VX7AssetId", assetId)
clone.Parent = character
local parts = {}
if clone:IsA("BasePart") then table.insert(parts, clone) end
for _, object in ipairs(clone:GetDescendants()) do
if object:IsA("BasePart") then table.insert(parts, object) end
end
if #parts == 0 then clone:Destroy(); return false end
local anchor = targetPart or rootPart
if textureId then
for _, part in ipairs(parts) do
if part:IsA("MeshPart") then
pcall(function() part.TextureID = "rbxassetid://" .. tostring(textureId) end)
end
end
end
local pivot = clone:IsA("Model") and clone:GetPivot() or parts[1].CFrame
for _, part in ipairs(parts) do
local offset = pivot:ToObjectSpace(part.CFrame)
part.CFrame = anchor.CFrame * offset
weldPart(part, anchor)
end
table.insert(state.visuals, clone)
return true
end
local function attachClassicClothingLocal(rootObject, character, assetId)
local candidates = {}
if rootObject:IsA("Shirt") or rootObject:IsA("Pants") or rootObject:IsA("ShirtGraphic") then
table.insert(candidates, rootObject)
end
for _, object in ipairs(rootObject:GetDescendants()) do
if object:IsA("Shirt") or object:IsA("Pants") or object:IsA("ShirtGraphic") then
table.insert(candidates, object)
end
end
local added = 0
for _, source in ipairs(candidates) do
for _, existing in ipairs(character:GetChildren()) do
if existing.ClassName == source.ClassName and not existing:GetAttribute("VX7LocalOnly") then
local property = existing:IsA("Shirt") and "ShirtTemplate"
or existing:IsA("Pants") and "PantsTemplate"
or "Graphic"
state.hidden[existing] = {property = property, value = existing[property]}
existing[property] = ""
end
end
local clone = source:Clone()
clone.Name = "VX7_LocalClothing_" .. tostring(assetId)
clone:SetAttribute("VX7AssetId", assetId)
clone:SetAttribute("VX7LocalOnly", true)
clone.Parent = character
table.insert(state.visuals, clone)
added = added + 1
end
return added
end
local function attachBodyPartsLocal(rootObject, character, assetId, textureId)
local holder = Instance.new("Model")
holder.Name = "VX7_LocalBody_" .. tostring(assetId)
holder:SetAttribute("VX7AssetId", assetId)
holder:SetAttribute("VX7LocalOnly", true)
holder.Parent = character
local bodyColors = rootObject:FindFirstChildOfClass("BodyColors")
local colorProperties = {
Head = "HeadColor", UpperTorso = "TorsoColor", LowerTorso = "TorsoColor", Torso = "TorsoColor",
LeftUpperArm = "LeftArmColor", LeftLowerArm = "LeftArmColor", LeftHand = "LeftArmColor", ["Left Arm"] = "LeftArmColor",
RightUpperArm = "RightArmColor", RightLowerArm = "RightArmColor", RightHand = "RightArmColor", ["Right Arm"] = "RightArmColor",
LeftUpperLeg = "LeftLegColor", LeftLowerLeg = "LeftLegColor", LeftFoot = "LeftLegColor", ["Left Leg"] = "LeftLegColor",
RightUpperLeg = "RightLegColor", RightLowerLeg = "RightLegColor", RightFoot = "RightLegColor", ["Right Leg"] = "RightLegColor",
}
local added = 0
local candidates = {}
if rootObject:IsA("BasePart") then table.insert(candidates, rootObject) end
for _, object in ipairs(rootObject:GetDescendants()) do
if object:IsA("BasePart") and not object:FindFirstAncestorWhichIsA("Accessory") then
table.insert(candidates, object)
end
end
for _, source in ipairs(candidates) do
local partName = source.Name
if BODY_PART_NAMES[partName] then
local target = character:FindFirstChild(partName)
if not target then
local alias = PART_NAME_ALIASES[partName]
if alias then target = character:FindFirstChild(alias) end
end
if target and target:IsA("BasePart") then
local clone = source:Clone()
for _, child in ipairs(clone:GetDescendants()) do
if child:IsA("JointInstance") or child:IsA("Constraint") or child:IsA("LuaSourceContainer") then
child:Destroy()
end
end
sanitizeVisual(clone)
clone.Name = source.Name
if clone:IsA("MeshPart") and textureId then
pcall(function() clone.TextureID = "rbxassetid://" .. tostring(textureId) end)
end
if bodyColors and colorProperties[source.Name] then
pcall(function() clone.Color = bodyColors[colorProperties[source.Name]].Color end)
end
clone.CFrame = target.CFrame
clone.Parent = holder
weldPart(clone, target)
added = added + 1
end
end
end
if added == 0 then holder:Destroy(); return 0 end
table.insert(state.visuals, holder)
return added
end
local assetInfoCache = {}
local ASSET_INFO_CACHE_FILE="RivalHubAvatarAssets.json"
pcall(function()
if isfile and readfile and isfile(ASSET_INFO_CACHE_FILE) then
local decoded=HttpService:JSONDecode(readfile(ASSET_INFO_CACHE_FILE))
if type(decoded)=="table" then for id,assetType in pairs(decoded) do
local numericId=tonumber(id);local numericType=tonumber(assetType)
if numericId and numericType then assetInfoCache[numericId]=numericType end end end end end)
local assetInfoSaveQueued=false
local function saveAssetInfoCache()
if assetInfoSaveQueued or not writefile then return end
assetInfoSaveQueued=true;task.delay(.4,function()
assetInfoSaveQueued=false;pcall(function()
local encoded={};for id,assetType in pairs(assetInfoCache) do encoded[tostring(id)]=assetType end
writefile(ASSET_INFO_CACHE_FILE,HttpService:JSONEncode(encoded)) end) end) end
local bodyPropertyByType = {
[17] = "Head", [27] = "Torso", [28] = "RightArm",
[29] = "LeftArm", [30] = "LeftLeg", [31] = "RightLeg", [79] = "Head",
}
local bodyPartAnchorNames = {
[17] = {"Head"}, [79] = {"Head"},
[27] = {"UpperTorso", "Torso"},
[28] = {"RightUpperArm", "Right Arm"},
[29] = {"LeftUpperArm", "Left Arm"},
[30] = {"LeftUpperLeg", "Left Leg"},
[31] = {"RightUpperLeg", "Right Leg"},
}
local accessoryTypeByAssetType = {
[8] = Enum.AccessoryType.Hat,
[41] = Enum.AccessoryType.Hair,
[42] = Enum.AccessoryType.Face,
[43] = Enum.AccessoryType.Neck,
[44] = Enum.AccessoryType.Shoulder,
[45] = Enum.AccessoryType.Front,
[46] = Enum.AccessoryType.Back,
[47] = Enum.AccessoryType.Waist,
[64] = Enum.AccessoryType.TShirt,
[65] = Enum.AccessoryType.Shirt,
[66] = Enum.AccessoryType.Pants,
[67] = Enum.AccessoryType.Jacket,
[68] = Enum.AccessoryType.Sweater,
[69] = Enum.AccessoryType.Shorts,
[70] = Enum.AccessoryType.LeftShoe,
[71] = Enum.AccessoryType.RightShoe,
[72] = Enum.AccessoryType.DressSkirt,
[76] = Enum.AccessoryType.Eyebrow,
[77] = Enum.AccessoryType.Eyelash,
}
local function getAssetTypeId(assetId)
if assetInfoCache[assetId] then return assetInfoCache[assetId] end
local ok, info = pcall(MarketplaceService.GetProductInfo, MarketplaceService, assetId, Enum.InfoType.Asset)
if ok and info and info.AssetTypeId then
assetInfoCache[assetId] = info.AssetTypeId
saveAssetInfoCache()
return info.AssetTypeId
end
end
local accessoryDescriptionProperties = {
"BackAccessory", "FaceAccessory", "FrontAccessory", "HairAccessory",
"HatAccessory", "NeckAccessory", "ShouldersAccessory", "WaistAccessory",
"TShirtAccessory", "ShirtAccessory", "PantsAccessory", "JacketAccessory",
"SweaterAccessory", "ShortsAccessory", "DressSkirtAccessory",
"EyebrowAccessory", "EyelashAccessory",
}
local function createDirectDescription(option, humanoid)
local directOutfitId = option.outfitId
local completeOutfitDescription
if directOutfitId then
local ok, outfitDescription = pcall(
Players.GetHumanoidDescriptionFromOutfitId,
Players,
directOutfitId
)
if not ok or not outfitDescription then return nil end
completeOutfitDescription = outfitDescription
if not option.items and not option.face and not option.head then return outfitDescription end
end
local source = completeOutfitDescription or state.originalDescription
if not source then
local ok, applied = pcall(function() return humanoid:GetAppliedDescription() end)
if not ok or not applied then return nil end
source = applied
end
local description = source:Clone()
if completeOutfitDescription then completeOutfitDescription:Destroy() end
if not directOutfitId then
description.Shirt = 0
description.Pants = 0
description.GraphicTShirt = 0
for _, property in ipairs(accessoryDescriptionProperties) do
pcall(function() description[property] = "" end)
end
pcall(function() description:SetAccessories({}, true) end)
end
local accessories = {}
if directOutfitId then
pcall(function() accessories = description:GetAccessories(true) end)
end
local allItems = {}
for _, id in ipairs(option.bodyItems or {}) do table.insert(allItems, id) end
for _, id in ipairs(option.items or {}) do table.insert(allItems, id) end
for _, id in ipairs(allItems) do
local assetTypeId = getAssetTypeId(id)
if not assetTypeId then description:Destroy(); return nil end
local bodyProperty = bodyPropertyByType[assetTypeId]
local accessoryType = accessoryTypeByAssetType[assetTypeId]
if bodyProperty then
description[bodyProperty] = id
elseif assetTypeId == 11 then
description.Shirt = id
elseif assetTypeId == 12 then
description.Pants = id
elseif assetTypeId == 1 then
description.GraphicTShirt = id
elseif assetTypeId == 18 then
description.Face = id
elseif accessoryType then
local accessory = {
AssetId = id,
AccessoryType = accessoryType,
Order = #accessories + 1,
}
if assetTypeId >= 64 and assetTypeId <= 72 then
accessory.IsLayered = true
accessory.Puffiness = option.layeredPuffiness or 0
end
table.insert(accessories, accessory)
else
description:Destroy()
return nil
end
end
if option.face then
local faceTypeId = getAssetTypeId(option.face)
local faceBodyProperty = faceTypeId and bodyPropertyByType[faceTypeId]
local faceAccessoryType = faceTypeId and accessoryTypeByAssetType[faceTypeId]
if option.faceMode == "decal" then
if faceTypeId == 18 then description.Face = option.face end
elseif faceBodyProperty then
description[faceBodyProperty] = option.face
elseif faceAccessoryType then
table.insert(accessories, {
AssetId = option.face,
AccessoryType = faceAccessoryType,
Order = #accessories + 1,
})
elseif faceTypeId == 18 then
description.Face = option.face
end
end
if option.head then description.Head = option.head end
for property, value in pairs(option.scales or {}) do
pcall(function() description[property] = value end)
end
if option.skinColor then
for _, property in ipairs({"HeadColor", "LeftArmColor", "RightArmColor", "LeftLegColor", "RightLegColor", "TorsoColor"}) do
description[property] = option.skinColor
end
end
if #accessories > 0 then
local ok = pcall(function() description:SetAccessories(accessories, true) end)
if not ok then description:Destroy(); return nil end
end
return description
end
local statusText
local function setStatus(text, good)
if not statusText or not statusText.Parent then return end
statusText.Text = text
statusText.TextColor3 = good and Color3.fromRGB(215, 255, 222) or Color3.fromRGB(190, 190, 198)
end
local function applyOutfit()
local character, humanoid, rootPart = currentCharacter()
if not character or not humanoid or not rootPart then setStatus("Character not found", false); return false end
if state.descriptionCharacter ~= character or not state.originalDescription then
state.descriptionCharacter = character
state.originalDescription = nil
local ok, applied = pcall(function() return humanoid:GetAppliedDescription() end)
if ok and applied then state.originalDescription = applied:Clone() end
end
clearVisuals()
setStatus("Loading local visual...", false)
local option = OUTFITS[state.selected]
local assetId = option.id or option.outfitId
state.skipDescriptionRestore=option.preserveRig==true
if option.forceBodyParts or option.localOnly then
setStatus("Local visual only (no rig change)...", false)
end
if (option.bodyItems or option.items or option.outfitId) and not option.forceBodyParts and not option.localOnly then
setStatus(option.outfitId and "Loading complete outfit..." or "Applying outfit and complexion...", false)
local description = createDirectDescription(option, humanoid)
if description then
local savedHead = character:FindFirstChild("Head")
local savedHealth = humanoid.Health
state.savedWalkSpeed = humanoid.WalkSpeed
state.savedJumpPower = humanoid.JumpPower
local savedCFrame = rootPart.CFrame
local savedVelocity = rootPart.AssemblyLinearVelocity
local ok = pcall(function() humanoid:ApplyDescription(description) end)
if not ok then ok = pcall(function() humanoid:ApplyDescriptionReset(description) end) end
description:Destroy()
if ok then
local currentHumanoid = character:FindFirstChildOfClass("Humanoid")
local currentRoot = character:FindFirstChild("HumanoidRootPart")
if currentHumanoid and savedHealth > 0 then
currentHumanoid.Health = math.min(savedHealth, currentHumanoid.MaxHealth)
end
if currentRoot then
currentRoot.CFrame = savedCFrame
currentRoot.AssemblyLinearVelocity = savedVelocity
currentRoot.AssemblyAngularVelocity = Vector3.zero
end
if option.face then
local faceTypeId = getAssetTypeId(option.face)
if option.faceMode == "decal" or not faceTypeId or faceTypeId == 18 then
applyLocalFaceStable(character, option.face)
end
end
state.enabled = true
enforceStats(character)
enforceHeadless(character, option)
if option.hideLeftLeg then hideLeftLeg(character) end
if option.hideRightLeg then hideRightLeg(character) end
if option.head and character:FindFirstChild("Head") == savedHead then
hideOriginalHead(character)
end
setStatus(option.label .. " applied - native avatar method", true)
return true
end
end
setStatus("Native apply failed; using visual fallback...", false)
end
local assetIds = {}
for _, id in ipairs(option.items or {}) do table.insert(assetIds, id) end
if option.head then table.insert(assetIds, option.head) end
if #assetIds == 0 and assetId and not option.outfitId then table.insert(assetIds, assetId) end
local fallbackFaceType = option.face and getAssetTypeId(option.face)
local faceIsAccessory = option.faceMode ~= "decal"
and fallbackFaceType
and accessoryTypeByAssetType[fallbackFaceType] ~= nil
if faceIsAccessory then table.insert(assetIds, option.face) end
local attached, expected = 0, 0
local lastError
expected = expected + (option.face and not faceIsAccessory and 1 or 0)
for _, currentAssetId in ipairs(assetIds) do
local objects, method = loadAssetObjects(currentAssetId)
if objects then
for _, loadedRoot in ipairs(objects) do
local rootAttached = false
local bodyPartsAttached = false
local classics = {}
if loadedRoot:IsA("Shirt") or loadedRoot:IsA("Pants") or loadedRoot:IsA("ShirtGraphic") then
table.insert(classics, loadedRoot)
end
for _, object in ipairs(loadedRoot:GetDescendants()) do
if object:IsA("Shirt") or object:IsA("Pants") or object:IsA("ShirtGraphic") then
table.insert(classics, object)
end
end
local accessories = {}
if loadedRoot:IsA("Accessory") then
table.insert(accessories, loadedRoot)
else
for _, object in ipairs(loadedRoot:GetDescendants()) do
if object:IsA("Accessory") then table.insert(accessories, object:Clone()) end
end
end
local assetTypeId = getAssetTypeId(currentAssetId)
local isBodyPartAsset = assetTypeId ~= nil and bodyPropertyByType[assetTypeId] ~= nil
local bodyCandidates = 0
local wantsBodyParts = not loadedRoot:IsA("Accessory")
and (option.hideOriginal or option.hideOriginalHead or currentAssetId == option.head or (option.forceBodyParts and isBodyPartAsset))
if wantsBodyParts then
local candidates = {}
if loadedRoot:IsA("BasePart") then table.insert(candidates, loadedRoot) end
for _, object in ipairs(loadedRoot:GetDescendants()) do
if object:IsA("BasePart") and not object:FindFirstAncestorWhichIsA("Accessory") then
table.insert(candidates, object)
end
end
for _, object in ipairs(candidates) do
if BODY_PART_NAMES[object.Name] or PART_NAME_ALIASES[object.Name] then bodyCandidates = bodyCandidates + 1 end
end
end
expected = expected + #classics + #accessories + bodyCandidates
if #accessories == 0 and #classics == 0 and bodyCandidates == 0 then expected = expected + 1 end
if #classics > 0 then
local ok, result = pcall(attachClassicClothingLocal, loadedRoot, character, currentAssetId)
if ok and result and result > 0 then attached = attached + result; rootAttached = true end
end
if wantsBodyParts and bodyCandidates > 0 then
local ok, result = pcall(attachBodyPartsLocal, loadedRoot, character, currentAssetId, option.headTexture)
if ok and result and result > 0 then
attached = attached + result
rootAttached = true
bodyPartsAttached = true
end
end
for _, accessory in ipairs(accessories) do
local ok, result = pcall(attachAccessoryLocal, accessory, character, rootPart, currentAssetId)
if ok and result then
attached = attached + 1
rootAttached = true
else
pcall(function() accessory:Destroy() end)
end
end
if not rootAttached and not bodyPartsAttached and #accessories == 0 and #classics == 0 then
local headAnchor = character:FindFirstChild("Head")
local anchor = rootPart
if currentAssetId == option.head then
anchor = headAnchor
elseif isBodyPartAsset then
local anchorNames = bodyPartAnchorNames[assetTypeId]
if anchorNames then
for _, name in ipairs(anchorNames) do
local target = character:FindFirstChild(name)
if target and target:IsA("BasePart") then anchor = target; break end
end
end
end
local ok, result = pcall(attachLooseVisual, loadedRoot, character, rootPart, currentAssetId, option.headTexture, anchor)
if ok and result then attached = attached + 1 end
end
if loadedRoot.Parent == nil and not table.find(state.visuals, loadedRoot) then
pcall(function() loadedRoot:Destroy() end)
end
end
else
lastError = method
end
end
local faceApplied = false
if option.face and not faceIsAccessory then
local ok, result = pcall(applyLocalFace, character, option.face)
faceApplied = ok and result == true
end
local headlessApplied = false
if option.headless then
enforceHeadless(character, option)
headlessApplied = true
end
local legApplied = false
if option.hideLeftLeg then
hideLeftLeg(character)
legApplied = true
end
if option.hideRightLeg then
hideRightLeg(character)
legApplied = true
end
local totalItems = expected
local loadedItems = attached + (faceApplied and 1 or 0)
state.enabled = attached > 0 or faceApplied or headlessApplied or legApplied
if state.enabled then
if option.preserveRig and (option.hideLeftLeg or option.hideRightLeg) then enforceHeadless(character,option) end
if option.hideOriginal then hideOriginalBody(character) end
if option.hideOriginalHead then hideOriginalHead(character) end
if option.head then hideOriginalHead(character) end
if option.clearOriginalWearables then hideOriginalWearables(character, true) end
setStatus(string.format("%s fallback - %d/%d items", option.label, loadedItems, totalItems), loadedItems == totalItems)
else
setStatus("Could not attach outfit - " .. tostring(lastError or "no 3D parts"), false)
end
return state.enabled
end
local function restoreOriginalDescription()
local description = state.originalDescription
local character = LP.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if description and humanoid and character == state.descriptionCharacter and not state.skipDescriptionRestore then
local clone = description:Clone()
local ok = pcall(function() humanoid:ApplyDescription(clone) end)
if not ok then pcall(function() humanoid:ApplyDescriptionReset(clone) end) end
clone:Destroy()
end
if state.originalDescription then state.originalDescription:Destroy() end
state.originalDescription = nil
state.descriptionCharacter = nil
state.skipDescriptionRestore=false
end
local function removeOutfit()
state.enabled = false
clearVisuals()
restoreOriginalDescription()
setStatus("Local visual removed", true)
end
return {
outfits = OUTFITS,
apply = function(index)
state.selected = math.clamp(math.floor(tonumber(index) or 1), 1, #OUTFITS)
return applyOutfit()
end,
remove = removeOutfit,
description = function(index)
local character = LP.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
local option = OUTFITS[math.clamp(math.floor(tonumber(index) or 1), 1, #OUTFITS)]
if not humanoid or not option then return nil end
local strict = createDirectDescription(option, humanoid)
if strict then return strict end
local ok, applied = pcall(function() return humanoid:GetAppliedDescription() end)
if not ok or not applied then return nil end
local description = applied:Clone(); applied:Destroy()
description.Shirt=0; description.Pants=0; description.GraphicTShirt=0
for _,property in ipairs(accessoryDescriptionProperties) do pcall(function() description[property]="" end) end
pcall(function() description:SetAccessories({},true) end)
local accessories={}; local all={}
for _,id in ipairs(option.bodyItems or {}) do table.insert(all,id) end
for _,id in ipairs(option.items or {}) do table.insert(all,id) end
for _,id in ipairs(all) do
local assetTypeId=getAssetTypeId(id); local bodyProperty=assetTypeId and bodyPropertyByType[assetTypeId]; local accessoryType=assetTypeId and accessoryTypeByAssetType[assetTypeId]
if bodyProperty then description[bodyProperty]=id elseif assetTypeId==11 then description.Shirt=id elseif assetTypeId==12 then description.Pants=id elseif assetTypeId==1 then description.GraphicTShirt=id elseif assetTypeId==18 then description.Face=id elseif accessoryType then
table.insert(accessories,{AssetId=id,AccessoryType=accessoryType,Order=#accessories+1,IsLayered=assetTypeId>=64 and assetTypeId<=72,Puffiness=option.layeredPuffiness or 0}) end
end
if option.face then local faceType=getAssetTypeId(option.face); if faceType==18 then description.Face=option.face elseif faceType and bodyPropertyByType[faceType] then description[bodyPropertyByType[faceType]]=option.face elseif faceType and accessoryTypeByAssetType[faceType] then table.insert(accessories,{AssetId=option.face,AccessoryType=accessoryTypeByAssetType[faceType],Order=#accessories+1}) end end
if option.head then description.Head=option.head end
for property,value in pairs(option.scales or {}) do pcall(function() description[property]=value end) end
if #accessories>0 then pcall(function() description:SetAccessories(accessories,true) end) end
return description
end,
previewModel = function(index)
local option=OUTFITS[math.clamp(math.floor(tonumber(index) or 1),1,#OUTFITS)]; local character=LP.Character
if not option or not character then return nil end
local oldArchivable=character.Archivable; character.Archivable=true; local ok,clone=pcall(function() return character:Clone() end); character.Archivable=oldArchivable
if not ok or not clone then return nil end
for _,child in ipairs(clone:GetChildren()) do
if child:IsA("Accessory") or child:IsA("Accoutrement") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") or child:IsA("CharacterMesh") or child:IsA("Tool") then child:Destroy() end
end
for _,object in ipairs(clone:GetDescendants()) do if object:IsA("LuaSourceContainer") then object:Destroy() elseif object:IsA("BasePart") then object.Transparency=object.Name=="HumanoidRootPart" and 1 or 0; object.LocalTransparencyModifier=0 end end
local root=clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChild("LowerTorso") or clone:FindFirstChild("Torso")
if not root then clone:Destroy(); return nil end
local savedVisuals,savedHidden,savedWearable=state.visuals,state.hidden,state.wearableConn; state.visuals={}; state.hidden={}; state.wearableConn=nil
local ids={}; for _,id in ipairs(option.bodyItems or {}) do table.insert(ids,id) end; for _,id in ipairs(option.items or {}) do table.insert(ids,id) end
if option.head then table.insert(ids,option.head) end; if option.face and option.faceMode~="decal" then table.insert(ids,option.face) end
for _,id in ipairs(ids) do
local objects=loadAssetObjects(id)
if objects then for _,loadedRoot in ipairs(objects) do
pcall(attachClassicClothingLocal,loadedRoot,clone,id)
local accessories={}; if loadedRoot:IsA("Accessory") then table.insert(accessories,loadedRoot) else for _,object in ipairs(loadedRoot:GetDescendants()) do if object:IsA("Accessory") then table.insert(accessories,object:Clone()) end end end
for _,accessory in ipairs(accessories) do pcall(attachAccessoryLocal,accessory,clone,root,id) end
local isBody=table.find(option.bodyItems or {},id)~=nil or id==option.head
if isBody then pcall(attachBodyPartsLocal,loadedRoot,clone,id,option.headTexture) end
if loadedRoot.Parent and not table.find(state.visuals,loadedRoot) then pcall(function() loadedRoot:Destroy() end) end
end end
end
state.visuals,state.hidden,state.wearableConn=savedVisuals,savedHidden,savedWearable
if option.face and option.faceMode=="decal" then local head=clone:FindFirstChild("Head"); if head then local face=head:FindFirstChild("face") or head:FindFirstChildWhichIsA("Decal"); if not face then face=Instance.new("Decal"); face.Name="face"; face.Face=Enum.NormalId.Front; face.Parent=head end; face.Texture=resolveFaceTexture(option.face); face.Transparency=0 end end
if option.headless or option.hideOriginalHead then local head=clone:FindFirstChild("Head"); if head then head.Transparency=1; for _,v in ipairs(head:GetDescendants()) do if v:IsA("Decal") or v:IsA("Texture") then v.Transparency=1 end end end end
if option.hideRightLeg then for _,name in ipairs({"RightUpperLeg","RightLowerLeg","RightFoot","Right Leg"}) do local part=clone:FindFirstChild(name); if part then part.Transparency=1 end end end
return clone
end,
cleanup = function()
state.enabled = false
clearVisuals()
restoreOriginalDescription()
end,
}
]==]

function VX7A.load()
    if VX7A.mod then return VX7A.mod end
    if VX7A.loading or type(loadstring) ~= "function" then return nil end
    VX7A.loading = true
    local ok, fn = pcall(loadstring, VX7A.src)
    if ok and type(fn) == "function" then
        local ok2, res = pcall(fn)
        if ok2 and type(res) == "table" then VX7A.mod = res end
    end
    VX7A.loading = false
    return VX7A.mod
end

function VX7A.setLabel()
    if VX7A.label and VX7A.label.Parent then
        VX7A.label.Text = VX7A.labels[VX7A.index + 1] or "OFF"
    end
end

function VX7A.stop()
    VX7A.pending = nil
    if VX7A.index ~= 0 then
        VX7A.index = 0
        local m = VX7A.mod
        if m and m.remove then pcall(m.remove) end
    end
    VX7A.setLabel()
end

function VX7A.apply(index)
    index = math.clamp(math.floor(tonumber(index) or 0), 0, #VX7A.labels - 1)
    if index == 0 then VX7A.stop() return end
    local m = VX7A.load()
    if not m or type(m.apply) ~= "function" then
        warn("[SUNBURN] No se pudo cargar el modulo de avatares VX7 (loadstring no disponible).")
        VX7A.setLabel()
        return
    end
    if VX7A.busy then VX7A.pending = index; VX7A.index = index; VX7A.setLabel() return end
    if currentOutfitIndex ~= 1 then
        currentOutfitIndex = 1
        pcall(function() applyOutfitByIndex(1) end)
        if outfitSelectorLabel then outfitSelectorLabel.Text = OUTFITS[1].label end
    end
    VX7A.index = index
    VX7A.setLabel()
    VX7A.busy = true
    task.spawn(function()
        pcall(m.apply, index)
        VX7A.busy = false
        local nxt = VX7A.pending
        VX7A.pending = nil
        if nxt and nxt ~= 0 and VX7A.index == nxt then VX7A.apply(nxt) end
    end)
end

pcall(function()
    LP.CharacterAdded:Connect(function()
        if _G.RivalHubSession ~= _mySession or VX7A.index == 0 then return end
        task.delay(1.5, function()
            if _G.RivalHubSession == _mySession and VX7A.index ~= 0 then VX7A.apply(VX7A.index) end
        end)
    end)
end)

local function loadObjectsStd(id)
    local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
    if ok and typeof(res) == "table" and #res > 0 then return res end
    ok, res = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
    if ok and res then return {res} end
    return nil
end
local function resolveBubbleTemplate(id, className, propertyName)
    local fallback = "rbxassetid://" .. tostring(id)
    local ok, objects = pcall(function() return game:GetObjects(fallback) end)
    if ok and objects and objects[1] then
        local item = objects[1]
        local obj = item:IsA(className) and item or item:FindFirstChildWhichIsA(className, true)
        if obj and obj[propertyName] and obj[propertyName] ~= "" then fallback = obj[propertyName] end
        for _, v in ipairs(objects) do pcall(function() v:Destroy() end) end
    end
    return fallback
end
local function addBubbleHair(char, assetId)
    local head = char and char:FindFirstChild("Head")
    if not head then return false end
    local objects = loadObjectsStd(assetId)
    if not objects or not objects[1] then return false end
    local source = objects[1]
    local accessory = source:IsA("Accessory") and source or source:FindFirstChildWhichIsA("Accessory", true)
    if not accessory then
        for _, v in ipairs(objects) do pcall(function() v:Destroy() end) end
        return false
    end
    local hair = accessory:Clone()
    hair.Name = "BubbleSkinChanger_Hair"
    for _, part in ipairs(hair:GetDescendants()) do
        if part:IsA("BasePart") then part.Anchored = false; part.CanCollide = false; part.Massless = true; part.LocalTransparencyModifier = 0 end
    end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local ok = pcall(function() if humanoid then humanoid:AddAccessory(hair) else hair.Parent = char end end)
    if not ok then pcall(function() hair:Destroy() end) end
    for _, v in ipairs(objects) do pcall(function() v:Destroy() end) end
    return ok
end
local function applyHeadlessKorblox(char)
    if not char then return end
    pcall(function() LP.CharacterAvatarType = Enum.AvatarType.R6 end)
    local head = char:FindFirstChild("Head")
    if head then
        if head:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
            head:SetAttribute("RivalHubOutfitOriginalTransparency", head.Transparency)
            head:SetAttribute("RivalHubOutfitOriginalLocalTransparency", head.LocalTransparencyModifier)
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
                            if part:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
                                part:SetAttribute("RivalHubOutfitOriginalTransparency", part.Transparency)
                                part:SetAttribute("RivalHubOutfitOriginalLocalTransparency", part.LocalTransparencyModifier)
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
                if limb:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
                    limb:SetAttribute("RivalHubOutfitOriginalTransparency", limb.Transparency)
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
    for _, item in ipairs(char:GetChildren()) do
        if item:IsA("Accessory") and item.Name:sub(1, #SunburnSource.TAG) ~= SunburnSource.TAG then
            for _, part in ipairs(item:GetDescendants()) do
                if part:IsA("BasePart") then
                    if part:GetAttribute("RivalHubOriginalTransparency") == nil then
                        part:SetAttribute("RivalHubOriginalTransparency", part.Transparency)
                        part:SetAttribute("RivalHubOriginalLocalTransparency", part.LocalTransparencyModifier)
                    end
                    part.Transparency = 1
                    part.LocalTransparencyModifier = 1
                end
            end
        elseif item:IsA("Shirt") then
            if item:GetAttribute("RivalHubOriginalTemplate") == nil then item:SetAttribute("RivalHubOriginalTemplate", item.ShirtTemplate) end
            item.ShirtTemplate = ""
        elseif item:IsA("Pants") then
            if item:GetAttribute("RivalHubOriginalTemplate") == nil then item:SetAttribute("RivalHubOriginalTemplate", item.PantsTemplate) end
            item.PantsTemplate = ""
        elseif item:IsA("ShirtGraphic") then
            if item:GetAttribute("RivalHubOriginalGraphic") == nil then item:SetAttribute("RivalHubOriginalGraphic", item.Graphic) end
            item.Graphic = ""
        end
    end

    if cfg.customApply then
        cfg.customApply(char)
        if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
        return
    end
    if cfg.bubbleShirt then
        local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
        s.Name = "BubbleSkinChanger_Shirt"
        s.ShirtTemplate = resolveBubbleTemplate(cfg.bubbleShirt, "Shirt", "ShirtTemplate")
        s.Parent = char
        local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
        p.Name = "BubbleSkinChanger_Pants"
        p.PantsTemplate = resolveBubbleTemplate(cfg.bubblePants, "Pants", "PantsTemplate")
        p.Parent = char
        addBubbleHair(char, cfg.bubbleHair)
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
            if not head:GetAttribute("RivalHubOutfitModifiedMeshPart") then
                head:SetAttribute("RivalHubOutfitOriginalMeshId", head.MeshId)
                head:SetAttribute("RivalHubOutfitOriginalTextureId", head.TextureID)
                head:SetAttribute("RivalHubOutfitModifiedMeshPart", true)
            end
            head.MeshId = cfg.headMesh
            head.TextureID = cfg.headTexture or ""
        end)
    end
    if not done then
        local sm = head:FindFirstChildWhichIsA("SpecialMesh")
        if not sm then
            sm = Instance.new("SpecialMesh")
            sm:SetAttribute("RivalHubOutfitCreatedMesh", true)
        elseif not sm:GetAttribute("RivalHubOutfitModifiedMesh") then
            sm:SetAttribute("RivalHubOutfitOriginalMeshId", sm.MeshId)
            sm:SetAttribute("RivalHubOutfitOriginalTextureId", sm.TextureId)
            sm:SetAttribute("RivalHubOutfitModifiedMesh", true)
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
    if cfg.headlessKorblox then
        applyHeadlessKorblox(char)
    else
        if char then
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
        end
    end
    if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
end

speedMode = false
antiRagdollMode = "off"
antiDieEnabled = false
antiBatEnabled = false
antiFlingEnabled = false
jumpEnabled = false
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
removeAccessoriesEnabled = false
stretchEnabled = false
stretchFOV = 120
uiLocked = false
mobileButtonsLocked = false
uiScaleValue = 90
espEnabled = false
espLineEnabled = false

vividGraphicsEnabled = false
_vividEffects = {}
setVividVisual = nil

hideButtonsEnabled = false
setHideButtonsVisual = nil

bodyLockEnabled = false
bodyLockRange = 20
bodyLockRangeBox = nil
_bodyLockConn = nil
_blSuppressCount = 0
_blWasEnabled = false
_blRestoreTimer = nil
_blSmoothRestore = false

savedProgressBarPos = nil
savedButtonPositions = {}
savedMobilePanelPos = nil

neonWeatherEnabled = false
skyTheme = "Off"
skySelectorLabel = nil
_originalLighting = nil
setNeonWeatherVisual = nil

currentAnimPack = "Off"
originalTryardAnims = nil
tryardHeartbeatConn = nil
animSelectorLabel = nil

lastMoveDir = _V3zero

local CoreGui = game:GetService("CoreGui")

local InfiniteJump = {
    enabled = false,
    mode = "hold",
    jumpPower = 55,
    minVelocity = 35,
    fallClamp = -120,
    jumpConn = nil,
    heartbeatConn = nil,
    presimConn = nil,
}

local function applyInfJumpBoost(root)
    if not root then return end
    local velocity = root.AssemblyLinearVelocity
    if velocity.Y < InfiniteJump.minVelocity then
        root.AssemblyLinearVelocity = _V3new(velocity.X, InfiniteJump.jumpPower, velocity.Z)
    end
    if velocity.Y < InfiniteJump.fallClamp then
        root.AssemblyLinearVelocity = _V3new(velocity.X, InfiniteJump.fallClamp, velocity.Z)
    end
end

local function onJumpRequest()
    if not InfiniteJump.enabled then return end
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if root then
        pcall(function()
            root.AssemblyLinearVelocity = _V3new(
                root.AssemblyLinearVelocity.X,
                InfiniteJump.jumpPower,
                root.AssemblyLinearVelocity.Z
            )
        end)
    end
end

local function onPreSimulation()
    if not InfiniteJump.enabled then return end
    if InfiniteJump.mode ~= "hold" then return end
    local char = LP.Character
    if not char then return end
    local hum  = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end

    local held = UIS:IsKeyDown(Enum.KeyCode.Space)
        or UIS:IsKeyDown(Enum.KeyCode.ButtonA)
        or (hum.Jump == true)

    if held then
        applyInfJumpBoost(root)
    else
        local v = root.AssemblyLinearVelocity
        if v.Y < InfiniteJump.fallClamp then
            root.AssemblyLinearVelocity = _V3new(v.X, InfiniteJump.fallClamp, v.Z)
        end
    end
end

local function connectEvents()
    if InfiniteJump.jumpConn then InfiniteJump.jumpConn:Disconnect() end
    if InfiniteJump.heartbeatConn then InfiniteJump.heartbeatConn:Disconnect() end
    if InfiniteJump.presimConn then InfiniteJump.presimConn:Disconnect() end
    InfiniteJump.jumpConn = UIS.JumpRequest:Connect(onJumpRequest)
    InfiniteJump.presimConn = RunService.PreSimulation:Connect(onPreSimulation)
end

function InfiniteJump.start()
    if InfiniteJump.enabled then return end
    InfiniteJump.enabled = true
    connectEvents()
end

function InfiniteJump.stop()
    InfiniteJump.enabled = false
    if InfiniteJump.jumpConn then InfiniteJump.jumpConn:Disconnect(); InfiniteJump.jumpConn = nil end
    if InfiniteJump.heartbeatConn then InfiniteJump.heartbeatConn:Disconnect(); InfiniteJump.heartbeatConn = nil end
    if InfiniteJump.presimConn then InfiniteJump.presimConn:Disconnect(); InfiniteJump.presimConn = nil end
end

function InfiniteJump.setJumpPower(power)
    power = tonumber(power) or 55
    InfiniteJump.jumpPower = _clamp(power, 10, 200)
end

function InfiniteJump.setMode(mode)
    InfiniteJump.mode = mode == "manual" and "manual" or "hold"
end

function InfiniteJump.isRunning() return InfiniteJump.enabled == true end

InfiniteJump.stop()

function getActiveMoveSpeed()
    if useVenixCarryEngine and MVPVenixCarry and MVPVenixCarry:isRunning() then return MVPVenixCarry:getActiveSpeed() end
    if laggerCarryToggled then return LAGGER_CARRY_SPEED
    elseif laggerToggled then return LAGGER_SPEED
    elseif speedMode then return CS
    else return NS end
end

function getSpeedModeName()
    if useVenixCarryEngine and MVPVenixCarry and MVPVenixCarry.softStealEnabled and MVPVenixCarry.softStealLatched then return "AUTO CARRY" end
    if laggerToggled or laggerCarryToggled then return "LAGGER"
    elseif speedMode then return "CARRY"
    else return "NORMAL" end
end

local _s2VelState = {root = nil, v = _V3zero}
local _velChecked = setmetatable({}, {__mode = "k"})
local _hookedVelParts = {}
local _velocityHook = _G.__MVPVelocityHook or {hooked = false, roots = setmetatable({}, {__mode = "k"})}
_G.__MVPVelocityHook = _velocityHook
local function _hookVelHRP(root)
    if not root then return end
    _s2VelState.root = root
    _velChecked[root] = true
    _velocityHook.roots[root] = true
    if _velocityHook.hooked then return end
    if type(getrawmetatable) ~= "function" or type(setreadonly) ~= "function"
        or type(newcclosure) ~= "function" or type(checkcaller) ~= "function" then return end
    pcall(function()
        local mt = getrawmetatable(root)
        if not mt then return end
        local oldIndex = rawget(mt, "__index")
        if type(oldIndex) ~= "function" and type(oldIndex) ~= "table" then return end
        local function original(obj, key)
            if type(oldIndex) == "function" then return oldIndex(obj, key) end
            return oldIndex[key]
        end
        setreadonly(mt, false)
        mt.__index = newcclosure(function(obj, key)
            if not checkcaller() and _velocityHook.roots[obj]
                and (key == "AssemblyLinearVelocity" or key == "Velocity") then
                local real = original(obj, key)
                if real and real.Magnitude > 20 then return real.Unit * 20 end
                return real
            end
            return original(obj, key)
        end)
        setreadonly(mt, true)
        _velocityHook.hooked = true
    end)
end
local function _setupVelChecked(character)
    _velocityHook.roots = setmetatable({}, {__mode = "k"})
    _velChecked = setmetatable({}, {__mode = "k"})
    if not character then _s2VelState.root = nil; return nil end
    local root = character:WaitForChild("HumanoidRootPart", 5)
    if root then _s2VelState.root = root; _velChecked[root] = true; _velocityHook.roots[root] = true end
    return root
end
if LP.Character then _hookVelHRP(_setupVelChecked(LP.Character)) end
local function _isRagdollState(hum)
    if not hum then return true end
    local state = hum:GetState()
    return hum.PlatformStand or state == Enum.HumanoidStateType.Physics
        or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown
end
local function _applyVelocitySpeed(direction, speed, root)
    if not root or not root.Parent then return end
    if autoBatEnabled or TPBatState.enabled or (_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2()) then return end
    if type(speed) ~= "number" or speed ~= speed or speed <= 0 or speed == math.huge then return end
    local y = root.AssemblyLinearVelocity.Y
    if direction and direction.Magnitude > 0.05 then
        pcall(function() root:SetNetworkOwner(LP) end)
        local unit = direction.Unit
        root.AssemblyLinearVelocity = _V3new(unit.X * speed, y, unit.Z * speed)
    else
        root.AssemblyLinearVelocity = _V3new(0, y, 0)
    end
    _G.__RivalHubLiveSpeed = {t = os.clock(), v = speed}
end
function getAutoPathSpeed()
    if laggerCarryToggled or laggerToggled then return LAGGER_SPEED end
    return NS
end

        MVPVenixCarry = {
            normalSpeed = NS,
            carrySpeed = CS,
            laggerSpeed = LAGGER_SPEED,
            laggerCarrySpeed = LAGGER_CARRY_SPEED,
            speedToggled = false,
            laggerMode = 0,
            softStealEnabled = false,
            softStealRadius = 10,
            softStealSpeed = 30,
            softStealLatched = false,
            _isCarrying = false,
            _lastCarryCheck = 0,
            _lvBoost = nil,
            _lvAtt = nil,
            _blockedTime = 0,
            _maxForce = 2200,
            _freeForce = 500,
            _heartbeatConn = nil,
            _softStealScanner = nil,
            _softStealAnimals = {},
            _softStealScanning = false,
            _state = nil,
            _dropInProgress = false,
            _batAimbotToggled = false,
            _rayParams = nil,
            _rayFilter = nil,
            _rayFilterTime = 0,
            isCarrying = function(self)
                local now = _tick()
                if now - (self._lastCarryCheck or 0) < 0.1 then
                    return self._isCarrying
                end
                self._lastCarryCheck = now
                local character = LP.Character
                if not character then
                    self._isCarrying = false
                    return false
                end
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                local walkSpeed = humanoid and humanoid.WalkSpeed or 16
                local isCarrying = walkSpeed < 25 and walkSpeed > 0
                local ok, result = pcall(function()
                    return LP:GetAttribute("Stealing")
                end)
                ok = ok and result == true
                local isEnabled = false
                if ok then
                    isEnabled = true
                end
                local ok2, result2 = pcall(function()
                    return character:GetAttribute("Stealing")
                end)
                if ok2 and result2 == true then
                    isEnabled = true
                end
                if not isEnabled then
                    for _, name in ipairs({
                        "Carrying",
                        "IsCarrying",
                        "Grabbed",
                        "Holding",
                        "StealHold",
                        "HasGrab",
                    }) do
                        local instance = character:FindFirstChild(name)
                        if instance then
                            if
                                instance:IsA("BoolValue") and instance.Value
                                or instance:IsA("ObjectValue") and instance.Value
                                or instance:IsA("StringValue") and instance.Value ~= ""
                            then
                                isEnabled = true
                                break
                            end
                        end
                    end
                end
                self._isCarrying = isCarrying or isEnabled
                return self._isCarrying
            end,
            getActiveSpeed = function(self)
                if self._state and (self._state.autoLeftEnabled or self._state.autoRightEnabled) then
                    return self.normalSpeed
                end
                if self.softStealEnabled then
                    local _, distance = self:getNearestSoftStealAnimal(self.softStealRadius)
                    if distance and distance <= self.softStealRadius then
                        self.softStealLatched = true
                        return self.softStealSpeed
                    end
                    if self.softStealLatched and self:isCarrying() then
                        return self.softStealSpeed
                    end
                    self.softStealLatched = false
                end
                if self.laggerMode == 1 then
                    return self.laggerSpeed
                end
                if self.laggerMode == 2 then
                    return self.laggerCarrySpeed
                end
                if self.speedToggled then
                    return self.carrySpeed
                end
                return self.normalSpeed
            end,
            getStatus = function(self)
                if not (self._state and (self._state.autoLeftEnabled or self._state.autoRightEnabled)) then
                    if self.softStealEnabled then
                        local _, distance = self:getNearestSoftStealAnimal(self.softStealRadius)
                        if
                            distance and distance <= self.softStealRadius
                            or self.softStealLatched and self:isCarrying()
                        then
                            return "AUTO CARRY", self.softStealSpeed
                        end
                    end
                    if self.laggerMode == 1 then
                        return "LAGGER", self.laggerSpeed
                    end
                    if self.laggerMode == 2 then
                        return "LAGGER CARRY", self.laggerCarrySpeed
                    end
                    if self.speedToggled then
                        return "CARRY", self.carrySpeed
                    end
                    return "NORMAL", self.normalSpeed
                end
                return "NORMAL", self.normalSpeed
            end,
        }
        do
            local function destroyLV()
                if MVPVenixCarry._lvBoost and MVPVenixCarry._lvBoost.Parent then
                    pcall(function()
                        MVPVenixCarry._lvBoost:Destroy()
                    end)
                end
                if MVPVenixCarry._lvAtt and MVPVenixCarry._lvAtt.Parent then
                    pcall(function()
                        MVPVenixCarry._lvAtt:Destroy()
                    end)
                end
                MVPVenixCarry._lvBoost = nil
                MVPVenixCarry._lvAtt = nil
            end
            local function setupLV(parent)
                if MVPVenixCarry._lvBoost and MVPVenixCarry._lvBoost.Parent == parent then
                    return
                end
                destroyLV()
                local attachment = Instance.new("Attachment")
                attachment.Parent = parent
                local linearVelocity = Instance.new("LinearVelocity")
                linearVelocity.Name = "MVPCarryBoost"
                attachment.Name = "MVPCarryAttachment"
                linearVelocity.Attachment0 = attachment
                linearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Plane
                linearVelocity.PrimaryTangentAxis = _V3new(1, 0, 0)
                linearVelocity.SecondaryTangentAxis = _V3new(0, 0, 1)
                linearVelocity.MaxForce = MVPVenixCarry._maxForce
                linearVelocity.PlaneVelocity = Vector2.zero
                linearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
                linearVelocity.Parent = parent
                MVPVenixCarry._lvAtt = attachment
                MVPVenixCarry._lvBoost = linearVelocity
                pcall(function()
                    parent:SetNetworkOwner(LP)
                end)
            end
            MVPVenixCarry.scanSoftStealAnimals = function(self)
                self._softStealAnimals = {}
                local plots = Workspace:FindFirstChild("Plots")
                if not plots then
                    return
                end
                for _, child in ipairs(plots:GetChildren()) do
                    if child:IsA("Model") then
                        local animalPodiums = child:FindFirstChild("AnimalPodiums")
                        if animalPodiums then
                            for _, child2 in ipairs(animalPodiums:GetChildren()) do
                                if child2:IsA("Model") then
                                    local base = child2:FindFirstChild("Base")
                                    base = base and base:FindFirstChild("Spawn")
                                    if base then
                                        table.insert(self._softStealAnimals, {
                                            plot = child.Name,
                                            slot = child2.Name,
                                            worldPosition = base.Position,
                                            uid = child.Name .. "_" .. child2.Name,
                                        })
                                    end
                                end
                            end
                        end
                    end
                end
            end
            MVPVenixCarry.startSoftStealScanner = function(callback)
                if callback._softStealScanner then
                    return
                end
                callback._softStealScanning = true
                callback:scanSoftStealAnimals()
                local accumulator = 0
                callback._softStealScanner = RunService.Heartbeat:Connect(function(dt)
                    accumulator = accumulator + dt
                    if accumulator < 0.2 then return end
                    accumulator = 0
                    if not callback._softStealScanning then
                        return
                    end
                    callback:scanSoftStealAnimals()
                end)
            end
            MVPVenixCarry.stopSoftStealScanner = function(self)
                self._softStealScanning = false
                if self._softStealScanner then
                    self._softStealScanner:Disconnect()
                    self._softStealScanner = nil
                end
            end
            MVPVenixCarry.getNearestSoftStealAnimal = function(self, radius)
                local character = LP.Character
                if character then
                    character = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso")
                end
                if not character then
                    return nil, _huge
                end
                local softStealAnimals = self._softStealAnimals
                local position = character.Position
                local bestDistance = _huge
                local animals = nil
                for i = 1, #softStealAnimals do
                    local rootPart = softStealAnimals[i]
                    if rootPart.worldPosition then
                        local dx = position.X - rootPart.worldPosition.X
                        local dy = position.Y - rootPart.worldPosition.Y
                        local dz = position.Z - rootPart.worldPosition.Z
                        local distance = _sqrt(dx * dx + dy * dy + dz * dz)
                        if distance < bestDistance then
                            bestDistance = distance
                            animals = rootPart
                        end
                    end
                end
                if radius and bestDistance > radius then
                    return nil, bestDistance
                end
                return animals, bestDistance
            end
            MVPVenixCarry.updateMovement = function(self, deltaTime)
                local character = LP.Character
                if not character then
                    return
                end
                local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if not humanoidRootPart or not humanoid or humanoid.Health <= 0 then
                    return
                end
                local speed = self:getActiveSpeed()
                local moveDirection = humanoid.MoveDirection
                local moving = moveDirection.Magnitude > 0.1
                local unit = nil
                if moving then
                    if not self._rayParams then
                        self._rayParams = _RayParams_new()
                        self._rayParams.FilterType = Enum.RaycastFilterType.Exclude
                        self._rayFilter = {}
                        self._rayFilterTime = 0
                    end
                    local now = _tick()
                    if now - self._rayFilterTime > 1 then
                        self._rayFilterTime = now
                        local rayFilter = self._rayFilter
                        while #rayFilter > 0 do
                            rayFilter[#rayFilter] = nil
                        end
                        rayFilter[1] = character
                        local plist = _GetPlayersCached()
                        for i = 1, #plist do
                            local p = plist[i]
                            if p.Character then
                                rayFilter[#rayFilter + 1] = p.Character
                            end
                        end
                        self._rayParams.FilterDescendantsInstances = rayFilter
                    else
                        local rayFilter = self._rayFilter
                        local found = false
                        for i = 1, #rayFilter do
                            if rayFilter[i] == character then
                                found = true
                                break
                            end
                        end
                        if not found then
                            rayFilter[1] = character
                            self._rayParams.FilterDescendantsInstances = rayFilter
                        end
                    end
                    local unit2 = _V3new(moveDirection.X, 0, moveDirection.Z).Unit
                    local rayParams = self._rayParams
                    local hit =
                        Workspace:Raycast(humanoidRootPart.Position + _V3new(0, 1, 0), unit2 * 2.5, rayParams)
                    local canCollide = hit and hit.Instance and hit.Instance.CanCollide
                    unit = nil
                    if canCollide then
                        local nf = _V3new(hit.Normal.X, 0, hit.Normal.Z)
                        unit = nil
                        if nf.Magnitude > 0.7 then
                            unit = nf.Unit
                        end
                    end
                end
                local hVelocity =
                    _V3new(humanoidRootPart.AssemblyLinearVelocity.X, 0, humanoidRootPart.AssemblyLinearVelocity.Z)
                local blocked = unit ~= nil or moving and hVelocity.Magnitude < 2
                if blocked then
                    for _, child in ipairs(character:GetChildren()) do
                        if child:IsA("Model") then
                            for _, descendant in ipairs(child:GetDescendants()) do
                                if descendant:IsA("BasePart") and descendant.CanCollide then
                                    descendant.CanCollide = false
                                end
                            end
                        end
                    end
                    for _, name in ipairs({
                        "Carrying",
                        "IsCarrying",
                        "Grabbed",
                        "Holding",
                        "StealHold",
                        "HasGrab",
                    }) do
                        local instance = character:FindFirstChild(name)
                        if
                            instance
                            and instance:IsA("ObjectValue")
                            and instance.Value
                            and instance.Value:IsA("Model")
                        then
                            for _, descendant in ipairs(instance.Value:GetDescendants()) do
                                if descendant:IsA("BasePart") and descendant.CanCollide then
                                    descendant.CanCollide = false
                                end
                            end
                        end
                    end
                end
                local state = humanoid:GetState()
                if
                    not (
                        state == Enum.HumanoidStateType.Physics
                        or state == Enum.HumanoidStateType.Ragdoll
                        or state == Enum.HumanoidStateType.FallingDown
                        or self._dropInProgress
                        or self._batAimbotToggled
                    )
                then
                    if not MVPVenixCarry._lvBoost or MVPVenixCarry._lvBoost.Parent ~= humanoidRootPart then
                        setupLV(humanoidRootPart)
                    end
                    local lvBoost = MVPVenixCarry._lvBoost
                    if lvBoost then
                        if not lvBoost.Enabled then
                            lvBoost.Enabled = true
                        end
                        if 0.1 < moveDirection.Magnitude then
                            local unit2 = _V3new(moveDirection.X, 0, moveDirection.Z).Unit
                            if unit then
                                local wanted = unit2 * speed
                                local along = wanted - unit * wanted:Dot(unit)
                                if along.Magnitude < 0.5 then
                                    lvBoost.PlaneVelocity = Vector2.zero
                                else
                                    lvBoost.PlaneVelocity = Vector2.new(along.X, along.Z)
                                end
                            else
                                lvBoost.PlaneVelocity = Vector2.new(unit2.X * speed, unit2.Z * speed)
                            end
                        else
                            lvBoost.PlaneVelocity = Vector2.zero
                        end
                        if blocked then
                            self._blockedTime = self._blockedTime + (deltaTime or 0.016)
                        else
                            self._blockedTime = 0
                        end
                        if self._blockedTime > 0.35 then
                            if lvBoost.MaxForce ~= self._freeForce then
                                lvBoost.MaxForce = self._freeForce
                            end
                        elseif lvBoost.MaxForce ~= self._maxForce then
                            lvBoost.MaxForce = self._maxForce
                        end
                    end
                elseif MVPVenixCarry._lvBoost then
                    MVPVenixCarry._lvBoost.PlaneVelocity = Vector2.zero
                    if MVPVenixCarry._lvBoost.Enabled then
                        MVPVenixCarry._lvBoost.Enabled = false
                    end
                end
            end
            MVPVenixCarry.start = function(deltaTime236)
                if deltaTime236._heartbeatConn then
                    return
                end
                deltaTime236._heartbeatConn = RunService.Heartbeat:Connect(function(deltaTime)
                    if _mySession ~= _G.RivalHubSession then deltaTime236:stop(); return end
                    deltaTime236.normalSpeed = NS
                    deltaTime236.carrySpeed = CS
                    deltaTime236.laggerSpeed = LAGGER_SPEED
                    deltaTime236.laggerCarrySpeed = LAGGER_CARRY_SPEED
                    deltaTime236.speedToggled = speedMode
                    deltaTime236.laggerMode = laggerCarryToggled and 2 or (laggerToggled and 1 or 0)
                    deltaTime236._state = {autoLeftEnabled = autoLeftEnabled, autoRightEnabled = autoRightEnabled}
                    deltaTime236._dropInProgress = dropActive or _G.IsDropping or autoLeftEnabled or autoRightEnabled
                    deltaTime236._batAimbotToggled = autoBatEnabled or TPBatState.enabled
                        or (_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2())
                    deltaTime236:updateMovement(deltaTime)
                end)
                if deltaTime236.softStealEnabled then
                    deltaTime236:startSoftStealScanner()
                end
                print("[CarrySystem] Activado")
            end
            MVPVenixCarry.stop = function(self)
                if self._heartbeatConn then
                    self._heartbeatConn:Disconnect()
                    self._heartbeatConn = nil
                end
                self:stopSoftStealScanner()
                destroyLV()
                self.softStealLatched = false
                print("[CarrySystem] Desactivado")
            end
        end
    MVPVenixCarry.setNormalSpeed = function(self, value)
        self.normalSpeed = _clamp(value, 1, 500)
    end
    MVPVenixCarry.setCarrySpeed = function(self, value)
        self.carrySpeed = _clamp(value, 1, 500)
    end
    MVPVenixCarry.setLaggerSpeed = function(self, value)
        self.laggerSpeed = _clamp(value, 0.1, 500)
    end
    MVPVenixCarry.setLaggerCarrySpeed = function(self, value)
        self.laggerCarrySpeed = _clamp(value, 0.1, 500)
    end
    MVPVenixCarry.setSoftStealSpeed = function(self, value)
        self.softStealSpeed = _clamp(value, 1, 500)
    end
    MVPVenixCarry.setSoftStealRadius = function(self, value)
        self.softStealRadius = _clamp(value, 1, 200)
    end
    MVPVenixCarry.toggleCarryMode = function(self)
        self.speedToggled = not self.speedToggled
    end
    MVPVenixCarry.setLaggerMode = function(self, mode)
        if mode == 0 then
            self.laggerMode = 0
        elseif mode == 1 then
            self.laggerMode = 1
        elseif mode == 2 then
            self.laggerMode = 2
        end
    end
    MVPVenixCarry.toggleLaggerMode = function(self)
        if self.laggerMode == 0 then
            self.laggerMode = 1
        elseif self.laggerMode == 1 then
            self.laggerMode = 2
        else
            self.laggerMode = 0
        end
    end
    MVPVenixCarry.setSoftStealEnabled = function(self, softStealEnabled)
        self.softStealEnabled = softStealEnabled
        if softStealEnabled then
            self:startSoftStealScanner()
        else
            self:stopSoftStealScanner()
            self.softStealLatched = false
        end
    end
    MVPVenixCarry.toggleSoftSteal = function(self)
        self:setSoftStealEnabled(not self.softStealEnabled)
    end
    MVPVenixCarry.isRunning = function(self)
        return self._heartbeatConn ~= nil
    end
    MVPVenixCarry.getCurrentSpeed = function(self)
        return self:getActiveSpeed()
    end

ANIM_PACKS = {
    ["Zombie"] = { idle1="rbxassetid://616158929", idle2="rbxassetid://616160636", walk="rbxassetid://616168032", run="rbxassetid://616163682", jump="rbxassetid://616161997", fall="rbxassetid://616157476", climb="rbxassetid://616156119", swim="rbxassetid://616165109", swimidle="rbxassetid://616166655" },
    ["Ninja"] = { idle1="rbxassetid://656117400", idle2="rbxassetid://656117400", walk="rbxassetid://656121766", run="rbxassetid://656118852", jump="rbxassetid://656117878", fall="rbxassetid://656115606", climb="rbxassetid://656114359", swim="rbxassetid://656117400", swimidle="rbxassetid://656117400" },
    ["Knight"] = { idle1="rbxassetid://657595757", idle2="rbxassetid://657595757", walk="rbxassetid://657552124", run="rbxassetid://657564596", jump="rbxassetid://658409194", fall="rbxassetid://657600338", climb="rbxassetid://658360781", swim="rbxassetid://657595757", swimidle="rbxassetid://657595757" },
    ["Elder"] = { idle1="rbxassetid://845397899", idle2="rbxassetid://845397899", walk="rbxassetid://845403856", run="rbxassetid://845386501", jump="rbxassetid://845398858", fall="rbxassetid://845397673", climb="rbxassetid://845392038", swim="rbxassetid://845397899", swimidle="rbxassetid://845397899" },
    ["Levitate"] = { idle1="rbxassetid://616006778", idle2="rbxassetid://616006778", walk="rbxassetid://616013216", run="rbxassetid://616013216", jump="rbxassetid://616008936", fall="rbxassetid://616005863", climb="rbxassetid://616003713", swim="rbxassetid://616006778", swimidle="rbxassetid://616006778" },
    ["Astronaut"] = { idle1="rbxassetid://891621366", idle2="rbxassetid://891621366", walk="rbxassetid://891636393", run="rbxassetid://891636393", jump="rbxassetid://891627522", fall="rbxassetid://891617961", climb="rbxassetid://891609353", swim="rbxassetid://891621366", swimidle="rbxassetid://891621366" },
    ["Pirate"] = { idle1="rbxassetid://750781874", idle2="rbxassetid://750781874", walk="rbxassetid://750785693", run="rbxassetid://750783738", jump="rbxassetid://750782230", fall="rbxassetid://750780242", climb="rbxassetid://750779899", swim="rbxassetid://750781874", swimidle="rbxassetid://750781874" },
    ["Toy"] = { idle1="rbxassetid://782841498", idle2="rbxassetid://782841498", walk="rbxassetid://782843345", run="rbxassetid://782842708", jump="rbxassetid://782847020", fall="rbxassetid://782846423", climb="rbxassetid://782843869", swim="rbxassetid://782841498", swimidle="rbxassetid://782841498" },
    ["Vampire"] = { idle1="rbxassetid://1083445855", idle2="rbxassetid://1083445855", walk="rbxassetid://1083473930", run="rbxassetid://1083462077", jump="rbxassetid://1083455352", fall="rbxassetid://1083443587", climb="rbxassetid://1083439238", swim="rbxassetid://1083445855", swimidle="rbxassetid://1083445855" },
    ["Werewolf"] = { idle1="rbxassetid://1083195517", idle2="rbxassetid://1083195517", walk="rbxassetid://1083178339", run="rbxassetid://1083216690", jump="rbxassetid://1083218792", fall="rbxassetid://1083189019", climb="rbxassetid://1083182000", swim="rbxassetid://1083195517", swimidle="rbxassetid://1083195517" },
    ["Rthro"] = { idle1="rbxassetid://2510196951", idle2="rbxassetid://2510196951", walk="rbxassetid://2510202577", run="rbxassetid://2510198475", jump="rbxassetid://2510197830", fall="rbxassetid://2510195892", climb="rbxassetid://2510192778", swim="rbxassetid://2510196951", swimidle="rbxassetid://2510196951" },
    ["Stylish"] = { idle1="rbxassetid://616136790", idle2="rbxassetid://616136790", walk="rbxassetid://616146177", run="rbxassetid://616140816", jump="rbxassetid://616139451", fall="rbxassetid://616134815", climb="rbxassetid://616133594", swim="rbxassetid://616136790", swimidle="rbxassetid://616136790" },
}

ANIM_PACK_ORDER = {{"Off", "Off"}, {"Zombie", "Zombie"}, {"Ninja", "Ninja"}, {"Knight", "Knight"}, {"Elder", "Elder"}, {"Levitate", "Levitate"}, {"Astronaut", "Astronaut"}, {"Pirate", "Pirate"}, {"Toy", "Toy"}, {"Vampire", "Vampire"}, {"Werewolf", "Werewolf"}, {"Rthro", "Rthro"}, {"Stylish", "Stylish"}}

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
    if packName == "Off" then
        if originalTryardAnims and LP.Character then
            local animate = LP.Character:FindFirstChild("Animate")
            if animate then
                local function s(obj,id) if obj then obj.AnimationId = id end end
                s(animate.idle and animate.idle.Animation1, originalTryardAnims.idle1)
                s(animate.idle and animate.idle.Animation2, originalTryardAnims.idle2)
                s(animate.walk and animate.walk.WalkAnim, originalTryardAnims.walk)
                s(animate.run  and animate.run.RunAnim,   originalTryardAnims.run)
                s(animate.jump and animate.jump.JumpAnim, originalTryardAnims.jump)
                s(animate.fall and animate.fall.FallAnim, originalTryardAnims.fall)
                s(animate.climb and animate.climb.ClimbAnim, originalTryardAnims.climb)
                s(animate.swim and animate.swim.Swim, originalTryardAnims.swim)
                s(animate.swimidle and animate.swimidle.SwimIdle, originalTryardAnims.swimidle)
            end
        end
        if tryardHeartbeatConn then tryardHeartbeatConn:Disconnect(); tryardHeartbeatConn = nil end
        return
    end
    local pack = ANIM_PACKS[packName]
    if not pack then return end
    if tryardHeartbeatConn then tryardHeartbeatConn:Disconnect() end
    tryardHeartbeatConn = RunService.Heartbeat:Connect(function()
        local c = LP.Character
        if not c then return end
        local animate = c:FindFirstChild("Animate")
        if not animate then return end
        local function s(obj,id) if obj then obj.AnimationId = id end end
        s(animate.idle and animate.idle.Animation1, pack.idle1)
        s(animate.idle and animate.idle.Animation2, pack.idle2)
        s(animate.walk and animate.walk.WalkAnim, pack.walk)
        s(animate.run  and animate.run.RunAnim,   pack.run)
        s(animate.jump and animate.jump.JumpAnim, pack.jump)
        s(animate.fall and animate.fall.FallAnim, pack.fall)
        s(animate.climb and animate.climb.ClimbAnim, pack.climb)
        s(animate.swim and animate.swim.Swim, pack.swim)
        s(animate.swimidle and animate.swimidle.SwimIdle, pack.swimidle)
    end)
end

local function startAnimPack(packName)
    local char = LP.Character
    if char then
        saveOriginalAnims(char)
        applyAnimPack(packName)
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            for _, track in ipairs(hum:GetPlayingAnimationTracks()) do track:Stop(0) end
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end
    else
        applyAnimPack(packName)
    end
    currentAnimPack = packName
end

local function stopAnimPack()
    currentAnimPack = "Off"
    if animSelectorLabel then animSelectorLabel.Text = "Off" end
    applyAnimPack("Off")
end

DEFAULT_KB = {
    DropBrainrot = {kb = Enum.KeyCode.X, gp = nil},
    AutoLeft     = {kb = Enum.KeyCode.Z, gp = nil},
    AutoRight    = {kb = Enum.KeyCode.C, gp = nil},
    AutoBat      = {kb = Enum.KeyCode.E, gp = nil},
    TPFloor      = {kb = Enum.KeyCode.F, gp = nil},
    GuiHide      = {kb = Enum.KeyCode.LeftControl, gp = nil},
    CarryToggle  = {kb = Enum.KeyCode.Q, gp = nil},
    LaggerMode   = {kb = Enum.KeyCode.R, gp = nil},
    BatV2        = {kb = Enum.KeyCode.V, gp = nil},
    Float        = {kb = Enum.KeyCode.B, gp = nil},
    InstaReset   = {kb = Enum.KeyCode.G, gp = nil},
}

KB = {
    DropBrainrot = {kb = DEFAULT_KB.DropBrainrot.kb, gp = DEFAULT_KB.DropBrainrot.gp},
    AutoLeft     = {kb = DEFAULT_KB.AutoLeft.kb, gp = DEFAULT_KB.AutoLeft.gp},
    AutoRight    = {kb = DEFAULT_KB.AutoRight.kb, gp = DEFAULT_KB.AutoRight.gp},
    AutoBat      = {kb = DEFAULT_KB.AutoBat.kb, gp = DEFAULT_KB.AutoBat.gp},
    TPFloor      = {kb = DEFAULT_KB.TPFloor.kb, gp = DEFAULT_KB.TPFloor.gp},
    GuiHide      = {kb = DEFAULT_KB.GuiHide.kb, gp = DEFAULT_KB.GuiHide.gp},
    CarryToggle  = {kb = DEFAULT_KB.CarryToggle.kb, gp = DEFAULT_KB.CarryToggle.gp},
    LaggerMode   = {kb = DEFAULT_KB.LaggerMode.kb, gp = DEFAULT_KB.LaggerMode.gp},
    BatV2        = {kb = DEFAULT_KB.BatV2.kb, gp = DEFAULT_KB.BatV2.gp},
    Float        = {kb = DEFAULT_KB.Float.kb, gp = DEFAULT_KB.Float.gp},
    InstaReset   = {kb = DEFAULT_KB.InstaReset.kb, gp = DEFAULT_KB.InstaReset.gp},
}

local resetCooldown = false
local resetThread = nil
local currentResetChar = nil
local resetSuccessful = false
local stopResetSequence = false
local cameraLocked = false
local lockedCameraCFrame = nil

local function instaResetFast()
    if resetCooldown then return end
    resetCooldown = true
    resetSuccessful = false
    stopResetSequence = false
    cameraLocked = false

    local character = LP.Character
    if not character then resetCooldown = false return end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then resetCooldown = false return end

    local camera = workspace.CurrentCamera
    if camera then
        lockedCameraCFrame = camera.CFrame
        cameraLocked = true
        camera.CFrame = lockedCameraCFrame
    end

    currentResetChar = character
    local isRespawning = false

    resetThread = task.spawn(function()
        local attempts = 0
        local maxAttempts = 40
        local originalHipHeight = humanoid.HipHeight

        while character and character.Parent and humanoid and humanoid.Health > 0 and not isRespawning and not stopResetSequence do
            if LP.Character ~= character then
                isRespawning = true
                break
            end

            pcall(function()
                humanoid.HipHeight = 1e30
                humanoid.AutoRotate = true

                local rootPart = character:FindFirstChild("HumanoidRootPart")
                if rootPart then
                    rootPart.CanCollide = false
                end

                for _, part in ipairs(character:GetChildren()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.CanCollide = false
                    end
                end
            end)

            if not character or not character.Parent or not humanoid or humanoid.Health <= 0 or LP.Character ~= character then
                resetSuccessful = true
                break
            end

            attempts = attempts + 1
            if attempts >= maxAttempts then break end
            task.wait(0.05)
        end

        if not resetSuccessful then
            if character and character.Parent and humanoid and humanoid.Health > 0 and not isRespawning then
                pcall(function()
                    humanoid.Health = 0
                end)
                task.wait(0.1)
                if not character.Parent or humanoid.Health <= 0 then
                    resetSuccessful = true
                end
            end
        end

        if not resetSuccessful and character and character.Parent and humanoid then
            pcall(function()
                humanoid.HipHeight = originalHipHeight
                local rootPart = character:FindFirstChild("HumanoidRootPart")
                if rootPart then
                    rootPart.CanCollide = true
                end
                for _, part in ipairs(character:GetChildren()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.CanCollide = true
                    end
                end
            end)
        end

        cameraLocked = false
        resetCooldown = false
        resetThread = nil
        currentResetChar = nil
        stopResetSequence = false
    end)
end

function instaReset()
    instaResetFast()
end

LP.CharacterAdded:Connect(function()
    stopResetSequence = true
    if resetThread then
        task.cancel(resetThread)
        resetThread = nil
    end
    resetCooldown = false
    currentResetChar = nil
    cameraLocked = false
end)

task.spawn(function()
    local camera = workspace.CurrentCamera
    while true do
        task.wait(0.016)
        if cameraLocked and lockedCameraCFrame and camera then
            camera.CFrame = lockedCameraCFrame
        end
    end
end)

_isResetting = false
_lastSavedJSON = nil
_isLoading = false

CONFIG = {
    AUTO_STEAL_ENABLED = false,
    STEAL_RANGE = 61,
    HOLD_MIN = 0.05,
    HOLD_MAX = 0.15,
    ENTRY_DELAY = 0.1,
    COOLDOWN = 0.2,
    PRIME_RANGE = 60,
}

local plots = workspace:FindFirstChild("Plots")
local stealConnection = nil

local Steal = {
    AutoStealEnabled = false,
    StealRadius = CONFIG.STEAL_RANGE,
    StealDuration = 1.3,
    StealDelay = 0.25,
    Data = {}
}

local isStealing = false
local autoStealMode = "75"
local autoStealVariant = 1
local autoStealGeneration = 0
autoStealStartedAt = 0
autoStealLastActivity = _tick()
autoStealSupervisorConn = nil
SunburnSource.AUTO_STEAL_VARIANT_NAMES = {"75", "80", "85", "90", "V3", "Semi"}
local function setAutoStealMode(mode)
    autoStealVariant = 1
    if mode == "V2" then mode = "80" elseif mode == "V1" then mode = "75" end
    for i, name in ipairs(SunburnSource.AUTO_STEAL_VARIANT_NAMES) do
        if name == tostring(mode) then autoStealVariant = i; break end
    end
    autoStealMode = SunburnSource.AUTO_STEAL_VARIANT_NAMES[autoStealVariant]
end
local function getAutoStealDuration()
    local factors = {0.75, 0.80, 0.85, 0.90, 1, 1}
    return Steal.StealDuration * factors[autoStealVariant]
end
local autoGrabSetDelayRadius = 9
local autoGrabStopTime = 0.96
local autoGrabStopEnabled = true

local _plotsCache = nil
local _plotsCacheTime = 0
local function getPlotsRoot()
    local now = _tick()
    if _plotsCache and now - _plotsCacheTime < 2 and _plotsCache.Parent then
        return _plotsCache
    end
    _plotsCache = workspace:FindFirstChild("Plots")
    _plotsCacheTime = now
    return _plotsCache
end

local function isMyPlotByName(plotName)
    local plotsRoot = getPlotsRoot()
    if not plotsRoot then return false end
    local plot = plotsRoot:FindFirstChild(plotName)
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

local function findNearestPrompt()
    local char = LP.Character
    if not char then return nil, nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil, nil end
    local plotsRoot = getPlotsRoot()
    if not plotsRoot then return nil, nil end
    local nearestPrompt, nearestDist, nearestName = nil, _huge, nil
    local rpos = root.Position
    for _, plot in ipairs(plotsRoot:GetChildren()) do
        if isMyPlotByName(plot.Name) then continue end
        local pods = plot:FindFirstChild("AnimalPodiums")
        if not pods then continue end
        for _, pod in ipairs(pods:GetChildren()) do
            pcall(function()
                local base = pod:FindFirstChild("Base")
                local spawn = base and base:FindFirstChild("Spawn")
                if spawn then
                    local sp = spawn.Position
                    local dx = sp.X - rpos.X
                    local dy = sp.Y - rpos.Y
                    local dz = sp.Z - rpos.Z
                    local dist = _sqrt(dx*dx + dy*dy + dz*dz)
                    if dist < nearestDist and dist <= Steal.StealRadius then
                        local att = spawn:FindFirstChild("PromptAttachment")
                        if att then
                            for _, child in ipairs(att:GetChildren()) do
                                if child:IsA("ProximityPrompt") and child.ActionText and child.ActionText:find("Steal") then
                                    nearestPrompt = child
                                    nearestDist = dist
                                    nearestName = pod.Name
                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
    return nearestPrompt, nearestName
end

local function executeSteal(prompt, podName)
    if isStealing or not prompt or not prompt.Parent then return end
    for old in pairs(Steal.Data) do if not old.Parent then Steal.Data[old] = nil end end
    local data = Steal.Data[prompt]
    if not data then
        data = {hold = {}, trigger = {}, ready = true}
        Steal.Data[prompt] = data
        pcall(function()
            if type(getconnections) ~= "function" then return end
            for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                if c.Function then table.insert(data.hold, c.Function) end
            end
            for _, c in ipairs(getconnections(prompt.Triggered)) do
                if c.Function then table.insert(data.trigger, c.Function) end
            end
        end)
    end
    if not data.ready then return end
    local generation = autoStealGeneration
    data.ready = false
    isStealing = true
    autoStealStartedAt = _tick()
    autoStealLastActivity = autoStealStartedAt
    local function active()
        return generation == autoStealGeneration and isStealing and Steal.AutoStealEnabled
            and _mySession == _G.RivalHubSession
    end
    local function distance()
        if not prompt.Parent or not prompt.Parent.Parent then return nil end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return nil end
        local parent = prompt.Parent
        local part = parent:IsA("BasePart") and parent or parent.Parent
        if not part or not part:IsA("BasePart") then return nil end
        return (root.Position - part.Position).Magnitude
    end
    local function valid()
        if not active() then return false end
        local d = distance()
        return d ~= nil and d <= Steal.StealRadius
    end
    task.spawn(function()
        local success, err = pcall(function()
            updateStealProgress(0, "STEALING")
            for _, fn in ipairs(data.hold) do task.spawn(fn) end
            local started = _tick()
            local duration = Steal.StealDuration
            local stopTime = getAutoStealDuration()
            while valid() and _tick() - started < stopTime do
                updateStealProgress((_tick() - started) / duration, "STEALING")
                task.wait()
            end
            if not valid() then return end
            local stopProgress = _clamp(stopTime / duration, 0, 1)
            updateStealProgress(stopProgress, "APPROACH")
            local deadline = _tick() + math.max(2.99 - stopTime - math.max(duration - stopTime, 0), 0.05)
            while valid() do
                local d = distance()
                if d and d <= 9 then break end
                if _tick() >= deadline then return end
                task.wait()
            end
            if not valid() then return end
            local fillStart = _tick()
            local fillDuration = math.max(duration - stopTime, 0.05)
            while valid() do
                local fp = _clamp((_tick() - fillStart) / fillDuration, 0, 1)
                updateStealProgress(stopProgress + fp * (1 - stopProgress), "STEALING")
                if fp >= 1 then break end
                task.wait()
            end
            if not valid() then return end
            for _, fn in ipairs(data.trigger) do task.spawn(fn) end
            local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
            if remote and remote:IsA("RemoteEvent") and podName then pcall(function() remote:FireServer(podName) end) end
            if #data.trigger == 0 then
                if type(fireproximityprompt) == "function" then pcall(fireproximityprompt, prompt)
                else pcall(function() prompt:InputHoldBegin(); prompt:InputHoldEnd() end) end
            end
            updateStealProgress(1, "COMPLETE")
            task.wait(0.12)
        end)
        data.ready = true
        if generation == autoStealGeneration then
            isStealing = false
            autoStealStartedAt = 0
            autoStealLastActivity = _tick()
            updateStealProgress(0, "READY")
        end
        if not success then warn("[SUNBURN Auto Steal] " .. tostring(err)) end
    end)
end
function startAutoSteal()
    Steal.StealRadius = autoStealVariant == 6 and 10 or CONFIG.STEAL_RANGE
    Steal.AutoStealEnabled = true
    CONFIG.AUTO_STEAL_ENABLED = true
    autoStealLastActivity = _tick()

    if stealConnection and not stealConnection.Connected then
        stealConnection = nil
    end
    if stealConnection then return true end

    stealConnection = RunService.Heartbeat:Connect(function()
        if _mySession ~= _G.RivalHubSession then
            stopAutoSteal()
            return
        end
        if not CONFIG.AUTO_STEAL_ENABLED then return end

        if not Steal.AutoStealEnabled then
            Steal.AutoStealEnabled = true
        end

        if isStealing then
            if autoStealStartedAt > 0 and (_tick() - autoStealStartedAt) > 6 then
                autoStealGeneration = autoStealGeneration + 1
                isStealing = false
                autoStealStartedAt = 0
                for _, data in pairs(Steal.Data) do
                    data.ready = true
                end
                updateStealProgress(0, "READY")
            end
            return
        end

        local p, name = findNearestPrompt()
        if p then
            autoStealLastActivity = _tick()
            executeSteal(p, name)
        end
    end)
    return true
end

function stopAutoSteal()
    autoStealGeneration = autoStealGeneration + 1
    if stealConnection then
        pcall(function() stealConnection:Disconnect() end)
        stealConnection = nil
    end
    isStealing = false
    autoStealStartedAt = 0
    autoStealLastActivity = _tick()
    Steal.AutoStealEnabled = false
    CONFIG.AUTO_STEAL_ENABLED = false
    for _, data in pairs(Steal.Data) do data.ready = true end
    updateStealProgress(0, "READY")
end

if autoStealSupervisorConn then
    pcall(function() autoStealSupervisorConn:Disconnect() end)
end
autoStealSupervisorElapsed = 0
do
    autoStealSupervisorConn = RunService.Heartbeat:Connect(function(dt)
        if _mySession ~= _G.RivalHubSession then
            if autoStealSupervisorConn then
                pcall(function() autoStealSupervisorConn:Disconnect() end)
                autoStealSupervisorConn = nil
            end
            return
        end

        autoStealSupervisorElapsed = autoStealSupervisorElapsed + dt
        if autoStealSupervisorElapsed < 0.5 then return end
        autoStealSupervisorElapsed = 0

        if CONFIG.AUTO_STEAL_ENABLED then
            local alive = stealConnection and stealConnection.Connected
            if not alive or not Steal.AutoStealEnabled then
                pcall(startAutoSteal)
            elseif isStealing and autoStealStartedAt > 0 and (_tick() - autoStealStartedAt) > 6 then
                autoStealGeneration = autoStealGeneration + 1
                isStealing = false
                autoStealStartedAt = 0
                for _, data in pairs(Steal.Data) do
                    data.ready = true
                end
                updateStealProgress(0, "READY")
            end
        end
    end)
end

medusaDebounce = false
medusaLastUsed = 0
dropActive = false
lastDropTime = 0
lastMoveDir = _V3new(0,0,0)
origFOV = nil
fovEnabled = false
fovValue = 70
customFovConn = nil

_anyKeyListening = false
_aimbotConn = nil
_prevAutoRotate = nil
tpBatConn = nil
tpBatPrevAutoRotate = nil
tpBatHitCD = false
TP_BAT_SWING_CD = 0.08

enemySpeedConn = nil
movementLoop = nil
steppedConn = nil
alConn = nil
arConn = nil
infJumpConn = nil
stretchConn = nil
stretchFovConn = nil
antiLagDescConn = nil
medusaResetConns = {}
dropConnections = {}
enemySpeedLabels = {}
Conns = {autoSteal = nil, batCounter = nil, anchor = {}, progress = nil, autoLeft = nil, autoRight = nil}
keyButtonRefs = {}
progressFill = nil
progressPct = nil
progressStatus = nil
progressTween = nil
pbFrame = nil
stealHud = {value = 0, state = "READY", statsText = "-- FPS  ·  PING: -- MS"}
speedLabel = nil
modeValLbl = nil
normalBox, carryBox, laggerBox, lagger2Box, radInput, batSpeedBox, uiScaleBox = nil, nil, nil, nil, nil, nil, nil
modeSelectBtn, dropModeBtnRef = nil, nil
autoBatSetVisual, autoLeftSetVisual, autoRightSetVisual, setBatCounterVisual, setMedusaVisual = nil, nil, nil, nil, nil
setAntiRagVisual, setUnwalkVisual, setAntiLagVisual, setLockUIVisual, setInstaGrab = nil, nil, nil, nil, nil
infJumpSetVisual = nil
infJumpModeBtn = nil
autoStealModeBtn = nil
setAntiDieVisual = nil
setAntiBatVisual = nil
setAntiFlingVisual = nil
setESPVIsual = nil
setESPLineVisual = nil
mobSetAutoBat, mobSetAutoLeft, mobSetAutoRight, mobSetDropBR, mobSetTpDown, mobSetCarry, mobSetLagger1, mobSetLagger2, mobSetBatV2, mobSetFloat = nil, nil, nil, nil, nil, nil, nil, nil, nil, nil

--=========================================================
--  FLOAT LOGIC
--=========================================================
do
    local old = rawget(_G, "__RivalHubFloat")
    if type(old) == "table" then
        local wasOn = old.running == true or old.conn ~= nil
        old.running = false
        old.cycleToken = (old.cycleToken or 0) + 1
        if old.thread then pcall(task.cancel, old.thread); old.thread = nil end
        if old.conn then pcall(function() old.conn:Disconnect() end); old.conn = nil end
        if wasOn and type(old.groundTP) == "function" then pcall(old.groundTP) end
    end
end

_G.__RivalHubFloat = {
    RISE = 17, RATE = 55, CYCLE = 2.5, PAUSE = 0.5, SAMPLE = 0.08, PIT_MARGIN = 15,
    conn = nil, thread = nil, running = false, locked = false,
    targetY = nil, baseY = nil, baseGround = nil,
    safeValid = false, safeX = 0, safeZ = 0, safeY = 0,
    cycleToken = 0, _params = nil,
}

function _G.__RivalHubFloat.getHRP()
    local c = LP.Character
    if not c then return nil, nil end
    return c:FindFirstChild("HumanoidRootPart"), c:FindFirstChildOfClass("Humanoid")
end
function _G.__RivalHubFloat.arm()
    if _G.__CrystalAntiDieSource then pcall(_G.__CrystalAntiDieSource, "float", true) end
end
function _G.__RivalHubFloat.release()
    if _G.__CrystalAntiDieSource then pcall(_G.__CrystalAntiDieSource, "float", false) end
end
function _G.__RivalHubFloat.findGround(char, hrp)
    local FLOAT = _G.__RivalHubFloat
    local params = FLOAT._params
    if not params then
        params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.IgnoreWater = true
        pcall(function() params.RespectCanCollide = true end)
        FLOAT._params = params
    end
    local filter = { char }
    local plist = Players:GetPlayers()
    for i = 1, #plist do
        local plr = plist[i]
        if plr ~= LP and plr.Character then filter[#filter + 1] = plr.Character end
    end
    local half = hrp.Size.Y * 0.5
    if half <= 0 then half = 1 end
    local origin = hrp.Position
    local startY = origin.Y - half - 0.1
    for _ = 1, 6 do
        params.FilterDescendantsInstances = filter
        local res = Workspace:Raycast(Vector3.new(origin.X, startY, origin.Z), Vector3.new(0, -1000, 0), params)
        if not res then return nil, half end
        local part = res.Instance
        if part and part:IsA("BasePart") and part.CanCollide then
            local model = part:FindFirstAncestorOfClass("Model")
            if not (model and model:FindFirstChildOfClass("Humanoid")) then
                return res.Position.Y, half
            end
        end
        if part then filter[#filter + 1] = part end
        startY = res.Position.Y - 0.05
    end
    return nil, half
end
function _G.__RivalHubFloat.isSafeGround(g)
    local FLOAT = _G.__RivalHubFloat
    if not g then return false end
    if FLOAT.baseGround and g < FLOAT.baseGround - FLOAT.PIT_MARGIN then return false end
    return true
end
function _G.__RivalHubFloat.groundTP()
    local FLOAT = _G.__RivalHubFloat
    local char = LP.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 then return end
    local pos = hrp.Position
    local x, z = pos.X, pos.Z
    local groundY, half
    pcall(function() groundY, half = FLOAT.findGround(char, hrp) end)
    local relocated = false
    if not FLOAT.isSafeGround(groundY) and FLOAT.safeValid then
        x, z, groundY = FLOAT.safeX, FLOAT.safeZ, FLOAT.safeY
        relocated = true
    end
    local targetY
    if groundY then
        half = half or math.max(hrp.Size.Y * 0.5, 1)
        local off = half * 3
        if hum.RigType ~= Enum.HumanoidRigType.R6 then
            off = half + (hum.HipHeight or (half * 2))
        end
        if off ~= off or off < 1 or off > 12 then off = half * 3 end
        targetY = groundY + off + 0.15
    elseif FLOAT.baseY then
        targetY = FLOAT.baseY
    end
    if targetY and targetY == targetY and targetY > -400 then
        pcall(function()
            if not relocated and pos.Y - targetY < 0.5 then
                hrp.AssemblyLinearVelocity = Vector3.zero
                return
            end
            hrp.CFrame = CFrame.new(x, targetY, z) * hrp.CFrame.Rotation
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
        end)
    end
end
function _G.__RivalHubFloat.startLoop()
    local FLOAT = _G.__RivalHubFloat
    if FLOAT.conn then return end
    FLOAT.locked = false
    FLOAT.targetY = nil
    local char0 = LP.Character
    local root0 = char0 and char0:FindFirstChild("HumanoidRootPart")
    local hum0 = char0 and char0:FindFirstChildOfClass("Humanoid")
    if hum0 then pcall(function() hum0:ChangeState(Enum.HumanoidStateType.Freefall) end) end
    FLOAT.safeValid = false
    FLOAT.baseGround = nil
    if char0 and root0 then
        local ok, g = pcall(FLOAT.findGround, char0, root0)
        if ok and g then
            FLOAT.baseGround = g
            FLOAT.safeX, FLOAT.safeZ, FLOAT.safeY = root0.Position.X, root0.Position.Z, g
            FLOAT.safeValid = true
        end
    end
    local cChar, cRoot, cHum = nil, nil, nil
    local sampleT = 0
    FLOAT.conn = RunService.Heartbeat:Connect(function(dt)
        local char = LP.Character
        if char ~= cChar or not cRoot or not cRoot.Parent then
            cChar = char
            cRoot = char and char:FindFirstChild("HumanoidRootPart") or nil
            cHum  = char and char:FindFirstChildOfClass("Humanoid") or nil
        end
        if not cRoot or not cHum or cHum.Health <= 0 then return end
        local cf  = cRoot.CFrame
        local pos = cf.Position
        local vel = cRoot.AssemblyLinearVelocity
        sampleT = sampleT + dt
        if sampleT >= FLOAT.SAMPLE then
            sampleT = 0
            local ok, g = pcall(FLOAT.findGround, cChar, cRoot)
            if ok and FLOAT.isSafeGround(g) then
                FLOAT.safeX, FLOAT.safeZ, FLOAT.safeY = pos.X, pos.Z, g
                FLOAT.safeValid = true
            elseif ok and FLOAT.safeValid then
                pos = Vector3.new(FLOAT.safeX, pos.Y, FLOAT.safeZ)
                vel = Vector3.new(0, vel.Y, 0)
            end
        end
        if not FLOAT.targetY then
            FLOAT.baseY   = pos.Y
            FLOAT.targetY = pos.Y + FLOAT.RISE
        end
        local y = FLOAT.targetY
        if not FLOAT.locked then
            y = math.min(pos.Y + FLOAT.RATE * dt, FLOAT.targetY)
            if y >= FLOAT.targetY then FLOAT.locked = true end
        end
        cRoot.CFrame = CFrame.new(pos.X, y, pos.Z) * cf.Rotation
        cRoot.AssemblyLinearVelocity = Vector3.new(vel.X, 0, vel.Z)
    end)
end
function _G.__RivalHubFloat.stopLoop(tpDown)
    local FLOAT = _G.__RivalHubFloat
    if FLOAT.conn then
        pcall(function() FLOAT.conn:Disconnect() end)
        FLOAT.conn = nil
    end
    if tpDown then pcall(FLOAT.groundTP) end
end
function _G.__RivalHubFloat.waitGrounded(timeout)
    local FLOAT = _G.__RivalHubFloat
    local deadline = os.clock() + (timeout or 3)
    while os.clock() < deadline do
        if not FLOAT.running then return end
        local hrp, hum = FLOAT.getHRP()
        if not hrp or not hum then return end
        if hum.Health <= 0 then return end
        if hum.FloorMaterial ~= Enum.Material.Air then task.wait(FLOAT.PAUSE); return end
        RunService.Heartbeat:Wait()
    end
end
function _G.__RivalHubFloat.spawnCycle()
    local FLOAT = _G.__RivalHubFloat
    if FLOAT.thread then pcall(task.cancel, FLOAT.thread); FLOAT.thread = nil end
    FLOAT.cycleToken = FLOAT.cycleToken + 1
    local token = FLOAT.cycleToken
    FLOAT.thread = task.spawn(function()
        while FLOAT.running and FLOAT.cycleToken == token do
            task.wait(FLOAT.CYCLE)
            if not FLOAT.running or FLOAT.cycleToken ~= token then break end
            FLOAT.stopLoop(true)
            FLOAT.waitGrounded(3)
            if not FLOAT.running or FLOAT.cycleToken ~= token then break end
            FLOAT.startLoop()
        end
    end)
end
function _G.__RivalHubFloat.enable()
    local FLOAT = _G.__RivalHubFloat
    if FLOAT.running then return end
    FLOAT.running = true
    FLOAT.arm()
    FLOAT.startLoop()
    FLOAT.spawnCycle()
end
function _G.__RivalHubFloat.disable()
    local FLOAT = _G.__RivalHubFloat
    if not FLOAT.running then return end
    FLOAT.running = false
    FLOAT.cycleToken = FLOAT.cycleToken + 1
    if FLOAT.thread then pcall(task.cancel, FLOAT.thread); FLOAT.thread = nil end
    FLOAT.stopLoop(true)
    FLOAT.safeValid = false
    FLOAT.baseGround = nil
    FLOAT.release()
end
function _G.__RivalHubFloatToggle()
    local F = _G.__RivalHubFloat
    if F.running then F.disable() else F.enable() end
    if mobSetFloat then pcall(mobSetFloat, F.running) end
end
function _G.__RivalHubFloatIsRunning()
    return _G.__RivalHubFloat.running == true
end
--=========================================================
miniBtn, main, gui = nil, nil, nil
MobilePanel = nil
showGui = nil
hideGui = nil
mainUIScale = nil
animSelectorLabel = nil
pbScale = nil
tabButtons = nil
colorSelectorLabel = nil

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

function updateStealProgress(value, state)
    value = _clamp(tonumber(value) or 0, 0, 1)
    state = state or "READY"
    local previous = stealHud.value or 0
    stealHud.value, stealHud.state = value, state
    if progressTween then pcall(function() progressTween:Cancel() end); progressTween = nil end
    if progressFill and progressFill.Parent then
        local size = UDim2.new(value, 0, 1, 0)
        if value <= previous or value >= 1 or not SunUI.effects then
            progressFill.Size = size
        else
            progressTween = TS:Create(progressFill, TweenInfo.new(0.09, Enum.EasingStyle.Linear), {Size = size})
            progressTween:Play()
        end
    end
    if progressPct then progressPct.Text = _floor(value * 100 + 0.5) .. "%" end
    if SunUI.renderSteal then SunUI.renderSteal(value, state) end
end

function resetProgressBar()
    updateStealProgress(0, "READY")
end

local function doTpDown()
    pcall(function()
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local _, yaw = root.CFrame:ToEulerAnglesYXZ()
        root.CFrame = _CFnew(root.Position.X, -7, root.Position.Z) * CFrame.Angles(0, yaw, 0)
        root.AssemblyLinearVelocity = _V3zero
        root.AssemblyAngularVelocity = _V3zero
    end)
end

_G._VynxRunTPDown = doTpDown
_G._VynxTPDownIsAutoOn = function() return false end

local AntiRagdollV1 = {}
AntiRagdollV1.__index = AntiRagdollV1

SunburnSource.BOOST_SPEED = 400
SunburnSource.AR_DEFAULT_SPEED = 16

local stateV1 = {
    active = false,
    isBoosting = false,
    cachedChar = nil,
    ragdollConnections = {},
}

local function disconnectAllV1()
    for _, conn in ipairs(stateV1.ragdollConnections) do
        pcall(function() conn:Disconnect() end)
    end
    stateV1.ragdollConnections = {}
end

local function cacheCharacterV1()
    local char = LP.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return false end
    stateV1.cachedChar = { character = char, humanoid = hum, root = root }
    return true
end

local function isRagdolledV1()
    if not stateV1.cachedChar or not stateV1.cachedChar.humanoid then return false end
    local hum = stateV1.cachedChar.humanoid
    local st = hum:GetState()
    local ragdollStates = {
        [Enum.HumanoidStateType.Physics] = true,
        [Enum.HumanoidStateType.Ragdoll] = true,
        [Enum.HumanoidStateType.FallingDown] = true,
    }
    return ragdollStates[st] or false
end

local function forceExitRagdollV1()
    if not stateV1.cachedChar or not stateV1.cachedChar.humanoid or not stateV1.cachedChar.root then return end
    local hum = stateV1.cachedChar.humanoid
    local root = stateV1.cachedChar.root
    pcall(function()
        LP:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow())
    end)
    for _, descendant in ipairs(stateV1.cachedChar.character:GetDescendants()) do
        if descendant:IsA("BallSocketConstraint") or
           (descendant:IsA("Attachment") and descendant.Name:find("RagdollAttachment")) then
            descendant:Destroy()
        end
    end
    if not stateV1.isBoosting then
        stateV1.isBoosting = true
        hum.WalkSpeed = SunburnSource.BOOST_SPEED
    end
    if hum.Health > 0 then
        hum:ChangeState(Enum.HumanoidStateType.Running)
    end
    root.Anchored = false
end

local function heartbeatLoopV1()
    while stateV1.active do
        task.wait()
        if isRagdolledV1() then
            forceExitRagdollV1()
        elseif stateV1.isBoosting and not isRagdolledV1() then
            stateV1.isBoosting = false
            if stateV1.cachedChar and stateV1.cachedChar.humanoid then
                stateV1.cachedChar.humanoid.WalkSpeed = SunburnSource.AR_DEFAULT_SPEED
            end
        end
    end
end

function AntiRagdollV1.start()
    if stateV1.active then return end
    AntiRagdollV1.stop()
    if not cacheCharacterV1() then
        warn("[AntiRagdollV1] No se pudo cachear el personaje")
        return
    end
    stateV1.active = true
    stateV1.isBoosting = false
    local camConn = RunService.RenderStepped:Connect(function()
        local cam = workspace.CurrentCamera
        if cam and stateV1.cachedChar and stateV1.cachedChar.humanoid then
            cam.CameraSubject = stateV1.cachedChar.humanoid
        end
    end)
    table.insert(stateV1.ragdollConnections, camConn)
    local respawnConn = LP.CharacterAdded:Connect(function()
        stateV1.isBoosting = false
        task.wait(0.5)
        cacheCharacterV1()
    end)
    table.insert(stateV1.ragdollConnections, respawnConn)
    task.spawn(heartbeatLoopV1)
    print("[AntiRagdollV1] Activado")
end

function AntiRagdollV1.stop()
    stateV1.active = false
    if stateV1.isBoosting and stateV1.cachedChar and stateV1.cachedChar.humanoid then
        stateV1.cachedChar.humanoid.WalkSpeed = SunburnSource.AR_DEFAULT_SPEED
    end
    stateV1.isBoosting = false
    disconnectAllV1()
    stateV1.cachedChar = nil
    print("[AntiRagdollV1] Desactivado")
end

function AntiRagdollV1.isRunning() return stateV1.active end

local AntiRagdollV2 = {
    Enabled = false,
    Connection = nil,
    ResetCooldown = 0,
}

local function startAntiRagdollV2()
    if AntiRagdollV2.Connection then return end
    AntiRagdollV2.Enabled = true
    AntiRagdollV2.Connection = RunService.Heartbeat:Connect(function()
        if not AntiRagdollV2.Enabled then return end
        local char = LP.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if not hum or not root then return end
        if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then return end
        local state = hum:GetState()
        local now = _tick()
        if state == Enum.HumanoidStateType.Physics or
           state == Enum.HumanoidStateType.Ragdoll or
           state == Enum.HumanoidStateType.FallingDown then
            if now - AntiRagdollV2.ResetCooldown > 0.15 then
                AntiRagdollV2.ResetCooldown = now
                pcall(function()
                    if hum:GetState() == Enum.HumanoidStateType.GettingUp then return end
                    if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then return end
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

local function stopAntiRagdollV2()
    AntiRagdollV2.Enabled = false
    if AntiRagdollV2.Connection then
        AntiRagdollV2.Connection:Disconnect()
        AntiRagdollV2.Connection = nil
    end
    AntiRagdollV2.ResetCooldown = 0
end

function setAntiRagdollMode(mode)
    if AntiRagdollV1.isRunning() then AntiRagdollV1.stop() end
    if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
    antiRagdollMode = mode
    if mode == "v1" then AntiRagdollV1.start()
    elseif mode == "v2" then startAntiRagdollV2() end
    if _G.updateAntiRagdollUI then _G.updateAntiRagdollUI(mode) end
    saveAllSettings()
end

_antiDieEnabled = false
_antiDieStopped = false
_antiDieSources = { toggle = false, autobat = false }

_antiDie = {
    enabled = false, loop = nil, healthConn = nil, charConn = nil,
    lastHealTime = 0, invincibleUntil = 0,
    config = {
        healthThreshold = 50,
        invincibilityFrames = 0.75,
        fallDamageProtection = false,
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
    _antiDie.lastHealTime = _tick()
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
    _antiDie.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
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
    _antiDie.loop = RunService.Heartbeat:Connect(function()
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
    _antiDie.charConn = LP.CharacterAdded:Connect(function(char)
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
    if _antiDieStopped then return end
    local manual = _antiDieSources.toggle
    _antiDieSetEnabled(manual or _antiDieSources.autobat)
end

_G.__CrystalAntiDieSource = function(source, enabled)
    if _antiDieStopped or _antiDieSources[source] == nil then return end
    _antiDieSources[source] = enabled == true
    _antiDieRefresh()
end

_G.__CrystalAntiDieSet = function(enabled)
    _G.__CrystalAntiDieSource("autobat", enabled)
end

_G.__CrystalAntiDieIsEnabled = function() return _antiDieEnabled end
_G.__CrystalAntiDieStop = function()
    _antiDieStopped = true
    _antiDieSources.toggle = false
    _antiDieSources.autobat = false
    _antiDieSetEnabled(false)
end

function activateOnCharacter(char)
    if not _antiDieEnabled then return end
    _antiDie.AttachHealth(char)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then _antiDie.SuperHeal(hum) end
end

AntiDieModule = {
    enabled = false,
    start = function()
        AntiDieModule.enabled = true
        antiDieEnabled = true
        _antiDieStopped = false
        _G.__CrystalAntiDieSource("toggle", true)
    end,
    stop = function()
        AntiDieModule.enabled = false
        antiDieEnabled = false
        _G.__CrystalAntiDieSource("toggle", false)
    end,
}
_G.AntiDie = AntiDieModule

local AntiBat = { Connection = nil }
SunburnSource.ANTIBAT_RANGE = 4000

function stopAntiBat()
    antiBatEnabled = false
    if AntiBat.Connection then
        AntiBat.Connection:Disconnect()
        AntiBat.Connection = nil
    end
    -- Desactivar source autobat del anti-die cuando se apaga el anti bate
    if _G.__CrystalAntiDieSource then
        pcall(_G.__CrystalAntiDieSource, "autobat", false)
    end
    -- Restaurar estados normales si el anti-die manual no está activo
    pcall(function()
        if _antiDieSources and not _antiDieSources.toggle then
            local char = LP and LP.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                hum.BreakJointsOnDeath = true
            end
        end
    end)
end

function startAntiBat()
    stopAntiBat()
    antiBatEnabled = true
    -- Activar anti-die automáticamente cuando anti bate está prendido
    if _G.__CrystalAntiDieSource then
        pcall(_G.__CrystalAntiDieSource, "autobat", true)
    end

    AntiBat.Connection = RunService.Heartbeat:Connect(function()
        if not antiBatEnabled then return end
        local character = LP.Character
        if not character then return end
        local hrp = character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        -- Proteger health antes de aplicar velocidades para evitar reset
        local hum = character:FindFirstChildOfClass("Humanoid")
        if hum then
            if hum.Health <= 0 then
                pcall(function()
                    hum.Health = hum.MaxHealth or 100
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                end)
                return
            end
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                hum.BreakJointsOnDeath = false
            end)
        end
        local v = hrp.Velocity
        hrp.Velocity = Vector3.new(
            math.random(-SunburnSource.ANTIBAT_RANGE, SunburnSource.ANTIBAT_RANGE),
            v.Y,
            math.random(-SunburnSource.ANTIBAT_RANGE, SunburnSource.ANTIBAT_RANGE)
        )
        RunService.RenderStepped:Wait()
        if hrp and hrp.Parent then
            hrp.Velocity = v
        end
        -- Verificar health después de aplicar velocidades
        if hum and hum.Parent and hum.Health <= 0 then
            pcall(function()
                hum.Health = hum.MaxHealth or 100
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            end)
        end
    end)
end

LP.CharacterAdded:Connect(function()
    task.wait(0.3)
    if antiBatEnabled then startAntiBat() end
end)

setAntiFlingVisual = nil

local _antiFlingState = {
    connection    = nil,
    threshold     = 80,
    spinThreshold = 40,
}
local _ANTI_FLING_DRIVE_GRACE = 0.3

local function _afHubSpeedLive()
    local live = _G.__RivalHubLiveSpeed
    if type(live) ~= "table" then return false end
    local stamp, speed = tonumber(live.t), tonumber(live.v)
    if not stamp or not speed or speed <= 0 then return false end
    return (os.clock() - stamp) <= _ANTI_FLING_DRIVE_GRACE
end

local function _afOwnMoverActive()
    if autoBatEnabled then return true end
    if autoLeftEnabled or autoRightEnabled then return true end
    return false
end

function startAntiFling()
    if _antiFlingState.connection then return end
    antiFlingEnabled = true
    _antiFlingState.connection = RunService.Heartbeat:Connect(function()
        if not antiFlingEnabled then return end
        local character = LP.Character
        if not character then return end
        local root = character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid and (humanoid.Health <= 0 or humanoid.SeatPart) then return end

        if dropActive or _G.IsDropping then return end
        if _afOwnMoverActive() then return end
        if _afHubSpeedLive() then return end

        local velocity = root.AssemblyLinearVelocity
        local flat = Vector3.new(velocity.X, 0, velocity.Z)

        if flat.Magnitude > _antiFlingState.threshold then
            pcall(function()
                root.AssemblyLinearVelocity = Vector3.new(0, velocity.Y, 0)
                root.AssemblyAngularVelocity = Vector3.zero
            end)
            return
        end
        if root.AssemblyAngularVelocity.Magnitude > _antiFlingState.spinThreshold then
            pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)
        end
    end)
end

function stopAntiFling()
    antiFlingEnabled = false
    if _antiFlingState.connection then
        _antiFlingState.connection:Disconnect()
        _antiFlingState.connection = nil
    end
end

LP.CharacterAdded:Connect(function()
    task.wait(0.3)
    if antiFlingEnabled then startAntiFling() end
end)

local espEnabled = espEnabled or false
local espActivePlayers = {}
local espLoopConn = nil
local Camera = workspace.CurrentCamera
SunburnSource.GUI2_ESP_COLOR = Color3.fromRGB(139, 72, 246)
SunburnSource.GUI2_ESP_TEXT_STROKE = Color3.fromRGB(48, 16, 92)

local function getESPThemeColors(accent)
    local c = getThemeColor() or accent or Color3.fromRGB(245, 245, 250)
    return c, Color3.fromRGB(0, 0, 0)
end

local function createESP()
    local currentFill, currentLine = getESPThemeColors()
    local esp = {
        Tracer = Drawing and Drawing.new("Line") or nil,
        Highlight = Instance.new("Highlight"),
        Lines = {},
    }
    if esp.Tracer then
        esp.Tracer.Color = currentLine
        esp.Tracer.Thickness = 3
        esp.Tracer.Transparency = 1
        esp.Tracer.ZIndex = 2
    end

    esp.Highlight.Name = "RivalHubESP_Highlight"
    esp.Highlight.FillColor = currentFill
    esp.Highlight.OutlineColor = Color3.fromRGB(0, 0, 0)
    esp.Highlight.FillTransparency = 0.12
    esp.Highlight.OutlineTransparency = 0.18
    esp.Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

    local parentGui
    local ok, robGui = pcall(function() return game:GetService("CoreGui"):FindFirstChild("RobloxGui") end)
    if ok and robGui then parentGui = robGui else parentGui = LP:FindFirstChildOfClass("PlayerGui") end
    if not parentGui then parentGui = game:GetService("CoreGui") end
    pcall(function() esp.Highlight.Parent = parentGui end)

    local nameBillboard = Instance.new("BillboardGui")
    nameBillboard.Name = "RivalHubESP_Name"
    nameBillboard.Size = UDim2.new(0, 170, 0, 28)
    nameBillboard.StudsOffset = Vector3.new(0, 1.3, 0)
    nameBillboard.AlwaysOnTop = true
    nameBillboard.Parent = parentGui

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(0, 170, 0, 28)
    nameLabel.AnchorPoint = Vector2.new(0.5, 0)
    nameLabel.Position = UDim2.new(0.5, 0, 0, 2)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = ""
    nameLabel.TextColor3 = getThemeColor()
    nameLabel.TextSize = 15
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextXAlignment = Enum.TextXAlignment.Center
    nameLabel.TextYAlignment = Enum.TextYAlignment.Center
    nameLabel.ZIndex = 5
    nameLabel.Parent = nameBillboard

    local nameOutline = Instance.new("UIStroke")
    nameOutline.Color = Color3.fromRGB(0, 0, 0)
    nameOutline.Thickness = 2.2
    nameOutline.Transparency = 0.12
    nameOutline.Parent = nameLabel

    if Drawing then
        for i = 1, 14 do
            local line = Drawing.new("Line")
            line.Color = currentLine
            line.Thickness = 2
            line.Transparency = 1
            line.ZIndex = 3
            table.insert(esp.Lines, line)
        end
    end

    esp.NameTag = nameBillboard
    esp.NameLabel = nameLabel
    esp.NameOutline = nameOutline
    return esp
end

_G.__RivalHubRefreshESPTheme = function(accent, outlineColor)
    local fillColor, lineColor = getESPThemeColors(accent)
    for _, data in pairs(espActivePlayers) do
        if type(data) == "table" and data.esp then
            local esp = data.esp
            if esp.Tracer then pcall(function() esp.Tracer.Color = lineColor end) end
            if esp.Highlight then
                esp.Highlight.FillColor = fillColor
                esp.Highlight.OutlineColor = Color3.fromRGB(0, 0, 0)
            end
            if esp.NameLabel then
                esp.NameLabel.TextColor3 = getThemeColor()
                esp.NameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            end
            if esp.NameOutline then esp.NameOutline.Color = Color3.fromRGB(0, 0, 0) end
            for _, line in ipairs(esp.Lines or {}) do pcall(function() line.Color = lineColor end) end
        end
    end
end

local function removeESP(plr)
    local data = espActivePlayers[plr]
    if data then
        if data.esp.Tracer then pcall(function() data.esp.Tracer:Remove() end) end
        if data.esp.Highlight then pcall(function() data.esp.Highlight:Destroy() end) end
        if data.esp.NameTag then pcall(function() data.esp.NameTag:Destroy() end) end
        for _, line in ipairs(data.esp.Lines) do
            pcall(function() line:Remove() end)
        end
        espActivePlayers[plr] = nil
    end
end

local function updateESP(plr, esp)
    if not espEnabled then
        if esp.Tracer then esp.Tracer.Visible = false end
        esp.Highlight.Enabled = false
        for _, line in ipairs(esp.Lines) do line.Visible = false end
        if esp.NameTag then esp.NameTag.Enabled = false end
        return
    end

    local character = plr.Character
    local hum = character and character:FindFirstChildOfClass("Humanoid")
    local trackPart = character and (
        character:FindFirstChild("HumanoidRootPart")
        or character.PrimaryPart
        or character:FindFirstChild("UpperTorso")
        or character:FindFirstChild("Torso")
        or character:FindFirstChild("Head")
    )

    if character and trackPart and (not hum or hum.Health > 0) then
        esp.Highlight.Adornee = character
        esp.Highlight.Enabled = espEnabled
        if esp.Tracer then esp.Tracer.Visible = false end
        for _, line in ipairs(esp.Lines) do line.Visible = false end

        if esp.NameTag and esp.NameLabel then
            pcall(function()
                esp.NameTag.Adornee = trackPart
                esp.NameTag.Enabled = espEnabled
                esp.NameLabel.Text = plr.Name or plr.DisplayName or ""
                esp.NameLabel.TextColor3 = getThemeColor()
            end)
        end
    else
        if esp.Tracer then esp.Tracer.Visible = false end
        esp.Highlight.Enabled = false
        esp.Highlight.Adornee = nil
        for _, line in ipairs(esp.Lines) do line.Visible = false end
        if esp.NameTag then esp.NameTag.Enabled = false end
    end
end

local function createESPForPlayer(plr)
    if plr == LP then return end
    if espActivePlayers[plr] and espActivePlayers[plr].esp then
        if espActivePlayers[plr].esp.NameTag then
            pcall(function() espActivePlayers[plr].esp.NameTag.Enabled = espEnabled end)
        end
        return
    end
    removeESP(plr)
    local esp = createESP()
    espActivePlayers[plr] = { esp = esp }
end

local espJoinConn, espLeaveConn
local function enableESP()
    if espEnabled then return end
    espEnabled = true
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LP then task.spawn(function() createESPForPlayer(plr) end) end
    end
    local espAccumulator = 0
    if espLoopConn then espLoopConn:Disconnect() end
    espLoopConn = RunService.Heartbeat:Connect(function(dt)
        espAccumulator = espAccumulator + (dt or 0)
        if espAccumulator < 0.15 then return end
        espAccumulator = 0
        for plr, data in pairs(espActivePlayers) do
            if typeof(plr) == "Instance" and plr:IsA("Player") and data and data.esp then
                pcall(function() updateESP(plr, data.esp) end)
            end
        end
    end)
    espJoinConn = Players.PlayerAdded:Connect(function(plr)
        if not espEnabled or plr == LP then return end
        task.wait(0.3)
        createESPForPlayer(plr)
    end)
    espLeaveConn = Players.PlayerRemoving:Connect(function(plr) removeESP(plr) end)
end

local function disableESP()
    espEnabled = false
    if espLoopConn then espLoopConn:Disconnect(); espLoopConn = nil end
    if espJoinConn then pcall(function() espJoinConn:Disconnect() end); espJoinConn = nil end
    if espLeaveConn then pcall(function() espLeaveConn:Disconnect() end); espLeaveConn = nil end
    for plr in pairs(espActivePlayers) do
        if typeof(plr) == "Instance" and plr:IsA("Player") and plr ~= LP then removeESP(plr) end
    end
end

function toggleESP(on)
    if on then enableESP() else disableESP() end
    if setESPVIsual then setESPVIsual(on) end
end

local _espLineGui = nil
local _espLineFrame = nil
local _espLineOutline = nil
local _espLineConn = nil
local _espLineState = { scanElapsed = math.huge, targetRoot = nil }

local function ensureESPLineGui()
    if _espLineGui and _espLineGui.Parent then return end
    _espLineGui = Instance.new("ScreenGui")
    _espLineGui.Name = "RivalHubESPLine"
    _espLineGui.IgnoreGuiInset = true
    _espLineGui.ResetOnSpawn = false
    _espLineGui.DisplayOrder = 1000
    _espLineGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local okP = pcall(function() _espLineGui.Parent = game:GetService("CoreGui") end)
    if not okP then _espLineGui.Parent = LP:WaitForChild("PlayerGui") end

    _espLineFrame = Instance.new("Frame")
    _espLineFrame.Name = "ESPLine"
    _espLineFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    _espLineFrame.BorderSizePixel = 0
    _espLineFrame.Active = false
    _espLineFrame.Visible = false
    _espLineFrame.BackgroundColor3 = getThemeColor()
    _espLineFrame.ZIndex = 1
    _espLineFrame.Parent = _espLineGui

    _espLineOutline = Instance.new("UIStroke", _espLineFrame)
    _espLineOutline.Color = Color3.fromRGB(255, 255, 255)
    _espLineOutline.Thickness = 0.7
    _espLineOutline.Transparency = 0.45
end

function stopESPLine()
    espLineEnabled = false
    if _espLineConn then _espLineConn:Disconnect(); _espLineConn = nil end
    if _espLineFrame then _espLineFrame.Visible = false end
    _espLineState.targetRoot = nil
    _espLineState.scanElapsed = math.huge
    if _espLineGui and _espLineGui.Parent then
        pcall(function() _espLineGui:Destroy() end)
    end
    _espLineGui = nil
    _espLineFrame = nil
    _espLineOutline = nil
end

function startESPLine()
    espLineEnabled = true
    ensureESPLineGui()
    if _espLineConn then _espLineConn:Disconnect() end
    _espLineState.scanElapsed = math.huge
    _espLineState.targetRoot = nil

    _espLineConn = RunService.RenderStepped:Connect(function(dt)
        if not espLineEnabled then
            if _espLineFrame then _espLineFrame.Visible = false end
            return
        end
        local ok = pcall(function()
            local activeCamera = workspace.CurrentCamera
            local myChar = LP.Character
            local myRoot = myChar and (myChar:FindFirstChild("LowerTorso") or myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChild("Torso"))
            if not activeCamera or not myRoot then
                if _espLineFrame then _espLineFrame.Visible = false end
                return
            end

            local myPosition = myRoot.Position
            _espLineState.scanElapsed = _espLineState.scanElapsed + (dt or 0)
            local cachedRoot = _espLineState.targetRoot
            local cachedCharacter = cachedRoot and cachedRoot.Parent
            local cachedHumanoid = cachedCharacter and cachedCharacter:FindFirstChildOfClass("Humanoid")
            local cachedValid = cachedRoot and cachedRoot.Parent and (not cachedHumanoid or cachedHumanoid.Health > 0)
            if _espLineState.scanElapsed >= 0.12 or not cachedValid then
                _espLineState.scanElapsed = 0
                local closestRoot, closestDistanceSq = nil, math.huge
                for _, otherPlayer in ipairs(Players:GetPlayers()) do
                    if otherPlayer ~= LP then
                        local character = otherPlayer.Character
                        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                        local root = character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("LowerTorso") or character:FindFirstChild("Torso"))
                        if root and root:IsA("BasePart") and (not humanoid or humanoid.Health > 0) then
                            local delta = root.Position - myPosition
                            local distanceSq = delta:Dot(delta)
                            if distanceSq < closestDistanceSq then
                                closestRoot, closestDistanceSq = root, distanceSq
                            end
                        end
                    end
                end
                _espLineState.targetRoot = closestRoot
            end

            local closestRoot = _espLineState.targetRoot
            if not closestRoot or not closestRoot.Parent then
                if _espLineFrame then _espLineFrame.Visible = false end
                return
            end
            local closestPosition = closestRoot.Position

            local from = activeCamera:WorldToViewportPoint(myPosition - Vector3.new(0, myRoot.Size.Y * 0.35, 0))
            local to, targetOnScreen = activeCamera:WorldToViewportPoint(closestPosition)
            local viewport = activeCamera.ViewportSize
            local fromPoint = Vector2.new(from.X, from.Y)
            local targetPoint = Vector2.new(to.X, to.Y)

            if not targetOnScreen or to.Z <= 0 then
                local center = viewport * 0.5
                local direction = targetPoint - center
                if to.Z <= 0 then direction = -direction end
                if direction.Magnitude < 0.001 then direction = Vector2.new(0, -1) end
                local limit = Vector2.new(math.max(8, center.X - 8), math.max(8, center.Y - 8))
                local scaleX = limit.X / math.max(math.abs(direction.X), 0.001)
                local scaleY = limit.Y / math.max(math.abs(direction.Y), 0.001)
                targetPoint = center + direction * math.min(scaleX, scaleY)
            end

            if from.Z <= 0 or fromPoint.X < 0 or fromPoint.X > viewport.X or fromPoint.Y < 0 or fromPoint.Y > viewport.Y then
                fromPoint = Vector2.new(viewport.X * 0.5, viewport.Y - 8)
            end

            local delta = targetPoint - fromPoint
            local midpoint = (fromPoint + targetPoint) * 0.5
            _espLineFrame.Position = UDim2.fromOffset(midpoint.X, midpoint.Y)
            _espLineFrame.Size = UDim2.fromOffset(math.max(delta.Magnitude, 1), 2)
            _espLineFrame.Rotation = math.deg(math.atan2(delta.Y, delta.X))
            _espLineFrame.BackgroundColor3 = getThemeColor()
            _espLineFrame.Visible = true
        end)
        if not ok and _espLineFrame then
            pcall(function() _espLineFrame.Visible = false end)
        end
    end)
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
                        tl.TextStrokeTransparency = 0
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
    enemySpeedConn = RunService.Heartbeat:Connect(updateEnemySpeedLabels)
end

function stopEnemySpeed()
    if enemySpeedConn then enemySpeedConn:Disconnect(); enemySpeedConn = nil end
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
    _bodyLockConn = RunService.Heartbeat:Connect(function(dt)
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
        _blSmoothRestore = false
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
                _blSmoothRestore = true
                startBodyLock()
                if bodyLockSetVisual then bodyLockSetVisual(true) end
                task.delay(0.5, function() _blSmoothRestore = false end)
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
    for _, name in ipairs({"RivalHubSpeedIndicator", "DiscordText", "RivalHubDiscordTag"}) do
        local old = head:FindFirstChild(name)
        if old then old:Destroy() end
    end
    speedLabel = nil
    local bb = Instance.new("BillboardGui", head)
    bb.Name = "RivalHubSpeedIndicator"
    bb.Size = UDim2.fromOffset(150, 30)
    bb.StudsOffset = Vector3.new(0, 3.5, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.MaxDistance = 0
    bb.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local card = Instance.new("Frame", bb)
    card.Name = "SpeedCard"
    card.Size = UDim2.fromScale(1, 1)
    card.BackgroundColor3 = Color3.fromRGB(31, 26, 40)
    card.BackgroundTransparency = 0.08
    card.BorderSizePixel = 0
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
    local border = Instance.new("UIStroke", card)
    border.Color = getThemeColor()
    border.Transparency = 0.52
    border.Thickness = 1
    SunUI.sun(card, UDim2.fromOffset(7, 7), 16, 2)
    SunUI.speedStroke = border
    speedLabel = Instance.new("TextLabel", card)
    speedLabel.Name = "SpeedLabel"
    speedLabel.Size = UDim2.new(1, -32, 1, 0)
    speedLabel.Position = UDim2.fromOffset(27, 0)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = string.format("VELOCIDAD: %.1f", getActiveMoveSpeed())
    speedLabel.TextColor3 = Color3.fromRGB(248, 245, 235)
    speedLabel.TextStrokeColor3 = Color3.fromRGB(15, 13, 13)
    speedLabel.TextStrokeTransparency = 1
    speedLabel.Font = Enum.Font.GothamMedium
    speedLabel.TextSize = 11
    speedLabel.TextXAlignment = Enum.TextXAlignment.Center
    speedLabel.ZIndex = 3
    local tag = Instance.new("BillboardGui", head)
    tag.Name = "RivalHubDiscordTag"
    tag.Size = UDim2.fromOffset(210, 24)
    tag.StudsOffset = Vector3.new(0, 5.1, 0)
    tag.AlwaysOnTop = true
    tag.LightInfluence = 0
    tag.MaxDistance = 0
    local text = Instance.new("TextLabel", tag)
    text.Size = UDim2.fromScale(1, 1)
    text.BackgroundTransparency = 1
    text.Text = "discord.gg/sunburn"
    text.TextColor3 = getThemeColor()
    text.TextStrokeColor3 = Color3.fromRGB(5, 7, 10)
    text.TextStrokeTransparency = 0.2
    text.Font = Enum.Font.GothamBold
    text.TextSize = 15
    SunUI.discordLabel = text

end

local unwalkSavedAnimate = nil

function startUnwalk()
    local c = LP.Character
    if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if hum then
        for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop() end) end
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
    if modeValLbl then
        if laggerCarryToggled then modeValLbl.Text = "Lagger Carry"
        elseif laggerToggled then modeValLbl.Text = "Lagger Normal"
        elseif speedMode then modeValLbl.Text = "Carry"
        else modeValLbl.Text = "Normal" end
    end
    if setCarryModeVisual then setCarryModeVisual(speedMode) end
    if setLaggerModeVisual then setLaggerModeVisual(laggerToggled) end
    if setLaggerCarryVisual then setLaggerCarryVisual(laggerCarryToggled) end
end

function resetMovementState()
    refreshSpeedModeLabel()
    if mobSetCarry then mobSetCarry(speedMode) end
    if mobSetLagger1 then mobSetLagger1(laggerToggled) end
    if mobSetLagger2 then mobSetLagger2(laggerCarryToggled) end
    if setLaggerModeVisual then setLaggerModeVisual(laggerToggled) end
    if setLaggerCarryVisual then setLaggerCarryVisual(laggerCarryToggled) end
end

function toggleCarryMode()
    if laggerToggled or laggerCarryToggled then
        laggerToggled = false; laggerCarryToggled = false; speedMode = true
    else speedMode = not speedMode end
    resetMovementState()
    if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end
end

function toggleLaggerMode()
    if laggerCarryToggled then laggerCarryToggled = false end
    speedMode = false; laggerToggled = not laggerToggled
    resetMovementState()
    if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end
end
function toggleLaggerCarryMode()
    if laggerToggled then laggerToggled = false end
    speedMode = false; laggerCarryToggled = not laggerCarryToggled
    resetMovementState()
    if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end
end

function toggleLaggerCycle()
    if speedMode then
        speedMode = false
        laggerToggled = true
        laggerCarryToggled = false
    elseif laggerToggled then
        speedMode = false
        laggerToggled = false
        laggerCarryToggled = true
    else
        speedMode = true
        laggerToggled = false
        laggerCarryToggled = false
    end
    resetMovementState()
    if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end
end

function stopAutoLeft()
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
    alConn = RunService.Heartbeat:Connect(function()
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
    arConn = RunService.Heartbeat:Connect(function()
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

function getClosestTarget()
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

function trySwing()
    pcall(function()
        local char = LP.Character
        if not char then return end
        local currentTool = char:FindFirstChildOfClass("Tool")
        if currentTool and not isBatTool(currentTool) then return end
        local bat = findBat()
        if bat then
            if bat.Parent ~= char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(bat) end) end
            end
            pcall(function() bat:Activate() end)
        end
    end)
end

do
local CONFIG = {
    FOLLOW_SPEED = 55,              
    ACTIVATE_DISTANCE = 13,         
    MIN_FOLLOW_DISTANCE = 1,        
    PREDICTION_TIME = 0.22,         
    PREDICT_AHEAD = 3,              
    MAX_VELOCITY_CHANGE = 150,      
    VELOCITY_SMOOTHING = 0.2,       
    MAX_HORIZONTAL_VELOCITY = 80,   
    SERVER_TICKRATE = 1/60,         
    MIN_PING_COMPENSATION = 0.03,   
    MAX_PING_COMPENSATION = 0.25,   
    ACCELERATION_PREDICTION_WEIGHT = 0.3,
    DIRECTION_CHANGE_DETECTION_TIME = 0.12,
    QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5,
    GRAVITY = 196.2,
    AIR_CONTROL_FACTOR = 0.8,
    AERIAL_VELOCITY_DECAY = 0.95,
    MIN_AIRBORNE_TIME = 0.08,
    FALLING_SPEED_THRESHOLD = -15,
    SWING_COOLDOWN = 0.08,
    KEYBIND = Enum.KeyCode.X,       
}

local STATE = {
    enabled = false,
    conn = nil,
    targetPlayer = nil,
    lastTargetPos = nil,
    targetVelocity = Vector3.zero,
    smoothedVelocity = Vector3.zero,
    velocityHistory = {},
    accelerationHistory = {},
    aerialVelocityHistory = {},
    verticalVelocityHistory = {},
    previousDirection = nil,
    lastDirectionChangeTime = 0,
    airborneTime = 0,
    lastYVelocity = 0,
    lastJumpTime = 0,
    lastActivationTime = 0,
    currentPing = 0.1,
    realPingMs = 0,
    previousAutoRotate = nil,
    swingLocked = false,
    nextSwingAt = 0,
}

local function getAverage(list)
    if #list == 0 then return Vector3.zero end
    local sum = Vector3.zero
    for _, v in ipairs(list) do sum = sum + v end
    return sum / #list
end

local function addToHistory(list, value, maxSize)
    table.insert(list, value)
    if #list > maxSize then table.remove(list, 1) end
end

local function resetState()
    STATE.targetPlayer = nil
    STATE.lastTargetPos = nil
    STATE.targetVelocity = Vector3.zero
    STATE.smoothedVelocity = Vector3.zero
    STATE.velocityHistory = {}
    STATE.accelerationHistory = {}
    STATE.aerialVelocityHistory = {}
    STATE.verticalVelocityHistory = {}
    STATE.previousDirection = nil
    STATE.airborneTime = 0
    STATE.lastYVelocity = 0
end

local function findBat()
    local char = LP.Character
    if not char then return nil end

    local equipped = char:FindFirstChildOfClass("Tool")
    if equipped then
        local name = equipped.Name:lower()
        if name:find("bat") or name:find("slap") then
            return equipped
        end
    end

    local backpack = LP:FindFirstChildOfClass("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                local name = tool.Name:lower()
                if name:find("bat") or name:find("slap") then
                    return tool
                end
            end
        end
    end
    
    return nil
end

local function findNearestEnemy(myRoot)
    local nearest, nearestDist = nil, math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character then
            local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
            local targetHum = player.Character:FindFirstChildOfClass("Humanoid")
            if targetRoot and targetHum and targetHum.Health > 0 then
                local dist = (targetRoot.Position - myRoot.Position).Magnitude
                if dist < nearestDist then
                    nearestDist = dist
                    nearest = player
                end
            end
        end
    end
    return nearest, nearestDist
end

local function faceTarget(myRoot, direction)
    if direction.Magnitude < 0.01 then return end
    local cross = myRoot.CFrame.LookVector:Cross(direction.Unit)
    local angle = math.asin(math.clamp(cross.Magnitude, -1, 1))
    myRoot.AssemblyAngularVelocity = cross.Magnitude > 0.01 
        and cross.Unit * angle * 80 
        or Vector3.zero
end

local function updatePing()
    local ok, ping = pcall(function()
        return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    if ok and type(ping) == "number" then
        STATE.realPingMs = math.floor(ping)
    end
    STATE.currentPing = math.clamp(
        STATE.realPingMs / 1000,
        CONFIG.MIN_PING_COMPENSATION,
        CONFIG.MAX_PING_COMPENSATION
    )
end

local function swingBat()
    local now = tick()
    if STATE.swingLocked or now < STATE.nextSwingAt then return end
    STATE.swingLocked = true
    STATE.nextSwingAt = now + CONFIG.SWING_COOLDOWN
    
    pcall(function()
        local char = LP.Character
        if not char then return end
        
        local bat = findBat()
        if not bat then return end

        if bat.Parent ~= char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum:EquipTool(bat) end
        end

        bat:Activate()
        local remote = bat:FindFirstChildWhichIsA("RemoteEvent")
        if remote then remote:FireServer() end
    end)
    
    task.delay(CONFIG.SWING_COOLDOWN, function()
        STATE.swingLocked = false
    end)
end

local function aimbotLoop(dt)
    CONFIG.FOLLOW_SPEED = tonumber(State.bypassBatSpeed) or BYPASS_AIMBOT_SPEED
    if not STATE.enabled then return end
    
    local char = LP.Character
    if not char then return end
    
    local myRoot = char:FindFirstChild("HumanoidRootPart")
    local myHum = char:FindFirstChildOfClass("Humanoid")
    if not myRoot or not myHum or myHum.Health <= 0 then return end

    myHum.AutoRotate = false

    local equippedTool = char:FindFirstChildOfClass("Tool")
    if not equippedTool then
        local bat = findBat()
        if bat and bat.Parent ~= char then
            pcall(function() myHum:EquipTool(bat) end)
        end
    end

    local target, dist = findNearestEnemy(myRoot)
    if not target or not target.Character then
        resetState()
        return
    end
    
    local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
    local targetHum = target.Character:FindFirstChildOfClass("Humanoid")
    if not targetRoot or not targetHum or targetHum.Health <= 0 then
        resetState()
        return
    end
    
    if STATE.targetPlayer ~= target then resetState() end
    STATE.targetPlayer = target

    updatePing()

    local targetPos = targetRoot.Position
    local dt_clamped = math.max(dt, 1/240)
    
    if STATE.lastTargetPos then
        
        local instantVel = (targetPos - STATE.lastTargetPos) / dt_clamped
        local accel = instantVel - STATE.targetVelocity

        if accel.Magnitude > CONFIG.MAX_VELOCITY_CHANGE then
            instantVel = STATE.targetVelocity + accel.Unit * CONFIG.MAX_VELOCITY_CHANGE
        end

        local horizontalVel = Vector3.new(instantVel.X, 0, instantVel.Z)
        if horizontalVel.Magnitude > CONFIG.MAX_HORIZONTAL_VELOCITY then
            horizontalVel = horizontalVel.Unit * CONFIG.MAX_HORIZONTAL_VELOCITY
            instantVel = Vector3.new(horizontalVel.X, instantVel.Y, horizontalVel.Z)
        end

        addToHistory(STATE.accelerationHistory, (instantVel - STATE.targetVelocity) / dt_clamped, 4)
        addToHistory(STATE.velocityHistory, instantVel, 8)
        addToHistory(STATE.verticalVelocityHistory, instantVel.Y, 5)
        
        STATE.targetVelocity = instantVel
        STATE.smoothedVelocity = STATE.smoothedVelocity:Lerp(instantVel, CONFIG.VELOCITY_SMOOTHING)
    end
    STATE.lastTargetPos = targetPos

    local isAirborne = targetHum.FloorMaterial == Enum.Material.Air
    STATE.airborneTime = isAirborne and (STATE.airborneTime + dt_clamped) or 0
    
    if isAirborne and STATE.airborneTime >= CONFIG.MIN_AIRBORNE_TIME then
        addToHistory(STATE.aerialVelocityHistory, STATE.targetVelocity, 6)
    elseif not isAirborne then
        STATE.aerialVelocityHistory = {}
    end

    local smoothedVel = STATE.smoothedVelocity
    if isAirborne and #STATE.aerialVelocityHistory > 0 then
        local avgAerial = getAverage(STATE.aerialVelocityHistory)
        smoothedVel = Vector3.new(avgAerial.X, STATE.targetVelocity.Y, avgAerial.Z) * CONFIG.AIR_CONTROL_FACTOR
    end

    local isQuickTurn = false
    local horizontalTargetVel = Vector3.new(STATE.targetVelocity.X, 0, STATE.targetVelocity.Z)
    if horizontalTargetVel.Magnitude > 5 then
        local newDir = horizontalTargetVel.Unit
        if STATE.previousDirection and STATE.previousDirection:Dot(newDir) < 0.5 then
            isQuickTurn = (tick() - STATE.lastDirectionChangeTime) < CONFIG.DIRECTION_CHANGE_DETECTION_TIME
            STATE.lastDirectionChangeTime = tick()
        end
        STATE.previousDirection = newDir
    end

    local serverDelay = STATE.currentPing + CONFIG.SERVER_TICKRATE
    local adjustedDelay = isQuickTurn 
        and (serverDelay * CONFIG.QUICK_DIRECTION_CHANGE_MULTIPLIER) 
        or serverDelay
    
    local avgAccel = getAverage(STATE.accelerationHistory)
    local accelContribution = avgAccel * CONFIG.ACCELERATION_PREDICTION_WEIGHT 
        * (adjustedDelay * adjustedDelay * 0.5)
    
    local predictedPos = targetPos + smoothedVel * adjustedDelay + accelContribution

    local predictionTime = CONFIG.PREDICTION_TIME * 1.1
    if isAirborne then
        predictedPos = predictedPos + smoothedVel * predictionTime 
            + Vector3.new(0, -0.5 * CONFIG.GRAVITY * predictionTime * predictionTime, 0)
    else
        predictedPos = predictedPos + smoothedVel * predictionTime
    end

    local horizSmoothed = Vector3.new(smoothedVel.X, 0, smoothedVel.Z)
    if horizSmoothed.Magnitude > 1 then
        predictedPos = predictedPos + horizSmoothed.Unit * CONFIG.PREDICT_AHEAD
    end

    local direction = predictedPos - myRoot.Position
    faceTarget(myRoot, direction)

    if (targetPos - myRoot.Position).Magnitude <= CONFIG.ACTIVATE_DISTANCE then
        if tick() - STATE.lastActivationTime >= 0.3 then
            swingBat()
            STATE.lastActivationTime = tick()
        end
    end

    if direction.Magnitude > CONFIG.MIN_FOLLOW_DISTANCE then
        local speed = CONFIG.FOLLOW_SPEED
        myRoot.AssemblyLinearVelocity = direction.Unit * speed
    else
        local currentVel = myRoot.AssemblyLinearVelocity
        myRoot.AssemblyLinearVelocity = Vector3.new(0, currentVel.Y * 0.5, 0)
    end
end

local function startAimbot()
    if STATE.enabled then return end
    STATE.enabled = true
    
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            STATE.previousHumanoid = hum
            STATE.previousAutoRotate = hum.AutoRotate
            hum.AutoRotate = false
        end
    end
    
    resetState()
    STATE.lastActivationTime = 0
    
    STATE.conn = RunService.RenderStepped:Connect(function(dt)
        if _mySession ~= _G.RivalHubSession then stopAimbotAdapt(); return end
        pcall(aimbotLoop, dt)
    end)
    
    print("[Bat Aimbot] ✅ ACTIVADO")
end

local function stopAimbot()
    if not STATE.enabled then return end
    STATE.enabled = false
    
    if STATE.conn then
        STATE.conn:Disconnect()
        STATE.conn = nil
    end
    
    local char = LP.Character
    if char then
        local myRoot = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        
        if myRoot then
            myRoot.AssemblyLinearVelocity = Vector3.zero
            myRoot.AssemblyAngularVelocity = Vector3.zero
        end
        
        local previous = STATE.previousHumanoid
        if previous and previous.Parent then
            previous.AutoRotate = STATE.previousAutoRotate == nil and true or STATE.previousAutoRotate
        elseif hum then hum.AutoRotate = true end
    end
    
    STATE.previousHumanoid = nil
    STATE.previousAutoRotate = nil
    resetState()
    
    print("[Bat Aimbot] ❌ DESACTIVADO")
end

local function toggleAimbot()
    if STATE.enabled then
        stopAimbot()
    else
        startAimbot()
    end
    return STATE.enabled
end

    startAimbotAdapt = function()
        if STATE.enabled then return end
        State.bypassBatEnabled = true
        _suppressBodyLock()
        startAimbot()
    end
    stopAimbotAdapt = function()
        local wasEnabled = STATE.enabled
        State.bypassBatEnabled = false
        stopAimbot()
        if wasEnabled then _unsuppressBodyLock(true) end
    end
    disableAutoBat = function()
        autoBatEnabled = false
        stopAimbotAdapt()
        if autoBatSetVisual then autoBatSetVisual(false) end
        if mobSetAutoBat then mobSetAutoBat(false) end
        if saveAllSettings then pcall(saveAllSettings) end
    end
    enableAutoBat = function()
        if _G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() then
            _G.__RivalHubStopBatV2()
            if mobSetBatV2 then mobSetBatV2(false) end
        end
        if autoLeftEnabled then autoLeftEnabled = false; stopAutoLeft() end
        if autoRightEnabled then autoRightEnabled = false; stopAutoRight() end
        autoBatEnabled = true
        startAimbotAdapt()
        if autoBatSetVisual then autoBatSetVisual(true) end
        if mobSetAutoBat then mobSetAutoBat(true) end
        if saveAllSettings then pcall(saveAllSettings) end
    end
    _G.__MVPBatBypassState = STATE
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

function isBatTool(tool)
    if not tool then return false end
    for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
        if tool.Name == name then return true end
    end
    return tool.Name:lower():find("bat") or tool.Name:lower():find("slap")
end

function findBatForCounter()
    local char = LP.Character
    if not char then return nil end
    local backpack = LP:FindFirstChildOfClass("Backpack")
    for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
        local tool = char:FindFirstChild(name) or (backpack and backpack:FindFirstChild(name))
        if tool then return tool end
    end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") and (child.Name:lower():find("bat") or child.Name:lower():find("slap")) then
            return child
        end
    end
    if backpack then
        for _, child in ipairs(backpack:GetChildren()) do
            if child:IsA("Tool") and (child.Name:lower():find("bat") or child.Name:lower():find("slap")) then
                return child
            end
        end
    end
    return nil
end

function swingBatForCounter(bat, character)
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if bat.Parent ~= character and humanoid then
        pcall(function() humanoid:EquipTool(bat) end)
        task.wait(0.05)
    end
    local remote = bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
    if remote and remote:IsA("RemoteEvent") then
        pcall(function() remote:FireServer() end)
        task.wait(0.1)
        pcall(function() remote:FireServer() end)
    else
        pcall(function() bat:Activate() end)
        task.wait(0.1)
        pcall(function() bat:Activate() end)
    end
end

batCounterDebounce = false

function stopBatCounter()
    if Conns.batCounter then
        Conns.batCounter:Disconnect()
        Conns.batCounter = nil
    end
    batCounterDebounce = false
end

function startBatCounter()
    if Conns.batCounter then return end
    Conns.batCounter = RunService.Heartbeat:Connect(function()
        if not batCounterEnabled then return end
        if batCounterDebounce then return end
        local character = LP.Character
        if not character then return end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return end
        local state = humanoid:GetState()
        if state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown then
            batCounterDebounce = true
            _suppressBodyLock()
            task.spawn(function()
                task.wait(0.15)
                local bat = findBatForCounter()
                if bat then swingBatForCounter(bat, character) end
                task.wait(0.3)
                batCounterDebounce = false
                _unsuppressBodyLock(true)
            end)
        end
    end)
end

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
    medusaDebounce = false
end

function onAnchorChanged(part)
    return part:GetPropertyChangedSignal("Anchored"):Connect(function()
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
    table.insert(Conns.anchor, char.DescendantAdded:Connect(function(part)
        if part:IsA("BasePart") then
            table.insert(Conns.anchor, onAnchorChanged(part))
        end
    end))
end

function stopMedusaCounter()
    for _, c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end
    Conns.anchor = {}
end

SunburnSource.DROP_ASCEND_DURATION = 0.2
SunburnSource.DROP_ASCEND_SPEED = 150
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
        if mobSetDropBR then mobSetDropBR(true) end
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
            if mobSetDropBR then mobSetDropBR(false) end
        end
        local flingThread = nil
        flingThread = task.spawn(function()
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
        autoBatEnabled = false
        if autoBatSetVisual then autoBatSetVisual(false) end
        if mobSetAutoBat then mobSetAutoBat(false) end
        if stopAimbotAdapt then stopAimbotAdapt() end
    end
    dropActive = true
    if dropBrainrotSetVisual then dropBrainrotSetVisual(true) end
    if mobSetDropBR then mobSetDropBR(false) end
    local t0 = _tick()
    if _dropConn then _dropConn:Disconnect() end
    _dropConn = RunService.Heartbeat:Connect(function()
        local r = char and char:FindFirstChild("HumanoidRootPart")
        if not r then
            if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
            dropActive = false
            if dropBrainrotSetVisual then dropBrainrotSetVisual(false) end
            if mobSetDropBR then mobSetDropBR(false) end
            return
        end
        if _tick() - t0 >= SunburnSource.DROP_ASCEND_DURATION then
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
            if mobSetDropBR then mobSetDropBR(false) end
            return
        end
        r.Velocity = _V3new(r.Velocity.X, SunburnSource.DROP_ASCEND_SPEED, r.Velocity.Z)
    end)
end

function executeDropWithToggle(setVisual)
    if dropActive then return end
    task.spawn(function()
        if setVisual then setVisual(true) end
        runDropBrainrot()
        while dropActive do task.wait() end
        task.wait(0.1)
        if setVisual then setVisual(false) end
    end)
end

local _alSaved = setmetatable({}, { __mode = "k" })
local _alDetached = {}
local _alAnimators = setmetatable({}, { __mode = "k" })
local _alStoppedTracks = setmetatable({}, { __mode = "k" })
local _alGeneration = 0
local _alScanCancel = nil
local _alConns = {}
local _alLightOrig = nil
local _alRunning = false

SunburnSource.AL_LOW_FLAGS = {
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
    local env = (getgenv and getgenv()) or _G
    local setter = rawget(env, "setfflag") or rawget(_G, "set_fflag")
    local getter = rawget(env, "getfflag") or rawget(_G, "get_fflag")
    if type(setter) ~= "function" then return end
    for _, flag in ipairs(SunburnSource.AL_LOW_FLAGS) do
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
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0.35
        Lighting.EnvironmentSpecularScale = 0.35
        Lighting.FogStart = 0
        Lighting.FogEnd = 1e10
        Lighting.Brightness = math.max(tonumber(Lighting.Brightness) or 2, 2.5)
        local amb = Lighting.Ambient
        local out = Lighting.OutdoorAmbient
        Lighting.Ambient = Color3.fromRGB(math.max(amb.R * 255, 145), math.max(amb.G * 255, 145), math.max(amb.B * 255, 145))
        Lighting.OutdoorAmbient = Color3.fromRGB(math.max(out.R * 255, 155), math.max(out.G * 255, 155), math.max(out.B * 255, 155))
    end)
    pcall(function()
        local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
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
            local clouds = terrain:FindFirstChildOfClass("Clouds")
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
    local char = LP.Character
    if char and (object == char or object:IsDescendantOf(char)) then return true end
    if object:GetAttribute("_AdaptDuelsSky") == true then return true end
    local parent = object
    while parent and parent ~= workspace do
        if parent:IsA("LayerCollector") or parent:IsA("GuiObject") or parent:IsA("GuiBase2d") then
            return true
        end
        local name = parent.Name or ""
        if name:match("^Crystal") or name:match("^Eclipse") or name:match("^ESP_")
            or name:match("^BloodHounds") or name:match("^RivalHub") then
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
            _alDetached[obj] = true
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
                        return obj.AnimationPlayed:Connect(function(track)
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

    table.insert(_alConns, workspace.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then
                pcall(applyAntiLagDerender, obj)
            end
        end)
    end))
    table.insert(_alConns, Lighting.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if _alRunning and _alGeneration == token then
                pcall(applyAntiLagDerender, obj)
            end
        end)
    end))

    local function walkBatched(roots, apply, shouldContinue)
        task.spawn(function()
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

    if _alScanCancel then pcall(_alScanCancel); _alScanCancel = nil end

    for _, conn in ipairs(_alConns) do pcall(function() conn:Disconnect() end) end
    _alConns = {}

    for object, properties in pairs(_alSaved) do
        for property, original in pairs(properties) do
            pcall(function() object[property] = original.value end)
        end
    end
    _alSaved = setmetatable({}, { __mode = "k" })
    _alDetached = {}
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
end

function applyStretchFOV(val)
    local cam = workspace.CurrentCamera
    if cam then pcall(function() cam.FieldOfView = val end) end
end

function enableStretch()
    if stretchConn then return end
    stretchEnabled = true
    local cam = workspace.CurrentCamera
    if not cam then return end
    origFOV = cam.FieldOfView or 70
    applyStretchFOV(stretchFOV)
    stretchConn = RunService.RenderStepped:Connect(function()
        if not stretchEnabled then
            stretchConn:Disconnect()
            stretchConn = nil
            return
        end
        local c = workspace.CurrentCamera
        if c then c.CFrame = c.CFrame * _CFnew(0,0,0,1,0,0,0,0.7,0,0,0,1) end
    end)
    if stretchFovConn then stretchFovConn:Disconnect() end
    stretchFovConn = RunService.RenderStepped:Connect(function()
        if stretchEnabled then applyStretchFOV(stretchFOV)
        else stretchFovConn:Disconnect(); stretchFovConn = nil end
    end)
end

function disableStretch()
    stretchEnabled = false
    if stretchConn then stretchConn:Disconnect(); stretchConn = nil end
    if stretchFovConn then stretchFovConn:Disconnect(); stretchFovConn = nil end
    local cam = workspace.CurrentCamera
    if cam then pcall(function() cam.FieldOfView = origFOV or 70 end) end
end

local function saveLightingState()
    if _originalLighting then return end
    _originalLighting = {
        Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
        OutdoorAmbient = Lighting.OutdoorAmbient, GlobalShadows = Lighting.GlobalShadows,
        FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart,
        FogColor = Lighting.FogColor, Ambient = Lighting.Ambient,
        ColorCorrection = nil, Bloom = nil,
    }
    for _, e in ipairs(Lighting:GetChildren()) do
        if e:IsA("ColorCorrectionEffect") then
            _originalLighting.ColorCorrection = { Enabled = e.Enabled, Brightness = e.Brightness, Contrast = e.Contrast, Saturation = e.Saturation, TintColor = e.TintColor }
        elseif e:IsA("BloomEffect") then
            _originalLighting.Bloom = { Enabled = e.Enabled, Intensity = e.Intensity, Size = e.Size, Threshold = e.Threshold }
        end
    end
end

local function restoreLightingState()
    if not _originalLighting then return end
    local old = _originalLighting
    Lighting.Brightness = old.Brightness
    Lighting.ClockTime = old.ClockTime
    Lighting.OutdoorAmbient = old.OutdoorAmbient
    Lighting.GlobalShadows = old.GlobalShadows
    Lighting.FogEnd = old.FogEnd
    Lighting.FogStart = old.FogStart
    Lighting.FogColor = old.FogColor
    Lighting.Ambient = old.Ambient
    if old.ColorCorrection then
        local cc = Lighting:FindFirstChildOfClass("ColorCorrectionEffect")
        if cc then
            cc.Enabled = old.ColorCorrection.Enabled; cc.Brightness = old.ColorCorrection.Brightness
            cc.Contrast = old.ColorCorrection.Contrast; cc.Saturation = old.ColorCorrection.Saturation
            cc.TintColor = old.ColorCorrection.TintColor
        end
    end
    if old.Bloom then
        local bloom = Lighting:FindFirstChildOfClass("BloomEffect")
        if bloom then
            bloom.Enabled = old.Bloom.Enabled; bloom.Intensity = old.Bloom.Intensity
            bloom.Size = old.Bloom.Size; bloom.Threshold = old.Bloom.Threshold
        end
    end
end

SKY_PRESETS_LIST = {"Off", "Night", "Winter Night", "Frost", "Christmas Eve"}
SKY_PRESETS = { ["Off"] = {kind = "off"},
["Night"] = {clock = 0, brightness = 2.7, ambient = {66,76,109}, outAmb = {99,112,144}, sky = {stars = 2300, sun = 0, moon = 12}, atm = {dens = 0.27, color = {157,180,218}, decay = {86,111,135}, glare = 0.1, haze = 1.2}, clouds = {cover = 0.2, dens = 0.3, color = {212,226,237}}},
["Winter Night"] = {clock = 21, brightness = 2.7, ambient = {82,105,122}, outAmb = {120,151,168}, sky = {stars = 1800, sun = 0, moon = 12}, atm = {dens = 0.27, color = {175,207,224}, decay = {86,111,135}, glare = 0.1, haze = 1.2}, clouds = {cover = 0.46, dens = 0.3, color = {212,226,237}}},
["Frost"] = {clock = 10, brightness = 2.7, ambient = {166,192,207}, outAmb = {194,216,227}, sky = {stars = 0, sun = 0, moon = 12}, atm = {dens = 0.27, color = {216,236,248}, decay = {86,111,135}, glare = 0.1, haze = 1.2}, clouds = {cover = 0.62, dens = 0.3, color = {212,226,237}}},
["Christmas Eve"] = {clock = 20, brightness = 2.7, ambient = {92,112,106}, outAmb = {131,158,142}, sky = {stars = 1700, sun = 0, moon = 12}, atm = {dens = 0.27, color = {180,212,201}, decay = {86,111,135}, glare = 0.1, haze = 1.2}, clouds = {cover = 0.35, dens = 0.3, color = {212,226,237}}},
}
local function _vC3(t) return Color3.fromRGB(t[1], t[2], t[3]) end

function _v4mpClearSky()
    for _, child in ipairs(Lighting:GetChildren()) do
        if child:GetAttribute("_AdaptDuelsSky") then
            pcall(function() child:Destroy() end)
        end
    end
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        for _, child in ipairs(terrain:GetChildren()) do
            if child:GetAttribute("_AdaptDuelsSky") then
                pcall(function() child:Destroy() end)
            end
        end
    end
end

function applyCustomSky(mode)
    _v4mpClearSky()
    local preset = SKY_PRESETS[mode]
    if not preset or preset.kind == "off" then
        Lighting.ClockTime = 14
        Lighting.Brightness = 2
        Lighting.OutdoorAmbient = Color3.fromRGB(127,127,127)
        Lighting.Ambient = Color3.fromRGB(127,127,127)
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = true
        skyTheme = "Off"
        return
    end
    Lighting.FogStart = 0
    Lighting.FogEnd = 100000
    Lighting.FogColor = Color3.fromRGB(200,200,200)
    Lighting.ColorShift_Top = Color3.fromRGB(0,0,0)
    Lighting.ColorShift_Bottom = Color3.fromRGB(0,0,0)
    Lighting.GlobalShadows = true
    Lighting.ClockTime = preset.clock or 14
    Lighting.Brightness = math.max(tonumber(preset.brightness) or 2, 2.5)
    if preset.outAmb then Lighting.OutdoorAmbient = _vC3(preset.outAmb) end
    if preset.ambient then Lighting.Ambient = _vC3(preset.ambient) end
    local amb = Lighting.Ambient
    local out = Lighting.OutdoorAmbient
    Lighting.Ambient = Color3.fromRGB(math.max(amb.R * 255, 135), math.max(amb.G * 255, 135), math.max(amb.B * 255, 135))
    Lighting.OutdoorAmbient = Color3.fromRGB(math.max(out.R * 255, 145), math.max(out.G * 255, 145), math.max(out.B * 255, 145))
    if preset.sky then
        local skyInst = Instance.new("Sky")
        skyInst:SetAttribute("_AdaptDuelsSky", true)
        if preset.sky.stars then skyInst.StarCount = preset.sky.stars end
        if preset.sky.moon then skyInst.MoonAngularSize = preset.sky.moon end
        if preset.sky.sun then skyInst.SunAngularSize = preset.sky.sun end
        if preset.sky.moonTex then skyInst.MoonTextureId = "rbxasset://sky/moon.jpg" end
        skyInst.Parent = Lighting
    end
    if preset.atm then
        local atm = Instance.new("Atmosphere")
        atm:SetAttribute("_AdaptDuelsSky", true)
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
        clouds:SetAttribute("_AdaptDuelsSky", true)
        clouds.Cover = preset.clouds.cover or 0.5
        clouds.Density = preset.clouds.dens or 0.5
        clouds.Color = _vC3(preset.clouds.color)
        clouds.Parent = terrain
    end
    skyTheme = mode
end

function enableVividGraphics()
    if vividGraphicsEnabled and #_vividEffects > 0 then return end
    vividGraphicsEnabled = true
    for _, eff in ipairs(_vividEffects) do
        pcall(function() eff:Destroy() end)
    end
    _vividEffects = {}
    local color = Instance.new("ColorCorrectionEffect")
    color.Parent = Lighting
    color.Saturation = 0.6; color.Contrast = 0.4; color.Brightness = 0.05
    color.TintColor = Color3.fromRGB(255, 240, 220)
    table.insert(_vividEffects, color)
    local bloom = Instance.new("BloomEffect")
    bloom.Parent = Lighting
    bloom.Intensity = 0.8; bloom.Size = 24; bloom.Threshold = 1
    table.insert(_vividEffects, bloom)
    local atmosphere = Instance.new("Atmosphere")
    atmosphere.Parent = Lighting
    atmosphere.Density = 0.3; atmosphere.Offset = 0.25
    atmosphere.Color = Color3.fromRGB(199, 199, 255)
    atmosphere.Decay = Color3.fromRGB(106, 112, 125)
    atmosphere.Glare = 0.2; atmosphere.Haze = 1
    table.insert(_vividEffects, atmosphere)
    local sun = Instance.new("SunRaysEffect")
    sun.Parent = Lighting
    sun.Intensity = 0.2; sun.Spread = 0.8
    table.insert(_vividEffects, sun)
    local dof = Instance.new("DepthOfFieldEffect")
    dof.Parent = Lighting
    dof.FocusDistance = 25; dof.InFocusRadius = 10
    dof.NearIntensity = 0.2; dof.FarIntensity = 0.4
    table.insert(_vividEffects, dof)
    task.spawn(function()
        while vividGraphicsEnabled and color and color.Parent do
            color.Contrast = 0.35 + math.sin(tick() * 2) * 0.05
            task.wait(0.03)
        end
    end)
end

function disableVividGraphics()
    vividGraphicsEnabled = false
    for _, eff in ipairs(_vividEffects) do
        pcall(function() eff:Destroy() end)
    end
    _vividEffects = {}
end

function toggleVividGraphics(on)
    if on then enableVividGraphics() else disableVividGraphics() end
    saveAllSettings(true)
end

function applyHideButtons(state)
    hideButtonsEnabled = state
    if MobilePanel then
        for _, child in ipairs(MobilePanel:GetChildren()) do
            if child:IsA("TextButton") then
                child.Visible = not state
            end
        end
    end
end

function toggleHideButtons(on)
    applyHideButtons(on)
    if setHideButtonsVisual then setHideButtonsVisual(on) end
    saveAllSettings(true)
end

function SunUI.sun(parent, position, size, z)
    local root = SunUI.new("Frame", parent, {Name = "SeasonEmblem", Position = position,
        Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1, ZIndex = z})
    local glyph = SunUI.text(root, SunUI.themeMode == "Navidad" and "*" or "S", UDim2.new(), UDim2.fromScale(1, 1), size,
        SunUI.palette.coral, z + 1)
    glyph.Name, glyph.Font, glyph.TextXAlignment = "SeasonGlyph", Enum.Font.GothamBlack, Enum.TextXAlignment.Center
    return root
end
function SunUI.buildRays(_parent) end

function SunUI.sectionIcon(parent, name, position, size, color, z)
    local root = SunUI.new("Frame", parent, {Name = "SectionIcon", Position = position,
        Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1, ZIndex = z})
    local function line(x1, y1, x2, y2, thickness)
        local dx, dy = x2 - x1, y2 - y1
        local ink = SunUI.new("Frame", root, {Name = "IconInk", AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale((x1 + x2) / 2, (y1 + y2) / 2),
            Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) * size, thickness or 1.6),
            BackgroundColor3 = color, BorderSizePixel = 0, Rotation = math.deg(math.atan2(dy, dx)), ZIndex = z})
        SunUI.round(ink, 2)
    end
    local function box(x, y, w, h, radius, solid)
        local object = SunUI.new("Frame", root, {Name = "IconInk", Position = UDim2.fromScale(x, y),
            Size = UDim2.fromScale(w, h), BackgroundColor3 = color, BackgroundTransparency = solid and 0 or 1,
            BorderSizePixel = 0, ZIndex = z})
        SunUI.round(object, radius)
        if not solid then SunUI.stroke(object, color, 0, 1.4) end
        return object
    end
    if name == "Speed" then
        line(0.18, 0.22, 0.44, 0.5); line(0.44, 0.5, 0.18, 0.78)
        line(0.52, 0.22, 0.79, 0.5); line(0.79, 0.5, 0.52, 0.78)
    elseif name == "Custom" then
        line(0.5, 0.1, 0.83, 0.24); line(0.83, 0.24, 0.78, 0.62)
        line(0.78, 0.62, 0.5, 0.88); line(0.5, 0.88, 0.22, 0.62)
        line(0.22, 0.62, 0.17, 0.24); line(0.17, 0.24, 0.5, 0.1)
        line(0.36, 0.47, 0.47, 0.58); line(0.47, 0.58, 0.66, 0.37)
    elseif name == "Visual" then
        box(0.15, 0.15, 0.27, 0.27, 2, false)
        box(0.58, 0.15, 0.27, 0.27, 2, true)
        box(0.15, 0.58, 0.27, 0.27, 2, true)
        box(0.58, 0.58, 0.27, 0.27, 2, false)
    elseif name == "Settings" then
        line(0.5, 0.13, 0.82, 0.3); line(0.82, 0.3, 0.82, 0.77)
        line(0.82, 0.77, 0.18, 0.77); line(0.18, 0.77, 0.18, 0.3)
        line(0.18, 0.3, 0.5, 0.13); line(0.18, 0.3, 0.82, 0.3)
        line(0.5, 0.39, 0.5, 0.67); line(0.37, 0.54, 0.5, 0.67); line(0.63, 0.54, 0.5, 0.67)
    elseif name == "Music" then
        line(0.38, 0.15, 0.38, 0.72); line(0.38, 0.15, 0.78, 0.07); line(0.78, 0.07, 0.78, 0.64)
        box(0.13, 0.65, 0.26, 0.23, 8, true); box(0.54, 0.57, 0.25, 0.23, 8, true)
    elseif name == "Keybinds" then
        box(0.08, 0.22, 0.84, 0.56, 3, false)
        box(0.2, 0.37, 0.12, 0.12, 1, true)
        box(0.44, 0.37, 0.12, 0.12, 1, true)
        box(0.68, 0.37, 0.12, 0.12, 1, true)
        line(0.29, 0.64, 0.71, 0.64)
    end
    return root
end
function SunUI.colorSectionIcon(root, color)
    if not root then return end
    for _, object in ipairs(root:GetDescendants()) do
        if object:IsA("Frame") and object.Name == "IconInk" then object.BackgroundColor3 = color end
        if object:IsA("UIStroke") then object.Color = color end
    end
end

function SunUI.styleTabs()
    for _, button in ipairs(tabButtons or {}) do
        local active = button:GetAttribute("SunburnSelected") == true
        local color = getThemeColor()
        button.BackgroundColor3 = active and Color3.new(1, 1, 1) or SunUI.palette.panel
        button.BackgroundTransparency = active and 0 or 0.65
        local gradient = button:FindFirstChild("TabGradient")
        if gradient then
            gradient.Enabled = active
            if active then gradient.Color = ColorSequence.new(color:Lerp(SunUI.palette.panel, 0.79), SunUI.palette.panel) end
        end
        local edge = button:FindFirstChild("TabStroke")
        if edge then edge.Color = color; edge.Transparency = active and 0.67 or 1 end
        local caption = button:FindFirstChild("Caption")
        if caption then caption.TextColor3 = active and SunUI.palette.ink or SunUI.palette.muted end
        local marker = button:FindFirstChild("Underline")
        if marker then marker.Visible = active; marker.BackgroundColor3 = color end
        SunUI.colorSectionIcon(button:FindFirstChild("SectionIcon"), active and color or Color3.fromRGB(150, 133, 130))
    end
end

function SunUI.layout()
    if not main or not main.Parent or not SunUI.shapeRefs then return end
    local refs, width, height = SunUI.shapeRefs, SunUI.width or 360, SunUI.height or 560
    local function rect(object, x, y, w, h)
        if object then object.Position = UDim2.fromOffset(x, y); object.Size = UDim2.fromOffset(w, h) end
    end
    main.ClipsDescendants = true
    SunUI.round(main, 14)
    if SunUI.rays then SunUI.rays.Visible = false end
    if SunUI.halo then SunUI.halo.Visible = false end
    local edge = main:FindFirstChild("MainBorder")
    if edge then edge.Color = getThemeColor(); edge.Thickness = 1; edge.Transparency = 0.45 end
    refs.topLight.Visible, refs.horizon.Visible = false, false
    refs.railMark.Visible, refs.railCaption.Visible, refs.navCaption.Visible = false, false, false
    refs.brandCaption.Visible, SunUI.shapeLabel.Visible, SunUI.pageHint.Visible = false, false, false
    refs.navigation.BackgroundColor3, refs.navigation.BackgroundTransparency = SunUI.palette.base, 0.15
    refs.navStroke.Color, refs.navStroke.Transparency = SunUI.palette.edge, 0.72
    refs.headingPanel.BackgroundColor3, refs.headingPanel.BackgroundTransparency = SunUI.palette.base, 1
    refs.headingPanel.Visible = false
    rect(refs.header, 16, 11, width - 60, 30)
    rect(scriptLogoRef, 0, 0, width - 65, 30)
    scriptLogoRef.Font, scriptLogoRef.TextScaled = Enum.Font.GothamBold, false
    scriptLogoRef.TextSize, scriptLogoRef.TextXAlignment = 27, Enum.TextXAlignment.Left
    local constraint = scriptLogoRef:FindFirstChildOfClass("UITextSizeConstraint")
    if constraint then constraint.MinTextSize, constraint.MaxTextSize = 24, 29 end
    rect(refs.close, width - 38, 11, 26, 26)
    rect(SunUI.modeControl, 14, 47, width - 28, 27)
    rect(SunUI.searchBox, 14, 82, width - 28, 29)
    rect(refs.headingPanel, 8, 119, width - 16, height - 176)
    rect(refs.heading, 17, 123, width - 85, 23)
    refs.heading.Font, refs.heading.TextSize = Enum.Font.GothamBold, 17
    rect(SunUI.pageNumber, width - 66, 128, 48, 14)
    SunUI.pageNumber.TextSize = 9
    rect(refs.content, 11, 151, width - 22, height - 213)
    rect(refs.navigation, 12, height - 53, width - 24, 32)
    rect(refs.footer, 16, height - 18, width - 32, 12)
    rect(SunUI.heroScene.root, 0, 0, width, height)
    local oldFade = SunUI.heroScene.root:FindFirstChild("PortraitFade")
    if oldFade then oldFade.Visible = false end
    SunUI.heroScene.image.Visible = false
    SunUI.dragZone = 42
    for index, button in ipairs(tabButtons or {}) do
        rect(button, 4 + (index - 1) * 62, 3, 58, 26)
        local icon, caption, marker = button:FindFirstChild("SectionIcon"), button:FindFirstChild("Caption"), button:FindFirstChild("Underline")
        if icon then icon:Destroy() end
        if caption then
            rect(caption, 0, 0, 58, 26)
            caption.TextSize, caption.TextXAlignment = 10, Enum.TextXAlignment.Center
        end
        if marker then rect(marker, 15, 24, 28, 1) end
        SunUI.round(button, 6)
    end
    for _, object in ipairs(refs.content:GetDescendants()) do
        if (object:IsA("TextLabel") or object:IsA("TextBox") or object:IsA("TextButton")) and not object.TextScaled then
            local size = object:GetAttribute("SunburnBaseTextSize")
            if not size then size = object.TextSize; object:SetAttribute("SunburnBaseTextSize", size) end
            object.TextSize = math.floor(size * (SunUI.readableFactor or 1) + 0.5)
        end
    end
    for _, object in ipairs(refs.footer:GetChildren()) do if object:IsA("TextLabel") then object.TextSize = 8 end end
    SunUI.styleTabs()
    SunUI.refreshBackdrop()
end

function SunUI.floatingLayout(viewport)
    local portrait = viewport.X < 640 and viewport.Y > viewport.X
    local gap, scale = 6, math.clamp(floatingButtonScale or 1, 0.5, 2)
    local available = viewport.X - 24
    if portrait then
        scale = math.min(scale, (available - gap * 4) / (64 * 5))
    else
        local menuScale = SunUI.menuScale or math.min(0.9, (viewport.Y - 20) / 520)
        available = math.max(80, viewport.X - 360 * menuScale - 42)
        scale = math.min(scale, (available - gap) / 128)
    end
    scale = math.max(0.4, scale)
    local width, height = 64 * scale, 34 * scale
    local columns = math.clamp(math.floor((available + gap) / (width + gap)), 1, 5)
    return scale, columns, math.ceil(10 / columns), width, height, gap
end

function SunUI.fit()
    if not mainUIScale or not main or not main.Parent or not Workspace.CurrentCamera then return end
    local view = Workspace.CurrentCamera.ViewportSize
    local portrait = view.X < 640 and view.Y > view.X
    local available = view.Y - 20
    if portrait then
        local _, _, rows, _, bh, gap = SunUI.floatingLayout(view)
        available = math.max(220, available - 72 - rows * (bh + gap) - 28)
    end
    local scale = math.max(0.2, math.min((uiScaleValue or 90) / 100, (view.X - 24) / 360, available / 520))
    local height = math.clamp(math.floor(available / scale), 520, 620)
    SunUI.width, SunUI.height, SunUI.menuScale = 360, height, scale
    SunUI.readableFactor = math.clamp(0.9 / scale, 1, 1.32)
    main.Size, mainUIScale.Scale = UDim2.fromOffset(360, height), scale
    local point = main.Position
    local x, y = point.X.Offset, point.Y.Offset
    if portrait then x = (view.X - 360 * scale) / 2 end
    main.Position = UDim2.fromOffset(math.clamp(x, 10, math.max(10, view.X - 360 * scale - 10)),
        math.clamp(y, 10, math.max(10, available + 10 - height * scale)))
    SunUI.layout()
    if miniBtn and miniBtn.Parent then
        miniBtn.Position = UDim2.fromOffset(math.clamp(miniBtn.Position.X.Offset, 8, math.max(8, view.X - 72)),
            math.clamp(miniBtn.Position.Y.Offset, 8, math.max(8, view.Y - 36)))
    end
    if pbFrame and pbFrame.Parent and SunUI.hudScale then
        local hudScale = math.min(1, (view.X - 24) / 272)
        SunUI.hudScale.Scale = hudScale
        if not savedProgressBarPos then
            if portrait then
                pbFrame.Position = UDim2.fromOffset((view.X - 272 * hudScale) / 2, main.Position.Y.Offset + height * scale + 9)
            else pbFrame.Position = UDim2.fromOffset(view.X - 272 * hudScale - 12, 12) end
        else
            pbFrame.Position = UDim2.fromOffset(math.clamp(pbFrame.Position.X.Offset, 6, math.max(6, view.X - 272 * hudScale - 6)),
                math.clamp(pbFrame.Position.Y.Offset, 6, math.max(6, view.Y - 72 * hudScale - 6)))
        end
    end
end

-- Backward compatibility for saved settings; the menu keeps its rectangular layout.
function SunUI.setShape(_value) SunUI.sunShape = false; SunUI.fit() end

function SunUI.updateStealMarker() end
function SunUI.renderSteal(value, state)
    local color = getThemeColor()
    local active = state == "STEALING" or state == "APPROACH"
    SunUI.updateStealMarker()
    if SunUI.statusDot then
        SunUI.statusDot.BackgroundColor3 = state == "COMPLETE" and color or active and color or Color3.fromRGB(146, 129, 135)
    end
    if progressStatus then
        progressStatus.Text = state == "APPROACH" and "GET CLOSER" or state
        progressStatus.TextColor3 = state == "APPROACH" and SunUI.palette.coral or active and color or SunUI.palette.muted
    end
    if progressPct then progressPct.TextColor3 = value >= 1 and color or SunUI.palette.ink end
    if SunUI.lastStealState ~= state then
        SunUI.lastStealState = state
        local edge = pbFrame and pbFrame:FindFirstChild("OuterStroke")
        if edge then SunUI.tween(edge, {Transparency = state == "COMPLETE" and 0.15 or active and 0.37 or 0.56}, 0.22) end
    end
end

function SunUI.buildHud()
    pbFrame = SunUI.new("Frame", gui, {Name = "RivalHubAutoStealHud", Size = UDim2.fromOffset(272, 72),
        Position = UDim2.new(1, -284, 0, 12), BackgroundColor3 = Color3.new(1, 1, 1), Active = true, ZIndex = 50})
    SunUI.round(pbFrame, 10)
    SunUI.new("UIGradient", pbFrame, {Rotation = 90, Color = ColorSequence.new(SunUI.palette.panel, SunUI.palette.base)})
    local edge = SunUI.stroke(pbFrame, getThemeColor(), 0.5, 1); edge.Name = "OuterStroke"
    SunUI.hudScale = SunUI.new("UIScale", pbFrame, {Scale = 1})
    SunUI.hudScene, SunUI.progressTip = nil, nil
    local title = SunUI.text(pbFrame, "AUTO STEAL", UDim2.fromOffset(12, 8), UDim2.fromOffset(130, 17), 11, SunUI.palette.ink, 53)
    title.Font = Enum.Font.GothamBold
    SunUI.text(pbFrame, "discord.gg/sunburn", UDim2.fromOffset(12, 25), UDim2.fromOffset(170, 12), 8, SunUI.palette.muted, 53)
    progressPct = SunUI.text(pbFrame, "0%", UDim2.new(1, -69, 0, 6), UDim2.fromOffset(57, 30), 23, SunUI.palette.ink, 54)
    progressPct.Name, progressPct.Font, progressPct.TextXAlignment = "StealProgressPercent", Enum.Font.GothamBold, Enum.TextXAlignment.Right
    local track = SunUI.new("Frame", pbFrame, {Name = "StealProgressTrack", Position = UDim2.fromOffset(12, 42),
        Size = UDim2.fromOffset(248, 4), BackgroundColor3 = SunUI.palette.edge, BackgroundTransparency = 0.5,
        ClipsDescendants = true, ZIndex = 54})
    SunUI.round(track, 2)
    progressFill = SunUI.new("Frame", track, {Name = "StealProgressFill", Size = UDim2.fromScale(stealHud.value, 1),
        BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 55})
    SunUI.round(progressFill, 2)
    SunUI.new("UIGradient", progressFill, {Color = ColorSequence.new(getThemeColor(), SunUI.palette.coral)})
    SunUI.stealShine = nil
    stealHud.mode = SunUI.text(pbFrame, autoStealMode, UDim2.fromOffset(12, 53), UDim2.fromOffset(26, 12), 8, getThemeColor(), 55)
    progressStatus = SunUI.text(pbFrame, stealHud.state, UDim2.fromOffset(43, 53), UDim2.fromOffset(74, 12), 8, SunUI.palette.muted, 55)
    progressStatus.Name = "StealProgressStatus"
    stealHud.stats = SunUI.text(pbFrame, stealHud.statsText, UDim2.fromOffset(114, 53), UDim2.fromOffset(146, 12), 8, SunUI.palette.muted, 55)
    stealHud.stats.Name, stealHud.stats.TextXAlignment = "PerformanceStats", Enum.TextXAlignment.Right
    updateStealProgress(stealHud.value, stealHud.state)
    SunUI.drag(pbFrame, 38)
end

function SunUI.effectsLoop(root)
    local state = SunUI
    if state.effectConn then state.effectConn:Disconnect() end
    local accumulator, elapsed = 0, 0
    local connection
    connection = RunService.Heartbeat:Connect(function(dt)
        if not root.Parent or _mySession ~= _G.RivalHubSession then
            connection:Disconnect()
            if state.effectConn == connection then state.effectConn = nil end
            return
        end
        if not state.effects then return end
        local menuVisible = main and main.Parent and main.Visible
        local hudActive = pbFrame and pbFrame.Parent and pbFrame.Visible and stealHud.state == "STEALING"
        if not menuVisible and not hudActive then return end
        accumulator, elapsed = accumulator + dt, elapsed + dt
        if accumulator < 1 / 20 then return end
        accumulator = accumulator % (1 / 20)
        if menuVisible then
            SunUI.animateScene(state.heroScene, elapsed, 0.55)
            if state.sunShape and state.rays and state.rays.Parent then
                state.rays.Rotation = math.sin(elapsed * 0.17) * 1.3
                if state.haloStroke then state.haloStroke.Transparency = 0.80 + math.sin(elapsed * 0.8) * 0.025 end
            end
        end
        if hudActive then
            SunUI.animateScene(state.hudScene, elapsed, 0.45)
            if state.stealShine and state.stealShine.Parent then state.stealShine.Offset = Vector2.new(math.sin(elapsed * 1.4) * 0.8, 0) end
        end
    end)
    state.effectConn = connection
    root.Destroying:Connect(function()
        connection:Disconnect()
        if state.effectConn == connection then state.effectConn = nil end
        if progressTween then pcall(function() progressTween:Cancel() end); progressTween = nil end
        for _, tween in pairs(state.tweens) do pcall(function() tween:Cancel() end) end
        if state.backgroundTween then pcall(function() state.backgroundTween:Cancel() end) end
        state.animated, state.cards, state.scenes, state.tweens = {}, {}, {}, setmetatable({}, {__mode = "k"})
    end)
end

function SunUI.actionIcon(parent, name, position, size, color, z)
    local root = SunUI.new("Frame", parent, {Name = "ActionIcon", Position = position,
        Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = z})
    local function line(x1, y1, x2, y2)
        local dx, dy = x2 - x1, y2 - y1
        local ink = SunUI.new("Frame", root, {Name = "IconInk", AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale((x1 + x2) / 2, (y1 + y2) / 2),
            Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) * size, 2), Rotation = math.deg(math.atan2(dy, dx)),
            BackgroundColor3 = color, BorderSizePixel = 0, ZIndex = z})
        SunUI.round(ink, 1)
    end
    if name == "AutoLeft" or name == "AutoRight" then
        local head = name == "AutoLeft" and 0.15 or 0.85
        local tail = 1 - head
        line(tail, 0.5, head, 0.5); line(0.5, 0.18, head, 0.5); line(0.5, 0.82, head, 0.5)
    elseif name == "AutoBat" or name == "BatV2" then
        line(0.22, 0.83, 0.75, 0.2); line(0.35, 0.75, 0.85, 0.15); line(0.58, 0.16, 0.84, 0.36)
        line(0.13, 0.76, 0.32, 0.92)
    elseif name == "Carry" then
        line(0.2, 0.2, 0.5, 0.5); line(0.5, 0.5, 0.2, 0.8)
        line(0.5, 0.2, 0.8, 0.5); line(0.8, 0.5, 0.5, 0.8)
    elseif name == "Lagger1" or name == "Lagger2" then
        line(0.23, 0.15, 0.77, 0.15); line(0.23, 0.85, 0.77, 0.85)
        line(0.23, 0.15, 0.77, 0.85); line(0.77, 0.15, 0.23, 0.85)
    else
        local top, bottom = name == "Float" and 0.82 or 0.18, name == "Float" and 0.18 or 0.82
        line(0.5, top, 0.5, bottom)
        line(0.2, 0.5, 0.5, bottom); line(0.8, 0.5, 0.5, bottom)
        if name == "DropBR" then line(0.17, 0.92, 0.83, 0.92) end
    end
    return root
end

function SunUI.decorateMusic(button, name)
    local row = button.Parent
    row.Size = UDim2.new(1, -4, 0, 60)
    button.Position, button.Size = UDim2.fromOffset(5, 4), UDim2.new(1, -10, 1, -8)
    button.Name, button.TextTransparency = "MusicControl", 1
    button.BackgroundColor3, button.BackgroundTransparency = SunUI.palette.panel, 0.10
    button:SetAttribute("SunburnMusic", true)
    SunUI.round(button, 10)
    local edge = button:FindFirstChildOfClass("UIStroke")
    if edge then edge.Color = getThemeColor(); edge.Transparency = 0.80 end
    local cover = row:FindFirstChild("SongCover")
    if cover then
        cover.Position, cover.Size, cover.ZIndex = UDim2.fromOffset(15, 14), UDim2.fromOffset(32, 32), 16
        SunUI.round(cover, 8)
    else
        local disc = SunUI.new("Frame", button, {Name = "Record", Position = UDim2.fromOffset(10, 10),
            Size = UDim2.fromOffset(32, 32), BackgroundColor3 = SunUI.palette.edge, ZIndex = 14})
        SunUI.round(disc, 9)
        local rim = SunUI.new("Frame", disc, {Position = UDim2.fromOffset(7, 7), Size = UDim2.fromOffset(18, 18),
            BackgroundTransparency = 1, ZIndex = 15})
        SunUI.round(rim, "circle"); SunUI.stroke(rim, getThemeColor(), 0.38, 1)
        local center = SunUI.new("Frame", rim, {Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(6, 6),
            BackgroundColor3 = getThemeColor(), ZIndex = 16})
        SunUI.round(center, "circle")
    end
    local title = SunUI.text(button, name, UDim2.fromOffset(54, 5), UDim2.new(1, -92, 0, 23), 14, SunUI.palette.ink, 15)
    title.Font = Enum.Font.GothamBold
    local status = SunUI.text(button, "TAP TO PLAY", UDim2.fromOffset(55, 28), UDim2.new(1, -93, 0, 18), 8,
        SunUI.palette.muted, 15)
    status.Name = "MusicStatus"
    local play = SunUI.text(button, "▶", UDim2.new(1, -33, 0, 0), UDim2.fromOffset(27, 52), 14, getThemeColor(), 15)
    play:SetAttribute("SunburnAccent", true)
    play.TextXAlignment = Enum.TextXAlignment.Center
    local function refresh()
        local loading = string.sub(button.Text, 1, 8) == "CARGANDO"
        local playing = string.sub(button.Text, 1, 4) == "STOP"
        status.Text = loading and "LOADING AUDIO" or playing and "NOW PLAYING" or "TAP TO PLAY"
        status.TextColor3 = playing and getThemeColor() or SunUI.palette.muted
        play.Text = loading and "···" or playing and "Ⅱ" or "▶"
        if edge then edge.Transparency = playing and 0.44 or 0.80 end
    end
    button:GetPropertyChangedSignal("Text"):Connect(refresh)
    refresh()
end
function SunUI.finishControls(root)
    for _, object in ipairs(root:GetDescendants()) do
        if object:IsA("TextButton") and object.Text ~= "" and not object:GetAttribute("SunburnMusic") then
            local corner = object:FindFirstChildOfClass("UICorner")
            if corner then corner.CornerRadius = UDim.new(0, 9) end
            if object.Size.X.Scale > 0.5 then
                object.TextXAlignment = Enum.TextXAlignment.Left
                object.TextSize, object.Font = 12, Enum.Font.GothamBold
                if not object:FindFirstChildOfClass("UIPadding") then
                    SunUI.new("UIPadding", object, {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 34)})
                end
                SunUI.text(object, "›", UDim2.new(1, -18, 0, 0), UDim2.fromOffset(12, object.Size.Y.Offset > 0 and object.Size.Y.Offset or 32),
                    19, getThemeColor(), object.ZIndex + 1)
                local edge = object:FindFirstChildOfClass("UIStroke")
                if edge then edge.Transparency = 0.76; edge.Thickness = 1 end
            end
        end
    end
end
function SunUI.refreshAccents(color)
    for _, scene in ipairs(SunUI.scenes or {}) do SunUI.tintScene(scene, color) end
    SunUI.tintScene(SunUI.hudScene, color)
    if SunUI.pageNumber and SunUI.pageNumber.Parent then SunUI.pageNumber.TextColor3 = color end
    if SunUI.shapeRefs then
        SunUI.shapeRefs.topLight.BackgroundColor3 = color
        SunUI.shapeRefs.horizon.BackgroundColor3 = color
    end
    if stealHud.mode and stealHud.mode.Parent then stealHud.mode.TextColor3 = color end
    if gui and gui.Parent then
        for _, mark in ipairs(gui:GetDescendants()) do
            if mark.Name == "SeasonGlyph" and mark:IsA("TextLabel") then mark.Text = SunUI.themeMode == "Navidad" and "*" or "S"; mark.TextColor3 = SunUI.palette.coral end
        end
    end
    if gui and gui.Parent then
        for _, object in ipairs(gui:GetDescendants()) do
            if object:GetAttribute("SunburnAccent") and object:IsA("TextLabel") then object.TextColor3 = color end
            if object.Name == "ActiveMark" and object:IsA("Frame") then object.BackgroundColor3 = color end
            if object.Name == "ProgressTick" and object:IsA("Frame") then object.BackgroundColor3 = color end
            if object.Name == "MusicStatus" and object:IsA("TextLabel") and object.Text == "NOW PLAYING" then object.TextColor3 = color end
            if object.Name == "SunDisc" and object.Parent.Name == "SunEmblem" then
                local gradient = object:FindFirstChildOfClass("UIGradient")
                if gradient then gradient.Color = ColorSequence.new(SunUI.palette.ink, color) end
            end
            if object.Name == "SolarRay" and object.Parent.Name == "SunEmblem" then object.BackgroundColor3 = color end
        end
    end
end

function paintFloatingBtn(button, active)
    if not button or not button.Parent then return end
    local color = getThemeColor()
    local grad = button:FindFirstChild("BtnGrad")
    local surface = active and color:Lerp(SunUI.palette.base, 0.84) or SunUI.palette.base
    button.BackgroundColor3 = Color3.new(1, 1, 1)
    if grad then grad.Color = ColorSequence.new(surface, surface) end
    local edge = button:FindFirstChildOfClass("UIStroke")
    if edge then edge.Color = active and color or SunUI.palette.edge; edge.Transparency = active and 0.1 or 0.5 end
    local label = button:FindFirstChild("TextLabel")
    if label then label.TextColor3 = SunUI.palette.ink end
    local mark = button:FindFirstChild("ActiveMark")
    if mark then mark.Visible = active; mark.BackgroundColor3 = color end
end

function applyFloatingButtonScale()
    for _, uiScale in ipairs(_floatingUIScales) do
        if uiScale and uiScale.Parent then
            uiScale.Scale = SunUI.floatingLayout(Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(844, 390))
            local button = uiScale.Parent
            if button:IsA("GuiObject") and Workspace.CurrentCamera then
                local viewport = Workspace.CurrentCamera.ViewportSize
                local width, height = 64 * uiScale.Scale, 34 * uiScale.Scale
                if not button:GetAttribute("SunburnMoved") then
                    local x, y = getDefaultButtonPosition(button.Name)
                    button.Position = UDim2.fromOffset(x, y)
                end
                button.Position = UDim2.fromOffset(math.clamp(button.Position.X.Offset, 6, math.max(6, viewport.X - width - 6)),
                    math.clamp(button.Position.Y.Offset, 6, math.max(6, viewport.Y - height - 6)))
            end
        end
    end
    if SunUI.fit then SunUI.fit() end
end

local function drag(f, dragZoneHeight)
    local dn, ds, sp, di = false, nil, nil, nil
    local endConn = nil
    local zone = dragZoneHeight or 99999
    local function stopDrag()
        local wasDragging = dn
        dn = false
        di = nil
        if endConn then
            endConn:Disconnect()
            endConn = nil
        end
        if wasDragging and f == pbFrame then
            savedProgressBarPos = {XScale = f.Position.X.Scale, XOffset = f.Position.X.Offset,
                YScale = f.Position.Y.Scale, YOffset = f.Position.Y.Offset}
        end
        if wasDragging then task.defer(function() pcall(saveAllSettings) end) end
    end
    f.InputBegan:Connect(function(i)
        if uiLocked then return end
        if _isDraggingButton then return end
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            local framePos = f.AbsolutePosition
            local dragHeight = zone
            if f == main and SunUI.dragZone then dragHeight = SunUI.dragZone * (mainUIScale and mainUIScale.Scale or 1) end
            if i.Position.Y > framePos.Y + dragHeight then return end
            dn = true; ds = i.Position; sp = f.Position
            if endConn then endConn:Disconnect() end
            endConn = i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then stopDrag() end
            end)
        end
    end)
    f.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            stopDrag()
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            stopDrag()
        end
    end)
    f.InputChanged:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then di = i end
    end)
    UIS.InputChanged:Connect(function(i)
        if i == di and dn then
            if uiLocked then stopDrag(); return end
            if _isDraggingButton then return end
            if not ds or not sp then return end
            local nX = sp.X.Offset + (i.Position.X - ds.X)
            local nY = sp.Y.Offset + (i.Position.Y - ds.Y)
            f.Position = UDim2.new(sp.X.Scale, nX, sp.Y.Scale, nY)
        end
    end)
end

SunUI.drag = drag

_G.__RivalHubSpeedEngine = _G.__RivalHubSpeedEngine or {}
do
    local function blocked(hum)
        return not hum or hum.Health <= 0 or _isRagdollState(hum) or autoBatEnabled
            or autoLeftEnabled or autoRightEnabled or dropActive or _G.IsDropping
            or TPBatState.enabled or (_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2())
    end
    local function applyNow()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root or blocked(hum) then lastMoveDir = _V3zero; return end
        if useVenixCarryEngine then return end
        if _s2VelState.root ~= root then _hookVelHRP(_setupVelChecked(char)) end
        local direction = hum.MoveDirection
        if direction.Magnitude > 0 then lastMoveDir = direction
        else
            direction = nil
            if lastMoveDir.Magnitude > 0 then
                for key in pairs(MOVE_KEYS) do
                    if UIS:IsKeyDown(key) then direction = lastMoveDir; break end
                end
            end
        end
        _applyVelocitySpeed(direction, getActiveMoveSpeed(), root)
    end
    local function stop()
        if _G.__RivalHubSpeedEngine.conn then _G.__RivalHubSpeedEngine.conn:Disconnect(); _G.__RivalHubSpeedEngine.conn = nil end
        MVPVenixCarry:stop()
        lastMoveDir = _V3zero
    end
    local function start()
        stop()
        if useVenixCarryEngine then MVPVenixCarry:start() end
        _G.__RivalHubSpeedEngine.conn = RunService.RenderStepped:Connect(function()
            if _mySession ~= _G.RivalHubSession then stop(); return end
            applyNow()
        end)
    end
    _G.__RivalHubRefreshSpeedEngine = start
    _G.__RivalHubStopSpeedEngine = stop
    _G.__RivalHubApplySpeedNow = applyNow
    pcall(start)
    LP.CharacterRemoving:Connect(function() stop(); _s2VelState.root = nil end)
    LP.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        if _mySession ~= _G.RivalHubSession then return end
        _hookVelHRP(_setupVelChecked(char))
        start()
    end)
end

function setupMovementAndIndicators(char)
    if steppedConn then steppedConn:Disconnect(); steppedConn = nil end
    if movementLoop then movementLoop:Disconnect(); movementLoop = nil end

    local ccAcc = 0
    steppedConn = RunService.Heartbeat:Connect(function(dt)
        ccAcc = ccAcc + dt
        if ccAcc < 0.05 then return end
        ccAcc = 0
        local plist = _GetPlayersCached()
        for i = 1, #plist do
            local p = plist[i]
            if p ~= LP then
                local ch = p.Character
                if ch then
                    local parts = ch:GetChildren()
                    for j = 1, #parts do
                        local part = parts[j]
                        if part:IsA("BasePart") and part.CanCollide then
                            part.CanCollide = false
                        end
                    end
                end
            end
        end
    end)

    local frameCount, lastStats, statAccumulator = 0, _tick(), 0
    movementLoop = RunService.RenderStepped:Connect(function(dt)
        frameCount = frameCount + 1
        statAccumulator = statAccumulator + dt
        if statAccumulator >= 0.5 then
            local now = _tick()
            local fps = _floor(frameCount / math.max(now - lastStats, 0.01) + 0.5)
            frameCount, statAccumulator, lastStats = 0, 0, now
            local ping
            pcall(function() ping = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() end)
            if type(ping) ~= "number" then pcall(function() ping = LP:GetNetworkPing() * 1000 end) end
            local pingText = type(ping) == "number" and tostring(_floor(ping + 0.5)) or "--"
            stealHud.statsText = tostring(fps) .. " FPS  ·  PING: " .. pingText .. " MS"
            if stealHud.stats and stealHud.stats.Parent then stealHud.stats.Text = stealHud.statsText end
            if stealHud.mode and stealHud.mode.Parent then stealHud.mode.Text = autoStealMode end
            if SunUI.footerStats and SunUI.footerStats.Parent then SunUI.footerStats.Text = tostring(fps) .. " FPS  ·  " .. pingText .. " MS" end
        end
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
        if speedLabel and speedLabel.Parent then
            local displaySpeed = getActiveMoveSpeed()
            speedLabel.Text = string.format("VELOCIDAD: %.1f", displaySpeed)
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

function stopAllBackgroundTasks()
    if movementLoop then movementLoop:Disconnect(); movementLoop = nil end
    if steppedConn then steppedConn:Disconnect(); steppedConn = nil end
    stopEnemySpeed()
    if stretchEnabled then disableStretch() end
    if stretchConn then stretchConn:Disconnect(); stretchConn = nil end
    if stretchFovConn then stretchFovConn:Disconnect(); stretchFovConn = nil end
    if AntiRagdollV1.isRunning() then AntiRagdollV1.stop() end
    if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
    if antiDieEnabled then AntiDieModule.stop() end
    if antiBatEnabled then stopAntiBat() end
    if antiFlingEnabled then stopAntiFling() end
    stopBatCounter()
    if stopBatCounterV2 then stopBatCounterV2() end
    stopMedusaCounter()
    stopAutoSteal()
    disableAutoBat()
    stopAutoLeft()
    stopAutoRight()
    if _G.__RivalHubStopBatV2 then pcall(_G.__RivalHubStopBatV2) end
    if TPBatState and TPBatState.enabled and tpBatSetEnabled then pcall(tpBatSetEnabled, false) end
    if unwalkEnabled then stopUnwalk() end
    if antiLagEnabled then disableAntiLag() end
    if espEnabled then toggleESP(false) end
    if espLineEnabled then stopESPLine() end
    if dropActive then stopDropBrainrot() end
    if bodyLockEnabled then stopBodyLock() end
    _blSuppressCount = 0
    _blWasEnabled = false
    if _blRestoreTimer then pcall(task.cancel, _blRestoreTimer); _blRestoreTimer = nil end
    if _bodyLockConn then _bodyLockConn:Disconnect(); _bodyLockConn = nil end
    for _, t in ipairs(dropConnections) do
        if type(t) == "thread" then pcall(task.cancel, t)
        elseif type(t) == "RBXScriptConnection" then pcall(t.Disconnect, t) end
    end
    dropConnections = {}
    dropActive = false
    alPhase = 1
    arPhase = 1
    lastDropTime = 0
    medusaDebounce = false
    medusaLastUsed = 0
    if _G.__RivalHubStopSpeedEngine then pcall(_G.__RivalHubStopSpeedEngine) end
end

local _rivalHubSaveState = {
    lastAt = 0,
    queued = false,
    writing = false,
    dirty = false,
    revision = 0,
    retryCount = 0,
}
local function resolveRivalHubFileApi()
    local env = (type(getgenv) == "function" and getgenv()) or _G
    local synApi = rawget(env, "syn") or rawget(_G, "syn")
    local readCandidates = {rawget(env, "readfile"), synApi and synApi.readfile, rawget(_G, "readfile")}
    local writeCandidates = {rawget(env, "writefile"), synApi and synApi.writefile, rawget(_G, "writefile")}
    local readFn, writeFn
    for _, fn in ipairs(readCandidates) do if type(fn) == "function" then readFn = fn; break end end
    for _, fn in ipairs(writeCandidates) do if type(fn) == "function" then writeFn = fn; break end end
    return readFn, writeFn
end

local function rivalHubFileExists(path)
    local readFn = resolveRivalHubFileApi()
    if not readFn then return false end
    local ok, data = pcall(readFn, path)
    return ok and type(data) == "string"
end

function buildConfigTable()
    SunUI.modeBackgrounds[SunUI.themeMode] = backgroundIndex
    local config = {
        normalSpeed = NS, carrySpeed = CS,
        laggerSpeed1 = LAGGER_SPEED, laggerSpeed2 = LAGGER_CARRY_SPEED,
        stealRadius = CONFIG.STEAL_RANGE,
        holdMin = CONFIG.HOLD_MIN, holdMax = CONFIG.HOLD_MAX, entryDelay = CONFIG.ENTRY_DELAY, cooldown = CONFIG.COOLDOWN, primeRange = CONFIG.PRIME_RANGE,
        antiRagdollMode = antiRagdollMode, antiDieEnabled = antiDieEnabled,
        antiBat = antiBatEnabled,
        antiFling = antiFlingEnabled,
        autoSteal = CONFIG.AUTO_STEAL_ENABLED,
        autoBat = autoBatEnabled, autoLeft = autoLeftEnabled, autoRight = autoRightEnabled,
        medusaCounter = medusaCounterEnabled, batCounter = batCounterEnabled,
        batCounterV2 = batCounterV2Enabled, unwalkEnabled = unwalkEnabled,
        laggerToggled = laggerToggled, laggerCarryToggled = laggerCarryToggled,
        carryMode = speedMode, batAimbotSpeed = BAT_AIMBOT_SPEED,
        dropMode = dropMode, stretchEnabled = stretchEnabled, stretchFOV = stretchFOV,
        uiScale = uiScaleValue, animPack = currentAnimPack,
        espEnabled = espEnabled,
        espLineEnabled = espLineEnabled,
        vividGraphics = vividGraphicsEnabled,
        hideButtons = hideButtonsEnabled,
        antiLag = antiLagEnabled,
        skyTheme = skyTheme, mobileButtonPositions = savedButtonPositions,
        dropBrainrotKey = {kb = KB.DropBrainrot.kb and KB.DropBrainrot.kb.Name, gp = KB.DropBrainrot.gp and KB.DropBrainrot.gp.Name},
        autoLeftKey = {kb = KB.AutoLeft.kb and KB.AutoLeft.kb.Name, gp = KB.AutoLeft.gp and KB.AutoLeft.gp.Name},
        autoRightKey = {kb = KB.AutoRight.kb and KB.AutoRight.kb.Name, gp = KB.AutoRight.gp and KB.AutoRight.gp.Name},
        autoBatKey = {kb = KB.AutoBat.kb and KB.AutoBat.kb.Name, gp = KB.AutoBat.gp and KB.AutoBat.gp.Name},
        tpFloorKey = {kb = KB.TPFloor.kb and KB.TPFloor.kb.Name, gp = KB.TPFloor.gp and KB.TPFloor.gp.Name},
        guiHideKey = {kb = KB.GuiHide.kb and KB.GuiHide.kb.Name, gp = KB.GuiHide.gp and KB.GuiHide.gp.Name},
        carryToggleKey = {kb = KB.CarryToggle.kb and KB.CarryToggle.kb.Name, gp = KB.CarryToggle.gp and KB.CarryToggle.gp.Name},
        laggerModeKey = {kb = KB.LaggerMode.kb and KB.LaggerMode.kb.Name, gp = KB.LaggerMode.gp and KB.LaggerMode.gp.Name},
        batV2Key = {kb = KB.BatV2.kb and KB.BatV2.kb.Name, gp = KB.BatV2.gp and KB.BatV2.gp.Name},
        floatKey = {kb = KB.Float.kb and KB.Float.kb.Name, gp = KB.Float.gp and KB.Float.gp.Name},
        instaResetKey = {kb = KB.InstaReset.kb and KB.InstaReset.kb.Name, gp = KB.InstaReset.gp and KB.InstaReset.gp.Name},
        bodyLockEnabled = bodyLockEnabled, bodyLockRange = bodyLockRange,
        progressBarPos = savedProgressBarPos, lockUI = uiLocked,
        backgroundIndex = backgroundIndex,
        backgroundImageTransparency = backgroundImageTransparency,
        backgroundMode = backgroundMode, floatingButtonScale = floatingButtonScale,
        outfitIndex = currentOutfitIndex, vx7AvatarIndex = VX7A.index, themeColor = currentColorTheme,
        rivalTitleTheme = currentRivalTitleTheme,
        infiniteJumpEnabled = InfiniteJump.enabled == true,
        infiniteJumpMode = InfiniteJump.mode == "manual" and "manual" or "hold",
        autoStealMode = autoStealMode,
        useVenixCarryEngine = useVenixCarryEngine,
        softCarry = MVPVenixCarry.softStealEnabled,
        softCarrySpeed = MVPVenixCarry.softStealSpeed,
        softCarryRadius = MVPVenixCarry.softStealRadius,
        uiEffects = SunUI.effects, visualMode = SunUI.themeMode, seasonalSnow = SunUI.snowEnabled,
        introEnabled = SunUI.introEnabled, modeBackgrounds = SunUI.modeBackgrounds, uiDesignVersion = 6,

        mobileButtonsLocked = mobileButtonsLocked,
        batV2 = _G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() or false,
    }
    if main then
        local basePos = _G.__RivalHubMainOriginalPos or main.Position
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
        config.mobilePanelPos = {XScale = 0, XOffset = 10, YScale = 0, YOffset = 0}
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") then
                savedButtonPositions[btn.Name] = {X = btn.Position.X.Offset, Y = btn.Position.Y.Offset, Manual = btn:GetAttribute("SunburnMoved") == true}
            end
        end
        config.mobileButtonPositions = savedButtonPositions
    end
    return config
end

local function scheduleRivalHubSave(delaySeconds)
    if _rivalHubSaveState.queued then return end
    _rivalHubSaveState.queued = true
    task.delay(delaySeconds or 0.25, function()
        _rivalHubSaveState.queued = false
        if _G.RivalHubRunning and not _isResetting and not _isLoading then
            pcall(saveAllSettings, true)
        end
    end)
end

function saveAllSettings(force)
    if _isResetting or _isLoading then return true end

    local config = buildConfigTable()
    config.configVersion = 2
    config.userId = LP.UserId
    local encodedOk, canonicalJSON = pcall(function() return HS:JSONEncode(config) end)
    if not encodedOk then
        warn("[SUNBURN Save] Could not encode settings.")
        return false
    end
    if not force and canonicalJSON == _lastSavedJSON and not _rivalHubSaveState.dirty then
        return true
    end
    _rivalHubSaveState.dirty = true

    if _rivalHubSaveState.writing then
        scheduleRivalHubSave(0.25)
        return true
    end
    if not force and _tick() - _rivalHubSaveState.lastAt < 0.25 then
        scheduleRivalHubSave(0.25)
        return true
    end

    local readFn, writeFn = resolveRivalHubFileApi()
    if not readFn or not writeFn then
        warn("[SUNBURN Save] Executor file API is unavailable.")
        scheduleRivalHubSave(1)
        return false
    end

    _rivalHubSaveState.writing = true
    _rivalHubSaveState.revision = _rivalHubSaveState.revision + 1
    local writeConfig = config
    writeConfig.revision = _rivalHubSaveState.revision
    writeConfig.savedAt = os.time()
    local json = HS:JSONEncode(writeConfig)
    local ok = false

    for attempt = 1, 3 do
        local attemptOk = pcall(function()
            if rivalHubFileExists(CONFIG_FILE) then
                local previous = readFn(CONFIG_FILE)
                if type(previous) == "string" then writeFn(CONFIG_FILE .. ".backup", previous) end
            end
            writeFn(CONFIG_FILE, json)
            local readBack = readFn(CONFIG_FILE)
            if readBack ~= json then error("save verification failed") end
            HS:JSONDecode(readBack)
        end)
        if attemptOk then
            ok = true
            break
        end
        if attempt < 3 then task.wait(0.1 * attempt) end
    end

    _rivalHubSaveState.writing = false
    if ok then
        _rivalHubSaveState.lastAt = _tick()
        _rivalHubSaveState.retryCount = 0
        _lastSavedJSON = canonicalJSON
        _rivalHubSaveState.dirty = false
        local latestOk, latest = pcall(function()
            local latestConfig = buildConfigTable()
            latestConfig.configVersion = 2
            latestConfig.userId = LP.UserId
            return HS:JSONEncode(latestConfig)
        end)
        if not latestOk or latest ~= _lastSavedJSON then
            _rivalHubSaveState.dirty = true
            scheduleRivalHubSave(0.25)
        end
    else
        _rivalHubSaveState.retryCount = _rivalHubSaveState.retryCount + 1
        warn("[SUNBURN Save] Write or verification failed; will retry.")
        scheduleRivalHubSave(math.min(2, 0.5 * _rivalHubSaveState.retryCount))
    end
    return ok
end

task.spawn(function()
    task.wait(5)
    while _G.RivalHubRunning do
        task.wait(2)
        if gui and main and not _isLoading then pcall(saveAllSettings) end
    end
end)
pcall(function()
    game:BindToClose(function()
        pcall(saveAllSettings, true)
    end)
end)

do
    local readFn, writeFn = resolveRivalHubFileApi()
    if readFn and writeFn then
        local legacyPaths = {"BLESS_VS_" .. tostring(LP.UserId) .. ".json", "SUNBURN.json"}

        local okNew, _ = pcall(readFn, CONFIG_FILE)
        if not okNew then
            for _, oldPath in ipairs(legacyPaths) do
                local okOld, old = pcall(readFn, oldPath)
                if okOld and type(old) == "string" and #old > 0 then
                    pcall(writeFn, CONFIG_FILE, old)
                    warn("[SUNBURN] Config migrada de " .. oldPath .. " a " .. CONFIG_FILE)
                    break
                end
            end
        end
    end
end

function loadAllSettings()
    local readFn = resolveRivalHubFileApi()
    if not readFn or not rivalHubFileExists(CONFIG_FILE) then return false end
    local success, data = pcall(function() return HS:JSONDecode(readFn(CONFIG_FILE)) end)
    if not success or type(data) ~= "table" then return false end
    _isLoading = true

    local function num(v, fallback)
        local n = tonumber(v)
        if n == nil or n ~= n or n == math.huge or n == -math.huge then
            return fallback
        end
        return n
    end
    local function boolOr(v, fallback)
        if v == nil then return fallback end
        return v == true
    end

    NS                  = num(data.normalSpeed,       NS)
    CS                  = num(data.carrySpeed,        CS)
    LAGGER_SPEED        = num(data.laggerSpeed1,      LAGGER_SPEED)
    LAGGER_CARRY_SPEED  = num(data.laggerSpeed2,      LAGGER_CARRY_SPEED)
    CONFIG.STEAL_RANGE  = num(data.stealRadius,       CONFIG.STEAL_RANGE)
    CONFIG.HOLD_MIN     = num(data.holdMin,           CONFIG.HOLD_MIN)
    CONFIG.HOLD_MAX     = num(data.holdMax,           CONFIG.HOLD_MAX)
    CONFIG.ENTRY_DELAY  = num(data.entryDelay,        CONFIG.ENTRY_DELAY)
    CONFIG.COOLDOWN     = num(data.cooldown,          CONFIG.COOLDOWN)
    CONFIG.PRIME_RANGE  = num(data.primeRange,        CONFIG.PRIME_RANGE)

    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end

    if num(data.configVersion, 1) >= 2 and data.lockUI ~= nil then
        uiLocked = boolOr(data.lockUI, false)
    else
        uiLocked = false
    end
    mobileButtonsLocked = false

    if data.antiRagdollMode then
        antiRagdollMode = tostring(data.antiRagdollMode)
    else
        antiRagdollMode = data.antiRagdoll and "v2" or "off"
    end
    antiDieEnabled = boolOr(data.antiDieEnabled, false)
    antiBatEnabled = boolOr(data.antiBat, false)
    antiFlingEnabled = boolOr(data.antiFling, false)
    CONFIG.AUTO_STEAL_ENABLED = boolOr(data.autoSteal, false)
    autoBatEnabled = boolOr(data.autoBat, false)
    autoLeftEnabled = boolOr(data.autoLeft, false)
    autoRightEnabled = boolOr(data.autoRight, false)
    setAutoStealMode(data.autoStealMode or "75")
    useVenixCarryEngine = boolOr(data.useVenixCarryEngine, false)
    MVPVenixCarry.softStealSpeed = _clamp(num(data.softCarrySpeed, 30), 1, 500)
    MVPVenixCarry.softStealRadius = _clamp(num(data.softCarryRadius, 10), 1, 200)
    MVPVenixCarry:setSoftStealEnabled(boolOr(data.softCarry, false))
    SunUI.effects = boolOr(data.uiEffects, true)
    if type(data.modeBackgrounds) == "table" then SunUI.modeBackgrounds = data.modeBackgrounds end
    SunUI.snowEnabled = boolOr(data.seasonalSnow, true)
    SunUI.introEnabled = boolOr(data.introEnabled, true)
    SunUI.setMode(data.visualMode == "Normal" and "Normal" or "Navidad", false)

    mobileButtonsLocked = boolOr(data.mobileButtonsLocked, false)
    if _G.__RivalHubRefreshSpeedEngine then pcall(_G.__RivalHubRefreshSpeedEngine) end
    InfiniteJump.mode = data.infiniteJumpMode == "manual" and "manual" or "hold"
    InfiniteJump.enabled = boolOr(data.infiniteJumpEnabled, false)
    medusaCounterEnabled = boolOr(data.medusaCounter, false)
    batCounterEnabled = boolOr(data.batCounter, false)
    batCounterV2Enabled = boolOr(data.batCounterV2, false)
    unwalkEnabled = boolOr(data.unwalkEnabled, boolOr(data.unwalk, false))
    antiLagEnabled = boolOr(data.antiLag, false)
    laggerToggled = boolOr(data.laggerToggled, false)
    speedMode = boolOr(data.carryMode, false)
    laggerCarryToggled = boolOr(data.laggerCarryToggled, false)
    uiScaleValue = _clamp(num(data.uiScale, 90), 50, 150)
    if mainUIScale then mainUIScale.Scale = uiScaleValue / 100 end
    if pbScale then pbScale.Scale = uiScaleValue / 100 end
    espEnabled = boolOr(data.espEnabled, false)
    espLineEnabled = boolOr(data.espLineEnabled, false)
    if espEnabled then pcall(toggleESP, true) else pcall(toggleESP, false) end

    vividGraphicsEnabled = boolOr(data.vividGraphics, false)
    hideButtonsEnabled = boolOr(data.hideButtons, false)

    TPBatState.enabled = false

    currentColorTheme = COLOR_THEMES[data.themeColor] and data.themeColor or "Holly"
    selectedColor = COLOR_THEMES[currentColorTheme]
    task.defer(function() updateAllUIThemeColors(selectedColor) end)

    if data.rivalTitleTheme and RIVAL_TITLE_THEMES[data.rivalTitleTheme] then
        task.defer(function() applyRivalTitleTheme(data.rivalTitleTheme) end)
    end

    skyTheme = SKY_PRESETS[data.skyTheme] and data.skyTheme or "Off"
    if skyTheme ~= "Off" then pcall(applyCustomSky, skyTheme) end
    if skySelectorLabel then skySelectorLabel.Text = skyTheme end
    if data.animPack and ANIM_PACKS[data.animPack] then
        pcall(startAnimPack, data.animPack)
    else
        currentAnimPack = "Off"
        stopAnimPack()
    end
    local function lk(e, d)
        if not d then return end
        e.kb = d.kb and Enum.KeyCode[d.kb] or nil
        e.gp = d.gp and Enum.KeyCode[d.gp] or nil
    end
    lk(KB.DropBrainrot, data.dropBrainrotKey)
    lk(KB.AutoLeft, data.autoLeftKey)
    lk(KB.AutoRight, data.autoRightKey)
    lk(KB.AutoBat, data.autoBatKey)
    lk(KB.TPFloor, data.tpFloorKey)
    lk(KB.GuiHide, data.guiHideKey)
    lk(KB.CarryToggle, data.carryToggleKey)
    lk(KB.LaggerMode, data.laggerModeKey)
    lk(KB.BatV2, data.batV2Key)
    lk(KB.Float, data.floatKey)
    lk(KB.InstaReset, data.instaResetKey)
    if data.mobileButtonPositions then savedButtonPositions = data.mobileButtonPositions end
    if data.mobilePanelPos then savedMobilePanelPos = data.mobilePanelPos end
    if data.mainPosition and main and type(data.mainPosition) == "table" then
        main.Position = UDim2.new(
            num(data.mainPosition.XScale, 0),
            num(data.mainPosition.XOffset, 20),
            num(data.mainPosition.YScale, 0),
            num(data.mainPosition.YOffset, 2)
        )
    end
    if data.progressBarPos and type(data.progressBarPos) == "table" then
        savedProgressBarPos = data.progressBarPos
    end
    if data.bodyLockEnabled ~= nil then
        bodyLockEnabled = boolOr(data.bodyLockEnabled, false)
        if bodyLockEnabled then
            task.defer(function()
                if bodyLockSetVisual then bodyLockSetVisual(true) end
                startBodyLock()
            end)
        end
    end
    if data.bodyLockRange ~= nil then
        bodyLockRange = _clamp(num(data.bodyLockRange, 20), 5, 200)
        if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    end
    dropMode = num(data.dropMode, 1)
    stretchEnabled = boolOr(data.stretchEnabled, false)
    stretchFOV = num(data.stretchFOV, 120)
    BAT_AIMBOT_SPEED = num(data.batAimbotSpeed, BAT_AIMBOT_SPEED)
    BYPASS_AIMBOT_SPEED = BAT_AIMBOT_SPEED
    if State then State.bypassBatSpeed = BYPASS_AIMBOT_SPEED end

    backgroundIndex = _clamp(_floor(num(data.backgroundIndex, 1)), 1, #backgroundImages)
    backgroundImageTransparency = _clamp(num(data.backgroundImageTransparency, 0), 0, 1)

    if data.backgroundMode == "None" then
        backgroundMode = "None"
    else
        local savedN = nil
        if type(data.backgroundMode) == "string" then
            savedN = tonumber(string.match(data.backgroundMode, "^Background%s+(%d+)$"))
        end
        if type(savedN) == "number" and savedN >= 1 and savedN <= #backgroundImages then
            backgroundIndex = savedN
        end
        backgroundMode = "Background " .. backgroundIndex
    end

    floatingButtonScale = _clamp(num(data.floatingButtonScale, 1), 0.5, 2)
    if data.uiDesignVersion ~= 6 then savedButtonPositions = {}; savedProgressBarPos = nil end

    if type(data.outfitIndex) == "number"
       and type(OUTFITS) == "table"
       and #OUTFITS > 0
       and data.outfitIndex >= 1
       and data.outfitIndex <= #OUTFITS then
        currentOutfitIndex = data.outfitIndex
        task.defer(function()
            pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            if outfitSelectorLabel and OUTFITS[currentOutfitIndex] then
                outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
            end
        end)
    end

    if type(data.vx7AvatarIndex) == "number"
       and data.vx7AvatarIndex >= 1
       and data.vx7AvatarIndex <= #VX7A.labels - 1 then
        local _vx7Saved = data.vx7AvatarIndex
        task.defer(function()
            task.wait(1.5)
            pcall(VX7A.apply, _vx7Saved)
        end)
    end

    if vividGraphicsEnabled then
        task.defer(function() pcall(enableVividGraphics) end)
    else
        task.defer(function() pcall(disableVividGraphics) end)
    end
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    refreshSpeedModeLabel()
    _lastSavedJSON = HS:JSONEncode(buildConfigTable())
    _isLoading = false

    if data.batV2 == true and _G.__RivalHubStartBatV2 then
        task.defer(function()
            pcall(_G.__RivalHubStartBatV2)
            if mobSetBatV2 then mobSetBatV2(true) end
        end)
    end

    return true
end

function forceResetUI()
    if normalBox then normalBox.Text = tostring(NS) end
    if carryBox then carryBox.Text = tostring(CS) end
    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
    if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED) end
    if lagger2Box then lagger2Box.Text = tostring(LAGGER_CARRY_SPEED) end
    if batSpeedBox then batSpeedBox.Text = tostring(BYPASS_AIMBOT_SPEED) end
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    local function safeSet(fn, val) if fn then fn(val) end end
    safeSet(autoBatSetVisual, false)
    safeSet(autoLeftSetVisual, false)
    safeSet(autoRightSetVisual, false)
    safeSet(setBatCounterVisual, false)
    safeSet(setBatCounterV2Visual, false)
    safeSet(setMedusaVisual, false)
    safeSet(setUnwalkVisual, false)
    safeSet(setAntiLagVisual, false)
    safeSet(setLockUIVisual, false)
    safeSet(setInstaGrab, false)
    safeSet(setESPVIsual, false)
    safeSet(setESPLineVisual, false)
    safeSet(setVividVisual, false)
    safeSet(setHideButtonsVisual, false)
    safeSet(bodyLockSetVisual, false)
    safeSet(setAntiDieVisual, false)
    safeSet(setAntiBatVisual, false)
    safeSet(setAntiFlingVisual, false)
    safeSet(setAntiRagVisual, false)
    safeSet(infJumpSetVisual, false)
    if autoStealModeBtn then autoStealModeBtn.Text = autoStealMode end
    if SunUI.motorLabel then SunUI.motorLabel.Text = "Direct" end
    if SunUI.carrySetter then SunUI.carrySetter(false) end
    if SunUI.effectsSetter then SunUI.effectsSetter(SunUI.effects) end
    SunUI.setShape(false)
    if SunUI.snowSetter then SunUI.snowSetter(SunUI.snowEnabled) end
    if SunUI.introSetter then SunUI.introSetter(SunUI.introEnabled) end

    if SunUI.lockButtonsSetter then SunUI.lockButtonsSetter(false) end
    applyBackgroundMode(backgroundMode)
    if _G.__RivalHubRefreshSpeedEngine then pcall(_G.__RivalHubRefreshSpeedEngine) end
    safeSet(mobSetBatV2, false)
    if _G.__RivalHubStopBatV2 then pcall(_G.__RivalHubStopBatV2) end
    disableVividGraphics()
    applyHideButtons(false)
    if _G.stretchToggleSetter then _G.stretchToggleSetter(false) end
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
    if stopAntiBat then stopAntiBat() end
    if stopAntiFling then stopAntiFling() end
    if stopESPLine then stopESPLine() end
    skyTheme = "Off"
    pcall(applyCustomSky, "Off")
    if skySelectorLabel then skySelectorLabel.Text = "Off" end
    if antiDieEnabled then
        AntiDieModule.stop()
        antiDieEnabled = false
    end
    for _, ref in ipairs(keyButtonRefs) do
        local entry = ref.entry
        local label = (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None"
        ref.btn.Text = label
    end
    currentColorTheme = "Holly"
    selectedColor = COLOR_THEMES["Holly"]
    updateAllUIThemeColors(selectedColor)
    if miniBtn then
        local stroke = miniBtn:FindFirstChildOfClass("UIStroke")
        if stroke then stroke.Color = Color3.fromRGB(42, 43, 47) end
    end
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
                btn:SetAttribute("SunburnMoved", false)
                btn.Position = UDim2.new(0, defX, 0, defY)
            end
        end
    end
    if pbFrame then
        pbFrame.Position = UDim2.new(1, -334, 0, 14)
        savedProgressBarPos = nil
    end
    savedMobilePanelPos = nil
    if SunUI.fit then SunUI.fit() end
end

function resetToFactoryDefaults()
    _isResetting = true
    local ok, err = pcall(function()
        stopAutoSteal()
        stopBatCounter()
        if stopBatCounterV2 then stopBatCounterV2() end
        stopMedusaCounter()
        if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
        if antiDieEnabled then AntiDieModule.stop() end
        if antiBatEnabled and stopAntiBat then stopAntiBat() end
        if antiFlingEnabled and stopAntiFling then stopAntiFling() end
        if _G.__RivalHubStopBatV2 then pcall(_G.__RivalHubStopBatV2) end
        stopUnwalk()
        InfiniteJump.stop()
        InfiniteJump.setMode("hold")
        disableAutoBat()
        stopBodyLock()
        if espEnabled then toggleESP(false) end
        if espLineEnabled and stopESPLine then stopESPLine() end
        if stretchEnabled then disableStretch() end
        if antiLagEnabled then disableAntiLag() end
        if vividGraphicsEnabled then disableVividGraphics() end
        if hideButtonsEnabled then applyHideButtons(false) end
        if dropActive then stopDropBrainrot() end
        skyTheme = "Off"
        pcall(applyCustomSky, "Off")
        if skySelectorLabel then skySelectorLabel.Text = "Off" end
        if antiDieEnabled then AntiDieModule.stop(); antiDieEnabled = false end
        NS = 60; CS = 29; LAGGER_SPEED = 15; LAGGER_CARRY_SPEED = 24.5
        CONFIG.STEAL_RANGE = 61
        CONFIG.HOLD_MIN = 0.05
        CONFIG.HOLD_MAX = 0.15
        CONFIG.ENTRY_DELAY = 0.1
        CONFIG.COOLDOWN = 0.2
        CONFIG.PRIME_RANGE = 60
        speedMode = false; laggerToggled = false; laggerCarryToggled = false
        antiRagdollMode = "off"; antiDieEnabled = false
        antiBatEnabled = false
        antiFlingEnabled = false
        medusaCounterEnabled = false; batCounterEnabled = false; batCounterV2Enabled = false
        autoBatEnabled = false; autoLeftEnabled = false; autoRightEnabled = false
        unwalkEnabled = false; antiLagEnabled = false
        uiLocked = false; mobileButtonsLocked = false
        CONFIG.AUTO_STEAL_ENABLED = false
        setAutoStealMode("75")
        useVenixCarryEngine = false
        MVPVenixCarry:stop()
        MVPVenixCarry.softStealEnabled = false
        MVPVenixCarry.softStealSpeed = 30
        MVPVenixCarry.softStealRadius = 10
        SunUI.effects = true
        SunUI.editButtons = false
        if SunUI.editButtonsSetter then SunUI.editButtonsSetter(false) end
        SunUI.snowEnabled, SunUI.introEnabled = true, true
        SunUI.modeBackgrounds = {Normal = 1, Navidad = 1}
        SunUI.setMode("Navidad", false)

        SunUI.setShape(false)
        if _G._rivalHubStealModeSetter then pcall(_G._rivalHubStealModeSetter, "V1") end
        BAT_AIMBOT_SPEED = 55
        BYPASS_AIMBOT_SPEED = BAT_AIMBOT_SPEED
        if State then State.bypassBatSpeed = BYPASS_AIMBOT_SPEED end
        dropMode = 1; stretchEnabled = false; stretchFOV = 120
        uiScaleValue = 90
        if SunUI.fit then SunUI.fit() end
        if pbScale then pbScale.Scale = 1 end
        espEnabled = false; espLineEnabled = false; vividGraphicsEnabled = false; hideButtonsEnabled = false
        bodyLockEnabled = false; bodyLockRange = 20
        backgroundIndex = 1; backgroundImageTransparency = 0; backgroundMode = "Background 1"
        floatingButtonScale = 1
        currentAnimPack = "Off"; stopAnimPack()
        currentOutfitIndex = 1
        pcall(VX7A.stop)
        currentColorTheme = "Holly"; selectedColor = COLOR_THEMES["Holly"]
        currentRivalTitleTheme = "Holly"
        applyRivalTitleTheme("Holly")
        if main then main.Position = UDim2.new(0, 20, 0, 2); _G.__RivalHubMainOriginalPos = main.Position end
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
    if not ok then warn("[resetToFactoryDefaults]", err) end
    if ok then saveAllSettings(true) end
    return ok
end

function updateProgressBarVisibility()
    if pbFrame then pbFrame.Visible = true end
end

function applyShimmerToText(obj, speed, baseColor)
    speed = speed or 0.8
    local color = baseColor or Color3.fromRGB(215, 215, 225)
    local grad = Instance.new("UIGradient", obj)
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, color),
        ColorSequenceKeypoint.new(0.3, color:Lerp(Color3.new(0.15,0.15,0.15), 0.25)),
        ColorSequenceKeypoint.new(0.5, color:Lerp(Color3.new(1,1,1), 0.55)),
        ColorSequenceKeypoint.new(0.7, color:Lerp(Color3.new(0.15,0.15,0.15), 0.25)),
        ColorSequenceKeypoint.new(1, color),
    })
    grad.Rotation = 45
    grad.Offset = Vector2.new(0,0)
    task.spawn(function()
        local t = 0
        while grad and grad.Parent do
            t = t + 0.02
            grad.Offset = Vector2.new(math.sin(t * speed) * 0.4, 0)
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, color),
                ColorSequenceKeypoint.new(0.30, color:Lerp(Color3.new(0.15,0.15,0.15), 0.25)),
                ColorSequenceKeypoint.new(0.50, color:Lerp(Color3.new(1,1,1), 0.55)),
                ColorSequenceKeypoint.new(0.70, color:Lerp(Color3.new(0.15,0.15,0.15), 0.25)),
                ColorSequenceKeypoint.new(1.00, color),
            })
            task.wait(0.04)
        end
    end)
    return grad
end

function getDefaultButtonPosition(name)
    local map = {DropBR = 0, AutoLeft = 1, AutoBat = 2, AutoRight = 3, TpDown = 4, Carry = 5, Lagger1 = 6, Lagger2 = 7, BatV2 = 8, Float = 9}
    local index = map[name] or 0
    local view = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(844, 390)
    local _, cols, rows, w, h, gap = SunUI.floatingLayout(view)
    local totalW, totalH = cols * (w + gap) - gap, rows * (h + gap) - gap
    local portrait = view.X < 640 and view.Y > view.X
    local x = portrait and (view.X - totalW) / 2 or view.X - totalW - 12
    local y = portrait and view.Y - totalH - 14 or 94
    return x + (index % cols) * (w + gap), y + math.floor(index / cols) * (h + gap)
end

local function tpBatDisconnectAntiDie()
    for _, conn in ipairs(TPBatState.antiDieConnections) do
        pcall(function() conn:Disconnect() end)
    end
    TPBatState.antiDieConnections = {}
end

local function tpBatHookAntiDie(character)
    tpBatDisconnectAntiDie()
    if not TPBatState.enabled or not character then return end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    pcall(function()
        humanoid.BreakJointsOnDeath = false
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Dying, false)
    end)
    local _antiDieCooldown = false
    table.insert(TPBatState.antiDieConnections,
        humanoid:GetPropertyChangedSignal("Health"):Connect(function()
            if _antiDieCooldown then return end
            if TPBatState.enabled and humanoid.Parent and humanoid.Health <= 0 then
                _antiDieCooldown = true
                task.defer(function()
                    pcall(function()
                        if humanoid and humanoid.Parent then
                            humanoid.Health = humanoid.MaxHealth
                            humanoid:ChangeState(Enum.HumanoidStateType.Running)
                        end
                    end)
                    task.wait(0.5)
                    _antiDieCooldown = false
                end)
            end
        end)
    )
end

local function tpBatFindBat()
    local character = LP.Character
    if not character then return nil end
    local function isBat(tool)
        if not tool:IsA("Tool") then return false end
        local name = tool.Name:lower()
        return name:find("bat") ~= nil or name:find("slap") ~= nil
    end
    for _, child in ipairs(character:GetChildren()) do
        if isBat(child) then return child end
    end
    local backpack = LP:FindFirstChildOfClass("Backpack")
    if not backpack then return nil end
    for _, child in ipairs(backpack:GetChildren()) do
        if isBat(child) then
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                pcall(function() humanoid:EquipTool(child) end)
            end
            return child
        end
    end
    return nil
end

local function tpBatSwing()
    if TPBatState.hitCooldown then return end
    TPBatState.hitCooldown = true
    pcall(function()
        local bat = tpBatFindBat()
        if not bat then return end
        bat:Activate()
        local ev = bat:FindFirstChildWhichIsA("RemoteEvent", true)
        if ev then pcall(function() ev:FireServer() end) end
    end)
    task.delay(0.05, function()
        TPBatState.hitCooldown = false
    end)
end

local function tpBatTick()
    if not TPBatState.enabled then return end
    local character = LP.Character
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not root or not humanoid or humanoid.Health <= 0 then return end

    local closestPlayer, closestDistance = nil, math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character then
            local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
            local targetHumanoid = player.Character:FindFirstChildOfClass("Humanoid")
            if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then
                local distance = (root.Position - targetRoot.Position).Magnitude
                if distance < closestDistance then
                    closestDistance = distance
                    closestPlayer = player
                end
            end
        end
    end

    if not closestPlayer or closestDistance > 100 then return end
    local targetRoot = closestPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not targetRoot then return end

    -- TP suave con Lerp + zerear velocidad en cada frame para no salir volando
    local targetPos = targetRoot.Position + Vector3.new(0, 0.9, 0)
    if closestDistance > 5 then
        root.CFrame = CFrame.new(targetPos, targetRoot.Position)
    elseif closestDistance > 2 then
        root.CFrame = CFrame.new(root.Position:Lerp(targetPos, 0.35), targetRoot.Position)
    end

    pcall(function()
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end)

    local cam = workspace.CurrentCamera
    if cam then
        cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position + Vector3.new(0, 0.5, 0))
    end

    tpBatSwing()
end

function tpBatSetEnabled(value)
    TPBatState.enabled = value == true
    if TPBatState.enabled then
        tpBatHookAntiDie(LP.Character)
        if TPBatState.connection then
            TPBatState.connection:Disconnect()
            TPBatState.connection = nil
        end
        TPBatState.connection = RunService.Heartbeat:Connect(tpBatTick)
    else
        if TPBatState.connection then
            TPBatState.connection:Disconnect()
            TPBatState.connection = nil
        end
        tpBatDisconnectAntiDie()
        local character = LP.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if root then
            pcall(function()
                if root.SetNetworkOwner then root:SetNetworkOwner(LP) end
            end)
        end
    end
end

LP.CharacterAdded:Connect(function(character)
    if TPBatState.enabled then
        task.wait(0.1)
        tpBatHookAntiDie(character)
    end
end)


local _MVPPingLaggerScreen = nil
function openMVPPingLagger()
    if _MVPPingLaggerScreen and _MVPPingLaggerScreen.Parent then
        local existingMain = _MVPPingLaggerScreen:FindFirstChild("MainFrame")
        if existingMain then existingMain.Visible = true end
        return _MVPPingLaggerScreen
    end
    -- Galaxy Ping Lagger integrado en MVP
    -- PC + Controller keybind | Customizable | Auto-save | Auto Brainrot Detection | Modos LOW/MED/HIGH

    local UserInputService = game:GetService("UserInputService")
    local TweenService     = game:GetService("TweenService")
    local HttpService      = game:GetService("HttpService")
    local Players          = game:GetService("Players")
    local RunService       = game:GetService("RunService")

    local plr              = Players.LocalPlayer
    local plrGui           = plr:WaitForChild("PlayerGui")

    -- ══════════════════════════════════════════════════════════════════════
    -- CONFIG & SAVE
    -- ══════════════════════════════════════════════════════════════════════
    local CONFIG_FILE = "SunburnPing.json"

    local DEFAULT_CFG = {
        power         = 100000,
        interval      = 0.125,
        keybindKb     = "F",
        keybindGp     = "ButtonR2",
        autoBrainrot  = true,
        mode          = "LOW",
    }

    local MODES = {
        LOW  = { power = 100000, interval = 0.125  },
        MED  = { power = 100000, interval = 0.12   },
        HIGH = { power = 100000, interval = 0.0125 },
    }

    local cfg = {
        power         = DEFAULT_CFG.power,
        interval      = DEFAULT_CFG.interval,
        keybindKb     = DEFAULT_CFG.keybindKb,
        keybindGp     = DEFAULT_CFG.keybindGp,
        autoBrainrot  = DEFAULT_CFG.autoBrainrot,
        mode          = DEFAULT_CFG.mode,
    }

    local function resolveKb(name)
        if not name or name == "" or name == "None" then return nil end
        local ok, val = pcall(function() return Enum.KeyCode[name] end)
        return (ok and val) or nil
    end

    local function saveConfig()
        local ok, encoded = pcall(function() return HttpService:JSONEncode(cfg) end)
        if ok and encoded and writefile then
            pcall(writefile, CONFIG_FILE, encoded)
        end
    end

    local function loadConfig()
        if not (isfile and readfile and isfile(CONFIG_FILE)) then return end
        local ok, data = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
        if not ok or type(data) ~= "table" then return end

        cfg.power         = tonumber(data.power) or DEFAULT_CFG.power
        cfg.interval      = tonumber(data.interval) or DEFAULT_CFG.interval
        cfg.keybindKb     = type(data.keybindKb) == "string" and data.keybindKb or DEFAULT_CFG.keybindKb
        cfg.keybindGp     = type(data.keybindGp) == "string" and data.keybindGp or DEFAULT_CFG.keybindGp
        cfg.autoBrainrot  = type(data.autoBrainrot) == "boolean" and data.autoBrainrot or DEFAULT_CFG.autoBrainrot
        cfg.mode          = type(data.mode) == "string" and MODES[data.mode] and data.mode or DEFAULT_CFG.mode

        local m = MODES[cfg.mode]
        if m then
            cfg.power    = m.power
            cfg.interval = m.interval
        end
    end

    loadConfig()

    local active            = false
    local listeningFor      = nil
    local remote            = nil
    local brainrotMode      = false
    local lastBrainrotState = false
    local manualOverride    = false

    -- ══════════════════════════════════════════════════════════════════════
    -- COLOURS (transparente, igual que el MVP)
    -- ══════════════════════════════════════════════════════════════════════
    local C = {
        bg = SunUI.palette.panel, panel = SunUI.palette.panel, card = SunUI.palette.panel,
        gold1 = SunUI.palette.edge, gold2 = SunUI.palette.panel, gold3 = getThemeColor(),
        glow = getThemeColor(), white = SunUI.palette.ink, dim = SunUI.palette.muted,
        green = Color3.fromRGB(188, 218, 135), yellow = Color3.fromRGB(255, 218, 107), red = SunUI.palette.coral,
        waiting = SunUI.palette.coral, inputBg = SunUI.palette.panel, discord = SunUI.palette.coral,
    }
    local T = {bg = 0.08, panel = 0.06, card = 0.10, header = 0.02, inputBg = 0.08}

    local MODE_TEXT_COLORS = {
        LOW  = Color3.fromRGB(80, 230, 120),
        MED  = SunUI.palette.coral,
        HIGH = SunUI.palette.coral,
    }

    -- ══════════════════════════════════════════════════════════════════════
    -- DESTROY OLD GUI
    -- ══════════════════════════════════════════════════════════════════════
    for _, kid in pairs(plrGui:GetChildren()) do
        if kid.Name == "SunburnPingGui" then kid:Destroy() end
    end

    local screen = Instance.new("ScreenGui")
    screen.Name         = "SunburnPingGui"
    screen.ResetOnSpawn = false
    screen.DisplayOrder = 60
    screen.IgnoreGuiInset = true
    screen.Parent       = plrGui

    -- ══════════════════════════════════════════════════════════════════════
    -- HELPERS
    -- ══════════════════════════════════════════════════════════════════════
    local function applyGradient(parent, c1, c2, rotation)
        local g = Instance.new("UIGradient", parent)
        g.Color    = ColorSequence.new({ ColorSequenceKeypoint.new(0,c1), ColorSequenceKeypoint.new(1,c2) })
        g.Rotation = rotation or 135
        return g
    end

    local function tw(obj, props, t)
        TweenService:Create(obj,
            TweenInfo.new(t or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            props):Play()
    end

    local function makeDraggable(frame)
        local dragging, dragStart, startPos
        frame.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch then
                dragging  = true
                dragStart = i.Position
                startPos  = frame.Position
                i.Changed:Connect(function()
                    if i.UserInputState == Enum.UserInputState.End then dragging = false end
                end)
            end
        end)
        frame.InputChanged:Connect(function(i)
            if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
                          or i.UserInputType == Enum.UserInputType.Touch) then
                local d = i.Position - dragStart
                frame.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + d.X,
                    startPos.Y.Scale, startPos.Y.Offset + d.Y)
            end
        end)
    end

    local function isGamepad(kc)
        local n = kc.Name
        return n:sub(1,6)=="Button" or n:sub(1,10)=="Thumbstick"
            or n:sub(1,4)=="DPad" or n=="ButtonSelect" or n=="ButtonStart"
    end

    local BLACKLISTED = {
        [Enum.KeyCode.Escape]      = true,
        [Enum.KeyCode.LeftControl] = true,
        [Enum.KeyCode.Unknown]     = true,
    }

    -- ══════════════════════════════════════════════════════════════════════
    -- MAIN WINDOW
    -- ══════════════════════════════════════════════════════════════════════
    local function addAnimeScene(frame)
        local scene = SunUI.scene(frame, frame.ZIndex, {sunSize = 55, sunX = 0.78, sunY = 0.43,
            horizon = 0.61, compact = true, scrim = true, corner = 16,
            image = SunUI.asset(backgroundIndex)})
        scene.image.Name = "SunburnScene"
        scene.image.Visible = scene.useImage and backgroundMode ~= "None"
        SunUI.tintScene(scene, getThemeColor())
        table.insert(SunUI.scenes, scene)
    end
    local MAIN_W, MAIN_H = 248, 158

    local mainFrame = Instance.new("Frame")
    mainFrame.Name             = "MainFrame"
    mainFrame.Size             = UDim2.new(0, MAIN_W, 0, MAIN_H)
    mainFrame.Position         = UDim2.new(0.5, -MAIN_W/2, 0.5, -MAIN_H/2)
    mainFrame.BackgroundColor3 = C.bg
    mainFrame.BackgroundTransparency = T.bg
    mainFrame.BorderSizePixel  = 0
    mainFrame.Active           = true
    mainFrame.ClipsDescendants = false
    mainFrame.Parent           = screen
    Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)
    applyGradient(mainFrame, C.bg, SunUI.palette.panel, 160)
    addAnimeScene(mainFrame)

    local mainStroke = Instance.new("UIStroke", mainFrame)
    mainStroke.Color        = C.gold1
    mainStroke.Thickness    = 1.5
    mainStroke.Transparency = 0.35

    makeDraggable(mainFrame)

    -- Header
    local header = Instance.new("Frame", mainFrame)
    header.Size             = UDim2.new(1,0,0,38)
    header.BackgroundColor3 = C.gold1
    header.BackgroundTransparency = T.header
    header.BorderSizePixel  = 0
    header.ZIndex           = 2
    Instance.new("UICorner", header).CornerRadius = UDim.new(0,16)
    applyGradient(header, C.gold1, C.gold2, 135)

    local headerFill = Instance.new("Frame", mainFrame)
    headerFill.Size             = UDim2.new(1,0,0,8)
    headerFill.Position         = UDim2.new(0,0,0,30)
    headerFill.BackgroundColor3 = C.gold1
    headerFill.BackgroundTransparency = T.header
    headerFill.BorderSizePixel  = 0
    headerFill.ZIndex           = 2
    applyGradient(headerFill, C.gold1, C.gold2, 135)

    local titleLbl = Instance.new("TextLabel", header)
    titleLbl.Size               = UDim2.new(1,-88,1,0)
    titleLbl.Position           = UDim2.new(0,10,0,0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text               = "SUNBURN / PING"
    titleLbl.TextColor3         = C.white
    titleLbl.Font               = Enum.Font.GothamBlack
    titleLbl.TextSize           = 10
    titleLbl.TextXAlignment     = Enum.TextXAlignment.Left
    titleLbl.ZIndex             = 3

    -- Status pill
    local statusPill = Instance.new("Frame", header)
    statusPill.Size             = UDim2.new(0,40,0,16)
    statusPill.Position         = UDim2.new(1,-74,0.5,-8)
    statusPill.BackgroundColor3 = SunUI.palette.edge
    statusPill.BackgroundTransparency = 0.15
    statusPill.BorderSizePixel  = 0
    statusPill.ZIndex           = 3
    Instance.new("UICorner", statusPill).CornerRadius = UDim.new(1,0)

    local statusLbl = Instance.new("TextLabel", statusPill)
    statusLbl.Size              = UDim2.new(1,0,1,0)
    statusLbl.BackgroundTransparency = 1
    statusLbl.Text              = "OFF"
    statusLbl.TextColor3        = C.red
    statusLbl.Font              = Enum.Font.GothamBlack
    statusLbl.TextSize          = 8
    statusLbl.ZIndex            = 4

    -- Settings emoji button
    local settingsEmojiBtn = Instance.new("TextButton", header)
    settingsEmojiBtn.Size             = UDim2.new(0,24,0,24)
    settingsEmojiBtn.Position         = UDim2.new(1,-28,0.5,-12)
    settingsEmojiBtn.BackgroundColor3 = SunUI.palette.edge
    settingsEmojiBtn.BackgroundTransparency = 0.15
    settingsEmojiBtn.BorderSizePixel  = 0
    settingsEmojiBtn.AutoButtonColor  = false
    settingsEmojiBtn.Text             = "≡"
    settingsEmojiBtn.TextColor3       = C.white
    settingsEmojiBtn.Font             = Enum.Font.GothamBlack
    settingsEmojiBtn.TextSize         = 14
    settingsEmojiBtn.ZIndex           = 23
    Instance.new("UICorner", settingsEmojiBtn).CornerRadius = UDim.new(0,6)
    settingsEmojiBtn.MouseEnter:Connect(function()
        tw(settingsEmojiBtn,{BackgroundColor3=C.gold1},0.1)
    end)
    settingsEmojiBtn.MouseLeave:Connect(function()
        tw(settingsEmojiBtn,{BackgroundColor3=SunUI.palette.edge},0.1)
    end)

    -- Activate button
    local activateBtn = Instance.new("TextButton", mainFrame)
    activateBtn.Size             = UDim2.new(1,-20,0,32)
    activateBtn.Position         = UDim2.new(0,10,0,48)
    activateBtn.BackgroundColor3 = C.card
    activateBtn.BackgroundTransparency = T.card
    activateBtn.BorderSizePixel  = 0
    activateBtn.AutoButtonColor  = false
    activateBtn.Text             = ""
    activateBtn.ZIndex           = 3
    Instance.new("UICorner", activateBtn).CornerRadius = UDim.new(0,8)
    local activateGrad = applyGradient(activateBtn, C.gold1, C.gold2, 135)

    local activateStroke = Instance.new("UIStroke", activateBtn)
    activateStroke.Color        = C.gold3
    activateStroke.Thickness    = 1.2
    activateStroke.Transparency = 0.4

    local activateLbl = Instance.new("TextLabel", activateBtn)
    activateLbl.Size            = UDim2.new(1,0,1,0)
    activateLbl.BackgroundTransparency = 1
    activateLbl.Text            = "ACTIVATE"
    activateLbl.TextColor3      = C.white
    activateLbl.Font            = Enum.Font.GothamBlack
    activateLbl.TextSize        = 11
    activateLbl.ZIndex          = 5

    -- ══════════════════════════════════════════════════════════════════════
    -- MODE (LOW / MED / HIGH)
    -- ══════════════════════════════════════════════════════════════════════
    local modeRow = Instance.new("Frame", mainFrame)
    modeRow.Size             = UDim2.new(1,-20,0,26)
    modeRow.Position         = UDim2.new(0,10,0,90)
    modeRow.BackgroundColor3 = C.card
    modeRow.BackgroundTransparency = T.card
    modeRow.BorderSizePixel  = 0
    modeRow.ZIndex           = 3
    Instance.new("UICorner", modeRow).CornerRadius = UDim.new(0,7)
    local modeRowStroke = Instance.new("UIStroke", modeRow)
    modeRowStroke.Color = C.glow
    modeRowStroke.Thickness = 1
    modeRowStroke.Transparency = 0.5

    local modeButtons = {}
    local modeList = {"LOW", "MED", "HIGH"}
    local modeBtnW = (MAIN_W - 16 - 8) / 3

    local function refreshModeButtons()
        for name, btn in pairs(modeButtons) do
            if cfg.mode == name then
                btn.TextColor3 = MODE_TEXT_COLORS[name]
            else
                btn.TextColor3 = C.dim
            end
        end
    end

    for i, name in ipairs(modeList) do
        local btn = Instance.new("TextButton", modeRow)
        btn.Size             = UDim2.new(0, modeBtnW - 4, 0, 18)
        btn.Position         = UDim2.new(0, 4 + (i-1) * (modeBtnW - 4) + (i-1) * 2, 0.5, -9)
        btn.BackgroundColor3 = SunUI.palette.panel
        btn.BackgroundTransparency = 0.4
        btn.BorderSizePixel  = 0
        btn.AutoButtonColor  = false
        btn.Text             = name
        btn.TextColor3       = C.dim
        btn.Font             = Enum.Font.GothamBold
        btn.TextSize         = 9
        btn.ZIndex           = 4
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0,5)

        btn.MouseButton1Click:Connect(function()
            cfg.mode = name
            local m = MODES[name]
            if m then
                cfg.power    = m.power
                cfg.interval = m.interval
            end
            refreshModeButtons()
            saveConfig()
        end)

        modeButtons[name] = btn
    end

    refreshModeButtons()

    -- ══════════════════════════════════════════════════════════════════════
    -- DISCORD LINK
    -- ══════════════════════════════════════════════════════════════════════
    local discordLbl = Instance.new("TextLabel", mainFrame)
    discordLbl.Size             = UDim2.new(1,-16,0,18)
    discordLbl.Position         = UDim2.new(0,10,0,128)
    discordLbl.BackgroundTransparency = 1
    discordLbl.Text             = "discord.gg/sunburn"
    discordLbl.TextColor3       = C.discord
    discordLbl.Font             = Enum.Font.GothamBold
    discordLbl.TextSize         = 9
    discordLbl.ZIndex           = 3

    -- ══════════════════════════════════════════════════════════════════════
    -- SETTINGS PANEL
    -- ══════════════════════════════════════════════════════════════════════
    local SET_W, SET_H = 248, 340

    local settingsFrame = Instance.new("Frame")
    settingsFrame.Name             = "SettingsPanel"
    settingsFrame.Size             = UDim2.new(0,SET_W,0,SET_H)
    settingsFrame.Position         = UDim2.new(0.5,-SET_W/2,0.5,-SET_H/2)
    settingsFrame.BackgroundColor3 = C.panel
    settingsFrame.BackgroundTransparency = T.panel
    settingsFrame.BorderSizePixel  = 0
    settingsFrame.Active           = true
    settingsFrame.ClipsDescendants = true
    settingsFrame.Visible          = false
    settingsFrame.ZIndex           = 20
    settingsFrame.Parent           = screen
    Instance.new("UICorner", settingsFrame).CornerRadius = UDim.new(0,16)
    applyGradient(settingsFrame, C.panel, SunUI.palette.panel, 160)
    addAnimeScene(settingsFrame)

    local setStroke = Instance.new("UIStroke", settingsFrame)
    setStroke.Color        = C.glow
    setStroke.Thickness    = 1.4
    setStroke.Transparency = 0.3

    makeDraggable(settingsFrame)

    local setHeader = Instance.new("Frame", settingsFrame)
    setHeader.Size             = UDim2.new(1,0,0,32)
    setHeader.BackgroundColor3 = C.glow
    setHeader.BackgroundTransparency = T.header
    setHeader.BorderSizePixel  = 0
    setHeader.ZIndex           = 21
    Instance.new("UICorner", setHeader).CornerRadius = UDim.new(0,16)
    applyGradient(setHeader, C.glow, C.gold1, 135)

    local setHeaderFill = Instance.new("Frame", settingsFrame)
    setHeaderFill.Size             = UDim2.new(1,0,0,8)
    setHeaderFill.Position         = UDim2.new(0,0,0,24)
    setHeaderFill.BackgroundColor3 = C.glow
    setHeaderFill.BackgroundTransparency = T.header
    setHeaderFill.BorderSizePixel  = 0
    setHeaderFill.ZIndex           = 21
    applyGradient(setHeaderFill, C.glow, C.gold1, 135)

    local setTitle = Instance.new("TextLabel", setHeader)
    setTitle.Size               = UDim2.new(1,-80,1,0)
    setTitle.Position           = UDim2.new(0,10,0,0)
    setTitle.BackgroundTransparency = 1
    setTitle.Text               = "Settings"
    setTitle.TextColor3         = C.white
    setTitle.Font               = Enum.Font.GothamBlack
    setTitle.TextSize           = 11
    setTitle.TextXAlignment     = Enum.TextXAlignment.Left
    setTitle.ZIndex             = 22

    local setCloseBtn = Instance.new("TextButton", setHeader)
    setCloseBtn.Size             = UDim2.new(0,24,0,24)
    setCloseBtn.Position         = UDim2.new(1,-28,0.5,-12)
    setCloseBtn.BackgroundColor3 = SunUI.palette.edge
    setCloseBtn.BackgroundTransparency = 0.15
    setCloseBtn.BorderSizePixel  = 0
    setCloseBtn.AutoButtonColor  = false
    setCloseBtn.Text             = "X"
    setCloseBtn.TextColor3       = C.white
    setCloseBtn.Font             = Enum.Font.GothamBlack
    setCloseBtn.TextSize         = 11
    setCloseBtn.ZIndex           = 23
    Instance.new("UICorner", setCloseBtn).CornerRadius = UDim.new(0,6)
    setCloseBtn.MouseEnter:Connect(function() tw(setCloseBtn,{BackgroundColor3=C.red},0.1) end)
    setCloseBtn.MouseLeave:Connect(function() tw(setCloseBtn,{BackgroundColor3=SunUI.palette.edge},0.1) end)

    local function mkInputRow(yPos, labelText, getValue, onConfirm)
        local row = Instance.new("Frame", settingsFrame)
        row.Size             = UDim2.new(1,-16,0,34)
        row.Position         = UDim2.new(0,8,0,yPos)
        row.BackgroundColor3 = C.card
        row.BackgroundTransparency = T.card
        row.BorderSizePixel  = 0
        row.ZIndex           = 21
        Instance.new("UICorner", row).CornerRadius = UDim.new(0,8)
        local rs = Instance.new("UIStroke",row); rs.Color=C.glow; rs.Thickness=1; rs.Transparency=0.6

        local lbl = Instance.new("TextLabel", row)
        lbl.Size               = UDim2.new(0.45,0,1,0)
        lbl.Position           = UDim2.new(0,10,0,0)
        lbl.BackgroundTransparency = 1
        lbl.Text               = labelText
        lbl.TextColor3         = C.white
        lbl.Font               = Enum.Font.GothamBold
        lbl.TextSize           = 10
        lbl.TextXAlignment     = Enum.TextXAlignment.Left
        lbl.ZIndex             = 22

        local box = Instance.new("TextBox", row)
        box.Size               = UDim2.new(0,64,0,24)
        box.Position           = UDim2.new(1,-72,0.5,-12)
        box.BackgroundColor3   = C.inputBg
        box.BackgroundTransparency = T.inputBg
        box.BorderSizePixel    = 0
        box.Text               = tostring(getValue())
        box.TextColor3         = C.gold3
        box.Font               = Enum.Font.GothamBold
        box.TextSize           = 11
        box.ClearTextOnFocus   = false
        box.ZIndex             = 23
        Instance.new("UICorner", box).CornerRadius = UDim.new(0,6)

        local bs = Instance.new("UIStroke",box); bs.Color=C.glow; bs.Thickness=1; bs.Transparency=0.5

        box.Focused:Connect(function()   tw(bs,{Color=C.gold2,Transparency=0},0.12) end)
        box.FocusLost:Connect(function()
            tw(bs,{Color=C.glow,Transparency=0.5},0.12)
            local n = tonumber(box.Text)
            if n then
                onConfirm(n)
                box.Text = tostring(getValue())
                saveConfig()
            else
                box.Text = tostring(getValue())
            end
        end)

        return box
    end

    local kbBindBtn, gpBindBtn

    local function updateKbLabels()
        if kbBindBtn then
            if listeningFor == "kb" then
                kbBindBtn.Text       = "Press a key..."
                kbBindBtn.TextColor3 = C.waiting
            else
                kbBindBtn.Text       = cfg.keybindKb ~= "" and cfg.keybindKb or "None"
                kbBindBtn.TextColor3 = C.gold3
            end
        end
        if gpBindBtn then
            if listeningFor == "gp" then
                gpBindBtn.Text       = "Press a button..."
                gpBindBtn.TextColor3 = C.waiting
            else
                gpBindBtn.Text       = cfg.keybindGp ~= "" and cfg.keybindGp or "None"
                gpBindBtn.TextColor3 = C.gold3
            end
        end
    end

    local function mkKeybindRow(yPos, labelText, which)
        local row = Instance.new("Frame", settingsFrame)
        row.Size             = UDim2.new(1,-16,0,34)
        row.Position         = UDim2.new(0,8,0,yPos)
        row.BackgroundColor3 = C.card
        row.BackgroundTransparency = T.card
        row.BorderSizePixel  = 0
        row.ZIndex           = 21
        Instance.new("UICorner", row).CornerRadius = UDim.new(0,8)
        local rs = Instance.new("UIStroke",row); rs.Color=C.glow; rs.Thickness=1; rs.Transparency=0.6

        local lbl = Instance.new("TextLabel", row)
        lbl.Size               = UDim2.new(0.4,0,1,0)
        lbl.Position           = UDim2.new(0,10,0,0)
        lbl.BackgroundTransparency = 1
        lbl.Text               = labelText
        lbl.TextColor3         = C.white
        lbl.Font               = Enum.Font.GothamBold
        lbl.TextSize           = 10
        lbl.TextXAlignment     = Enum.TextXAlignment.Left
        lbl.ZIndex             = 22

        local bindBtn = Instance.new("TextButton", row)
        bindBtn.Size             = UDim2.new(0,72,0,24)
        bindBtn.Position         = UDim2.new(1,-88,0.5,-12)
        bindBtn.BackgroundColor3 = C.inputBg
        bindBtn.BackgroundTransparency = T.inputBg
        bindBtn.BorderSizePixel  = 0
        bindBtn.AutoButtonColor  = false
        bindBtn.Font             = Enum.Font.GothamBold
        bindBtn.TextSize         = 9
        bindBtn.TextColor3       = C.gold3
        bindBtn.ZIndex           = 23
        bindBtn.Text             = which == "kb" and cfg.keybindKb or cfg.keybindGp
        Instance.new("UICorner", bindBtn).CornerRadius = UDim.new(0,6)

        local bStr = Instance.new("UIStroke",bindBtn); bStr.Color=C.glow; bStr.Thickness=1; bStr.Transparency=0.5
        bindBtn.MouseEnter:Connect(function() tw(bStr,{Color=C.gold2,Transparency=0},0.1) end)
        bindBtn.MouseLeave:Connect(function() tw(bStr,{Color=C.glow,Transparency=0.5},0.1) end)

        bindBtn.MouseButton1Click:Connect(function()
            listeningFor = (listeningFor == which) and nil or which
            updateKbLabels()
        end)

        local clearBtn = Instance.new("TextButton", row)
        clearBtn.Size             = UDim2.new(0,24,0,24)
        clearBtn.Position         = UDim2.new(1,-28,0.5,-12)
        clearBtn.BackgroundColor3 = SunUI.palette.panel
        clearBtn.BackgroundTransparency = T.inputBg
        clearBtn.BorderSizePixel  = 0
        clearBtn.AutoButtonColor  = false
        clearBtn.Text             = "X"
        clearBtn.TextColor3       = C.red
        clearBtn.Font             = Enum.Font.GothamBlack
        clearBtn.TextSize         = 10
        clearBtn.ZIndex           = 23
        Instance.new("UICorner", clearBtn).CornerRadius = UDim.new(0,6)
        local cStr = Instance.new("UIStroke",clearBtn); cStr.Color=C.red; cStr.Thickness=1; cStr.Transparency=0.5
        clearBtn.MouseEnter:Connect(function() tw(cStr,{Transparency=0},0.1) end)
        clearBtn.MouseLeave:Connect(function() tw(cStr,{Transparency=0.5},0.1) end)

        clearBtn.MouseButton1Click:Connect(function()
            if listeningFor == which then listeningFor = nil end
            if which == "kb" then cfg.keybindKb = "None" else cfg.keybindGp = "None" end
            updateKbLabels()
            saveConfig()
        end)

        if which == "kb" then kbBindBtn = bindBtn end
        if which == "gp" then gpBindBtn = bindBtn end

        return bindBtn
    end

    local autoBrainrotBtn

    local function createBrainrotRow(yPos)
        local row = Instance.new("Frame", settingsFrame)
        row.Size             = UDim2.new(1,-16,0,34)
        row.Position         = UDim2.new(0,8,0,yPos)
        row.BackgroundColor3 = C.card
        row.BackgroundTransparency = T.card
        row.BorderSizePixel  = 0
        row.ZIndex           = 21
        Instance.new("UICorner", row).CornerRadius = UDim.new(0,8)
        local rs = Instance.new("UIStroke",row); rs.Color=C.glow; rs.Thickness=1; rs.Transparency=0.6

        local lbl = Instance.new("TextLabel", row)
        lbl.Size               = UDim2.new(0.7,0,1,0)
        lbl.Position           = UDim2.new(0,10,0,0)
        lbl.BackgroundTransparency = 1
        lbl.Text               = "Auto Brainrot"
        lbl.TextColor3         = C.white
        lbl.Font               = Enum.Font.GothamBold
        lbl.TextSize           = 10
        lbl.TextXAlignment     = Enum.TextXAlignment.Left
        lbl.ZIndex             = 22

        local toggleBtn = Instance.new("TextButton", row)
        toggleBtn.Size             = UDim2.new(0,50,0,24)
        toggleBtn.Position         = UDim2.new(1,-58,0.5,-12)
        toggleBtn.BackgroundColor3 = cfg.autoBrainrot and C.green or SunUI.palette.edge
        toggleBtn.BorderSizePixel  = 0
        toggleBtn.AutoButtonColor  = false
        toggleBtn.Text             = cfg.autoBrainrot and "ON" or "OFF"
        toggleBtn.TextColor3       = C.white
        toggleBtn.Font             = Enum.Font.GothamBlack
        toggleBtn.TextSize         = 9
        toggleBtn.ZIndex           = 23
        Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1,0)

        local tStr = Instance.new("UIStroke", toggleBtn)
        tStr.Color = C.glow; tStr.Thickness = 1; tStr.Transparency = 0.5

        toggleBtn.MouseButton1Click:Connect(function()
            cfg.autoBrainrot = not cfg.autoBrainrot
            toggleBtn.Text = cfg.autoBrainrot and "ON" or "OFF"
            tw(toggleBtn, {BackgroundColor3 = cfg.autoBrainrot and C.green or SunUI.palette.edge}, 0.15)
            saveConfig()
        end)

        autoBrainrotBtn = toggleBtn
        return toggleBtn
    end

    local Y = 36
    local GAP = 6

    local powerBox = mkInputRow(Y, "Power", function() return cfg.power end, function(v)
        cfg.power = math.max(1, v)
    end)
    Y = Y + 34 + GAP

    local intervalBox = mkInputRow(Y, "Delay (secs)", function() return cfg.interval end, function(v)
        cfg.interval = math.max(0.001, v)
    end)
    Y = Y + 34 + GAP

    createBrainrotRow(Y)
    Y = Y + 34 + GAP

    local div = Instance.new("Frame", settingsFrame)
    div.Size             = UDim2.new(1,-16,0,1)
    div.Position         = UDim2.new(0,8,0,Y)
    div.BackgroundColor3 = C.glow
    div.BorderSizePixel  = 0
    div.BackgroundTransparency = 0.5
    div.ZIndex           = 21
    Y = Y + 8

    local kbSectLbl = Instance.new("TextLabel", settingsFrame)
    kbSectLbl.Size               = UDim2.new(1,-16,0,16)
    kbSectLbl.Position           = UDim2.new(0,8,0,Y)
    kbSectLbl.BackgroundTransparency = 1
    kbSectLbl.Text               = "KEYBINDS"
    kbSectLbl.TextColor3         = C.dim
    kbSectLbl.Font               = Enum.Font.GothamBold
    kbSectLbl.TextSize           = 8
    kbSectLbl.TextXAlignment     = Enum.TextXAlignment.Left
    kbSectLbl.ZIndex             = 21
    Y = Y + 16

    mkKeybindRow(Y, "Keyboard",   "kb"); Y = Y + 34 + GAP
    mkKeybindRow(Y, "Controller", "gp"); Y = Y + 34 + GAP

    local resetBtn = Instance.new("TextButton", settingsFrame)
    resetBtn.Size             = UDim2.new(1,-16,0,26)
    resetBtn.Position         = UDim2.new(0,8,0,Y)
    resetBtn.BackgroundColor3 = C.glow
    resetBtn.BorderSizePixel  = 0
    resetBtn.AutoButtonColor  = false
    resetBtn.Text             = "Reset Defaults"
    resetBtn.TextColor3       = C.white
    resetBtn.Font             = Enum.Font.GothamBold
    resetBtn.TextSize         = 10
    resetBtn.ZIndex           = 21
    Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0,7)
    applyGradient(resetBtn, C.glow, C.gold1, 135)
    resetBtn.MouseEnter:Connect(function() tw(resetBtn,{BackgroundColor3=C.gold1},0.1) end)
    resetBtn.MouseLeave:Connect(function() tw(resetBtn,{BackgroundColor3=C.glow},0.1) end)

    -- ══════════════════════════════════════════════════════════════════════
    -- RESET CONFIRM DIALOG
    -- ══════════════════════════════════════════════════════════════════════
    local confirmBackdrop = Instance.new("Frame")
    confirmBackdrop.Name                   = "ConfirmBackdrop"
    confirmBackdrop.Size                   = UDim2.new(1,0,1,0)
    confirmBackdrop.BackgroundColor3       = SunUI.palette.base
    confirmBackdrop.BackgroundTransparency = 0.45
    confirmBackdrop.BorderSizePixel        = 0
    confirmBackdrop.Visible                = false
    confirmBackdrop.ZIndex                 = 50
    confirmBackdrop.Parent                 = screen

    local confirmBox = Instance.new("Frame", confirmBackdrop)
    confirmBox.Size             = UDim2.new(0,210,0,120)
    confirmBox.Position         = UDim2.new(0.5,-105,0.5,-60)
    confirmBox.BackgroundColor3 = C.panel
    confirmBox.BackgroundTransparency = T.panel
    confirmBox.BorderSizePixel  = 0
    confirmBox.ZIndex           = 51
    Instance.new("UICorner", confirmBox).CornerRadius = UDim.new(0,10)
    applyGradient(confirmBox, C.panel, SunUI.palette.panel, 160)

    local cStroke = Instance.new("UIStroke", confirmBox)
    cStroke.Color = C.gold1; cStroke.Thickness = 1.3; cStroke.Transparency = 0.3

    local confirmLbl = Instance.new("TextLabel", confirmBox)
    confirmLbl.Size               = UDim2.new(1,-16,0,58)
    confirmLbl.Position           = UDim2.new(0,8,0,8)
    confirmLbl.BackgroundTransparency = 1
    confirmLbl.Text               = "Reset all settings to defaults?"
    confirmLbl.TextWrapped        = true
    confirmLbl.TextColor3         = C.white
    confirmLbl.Font               = Enum.Font.GothamBold
    confirmLbl.TextSize           = 11
    confirmLbl.ZIndex             = 52

    local confirmYes = Instance.new("TextButton", confirmBox)
    confirmYes.Size             = UDim2.new(0,92,0,30)
    confirmYes.Position         = UDim2.new(0,8,1,-38)
    confirmYes.BackgroundColor3 = C.glow
    confirmYes.BorderSizePixel  = 0
    confirmYes.AutoButtonColor  = false
    confirmYes.Text             = "Confirm"
    confirmYes.TextColor3       = C.white
    confirmYes.Font             = Enum.Font.GothamBlack
    confirmYes.TextSize         = 11
    confirmYes.ZIndex           = 52
    Instance.new("UICorner", confirmYes).CornerRadius = UDim.new(0,7)
    applyGradient(confirmYes, C.glow, C.gold1, 135)

    local confirmNo = Instance.new("TextButton", confirmBox)
    confirmNo.Size             = UDim2.new(0,92,0,30)
    confirmNo.Position         = UDim2.new(1,-100,1,-38)
    confirmNo.BackgroundColor3 = C.card
    confirmNo.BorderSizePixel  = 0
    confirmNo.AutoButtonColor  = false
    confirmNo.Text             = "Cancel"
    confirmNo.TextColor3       = C.dim
    confirmNo.Font             = Enum.Font.GothamBold
    confirmNo.TextSize         = 11
    confirmNo.ZIndex           = 52
    Instance.new("UICorner", confirmNo).CornerRadius = UDim.new(0,7)

    confirmYes.MouseEnter:Connect(function() tw(confirmYes,{BackgroundColor3=C.gold1},0.1) end)
    confirmYes.MouseLeave:Connect(function() tw(confirmYes,{BackgroundColor3=C.glow},0.1) end)
    confirmNo.MouseEnter:Connect(function()  tw(confirmNo,{TextColor3=C.white},0.1) end)
    confirmNo.MouseLeave:Connect(function()  tw(confirmNo,{TextColor3=C.dim},0.1) end)

    local function hideConfirm() confirmBackdrop.Visible = false end

    confirmNo.MouseButton1Click:Connect(hideConfirm)

    confirmYes.MouseButton1Click:Connect(function()
        cfg.power        = DEFAULT_CFG.power
        cfg.interval     = DEFAULT_CFG.interval
        cfg.keybindKb    = DEFAULT_CFG.keybindKb
        cfg.keybindGp    = DEFAULT_CFG.keybindGp
        cfg.autoBrainrot = DEFAULT_CFG.autoBrainrot
        cfg.mode         = DEFAULT_CFG.mode

        local m = MODES[cfg.mode]
        if m then
            cfg.power    = m.power
            cfg.interval = m.interval
        end

        powerBox.Text    = tostring(cfg.power)
        intervalBox.Text = tostring(cfg.interval)
        updateKbLabels()

        if autoBrainrotBtn then
            autoBrainrotBtn.Text = cfg.autoBrainrot and "ON" or "OFF"
            tw(autoBrainrotBtn, {BackgroundColor3 = cfg.autoBrainrot and C.green or SunUI.palette.edge}, 0.15)
        end

        refreshModeButtons()
        saveConfig()
        hideConfirm()
    end)

    resetBtn.MouseButton1Click:Connect(function()
        confirmLbl.Text = "Reset all settings to defaults?"
        confirmBackdrop.Visible = true
    end)

    -- ══════════════════════════════════════════════════════════════════════
    -- SETTINGS OPEN / CLOSE
    -- ══════════════════════════════════════════════════════════════════════
    local settingsOpen = false

    local function openSettings()
        settingsOpen          = true
        settingsFrame.Visible = true
        settingsFrame.Size    = UDim2.new(0,SET_W,0,0)
        tw(settingsFrame, {Size=UDim2.new(0,SET_W,0,SET_H)}, 0.2)
        tw(settingsEmojiBtn, {BackgroundColor3=C.gold1}, 0.12)
        powerBox.Text    = tostring(cfg.power)
        intervalBox.Text = tostring(cfg.interval)
        updateKbLabels()
        if autoBrainrotBtn then
            autoBrainrotBtn.Text = cfg.autoBrainrot and "ON" or "OFF"
            autoBrainrotBtn.BackgroundColor3 = cfg.autoBrainrot and C.green or SunUI.palette.edge
        end
    end

    local function closeSettings()
        settingsOpen = false
        listeningFor = nil
        updateKbLabels()
        tw(settingsFrame, {Size=UDim2.new(0,SET_W,0,0)}, 0.16)
        task.delay(0.18, function() settingsFrame.Visible = false end)
        tw(settingsEmojiBtn, {BackgroundColor3=SunUI.palette.edge}, 0.12)
        hideConfirm()
    end

    settingsEmojiBtn.MouseButton1Click:Connect(function()
        if settingsOpen then closeSettings() else openSettings() end
    end)
    setCloseBtn.MouseButton1Click:Connect(closeSettings)

    -- ══════════════════════════════════════════════════════════════════════
    -- PING LAGGER LOGIC
    -- ══════════════════════════════════════════════════════════════════════
    local function findRemote()
        local rrs = game:FindFirstChild("RobloxReplicatedStorage")
        if not rrs then return nil end
        local remote
        for _, name in ipairs({"SetPlayerBlockList","UpdatePlayerBlockList","SetBlockList","UpdateBlockList"}) do
            local r = rrs:FindFirstChild(name)
            if r and r:IsA("RemoteEvent") then remote = r break end
        end
        if not remote then
            for _, c in ipairs(rrs:GetChildren()) do
                if c:IsA("RemoteEvent") and c.Name:find("Block") then remote = c break end
            end
        end
        return remote
    end

    remote = findRemote()

    local function buildPayload(power)
        local main = {}
        local nested = {{}}
        local current = nested[1]
        for _ = 1, 186 do
            local n = {}
            table.insert(current, n)
            current = n
        end
        local maxRep = math.min(math.floor(power / 188), 10000)
        for _ = 1, maxRep do
            table.insert(main, nested)
        end
        return main
    end

    local function runPingLoop()
        local delay = cfg.interval
        while active and remote do
            local payload = buildPayload(cfg.power)
            local ok = pcall(function() remote:FireServer(payload) end)
            if not ok then
                delay = math.min(delay * 1.5, 0.5)
            else
                delay = math.max(delay * 0.995, 0.05)
            end
            task.wait(delay)
        end
    end

    local function flipLag(state, isManual)
        active = state

        if isManual then
            if brainrotMode then
                manualOverride = not state
            else
                manualOverride = false
            end
        end

        if active then
            if not remote then
                remote = findRemote()
                if not remote then
                    active = false
                    flipLag(false)
                    return
                end
            end
            activateGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0,C.gold2),
                ColorSequenceKeypoint.new(1,C.gold3),
            })
            activateLbl.Text            = "ACTIVATED"
            activateStroke.Color        = C.white
            activateStroke.Transparency = 0
            statusLbl.Text              = "ON"
            statusLbl.TextColor3        = C.green
            tw(statusPill, {BackgroundColor3=SunUI.palette.panel}, 0.2)
            mainStroke.Color            = C.green
            mainStroke.Transparency     = 0.1
            task.spawn(runPingLoop)
        else
            activateGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0,C.gold1),
                ColorSequenceKeypoint.new(1,C.gold2),
            })
            activateLbl.Text            = "ACTIVATE"
            activateStroke.Color        = C.gold3
            activateStroke.Transparency = 0.4
            statusLbl.Text              = "OFF"
            statusLbl.TextColor3        = C.red
            tw(statusPill, {BackgroundColor3=SunUI.palette.edge}, 0.2)
            mainStroke.Color            = C.gold1
            mainStroke.Transparency     = 0.35
        end
    end

    activateBtn.MouseButton1Click:Connect(function()
        flipLag(not active, true)
    end)
    activateBtn.MouseEnter:Connect(function()
        if not active then tw(activateBtn,{BackgroundColor3=Color3.fromRGB(154,77,47)},0.1) end
    end)
    activateBtn.MouseLeave:Connect(function()
        if not active then tw(activateBtn,{BackgroundColor3=C.card},0.1) end
    end)

    -- ══════════════════════════════════════════════════════════════════════
    -- AUTO BRAINROT DETECTION
    -- ══════════════════════════════════════════════════════════════════════
    RunService.Heartbeat:Connect(function()
        if not cfg.autoBrainrot then
            if brainrotMode then
                brainrotMode = false
                lastBrainrotState = false
            end
            return
        end

        local char = plr.Character
        if not char then return end
        local hum = char:FindFirstChild("Humanoid")
        if not hum then return end

        local hasBrainrot = hum.WalkSpeed < 25

        if hasBrainrot and not lastBrainrotState then
            brainrotMode = true
            lastBrainrotState = true
            manualOverride = false
            flipLag(true)
        elseif not hasBrainrot and lastBrainrotState then
            brainrotMode = false
            lastBrainrotState = false
            manualOverride = false
            flipLag(false)
        end
    end)

    -- ══════════════════════════════════════════════════════════════════════
    -- INPUT HANDLER
    -- ══════════════════════════════════════════════════════════════════════
    UserInputService.InputBegan:Connect(function(input, processed)
        local kc  = input.KeyCode
        if kc == Enum.KeyCode.Unknown then return end

        local isGp = isGamepad(kc)
        local isKb = input.UserInputType == Enum.UserInputType.Keyboard

        if listeningFor then
            if kc == Enum.KeyCode.Escape then
                listeningFor = nil
                updateKbLabels()
                return
            end
            if listeningFor == "kb" and isKb and not BLACKLISTED[kc] then
                cfg.keybindKb = kc.Name
                listeningFor  = nil
                updateKbLabels()
                saveConfig()
                return
            end
            if listeningFor == "gp" and isGp then
                cfg.keybindGp = kc.Name
                listeningFor  = nil
                updateKbLabels()
                saveConfig()
                return
            end
            return
        end

        if processed then return end

        if kc == Enum.KeyCode.LeftControl then
            mainFrame.Visible = not mainFrame.Visible
            if not mainFrame.Visible then closeSettings() end
            return
        end

        local kbEnum = resolveKb(cfg.keybindKb)
        local gpEnum = resolveKb(cfg.keybindGp)

        if (kbEnum and kc == kbEnum and isKb)
        or (gpEnum and kc == gpEnum and isGp) then
            flipLag(not active, true)
        end
    end)

    -- Hook para que el MVP pueda refrescar el fondo si lo necesita
    _G.__SunburnSeasonalPing = function()
        SunUI.applySurface(screen)
        for _, scene in ipairs(SunUI.scenes) do SunUI.tintScene(scene, getThemeColor()) end
    end
    SunUI.trackSurface(screen)
    _G.__MVPPingLaggerRefreshBackground = function()
        if mainFrame and mainFrame.Parent then
            mainFrame.BackgroundTransparency = T.bg
            for _, frame in ipairs({mainFrame, settingsFrame}) do
                local image = frame:FindFirstChild("SunburnScene", true)
                if image then
                    image.Image = SunUI.asset(backgroundIndex)
                    image.Visible = backgroundMode ~= "None"
                end
            end
        end
    end

    updateKbLabels()
    _MVPPingLaggerScreen = screen
    return screen
end

-- Sunburn Songs: created on demand and reopened from Settings > Music.
SunUI.songsController = nil
SunUI.songsOpening = false
function SunUI.createSongs()
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")

local LP = Players.LocalPlayer
local UIS = UserInputService
local HS = HttpService

pcall(function()
    local pg = LP:FindFirstChild("PlayerGui")
    if pg then
        local old = pg:FindFirstChild("SunburnSongs")
        if old then old:Destroy() end
    end
end)

-- ============================================================
-- M4LWARE PRO JUKEBOX — Carbonated-style player, black/silver
-- ============================================================
local _songState = {
    _toggleMusicPlayer = nil,
}

local M4LWARE_JUKEBOX = {
    {name="LAGUNAS", artist="Peso Pluma, Jasiel Nuñez", url="https://file.garden/algLafWA1jk8WMfK/LAGUNAS_spotdown.org.mp3", file="FearHubJukebox_01_Lagunas.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02e6f540885b43d6f379360b22"},
    {name="Misery Slowed + Reverb", artist="A7AX", url="https://file.garden/algLafWA1jk8WMfK/Misery%20-%20Remix%20Slowed%2BReverb_spotdown.org.mp3", file="FearHubJukebox_02_Misery.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02a3e8b27865dc133a995421e7"},
    {name="Tusa", artist="KAROL G, Nicki Minaj", url="https://file.garden/algLafWA1jk8WMfK/Tusa_spotdown.org.mp3", file="FearHubJukebox_03_Tusa.mp3", coverUrl="https://archive.org/download/mbid-704a8083-bcb2-4fcc-a55e-09ca427057d4/mbid-704a8083-bcb2-4fcc-a55e-09ca427057d4-35240448178_thumb500.jpg"},
    {name="Orula", artist="Victor Mendivil", url="https://files.catbox.moe/v20ko9.mp3", file="FearHubJukebox_04_Orula.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02eb91cbac493d205d58640ddf"},
    {name="X.O.X.O", artist="Pedro Calderón, D' La Crem", url="https://files.catbox.moe/jghp0f.mp3", file="M4LWAREJukebox_05_XOXO.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02b18c2edd559993b96a961ffc"},
    {name="Beretta", artist="El De Las R's", url="https://file.garden/algLafWA1jk8WMfK/Beretta%20-%20video%20oficial(MP3_160K).mp3", file="FearHubJukebox_06_Beretta.mp3", startAt=11, coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02cac80f4d3ffa730d684c994f"},
    {name="Took Her To The O", artist="King Von", url="https://file.garden/algLafWA1jk8WMfK/King%20Von%20-%20Took%20Her%20To%20The%20O%20(Lyrics)(MP3_160K).mp3", file="FearHubJukebox_07_TookHerToTheO.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e028649220140846c7edf7f1978"},
    {name="LAJA - NADIE TA FRIO", artist="LAJA", url="https://file.garden/algLafWA1jk8WMfK/LAJA%20-%20NADIE%20TA%20FRIO%20(Letra)(MP3_160K).mp3", file="FearHubJukebox_08_Laja.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e024bf848f75c1060dff5158b60"},
    {name="HORA CERO", artist="Myke Towers", url="https://file.garden/algLafWA1jk8WMfK/Myke%20Towers%20-%20HORA%20CERO%20(Lyrics)(MP3_160K).mp3", file="FearHubJukebox_09_HoraCero.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02ca90813d9dffe29a5be25500"},
    {name="Bling Bling", artist="Grupo Marca Registrada, Octavio Cuadras", url="https://file.garden/algLafWA1jk8WMfK/Bling%20Bling_spotdown.org.mp3", file="FearHubJukebox_10_BlingBling.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e023916f576b36a7c75e730f974"},
    {name="Lucid Dreams (Clean)", artist="Juice WRLD", url="https://file.garden/algLafWA1jk8WMfK/Lucid%20Dreams%20-%20Clean%20-%20Juice%20WRLD(MP3_160K).mp3", file="FearHubJukebox_11_LucidDreams.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02f7db43292a6a99b21b51d5b4"},
    {name="Un Pacto", artist="Victor Mendivil, El Padrinito Toys", url="https://file.garden/algLafWA1jk8WMfK/Un%20Pacto_spotdown.org.mp3", file="FearHubJukebox_12_UnPacto.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e0225eb40261b50e1b8b6f052f5"},
    {name="La diabla", artist="Xavi", url="https://file.garden/algLafWA1jk8WMfK/La%20Diabla_spotdown.org.mp3", file="FearHubJukebox_13_LaDiabla.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e021501c770de50a22b25d67611"},
    {name="Kamikaze", artist="Natanael Cano, Uriel Gaxiola, Ganggy, Victor Mendivil", url="https://file.garden/algLafWA1jk8WMfK/Kamikaze%20(feat.%20Victor%20Mendivil)_spotdown.org.mp3", file="FearHubJukebox_14_Kamikaze.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e029e10836c4b7eca5de8d59424"},
    {name="Triple lavada", artist="Esau Ortiz, Luis R Conriquez, Oscar Maydon, Alemán, Victor Mendivil", url="https://file.garden/algLafWA1jk8WMfK/Triple%20Lavada%20%28feat.%20Victor%20Mendivil%29%20-%20Remix_spotdown.org.mp3", file="FearHubJukebox_15_TripleLavada_v3.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e028c917fac46e0ce28555480fc"},
    {name="Dopamina", artist="Peso Pluma, Tito Double P", url="https://file.garden/algLafWA1jk8WMfK/dopamina_spotdown.org.mp3", file="FearHubJukebox_16_Dopamina.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e028ff0dc6e03af2b4b83e9e274"},
    {name="You", artist="Tiagz, Victor Mendivil", url="https://file.garden/algLafWA1jk8WMfK/You_spotdown.org.mp3", file="FearHubJukebox_17_You.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e028eb7fc44dadb7bf440c6da31"},
    {name="PRESIDENTE", artist="Gabito Ballesteros, Natanael Cano, Luis R Conriquez, Neton Vega", url="https://file.garden/algLafWA1jk8WMfK/PRESIDENTE_spotdown.org.mp3", file="FearHubJukebox_18_Presidente.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e0215f2d065cc87fb172e693b45"},
    {name="El Drip", artist="Natanael Cano", url="https://file.garden/algLafWA1jk8WMfK/El%20Drip_spotdown.org.mp3", file="FearHubJukebox_19_ElDrip.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02852d05b56a47918cf8aa6947"},
    {name="Por Mi Zona", artist="La Santa Grifa", url="https://file.garden/algLafWA1jk8WMfK/Por%20Mi%20Zona_spotdown.org.mp3", file="FearHubJukebox_20_PorMiZona.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02235dd15711b8c7155a8b9ba7"},
    {name="Cachondos Session #1", artist="Kevin AMF, Victor Mendivil, Dani Flow, Sebastian Esquivel, Eugenio Esquivel, Tiagz, Los Esquivel", url="https://file.garden/algLafWA1jk8WMfK/Cachondos%20Session%20%231%20(feat.%20Sebastian%20Esquivel%2C%20Eugenio%20Esquivel%2C%20Tiagz%20%26%20Los%20Esquivel)_spotdown.org.mp3", file="FearHubJukebox_21_CachondosSession1.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e020b6cd8aff8d6a0c562f31b58"},
    {name="Jacobo Grinberg", artist="Victor Mendivil", url="https://file.garden/algLafWA1jk8WMfK/Jacobo%20Grinberg_spotdown.org.mp3", file="FearHubJukebox_22_JacoboGrinberg.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02e439629e8fede1f325f8cbb8"},
    {name="Punta Cana", artist="Victor Mendivil, Kevin AMF", url="https://file.garden/algLafWA1jk8WMfK/Punta%20Cana_spotdown.org.mp3", file="FearHubJukebox_23_PuntaCana.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02692abf4801c84c6ff81d3f86"},
    {name="King of Watches", artist="Omar Camacho", url="https://file.garden/algLafWA1jk8WMfK/King%20of%20Watches_spotdown.org%202.mp3", file="FearHubJukebox_24_KingOfWatchesOmar.mp3", coverUrl="https://m.media-amazon.com/images/I/41%2BdGd%2BmHoL._UXNaN_FMjpg_QL85_.jpg"},
    {name="King of Watches", artist="Victor Mendivil, Neton Vega", url="https://file.garden/algLafWA1jk8WMfK/King%20of%20Watches_spotdown.org.mp3", file="FearHubJukebox_31_KingOfWatchesVictor.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02d9804cbf2de637f09890ffb8"},
    {name="Don Dimadon", artist="Remp, Oscar Maydon, Victor Mendivil, Sintapia", url="https://file.garden/algLafWA1jk8WMfK/Don%20Dimadon_spotdown.org.mp3", file="FearHubJukebox_25_DonDimadon.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e026d4d3c4cfc40aae1c041ce86"},
    {name="Singapur (Remix)", artist="El Alfa, Chencho Corleone, Farruko, Justin Quiles, Myke Towers", url="https://file.garden/algLafWA1jk8WMfK/Singapur%20(Remix)_spotdown.org.mp3", file="FearHubJukebox_26_SingapurRemix.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02c32233e3541a756a90880fb1"},
    {name="Without Me", artist="Eminem", url="https://file.garden/algLafWA1jk8WMfK/Without%20Me_spotdown.org.mp3", file="FearHubJukebox_27_WithoutMe.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e026ca5c90113b30c3c43ffb8f4"},
    {name="3 AM", artist="Jimmy Guzman, Omar Camacho", url="https://file.garden/algLafWA1jk8WMfK/3%20AM_spotdown.org.mp3", file="FearHubJukebox_28_3AM.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e025b044bb17719f2b9d4c538db"},
    {name="STARGAZING", artist="Travis Scott", url="https://file.garden/algLafWA1jk8WMfK/STARGAZING_spotdown.org.mp3", file="FearHubJukebox_29_Stargazing.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02daec894c14c0ca42d76eeb32"},
    {name="Gané", artist="Victor Mendivil, Gabito Ballesteros", url="https://file.garden/algLafWA1jk8WMfK/Gane%CC%81_spotdown.org.mp3", file="FearHubJukebox_30_Gane.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02f77053feae61e71a2309c513"},
    {name="Te Lo Doy", artist="Tiagz, El Malilla, El Bogueto", url="https://file.garden/algLafWA1jk8WMfK/Te%20Lo%20Doy_spotdown.org.mp3", file="FearHubJukebox_32_TeLoDoy.mp3", coverUrl="https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/e5/0f/ef/e50fefdd-ffc6-9366-fa22-158f4c85b399/198704010583_Cover.jpg/1200x1200bf-60.jpg"},
    {name="Gramos", artist="Jimmy Guzman", url="https://file.garden/algLafWA1jk8WMfK/Gramos_spotdown.org.mp3", file="FearHubJukebox_33_Gramos.mp3", coverUrl="https://m.media-amazon.com/images/I/51x1cb5%2BQ2L._SX472_SY472_BL0_QL100_.jpg"},
    {name="GOET", artist="Victor Mendivil", url="https://file.garden/algLafWA1jk8WMfK/GOET_spotdown.org.mp3", file="FearHubJukebox_34_GOET.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02f047d791ed83711ca0a98a02"},
    {name="Mercenarios", artist="Capo, Victor Mendivil", url="https://file.garden/algLafWA1jk8WMfK/Mercenarios_spotdown.org.mp3", file="FearHubJukebox_35_Mercenarios.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e021e221a90560af64d8c7a2f69"},
    {name="Emparejé", artist="Russo, Luis R Conriquez", url="https://file.garden/algLafWA1jk8WMfK/Empareje%CC%81_spotdown.org.mp3", file="FearHubJukebox_36_Empareje.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02cac32073c8c9a333ae59ac98"},
    {name="squabble up", artist="Kendrick Lamar", url="https://file.garden/algLafWA1jk8WMfK/squabble%20up_spotdown.org.mp3", file="FearHubJukebox_37_SquabbleUp.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02e2a0a166493a2bde5480a420"},
    {name="ROSA PASTEL", artist="Peso Pluma, Jasiel Nuñez", url="https://file.garden/algLafWA1jk8WMfK/ROSA%20PASTEL_spotdown.org.mp3", file="FearHubJukebox_38_RosaPastel.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e022fb583ed96f8f35cbf2897ba"},
    {name="LUNA", artist="Peso Pluma, Junior H", url="https://file.garden/algLafWA1jk8WMfK/LUNA_spotdown.org.mp3", file="FearHubJukebox_39_Luna.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02e6f540885b43d6f379360b22"},
    {name="NUEVA VIDA", artist="Peso Pluma", url="https://file.garden/algLafWA1jk8WMfK/NUEVA%20VIDA_spotdown.org.mp3", file="FearHubJukebox_40_NuevaVida.mp3", coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02e6f540885b43d6f379360b22"},
    {name="Juan Martha", artist="La Original Banda El Limón de Salvador Lizárraga, Julio Preciado", url="https://file.garden/algLafWA1jk8WMfK/Juan%20Martha_spotdown.org.mp3", file="FearHubJukebox_41_JuanMartha.mp3", coverUrl="https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02bbff04cecac13617d204f24f"},
    {name="Rojo Vivo", artist="Jesus Parra", url="https://file.garden/algLafWA1jk8WMfK/Rojo%20Vivo_spotdown.org.mp3", file="FearHubJukebox_42_RojoVivo.mp3", coverUrl="https://i.ytimg.com/vi/TBlGvaE1JYE/hqdefault.jpg"},
    {name="Vuelvo Mejor - Remix", artist="NTG, Arcángel", url="https://file.garden/algLafWA1jk8WMfK/Vuelvo%20Mejor%20-%20Remix_spotdown.org.mp3", file="FearHubJukebox_43_VuelvoMejorRemix.mp3", coverUrl="https://i.ytimg.com/vi/XFBmgEhJlmI/hqdefault.jpg"},
    {name="DEMBOW BÉLICO", artist="Tito Double P, Joel De La P, Luis R Conriquez", url="https://file.garden/algLafWA1jk8WMfK/DEMBOW%20BE%CC%81LICO_spotdown.org.mp3", file="FearHubJukebox_44_DembowBelico.mp3", coverUrl="https://i.ytimg.com/vi/yGO588xv4Lg/hqdefault.jpg"},
    {name="No Nací Para Caerle Bien", artist="La Santa Grifa", url="https://file.garden/algLafWA1jk8WMfK/No%20Naci%CC%81%20Para%20Caerle%20Bien_spotdown.org.mp3", file="FearHubJukebox_45_NoNaciParaCaerleBien.mp3", coverUrl="https://i.ytimg.com/vi/Q9dm8SfdsaI/hqdefault.jpg"},
    {name="Alaska", artist="Victor Mendivil, Hades66", url="https://file.garden/algLafWA1jk8WMfK/Alaska_spotdown.org.mp3", file="FearHubJukebox_46_Alaska.mp3", coverUrl="https://cdn-images.dzcdn.net/images/cover/73f5c7b8faf93b62de4ca328464fcd67/200x200-000000-80-0-0.jpg"},
    {name="Tony Montana", artist="Victor Mendivil, Yng Lvcas", url="https://file.garden/algLafWA1jk8WMfK/Tony%20Montana_spotdown.org.mp3", file="FearHubJukebox_47_TonyMontana.mp3", coverUrl="https://i.ytimg.com/vi/k9wQ81u5G7Y/hqdefault.jpg"},
    {name="Amnesia", artist="La Santa Grifa", url="https://file.garden/algLafWA1jk8WMfK/Amnesia_spotdown.org.mp3", file="FearHubJukebox_48_Amnesia.mp3", coverUrl="https://i.ytimg.com/vi/8P9Hc85CpMU/hqdefault.jpg"},
    {name="Mal Ejemplo", artist="La Santa Grifa", url="https://file.garden/algLafWA1jk8WMfK/Mal%20Ejemplo_spotdown.org.mp3", file="FearHubJukebox_49_MalEjemplo.mp3", coverUrl="https://i.ytimg.com/vi/-cKiFZko49M/hqdefault.jpg"},
    {name="Cholo 2", artist="Victor Mendivil, Eladio Carrion", url="https://file.garden/algLafWA1jk8WMfK/Cholo%202_spotdown.org.mp3", file="FearHubJukebox_50_Cholo2.mp3", coverUrl="https://i.ytimg.com/vi/FYXU2HzqSMw/hqdefault.jpg"},
    {name = "Peli De Terror", artist = "Køddy G, THE FAVORITES & Fharid On The Beat", url = "https://file.garden/algLafWA1jk8WMfK/Peli%20De%20Terror_spotdown.org.mp3", file = "Sunburn_Peli_FG_v1.mp3", libraryKey = "Sunburn_peli_preview_v1.ogg", coverUrl = "https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/b7/31/de/b731deb0-6f32-a9a4-0f3d-df33f9f8ac34/5378.jpg/400x400bb.jpg"},
    {name = "Hágalo", artist = "Køddy G, Frvnz_la_F, Pty Audio & COLVISION COMPANY", url = "https://file.garden/algLafWA1jk8WMfK/Hagalo_spotdown.org.mp3", file = "Sunburn_Hagalo_FG_v1.mp3", libraryKey = "Sunburn_hagalo_preview_v1.ogg", coverUrl = "https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/76/fc/9a/76fc9aa8-df8f-1e77-bd55-895026dee258/26UM1IM36402.rgb.jpg/400x400bb.jpg"},
    {name = "Bachateo", artist = "Køddy G, COLVISION COMPANY, Pty Audio & Frvnz_la_F", file = "Sunburn_bachateo_preview_v1.ogg", embedded = "song_bachateo", preview = true, source = "https://music.apple.com/us/album/bachateo/6824713984?i=6824714002&uo=4", coverUrl = "https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/09/78/56/097856c4-0390-6b67-80da-c9ca5d489d6d/26UM1IM36431.rgb.jpg/400x400bb.jpg"},
    {name = "Beretta", artist = "Køddy G, COLVISION COMPANY, Pty Audio & Frvnz_la_F", file = "Sunburn_beretta_preview_v1.ogg", embedded = "song_beretta", preview = true, source = "https://music.apple.com/us/album/beretta/6824697300?i=6824697301&uo=4", coverUrl = "https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/73/7d/33/737d33b3-90d6-1b7b-b8d7-23a168369085/26UM1IM36429.rgb.jpg/400x400bb.jpg"},
}

local FearMusic = {
    sound = nil,
    index = 1,
    playing = false,
    paused = false,
    loading = false,
    looped = false,
    volume = 0.85,
    gui = nil,
    player = nil,
    library = nil,
    token = 0,
    playerScale = 1.00,
    libraryScale = 1.00,
    musicSizeLevel = 5,
    favorites = {},
    playlist = {},
    view = "all",
    firstPlayPending = true,
}

local FEAR_MUSIC_CONFIG = "SunburnSongs_Config.json"
local function _fearMusicSave()
    pcall(function()
        if type(writefile) ~= "function" then return end
        writefile(FEAR_MUSIC_CONFIG, HS:JSONEncode({
            looped = false,
            volume = FearMusic.volume,
            index = FearMusic.index,
            playerScale = FearMusic.playerScale,
            libraryScale = FearMusic.libraryScale,
            musicSizeLevel = FearMusic.musicSizeLevel,
            favorites = FearMusic.favorites,
            playlist = FearMusic.playlist,
            view = FearMusic.view,
        }))
    end)
end

local function _fearMusicLoad()
    pcall(function()
        if type(isfile) ~= "function" or type(readfile) ~= "function" or not isfile(FEAR_MUSIC_CONFIG) then return end
        local data = HS:JSONDecode(readfile(FEAR_MUSIC_CONFIG))
        if type(data) ~= "table" then return end
        FearMusic.looped = false
        if tonumber(data.volume) then FearMusic.volume = math.clamp(tonumber(data.volume), 0, 1.5) end
        if tonumber(data.index) then FearMusic.index = math.clamp(math.floor(tonumber(data.index)), 1, #M4LWARE_JUKEBOX) end
        if tonumber(data.musicSizeLevel) then
            FearMusic.musicSizeLevel = math.clamp(math.floor(tonumber(data.musicSizeLevel) + 0.5), 1, 10)
            FearMusic.playerScale = 0.5 + (FearMusic.musicSizeLevel * 0.1)
            FearMusic.libraryScale = FearMusic.playerScale
        else
            -- Primera vez usando el selector 1-10: siempre empieza en 5.
            FearMusic.musicSizeLevel = 5
            FearMusic.playerScale = 1.0
            FearMusic.libraryScale = 1.0
        end
        if type(data.favorites) == "table" then FearMusic.favorites = data.favorites end
        if type(data.playlist) == "table" then FearMusic.playlist = data.playlist end
        if data.view == "all" or data.view == "liked" or data.view == "playlist" then FearMusic.view = data.view end
    end)
end
_fearMusicLoad()
FearMusic.looped = false

local function _fearFileExists(path)
    if type(isfile) ~= "function" then return false end
    local ok, result = pcall(isfile, path)
    return ok and result == true
end

local function _fearDownloadSong(option)
    if not option then return false end
    if option.embedded then return SunUI.materialize(option.embedded) ~= nil end
    if not option.url or type(writefile) ~= "function" then return false end
    if _fearFileExists(option.file) then return true end
    local data = nil
    if type(req) == "function" then
        pcall(function()
            local result = req({Url=option.url, Method="GET", Headers={['User-Agent']='Mozilla/5.0'}})
            if result then data = result.Body or result.body end
        end)
    end
    if type(data) ~= "string" or #data < 1024 then
    end
    if type(data) ~= "string" or #data < 1024 then return false end
    local ok = pcall(writefile, option.file, data)
    return ok
end

local _fearCoverAssets = {}

local function _fearSongKey(option)
    if not option then return "" end
    return tostring(option.libraryKey or option.file or option.name or "")
end

local function _fearUrlEncode(value)
    value = tostring(value or "")
    value = value:gsub("\n", "\r\n")
    value = value:gsub("([^%w%-_%.~ ])", function(c)
        return string.format("%%%02X", string.byte(c))
    end)
    return value:gsub(" ", "%%20")
end

local function _fearHttpGet(url)
    local body = nil
    if type(req) == "function" then
        pcall(function()
            local result = req({
                Url = url,
                Method = "GET",
                Headers = {["User-Agent"] = "Mozilla/5.0"}
            })
            if result then body = result.Body or result.body end
        end)
    end
    if type(body) ~= "string" or body == "" then
    end
    return type(body) == "string" and body or nil
end

local function _fearGetCoverAsset(option, index)
    if not option then return nil end
    local key = _fearSongKey(option)
    if _fearCoverAssets[key] then return _fearCoverAssets[key] end

    local assetFn = getcustomasset or getsynasset
    if type(assetFn) ~= "function" or type(writefile) ~= "function" then return nil end

    local safeKey = tostring(option.file or option.name or index or "song")
    safeKey = safeKey:gsub("[^%w_%-]", "_")
    if #safeKey > 90 then safeKey = safeKey:sub(1, 90) end
    local coverFile = "FearHubExactCover_" .. safeKey .. ".jpg"
    if _fearFileExists(coverFile) then
        local ok, asset = pcall(assetFn, coverFile)
        if ok and type(asset) == "string" and asset ~= "" then
            _fearCoverAssets[key] = asset
            return asset
        end
    end

    local coverUrl = option.coverUrl
    if type(coverUrl) ~= "string" or coverUrl == "" then return nil end

    local imageData = _fearHttpGet(coverUrl)
    if type(imageData) ~= "string" or #imageData < 512 then return nil end
    if not pcall(writefile, coverFile, imageData) then return nil end

    local ok, asset = pcall(assetFn, coverFile)
    if ok and type(asset) == "string" and asset ~= "" then
        _fearCoverAssets[key] = asset
        return asset
    end
    return nil
end

local function _fearDestroySound()
    FearMusic.token = FearMusic.token + 1
    if FearMusic.sound then
        pcall(function() FearMusic.sound:Stop() end)
        pcall(function() FearMusic.sound:Destroy() end)
        FearMusic.sound = nil
    end
    FearMusic.playing = false
    FearMusic.paused = false
    FearMusic.loading = false
end

local function _fearCreateSound(index)
    local option = M4LWARE_JUKEBOX[index]
    if not option then return nil end
    local assetFn = getcustomasset or getsynasset
    if type(assetFn) ~= "function" then return nil end
    if option.embedded and not SunUI.materialize(option.embedded) then return nil end
    if not _fearFileExists(option.file) then
        if not _fearDownloadSong(option) then return nil end
    end
    local okAsset, asset = pcall(assetFn, option.file)
    if not okAsset or type(asset) ~= "string" or asset == "" then return nil end
    local sound = Instance.new("Sound")
    sound.Name = "SunburnSongsSound"
    sound.SoundId = asset
    sound.Volume = FearMusic.volume
    sound.Looped = false
    sound.Parent = SoundService
    if option.startAt then pcall(function() sound.TimePosition = option.startAt end) end
    return sound
end

local _fearRefreshMusicUI = function() end

local function _fearSongAllowedInView(index, view)
    local option = M4LWARE_JUKEBOX[index]
    if not option then return false end
    if view == "liked" then
        return FearMusic.favorites[_fearSongKey(option)] == true
    elseif view == "playlist" then
        return FearMusic.playlist[_fearSongKey(option)] == true
    end
    return true
end

local function _fearFirstSongInView(view)
    for i = 1, #M4LWARE_JUKEBOX do
        if _fearSongAllowedInView(i, view) then
            return i
        end
    end
    return nil
end

local function _fearAdjacentSongInView(currentIndex, direction, view)
    direction = direction < 0 and -1 or 1
    if direction > 0 then
        for i = currentIndex + 1, #M4LWARE_JUKEBOX do
            if _fearSongAllowedInView(i, view) then
                return i
            end
        end
    else
        for i = currentIndex - 1, 1, -1 do
            if _fearSongAllowedInView(i, view) then
                return i
            end
        end
    end
    return nil
end

local function _fearRandomSongInView(view, avoidIndex)
    local choices = {}
    for i = 1, #M4LWARE_JUKEBOX do
        if _fearSongAllowedInView(i, view) and i ~= avoidIndex then
            table.insert(choices, i)
        end
    end

    -- Si solo existe una canción disponible, permite repetirla.
    if #choices == 0 and avoidIndex and _fearSongAllowedInView(avoidIndex, view) then
        return avoidIndex
    end
    if #choices == 0 then return nil end

    return choices[math.random(1, #choices)]
end

local function _fearPlaySong(index, reset)
    if #M4LWARE_JUKEBOX == 0 then return end
    if not index or index < 1 or index > #M4LWARE_JUKEBOX then return end
    FearMusic.firstPlayPending = false

    if FearMusic.sound and FearMusic.paused and FearMusic.index == index and not reset then
        local ok = pcall(function() FearMusic.sound:Resume() end)
        if not ok then pcall(function() FearMusic.sound:Play() end) end
        FearMusic.paused = false
        FearMusic.playing = true
        _fearRefreshMusicUI()
        return
    end

    FearMusic.index = index
    _fearDestroySound()
    FearMusic.loading = true
    FearMusic.index = index
    local myToken = FearMusic.token
    _fearRefreshMusicUI()

    task.spawn(function()
        local sound = _fearCreateSound(index)
        if myToken ~= FearMusic.token then
            if sound then pcall(function() sound:Destroy() end) end
            return
        end
        FearMusic.loading = false
        if not sound then
            _fearRefreshMusicUI()
            return
        end
        FearMusic.sound = sound
        sound.Looped = false
        sound.Volume = FearMusic.volume
        local option = M4LWARE_JUKEBOX[index]
        if option and option.startAt then pcall(function() sound.TimePosition = option.startAt end) end
        sound.Ended:Connect(function()
            if FearMusic.sound ~= sound then return end
            FearMusic.playing = false
            FearMusic.paused = false
            local nextIndex = _fearRandomSongInView(FearMusic.view, index)
            if nextIndex then
                task.defer(function() _fearPlaySong(nextIndex, true) end)
            else
                _fearRefreshMusicUI()
            end
        end)
        pcall(function() sound:Play() end)
        FearMusic.playing = true
        FearMusic.paused = false
        _fearMusicSave()
        _fearRefreshMusicUI()
    end)
end

local function _fearTogglePlay()
    if not FearMusic.sound then
        local index
        if FearMusic.firstPlayPending then
            index = _fearRandomSongInView(FearMusic.view, nil)
        else
            index = FearMusic.index
            if not _fearSongAllowedInView(index, FearMusic.view) then
                index = _fearFirstSongInView(FearMusic.view)
            end
        end
        if index then _fearPlaySong(index, true) end
        return
    end
    if not FearMusic.playing and not FearMusic.paused then
        _fearPlaySong(FearMusic.index or _fearFirstSongInView(FearMusic.view), true)
        return
    end
    if FearMusic.playing then
        pcall(function() FearMusic.sound:Pause() end)
        FearMusic.playing = false
        FearMusic.paused = true
    else
        local ok = pcall(function() FearMusic.sound:Resume() end)
        if not ok then pcall(function() FearMusic.sound:Play() end) end
        FearMusic.playing = true
        FearMusic.paused = false
    end
    _fearRefreshMusicUI()
end

local function _fearFormatTime(seconds)
    seconds = math.max(0, tonumber(seconds) or 0)
    local n = math.floor(seconds + 0.5)
    return string.format("%d:%02d", math.floor(n/60), n%60)
end

local function _fearBuildMusicUI()
    local parent = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui")
    local old = parent:FindFirstChild("SunburnSongs")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "SunburnSongs"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 90
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = parent
    FearMusic.gui = gui

    local GREEN = getThemeColor()
    local BLACK = SunUI.palette.base
    local PANEL = SunUI.palette.base
    local PANEL2 = SunUI.palette.panel
    local CARD = SunUI.palette.panel
    local HOVER = SunUI.palette.panel
    local WHITE2 = Color3.fromRGB(248, 248, 250)
    local MUTED = Color3.fromRGB(170, 173, 180)
    local MUTED2 = Color3.fromRGB(154, 157, 164)
    local APP_W, APP_H = 720, 440
    local SIDE_W, PLAYER_H = 166, 88

    local function round(obj, radius)
        local c = Instance.new("UICorner", obj)
        c.CornerRadius = UDim.new(0, radius or 8)
        return c
    end

    local function makeText(parentObj, textValue, size, pos, font, textSize, color, align, z)
        local t = Instance.new("TextLabel", parentObj)
        t.Size = size
        t.Position = pos
        t.BackgroundTransparency = 1
        t.Text = textValue or ""
        t.TextColor3 = color or WHITE2
        t.Font = font or Enum.Font.Gotham
        t.TextSize = textSize or 11
        t.TextXAlignment = align or Enum.TextXAlignment.Left
        t.TextYAlignment = Enum.TextYAlignment.Center
        t.TextTruncate = Enum.TextTruncate.AtEnd
        t.ZIndex = z or 110
        return t
    end

    local function makeIconButton(parentObj, textValue, size, pos, bg, fg, z)
        local b = Instance.new("TextButton", parentObj)
        b.Size = size
        b.Position = pos
        b.BackgroundColor3 = bg or Color3.fromRGB(0, 0, 0)
        b.BorderSizePixel = 0
        b.Text = textValue or ""
        b.TextColor3 = fg or WHITE2
        b.Font = Enum.Font.GothamBold
        b.TextSize = 13
        b.AutoButtonColor = false
        b.ZIndex = z or 120
        round(b, math.max(8, math.floor(math.min(size.X.Offset, size.Y.Offset) / 2)))
        return b
    end

    local app = Instance.new("Frame", gui)
    app.Name = "SpotifyBox"
    app.Size = UDim2.fromOffset(APP_W, APP_H)
    app.AnchorPoint = Vector2.new(0.5, 0.5)
    app.Position = UDim2.fromScale(0.5, 0.5)
    app.BackgroundColor3 = PANEL
    app.BorderSizePixel = 0
    app.ClipsDescendants = true
    app.Visible = true
    app.Active = true
    app.ZIndex = 100
    round(app, 20)
    FearMusic.scene = SunUI.scene(app, 100, {corner = 20, compact = true, image = SunUI.asset(backgroundIndex)})
    FearMusic.scene.root.BackgroundTransparency = 0.2
    local appStroke = Instance.new("UIStroke", app)
    appStroke.Color = Color3.fromRGB(248, 248, 250)
    appStroke.Transparency = 0.18
    appStroke.Thickness = 1.35

    FearMusic.player = app
    FearMusic.library = app

    local appScale = Instance.new("UIScale", app)
    appScale.Name = "SunburnSongsScale"

    local function applyMusicScale()
        local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
        local maxFit = math.min((viewport.X - 18) / APP_W, (viewport.Y - 18) / APP_H)
        local level = math.clamp(math.floor(tonumber(FearMusic.musicSizeLevel) or 5), 1, 10)
        local multiplier = 0.5 + (level * 0.1)
        FearMusic.playerScale = multiplier
        FearMusic.libraryScale = multiplier
        appScale.Scale = math.max(0.35, math.min(multiplier, maxFit))
    end
    applyMusicScale()
    if workspace.CurrentCamera then
        workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(applyMusicScale)
    end

    local sidebar = Instance.new("Frame", app)
    sidebar.Size = UDim2.new(0, SIDE_W - 4, 1, -PLAYER_H - 8)
    sidebar.Position = UDim2.fromOffset(4, 4)
    sidebar.BackgroundColor3 = BLACK
    sidebar.BorderSizePixel = 0
    sidebar.ClipsDescendants = false
    sidebar.ZIndex = 101
    round(sidebar, 16)

    local brandDot = Instance.new("Frame", sidebar)
    brandDot.Size = UDim2.fromOffset(22, 22)
    brandDot.Position = UDim2.fromOffset(15, 15)
    brandDot.BackgroundColor3 = GREEN
    brandDot.BorderSizePixel = 0
    brandDot.ZIndex = 104
    round(brandDot, 11)

    local brandGlyph = makeText(brandDot, "≋", UDim2.fromScale(1,1), UDim2.new(), Enum.Font.GothamBlack, 15, BLACK, Enum.TextXAlignment.Center, 105)
    local brand = makeText(sidebar, "Sunburn Songs", UDim2.new(1,-52,0,26), UDim2.fromOffset(44,13), Enum.Font.GothamBlack, 13, WHITE2, Enum.TextXAlignment.Left, 104)

    local libraryTitle = makeText(sidebar, "YOUR LIBRARY", UDim2.new(1,-24,0,20), UDim2.fromOffset(14,64), Enum.Font.GothamBold, 9, MUTED, Enum.TextXAlignment.Left, 104)

    local navButtons = {}
    local function makeNav(view, label, glyph, y)
        local b = Instance.new("TextButton", sidebar)
        b.Name = "Nav_" .. view
        b.Size = UDim2.new(1,-20,0,38)
        b.Position = UDim2.fromOffset(10,y)
        b.BackgroundColor3 = BLACK
        b.BackgroundTransparency = 1
        b.BorderSizePixel = 0
        b.Text = ""
        b.AutoButtonColor = false
        b.ZIndex = 104
        round(b, 11)

        local icon = makeText(b, glyph, UDim2.fromOffset(26,26), UDim2.fromOffset(8,6), Enum.Font.GothamBold, 14, MUTED, Enum.TextXAlignment.Center, 105)
        local txt = makeText(b, label, UDim2.new(1,-44,1,0), UDim2.fromOffset(42,0), Enum.Font.GothamBold, 10, MUTED, Enum.TextXAlignment.Left, 105)
        navButtons[view] = {button=b, icon=icon, text=txt}

        b.MouseEnter:Connect(function()
            if FearMusic.view ~= view then
                txt.TextColor3 = WHITE2
                icon.TextColor3 = WHITE2
            end
        end)
        b.MouseLeave:Connect(function()
            if FearMusic.view ~= view then
                txt.TextColor3 = MUTED
                icon.TextColor3 = MUTED
            end
        end)
        return b
    end

    local allNav = makeNav("all", "All Songs", "♫", 92)
    local likedNav = makeNav("liked", "Liked Songs", "♥", 134)
    local playlistNav = makeNav("playlist", "My Playlist", "▤", 176)

    local playlistCard = Instance.new("Frame", sidebar)
    playlistCard.Size = UDim2.new(1,-20,0,90)
    playlistCard.Position = UDim2.fromOffset(10,232)
    playlistCard.BackgroundColor3 = Color3.fromRGB(15,15,18)
    playlistCard.BorderSizePixel = 0
    playlistCard.ClipsDescendants = true
    playlistCard.ZIndex = 103
    round(playlistCard, 14)
    local playlistStroke = Instance.new("UIStroke", playlistCard)
    playlistStroke.Color = Color3.fromRGB(68,68,75)
    playlistStroke.Transparency = 0.58
    playlistStroke.Thickness = 1

    local playlistArt = Instance.new("Frame", playlistCard)
    playlistArt.Size = UDim2.fromOffset(54,54)
    playlistArt.Position = UDim2.fromOffset(9,9)
    playlistArt.BackgroundColor3 = Color3.fromRGB(12,12,14)
    playlistArt.BorderSizePixel = 0
    playlistArt.ZIndex = 104
    round(playlistArt, 10)
    local artGrad = Instance.new("UIGradient", playlistArt)
    artGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(5,5,6)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(248,248,250)),
    })
    artGrad.Rotation = 35
    makeText(playlistArt, "♥", UDim2.fromScale(1,1), UDim2.new(), Enum.Font.GothamBold, 21, WHITE2, Enum.TextXAlignment.Center, 105)
    makeText(playlistCard, "Liked Songs", UDim2.new(1,-75,0,20), UDim2.fromOffset(72,12), Enum.Font.GothamBold, 10, WHITE2, Enum.TextXAlignment.Left, 105)
    local likedCountLabel = makeText(playlistCard, "0 songs", UDim2.new(1,-75,0,18), UDim2.fromOffset(72,32), Enum.Font.Gotham, 8, MUTED, Enum.TextXAlignment.Left, 105)
    local playlistCountLabel = makeText(playlistCard, "Playlist · 0", UDim2.new(1,-75,0,18), UDim2.fromOffset(72,50), Enum.Font.Gotham, 8, MUTED, Enum.TextXAlignment.Left, 105)

    local content = Instance.new("Frame", app)
    content.Size = UDim2.new(1,-SIDE_W-4,1,-PLAYER_H-8)
    content.Position = UDim2.fromOffset(SIDE_W,4)
    content.BackgroundColor3 = PANEL
    content.BorderSizePixel = 0
    content.ClipsDescendants = false
    content.ZIndex = 101
    round(content, 16)

    local header = Instance.new("Frame", content)
    header.Size = UDim2.new(1,0,0,98)
    header.BackgroundColor3 = Color3.fromRGB(5,5,6)
    header.BorderSizePixel = 0
    header.ZIndex = 102
    round(header, 16)
    local headerGrad = Instance.new("UIGradient", header)
    headerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(20,20,23)),
        ColorSequenceKeypoint.new(1, PANEL),
    })
    headerGrad.Rotation = 90

    local viewTitle = makeText(content, "All Songs", UDim2.new(1,-250,0,28), UDim2.fromOffset(18,10), Enum.Font.GothamBlack, 20, WHITE2, Enum.TextXAlignment.Left, 110)
    local viewSub = makeText(content, tostring(#M4LWARE_JUKEBOX).." songs", UDim2.new(1,-250,0,18), UDim2.fromOffset(19,38), Enum.Font.Gotham, 8, MUTED, Enum.TextXAlignment.Left, 110)

    local search = Instance.new("TextBox", content)
    search.Size = UDim2.fromOffset(270,34)
    search.Position = UDim2.fromOffset(18,59)
    search.BackgroundColor3 = Color3.fromRGB(18,18,21)
    search.BorderSizePixel = 0
    search.Text = ""
    search.PlaceholderText = "What do you want to listen to?"
    search.PlaceholderColor3 = Color3.fromRGB(105,108,115)
    search.TextColor3 = Color3.fromRGB(235,237,241)
    search.Font = Enum.Font.GothamMedium
    search.TextSize = 9
    search.TextXAlignment = Enum.TextXAlignment.Left
    search.ClearTextOnFocus = false
    search.ZIndex = 110
    round(search, 14)
    local searchStroke = Instance.new("UIStroke", search)
    searchStroke.Color = Color3.fromRGB(70,70,78)
    searchStroke.Transparency = 0.62
    searchStroke.Thickness = 1
    local searchPad = Instance.new("UIPadding", search)
    searchPad.PaddingLeft = UDim.new(0,14)
    searchPad.PaddingRight = UDim.new(0,10)

    local sizeLabel = makeText(content, "SIZE 1-10", UDim2.fromOffset(58,20), UDim2.new(1,-180,0,18), Enum.Font.GothamBold, 8, MUTED, Enum.TextXAlignment.Center, 115)

    local sizeInput = Instance.new("TextBox", content)
    sizeInput.Size = UDim2.fromOffset(48, 30)
    sizeInput.Position = UDim2.new(1, -116, 0, 13)
    sizeInput.BackgroundColor3 = Color3.fromRGB(18,18,21)
    sizeInput.BorderSizePixel = 0
    sizeInput.Text = tostring(math.clamp(math.floor(tonumber(FearMusic.musicSizeLevel) or 5), 1, 10))
    sizeInput.PlaceholderText = "5"
    sizeInput.PlaceholderColor3 = MUTED2
    sizeInput.TextColor3 = WHITE2
    sizeInput.Font = Enum.Font.GothamBold
    sizeInput.TextSize = 13
    sizeInput.TextXAlignment = Enum.TextXAlignment.Center
    sizeInput.ClearTextOnFocus = false
    sizeInput.Active = true
    sizeInput.Selectable = true
    sizeInput.ZIndex = 160
    round(sizeInput, 10)
    local sizeInputStroke = Instance.new("UIStroke", sizeInput)
    sizeInputStroke.Color = Color3.fromRGB(105,108,115)
    sizeInputStroke.Transparency = 0.18
    sizeInputStroke.Thickness = 1

    local close = makeIconButton(content, "X", UDim2.fromOffset(34,34), UDim2.new(1,-52,0,11), BLACK, WHITE2, 160)
    close.TextSize = 15

    local listHeader = Instance.new("Frame", content)
    listHeader.Size = UDim2.new(1,-28,0,24)
    listHeader.Position = UDim2.fromOffset(14,100)
    listHeader.BackgroundTransparency = 1
    listHeader.ZIndex = 104
    makeText(listHeader, "#", UDim2.fromOffset(24,24), UDim2.fromOffset(4,0), Enum.Font.Gotham, 8, MUTED2, Enum.TextXAlignment.Center, 105)
    makeText(listHeader, "TITLE", UDim2.new(1,-130,1,0), UDim2.fromOffset(34,0), Enum.Font.GothamBold, 8, MUTED2, Enum.TextXAlignment.Left, 105)
    makeText(listHeader, "♥", UDim2.fromOffset(28,24), UDim2.new(1,-70,0,0), Enum.Font.Gotham, 9, MUTED2, Enum.TextXAlignment.Center, 105)
    makeText(listHeader, "+", UDim2.fromOffset(28,24), UDim2.new(1,-36,0,0), Enum.Font.Gotham, 10, MUTED2, Enum.TextXAlignment.Center, 105)
    local headerLine = Instance.new("Frame", listHeader)
    headerLine.Size = UDim2.new(1,0,0,1)
    headerLine.Position = UDim2.new(0,0,1,-1)
    headerLine.BackgroundColor3 = Color3.fromRGB(48,49,54)
    headerLine.BorderSizePixel = 0
    headerLine.ZIndex = 105

    local list = Instance.new("ScrollingFrame", content)
    list.Size = UDim2.new(1,-24,1,-130)
    list.Position = UDim2.fromOffset(12,126)
    list.BackgroundTransparency = 1
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 3
    list.ScrollBarImageColor3 = Color3.fromRGB(180,184,192)
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    list.CanvasSize = UDim2.new()
    list.ZIndex = 103
    local listLayout = Instance.new("UIListLayout", list)
    listLayout.Padding = UDim.new(0,2)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local bottom = Instance.new("Frame", app)
    bottom.Size = UDim2.new(1,-8,0,PLAYER_H-4)
    bottom.Position = UDim2.new(0,4,1,-PLAYER_H)
    bottom.BackgroundColor3 = Color3.fromRGB(5,5,6)
    bottom.BorderSizePixel = 0
    bottom.ZIndex = 130
    round(bottom, 16)
    local bottomLine = Instance.new("Frame", bottom)
    bottomLine.Size = UDim2.new(1,0,0,1)
    bottomLine.BackgroundColor3 = Color3.fromRGB(48,49,54)
    bottomLine.BorderSizePixel = 0
    bottomLine.ZIndex = 131

    local nowCoverBg = Instance.new("Frame", bottom)
    nowCoverBg.Size = UDim2.fromOffset(58,58)
    nowCoverBg.Position = UDim2.fromOffset(12,14)
    nowCoverBg.BackgroundColor3 = CARD
    nowCoverBg.BorderSizePixel = 0
    nowCoverBg.ClipsDescendants = true
    nowCoverBg.ZIndex = 132
    round(nowCoverBg, 10)
    local nowFallback = makeText(nowCoverBg, "♫", UDim2.fromScale(1,1), UDim2.new(), Enum.Font.GothamBlack, 20, MUTED, Enum.TextXAlignment.Center, 133)
    local nowCover = Instance.new("ImageLabel", nowCoverBg)
    nowCover.Size = UDim2.fromScale(1,1)
    nowCover.BackgroundTransparency = 1
    nowCover.Image = ""
    nowCover.ScaleType = Enum.ScaleType.Crop
    nowCover.ZIndex = 134

    local nowTitle = makeText(bottom, "Choose a song", UDim2.fromOffset(158,22), UDim2.fromOffset(80,18), Enum.Font.GothamBold, 10, WHITE2, Enum.TextXAlignment.Left, 133)
    local nowArtist = makeText(bottom, "Sunburn Songs", UDim2.fromOffset(158,18), UDim2.fromOffset(80,39), Enum.Font.Gotham, 8, MUTED, Enum.TextXAlignment.Left, 133)
    local nowHeart = makeIconButton(bottom, "♡", UDim2.fromOffset(26,26), UDim2.fromOffset(237,28), Color3.fromRGB(20,20,23), MUTED, 134)
    nowHeart.BackgroundTransparency = 1
    nowHeart.TextSize = 16

    local prevBtn = makeIconButton(bottom, "◀", UDim2.fromOffset(30,30), UDim2.fromOffset(302,11), Color3.fromRGB(20,20,23), MUTED, 134)
    prevBtn.BackgroundTransparency = 1
    local playBtn = makeIconButton(bottom, "▶", UDim2.fromOffset(36,36), UDim2.fromOffset(342,8), WHITE2, BLACK, 135)
    playBtn.TextSize = 15
    local nextBtn = makeIconButton(bottom, "▶", UDim2.fromOffset(30,30), UDim2.fromOffset(388,11), Color3.fromRGB(20,20,23), MUTED, 134)
    nextBtn.BackgroundTransparency = 1
    local progressHit = Instance.new("TextButton", bottom)
    progressHit.Size = UDim2.fromOffset(255,22)
    progressHit.Position = UDim2.fromOffset(293,49)
    progressHit.BackgroundTransparency = 1
    progressHit.Text = ""
    progressHit.ZIndex = 135
    local progressBack = Instance.new("Frame", progressHit)
    progressBack.Size = UDim2.new(1,0,0,4)
    progressBack.Position = UDim2.new(0,0,0.5,-2)
    progressBack.BackgroundColor3 = Color3.fromRGB(48,49,54)
    progressBack.BorderSizePixel = 0
    progressBack.ZIndex = 136
    round(progressBack, 2)
    local progressFill = Instance.new("Frame", progressBack)
    progressFill.Size = UDim2.new(0,0,1,0)
    progressFill.BackgroundColor3 = WHITE2
    progressFill.BorderSizePixel = 0
    progressFill.ZIndex = 137
    round(progressFill, 2)

    local timeNow = makeText(bottom, "0:00", UDim2.fromOffset(40,16), UDim2.fromOffset(252,51), Enum.Font.Gotham, 7, MUTED2, Enum.TextXAlignment.Right, 134)
    local timeTotal = makeText(bottom, "0:00", UDim2.fromOffset(40,16), UDim2.fromOffset(550,51), Enum.Font.Gotham, 7, MUTED2, Enum.TextXAlignment.Left, 134)

    local volMinus = makeIconButton(bottom, "−", UDim2.fromOffset(24,24), UDim2.fromOffset(606,32), Color3.fromRGB(20,20,23), MUTED, 134)
    volMinus.BackgroundTransparency = 1
    local volumeLbl = makeText(bottom, "85%", UDim2.fromOffset(44,20), UDim2.fromOffset(632,34), Enum.Font.GothamBold, 8, MUTED, Enum.TextXAlignment.Center, 134)
    local volPlus = makeIconButton(bottom, "+", UDim2.fromOffset(24,24), UDim2.fromOffset(678,32), Color3.fromRGB(20,20,23), MUTED, 134)
    volPlus.BackgroundTransparency = 1

    local rows = {}
    local coverPending = {}

    local function countMap(map)
        local count = 0
        for _, option in ipairs(M4LWARE_JUKEBOX) do
            if map[_fearSongKey(option)] == true then count = count + 1 end
        end
        return count
    end

    local refreshRows
    local refreshNav

    local function setCover(imageLabel, fallback, asset)
        if asset and asset ~= "" then
            imageLabel.Image = asset
            imageLabel.Visible = true
            fallback.Visible = false
        else
            imageLabel.Image = ""
            imageLabel.Visible = false
            fallback.Visible = true
        end
    end

    local function requestCover(index)
        if coverPending[index] then return end
        local option = M4LWARE_JUKEBOX[index]
        if not option then return end
        local key = _fearSongKey(option)
        local cached = _fearCoverAssets[key]
        if cached then
            local entry = rows[index]
            if entry then setCover(entry.cover, entry.fallback, cached) end
            if FearMusic.index == index then setCover(nowCover, nowFallback, cached) end
            return
        end
        coverPending[index] = true
        task.spawn(function()
            local asset = _fearGetCoverAsset(option, index)
            coverPending[index] = nil
            if not gui.Parent then return end
            if asset then
                local entry = rows[index]
                if entry then setCover(entry.cover, entry.fallback, asset) end
                if FearMusic.index == index then setCover(nowCover, nowFallback, asset) end
            end
        end)
    end

    for i, option in ipairs(M4LWARE_JUKEBOX) do
        local row = Instance.new("Frame", list)
        row.Name = "Song_" .. tostring(i)
        row.Size = UDim2.new(1,-5,0,56)
        row.BackgroundColor3 = PANEL
        row.BackgroundTransparency = 1
        row.BorderSizePixel = 0
        row.ClipsDescendants = true
        row.LayoutOrder = i
        row.ZIndex = 105
        round(row, 12)
        local rowStroke = Instance.new("UIStroke", row)
        rowStroke.Color = Color3.fromRGB(62, 62, 70)
        rowStroke.Transparency = 0.72
        rowStroke.Thickness = 1

        local playArea = Instance.new("TextButton", row)
        playArea.Size = UDim2.new(1,-78,1,0)
        playArea.BackgroundTransparency = 1
        playArea.BorderSizePixel = 0
        playArea.Text = ""
        playArea.AutoButtonColor = false
        playArea.ZIndex = 106

        local selectedBar = Instance.new("Frame", row)
        selectedBar.Name = "SelectedBar"
        selectedBar.Size = UDim2.fromOffset(3, 36)
        selectedBar.Position = UDim2.new(0, 0, 0.5, -18)
        selectedBar.BackgroundColor3 = WHITE2
        selectedBar.BorderSizePixel = 0
        selectedBar.Visible = false
        selectedBar.ZIndex = 111
        round(selectedBar, 3)

        local indexLabel = makeText(row, tostring(i), UDim2.fromOffset(24,56), UDim2.fromOffset(3,0), Enum.Font.Gotham, 8, MUTED2, Enum.TextXAlignment.Center, 107)

        local coverBg = Instance.new("Frame", row)
        coverBg.Size = UDim2.fromOffset(42,42)
        coverBg.Position = UDim2.fromOffset(31,7)
        coverBg.BackgroundColor3 = CARD
        coverBg.BorderSizePixel = 0
        coverBg.ClipsDescendants = true
        coverBg.ZIndex = 107
        round(coverBg, 9)
        local fallback = makeText(coverBg, "♫", UDim2.fromScale(1,1), UDim2.new(), Enum.Font.GothamBlack, 14, MUTED, Enum.TextXAlignment.Center, 108)
        local cover = Instance.new("ImageLabel", coverBg)
        cover.Size = UDim2.fromScale(1,1)
        cover.BackgroundTransparency = 1
        cover.Image = ""
        cover.ScaleType = Enum.ScaleType.Crop
        cover.Visible = false
        cover.ZIndex = 109

        local title = makeText(row, option.name or "Unknown", UDim2.new(1,-176,0,21), UDim2.fromOffset(82,7), Enum.Font.GothamBold, 10, WHITE2, Enum.TextXAlignment.Left, 108)
        local artist = makeText(row, (option.preview and "PREVIEW 30s  /  " or "") .. (option.artist or "Unknown artist"), UDim2.new(1,-176,0,18), UDim2.fromOffset(82,29), Enum.Font.Gotham, 8, MUTED, Enum.TextXAlignment.Left, 108)

        local heart = makeIconButton(row, "♡", UDim2.fromOffset(30,30), UDim2.new(1,-68,0.5,-15), PANEL, MUTED, 110)
        heart.BackgroundTransparency = 1
        heart.TextSize = 15
        local add = makeIconButton(row, "+", UDim2.fromOffset(30,30), UDim2.new(1,-34,0.5,-15), PANEL, MUTED, 110)
        add.BackgroundTransparency = 1
        add.TextSize = 14

        rows[i] = {
            row=row, playArea=playArea, index=indexLabel, cover=cover, fallback=fallback,
            title=title, artist=artist, heart=heart, add=add, selectedBar=selectedBar, rowStroke=rowStroke
        }

        row.MouseEnter:Connect(function()
            row.BackgroundTransparency = 0
            row.BackgroundColor3 = FearMusic.index == i and Color3.fromRGB(32,32,37) or Color3.fromRGB(20,20,24)
        end)
        row.MouseLeave:Connect(function()
            local selected = FearMusic.index == i
            row.BackgroundTransparency = selected and 0 or 1
            row.BackgroundColor3 = selected and Color3.fromRGB(32,32,37) or PANEL
        end)

        playArea.Activated:Connect(function()
            FearMusic.index = i
            _fearPlaySong(i, true)
            if refreshRows then refreshRows() end
            requestCover(i)
        end)

        heart.Activated:Connect(function()
            local key = _fearSongKey(option)
            FearMusic.favorites[key] = FearMusic.favorites[key] ~= true
            _fearMusicSave()
            if refreshRows then refreshRows() end
            _fearRefreshMusicUI()
        end)

        add.Activated:Connect(function()
            local key = _fearSongKey(option)
            FearMusic.playlist[key] = FearMusic.playlist[key] ~= true
            _fearMusicSave()
            if refreshRows then refreshRows() end
        end)
    end

    refreshNav = function()
        for view, data in pairs(navButtons) do
            local selected = FearMusic.view == view
            data.button.BackgroundTransparency = selected and 0 or 1
            data.button.BackgroundColor3 = selected and CARD or BLACK
            data.text.TextColor3 = selected and WHITE2 or MUTED
            data.icon.TextColor3 = selected and GREEN or MUTED
        end
        local likedCount = countMap(FearMusic.favorites)
        local playlistCount = countMap(FearMusic.playlist)
        likedCountLabel.Text = tostring(likedCount) .. (likedCount == 1 and " song" or " songs")
        playlistCountLabel.Text = "Playlist · " .. tostring(playlistCount)
    end

    refreshRows = function()
        local query = string.lower(search.Text or "")
        local visibleCount = 0
        local likedCount = countMap(FearMusic.favorites)
        local playlistCount = countMap(FearMusic.playlist)

        if FearMusic.view == "liked" then
            viewTitle.Text = "Liked Songs"
            viewSub.Text = tostring(likedCount) .. (likedCount == 1 and " song" or " songs")
        elseif FearMusic.view == "playlist" then
            viewTitle.Text = "My Playlist"
            viewSub.Text = tostring(playlistCount) .. (playlistCount == 1 and " song" or " songs")
        else
            viewTitle.Text = "All Songs"
            viewSub.Text = tostring(#M4LWARE_JUKEBOX) .. " songs"
        end

        for i, option in ipairs(M4LWARE_JUKEBOX) do
            local key = _fearSongKey(option)
            local allowed = FearMusic.view == "all"
                or (FearMusic.view == "liked" and FearMusic.favorites[key] == true)
                or (FearMusic.view == "playlist" and FearMusic.playlist[key] == true)

            local hay = string.lower((option.name or "") .. " " .. (option.artist or "") .. " " .. (option.aliases or ""))
            local match = query == "" or string.find(hay, query, 1, true) ~= nil
            local visible = allowed and match
            local entry = rows[i]
            entry.row.Visible = visible

            if visible then
                visibleCount = visibleCount + 1
                entry.index.Text = tostring(visibleCount)
                requestCover(i)
            end

            local selected = FearMusic.index == i
            entry.row.BackgroundTransparency = selected and 0 or 1
            entry.row.BackgroundColor3 = selected and Color3.fromRGB(32,32,37) or PANEL
            entry.selectedBar.Visible = selected
            entry.index.Text = selected and "▶" or (visible and tostring(visibleCount) or tostring(i))
            entry.title.TextColor3 = selected and GREEN or WHITE2
            entry.artist.TextColor3 = selected and Color3.fromRGB(205,208,214) or MUTED
            entry.index.TextColor3 = selected and GREEN or MUTED2
            entry.heart.Text = FearMusic.favorites[key] == true and "♥" or "♡"
            entry.heart.TextColor3 = FearMusic.favorites[key] == true and GREEN or MUTED
            entry.add.Text = FearMusic.playlist[key] == true and "✓" or "+"
            entry.add.TextColor3 = FearMusic.playlist[key] == true and GREEN or MUTED
        end

        refreshNav()
    end

    local function refreshSongsTheme()
        local songWhite = getThemeColor()
        SunUI.trackSurface(app)
        SunUI.applySurface(app)
        GREEN = songWhite
        app.BackgroundColor3 = SunUI.palette.base
        sidebar.BackgroundColor3 = SunUI.palette.panel
        if FearMusic.scene then SunUI.tintScene(FearMusic.scene, songWhite) end

        appStroke.Color = songWhite
        playlistStroke.Color = songWhite
        searchStroke.Color = songWhite
        sizeInputStroke.Color = songWhite
        headerLine.BackgroundColor3 = songWhite
        bottomLine.BackgroundColor3 = songWhite
        progressFill.BackgroundColor3 = songWhite
        list.ScrollBarImageColor3 = songWhite
        brandDot.BackgroundColor3 = songWhite

        for _, entry in ipairs(rows) do
            if entry.rowStroke then entry.rowStroke.Color = songWhite end
            if entry.selectedBar then entry.selectedBar.BackgroundColor3 = songWhite end
        end
    end

    _G.M4RefreshMusicTheme = refreshSongsTheme
    refreshSongsTheme()

    local function setView(view)
        if view ~= "all" and view ~= "liked" and view ~= "playlist" then view = "all" end
        FearMusic.view = view
        search.Text = ""
        _fearMusicSave()
        refreshRows()
    end

    allNav.Activated:Connect(function() setView("all") end)
    likedNav.Activated:Connect(function() setView("liked") end)
    playlistNav.Activated:Connect(function() setView("playlist") end)
    playlistCard.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            setView("playlist")
        end
    end)
    search:GetPropertyChangedSignal("Text"):Connect(refreshRows)

    _fearRefreshMusicUI = function()
        local option = M4LWARE_JUKEBOX[FearMusic.index]
        nowTitle.Text = FearMusic.loading and "Loading..." or (option and (option.name .. (option.preview and "  [PREVIEW 30s]" or "")) or "Choose a song")
        nowArtist.Text = option and (option.artist or "Unknown artist") or "Sunburn Songs"
        playBtn.Text = FearMusic.playing and "Ⅱ" or "▶"
        FearMusic.looped = false
        volumeLbl.Text = tostring(math.floor((FearMusic.volume / 1.5) * 150 + 0.5)) .. "%"

        if option then
            local key = _fearSongKey(option)
            local liked = FearMusic.favorites[key] == true
            nowHeart.Text = liked and "♥" or "♡"
            nowHeart.TextColor3 = liked and GREEN or MUTED
            local cached = _fearCoverAssets[key]
            setCover(nowCover, nowFallback, cached)
            requestCover(FearMusic.index)
        else
            nowHeart.Text = "♡"
            nowHeart.TextColor3 = MUTED
            setCover(nowCover, nowFallback, nil)
        end

        if FearMusic.sound then
            FearMusic.sound.Volume = FearMusic.volume
            FearMusic.sound.Looped = false
        end
        if refreshRows then refreshRows() end
    end

    nowHeart.Activated:Connect(function()
        local option = M4LWARE_JUKEBOX[FearMusic.index]
        if not option then return end
        local key = _fearSongKey(option)
        FearMusic.favorites[key] = FearMusic.favorites[key] ~= true
        _fearMusicSave()
        _fearRefreshMusicUI()
    end)

    playBtn.Activated:Connect(_fearTogglePlay)
    prevBtn.Activated:Connect(function()
        local previousIndex = _fearAdjacentSongInView(FearMusic.index, -1, FearMusic.view)
        if previousIndex then _fearPlaySong(previousIndex, true) end
    end)
    nextBtn.Activated:Connect(function()
        local nextIndex = _fearRandomSongInView(FearMusic.view, FearMusic.index)
        if nextIndex then _fearPlaySong(nextIndex, true) end
    end)

    volMinus.Activated:Connect(function()
        FearMusic.volume = math.clamp(FearMusic.volume - 0.1, 0, 1.5)
        if FearMusic.sound then FearMusic.sound.Volume = FearMusic.volume end
        _fearMusicSave()
        _fearRefreshMusicUI()
    end)
    volPlus.Activated:Connect(function()
        FearMusic.volume = math.clamp(FearMusic.volume + 0.1, 0, 1.5)
        if FearMusic.sound then FearMusic.sound.Volume = FearMusic.volume end
        _fearMusicSave()
        _fearRefreshMusicUI()
    end)

    progressHit.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local sound = FearMusic.sound
        if not sound then return end
        local length = 0
        pcall(function() length = sound.TimeLength end)
        if length <= 0 then return end
        local w = math.max(1, progressBack.AbsoluteSize.X)
        local ratio = math.clamp((input.Position.X - progressBack.AbsolutePosition.X) / w, 0, 1)
        pcall(function() sound.TimePosition = ratio * length end)
    end)

    local function applySizeLevel(value, saveNow)
        local numberValue = tonumber(value)
        if not numberValue then
            sizeInput.Text = tostring(FearMusic.musicSizeLevel or 5)
            return
        end

        local level = math.clamp(math.floor(numberValue + 0.5), 1, 10)
        FearMusic.musicSizeLevel = level
        FearMusic.playerScale = 0.5 + (level * 0.1)
        FearMusic.libraryScale = FearMusic.playerScale
        sizeInput.Text = tostring(level)
        applyMusicScale()

        if saveNow ~= false then
            _fearMusicSave()
        end
    end

    sizeInput.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            task.defer(function()
                if sizeInput and sizeInput.Parent then sizeInput:CaptureFocus() end
            end)
        end
    end)

    sizeInput.FocusLost:Connect(function()
        applySizeLevel(sizeInput.Text, true)
    end)

    sizeInput:GetPropertyChangedSignal("Text"):Connect(function()
        local cleaned = tostring(sizeInput.Text or ""):gsub("[^0-9]", "")
        if #cleaned > 2 then cleaned = cleaned:sub(1, 2) end
        if cleaned ~= sizeInput.Text then
            sizeInput.Text = cleaned
        end
    end)

    local function closeMusicUI()
        app.Visible = false
        sizeInput:ReleaseFocus(false)
    end
    close.Activated:Connect(closeMusicUI)
    close.MouseButton1Click:Connect(closeMusicUI)

    local dragArea = Instance.new("Frame", app)
    dragArea.Size = UDim2.new(1, -132, 0, 58)
    dragArea.Position = UDim2.fromOffset(0, 0)
    dragArea.BackgroundTransparency = 1
    dragArea.Active = true
    dragArea.ZIndex = 103

    local dragging = false
    local dragStart = nil
    local appStart = nil
    dragArea.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            appStart = app.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and dragStart and appStart and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            local s = math.max(0.01, appScale.Scale)
            app.Position = UDim2.new(appStart.X.Scale, appStart.X.Offset + delta.X / s, appStart.Y.Scale, appStart.Y.Offset + delta.Y / s)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    _songState._openMusicPlayer = function()
        if not gui.Parent or not app.Parent then return false end
        app.Visible = true
        refreshRows()
        _fearRefreshMusicUI()
        return true
    end
    gui.Destroying:Connect(_fearDestroySound)

    refreshRows()
    _fearRefreshMusicUI()

    task.spawn(function()
        local priority = {FearMusic.index}
        for i = 1, #M4LWARE_JUKEBOX do
            if i ~= FearMusic.index then table.insert(priority, i) end
        end
        for _, i in ipairs(priority) do
            if not gui.Parent then return end
            requestCover(i)
            task.wait(0.16)
        end
    end)

    task.spawn(function()
        while gui.Parent do
            local sound = FearMusic.sound
            local position, length = 0, 0
            if sound then
                pcall(function() position = sound.TimePosition end)
                pcall(function() length = sound.TimeLength end)
                pcall(function() FearMusic.playing = sound.Playing end)
            end
            timeNow.Text = _fearFormatTime(position)
            timeTotal.Text = _fearFormatTime(length)
            local ratio = length > 0 and math.clamp(position / length, 0, 1) or 0
            progressFill.Size = UDim2.new(ratio,0,1,0)
            playBtn.Text = FearMusic.playing and "Ⅱ" or "▶"
            task.wait(0.10)
        end
    end)
end

_fearBuildMusicUI()
return _songState
end
function SunUI.openSongs()
    if SunUI.songsOpening then return end
    if SunUI.songsController and type(SunUI.songsController._openMusicPlayer) == "function" then
        local ok, opened = pcall(SunUI.songsController._openMusicPlayer)
        if ok and opened then return end
    end
    SunUI.songsOpening = true
    local ok, result = pcall(SunUI.createSongs)
    SunUI.songsOpening = false
    if ok then
        SunUI.songsController = result
    else
        warn("[Sunburn Songs] " .. tostring(result))
    end
end

function buildGui()
    local ROW_BG, ROW_BORDER = Color3.new(1, 1, 1), SunUI.palette.edge
    local WHITE, INP = SunUI.palette.ink, SunUI.palette.panel
    local GUI_W, GUI_H = 360, 560
    for _, parent in ipairs({CoreGui, pgui}) do
        for _, name in ipairs({"RivalHub", "RivalHubMobilePanel", "RivalHubSpeedIndicator", "RivalHubBootErrors"}) do
            pcall(function() local old = parent:FindFirstChild(name); if old then old:Destroy() end end)
        end
    end
    SunUI.cards, SunUI.scenes, SunUI.animated, SunUI.modeButtons = {}, {}, {}, {}
    gui = SunUI.new("ScreenGui", nil, {Name = "RivalHub", ResetOnSpawn = false,
        IgnoreGuiInset = true, DisplayOrder = 30, ZIndexBehavior = Enum.ZIndexBehavior.Sibling})
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    local ok = pcall(function() gui.Parent = CoreGui end)
    if not ok or not gui.Parent then gui.Parent = pgui end
    main = SunUI.new("Frame", gui, {Name = "Main", Size = UDim2.fromOffset(GUI_W, GUI_H),
        Position = UDim2.fromOffset(12, 12), BackgroundColor3 = SunUI.palette.base,
        ClipsDescendants = true, Active = true, ZIndex = 1})
    SunUI.round(main, 24)
    local border = SunUI.stroke(main, getThemeColor(), 0.48, 1.2)
    border.Name = "MainBorder"
    mainUIScale = SunUI.new("UIScale", main, {Scale = uiScaleValue / 100})
    SunUI.buildRays(main)
    local bg = SunUI.new("ImageLabel", main, {Name = "BackgroundImage", Size = UDim2.fromScale(1, 1),
        Image = SunUI.asset(backgroundIndex), ImageTransparency = backgroundImageTransparency,
        BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, ZIndex = 1})
    SunUI.round(bg, 24)
    local veil = SunUI.new("Frame", main, {Name = "BackgroundVeil", Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = SunUI.palette.base, BackgroundTransparency = 0.44, ZIndex = 2})
    SunUI.new("UIGradient", veil, {Rotation = 90, Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.75), NumberSequenceKeypoint.new(0.3, 0.35), NumberSequenceKeypoint.new(1, 0.1)})})
    SunUI.round(veil, 24)
    SunUI.heroScene = SunUI.scene(main, 3, {compact = true, useImage = false, ornaments = false, image = bg.Image})
    SunUI.heroScene.root.Name = "HeroLandscape"
    SunUI.heroScene.root.Size = UDim2.new(1, 0, 0, 168)
    local heroFade = SunUI.new("Frame", SunUI.heroScene.root, {Name = "PortraitFade",
        Position = UDim2.fromScale(0, 0.46), Size = UDim2.fromScale(1, 0.54),
        BackgroundColor3 = SunUI.palette.base, ZIndex = 14})
    SunUI.new("UIGradient", heroFade, {Rotation = 90, Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.64, 0.35), NumberSequenceKeypoint.new(1, 0)})})
    SunUI.scenes[1] = SunUI.heroScene
    local innerBorder = SunUI.new("Frame", main, {Name = "PanelInset", Position = UDim2.fromOffset(4, 4),
        Size = UDim2.new(1, -8, 1, -8), BackgroundTransparency = 1, ZIndex = 4})
    SunUI.round(innerBorder, 21)
    SunUI.stroke(innerBorder, SunUI.palette.ink, 0.93, 1)
    local topLight = SunUI.new("Frame", main, {Name = "TopLight", Position = UDim2.fromOffset(20, 168),
        Size = UDim2.new(1, -40, 0, 1), BackgroundColor3 = getThemeColor(), BackgroundTransparency = 0.43, ZIndex = 5})
    SunUI.new("UIGradient", topLight, {Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})})
    local horizon = SunUI.new("Frame", main, {Name = "HorizonLight", Position = UDim2.new(0, 24, 1, -36),
        Size = UDim2.new(1, -48, 0, 1), BackgroundColor3 = getThemeColor(), BackgroundTransparency = 0.86, ZIndex = 5})
    local header = SunUI.new("Frame", main, {Name = "ScriptHeader", Position = UDim2.fromOffset(24, 86),
        Size = UDim2.fromOffset(368, 72), BackgroundTransparency = 1, ZIndex = 15})
    SunUI.art = nil
    SunUI.shapeLabel = SunUI.text(header, "FELIZ NAVIDAD", UDim2.fromOffset(0, -67),
        UDim2.fromOffset(368, 16), 9, SunUI.palette.ink, 16)
    SunUI.shapeLabel.TextXAlignment = Enum.TextXAlignment.Center
    scriptLogoRef = SunUI.text(header, "SUNBURN", UDim2.fromOffset(0, 0), UDim2.fromOffset(368, 53), 50,
        Color3.new(1, 1, 1), 16)
    scriptLogoRef.Font, scriptLogoRef.TextScaled = Enum.Font.GothamBlack, true
    scriptLogoRef.TextXAlignment = Enum.TextXAlignment.Center
    scriptLogoRef.TextTruncate = Enum.TextTruncate.None
    SunUI.new("UITextSizeConstraint", scriptLogoRef, {MinTextSize = 30, MaxTextSize = 53})
    SunUI.titleGradient = SunUI.new("UIGradient", scriptLogoRef, {Rotation = 90,
        Color = ColorSequence.new(SunUI.palette.ink, SunUI.palette.coral)})
    local brandCaption = SunUI.text(header, "CHRISTMAS EDITION  /  CRY", UDim2.fromOffset(0, 54),
        UDim2.fromOffset(368, 16), 9, SunUI.palette.ink, 16)
    brandCaption.TextXAlignment = Enum.TextXAlignment.Center
    local close = SunUI.new("TextButton", main, {Name = "Close", Size = UDim2.fromOffset(28, 28),
        Position = UDim2.new(1, -43, 0, 16), Text = "X", TextSize = 18, Font = Enum.Font.GothamMedium,
        TextColor3 = WHITE, BackgroundColor3 = SunUI.palette.panel, BackgroundTransparency = 0.18,
        AutoButtonColor = false, ZIndex = 22})
    SunUI.round(close, 10)
    SunUI.stroke(close, getThemeColor(), 0.67, 1)
    close.MouseEnter:Connect(function() SunUI.tween(close, {BackgroundTransparency = 0}, 0.12) end)
    close.MouseLeave:Connect(function() SunUI.tween(close, {BackgroundTransparency = 0.18}, 0.12) end)
    miniBtn = SunUI.new("TextButton", gui, {Name = "MinimizedFrame", Size = UDim2.fromOffset(64, 28),
        Position = UDim2.fromOffset(14, 64), Text = "", BackgroundColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false, Visible = false, ZIndex = 25})
    SunUI.round(miniBtn, 14)
    SunUI.new("UIGradient", miniBtn, {Rotation = 20,
        Color = ColorSequence.new(SunUI.palette.edge, SunUI.palette.panel)})
    SunUI.stroke(miniBtn, getThemeColor(), 0.38, 1.2)
    local miniTitle = SunUI.text(miniBtn, "SUNBURN", UDim2.fromOffset(5, 0), UDim2.fromOffset(54, 28), 9, WHITE, 28)
    miniTitle.Font, miniTitle.TextTruncate = Enum.Font.GothamBold, Enum.TextTruncate.None
    miniTitle.TextXAlignment = Enum.TextXAlignment.Center
    miniBackgroundImage = nil
    local animating, animationId, tween = false, 0, nil
    local function animate(open)
        animationId = animationId + 1
        local thisId = animationId
        if tween then tween:Cancel() end
        local targetScale = SunUI.menuScale or mainUIScale.Scale
        animating, main.Visible, miniBtn.Visible = true, true, false
        if open then mainUIScale.Scale = targetScale * 0.975 end
        tween = TS:Create(mainUIScale, TweenInfo.new(SunUI.effects and 0.24 or 0,
            Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Scale = open and targetScale or targetScale * 0.975})
        tween.Completed:Connect(function()
            if thisId ~= animationId or not main.Parent then return end
            animating = false
            main.Visible, miniBtn.Visible = open, not open
            mainUIScale.Scale = SunUI.menuScale or targetScale
        end)
        tween:Play()
    end
    showGui = function() animate(true) end
    hideGui = function() animate(false) end
    close.Activated:Connect(hideGui)
    local miniPress
    miniBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            miniPress = input.Position
        end
    end)
    miniBtn.Activated:Connect(function(input)
        if not miniPress or not input or (input.Position - miniPress).Magnitude < 8 then showGui() end
    end)
    drag(miniBtn, 64)
    _G.__RivalHubMainOriginalPos = main.Position
    main:GetPropertyChangedSignal("Position"):Connect(function()
        if not animating then _G.__RivalHubMainOriginalPos = main.Position end
    end)
    drag(main, 168)
    local tabBar = SunUI.new("ScrollingFrame", main, {Name = "Navigation",
        CanvasSize = UDim2.fromOffset(376, 0), ScrollingDirection = Enum.ScrollingDirection.X,
        ScrollBarThickness = 2, ScrollBarImageColor3 = getThemeColor(), ElasticBehavior = Enum.ElasticBehavior.WhenScrollable, Size = UDim2.fromOffset(368, 64),
        Position = UDim2.fromOffset(24, 180), BackgroundColor3 = SunUI.palette.panel,
        BackgroundTransparency = 1, Active = false, ZIndex = 15})
    SunUI.round(tabBar, 16)
    SunUI.modeControl = SunUI.modeSwitch(main, UDim2.fromOffset(24, 117), UDim2.fromOffset(368, 32), 20)
    SunUI.searchBox = SunUI.new("TextBox", main, {Name = "OptionsSearch", Position = UDim2.fromOffset(24, 161),
        Size = UDim2.fromOffset(368, 34), BackgroundColor3 = SunUI.palette.base, BackgroundTransparency = 0.12,
        Text = "", PlaceholderText = "Buscar opciones...", PlaceholderColor3 = SunUI.palette.muted,
        TextColor3 = SunUI.palette.ink, TextSize = 12, Font = Enum.Font.GothamMedium, ClearTextOnFocus = false, ZIndex = 19})
    SunUI.round(SunUI.searchBox, 10); SunUI.stroke(SunUI.searchBox, SunUI.palette.edge, 0.6, 1)
    SunUI.new("UIPadding", SunUI.searchBox, {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)})
    SunUI.searchBox.TextXAlignment = Enum.TextXAlignment.Left
    local navStroke = SunUI.stroke(tabBar, SunUI.palette.edge, 1, 1)
    local navCaption = SunUI.text(tabBar, "E X P L O R E", UDim2.fromOffset(14, 10), UDim2.fromOffset(100, 18), 9,
        SunUI.palette.muted, 16)
    local railMark = SunUI.sun(tabBar, UDim2.new(0, 15, 1, -47), 28, 16)
    local railCaption = SunUI.text(tabBar, "FELIZ NAVIDAD", UDim2.new(0, 49, 1, -43), UDim2.fromOffset(64, 21), 8,
        Color3.fromRGB(176, 150, 132), 16)
    navCaption.Visible, railMark.Visible, railCaption.Visible = false, false, false
    local headingPanel = SunUI.new("Frame", main, {Name = "SectionPanel", Position = UDim2.fromOffset(12, 256),
        Size = UDim2.fromOffset(392, GUI_H - 298), BackgroundColor3 = SunUI.palette.panel,
        BackgroundTransparency = 0.18, ZIndex = 10})
    SunUI.round(headingPanel, 19)
    SunUI.stroke(headingPanel, SunUI.palette.edge, 0.90, 1)
    local pageHeading = SunUI.text(main, "Movement", UDim2.fromOffset(27, 267), UDim2.new(1, -115, 0, 31), 25, WHITE, 13)
    pageHeading.Name, pageHeading.Font = "SectionHeading", Enum.Font.Bodoni
    SunUI.pageHint = SunUI.text(main, "SPEED / MOVEMENT", UDim2.fromOffset(28, 299), UDim2.new(1, -60, 0, 12), 9,
        SunUI.palette.muted, 13)
    SunUI.pageNumber = SunUI.text(main, "01 / 06", UDim2.new(1, -81, 0, 276), UDim2.fromOffset(53, 18), 10,
        getThemeColor(), 13)
    SunUI.pageNumber.TextXAlignment = Enum.TextXAlignment.Right
    local tabContent = SunUI.new("Frame", main, {Name = "Content", Size = UDim2.new(1, -40, 1, -367),
        Position = UDim2.fromOffset(20, 320), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 12})
    local footer = SunUI.new("Frame", main, {Name = "Footer", Position = UDim2.new(0, 26, 1, -30),
        Size = UDim2.new(1, -52, 0, 20), BackgroundTransparency = 1, ZIndex = 13})
    SunUI.text(footer, "discord.gg/sunburn", UDim2.fromOffset(0, 0), UDim2.new(0.48, 0, 1, 0), 9,
        SunUI.palette.muted, 14)
    SunUI.footerStats = SunUI.text(footer, "-- FPS  ·  -- MS", UDim2.new(0.48, 0, 0, 0), UDim2.new(0.52, 0, 1, 0), 9,
        SunUI.palette.muted, 14)
    SunUI.footerStats.TextXAlignment = Enum.TextXAlignment.Right
    SunUI.shapeRefs = {header = header, navigation = tabBar, headingPanel = headingPanel, navStroke = navStroke,
        railMark = railMark, railCaption = railCaption, navCaption = navCaption,
        heading = pageHeading, content = tabContent, footer = footer, close = close,
        topLight = topLight, horizon = horizon, brandCaption = brandCaption}
    local tabs = {"Speed", "Custom", "Visual", "Settings", "Music", "Keybinds"}
    local titles = {"MOVE", "COMBAT", "GUI", "STEAL", "MUSIC", "BINDS"}
    local headings = {"Movement", "Combat", "GUI & Navidad", "Auto Steal", "Music", "Keybinds"}
    SunUI.pageTitles = {Speed = headings[1], Custom = headings[2], Visual = headings[3], Settings = headings[4], Music = headings[5], Keybinds = headings[6]}
    local hints = {"SPEED / MOVEMENT", "DEFENSE / TARGETING", "THEMES / DISPLAY", "MODES / TOOLS", "LIBRARY / PLAYLIST / PREVIEWS", "KEYBOARD / CONTROLLER"}
    tabButtons = {}
    local contentPages = {}
    SunUI.pages = contentPages
    for index, name in ipairs(tabs) do
        local button = SunUI.new("TextButton", tabBar, {Name = name, Text = "", Size = UDim2.fromOffset(64, 64),
            Position = UDim2.fromOffset((index - 1) * 76, 0), BackgroundColor3 = SunUI.palette.panel,
            AutoButtonColor = false, ZIndex = 16})
        SunUI.round(button, 14)
        local stroke = SunUI.stroke(button, getThemeColor(), 1, 1)
        stroke.Name = "TabStroke"
        SunUI.new("UIGradient", button, {Name = "TabGradient", Rotation = 0,
            Color = ColorSequence.new(SunUI.palette.edge, SunUI.palette.panel), Enabled = false})
        local caption = SunUI.text(button, titles[index], UDim2.fromOffset(0, 37), UDim2.fromOffset(64, 15), 9, WHITE, 17)
        caption.Name = "Caption"
        caption.TextXAlignment = Enum.TextXAlignment.Center
        local marker = SunUI.new("Frame", button, {Name = "Underline", Size = UDim2.fromOffset(16, 2),
            Position = UDim2.fromOffset(24, 57), BackgroundColor3 = getThemeColor(), Visible = false, ZIndex = 18})
        SunUI.round(marker, 2)
        local page = SunUI.new("ScrollingFrame", tabContent, {Name = name, Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1, ScrollBarThickness = 4, ScrollBarImageColor3 = getThemeColor(),
            ScrollBarImageTransparency = 0.6, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
            ScrollingDirection = Enum.ScrollingDirection.Y, ClipsDescendants = true, Visible = index == 1, ZIndex = 12})
        SunUI.new("UIListLayout", page, {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center})
        SunUI.new("UIPadding", page, {PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 6),
            PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 20)})
        contentPages[name] = page
        table.insert(tabButtons, button)
        local function select()
            if SunUI.searchBox and SunUI.searchBox.Text ~= "" then SunUI.searchBox.Text = "" end
            pageHeading.Text, SunUI.pageHint.Text = headings[index], hints[index]
            SunUI.pageNumber.Text = string.format("%02d / %02d", index, #tabs)
            SunUI.currentPage = name
            for _, content in pairs(contentPages) do content.Visible = false end
            page.Visible = true
            for _, tab in ipairs(tabButtons) do tab:SetAttribute("SunburnSelected", tab == button) end
            SunUI.styleTabs()
            if SunUI.effects then
                page.Position = UDim2.fromOffset(0, 5)
                SunUI.tween(page, {Position = UDim2.fromOffset(0, 0)}, 0.18)
            end
        end
        button.Activated:Connect(select)
        button.MouseEnter:Connect(function()
            if not button:GetAttribute("SunburnSelected") then SunUI.tween(button, {BackgroundTransparency = 0.12}, 0.12) end
        end)
        button.MouseLeave:Connect(function() SunUI.styleTabs() end)
        if index == 1 then select() end
    end

    local pageCounters, sectionCounters = {}, {}
    local function getNextOrder(page)
        pageCounters[page] = (pageCounters[page] or 0) + 1
        return pageCounters[page]
    end
    local function mkSect(page, text)
        sectionCounters[page] = (sectionCounters[page] or 0) + 1
        local row = SunUI.new("Frame", page, {Name = "Section", Size = UDim2.new(1, -4, 0, 21),
            BackgroundTransparency = 1, LayoutOrder = getNextOrder(page), ZIndex = 13})
        local label = SunUI.text(row, text:upper(), UDim2.fromOffset(4, 0), UDim2.new(1, -8, 1, 0), 10, SunUI.palette.muted, 14)
        label.Font = Enum.Font.GothamBold
        label.TextStrokeColor3, label.TextStrokeTransparency = Color3.new(0, 0, 0), 0.6
        return row
    end
    local function mkRow(page, height)
        local row = SunUI.new("Frame", page, {Name = "Control", Size = UDim2.new(1, -4, 0, ((height and height > 60) and height or 38)),
            BackgroundColor3 = ROW_BG, BackgroundTransparency = 0.5, LayoutOrder = getNextOrder(page), ZIndex = 13})
        SunUI.round(row, 7)
        SunUI.new("UIGradient", row, {Name = "RowSurface", Rotation = 0,
            Color = ColorSequence.new(SunUI.palette.panel, SunUI.palette.panel)})
        local stroke = SunUI.stroke(row, ROW_BORDER, 0.79, 1)
        stroke.Name = "RowStroke"
        local mark = SunUI.new("Frame", row, {Name = "ActiveMark", Position = UDim2.fromOffset(1, 10),
            Size = UDim2.new(0, 2, 1, -20), BackgroundColor3 = getThemeColor(), Visible = false, ZIndex = 14})
        SunUI.round(mark, 2)
        row.MouseEnter:Connect(function() SunUI.tween(stroke, {Transparency = row:GetAttribute("SunburnActive") and 0.30 or 0.48}, 0.12) end)
        row.MouseLeave:Connect(function() SunUI.tween(stroke, {Transparency = row:GetAttribute("SunburnActive") and 0.53 or 0.79}, 0.12) end)
        return row
    end
    local function mkLabel(row, text)
        local label = SunUI.text(row, text, UDim2.fromOffset(15, 0), UDim2.new(1, -158, 1, 0), 13, WHITE, 14)
        label.Name = "ControlLabel"
        return label
    end
    local function mkPill(row)
        local pill = SunUI.new("Frame", row, {Name = "Track", Size = UDim2.fromOffset(64, 28),
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -13, 0.5, 0),
            BackgroundColor3 = SunUI.palette.panel, ZIndex = 14})
        SunUI.round(pill, 14)
        SunUI.stroke(pill, ROW_BORDER, 0.6, 1)
        local state = SunUI.text(pill, "OFF", UDim2.fromOffset(26, 0), UDim2.fromOffset(34, 28), 9,
            SunUI.palette.muted, 15)
        state.Name, state.TextXAlignment = "State", Enum.TextXAlignment.Center
        local dot = SunUI.new("Frame", pill, {Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(20, 20), Position = UDim2.new(0, 14, 0.5, 0),
            BackgroundColor3 = SunUI.palette.muted, ZIndex = 15})
        SunUI.round(dot, "circle")
        SunUI.stroke(dot, SunUI.palette.ink, 0.76, 1)
        return pill, dot
    end
    local function animPill(pill, dot, on)
        SunUI.tween(pill, {BackgroundColor3 = on and getThemeColor():Lerp(SunUI.palette.edge, 0.27) or SunUI.palette.panel}, 0.18)
        SunUI.tween(dot, {Position = on and UDim2.new(1, -14, 0.5, 0) or UDim2.new(0, 14, 0.5, 0),
            BackgroundColor3 = on and SunUI.palette.ink or SunUI.palette.muted}, 0.18)
        local state = pill:FindFirstChild("State")
        if state then
            state.Text, state.Position = on and "ON" or "OFF", UDim2.fromOffset(on and 2 or 26, 0)
            state.TextColor3 = on and SunUI.palette.edge or SunUI.palette.muted
        end
        local edge = pill:FindFirstChildOfClass("UIStroke")
        if edge then edge.Color = on and getThemeColor() or ROW_BORDER; edge.Transparency = on and 0.23 or 0.6 end
    end
    local function mkToggle(page, text, callback)
        local row = mkRow(page, 48)
        local label = mkLabel(row, text)
        label.Size = UDim2.new(1, -102, 1, 0)
        local pill, dot = mkPill(row)
        local on = false
        local function set(value)
            on = value == true
            row:SetAttribute("SunburnActive", on)
            animPill(pill, dot, on)
            local edge, mark = row:FindFirstChildOfClass("UIStroke"), row:FindFirstChild("ActiveMark")
            edge.Transparency, edge.Color = on and 0.53 or 0.79, on and getThemeColor() or ROW_BORDER
            if mark then mark.Visible = on; mark.BackgroundColor3 = getThemeColor() end
        end
        local hit = SunUI.new("TextButton", row, {Name = "ToggleHit", Size = UDim2.fromScale(1, 1), Text = "",
            BackgroundTransparency = 1, AutoButtonColor = false, ZIndex = 18})
        hit.Activated:Connect(function()
            local previous = on
            set(not on)
            local ok, err = pcall(callback, on)
            if not ok then set(previous); warn("[SUNBURN] " .. text .. ": " .. tostring(err)) end
            task.defer(function() pcall(saveAllSettings) end)
        end)
        return set
    end

    local function mkSelector(row, default, options, callback)
        local frame = SunUI.new("Frame", row, {Name = "Selector", Size = UDim2.fromOffset(146, 32),
            Position = UDim2.new(1, -156, 0.5, -16), BackgroundColor3 = INP, BorderSizePixel = 0, ZIndex = 8})
        SunUI.round(frame, 10)
        SunUI.stroke(frame, ROW_BORDER, 0.72, 1)
        local title = row:FindFirstChild("ControlLabel")
        if title then title.Size = UDim2.new(1, -177, 1, 0) end
        local label = SunUI.text(frame, default, UDim2.fromOffset(30, 0), UDim2.fromOffset(86, 32), 12, WHITE, 9)
        label.Font = Enum.Font.GothamBold
        label.TextXAlignment = Enum.TextXAlignment.Center
        for i, direction in ipairs({-1, 1}) do
            local button = SunUI.new("TextButton", frame, {Size = UDim2.fromOffset(29, 32),
                Position = UDim2.fromOffset(i == 1 and 0 or 117, 0), BackgroundColor3 = INP,
                BorderSizePixel = 0, Text = direction == -1 and "‹" or "›", TextSize = 21,
                Font = Enum.Font.GothamMedium, TextColor3 = getThemeColor(), AutoButtonColor = false, ZIndex = 9})
            SunUI.round(button, 6)
            button.Activated:Connect(function()
                callback(direction, function(text) label.Text = text end)
                task.defer(function() pcall(saveAllSettings) end)
            end)
        end
        return label
    end
    local function mkBox(row, default, width, xoff, callback)
        local w = math.max(width or 56, 58)
        local title = row:FindFirstChild("ControlLabel")
        if title then title.Size = UDim2.new(1, -(w + 39), 1, 0) end
        local box = SunUI.new("TextBox", row, {Size = UDim2.fromOffset(w, 28),
            Position = UDim2.new(1, -math.max(xoff or 70, w + 10), 0.5, -14), Text = tostring(default),
            BackgroundColor3 = INP, BorderSizePixel = 0, Font = Enum.Font.GothamMedium, TextSize = 13,
            TextColor3 = SunUI.palette.ink, ClearTextOnFocus = false, ZIndex = 9})
        SunUI.round(box, 9)
        local border = SunUI.stroke(box, ROW_BORDER, 0.58, 1)
        local lastValid = tostring(default)
        box.Focused:Connect(function() border.Color = getThemeColor(); border.Transparency = 0.10 end)
        box.FocusLost:Connect(function()
            border.Color = ROW_BORDER; border.Transparency = 0.58
            local value = tonumber(box.Text)
            if value and value == value and math.abs(value) < math.huge then
                local ok = pcall(callback, value)
                if ok then lastValid = box.Text else box.Text = lastValid end
            else box.Text = lastValid end
            task.defer(function() pcall(saveAllSettings) end)
        end)
        return box
    end
    local function mkKeyButton(row, entry)
        local function name() return (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None" end
        local button = SunUI.new("TextButton", row, {Size = UDim2.fromOffset(116, 32),
            Position = UDim2.new(1, -128, 0.5, -16), Text = name(), BackgroundColor3 = INP,
            TextSize = 11, Font = Enum.Font.GothamBold, TextColor3 = WHITE, BorderSizePixel = 0,
            AutoButtonColor = false, ZIndex = 9})
        SunUI.round(button, 9)
        SunUI.stroke(button, ROW_BORDER, 0.42, 1)
        local connection, axisConnection, timeout, listening = nil, nil, nil, false
        local function stop()
            listening = false; _anyKeyListening = false
            if connection then connection:Disconnect(); connection = nil end
            if axisConnection then axisConnection:Disconnect(); axisConnection = nil end
            if timeout then pcall(task.cancel, timeout); timeout = nil end
            button.Text = name(); button.TextColor3 = WHITE
        end
        button.Activated:Connect(function()
            if listening then stop(); return end
            if _anyKeyListening then return end
            listening = true; _anyKeyListening = true
            button.Text = "Press a key"; button.TextColor3 = getThemeColor()
            local started = _tick()
            local function accept(input)
                if not listening then return end
                if input.KeyCode == Enum.KeyCode.Escape then stop(); return end
                if not isBindableInput(input) then return end
                local controller = isGamepadInput(input)
                if controller and _tick() - started < 0.2 then return end
                if controller and (input.KeyCode == Enum.KeyCode.ButtonL2 or input.KeyCode == Enum.KeyCode.ButtonR2)
                    and input.Position.Z < 0.55 then return end
                if controller then entry.gp = input.KeyCode; entry.kb = nil
                else entry.kb = input.KeyCode; entry.gp = nil end
                stop(); pcall(saveAllSettings, true)
            end
            connection = UIS.InputBegan:Connect(accept)
            axisConnection = UIS.InputChanged:Connect(accept)
            timeout = task.delay(10, stop)
        end)
        local title = row:FindFirstChild("ControlLabel")
        if title then title.Size = UDim2.new(1, -152, 1, 0) end
        table.insert(keyButtonRefs, {btn = button, entry = entry})
        return button
    end
    local function addKeybindRow(page, text, entry)
        local row = mkRow(page, 48)
        mkLabel(row, text)
        mkKeyButton(row, entry)
    end

    local speedPage = contentPages["Speed"]

    mkSect(speedPage, "Movement Speeds")
    do local row = mkRow(speedPage, 42); mkLabel(row, "Normal Speed"); normalBox = mkBox(row, NS, 50, 56, function(v) if v == v and v > 0 and v < math.huge then NS = v; if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end end end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Carry Speed"); carryBox = mkBox(row, CS, 50, 56, function(v) if v == v and v > 0 and v < math.huge then CS = v; if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end end end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Lagger Normal Speed"); laggerBox = mkBox(row, LAGGER_SPEED, 50, 56, function(v) if v == v and v > 0 and v < math.huge then LAGGER_SPEED = v; if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end end end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Lagger Carry Speed"); lagger2Box = mkBox(row, LAGGER_CARRY_SPEED, 50, 56, function(v) if v == v and v > 0 and v < math.huge then LAGGER_CARRY_SPEED = v; if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end end end) end

    mkSect(speedPage, "Speed Engine")
    do
        local row = mkRow(speedPage, 46)
        mkLabel(row, "Speed Motor")
        SunUI.motorLabel = mkSelector(row, useVenixCarryEngine and "Carry Boost" or "Direct", {"Direct", "Carry Boost"}, function(direction, update)
            useVenixCarryEngine = not useVenixCarryEngine
            update(useVenixCarryEngine and "Carry Boost" or "Direct")
            if _G.__RivalHubRefreshSpeedEngine then _G.__RivalHubRefreshSpeedEngine() end
        end)
    end
    SunUI.carrySetter = mkToggle(speedPage, "Auto Carry", function(on)
        MVPVenixCarry:setSoftStealEnabled(on)
        if on then useVenixCarryEngine = true end
        if SunUI.motorLabel then SunUI.motorLabel.Text = useVenixCarryEngine and "Carry Boost" or "Direct" end
        if _G.__RivalHubRefreshSpeedEngine then _G.__RivalHubRefreshSpeedEngine() end
    end)
    do
        local row = mkRow(speedPage, 46); mkLabel(row, "Auto Carry Speed")
        SunUI.carrySpeedBox = mkBox(row, MVPVenixCarry.softStealSpeed, 60, 72, function(v)
            MVPVenixCarry:setSoftStealSpeed(v); SunUI.carrySpeedBox.Text = tostring(MVPVenixCarry.softStealSpeed)
        end)
    end
    do
        local row = mkRow(speedPage, 46); mkLabel(row, "Auto Carry Radius")
        SunUI.carryRadiusBox = mkBox(row, MVPVenixCarry.softStealRadius, 60, 72, function(v)
            MVPVenixCarry:setSoftStealRadius(v); SunUI.carryRadiusBox.Text = tostring(MVPVenixCarry.softStealRadius)
        end)
    end
    mkSect(speedPage, "Active Mode")
    do
        local row = mkRow(speedPage, 42)
        mkLabel(row, "Current Mode")
        modeValLbl = Instance.new("TextLabel", row)
        modeValLbl.Size = UDim2.new(0, 110, 1, 0)
        modeValLbl.Position = UDim2.new(1, -118, 0, 0)
        modeValLbl.BackgroundTransparency = 1
        modeValLbl.Text = "Normal"
        modeValLbl.TextColor3 = WHITE
        modeValLbl.Font = Enum.Font.GothamBold
        modeValLbl.TextSize = 12
        modeValLbl.TextXAlignment = Enum.TextXAlignment.Right
        modeValLbl.ZIndex = 8
        local clk = Instance.new("TextButton", row)
        clk.Size = UDim2.new(1,0,1,0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.AutoButtonColor = false
        clk.ZIndex = 8
        clk.MouseButton1Click:Connect(function() toggleCarryMode() end)
    end

    mkSect(speedPage, "Auto Movement")
    autoLeftSetVisual = mkToggle(speedPage, "Auto Left", function(on)
        autoLeftEnabled = on
        if on then startAutoLeft() else stopAutoLeft() end
        if mobSetAutoLeft then mobSetAutoLeft(on) end
    end)
    autoRightSetVisual = mkToggle(speedPage, "Auto Right", function(on)
        autoRightEnabled = on
        if on then startAutoRight() else stopAutoRight() end
        if mobSetAutoRight then mobSetAutoRight(on) end
    end)

    mkSect(speedPage, "Infinite Jump")
    infJumpSetVisual = mkToggle(speedPage, "Infinite Jump", function(on)
        if on then InfiniteJump.start() else InfiniteJump.stop() end
    end)
    do
        local row = mkRow(speedPage, 42)
        mkLabel(row, "Jump Mode")
        local modeBtn = Instance.new("TextButton", row)
        modeBtn.Size = UDim2.new(0, 100, 0, 32)
        modeBtn.Position = UDim2.new(1, -108, 0.5, -16)
        modeBtn.BackgroundColor3 = INP
        modeBtn.BackgroundTransparency = 0.4
        modeBtn.BorderSizePixel = 0
        modeBtn.Text = "HOLD"
        modeBtn.TextColor3 = WHITE
        modeBtn.Font = Enum.Font.GothamBold
        modeBtn.TextSize = 11
        modeBtn.ZIndex = 8
        Instance.new("UICorner", modeBtn).CornerRadius = UDim.new(0, 6)
        infJumpModeBtn = modeBtn
        modeBtn.Activated:Connect(function()
            local nextMode = InfiniteJump.mode == "hold" and "manual" or "hold"
            InfiniteJump.setMode(nextMode)
            modeBtn.Text = string.upper(nextMode)
            if InfiniteJump.enabled then InfiniteJump.stop(); InfiniteJump.start() end
            pcall(saveAllSettings, true)
        end)
    end

    local combatPage = contentPages["Custom"]

    mkSect(combatPage, "Defense")
    setAntiBatVisual = mkToggle(combatPage, "Anti Bat", function(on)
        if on then startAntiBat() else stopAntiBat() end
    end)
    setAntiFlingVisual = mkToggle(combatPage, "Anti Fling", function(on)
        antiFlingEnabled = on
        if on then startAntiFling() else stopAntiFling() end
        saveAllSettings()
    end)
    if setAntiFlingVisual then setAntiFlingVisual(antiFlingEnabled) end
    mkSect(combatPage, "Anti Ragdoll")
    do
        local row = mkRow(combatPage, 46)
        mkLabel(row, "Anti Ragdoll")
        local modes = {"off", "v1", "v2"}
        local label = mkSelector(row, antiRagdollMode:upper(), modes, function(direction, update)
            local index = antiRagdollMode == "v1" and 2 or (antiRagdollMode == "v2" and 3 or 1)
            index = (index - 1 + direction) % #modes + 1
            setAntiRagdollMode(modes[index])
            update(antiRagdollMode:upper())
        end)
        _G.updateAntiRagdollUI = function(mode) label.Text = mode:upper() end
        setAntiRagVisual = function(on) if not on then setAntiRagdollMode("off") end end
    end

    setAntiDieVisual = mkToggle(combatPage, "Anti Die", function(on)
        antiDieEnabled = on
        if on then AntiDieModule.start() else AntiDieModule.stop() end
        saveAllSettings()
    end)
    if setAntiDieVisual then setAntiDieVisual(antiDieEnabled) end

    setUnwalkVisual = mkToggle(combatPage, "Unwalk", function(on)
        unwalkEnabled = on
        if on then startUnwalk() else stopUnwalk() end
    end)

    mkSect(combatPage, "Attack")
    autoBatSetVisual = mkToggle(combatPage, "Bat Bypass", function(on)
        if on then enableAutoBat() else disableAutoBat() end
        if mobSetAutoBat then mobSetAutoBat(on) end
        pcall(saveAllSettings, true)
    end)
    do local row = mkRow(combatPage, 42); mkLabel(row, "Bypass Speed"); batSpeedBox = mkBox(row, BYPASS_AIMBOT_SPEED, 50, 56, function(v) if v == v and v > 0 and v < math.huge then BAT_AIMBOT_SPEED = v; BYPASS_AIMBOT_SPEED = v; State.bypassBatSpeed = v; saveAllSettings() end end) end

    mkSect(combatPage, "Targeting")
    bodyLockSetVisual = mkToggle(combatPage, "Lock Enemy", function(on)
        bodyLockEnabled = on
        if on then
            if _blSuppressCount == 0 then startBodyLock() end
        else
            stopBodyLock()
        end
    end)
    do
        local row = mkRow(combatPage, 42)
        mkLabel(row, "Lock Enemy Range")
        bodyLockRangeBox = mkBox(row, bodyLockRange, 50, 56, function(v)
            if v and v > 0 then
                bodyLockRange = _clamp(_floor(v), 5, 200)
                if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
            end
        end)
    end

    mkSect(combatPage, "Counters")
    setBatCounterVisual = mkToggle(combatPage, "Bat Counter", function(on)
        batCounterEnabled = on
        if on then startBatCounter() else stopBatCounter() end
    end)
    setBatCounterV2Visual = mkToggle(combatPage, "Bat Counter V2", function(on)
        batCounterV2Enabled = on
        if on then startBatCounterV2() else stopBatCounterV2() end
    end)
    setMedusaVisual = mkToggle(combatPage, "Medusa Counter", function(on)
        medusaCounterEnabled = on
        if on then
            if LP.Character then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
        else
            stopMedusaCounter()
        end
        if setMedusaVisual then setMedusaVisual(on) end
    end)

    mkSect(combatPage, "Drop")
    dropBrainrotSetVisual = mkToggle(combatPage, "Drop Brainrot", function(on)
        if on then
            executeDropWithToggle(function(v)
                dropBrainrotSetVisual(v)
                if mobSetDropBR then mobSetDropBR(v) end
            end)
        end
    end)
    setDropVisual = dropBrainrotSetVisual
    do
        local row = mkRow(combatPage, 42)
        mkLabel(row, "Drop Mode")
        dropModeBtnRef = mkSelector(row, dropMode == 1 and "Fling" or "Jump Drop", {"Fling", "Jump Drop"}, function(dir, update)
            if dropActive then stopDropBrainrot() end
            dropMode = dropMode == 1 and 2 or 1
            update(dropMode == 1 and "Fling" or "Jump Drop")
        end)
    end

    local visualPage = contentPages["Visual"]

    mkSect(visualPage, "Tema y fondos")
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Modo visual")
        SunUI.modeSelectorLabel = mkSelector(row, SunUI.themeMode, {"Normal", "Navidad"}, function(_, update)
            SunUI.setMode(SunUI.themeMode == "Normal" and "Navidad" or "Normal", true)
            update(SunUI.themeMode)
        end)
    end
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Fondo")
        backgroundSelectorLabel = mkSelector(row, SunUI.backgroundLabel(), {}, function(direction, update)
            local count = #backgroundImages + 1
            local current = backgroundMode == "None" and 0 or backgroundIndex
            local nextIndex = (current + direction) % count
            applyBackgroundMode(nextIndex == 0 and "None" or ("Background " .. nextIndex))
            update(SunUI.backgroundLabel())
        end)
    end
    do
        local row = mkRow(visualPage, 96)
        row.BackgroundTransparency = 1
        row:FindFirstChild("ActiveMark"):Destroy()
        row:FindFirstChildOfClass("UIStroke"):Destroy()
        local grad = row:FindFirstChildOfClass("UIGradient"); if grad then grad:Destroy() end
        local gallery = SunUI.new("ScrollingFrame", row, {Name = "BackgroundGallery", Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X,
            ScrollingDirection = Enum.ScrollingDirection.X, ScrollBarThickness = 2, ScrollBarImageColor3 = getThemeColor(), ZIndex = 14})
        SunUI.new("UIListLayout", gallery, {FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder})
        for index = 1, 5 do
            local card = SunUI.new("ImageButton", gallery, {Name = "BackgroundChoice" .. index,
                Size = UDim2.fromOffset(66, 88), Image = "", ScaleType = Enum.ScaleType.Fit,
                BackgroundColor3 = SunUI.palette.base, BorderSizePixel = 0, AutoButtonColor = false, ClipsDescendants = true,
                ZIndex = 14, LayoutOrder = index})
            SunUI.round(card, 6); SunUI.stroke(card, getThemeColor(), 0.7, 1)
            local caption = SunUI.text(card, "", UDim2.new(0, 0, 1, -16), UDim2.new(1, 0, 0, 16), 7, WHITE, 16)
            caption.Name, caption.TextXAlignment = "BackgroundName", Enum.TextXAlignment.Center
            caption.BackgroundColor3, caption.BackgroundTransparency = SunUI.palette.base, 0.1
            local badge = SunUI.new("Frame", card, {Name = "Selected", Position = UDim2.new(0, 4, 1, -2),
                Size = UDim2.new(1, -8, 0, 1), BackgroundColor3 = getThemeColor(), Visible = false, ZIndex = 17})
            card.Activated:Connect(function()
                if index <= #backgroundImages then applyBackgroundMode("Background " .. index); pcall(saveAllSettings, true) end
            end)
            SunUI.cards[index] = card
        end
        SunUI.galleryRefresh = function()
            for index, card in ipairs(SunUI.cards) do
                local key = backgroundImages[index]
                card.Visible = key ~= nil
                if key then
                    card.Image = SunUI.asset(index)
                    card:FindFirstChild("BackgroundName").Text = SunUI.backgroundNames[key] or ("FONDO " .. index)
                    card.BackgroundColor3 = SunUI.palette.base
                    local selected = backgroundMode ~= "None" and index == backgroundIndex
                    local edge = card:FindFirstChildOfClass("UIStroke")
                    edge.Color, edge.Transparency = getThemeColor(), selected and 0 or 0.7
                    card:FindFirstChild("Selected").Visible = selected
                end
            end
        end
        SunUI.galleryRefresh()
    end

    SunUI.snowSetter = mkToggle(visualPage, "Nieve animada", function(on)
        SunUI.snowEnabled = on
        for _, scene in ipairs(SunUI.scenes or {}) do SunUI.tintScene(scene, getThemeColor()) end
        SunUI.tintScene(SunUI.hudScene, getThemeColor())
    end)
    SunUI.snowSetter(SunUI.snowEnabled)
    SunUI.introSetter = mkToggle(visualPage, "Intro", function(on) SunUI.introEnabled = on end)
    SunUI.introSetter(SunUI.introEnabled)
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Color")
        local choices = {"Crimson", "Holly", "Snow", "Gold"}
        colorSelectorLabel = mkSelector(row, currentColorTheme, choices, function(direction, update)
            local index = (table.find(choices, currentColorTheme) or 1) - 1
            applyColorTheme(choices[(index + direction) % #choices + 1]); update(currentColorTheme)
        end)
    end

    setLockUIVisual = mkToggle(visualPage, "Lock GUI", function(on) toggleLockUI(on) end)
    SunUI.editButtonsSetter = mkToggle(visualPage, "Editar botones", function(on) SunUI.editButtons = on end)
    SunUI.editButtonsSetter(SunUI.editButtons == true)
    setHideButtonsVisual = mkToggle(visualPage, "Hide Button", function(on) toggleHideButtons(on) end)
    if setHideButtonsVisual then setHideButtonsVisual(hideButtonsEnabled) end

    SunUI.lockButtonsSetter = mkToggle(visualPage, "Lock Mobile Buttons", function(on) mobileButtonsLocked = on end)
    SunUI.effectsSetter = mkToggle(visualPage, "Animaciones", function(on) SunUI.effects = on; for _, scene in ipairs(SunUI.scenes) do SunUI.tintScene(scene, getThemeColor()) end; SunUI.tintScene(SunUI.hudScene, getThemeColor()) end)
    mkSect(visualPage, "Display")
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "UI Scale")
        uiScaleBox = mkBox(row, uiScaleValue, 50, 56, function(v)
            local n = _clamp(_floor(v+0.5), 50, 150)
            uiScaleValue = n
            if SunUI.fit then SunUI.fit() end
            if pbScale then pbScale.Scale = n/100 end
        end)
    end
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Button Scale")
        local box = mkBox(row, _floor(floatingButtonScale * 100), 50, 56, function(v)
            local val = _clamp(v, 50, 200)
            floatingButtonScale = val / 100
            applyFloatingButtonScale()
            saveAllSettings()
        end)
    end

    mkSect(visualPage, "Character")
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Anim Pack")
        local currentIndex = 1
        for i, entry in ipairs(ANIM_PACK_ORDER) do
            if entry[2] == currentAnimPack then currentIndex = i; break end
        end
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 160, 1, 0)
        container.Position = UDim2.new(1, -168, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8
        local leftBtn = Instance.new("TextButton", container)
        leftBtn.Size = UDim2.new(0, 28, 0, 26)
        leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
        leftBtn.BackgroundColor3 = INP
        leftBtn.BackgroundTransparency = 0.10
        leftBtn.BorderSizePixel = 0
        leftBtn.Text = "<"
        leftBtn.TextColor3 = WHITE
        leftBtn.Font = Enum.Font.GothamBold
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
        animSelectorLabel = Instance.new("TextLabel", container)
        animSelectorLabel.Size = UDim2.new(0, 80, 0, 26)
        animSelectorLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
        animSelectorLabel.BackgroundTransparency = 1
        animSelectorLabel.Text = ANIM_PACK_ORDER[currentIndex][2]
        animSelectorLabel.TextColor3 = WHITE
        animSelectorLabel.Font = Enum.Font.GothamBold
        animSelectorLabel.TextSize = 12
        animSelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
        animSelectorLabel.ZIndex = 9
        local rightBtn = Instance.new("TextButton", container)
        rightBtn.Size = UDim2.new(0, 28, 0, 26)
        rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
        rightBtn.BackgroundColor3 = INP
        rightBtn.BackgroundTransparency = 0.10
        rightBtn.BorderSizePixel = 0
        rightBtn.Text = ">"
        rightBtn.TextColor3 = WHITE
        rightBtn.Font = Enum.Font.GothamBold
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
        local function updateAnimSelector(direction)
            local idx = 1
            for i, entry in ipairs(ANIM_PACK_ORDER) do
                if entry[2] == currentAnimPack then idx = i; break end
            end
            local newIdx = idx + direction
            if newIdx < 1 then newIdx = #ANIM_PACK_ORDER end
            if newIdx > #ANIM_PACK_ORDER then newIdx = 1 end
            local packName = ANIM_PACK_ORDER[newIdx][2]
            if packName == "Off" then stopAnimPack() else startAnimPack(packName) end
        end
        leftBtn.MouseButton1Click:Connect(function() updateAnimSelector(-1) end)
        rightBtn.MouseButton1Click:Connect(function() updateAnimSelector(1) end)
    end
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Outfit")
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 160, 1, 0)
        container.Position = UDim2.new(1, -168, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8
        local leftBtn = Instance.new("TextButton", container)
        leftBtn.Size = UDim2.new(0, 28, 0, 26)
        leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
        leftBtn.BackgroundColor3 = INP
        leftBtn.BackgroundTransparency = 0.10
        leftBtn.BorderSizePixel = 0
        leftBtn.Text = "<"
        leftBtn.TextColor3 = WHITE
        leftBtn.Font = Enum.Font.GothamBold
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
        outfitSelectorLabel = Instance.new("TextLabel", container)
        outfitSelectorLabel.Size = UDim2.new(0, 80, 0, 26)
        outfitSelectorLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
        outfitSelectorLabel.BackgroundTransparency = 1
        outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
        outfitSelectorLabel.TextColor3 = WHITE
        outfitSelectorLabel.Font = Enum.Font.GothamBold
        outfitSelectorLabel.TextSize = 12
        outfitSelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
        outfitSelectorLabel.ZIndex = 9
        local rightBtn = Instance.new("TextButton", container)
        rightBtn.Size = UDim2.new(0, 28, 0, 26)
        rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
        rightBtn.BackgroundColor3 = INP
        rightBtn.BackgroundTransparency = 0.10
        rightBtn.BorderSizePixel = 0
        rightBtn.Text = ">"
        rightBtn.TextColor3 = WHITE
        rightBtn.Font = Enum.Font.GothamBold
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
        local function updateOutfit(direction)
            pcall(VX7A.stop)
            local newIdx = currentOutfitIndex + direction
            if newIdx < 1 then newIdx = #OUTFITS end
            if newIdx > #OUTFITS then newIdx = 1 end
            currentOutfitIndex = newIdx
            pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            if outfitSelectorLabel then outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label end
            saveAllSettings()
        end
        leftBtn.MouseButton1Click:Connect(function() updateOutfit(-1) end)
        rightBtn.MouseButton1Click:Connect(function() updateOutfit(1) end)
    end

    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Best Avatars")
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 160, 1, 0)
        container.Position = UDim2.new(1, -168, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8
        local leftBtn = Instance.new("TextButton", container)
        leftBtn.Size = UDim2.new(0, 28, 0, 26)
        leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
        leftBtn.BackgroundColor3 = INP
        leftBtn.BackgroundTransparency = 0.10
        leftBtn.BorderSizePixel = 0
        leftBtn.Text = "<"
        leftBtn.TextColor3 = WHITE
        leftBtn.Font = Enum.Font.GothamBold
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
        VX7A.label = Instance.new("TextLabel", container)
        VX7A.label.Size = UDim2.new(0, 80, 0, 26)
        VX7A.label.Position = UDim2.new(0.5, -40, 0.5, -13)
        VX7A.label.BackgroundTransparency = 1
        VX7A.label.Text = VX7A.labels[VX7A.index + 1] or "OFF"
        VX7A.label.TextColor3 = WHITE
        VX7A.label.Font = Enum.Font.GothamBold
        VX7A.label.TextSize = 12
        VX7A.label.TextXAlignment = Enum.TextXAlignment.Center
        VX7A.label.ZIndex = 9
        local rightBtn = Instance.new("TextButton", container)
        rightBtn.Size = UDim2.new(0, 28, 0, 26)
        rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
        rightBtn.BackgroundColor3 = INP
        rightBtn.BackgroundTransparency = 0.10
        rightBtn.BorderSizePixel = 0
        rightBtn.Text = ">"
        rightBtn.TextColor3 = WHITE
        rightBtn.Font = Enum.Font.GothamBold
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
        local function stepVX7Avatar(direction)
            local pos = VX7A.index + 1 + direction
            if pos < 1 then pos = #VX7A.labels end
            if pos > #VX7A.labels then pos = 1 end
            VX7A.apply(pos - 1)
            task.defer(function() pcall(saveAllSettings) end)
        end
        leftBtn.MouseButton1Click:Connect(function() stepVX7Avatar(-1) end)
        rightBtn.MouseButton1Click:Connect(function() stepVX7Avatar(1) end)
    end

    mkSect(visualPage, "Effects")
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "SUNBURN Title")
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 160, 1, 0)
        container.Position = UDim2.new(1, -168, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8
        local leftBtn = Instance.new("TextButton", container)
        leftBtn.Size = UDim2.new(0, 28, 0, 26)
        leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
        leftBtn.BackgroundColor3 = INP
        leftBtn.BackgroundTransparency = 0.10
        leftBtn.BorderSizePixel = 0
        leftBtn.Text = "<"
        leftBtn.TextColor3 = WHITE
        leftBtn.Font = Enum.Font.GothamBold
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
        rivalTitleSelectorLabel = Instance.new("TextLabel", container)
        rivalTitleSelectorLabel.Size = UDim2.new(0, 80, 0, 26)
        rivalTitleSelectorLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
        rivalTitleSelectorLabel.BackgroundTransparency = 1
        rivalTitleSelectorLabel.Text = currentRivalTitleTheme
        rivalTitleSelectorLabel.TextColor3 = WHITE
        rivalTitleSelectorLabel.Font = Enum.Font.GothamBold
        rivalTitleSelectorLabel.TextSize = 12
        rivalTitleSelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
        rivalTitleSelectorLabel.ZIndex = 9
        local rightBtn = Instance.new("TextButton", container)
        rightBtn.Size = UDim2.new(0, 28, 0, 26)
        rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
        rightBtn.BackgroundColor3 = INP
        rightBtn.BackgroundTransparency = 0.10
        rightBtn.BorderSizePixel = 0
        rightBtn.Text = ">"
        rightBtn.TextColor3 = WHITE
        rightBtn.Font = Enum.Font.GothamBold
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)

        local RIVAL_THEME_LIST = { "Crimson", "Holly", "Snow", "Gold" }
        local function cycleRivalTitle(dir)
            local idx = 1
            for i, name in ipairs(RIVAL_THEME_LIST) do
                if name == currentRivalTitleTheme then idx = i; break end
            end
            local newIdx = idx + dir
            if newIdx < 1 then newIdx = #RIVAL_THEME_LIST end
            if newIdx > #RIVAL_THEME_LIST then newIdx = 1 end
            applyRivalTitleTheme(RIVAL_THEME_LIST[newIdx])
        end
        leftBtn.MouseButton1Click:Connect(function() cycleRivalTitle(-1) end)
        rightBtn.MouseButton1Click:Connect(function() cycleRivalTitle(1) end)
    end
    setVividVisual = mkToggle(visualPage, "Vivid Graphics", function(on)
        toggleVividGraphics(on)
        if setVividVisual then setVividVisual(on) end
    end)
    if setVividVisual then setVividVisual(vividGraphicsEnabled) end
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Stretch Rez")
        local stretchPill, stretchDot = mkPill(row, 48)
        local stretchOn = false
        local function setStretch(s)
            stretchOn = s
            animPill(stretchPill, stretchDot, s)
            if s then enableStretch() else disableStretch() end
            stretchEnabled = s
        end
        local stretchClk = Instance.new("TextButton", stretchPill)
        stretchClk.Size = UDim2.new(1,0,1,0)
        stretchClk.BackgroundTransparency = 1
        stretchClk.Text = ""
        stretchClk.AutoButtonColor = false
        stretchClk.ZIndex = 10
        stretchClk.MouseButton1Click:Connect(function() setStretch(not stretchOn) end)
        _G.stretchToggleSetter = setStretch
    end
    setAntiLagVisual = mkToggle(visualPage, "Anti Lag", function(on)
        if on then enableAntiLag() else disableAntiLag() end
        antiLagEnabled = on == true
        pcall(saveAllSettings, true)
    end)
    do
        local row = mkRow(visualPage, 42)
        mkLabel(row, "Sky Theme")
        local container = Instance.new("Frame", row)
        container.Size = UDim2.new(0, 160, 1, 0)
        container.Position = UDim2.new(1, -168, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8
        local leftBtn = Instance.new("TextButton", container)
        leftBtn.Size = UDim2.new(0, 28, 0, 26)
        leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
        leftBtn.BackgroundColor3 = INP
        leftBtn.BackgroundTransparency = 0.10
        leftBtn.BorderSizePixel = 0
        leftBtn.Text = "<"
        leftBtn.TextColor3 = WHITE
        leftBtn.Font = Enum.Font.GothamBold
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
        skySelectorLabel = Instance.new("TextLabel", container)
        skySelectorLabel.Size = UDim2.new(0, 96, 0, 26)
        skySelectorLabel.Position = UDim2.new(0.5, -48, 0.5, -13)
        skySelectorLabel.BackgroundTransparency = 1
        skySelectorLabel.Text = skyTheme
        skySelectorLabel.TextColor3 = WHITE
        skySelectorLabel.Font = Enum.Font.GothamBold
        skySelectorLabel.TextSize = 11
        skySelectorLabel.TextXAlignment = Enum.TextXAlignment.Center
        skySelectorLabel.ZIndex = 9
        local rightBtn = Instance.new("TextButton", container)
        rightBtn.Size = UDim2.new(0, 28, 0, 26)
        rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
        rightBtn.BackgroundColor3 = INP
        rightBtn.BackgroundTransparency = 0.10
        rightBtn.BorderSizePixel = 0
        rightBtn.Text = ">"
        rightBtn.TextColor3 = WHITE
        rightBtn.Font = Enum.Font.GothamBold
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
        local function updateSkySelector(direction)
            local idx = 1
            for i, name in ipairs(SKY_PRESETS_LIST) do
                if name == skyTheme then idx = i; break end
            end
            local newIdx = idx + direction
            if newIdx < 1 then newIdx = #SKY_PRESETS_LIST end
            if newIdx > #SKY_PRESETS_LIST then newIdx = 1 end
            local name = SKY_PRESETS_LIST[newIdx]
            skyTheme = name
            pcall(applyCustomSky, name)
            if skySelectorLabel then skySelectorLabel.Text = name end
            pcall(saveAllSettings, true)
        end
        leftBtn.MouseButton1Click:Connect(function() updateSkySelector(-1) end)
        rightBtn.MouseButton1Click:Connect(function() updateSkySelector(1) end)
    end

    mkSect(visualPage, "Overlays")
    setESPVIsual = mkToggle(visualPage, "Player ESP", function(on) toggleESP(on) end)
    setESPLineVisual = mkToggle(visualPage, "ESP Line", function(on)
        if on then startESPLine() else stopESPLine() end
    end)

    local configPage = contentPages["Settings"]

    mkSect(configPage, "Automation")

    local mkToggleOrange = mkToggle

    setInstaGrab = mkToggleOrange(configPage, "Auto Steal", function(on)
        CONFIG.AUTO_STEAL_ENABLED = on == true
        if on then pcall(startAutoSteal) else stopAutoSteal() end
        updateProgressBarVisibility()
        pcall(saveAllSettings, true)
    end)
    do
        local row = mkRow(configPage, 46)
        mkLabel(row, "Auto Steal Mode")
        autoStealModeBtn = mkSelector(row, autoStealMode, SunburnSource.AUTO_STEAL_VARIANT_NAMES, function(direction, update)
            local index = (autoStealVariant - 1 + direction) % #SunburnSource.AUTO_STEAL_VARIANT_NAMES + 1
            local enabled = CONFIG.AUTO_STEAL_ENABLED
            if enabled then stopAutoSteal() end
            setAutoStealMode(SunburnSource.AUTO_STEAL_VARIANT_NAMES[index])
            update(autoStealMode)
            if enabled then startAutoSteal() end
        end)
    end

    do
        local row = mkRow(configPage, 42)
        mkLabel(row, "Steal Radius")
        radInput = mkBox(row, CONFIG.STEAL_RANGE, 50, 56, function(v)
            if v and v >= 5 and v <= 300 then
                CONFIG.STEAL_RANGE = _floor(v+0.5)
                Steal.StealRadius = autoStealVariant == 6 and 10 or CONFIG.STEAL_RANGE
                radInput.Text = tostring(CONFIG.STEAL_RANGE)
                saveAllSettings()
            end
        end)
    end

    mkSect(configPage, "Tools")
    do
        local row = mkRow(configPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local pingBtn = Instance.new("TextButton", row)
        pingBtn.Size = UDim2.new(1, -12, 0.8, 0)
        pingBtn.Position = UDim2.new(0, 6, 0.1, 0)
        pingBtn.BackgroundColor3 = SunUI.palette.panel
        pingBtn.BorderSizePixel = 0
        pingBtn.Text = "OPEN PING LAGGER"
        pingBtn.TextColor3 = SunUI.palette.ink
        pingBtn.Font = Enum.Font.GothamBold
        pingBtn.TextSize = 13
        pingBtn.AutoButtonColor = false
        pingBtn.ZIndex = 8
        Instance.new("UICorner", pingBtn).CornerRadius = UDim.new(0, 6)
        local pingStroke = Instance.new("UIStroke", pingBtn)
        pingStroke.Color = getThemeColor()
        pingStroke.Thickness = 1.5
        pingStroke.Transparency = 0.4
        pingBtn.MouseEnter:Connect(function()
            TS:Create(pingBtn, TweenInfo.new(0.15), {BackgroundColor3 = getThemeColor()}):Play()
            TS:Create(pingBtn, TweenInfo.new(0.15), {TextColor3 = SunUI.palette.panel}):Play()
        end)
        pingBtn.MouseLeave:Connect(function()
            TS:Create(pingBtn, TweenInfo.new(0.15), {BackgroundColor3 = SunUI.palette.panel}):Play()
            TS:Create(pingBtn, TweenInfo.new(0.15), {TextColor3 = SunUI.palette.ink}):Play()
        end)
        pingBtn.MouseButton1Click:Connect(function()
            local okPing, errPing = pcall(openMVPPingLagger)
            if not okPing then warn("[SUNBURN Ping Lagger] " .. tostring(errPing)) end
        end)
    end

    local musicPage = contentPages["Music"]
    mkSect(musicPage, "Music")
    do
        local row = mkRow(musicPage, 44)
        row.Name = "SunburnSongsOption"
        local songsButton = Instance.new("TextButton", row)
        songsButton.Name = "OpenSunburnSongs"
        songsButton.Size = UDim2.new(1, -12, 0.8, 0)
        songsButton.Position = UDim2.new(0, 6, 0.1, 0)
        songsButton.BackgroundColor3 = SunUI.palette.panel
        songsButton.BorderSizePixel = 0
        songsButton.Text = "Sunburn Songs"
        songsButton.TextColor3 = SunUI.palette.ink
        songsButton.Font = Enum.Font.GothamBold
        songsButton.TextSize = 13
        songsButton.AutoButtonColor = false
        songsButton.ZIndex = 8
        Instance.new("UICorner", songsButton).CornerRadius = UDim.new(0, 6)
        local songsStroke = Instance.new("UIStroke", songsButton)
        songsStroke.Color = getThemeColor()
        songsStroke.Thickness = 1.5
        songsStroke.Transparency = 0.4
        songsButton.Activated:Connect(function()
            task.spawn(SunUI.openSongs)
        end)
    end
    do
        local row = mkRow(musicPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local musicBtn = Instance.new("TextButton", row)
        musicBtn.Size = UDim2.new(1, -12, 0.8, 0)
        musicBtn.Position = UDim2.new(0, 6, 0.1, 0)
        musicBtn.BackgroundColor3 = SunUI.palette.panel
        musicBtn.BorderSizePixel = 0
        musicBtn.Text = "REDRUM 0:00"
        musicBtn.TextColor3 = SunUI.palette.ink
        musicBtn.Font = Enum.Font.GothamBold
        musicBtn.TextSize = 13
        musicBtn.AutoButtonColor = false
        musicBtn.ZIndex = 8
        Instance.new("UICorner", musicBtn).CornerRadius = UDim.new(0, 6)

        local musicStroke = Instance.new("UIStroke", musicBtn)
        musicStroke.Color = getThemeColor()
        musicStroke.Thickness = 1.5
        musicStroke.Transparency = 0.4

        local function refreshMusicButton()
            local playing = mvpFullRedrumSound and mvpFullRedrumSound.Parent and mvpFullRedrumSound.Playing
            musicBtn.Text = playing and mvpFullRedrumSound.Name == "MVPRedrumFull" and "STOP REDRUM" or "REDRUM 0:00"
        end

        SunUI.decorateMusic(musicBtn, "redrum")
        table.insert(mvpMusicRefreshers, refreshMusicButton)

        musicBtn.MouseEnter:Connect(function()
            TS:Create(musicBtn, TweenInfo.new(0.15), {BackgroundColor3 = getThemeColor()}):Play()
            TS:Create(musicBtn, TweenInfo.new(0.15), {TextColor3 = SunUI.palette.panel}):Play()
        end)
        musicBtn.MouseLeave:Connect(function()
            TS:Create(musicBtn, TweenInfo.new(0.15), {BackgroundColor3 = SunUI.palette.panel}):Play()
            TS:Create(musicBtn, TweenInfo.new(0.15), {TextColor3 = SunUI.palette.ink}):Play()
        end)

        musicBtn.MouseButton1Click:Connect(function()
            local same = mvpFullRedrumSound and mvpFullRedrumSound.Name == "MVPRedrumFull"
            stopMVPFullRedrum()
            for _, refresh in ipairs(mvpMusicRefreshers) do refresh() end
            if same then return end

            local sound = makeMVPRedrumSound(0, "MVPRedrumFull")
            if sound then
                pcall(function()
                    sound.TimePosition = 0
                end)
                mvpFullRedrumSound = sound
                refreshMusicButton()
                sound.Ended:Connect(function()
                    if mvpFullRedrumSound == sound then
                        pcall(function() sound:Destroy() end)
                        mvpFullRedrumSound = nil
                        refreshMusicButton()
                    end
                end)
            end
        end)
    end

    do
        local songs = {
            {name="Gané",file="MVP_Gane.mp3",url="https://file.garden/algLafWA1jk8WMfK/Gane%CC%81_spotdown.org%202.mp3"},
            {name="CARNIVAL",file="MVP_Carnival.mp3",url="https://file.garden/algLafWA1jk8WMfK/CARNIVAL_spotdown.org.mp3"},
            {name="Type Shit",file="MVP_TypeShit.mp3",url="https://file.garden/algLafWA1jk8WMfK/Type%20Shit_spotdown.org.mp3"},
            {name="El Black",file="MVP_ElBlack.mp3",url="https://file.garden/algLafWA1jk8WMfK/El%20Black_spotdown.org.mp3"},
            {name="X.O.X.O",file="MVP_XOXO.mp3",url="https://files.catbox.moe/jghp0f.mp3",coverUrl="https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02b18c2edd559993b96a961ffc"},
            {name="Selfish",file="MVP_Selfish.mp3",url="https://file.garden/algLafWA1jk8WMfK/Selfish_spotdown.org.mp3"},
            {name="Me Paseo",file="MVP_MePaseo.mp3",url="https://file.garden/algLafWA1jk8WMfK/Me%20Paseo_spotdown.org.mp3"},
            {name="Gassed Up",file="MVP_GassedUp.mp3",url="https://file.garden/algLafWA1jk8WMfK/Gassed%20Up_spotdown.org.mp3"},
        }
        local function refreshAll()
            for _,refresh in ipairs(mvpMusicRefreshers) do refresh() end
        end
        for _,entry in ipairs(songs) do
            local song=entry
            local row=mkRow(musicPage,44)
            local button=SunUI.new("TextButton",row,{Size=UDim2.new(1,-12,1,-8),Position=UDim2.fromOffset(6,4),
                Text=song.name.." 0:00",TextSize=13,Font=Enum.Font.GothamBold,TextColor3=WHITE,
                BackgroundColor3=INP,BorderSizePixel=0,AutoButtonColor=false,ZIndex=8})
            if song.coverUrl then
                button.Position=UDim2.fromOffset(44,4)
                button.Size=UDim2.new(1,-50,1,-8)
                local cover=SunUI.new("ImageLabel",row,{Name="SongCover",Position=UDim2.fromOffset(6,6),
                    Size=UDim2.fromOffset(32,32),BackgroundTransparency=1,Image="",ScaleType=Enum.ScaleType.Fit,ZIndex=8})
                SunUI.round(cover,5)
                task.spawn(function()
                    pcall(function()
                        local loader=getcustomasset or getsynasset
                        if type(loader)~="function" or type(writefile)~="function"then return end
                        local file="MVP_XOXO_Cover.jpg"
                        if not (type(isfile)=="function" and isfile(file))then
                            if type(data)~="string" or #data<512 then return end
                            writefile(file,data)
                        end
                        local asset=loader(file)
                        if cover.Parent then cover.Image=asset end
                    end)
                end)
            end
            SunUI.round(button,6)
            SunUI.stroke(button,getThemeColor(),.4,1)
            local loading=false
            local function refresh()
                local current=mvpFullRedrumSound
                local playing=current and current.Parent and current.Playing and current.Name==song.file
                button.Text=loading and ("CARGANDO "..song.name) or (playing and "STOP " or "")..song.name..(playing and "" or " 0:00")
            end
            SunUI.decorateMusic(button, song.name)
            table.insert(mvpMusicRefreshers,refresh)
            button.Activated:Connect(function()
                if loading then return end
                local current=mvpFullRedrumSound
                local same=current and current.Name==song.file
                stopMVPFullRedrum()
                refreshAll()
                if same then return end
                local token=mvpMusicRequest
                loading=true;refresh()
                task.spawn(function()
                    local ok,err=pcall(function()
                        local loader=getcustomasset or getsynasset
                        assert(type(loader)=="function" and type(writefile)=="function","custom assets unavailable")
                        local exists=type(isfile)=="function" and isfile(song.file)
                        if not exists then
                            assert(type(data)=="string" and #data>256,"audio download failed")
                            writefile(song.file,data)
                        end
                        local asset=loader(song.file)
                        if token~=mvpMusicRequest then return end
                        local sound=Instance.new("Sound")
                        sound.Name=song.file;sound.SoundId=asset;sound.Volume=.85;sound.Looped=false
                        sound.Parent=SoundService;sound.TimePosition=0
                        mvpFullRedrumSound=sound
                        sound.Ended:Connect(function()
                            if mvpFullRedrumSound==sound then mvpFullRedrumSound=nil;refreshAll() end
                            sound:Destroy()
                        end)
                        sound:Play()
                    end)
                    loading=false;refreshAll()
                    if not ok then warn("[SUNBURN Music] "..tostring(err))end
                end)
            end)
        end
    end

    mkSect(configPage, "Management")
    do
        local row = mkRow(configPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local saveBtn = Instance.new("TextButton", row)
        saveBtn.Size = UDim2.new(1, -12, 0.8, 0)
        saveBtn.Position = UDim2.new(0, 6, 0.1, 0)
        saveBtn.BackgroundColor3 = SunUI.palette.panel
        saveBtn.BorderSizePixel = 0
        saveBtn.Text = "SAVE CONFIG"
        saveBtn.TextColor3 = SunUI.palette.ink
        saveBtn.Font = Enum.Font.GothamBold
        saveBtn.TextSize = 13
        saveBtn.AutoButtonColor = false
        saveBtn.ZIndex = 8
        Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0, 6)
        local saveStroke = Instance.new("UIStroke", saveBtn)
        saveStroke.Color = getThemeColor()
        saveStroke.Thickness = 1.5
        saveStroke.Transparency = 0.4
        saveBtn.MouseEnter:Connect(function()
            TS:Create(saveBtn, TweenInfo.new(0.15), {BackgroundColor3 = getThemeColor()}):Play()
            TS:Create(saveBtn, TweenInfo.new(0.15), {TextColor3 = SunUI.palette.panel}):Play()
        end)
        saveBtn.MouseLeave:Connect(function()
            TS:Create(saveBtn, TweenInfo.new(0.15), {BackgroundColor3 = SunUI.palette.panel}):Play()
            TS:Create(saveBtn, TweenInfo.new(0.15), {TextColor3 = SunUI.palette.ink}):Play()
        end)
        saveBtn.MouseButton1Click:Connect(function()
            local ok = saveAllSettings(true)
            saveBtn.Text = ok and "SAVED" or "ERROR"
            task.delay(1.2, function()
                if saveBtn and saveBtn.Parent then saveBtn.Text = "SAVE CONFIG" end
            end)
        end)
    end
    do
        local row = mkRow(configPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local resetPosBtn = Instance.new("TextButton", row)
        resetPosBtn.Size = UDim2.new(1, -12, 0.8, 0)
        resetPosBtn.Position = UDim2.new(0, 6, 0.1, 0)
        resetPosBtn.BackgroundColor3 = SunUI.palette.panel
        resetPosBtn.BorderSizePixel = 0
        resetPosBtn.Text = "RESET POSITIONS"
        resetPosBtn.TextColor3 = SunUI.palette.ink
        resetPosBtn.Font = Enum.Font.GothamBold
        resetPosBtn.TextSize = 13
        resetPosBtn.AutoButtonColor = false
        resetPosBtn.ZIndex = 8
        Instance.new("UICorner", resetPosBtn).CornerRadius = UDim.new(0, 6)
        local resetStroke = Instance.new("UIStroke", resetPosBtn)
        resetStroke.Color = getThemeColor()
        resetStroke.Thickness = 1.5
        resetStroke.Transparency = 0.4
        resetPosBtn.MouseEnter:Connect(function()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = getThemeColor()}):Play()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {TextColor3 = SunUI.palette.panel}):Play()
        end)
        resetPosBtn.MouseLeave:Connect(function()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = SunUI.palette.panel}):Play()
            TS:Create(resetPosBtn, TweenInfo.new(0.15), {TextColor3 = SunUI.palette.ink}):Play()
        end)
        local resetDebounce = false
        resetPosBtn.MouseButton1Click:Connect(function()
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
        local row = mkRow(configPage, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local delBtn = Instance.new("TextButton", row)
        delBtn.Size = UDim2.new(1, -12, 0.8, 0)
        delBtn.Position = UDim2.new(0, 6, 0.1, 0)
        delBtn.BackgroundColor3 = SunUI.palette.panel
        delBtn.BorderSizePixel = 0
        delBtn.Text = "RESET ALL SETTINGS"
        delBtn.TextColor3 = SunUI.palette.ink
        delBtn.Font = Enum.Font.GothamBold
        delBtn.TextSize = 13
        delBtn.AutoButtonColor = false
        delBtn.ZIndex = 8
        Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 6)
        local delStroke = Instance.new("UIStroke", delBtn)
        delStroke.Color = SunUI.palette.coral
        delStroke.Thickness = 1.5
        delStroke.Transparency = 0.4
        delBtn.MouseEnter:Connect(function()
            TS:Create(delBtn, TweenInfo.new(0.15), {BackgroundColor3 = SunUI.palette.coral}):Play()
            TS:Create(delBtn, TweenInfo.new(0.15), {TextColor3 = SunUI.palette.panel}):Play()
        end)
        delBtn.MouseLeave:Connect(function()
            TS:Create(delBtn, TweenInfo.new(0.15), {BackgroundColor3 = SunUI.palette.panel}):Play()
            TS:Create(delBtn, TweenInfo.new(0.15), {TextColor3 = SunUI.palette.ink}):Play()
        end)
        local deleteState = 0
        local originalDeleteText = "RESET ALL SETTINGS"
        local delDebounce = false
        delBtn.MouseButton1Click:Connect(function()
            if delDebounce then return end
            if deleteState == 0 then
                deleteState = 1
                delBtn.Text = "CONFIRM?"
                delBtn.BackgroundColor3 = SunUI.palette.ink
                delBtn.TextColor3 = Color3.fromRGB(160, 0, 0)
                task.delay(2, function()
                    if delBtn and delBtn.Parent and deleteState == 1 then
                        deleteState = 0
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = SunUI.palette.panel
                        delBtn.TextColor3 = SunUI.palette.ink
                    end
                end)
            elseif deleteState == 1 then
                delDebounce = true
                local invoked, success = pcall(resetToFactoryDefaults)
                success = invoked and success
                delBtn.Text = success and "SETTINGS RESET" or "ERROR"
                delBtn.BackgroundColor3 = SunUI.palette.panel
                delBtn.TextColor3 = SunUI.palette.ink
                deleteState = 0
                task.delay(1.5, function()
                    if delBtn and delBtn.Parent then
                        delBtn.Text = originalDeleteText
                        delBtn.BackgroundColor3 = SunUI.palette.panel
                        delBtn.TextColor3 = SunUI.palette.ink
                        delDebounce = false
                    end
                end)
            end
        end)
    end

    local keyPage = contentPages["Keybinds"]
    mkSect(keyPage, "Keybinds")
    mkSect(keyPage, "Movement")
    addKeybindRow(keyPage, "Carry Mode", KB.CarryToggle)
    addKeybindRow(keyPage, "Lagger Mode", KB.LaggerMode)
    addKeybindRow(keyPage, "Auto Left", KB.AutoLeft)
    addKeybindRow(keyPage, "Auto Right", KB.AutoRight)

    mkSect(keyPage, "Combat")
    addKeybindRow(keyPage, "Bat Bypass", KB.AutoBat)
    addKeybindRow(keyPage, "TP Bate", KB.BatV2)

    mkSect(keyPage, "Utility")
    addKeybindRow(keyPage, "Drop Brainrot", KB.DropBrainrot)
    addKeybindRow(keyPage, "TP Down", KB.TPFloor)
    addKeybindRow(keyPage, "Float", KB.Float)
    addKeybindRow(keyPage, "Insta Reset", KB.InstaReset)
    addKeybindRow(keyPage, "Hide GUI", KB.GuiHide)

    local spacer = Instance.new("Frame", keyPage)
    spacer.Size = UDim2.new(1, 0, 0, 16)
    spacer.BackgroundTransparency = 1
    spacer.LayoutOrder = getNextOrder(keyPage)
    spacer.ZIndex = 7

    SunUI.finishControls(tabContent)
    SunUI.buildHud()
    SunUI.bindSearch(SunUI.searchBox, tabContent)
    SunUI.setMode(SunUI.themeMode, false)

    SunUI.fit()
    do
        local viewConnection
        local function followCamera()
            if viewConnection then viewConnection:Disconnect() end
            local cam = Workspace.CurrentCamera
            if cam then viewConnection = cam:GetPropertyChangedSignal("ViewportSize"):Connect(SunUI.fit) end
            SunUI.fit()
        end
        local cameraConnection = Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(followCamera)
        followCamera()
        gui.Destroying:Connect(function()
            cameraConnection:Disconnect()
            if viewConnection then viewConnection:Disconnect() end
        end)
    end
    SunUI.effectsLoop(gui)
    task.defer(function() if gui and gui.Parent then showGui() end end)
    task.spawn(function() pcall(function() game:GetService("ContentProvider"):PreloadAsync({bg}) end) end)
end

do
    
    local function findGlobalFunc(...)
        local sources = {}
        pcall(function() if getgenv then table.insert(sources, getgenv()) end end)
        pcall(function() table.insert(sources, _G) end)
        pcall(function() if getfenv then table.insert(sources, getfenv()) end end)
        for i = 1, select("#", ...) do
            local name = select(i, ...)
            for _, env in ipairs(sources) do
                if type(env) == "table" then
                    local ok, val = pcall(function() return env[name] end)
                    if ok and type(val) == "function" then return val end
                end
            end
        end
        return nil
    end

    local setHiddenProp = findGlobalFunc(
        "sethiddenproperty", "set_hidden_property",
        "sethiddenprop", "set_hidden_prop"
    )
    local function setHidden(instance, prop, value)
        if not instance then return false end
        if setHiddenProp then
            local ok = pcall(setHiddenProp, instance, prop, value)
            if ok then return true end
        end
        return false
    end

    local TP = {
        enabled   = false,
        conn      = nil,
        char      = nil,
        h         = nil,
        hrp       = nil,
        cooldown  = false,
        
        batSpeed     = 40,   
        currentVersion = "V1", 
        silentAim    = false,
    }

    local function isBatTool(tool)
        if not tool or not tool:IsA("Tool") then return false end
        local n = string.lower(tool.Name)
        return n:find("bat", 1, true) ~= nil or n:find("slap", 1, true) ~= nil
    end

    local function getBat()
        local c = LP.Character or TP.char
        if not c then return nil end
        local hum = c:FindFirstChildOfClass("Humanoid")
        for _, ch in ipairs(c:GetChildren()) do
            if isBatTool(ch) then return ch end
        end
        local bp = LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")
        if bp then
            for _, ch in ipairs(bp:GetChildren()) do
                if isBatTool(ch) then
                    if hum then
                        pcall(function() hum:EquipTool(ch) end)
                    else
                        pcall(function() ch.Parent = c end)
                    end
                    return ch
                end
            end
        end
        return nil
    end

    local function getHitDelay()
        local t = 0.12 - ((TP.batSpeed - 10) / 70) * 0.105
        return math.clamp(t, 0.015, 0.12)
    end

    local function tryHit()
        if TP.cooldown then return end
        TP.cooldown = true
        pcall(function()
            local bat = getBat()
            if not bat then return end
            pcall(function() bat:Activate() end)
            for _, d in ipairs(bat:GetDescendants()) do
                if d:IsA("RemoteEvent") then pcall(function() d:FireServer() end) end
            end
            local ev = bat:FindFirstChildWhichIsA("RemoteEvent")
            if ev then pcall(function() ev:FireServer() end) end
        end)
        task.delay(getHitDelay(), function() TP.cooldown = false end)
    end

    local function getClosest()
        local myHrp = TP.hrp
        if not myHrp or not myHrp.Parent then
            local c = LP.Character
            myHrp = c and c:FindFirstChild("HumanoidRootPart")
            TP.hrp = myHrp
        end
        if not myHrp then return nil, math.huge end
        local best, bestDist = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                local tr  = p.Character:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 and tr and tr.Parent then
                    local d = (myHrp.Position - tr.Position).Magnitude
                    if d < bestDist then bestDist = d; best = p end
                end
            end
        end
        return best, bestDist
    end

    local function setupChar(newChar)
        TP.char = newChar
        task.wait(0.1)
        TP.h   = newChar:WaitForChild("Humanoid", 5)
        TP.hrp = newChar:WaitForChild("HumanoidRootPart", 5)
    end

    local function stopBatV2()
        TP.enabled = false
        if TP.conn then TP.conn:Disconnect(); TP.conn = nil end
        TP.char = nil; TP.h = nil; TP.hrp = nil
        TP.cooldown = false
        if _unsuppressBodyLock then pcall(_unsuppressBodyLock, true) end
    end

    local function startBatV2()
        if autoBatEnabled then disableAutoBat() end
        stopBatV2()
        TP.enabled = true
        TP.char = LP.Character
        if TP.char then
            TP.h   = TP.char:FindFirstChildOfClass("Humanoid")
            TP.hrp = TP.char:FindFirstChild("HumanoidRootPart")
        end
        if _suppressBodyLock then pcall(_suppressBodyLock) end

        TP.conn = RunService.Heartbeat:Connect(function()
            if not TP.enabled then return end
            local c = LP.Character
            if not c then return end
            TP.char = c
            TP.hrp  = c:FindFirstChild("HumanoidRootPart")
            TP.h    = c:FindFirstChildOfClass("Humanoid")
            if not TP.hrp or not TP.h or TP.h.Health <= 0 then return end

            local target, dist = getClosest()
            if not target or not target.Character then return end
            local tr = target.Character:FindFirstChild("HumanoidRootPart")
            if not tr then return end

            setHidden(TP.hrp, "PhysicsRepRootPart", tr)

            local targetPos = tr.Position + Vector3.new(0, 0.9, 0)
            if dist > 4 then
                TP.hrp.CFrame = CFrame.new(targetPos, tr.Position)
            elseif dist > 1.5 then
                TP.hrp.CFrame = CFrame.new(TP.hrp.Position:Lerp(targetPos, 0.55), tr.Position)
            else
                TP.hrp.CFrame = CFrame.new(targetPos, tr.Position)
            end

            pcall(function() TP.hrp.AssemblyAngularVelocity = Vector3.zero end)

            local cam = workspace.CurrentCamera
            if not TP.silentAim and cam then
                cam.CFrame = CFrame.new(cam.CFrame.Position, tr.Position + Vector3.new(0, 0.5, 0))
            end

            if TP.currentVersion == "V1" then
                tryHit()
            end
        end)
    end

    _G.__RivalHubStartBatV2 = startBatV2
    _G.__RivalHubStopBatV2  = stopBatV2
    _G.__RivalHubIsBatV2    = function() return TP.enabled == true end
    _G.__RivalHubBatV2      = TP

    LP.CharacterAdded:Connect(function(newChar)
        task.wait(0.5)
        setupChar(newChar)
        if TP.enabled then
            startBatV2()
        end
    end)
    if LP.Character then task.spawn(function() setupChar(LP.Character) end) end
end

function createMobilePanel()
    local panel = Instance.new("ScreenGui")
    panel.Name = "RivalHubMobilePanel"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.IgnoreGuiInset = true
    panel.DisplayOrder = 40
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local BTN_W, BTN_H = 64, 34
    local buttons = {}
    local buttonNames = {"DropBR", "AutoLeft", "AutoBat", "AutoRight", "TpDown", "Carry", "Lagger1", "Lagger2", "BatV2", "Float"}
    local buttonTexts = {"DROP\nBRAINROT", "AUTO\nLEFT", "BAT\nBYPASS", "AUTO\nRIGHT", "TP\nDOWN", "CARRY\nSPEED", "LAGGER\nNORMAL", "LAGGER\nCARRY", "TP\nBATE", "FLOAT"}

    local function createButton(name, text, order, isToggle, callback)
        local btn = SunUI.new("TextButton", panel, {Name = name, Size = UDim2.fromOffset(BTN_W, BTN_H),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, Text = "",
            AutoButtonColor = false, Active = true, ZIndex = 10})
        local saved = savedButtonPositions[name]
        if saved and saved.Manual ~= true then saved = nil end
        btn:SetAttribute("SunburnMoved", saved and saved.Manual == true or false)
        local x, y = getDefaultButtonPosition(name)
        btn.Position = UDim2.fromOffset(saved and tonumber(saved.X) or x, saved and tonumber(saved.Y) or y)
        SunUI.round(btn, 7)
        SunUI.new("UIGradient", btn, {Name = "BtnGrad", Color = ColorSequence.new(SunUI.palette.base, SunUI.palette.base)})
        SunUI.stroke(btn, getThemeColor(), 0.5, 1)
        local label = SunUI.text(btn, text, UDim2.fromOffset(5, 2), UDim2.new(1, -10, 1, -4), 10,
            SunUI.palette.ink, 12)
        label.Name, label.Font = "TextLabel", Enum.Font.GothamMedium
        label.TextXAlignment, label.TextYAlignment = Enum.TextXAlignment.Center, Enum.TextYAlignment.Center
        label.TextWrapped, label.TextTruncate = true, Enum.TextTruncate.None
        local mark = SunUI.new("Frame", btn, {Name = "ActiveMark", Position = UDim2.fromOffset(1, 8),
            Size = UDim2.new(0, 2, 1, -16), BackgroundColor3 = getThemeColor(), Visible = false, ZIndex = 12})
        SunUI.round(mark, 1)

        local function targetScale()
            local viewport = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(844, 390)
            return SunUI.floatingLayout(viewport)
        end
        local scale = SunUI.new("UIScale", btn, {Scale = targetScale()})
        table.insert(_floatingUIScales, scale)
        local active = false
        local function setActive(value)
            active = value == true
            btn:SetAttribute("MobActive", active)
            paintFloatingBtn(btn, active)
        end
        local pointer, dragStart, origin, moved = nil, nil, nil, 0
        local function clampPosition(pos)
            local camera = Workspace.CurrentCamera
            if not camera then return pos end
            local viewport = camera.ViewportSize
            local actualScale = targetScale()
            local width, height = BTN_W * actualScale, BTN_H * actualScale
            return UDim2.fromOffset(_clamp(pos.X.Offset, 6, math.max(6, viewport.X - width - 6)),
                _clamp(pos.Y.Offset, 6, math.max(6, viewport.Y - height - 6)))
        end
        local function finish(input)
            if not pointer then return end
            if pointer.UserInputType == Enum.UserInputType.Touch and input ~= pointer then return end
            if pointer.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
            pointer = nil
            SunUI.activeInput = nil
            _isDraggingButton = false
            TS:Create(scale, TweenInfo.new(0.12), {Scale = targetScale()}):Play()
            if moved < 8 and not SunUI.editButtons then
                local ok, err = pcall(callback, setActive, active)
                if not ok then warn("[SUNBURN Button] " .. name .. ": " .. tostring(err)) end
            elseif (SunUI.editButtons or (not uiLocked and not mobileButtonsLocked)) then
                btn:SetAttribute("SunburnMoved", true)
                savedButtonPositions[name] = {X = btn.Position.X.Offset, Y = btn.Position.Y.Offset, Manual = true}
            end
            paintFloatingBtn(btn, active)
            pcall(saveAllSettings)
        end
        btn.InputBegan:Connect(function(input)
            if SunUI.activeInput then return end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            pointer, dragStart, origin, moved = input, input.Position, btn.Position, 0
            SunUI.activeInput = input
            _isDraggingButton = true
            TS:Create(scale, TweenInfo.new(0.09), {Scale = targetScale() * 0.95}):Play()
        end)
        local moveConn = UIS.InputChanged:Connect(function(input)
            if not pointer then return end
            if pointer.UserInputType == Enum.UserInputType.Touch then
                if input ~= pointer then return end
            elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
            local delta = input.Position - dragStart
            moved = math.max(moved, delta.Magnitude)
            if moved >= 8 and (SunUI.editButtons or (not uiLocked and not mobileButtonsLocked)) then
                btn.Position = clampPosition(UDim2.fromOffset(origin.X.Offset + delta.X, origin.Y.Offset + delta.Y))
            end
        end)
        local endConn = UIS.InputEnded:Connect(finish)
        btn.InputEnded:Connect(finish)
        btn.Destroying:Connect(function()
            moveConn:Disconnect(); endConn:Disconnect()
            if pointer then SunUI.activeInput = nil; _isDraggingButton = false end
        end)
        btn.Position = clampPosition(btn.Position)
        buttons[name] = {btn = btn, setActive = setActive, label = label, clampPosition = clampPosition}
        setActive(false)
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
            callback = function(setActive)
                if not speedMode then
                    speedMode = true; laggerToggled = false; laggerCarryToggled = false; setActive(true)
                    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(false) end
                    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(false) end
                else
                    speedMode = false; setActive(false)
                end
                refreshSpeedModeLabel()
                if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end
            end
        elseif name == "Lagger1" then
            callback = function(setActive)
                if speedMode then speedMode = false; if mobSetCarry then mobSetCarry(false) end end
                if not laggerToggled then
                    laggerToggled = true; laggerCarryToggled = false; setActive(true)
                    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(false) end
                else
                    laggerToggled = false; setActive(false)
                end
                refreshSpeedModeLabel()
                if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end
            end
        elseif name == "Lagger2" then
            callback = function(setActive)
                if speedMode then speedMode = false; if mobSetCarry then mobSetCarry(false) end end
                if not laggerCarryToggled then
                    laggerCarryToggled = true; laggerToggled = false; setActive(true)
                    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(false) end
                else
                    laggerCarryToggled = false; setActive(false)
                end
                refreshSpeedModeLabel()
                if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end
            end
        elseif name == "BatV2" then
            callback = function(setActive)
                if not _G.__RivalHubIsBatV2() then
                    _G.__RivalHubStartBatV2()
                    setActive(true)
                else
                    _G.__RivalHubStopBatV2()
                    setActive(false)
                end
            end
        elseif name == "Float" then
            callback = function(setActive)
                _G.__RivalHubFloatToggle()
                setActive(_G.__RivalHubFloatIsRunning())
            end
        end
        local setActive = createButton(name, text, i-1, true, callback)
        if name == "AutoBat" then mobSetAutoBat = setActive end
        if name == "AutoLeft" then mobSetAutoLeft = setActive end
        if name == "AutoRight" then mobSetAutoRight = setActive end
        if name == "DropBR" then mobSetDropBR = setActive end
        if name == "TpDown" then mobSetTpDown = setActive end
        if name == "Carry" then mobSetCarry = setActive end
        if name == "Lagger1" then mobSetLagger1 = setActive end
        if name == "Lagger2" then mobSetLagger2 = setActive end
        if name == "BatV2" then mobSetBatV2 = setActive end
        if name == "Float" then mobSetFloat = setActive end
    end

    if buttons.AutoBat and buttons.AutoBat.setActive then buttons.AutoBat.setActive(autoBatEnabled) end
    if buttons.AutoLeft and buttons.AutoLeft.setActive then buttons.AutoLeft.setActive(autoLeftEnabled) end
    if buttons.AutoRight and buttons.AutoRight.setActive then buttons.AutoRight.setActive(autoRightEnabled) end
    if buttons.Carry and buttons.Carry.setActive then buttons.Carry.setActive(speedMode) end
    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(laggerToggled) end
    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(laggerCarryToggled) end
    if buttons.BatV2 and buttons.BatV2.setActive then
        buttons.BatV2.setActive(_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() or false)
    end

    local viewportConn
    if Workspace.CurrentCamera then
        viewportConn = Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            applyFloatingButtonScale()
        end)
    end
    panel.Destroying:Connect(function() if viewportConn then viewportConn:Disconnect() end end)
    return panel
end

batCounterV2Enabled = false
batCounterV2Debounce = false
batCounterV2Conn = nil
batCounterV2HitCooldown = false
BAT_COUNTER_V2_SWING_CD = 0.08
setBatCounterV2Visual = nil

local _batCounterV2OriginalTpState = false
local _batCounterV2SuppressCount = 0
local _lastBatCounterV2Time = 0
local _batCounterV2Cooldown = 0.01

local function isPlayerRagdolled(player)
    if not player or not player.Character then return false end
    local hum = player.Character:FindFirstChildOfClass("Humanoid")
    if not hum then return false end
    local state = hum:GetState()
    return state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown
end

local function hasAnimalEquipped(player)
    if not player or not player.Character then return false end
    for _, child in ipairs(player.Character:GetChildren()) do
        if child:IsA("Tool") then
            if child:FindFirstChild("Handle") or child.Name:find("Animal") or child.Name:find("Pet") then return true end
        end
    end
    return false
end

local function getAttackingPlayerWithAnimal()
    local myChar = LP.Character
    if not myChar then return nil end
    local myRoot = myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return nil end
    local closest, minDist = nil, _huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            if not hasAnimalEquipped(plr) then continue end
            local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if tRoot and hum and hum.Health > 0 then
                local dist = (tRoot.Position - myRoot.Position).Magnitude
                if dist < 12 and dist < minDist then
                    minDist = dist; closest = plr
                end
            end
        end
    end
    return closest
end

local function getBatV2Counter()
    local char = LP.Character
    if not char then return nil end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") then
            local name = child.Name:lower()
            if name:find("bat") or name:find("slap") or name:find("sword") or name:find("knife") then return child end
        end
    end
    local bp = LP:FindFirstChildOfClass("Backpack")
    if bp then
        for _, child in ipairs(bp:GetChildren()) do
            if child:IsA("Tool") then
                local name = child.Name:lower()
                if name:find("bat") or name:find("slap") or name:find("sword") or name:find("knife") then
                    child.Parent = char
                    return child
                end
            end
        end
    end
    if bp then
        for _, child in ipairs(bp:GetChildren()) do
            if child:IsA("Tool") then child.Parent = char; return child end
        end
    end
    return nil
end

local function tryHitBatCounterV2()
    if batCounterV2HitCooldown then return end
    batCounterV2HitCooldown = true
    pcall(function()
        local bat = getBatV2Counter()
        if bat then
            bat:Activate()
            local ev = bat:FindFirstChildWhichIsA("RemoteEvent")
            if ev then ev:FireServer() end
        end
    end)
    task.delay(BAT_COUNTER_V2_SWING_CD, function() batCounterV2HitCooldown = false end)
end

local function executeBatCounterV2()
    local now = _tick()
    if now - (_lastBatCounterV2Time or 0) < (_batCounterV2Cooldown or 0.01) then return end
    if batCounterV2Debounce then return end
    batCounterV2Debounce = true
    _lastBatCounterV2Time = now
    local attacker = getAttackingPlayerWithAnimal()
    if not attacker then batCounterV2Debounce = false; return end
    if isPlayerRagdolled(attacker) then batCounterV2Debounce = false; return end
    if not hasAnimalEquipped(attacker) then batCounterV2Debounce = false; return end
    local function doCounterHit()
        local char = LP.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local attChar = attacker.Character
        if not attChar then return end
        local attRoot = attChar:FindFirstChild("HumanoidRootPart")
        if not attRoot then return end
        if not hasAnimalEquipped(attacker) then batCounterV2Debounce = false; return end
        if sethiddenproperty then sethiddenproperty(hrp, "PhysicsRepRootPart", attRoot) end
        local targetPos = attRoot.Position + _V3new(0, 0.9, 0)
        if (hrp.Position - targetPos).Magnitude > 8 then hrp.CFrame = _CFnew(targetPos) end
        tryHitBatCounterV2()
        task.delay(0.05, function() tryHitBatCounterV2() end)
        task.delay(0.1, function() tryHitBatCounterV2() end)
    end
    doCounterHit()
    task.delay(0.2, function()
        batCounterV2Debounce = false
    end)
end

function stopBatCounterV2()
    if batCounterV2Conn then
        batCounterV2Conn:Disconnect()
        batCounterV2Conn = nil
    end
    batCounterV2Debounce = false
    batCounterV2HitCooldown = false
end

function startBatCounterV2()
    if batCounterV2Conn then return end
    batCounterV2Conn = RunService.Heartbeat:Connect(function()
        if not batCounterV2Enabled then return end
        if batCounterV2Debounce then return end
        local character = LP.Character
        if not character then return end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 then return end
        local state = humanoid:GetState()
        local isBeingAttacked = state == Enum.HumanoidStateType.Physics or
                               state == Enum.HumanoidStateType.Ragdoll or
                               state == Enum.HumanoidStateType.FallingDown or
                               state == Enum.HumanoidStateType.GettingUp or
                               state == Enum.HumanoidStateType.Stunned
        if isBeingAttacked then
            local attacker = getAttackingPlayerWithAnimal()
            if attacker then
                if not isPlayerRagdolled(attacker) then
                    if hasAnimalEquipped(attacker) then
                        executeBatCounterV2()
                    end
                end
            end
        end
    end)
end

function toggleBatCounterV2()
    batCounterV2Enabled = not batCounterV2Enabled
    if batCounterV2Enabled then startBatCounterV2() else stopBatCounterV2() end
    return batCounterV2Enabled
end

function updateUIFromLoaded()
    task.wait()
    if normalBox then normalBox.Text = tostring(NS) end
    if carryBox then carryBox.Text = tostring(CS) end
    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
    if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED) end
    if lagger2Box then lagger2Box.Text = tostring(LAGGER_CARRY_SPEED) end
    if batSpeedBox then batSpeedBox.Text = tostring(BYPASS_AIMBOT_SPEED) end
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    if dropModeBtnRef then dropModeBtnRef.Text = dropMode == 1 and "Fling" or "Jump Drop" end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    if infJumpModeBtn then infJumpModeBtn.Text = string.upper(InfiniteJump.mode == "manual" and "manual" or "hold") end
    if autoStealModeBtn then autoStealModeBtn.Text = autoStealMode end
    refreshSpeedModeLabel()

    local savedInfJumpEnabled = InfiniteJump.enabled == true
    InfiniteJump.stop()
    if savedInfJumpEnabled then
        InfiniteJump.start()
        if infJumpSetVisual then infJumpSetVisual(true) end
    elseif infJumpSetVisual then
        infJumpSetVisual(false)
    end

    for _, ref in ipairs(keyButtonRefs) do
        local entry = ref.entry
        local label = (entry.gp and entry.gp.Name) or (entry.kb and entry.kb.Name) or "None"
        ref.btn.Text = label
    end

    if savedProgressBarPos and pbFrame then
        pbFrame.Position = UDim2.new(savedProgressBarPos.XScale or 0.5, savedProgressBarPos.XOffset or -160, savedProgressBarPos.YScale or 0.80, savedProgressBarPos.YOffset or 0)
    end

    applyBackgroundMode(backgroundMode)
    applyFloatingButtonScale()
    if SunUI.fit then SunUI.fit() end
    if SunUI.motorLabel then SunUI.motorLabel.Text = useVenixCarryEngine and "Carry Boost" or "Direct" end
    if SunUI.carrySetter then SunUI.carrySetter(MVPVenixCarry.softStealEnabled) end
    if SunUI.carrySpeedBox then SunUI.carrySpeedBox.Text = tostring(MVPVenixCarry.softStealSpeed) end
    if SunUI.carryRadiusBox then SunUI.carryRadiusBox.Text = tostring(MVPVenixCarry.softStealRadius) end
    if SunUI.effectsSetter then SunUI.effectsSetter(SunUI.effects) end
    SunUI.setShape(false)
    if SunUI.snowSetter then SunUI.snowSetter(SunUI.snowEnabled) end
    if SunUI.introSetter then SunUI.introSetter(SunUI.introEnabled) end

    if SunUI.lockButtonsSetter then SunUI.lockButtonsSetter(mobileButtonsLocked) end

    if uiLocked and setLockUIVisual then setLockUIVisual(true) end

    if antiRagdollMode == "v1" or antiRagdollMode == "v2" then
        if _G.updateAntiRagdollUI then _G.updateAntiRagdollUI(antiRagdollMode) end
        setAntiRagdollMode(antiRagdollMode)
    else
        if _G.updateAntiRagdollUI then _G.updateAntiRagdollUI("off") end
    end

    if antiDieEnabled then
        if setAntiDieVisual then setAntiDieVisual(true) end
        AntiDieModule.start()
    else
        if setAntiDieVisual then setAntiDieVisual(false) end
    end

    if antiBatEnabled then
        if setAntiBatVisual then setAntiBatVisual(true) end
        startAntiBat()
    else
        if setAntiBatVisual then setAntiBatVisual(false) end
    end

    if antiFlingEnabled then
        if setAntiFlingVisual then setAntiFlingVisual(true) end
        startAntiFling()
    else
        if setAntiFlingVisual then setAntiFlingVisual(false) end
        stopAntiFling()
    end

    if CONFIG.AUTO_STEAL_ENABLED and setInstaGrab then setInstaGrab(true); pcall(startAutoSteal) end
    if autoBatEnabled then autoBatEnabled = false; enableAutoBat() end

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
    if batCounterV2Enabled and setBatCounterV2Visual then
        setBatCounterV2Visual(true)
        startBatCounterV2()
    end
    if unwalkEnabled and setUnwalkVisual then
        setUnwalkVisual(true)
        task.spawn(function() task.wait(0.5); startUnwalk() end)
    end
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
    if espLineEnabled then
        if setESPLineVisual then setESPLineVisual(true) end
        startESPLine()
    else
        if setESPLineVisual then setESPLineVisual(false) end
        stopESPLine()
    end

    if vividGraphicsEnabled then
        enableVividGraphics()
        if setVividVisual then setVividVisual(true) end
    else
        disableVividGraphics()
        if setVividVisual then setVividVisual(false) end
    end

    if stretchEnabled then
        enableStretch()
        if _G.stretchToggleSetter then _G.stretchToggleSetter(true) end
    else
        if _G.stretchToggleSetter then _G.stretchToggleSetter(false) end
    end

    if mobSetAutoBat then mobSetAutoBat(autoBatEnabled) end
    if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled) end
    if mobSetAutoRight then mobSetAutoRight(autoRightEnabled) end
    if mobSetCarry then mobSetCarry(speedMode) end
    if mobSetLagger1 then mobSetLagger1(laggerToggled) end
    if mobSetLagger2 then mobSetLagger2(laggerCarryToggled) end
    if mobSetBatV2 then mobSetBatV2(_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() or false) end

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

    pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
    if outfitSelectorLabel and OUTFITS[currentOutfitIndex] then
        outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
    end
end

local _bootErrors = {}

local function _bootSection(name, fn)
    print("[SUNBURN Boot] Iniciando:", name)
    local ok, err = pcall(fn)
    if not ok then
        print("[SUNBURN Boot] FALLÓ:", name, tostring(err))
        table.insert(_bootErrors, {name = name, err = tostring(err)})
        warn("[SUNBURN Boot] Error en '" .. name .. "': " .. tostring(err))
    else
        print("[SUNBURN Boot] OK:", name)
    end
    return ok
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

    _bootSection("createMobilePanel", function()
        MobilePanel = createMobilePanel()
    end)

    if hideButtonsEnabled then
        _bootSection("applyHideButtons", function()
            applyHideButtons(true)
            if setHideButtonsVisual then setHideButtonsVisual(true) end
        end)
    end

    _bootSection("localizeRivalHubInterface", function()
        if gui then localizeRivalHubInterface(gui) end
        if MobilePanel then localizeRivalHubInterface(MobilePanel) end
    end)

    if LP.Character then
        task.spawn(function()
            task.wait(0.1)
            if waitForCharReady(LP.Character, 5) then
                pcall(function() captureOriginalAppearance(LP.Character) end)
                pcall(function() setupMovementAndIndicators(LP.Character) end)
                if currentAnimPack ~= "Off" then
                    pcall(function() startAnimPack(currentAnimPack) end)
                end
                pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
            end
        end)
    end

    if #_bootErrors > 0 then
        task.defer(function()
            pcall(function()
                local env = (getgenv and getgenv()) or _G
                local writeFn = env.writefile or (syn and syn.writefile)
                if type(writeFn) == "function" then
                    local log = "[SUNBURN Boot Errors] " .. os.date("%Y-%m-%d %H:%M:%S") .. "\n"
                    for _, e in ipairs(_bootErrors) do
                        log = log .. e.name .. ": " .. e.err .. "\n"
                    end
                    pcall(writeFn, "RivalHub_boot_errors.txt", log)
                    warn("[SUNBURN] Errores escritos a RivalHub_boot_errors.txt")
                end
            end)
        end)

        task.defer(function()
            pcall(function()
                local errGui = Instance.new("ScreenGui")
                errGui.Name = "RivalHubBootErrors"
                errGui.ResetOnSpawn = false
                errGui.DisplayOrder = 999
                local okCg, cg = pcall(function() return game:GetService("CoreGui") end)
                if okCg and cg then
                    pcall(function() errGui.Parent = cg end)
                end
                if not errGui.Parent then errGui.Parent = LP:WaitForChild("PlayerGui") end

                local frame = Instance.new("Frame", errGui)
                frame.Size = UDim2.new(0, 460, 0, 60 + #_bootErrors * 22)
                frame.Position = UDim2.new(0, 10, 1, -80 - #_bootErrors * 22)
                frame.BackgroundColor3 = Color3.fromRGB(40, 10, 15)
                frame.BorderSizePixel = 0
                Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 0)
                local stroke = Instance.new("UIStroke", frame)
                stroke.Color = Color3.fromRGB(255, 80, 90)
                stroke.Thickness = 1.5

                local title = Instance.new("TextLabel", frame)
                title.Size = UDim2.new(1, -20, 0, 24)
                title.Position = UDim2.new(0, 10, 0, 8)
                title.BackgroundTransparency = 1
                title.Text = "⚠ SUNBURN: " .. #_bootErrors .. " sección(es) fallaron"
                title.TextColor3 = Color3.fromRGB(255, 100, 110)
                title.Font = Enum.Font.GothamBold
                title.TextSize = 13
                title.TextXAlignment = Enum.TextXAlignment.Left

                for i, e in ipairs(_bootErrors) do
                    local lbl = Instance.new("TextLabel", frame)
                    lbl.Size = UDim2.new(1, -20, 0, 18)
                    lbl.Position = UDim2.new(0, 10, 0, 34 + (i - 1) * 20)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = "• " .. e.name .. ": " .. e.err:sub(1, 110)
                    lbl.TextColor3 = Color3.fromRGB(255, 180, 180)
                    lbl.Font = Enum.Font.Code
                    lbl.TextSize = 10
                    lbl.TextXAlignment = Enum.TextXAlignment.Left
                    lbl.TextTruncate = Enum.TextTruncate.AtEnd
                end

                local copyBtn = Instance.new("TextButton", frame)
                copyBtn.Size = UDim2.new(0, 100, 0, 22)
                copyBtn.Position = UDim2.new(0, 10, 1, -30)
                copyBtn.BackgroundColor3 = Color3.fromRGB(80, 20, 30)
                copyBtn.Text = "COPIAR LOG"
                copyBtn.TextColor3 = Color3.fromRGB(255, 200, 200)
                copyBtn.Font = Enum.Font.GothamBold
                copyBtn.TextSize = 11
                copyBtn.BorderSizePixel = 0
                Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 0)
                copyBtn.MouseButton1Click:Connect(function()
                    local buf = ""
                    for _, e in ipairs(_bootErrors) do
                        buf = buf .. e.name .. ": " .. e.err .. "\n"
                    end
                    pcall(function()
                        if setclipboard then setclipboard(buf) end
                    end)
                    copyBtn.Text = "¡COPIADO!"
                    task.delay(1.2, function() copyBtn.Text = "COPIAR LOG" end)
                end)

                local closeBtn = Instance.new("TextButton", frame)
                closeBtn.Size = UDim2.new(0, 60, 0, 22)
                closeBtn.Position = UDim2.new(1, -70, 1, -30)
                closeBtn.BackgroundColor3 = Color3.fromRGB(80, 20, 30)
                closeBtn.Text = "CERRAR"
                closeBtn.TextColor3 = Color3.fromRGB(255, 200, 200)
                closeBtn.Font = Enum.Font.GothamBold
                closeBtn.TextSize = 11
                closeBtn.BorderSizePixel = 0
                Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 0)
                closeBtn.MouseButton1Click:Connect(function()
                    pcall(function() errGui:Destroy() end)
                end)

                task.delay(60, function()
                    pcall(function() errGui:Destroy() end)
                end)
            end)
        end)
    end
else
    warn("[SUNBURN Boot] Fatal: buildGui falló. El script no puede continuar.")
end

if LP and LP.CharacterAdded then
    pcall(function()
        local _respawnQueue = 0
        LP.CharacterAdded:Connect(function(char)
            pcall(function()
                _respawnQueue = _respawnQueue + 1
                local myId = _respawnQueue

                local resumeSteal = CONFIG.AUTO_STEAL_ENABLED
                stopAutoSteal()
                CONFIG.AUTO_STEAL_ENABLED = resumeSteal
                if stopAutoLeft then stopAutoLeft() end
                if stopAutoRight then stopAutoRight() end
                if stopBatCounter then stopBatCounter() end
                if stopBatCounterV2 then stopBatCounterV2() end
                if stopMedusaCounter then stopMedusaCounter() end
                if stopUnwalk then stopUnwalk() end
                if stopDropBrainrot then stopDropBrainrot() end
                local resumeBypass = autoBatEnabled
                if autoBatEnabled and disableAutoBat then disableAutoBat() end
                if bodyLockEnabled and stopBodyLock then stopBodyLock() end

                local deadline = _tick() + 5
                while (not char.Parent) or (not char:FindFirstChild("HumanoidRootPart")) or (not char:FindFirstChildOfClass("Humanoid")) do
                    if _tick() > deadline then return end
                    if myId ~= _respawnQueue then return end
                    task.wait(0.05)
                end

                _hookedVelParts = {}
                local _hrpRespawn = _setupVelChecked(char)
                _hookVelHRP(_hrpRespawn)

                if not _originalAppearance then task.defer(function() captureOriginalAppearance(char) end) end
                if setupMovementAndIndicators then setupMovementAndIndicators(char) end
                if resumeBypass then enableAutoBat() end
                if antiRagdollMode == "v1" then
                    AntiRagdollV1.start()
                elseif antiRagdollMode == "v2" then
                    startAntiRagdollV2()
                end
                if antiBatEnabled then startAntiBat() end
                if antiFlingEnabled then startAntiFling() end
                if AntiDieModule.enabled then task.defer(function() activateOnCharacter(char) end) end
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
                if batCounterV2Enabled then startBatCounterV2() end
                if unwalkEnabled then startUnwalk() end
                if currentAnimPack ~= "Off" then task.wait(0.3); startAnimPack(currentAnimPack) end

                updateProgressBarVisibility()
                refreshSpeedModeLabel()

                pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
                if outfitSelectorLabel and OUTFITS[currentOutfitIndex] then
                    outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
                end
            end)
        end)
    end)
end

local lastLaggerToggle = 0
SunburnSource.LAGGER_COOLDOWN = 0.3

UIS.InputBegan:Connect(function(input, gpe)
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
        if _tick() - lastLaggerToggle >= SunburnSource.LAGGER_COOLDOWN then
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
    if kbMatch(KB.TPFloor, kc) then doTpDown(); return end
    if kbMatch(KB.AutoLeft, kc) then
        autoLeftEnabled = not autoLeftEnabled
        if autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
        if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
        if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled) end
        return
    end
    if kbMatch(KB.AutoRight, kc) then
        autoRightEnabled = not autoRightEnabled
        if autoRightEnabled then startAutoRight() else stopAutoRight() end
        if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
        if mobSetAutoRight then mobSetAutoRight(autoRightEnabled) end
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
        return
    end
    if kbMatch(KB.BatV2, kc) then
        if _G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() then
            if _G.__RivalHubStopBatV2 then pcall(_G.__RivalHubStopBatV2) end
            if mobSetBatV2 then mobSetBatV2(false) end
        else
            if _G.__RivalHubStartBatV2 then pcall(_G.__RivalHubStartBatV2) end
            if mobSetBatV2 then mobSetBatV2(true) end
        end
        return
    end
    if kbMatch(KB.GuiHide, kc) then
        if main then
            if main.Visible then hideGui() else showGui() end
        end
        return
    end
    if kbMatch(KB.Float, kc) then
        _G.__RivalHubFloatToggle()
        return
    end
    if kbMatch(KB.InstaReset, kc) then
        task.spawn(function() pcall(instaReset) end)
        return
    end
end)

do 
    local function isHoldingBrainrot()
        local char = LP and LP.Character
        if not char then return false end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum and tonumber(hum.WalkSpeed) and hum.WalkSpeed < 25 then return true end
        for _, child in ipairs(char:GetChildren()) do
            local name = tostring(child.Name or ""):lower()
            if (child:IsA("Tool") or child:IsA("Model")) and
               (name:find("brainrot", 1, true) or name:find("animal", 1, true) or
                name:find("carry", 1, true) or name:find("grab", 1, true) or
                name:find("steal", 1, true) or name:find("hold", 1, true)) then
                return true
            end
        end
        return false
    end

end

do
    local SwordPlayers = game:GetService("Players")
    local SwordLP = SwordPlayers.LocalPlayer

    local KATANA_MESH = "rbxassetid://13528902482"
    local KATANA_TEXTURE = "rbxassetid://13528902373"

    local function isBatTool(tool)
        if not tool or not tool:IsA("Tool") then return false end
        local name = tool.Name:lower()
        return name:find("bat", 1, true) ~= nil or name:find("slap", 1, true) ~= nil
    end

    local function applySwordVisual(tool)
        if not isBatTool(tool) then return end
        local handle = tool:FindFirstChild("Handle")
        if not handle then return end

        local oldReplica = handle:FindFirstChild("ShelSwordReplica")
        if oldReplica then oldReplica:Destroy() end

        local model = Instance.new("Model")
        model.Name = "ShelSwordReplica"

        local part = Instance.new("Part")
        part.Name = "SwordPart"
        part.Size = Vector3.new(1, 1, 1)
        part.Transparency = 0
        part.CanCollide = false
        part.CanTouch = false
        part.CanQuery = false
        part.Massless = true
        part.Anchored = false
        part.Parent = model

        local mesh = Instance.new("SpecialMesh")
        mesh.MeshType = Enum.MeshType.FileMesh
        mesh.MeshId = KATANA_MESH
        
        mesh.TextureId = ""
        mesh.Scale = Vector3.new(1.4, 1.4, 1.4)
        mesh.Parent = part

        local ORANGE = getThemeColor()
        part.Material = Enum.Material.Neon
        part.Color = ORANGE
        part.Reflectance = 0.15
        mesh.VertexColor = Vector3.new(ORANGE.R, ORANGE.G, ORANGE.B)

        local glow = Instance.new("PointLight")
        glow.Name = "ShelSwordGlow"
        glow.Brightness = 4
        glow.Range = 14
        glow.Color = ORANGE
        glow.Parent = part

        model.PrimaryPart = part
        model.Parent = handle
        part.CFrame = handle.CFrame * (
            CFrame.new(0, 0.6, 0)
            * CFrame.Angles(math.rad(270), math.rad(180), math.rad(180))
        )

        local weld = Instance.new("WeldConstraint")
        weld.Part0 = handle
        weld.Part1 = part
        weld.Parent = part

        pcall(function() handle.Transparency = 1 end)
    end

    local function watchContainer(container)
        if not container then return end

        for _, child in ipairs(container:GetChildren()) do
            if isBatTool(child) then
                task.defer(applySwordVisual, child)
            end
        end

        if not container:GetAttribute("ShelSwordVisualWatch") then
            container:SetAttribute("ShelSwordVisualWatch", true)
            container.ChildAdded:Connect(function(child)
                if not isBatTool(child) then return end
                task.wait()
                applySwordVisual(child)
            end)
        end
    end

    local function scanSwordTools()
        watchContainer(SwordLP:FindFirstChildOfClass("Backpack"))
        watchContainer(SwordLP.Character)
    end

    scanSwordTools()

    SwordLP.ChildAdded:Connect(function(child)
        if child:IsA("Backpack") then
            watchContainer(child)
        end
    end)

    SwordLP.CharacterAdded:Connect(function(character)
        task.wait(0.5)
        watchContainer(character)
        scanSwordTools()
    end)

    task.spawn(function()
        while task.wait(1) do
            scanSwordTools()
        end
    end)

    _G.ShelSwordVisual = {
        apply = scanSwordTools,
        mesh = KATANA_MESH,
        texture = KATANA_TEXTURE,
        rainbow = true,
    }
end

do
    local SoundPlayers = game:GetService("Players")
    local SoundLP = SoundPlayers.LocalPlayer
    local SWORD_SOUND = "rbxassetid://5713085119"
    local hookedTools = setmetatable({}, {__mode = "k"})
    local customSounds = setmetatable({}, {__mode = "k"})

    local function isSwordTool(tool)
        if not tool or not tool:IsA("Tool") then return false end
        local name = tool.Name:lower()
        return name:find("bat", 1, true) ~= nil or name:find("slap", 1, true) ~= nil
            or name:find("sword", 1, true) ~= nil or name:find("knife", 1, true) ~= nil
            or name:find("espada", 1, true) ~= nil
    end

    local function makeCustomSound(parent)
        local old = customSounds[parent]
        if old and old.Parent then
            old.SoundId = SWORD_SOUND
            return old
        end
        local sound = Instance.new("Sound")
        sound.Name = "ShelCustomToolSound"
        sound.SoundId = SWORD_SOUND
        sound.Volume = 1
        sound.Looped = false
        sound.Parent = parent
        customSounds[parent] = sound
        return sound
    end

    local function playCustomSound(parent)
        if not parent or not parent.Parent then return end
        local sound = makeCustomSound(parent)
        pcall(function()
            sound:Stop()
            sound.TimePosition = 0.2
            sound.Volume = 1
            sound:Play()
        end)
    end

    local function hookTool(tool)
        if not isSwordTool(tool) or hookedTools[tool] then return end
        hookedTools[tool] = true
        local hookedSounds = setmetatable({}, {__mode = "k"})

        local function hookSound(sound)
            if not sound:IsA("Sound") or sound.Name == "ShelCustomToolSound" or hookedSounds[sound] then return end
            hookedSounds[sound] = true
            local triggering = false
            local function trigger()
                if triggering or not sound.Parent then return end
                if sound.Playing or sound.TimePosition > 0 then
                    triggering = true
                    pcall(function()
                        sound.Volume = 0
                        sound:Stop()
                    end)
                    playCustomSound(sound.Parent)
                    triggering = false
                end
            end
            sound:GetPropertyChangedSignal("Playing"):Connect(trigger)
            sound:GetPropertyChangedSignal("TimePosition"):Connect(trigger)
        end

        for _, descendant in ipairs(tool:GetDescendants()) do
            hookSound(descendant)
        end
        tool.DescendantAdded:Connect(hookSound)
    end

    local function watchContainer(container)
        if not container then return end
        for _, child in ipairs(container:GetChildren()) do
            if child:IsA("Tool") then task.defer(hookTool, child) end
        end
        if not container:GetAttribute("ShelToolSoundWatch") then
            container:SetAttribute("ShelToolSoundWatch", true)
            container.ChildAdded:Connect(function(child)
                if not child:IsA("Tool") then return end
                task.wait()
                hookTool(child)
            end)
        end
    end

    local function scanSoundTools()
        watchContainer(SoundLP:FindFirstChildOfClass("Backpack"))
        watchContainer(SoundLP.Character)
    end

    scanSoundTools()
    SoundLP.ChildAdded:Connect(function(child)
        if child:IsA("Backpack") then watchContainer(child) end
    end)
    SoundLP.CharacterAdded:Connect(function(character)
        task.wait(0.5)
        watchContainer(character)
        scanSoundTools()
    end)
    task.spawn(function()
        while task.wait(1) do scanSoundTools() end
    end)

    _G.ShelSwordSound = {
        apply = scanSoundTools,
        SwordSound = SWORD_SOUND,
    }
end

do
    local BombPlayers = game:GetService("Players")
    local BombLP = BombPlayers.LocalPlayer
    local BOMB_SOUND = "rbxassetid://138186576"
    local bombHooked = setmetatable({}, {__mode = "k"})

    local function isBombTool(obj)
        if not obj or not obj:IsA("Tool") then return false end
        local n = obj.Name:lower()
        return n:find("medusa", 1, true) ~= nil or n:find("head", 1, true) ~= nil
            or n:find("stone", 1, true) ~= nil
    end

    local function hookBombTool(tool)
        if not isBombTool(tool) or bombHooked[tool] then return end
        bombHooked[tool] = true

        local function muteOriginal(obj)
            if not obj:IsA("Sound") or obj.Name == "ShelBombSound" then return end
            pcall(function()
                obj.Volume = 0
                obj:Stop()
            end)
            obj:GetPropertyChangedSignal("Volume"):Connect(function()
                if obj.Parent and obj.Volume ~= 0 then obj.Volume = 0 end
            end)
        end
        for _, obj in ipairs(tool:GetDescendants()) do
            muteOriginal(obj)
        end
        tool.DescendantAdded:Connect(muteOriginal)

        local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart", true)
        local bombSound = Instance.new("Sound")
        bombSound.Name = "ShelBombSound"
        bombSound.SoundId = BOMB_SOUND
        bombSound.Volume = 1.0
        bombSound.PlaybackSpeed = 0.95
        bombSound.Looped = false
        bombSound.RollOffMaxDistance = 85
        bombSound.RollOffMinDistance = 8
        bombSound.Parent = handle or tool

        tool.Activated:Connect(function()
            pcall(function()
                if bombSound.IsPlaying then bombSound:Stop() end
                bombSound.TimePosition = 0
                bombSound:Play()
            end)
        end)
    end

    local function watchBombContainer(container)
        if not container then return end
        for _, child in ipairs(container:GetChildren()) do
            if child:IsA("Tool") then task.defer(hookBombTool, child) end
        end
        if not container:GetAttribute("ShelBombSoundWatch") then
            container:SetAttribute("ShelBombSoundWatch", true)
            container.ChildAdded:Connect(function(child)
                if not child:IsA("Tool") then return end
                task.wait()
                hookBombTool(child)
            end)
        end
    end

    local function scanBombTools()
        watchBombContainer(BombLP:FindFirstChildOfClass("Backpack"))
        watchBombContainer(BombLP.Character)
    end

    scanBombTools()
    BombLP.ChildAdded:Connect(function(child)
        if child:IsA("Backpack") then watchBombContainer(child) end
    end)
    BombLP.CharacterAdded:Connect(function(character)
        task.wait(0.5)
        watchBombContainer(character)
        scanBombTools()
    end)
    task.spawn(function()
        while task.wait(1) do scanBombTools() end
    end)

    _G.ShelBombSound = {
        apply = scanBombTools,
        BombSound = BOMB_SOUND,
    }
end

do
    local SkinPlayers = game:GetService("Players")
    local SkinLP = SkinPlayers.LocalPlayer

    local function isMedusaSkinTool(obj)
        if not obj or not obj:IsA("Tool") then return false end
        local n = obj.Name:lower()
        return n:find("medusa", 1, true) ~= nil or n:find("head", 1, true) ~= nil
            or n:find("stone", 1, true) ~= nil
    end

    local function applyMedusaSkin(tool)
        if not isMedusaSkinTool(tool) then return end
        if tool:GetAttribute("ShelMedusaBombSkin") then return end
        local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart", true)
        if not handle or not handle:IsA("BasePart") then return end
        tool:SetAttribute("ShelMedusaBombSkin", true)

        for _, obj in ipairs(tool:GetDescendants()) do
            if obj:IsA("BasePart") then
                obj.LocalTransparencyModifier = 1
            elseif obj:IsA("Sound") and obj.Name ~= "ShelBombSound" then
                obj.Volume = 0
                obj:Stop()
            end
        end

        local bomb = Instance.new("Folder")
        bomb.Name = "ShelMedusaBombSkin"
        bomb.Parent = tool

        local function block(name, size, color, offset, shape, material)
            local part = Instance.new("Part")
            part.Name = name
            part.Size = size
            part.Shape = shape or Enum.PartType.Block
            part.Color = color
            part.Material = material or Enum.Material.SmoothPlastic
            part.CFrame = handle.CFrame * offset
            part.CanCollide = false
            part.CanTouch = false
            part.CanQuery = false
            part.CastShadow = false
            part.Massless = true
            part.Anchored = false
            part.Parent = bomb
            local weld = Instance.new("WeldConstraint")
            weld.Part0 = handle
            weld.Part1 = part
            weld.Parent = part
            return part
        end

        local black = Color3.fromRGB(12, 12, 15)
        local darkRed = Color3.fromRGB(95, 8, 12)
        local red = Color3.fromRGB(225, 25, 32)
        local fuse = Color3.fromRGB(255, 150, 35)
        block("BombBody", Vector3.new(1.25, 1.25, 1.25), black, CFrame.new(0, 0, 0), Enum.PartType.Ball)
        block("BombBand", Vector3.new(1.32, 0.18, 1.32), darkRed, CFrame.new(0, 0.02, 0))
        block("BombCore", Vector3.new(0.72, 0.72, 0.72), red, CFrame.new(0, 0, -0.57), Enum.PartType.Ball, Enum.Material.Neon)
        block("BombCap", Vector3.new(0.42, 0.22, 0.42), darkRed, CFrame.new(0, 0.73, 0))
        block("BombFuse", Vector3.new(0.14, 0.48, 0.14), fuse, CFrame.new(0, 1.03, 0), Enum.PartType.Cylinder, Enum.Material.Neon)
        block("BombSpark", Vector3.new(0.24, 0.24, 0.24), Color3.fromRGB(255, 235, 100), CFrame.new(0, 1.34, 0), Enum.PartType.Ball, Enum.Material.Neon)

        tool.DescendantAdded:Connect(function(obj)
            if obj:IsDescendantOf(bomb) then return end
            if obj:IsA("BasePart") then
                obj.LocalTransparencyModifier = 1
            end
        end)
    end

    local function watchSkinContainer(container)
        if not container then return end
        for _, child in ipairs(container:GetChildren()) do
            if child:IsA("Tool") then task.defer(applyMedusaSkin, child) end
        end
        if not container:GetAttribute("ShelMedusaSkinWatch") then
            container:SetAttribute("ShelMedusaSkinWatch", true)
            container.ChildAdded:Connect(function(child)
                if not child:IsA("Tool") then return end
                task.wait()
                applyMedusaSkin(child)
            end)
        end
    end

    local function scanSkinTools()
        watchSkinContainer(SkinLP:FindFirstChildOfClass("Backpack"))
        watchSkinContainer(SkinLP.Character)
    end

    scanSkinTools()
    SkinLP.ChildAdded:Connect(function(child)
        if child:IsA("Backpack") then watchSkinContainer(child) end
    end)
    SkinLP.CharacterAdded:Connect(function(character)
        task.wait(0.5)
        watchSkinContainer(character)
        scanSkinTools()
    end)
    task.spawn(function()
        while task.wait(1) do scanSkinTools() end
    end)

    _G.ShelMedusaSkin = {
        apply = scanSkinTools,
    }
end