--[[
================================================================
  VEXA DUELS
================================================================
]]
-- ============================================================

-- ============================================================================
-- VEXA INTRO — typing style + sound (from Vest structure)
-- ============================================================================
_G.__VexaIntroDone = false
do
    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")
    local SoundService = game:GetService("SoundService")
    local LP = Players.LocalPlayer

    local function getGuiParent()
        local ok, hui = pcall(function() return gethui and gethui() end)
        if ok and hui then return hui end
        local cg = game:FindService("CoreGui")
        if cg then return cg end
        if LP then return LP:WaitForChild("PlayerGui", 5) end
        return nil
    end

    local parent = getGuiParent()
    if parent then
        for _, n in ipairs({"VestIntro", "VexaIntro", "SurfIntro", "EVORA_Intro", "EvoraIntro", "SurfCover"}) do
            local oldGui = parent:FindFirstChild(n)
            if oldGui then pcall(function() oldGui:Destroy() end) end
        end
    end

    local gui = Instance.new("ScreenGui")
    gui.Name = "VexaIntro"
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 100000
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = parent or (LP and LP:WaitForChild("PlayerGui"))

    local dim = Instance.new("Frame")
    dim.Name = "Dim"
    dim.Size = UDim2.fromScale(1, 1)
    dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    dim.BackgroundTransparency = 1
    dim.BorderSizePixel = 0
    dim.ZIndex = 1
    dim.Parent = gui

    local center = Instance.new("Frame")
    center.Name = "Center"
    center.AnchorPoint = Vector2.new(0.5, 0.5)
    center.Position = UDim2.fromScale(0.5, 0.5)
    center.Size = UDim2.fromOffset(560, 200)
    center.BackgroundTransparency = 1
    center.ZIndex = 10
    center.Parent = gui

    local function makeLine(y)
        local line = Instance.new("Frame")
        line.AnchorPoint = Vector2.new(0.5, 0.5)
        line.Position = UDim2.new(0.5, 0, y, 0)
        line.Size = UDim2.fromOffset(0, 1)
        line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        line.BackgroundTransparency = 0.15
        line.BorderSizePixel = 0
        line.ZIndex = 11
        line.Parent = center
        return line
    end
    local lineTop = makeLine(0.18)
    local lineBot = makeLine(0.82)

    local tagTop = Instance.new("TextLabel")
    tagTop.AnchorPoint = Vector2.new(0.5, 0.5)
    tagTop.Position = UDim2.new(0.5, 0, 0.28, 0)
    tagTop.Size = UDim2.new(1, 0, 0, 22)
    tagTop.BackgroundTransparency = 1
    tagTop.Text = "VEXA DUELS"
    tagTop.Font = Enum.Font.GothamMedium
    tagTop.TextSize = 15
    tagTop.TextColor3 = Color3.fromRGB(200, 200, 210)
    tagTop.TextTransparency = 1
    tagTop.ZIndex = 12
    tagTop.Parent = center

    local function chromeLayer(name, ox, oy, col, strokeCol, z)
        local t = Instance.new("TextLabel")
        t.Name = name
        t.AnchorPoint = Vector2.new(0.5, 0.5)
        t.Position = UDim2.new(0.5, ox, 0.50, oy)
        t.Size = UDim2.new(1, 0, 0, 90)
        t.BackgroundTransparency = 1
        t.Text = ""
        t.Font = Enum.Font.GothamBlack
        t.TextSize = 72
        t.TextColor3 = col
        t.TextTransparency = 0
        t.TextStrokeColor3 = strokeCol
        t.TextStrokeTransparency = 0.25
        t.ZIndex = z
        t.Parent = center
        local g = Instance.new("UIGradient")
        g.Rotation = 90
        g.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.28, Color3.fromRGB(200, 205, 215)),
            ColorSequenceKeypoint.new(0.55, Color3.fromRGB(130, 138, 150)),
            ColorSequenceKeypoint.new(0.78, Color3.fromRGB(230, 233, 240)),
            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(170, 175, 185)),
        })
        g.Parent = t
        return t
    end
    local shadow = chromeLayer("Shadow", 2, 3, Color3.fromRGB(10, 10, 14), Color3.fromRGB(0, 0, 0), 12)
    local mid = chromeLayer("Mid", 1, 1, Color3.fromRGB(100, 105, 115), Color3.fromRGB(30, 32, 40), 13)
    local main = chromeLayer("Main", 0, 0, Color3.fromRGB(240, 242, 248), Color3.fromRGB(50, 55, 65), 14)

    local tagBot = Instance.new("TextLabel")
    tagBot.AnchorPoint = Vector2.new(0.5, 0.5)
    tagBot.Position = UDim2.new(0.5, 0, 0.72, 0)
    tagBot.Size = UDim2.new(1, 0, 0, 22)
    tagBot.BackgroundTransparency = 1
    tagBot.Text = "VEXA DUELS"
    tagBot.Font = Enum.Font.GothamMedium
    tagBot.TextSize = 15
    tagBot.TextColor3 = Color3.fromRGB(200, 200, 210)
    tagBot.TextTransparency = 1
    tagBot.ZIndex = 12
    tagBot.Parent = center

    local introSound = Instance.new("Sound")
    introSound.Name = "VexaIntroSound"
    introSound.Volume = 0.85
    introSound.Looped = false
    introSound.Parent = SoundService
    task.spawn(function()
        pcall(function()
            local url = "https://files.catbox.moe/2eysnf.mp3"
            local path = "VexaIntro_Track.mp3"
            local asset = getcustomasset or getsynasset
            if type(asset) == "function" and type(writefile) == "function" then
                local need = true
                if type(isfile) == "function" and isfile(path) then need = false end
                if need then
                    local body = game:HttpGet(url)
                    if type(body) == "string" and #body > 100 then
                        writefile(path, body)
                    end
                end
                local id = asset(path)
                if id and id ~= "" then
                    introSound.SoundId = id
                    if introSound.Parent then introSound:Play() end
                    return
                end
            end
            introSound.SoundId = "rbxassetid://9061661573"
            if introSound.Parent then introSound:Play() end
        end)
    end)

    local function tw(obj, info, props)
        local t = TweenService:Create(obj, info, props)
        t:Play()
        return t
    end

    local function runIntro()
        local tiDim = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local tiLine = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local tiFade = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        tw(dim, tiDim, { BackgroundTransparency = 0.3 })
        task.wait(0.35)

        local full = "V e x a"
        for i = 1, #full do
            local typed = string.sub(full, 1, i)
            shadow.Text = typed
            mid.Text = typed
            main.Text = typed
            task.wait(0.12)
        end

        task.wait(0.12)
        tw(lineTop, tiLine, { Size = UDim2.fromOffset(320, 1) })
        tw(lineBot, tiLine, { Size = UDim2.fromOffset(320, 1) })
        tw(tagTop, tiFade, { TextTransparency = 0.1 })
        tw(tagBot, tiFade, { TextTransparency = 0.1 })

        task.wait(1.9)

        local tiOut = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tw(dim, tiOut, { BackgroundTransparency = 1 })
        for _, o in ipairs({ shadow, mid, main, tagTop, tagBot }) do
            tw(o, tiOut, { TextTransparency = 1, TextStrokeTransparency = 1 })
        end
        tw(lineTop, tiOut, { BackgroundTransparency = 1 })
        tw(lineBot, tiOut, { BackgroundTransparency = 1 })
        pcall(function() tw(introSound, TweenInfo.new(0.4), { Volume = 0 }) end)
        task.wait(0.55)
        pcall(function() introSound:Stop() end)
        pcall(function() introSound:Destroy() end)
        pcall(function() gui:Destroy() end)
        _G.__VexaIntroDone = true
    end

    -- non-blocking so script continues loading UI
    task.spawn(runIntro)
end

-- VEXA DUELS — GAME LOCK + SINGLE-RUN GUARD
-- Only the official Steal a Brainrot experience (Universe ID below).
-- Silent exit on every other experience; no UI/logo is created there.
-- ============================================================
local MOON_ALLOWED_UNIVERSE_ID = 7709344486
local moonEnv = (type(getgenv) == "function" and getgenv()) or _G
local moonGameOk, moonUniverseId = true, MOON_ALLOWED_UNIVERSE_ID
moonEnv.__MOON_HUB_V219_STARTED = true
print("[Vexa Duels] loading...")

-- VEXA menu background presets
_G.VexaMenuBgList = {
    "rbxassetid://105126916213037", -- 1 current
    "rbxassetid://136664544601941", -- 2
    "rbxassetid://89499759247013",  -- 3
}
_G.VexaMenuBgIndex = 1
function applyVexaMenuBackground(idx)
    idx = tonumber(idx) or 1
    if idx < 1 then idx = 1 end
    if idx > 3 then idx = 3 end
    _G.VexaMenuBgIndex = idx
    local id = _G.VexaMenuBgList[idx]
    pcall(function()
        local gui = _G.VexaDuelsGui or _G.RivalHubGui
        -- search Background image labels named Background
        local roots = {}
        pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
        pcall(function()
            local lp = game:GetService("Players").LocalPlayer
            if lp then table.insert(roots, lp:FindFirstChild("PlayerGui")) end
        end)
        for _, root in ipairs(roots) do
            if root then
                for _, obj in ipairs(root:GetDescendants()) do
                    if obj:IsA("ImageLabel") and (obj.Name == "Background" or obj.Name == "Background1" or obj.Name == "bgImage") then
                        obj.Image = id
                        obj.ImageTransparency = 0.05
                        obj.Visible = true
                    end
                end
            end
        end
        if _G._vexaBgImageRef and _G._vexaBgImageRef.Parent then
            _G._vexaBgImageRef.Image = id
            _G._vexaBgImageRef.Visible = true
            _G._vexaBgImageRef.ImageTransparency = 0.05
        end
    end)
    if _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
end
_G.applyVexaMenuBackground = applyVexaMenuBackground


-- VEXA menu click sound (from NXZ)
function playVexaMenuSound()
    pcall(function()
        local parent = game:GetService("SoundService")
        local s = Instance.new("Sound")
        s.SoundId = "rbxassetid://15293826982"
        s.Volume = 0.4
        s.Parent = parent
        s:Play()
        task.delay(0.03, function()
            pcall(function()
                local s2 = Instance.new("Sound")
                s2.SoundId = "rbxassetid://9125397624"
                s2.Volume = 0.25
                s2.Parent = parent
                s2:Play()
                task.delay(1, function() pcall(function() s:Destroy() s2:Destroy() end) end)
            end)
        end)
        task.delay(1.2, function() pcall(function() s:Destroy() end) end)
    end)
end
_G.playVexaMenuSound = playVexaMenuSound

-- [VEXA DUELS signature 1/3] ownership marker (kept as char codes so a text search-and-replace misses it)
do
    local sig, name = {77,79,79,78,32,72,85,66}, ""
    for _, b in ipairs(sig) do name = name .. string.char(b) end
    moonEnv.MOON_HUB_SIGNATURE = name
    moonEnv.MoonHubWhoAmI = function() return name .. " (Moon_v230)" end
end

-- [VEXA DUELS] Spin-safe aim offset: when an enemy is spin-botting, its facing direction
-- (LookVector) rotates every frame. Aimbots that add that vector to the aim point end up
-- circling with the enemy. This helper detects the spin from the enemy's yaw rate and then
-- returns a stable offset (movement direction, or zero) so the aimbot keeps a normal path.
do
    local _spinData = setmetatable({}, { __mode = "k" })
    local SPIN_RATE = 9          -- rad/s of yaw change that counts as "spinning"
    local SPIN_HOLD = 0.35       -- keep "spinning" state this long after the last fast frame
    function _G.MoonIsTargetSpinning(part)
        if typeof(part) ~= "Instance" then return false end
        local look = part.CFrame.LookVector
        local flat = Vector3.new(look.X, 0, look.Z)
        if flat.Magnitude < 0.05 then flat = Vector3.new(look.X, 0, look.Z + 1e-3) end
        flat = flat.Unit
        local now = os.clock()
        local d = _spinData[part]
        if not d then
            _spinData[part] = { dir = flat, t = now, spinUntil = 0 }
            return false
        end
        local dt = now - d.t
        if dt > 1e-4 then
            local dot = math.clamp(d.dir:Dot(flat), -1, 1)
            local rate = math.acos(dot) / dt
            local angV = 0
            pcall(function() angV = part.AssemblyAngularVelocity.Y end)
            if rate >= SPIN_RATE or math.abs(angV) >= SPIN_RATE then
                d.spinUntil = now + SPIN_HOLD
            end
            d.dir, d.t = flat, now
        end
        return now < d.spinUntil
    end
    -- scale = how far in front of the enemy to aim (same value the old code used)
    function _G.MoonSafeFacingOffset(part, scale)
        scale = scale or 1
        -- The aim point NEVER depends on the enemy's rotation (spinning, turning or
        -- circling): only on where the enemy is really moving. So the aimbot keeps its
        -- natural angle and does not swing around with the opponent in any aimbot mode.
        local v = part.AssemblyLinearVelocity
        local hv = Vector3.new(v.X, 0, v.Z)
        if hv.Magnitude > 1 then return hv.Unit * scale end
        return Vector3.zero
    end
end

-- ============================================================
-- VEXA DUELS — full rights | Moon No Top Intro ported
-- ============================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local TweenService = TS
local Lighting = game:GetService("Lighting")
local HS = game:GetService("HttpService")
-- Holding a brainrot (game sets "Stealing" attribute on the player while carrying)
function _G.MoonIsHoldingBrainrot()
    local lp = game:GetService("Players").LocalPlayer
    if not lp then return false end
    if lp:GetAttribute("Stealing") == true then return true end
    local ch = lp.Character
    if ch and ch:GetAttribute("Stealing") == true then return true end
    return false
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local SoundService = game:GetService("SoundService")
local UserInputService = UIS

local LP = Players.LocalPlayer

-- Fast local cache check: avoid decoding/writing the embedded intro media
-- again on every script execution.
local function moonLocalFileExists(path)
    if type(isfile) == "function" then
        local ok, exists = pcall(isfile, path)
        if ok then return exists == true end
    end
    if type(readfile) == "function" then
        local ok, data = pcall(readfile, path)
        return ok and type(data) == "string" and #data > 0
    end
    return false
end

-- ============================================================
-- VEXA DUELS AUTO SAVE — REAL FILE SAVE (writefile / readfile)
-- Saves every switch, input box, selector, size, keybind, speed mode,
-- tab, menu open/closed and the position of the main menu, the steal
-- bar and every mobile button. Restores all of it on the next run.
-- ============================================================
do
    local HttpService = game:GetService("HttpService")
    local function executorApi(name)
        local envs = {}
        pcall(function() if type(getfenv) == "function" then table.insert(envs, getfenv(0)) end end)
        pcall(function() if type(getgenv) == "function" then table.insert(envs, getgenv()) end end)
        table.insert(envs, _G)
        pcall(function() if type(syn) == "table" then table.insert(envs, syn) end end)
        pcall(function() if type(getrenv) == "function" then table.insert(envs, getrenv()) end end)
        for _, env in ipairs(envs) do
            if type(env) == "table" then
                local value
                pcall(function() value = env[name] end)
                if type(value) == "function" then return value end
            end
        end
        return nil
    end
    local MS = {}
    MS._readfile = executorApi("readfile")
    MS._writefile = executorApi("writefile")
    MS._isfile = executorApi("isfile")
    MS._makefolder = executorApi("makefolder")
    MS._isfolder = executorApi("isfolder")
    MS._delfile = executorApi("delfile")
    _G.MoonSaveGen = (tonumber(_G.MoonSaveGen) or 0) + 1
    MS.gen = _G.MoonSaveGen
    MS.Folder = "VexaDuels"
    MS.FileInFolder = "VexaDuels/VexaDuels_AutoSave.json"
    MS.FileRoot = "VexaDuels_AutoSave.json"
    MS.items = {}
    MS.order = {}
    MS.data = nil
    MS.ready = false
    MS.restoring = false
    MS.lastSig = nil
    MS.canFile = type(MS._writefile) == "function" and type(MS._readfile) == "function"
    _G.MoonSave = MS
    _G.MoonSaveRefs = { hidePainters = {}, tabSelect = {} }

    -- Alias used across features (TP Ragdoll, Anti Lag, aimbot versions...)
    function scheduleRivalHubSave()
        if MS and MS.markDirty then
            MS.markDirty()
        elseif _G.MoonSave and _G.MoonSave.markDirty then
            _G.MoonSave.markDirty()
        end
    end
    _G.scheduleRivalHubSave = scheduleRivalHubSave


    local function isFiniteNumber(n)
        return type(n) == "number" and n == n and n ~= math.huge and n ~= -math.huge
    end

    local function clean(v, depth)
        depth = depth or 0
        local t = type(v)
        if t == "boolean" or t == "string" then return v end
        if t == "number" then return isFiniteNumber(v) and v or nil end
        if t == "table" and depth < 4 then
            local out = {}
            for k, val in pairs(v) do
                if type(k) == "string" or type(k) == "number" then
                    local c = clean(val, depth + 1)
                    if c ~= nil then out[tostring(k)] = c end
                end
            end
            return out
        end
        if typeof and typeof(v) == "UDim2" then
            return { xs = v.X.Scale, xo = v.X.Offset, ys = v.Y.Scale, yo = v.Y.Offset }
        end
        return nil
    end
    MS.clean = clean

    -- deterministic signature (so we only write when something really changed)
    local function sig(v)
        local t = type(v)
        if t ~= "table" then return t:sub(1, 1) .. tostring(v) end
        local keys = {}
        for k in pairs(v) do table.insert(keys, tostring(k)) end
        table.sort(keys)
        local parts = {}
        for _, k in ipairs(keys) do
            table.insert(parts, k .. "=" .. sig(v[k]))
        end
        return "{" .. table.concat(parts, ",") .. "}"
    end
    MS.sig = sig

    local function fileExists(path)
        if MS._isfile then
            local ok, r = pcall(MS._isfile, path)
            if ok then return r == true end
        end
        if not MS._readfile then return false end
        local ok, raw = pcall(MS._readfile, path)
        return ok and type(raw) == "string" and #raw > 0
    end

    local function ensureFolder()
        if not MS._makefolder then return false end
        local ok = pcall(function()
            if MS._isfolder then
                local exists, result = pcall(MS._isfolder, MS.Folder)
                if exists and result == true then return end
            end
            MS._makefolder(MS.Folder)
        end)
        if ok and MS._isfolder then
            local ok2, result = pcall(MS._isfolder, MS.Folder)
            if ok2 then return result == true end
        end
        return ok
    end

    function MS.readRaw()
        if MS.canFile then
            -- Compare both save locations by timestamp AND sequence. os.time() has
            -- one-second precision, so timestamp-only comparison could select an
            -- older file when two saves happened in the same second.
            local best, bestAt, bestSeq = nil, -1, -1
            for _, path in ipairs({ MS.FileInFolder, MS.FileRoot }) do
                if fileExists(path) then
                    local ok, raw = pcall(MS._readfile, path)
                    if ok and type(raw) == "string" and #raw > 2 then
                        local at = tonumber(raw:match('"savedAt"%s*:%s*(%d+)')) or 0
                        local seq = tonumber(raw:match('"saveSeq"%s*:%s*(%d+)')) or 0
                        if at > bestAt or (at == bestAt and seq > bestSeq) then
                            best, bestAt, bestSeq = raw, at, seq
                        end
                    end
                end
            end
            if best then return best end
        end
        if type(_G.MoonSaveMemory) == "string" then return _G.MoonSaveMemory end
        return nil
    end

    function MS.load()
        local raw = MS.readRaw()
        if not raw then MS.data = nil return nil end
        local ok, decoded = pcall(function() return HttpService:JSONDecode(raw) end)
        if ok and type(decoded) == "table" and type(decoded.values) == "table" then
            MS.data = decoded
            MS._saveSeq = tonumber(decoded.saveSeq) or 0
            return decoded
        end
        warn("[Vexa Duels Save] save file is damaged, starting fresh")
        MS.data = nil
        return nil
    end

    function MS.get(key)
        return MS.data and MS.data.values and MS.data.values[key]
    end

    function MS.write(tbl)
        local ok, json = pcall(function() return HttpService:JSONEncode(tbl) end)
        if not ok or type(json) ~= "string" then return false end
        _G.MoonSaveMemory = json -- session backup (works even without writefile)
        if not MS.canFile then return true end

        -- Keep both supported locations synchronized. Previously only one path
        -- was written; if that write failed, an older copy with the same os.time()
        -- value could win on the next launch and silently roll settings backwards.
        local paths = {}
        if ensureFolder() then table.insert(paths, MS.FileInFolder) end
        table.insert(paths, MS.FileRoot)
        local wroteAtLeastOne = false
        local lastErr = nil
        for _, path in ipairs(paths) do
            local okW, err = pcall(MS._writefile, path, json)
            if okW then
                local verified = true
                if MS._readfile then
                    local okR, check = pcall(MS._readfile, path)
                    verified = okR and type(check) == "string" and check == json
                end
                if verified then
                    wroteAtLeastOne = true
                else
                    lastErr = "verification failed for " .. path
                end
            else
                lastErr = err
            end
        end
        if not wroteAtLeastOne then
            warn("[Vexa Duels Save] writefile failed: " .. tostring(lastErr))
            return false
        end
        return true
    end

    function MS.register(key, getter, setter, prio)
        if type(key) ~= "string" or type(getter) ~= "function" then return end
        if MS.items[key] == nil then table.insert(MS.order, key) end
        local okD, def = pcall(getter)
        local defClean = nil
        if okD then defClean = clean(def) end
        MS.items[key] = { get = getter, set = setter, prio = prio or 50, default = defClean }
    end

    function MS.snapshot()
        local values = {}
        -- keep saved keys that were not registered this run (never lose data)
        if MS.data and type(MS.data.values) == "table" then
            for k, v in pairs(MS.data.values) do values[k] = v end
        end
        for _, key in ipairs(MS.order) do
            local it = MS.items[key]
            local ok, v = pcall(it.get)
            if ok then
                local c = clean(v)
                if c ~= nil then values[key] = c end
            end
        end
        return { version = 1, values = values }
    end

    function MS.saveNow(force)
        if not MS.ready or MS.restoring then return false end
        if _G.MoonSave ~= MS then return false end
        -- Skip heavy snapshot when nothing is marked dirty (Android FPS)
        if not force and MS._dirty ~= true and MS.lastSig ~= nil then
            return true
        end
        local snap = MS.snapshot()
        local s = sig(snap.values)
        if not force and s == MS.lastSig then
            MS._dirty = false
            return true
        end
        snap.savedAt = os.time()
        snap.saveSeq = (tonumber(MS._saveSeq) or 0) + 1
        if MS.write(snap) then
            MS._saveSeq = snap.saveSeq
            MS.lastSig = s
            MS.data = snap
            MS._dirty = false
            return true
        end
        return false
    end

    function MS.markDirty()
        if not MS.ready or MS.restoring then return end
        -- During a full reset, defer all intermediate writes. resetAll()
        -- performs one verified save after every factory default is applied.
        if MS._resettingAll then
            MS._dirty = true
            return
        end
        MS._dirty = true
        if MS._flushQueued then return end
        MS._flushQueued = true
        task.delay(0.25, function()
            MS._flushQueued = false
            if _G.MoonSave == MS and MS.ready and not MS.restoring and MS._dirty then
                local ok, saved = pcall(MS.saveNow)
                if not ok or saved ~= true then MS._dirty = true end
            end
        end)
    end

    function MS.restore()
        if not (MS.data and type(MS.data.values) == "table") then return 0 end
        MS.restoring = true
        local list = {}
        for _, key in ipairs(MS.order) do
            local it = MS.items[key]
            if it.set and MS.data.values[key] ~= nil then
                table.insert(list, { key = key, it = it })
            end
        end
        table.sort(list, function(a, b)
            if a.it.prio == b.it.prio then return a.key < b.key end
            return a.it.prio < b.it.prio
        end)
        local applied = 0
        -- Fast restore (old script style) with light frame breathing
        for i, e in ipairs(list) do
            local ok, err = pcall(e.it.set, MS.data.values[e.key])
            if ok then applied = applied + 1
            else warn("[Vexa Duels Save] restore '" .. e.key .. "': " .. tostring(err)) end
            if i % 8 == 0 then
                task.wait()
            end
        end
        MS.restoring = false
        return applied
    end

    function MS.clear()
        MS.data = nil
        MS.lastSig = nil
        MS._saveSeq = 0
        _G.MoonSaveMemory = nil
        if MS.canFile and MS._delfile then
            pcall(MS._delfile, MS.FileInFolder)
            pcall(MS._delfile, MS.FileRoot)
        end
    end

    MS.load()
    -- Instant Reset is permanently V1 now; discard obsolete V2 selection from old saves.
    if MS.data and type(MS.data.values) == "table" and MS.data.values["V:Instant Reset Method"] ~= nil then
        MS.data.values["V:Instant Reset Method"] = nil
        MS._dirty = true
    end
    _G.AmbitiousInstantResetVersion = 1
    if not MS.canFile then
        warn("[Vexa Duels Save] this executor has no writefile/readfile: settings are kept only until you leave the game")
    end

    -- things that must be known before the GUI is built
    -- (Skip Intro is read below from its own small file, see MoonSkipIntro)
    _G._MoonHubPendingConfig = _G._MoonHubPendingConfig or {}
    _G._MoonHubPendingConfig.Loaded = nil
    _G._MoonHubPendingConfig.Toggles = _G._MoonHubPendingConfig.Toggles or {}
    _G._MoonHubPendingConfig.Toggles["Anti Lag"] = MS.get("T:Anti Lag") == true
    local _alMode = MS.get("V:Anti Lag Mode")
    if type(_alMode) == "string" and _alMode ~= "" then
        _G._MoonHubPendingConfig.AntiLagMode = _alMode
        _G.MoonHubAntiLagMode = _alMode
    end
end

-- Skip Intro (default OFF; the original intro plays unless the user enables Skip Intro).
-- OFF = play the complete 6-second intro. ON = skip the intro and start the script immediately.
-- The user's choice is saved separately and respected on future runs.
MoonSkipIntro = {
    files = { "MoonHub/MoonHub_SkipIntro.txt", "MoonHub_SkipIntro.txt" },
}
function MoonSkipIntro.read()
    if type(readfile) ~= "function" then return nil end
    for _, path in ipairs(MoonSkipIntro.files) do
        local okE, exists = true, true
        if type(isfile) == "function" then okE, exists = pcall(isfile, path) end
        if okE and exists then
            local ok, raw = pcall(readfile, path)
            if ok and type(raw) == "string" then
                raw = raw:lower():gsub("%s", "")
                if raw == "1" or raw == "true" or raw == "on" then return true end
                if raw == "0" or raw == "false" or raw == "off" then return false end
            end
        end
    end
    return nil
end
function MoonSkipIntro.write(on)
    if type(writefile) ~= "function" then return end
    pcall(function()
        if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("MoonHub") then
            makefolder("MoonHub")
        end
    end)
    for _, path in ipairs(MoonSkipIntro.files) do
        pcall(writefile, path, on and "1" or "0")
    end
end

local _moonSkipIntroFromFile = MoonSkipIntro.read()
if _moonSkipIntroFromFile ~= nil then
    _G.RivalHubSkipIntro = _moonSkipIntroFromFile
else
    local _moonLegacySkip = _G.MoonSave and _G.MoonSave.get and _G.MoonSave.get("T:Skip Intro")
    _G.RivalHubSkipIntro = (_moonLegacySkip == true)
end

-- One-time restoration after the temporary fast-start build:
-- clear its forced-ON value, restore the original intro as the default,
-- and then leave the toggle fully user-controlled on later runs.
local _moonIntroRestoreDone = false
if type(readfile) == "function" then
    local _ok, _value = pcall(readfile, "MoonHub_IntroRestore_v214.txt")
    _moonIntroRestoreDone = _ok and tostring(_value):gsub("%s", "") == "1"
end
if not _moonIntroRestoreDone then
    _G.RivalHubSkipIntro = false
    pcall(function() MoonSkipIntro.write(true) end)

    -- Also clear the old saved toggle so it cannot turn Skip Intro back ON.
    local _save = _G.MoonSave
    if _save and _save.data and type(_save.data.values) == "table" then
        _save.data.values["T:Skip Intro"] = false
        _save.data.savedAt = os.time()
        if type(_save.write) == "function" then
            pcall(_save.write, _save.data)
        end
    end

    if type(writefile) == "function" then
        pcall(writefile, "MoonHub_IntroRestore_v214.txt", "1")
    end
end

_G.RivalHubSkipIntro = (_G.RivalHubSkipIntro == true)
skipIntroEnabled = (_G.RivalHubSkipIntro == true)

local function _rivalSaveSkipIntroFlag(on)
    on = on == true
    skipIntroEnabled = on
    _G.RivalHubSkipIntro = on
    _G._MoonHubPendingConfig = _G._MoonHubPendingConfig or {}
    _G._MoonHubPendingConfig.Toggles = _G._MoonHubPendingConfig.Toggles or {}
    _G._MoonHubPendingConfig.Toggles["_hidden_Skip"] = on
    MoonSkipIntro.write(on)
    -- turned ON while the intro is still playing: close it right now
    if on and type(_G.MoonHubFinishIntro) == "function" then pcall(_G.MoonHubFinishIntro) end
end

-- Bridge Moon intro skip flag
_G._MoonHubPendingConfig = _G._MoonHubPendingConfig or {}
_G._MoonHubPendingConfig.Toggles = _G._MoonHubPendingConfig.Toggles or {}
_G._MoonHubPendingConfig.Toggles["_hidden_Skip"] = (skipIntroEnabled == true)

-- Clean old intro GUIs
pcall(function()
    local cg = CoreGui
    for _, n in ipairs({"MoonNoTopIntro", "MoonHubYassinIntro", "M4LWARE_Intro", "AmbitiousHubIntro"}) do
        local o = cg:FindFirstChild(n)
        if o then o:Destroy() end
    end
end)
pcall(function()
    local pg = LP and LP:FindFirstChild("PlayerGui")
    if pg then
        for _, n in ipairs({"MoonNoTopIntro", "MoonHubYassinIntro", "M4LWARE_Intro", "AmbitiousHubIntro"}) do
            local o = pg:FindFirstChild(n)
            if o then o:Destroy() end
        end
    end
end)

-- Dummy gui parent for intro (Moon intro parents to gui.Parent)
local _introParentGui = Instance.new("ScreenGui")
_introParentGui.Name = "MoonHubIntroHost"
_introParentGui.ResetOnSpawn = false
_introParentGui.IgnoreGuiInset = true
_introParentGui.DisplayOrder = 999998
pcall(function() _introParentGui.Parent = CoreGui end)
if not _introParentGui.Parent and LP then
    pcall(function() _introParentGui.Parent = LP:WaitForChild("PlayerGui") end)
end
local gui = _introParentGui
if skipIntroEnabled == true then _G.MoonNoTopIntroDone = true end

-- ============================================================
-- VEXA DUELS INTRO (old bouncing intro REMOVED — was overlapping Vest-style intro)
_G.MoonNoTopIntroDone = true
_G.VexaDuelsIntroDone = true
_G.MoonHubFinishIntro = function() end
_G.VexaDuelsFinishIntro = function() end


if _G.RivalHubRunning then
    warn("[Vexa Duels] Instancia previa detectada. Se recomienda rejoin si hay comportamiento errático.")
end
_G.RivalHubRunning = false
_G.__RivalHubMainOriginalPos = nil

local LP = Players.LocalPlayer

if not LP then
    local _lpConn
    _lpConn = Players.PlayerAdded:Connect(function(p) LP = p end)
    local _t0 = tick()
    while not LP and tick() - _t0 < 15 do task.wait(0.1) end
    if _lpConn then _lpConn:Disconnect() end
end
if not LP then
    warn("[Vexa Duels] LocalPlayer no disponible en 15s. Abortando.")
    return
end

local pgui = LP:WaitForChild("PlayerGui", 20)
if not pgui then
    warn("[Vexa Duels] PlayerGui no cargó en 20s. Abortando.")
    return
end

local camera = Workspace.CurrentCamera

_G.RivalHubRunning = true
_G.RivalHubSession = (_G.RivalHubSession or 0) + 1
local _mySession = _G.RivalHubSession

local RIVALHUB_LANGUAGE = "en"

local RIVALHUB_TRANSLATIONS = {
    es = { ["RESET ALL SETTINGS"]="RESTABLECER TODO", ["SETTINGS RESET"]="AJUSTES RESTABLECIDOS", ["CONFIRM?"]="¿CONFIRMAR?", ["ERROR"]="ERROR", ["RESET"]="RESTABLECER", ["Keybinds"]="TECLAS", ["Carry Mode"]="MODO CARGAR", ["Lagger Mode"]="MODO LAG", ["Auto Left"]="AUTO IZQUIERDA", ["Auto Right"]="AUTO DERECHA", ["Auto Bat"]="AUTO BATE", ["TP Down"]="TP ABAJO", ["Drop Brainrot"]="SOLTAR BRAINROT", ["Hide GUI"]="OCULTAR MENÚ", ["Normal Speed"]="VELOCIDAD NORMAL", ["Carry Speed"]="VELOCIDAD CARGAR", ["Current Mode"]="MODO ACTUAL", ["ACTIVATE"]="ACTIVAR" },
    pt = { ["RESET ALL SETTINGS"]="REDEFINIR TUDO", ["SETTINGS RESET"]="CONFIGURAÇÕES REDEFINIDAS", ["CONFIRM?"]="CONFIRMAR?", ["ERROR"]="ERRO", ["RESET"]="REDEFINIR", ["Keybinds"]="TECLAS", ["Carry Mode"]="MODO CARREGAR", ["Auto Left"]="AUTO ESQUERDA", ["Auto Right"]="AUTO DIREITA", ["Hide GUI"]="OCULTAR MENU", ["Normal Speed"]="VELOCIDADE NORMAL", ["Carry Speed"]="VELOCIDADE CARREGAR", ["ACTIVATE"]="ATIVAR" },
    fr = { ["RESET ALL SETTINGS"]="RÉINITIALISER", ["SETTINGS RESET"]="PARAMÈTRES RÉINITIALISÉS", ["CONFIRM?"]="CONFIRMER ?", ["ERROR"]="ERREUR", ["RESET"]="RÉINITIALISER", ["Keybinds"]="RACCOURCIS", ["Carry Mode"]="MODE PORTER", ["Auto Left"]="AUTO GAUCHE", ["Auto Right"]="AUTO DROITE", ["Hide GUI"]="MASQUER LE MENU", ["Normal Speed"]="VITESSE NORMALE", ["Carry Speed"]="VITESSE PORTER", ["ACTIVATE"]="ACTIVER" },
    de = { ["RESET ALL SETTINGS"]="ALLES ZURÜCKSETZEN", ["SETTINGS RESET"]="EINSTELLUNGEN ZURÜCKGESETZT", ["CONFIRM?"]="BESTÄTIGEN?", ["ERROR"]="FEHLER", ["RESET"]="ZURÜCKSETZEN", ["Keybinds"]="TASTEN", ["Carry Mode"]="TRAGEMODUS", ["Auto Left"]="AUTO LINKS", ["Auto Right"]="AUTO RECHTS", ["Hide GUI"]="MENÜ AUSBLENDEN", ["Normal Speed"]="NORMALE GESCHWINDIGKEIT", ["Carry Speed"]="TRAGEGESCHWINDIGKEIT", ["ACTIVATE"]="AKTIVIEREN" },
}

local function localizeRivalHubInterface(root)
    local dictionary = RIVALHUB_TRANSLATIONS[RIVALHUB_LANGUAGE]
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
    local dictionary = RIVALHUB_TRANSLATIONS[RIVALHUB_LANGUAGE]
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
LAGGER_SPEED = 45
LAGGER_CARRY_SPEED = 15
MEDUSA_COOLDOWN = 25
BAT_AIMBOT_SPEED = 58
BYPASS_AIMBOT_SPEED = 58   -- same default as the normal aimbot (one shared Aimbot Speed)
local State = {
    bypassBatEnabled = false,
    bypassBatSpeed = BYPASS_AIMBOT_SPEED,
}
BAT_V2_HIT_DIST = 4.5
_isDraggingButton = false

floatingButtonScale = 1
mobileButtonStyle = "Rounded"
_floatingUIScales = {}

TPBatState = TPBatState or {
    enabled = false,
    connection = nil,
    hitCooldown = false,
    antiDieConnections = {},
}
TPBatState.enabled = false

local COLOR_THEMES = {
    ["Gray"] = Color3.fromRGB(255, 255, 255),
    ["White"] = Color3.fromRGB(255, 255, 255),
}

RIVAL_TITLE_THEMES = {
    ["Blue"]  = { top = Color3.fromRGB(60, 130, 255),  bottom = Color3.fromRGB(210, 220, 235) },
    ["Red"]   = { top = Color3.fromRGB(255, 70, 70),   bottom = Color3.fromRGB(215, 215, 215) },
    ["Green"] = { top = Color3.fromRGB(50, 220, 110),  bottom = Color3.fromRGB(200, 240, 210) },
    ["Black"] = { top = Color3.fromRGB(35, 35, 40),    bottom = Color3.fromRGB(115, 115, 125) },
    ["Gray"]  = { top = Color3.fromRGB(200, 200, 200), bottom = Color3.fromRGB(120, 120, 130) },
}
currentRivalTitleTheme = "Blue"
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
end

currentColorTheme = "Gray"
selectedColor = Color3.fromRGB(255, 255, 255)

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
    -- save removed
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
        progressFill.BackgroundColor3 = color
        local grad = progressFill:FindFirstChildOfClass("UIGradient")
        if grad then
            grad.Color = rivalHubGradient(color)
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

        pbFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    end

    if _uicStroke then _uicStroke.Color = color end
    if _uicAvatarStroke then _uicAvatarStroke.Color = color end
    if _uicHandle then _uicHandle.TextColor3 = color end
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
                    local blue = Color3.fromRGB(85, 170, 255)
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
    if gui then searchAndUpdateText(gui) end
    -- Vexa Duels tab colors (fixed — not theme-driven)
    for _, tab in ipairs(tabButtons or {}) do
        local isActive = tab:GetAttribute("MoonTabActive") == true
        if isActive then
            tab.TextColor3 = Color3.fromRGB(255, 255, 255)
            tab.BackgroundColor3 = Color3.fromRGB(40, 180, 90)
            tab.BackgroundTransparency = 0
        else
            tab.TextColor3 = Color3.fromRGB(170, 150, 255)
            tab.BackgroundColor3 = Color3.fromRGB(22, 20, 34)
            tab.BackgroundTransparency = 0.35
        end
        local s = tab:FindFirstChild("TabStroke")
        if s then
            s.Color = Color3.fromRGB(90, 70, 200)
            s.Transparency = isActive and 0.25 or 0.55
        end
    end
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

local _originalAppearance = _G.__MoonOriginalAppearance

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
    _G.__MoonOriginalAppearance = data
end

local function clearPreviousOutfitAssets(char)
    if not char then return end
    do
        local headForFace = char:FindFirstChild("Head")
        local f = headForFace and headForFace:FindFirstChild("face")
        if f then
            local otr = f:GetAttribute("RivalHubOriginalFaceTransparency")
            if otr ~= nil then
                pcall(function() f.Transparency = otr end)
                f:SetAttribute("RivalHubOriginalFaceTransparency", nil)
            end
        end
    end
    for _, child in ipairs(char:GetChildren()) do
        if child.Name:sub(1, #TAG) == TAG
        or child.Name == "AuFfitAccessory"
        or child.Name == "BubbleSkinChanger_Hair"
        or child.Name == "BubbleSkinChanger_Hat"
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

-- ============================================================
-- VEXA DUELS shirt print: clean, centered chest logo on EVERY outfit / skin
-- Uses a SurfaceGui on the front of the torso, so it works with different
-- shirt textures without replacing the player's shirt or pants.
-- ============================================================
function addMoonHubPrint(char)
    if not char then return end

    -- Remove the previous print first (prevents duplicates when switching skins).
    for _, d in ipairs(char:GetDescendants()) do
        if d.Name == TAG .. "logo" then
            pcall(function() d:Destroy() end)
        end
    end

    local torso = char:FindFirstChild("UpperTorso")
        or char:FindFirstChild("Torso")
        or char:FindFirstChild("LowerTorso")
    if not torso or not torso:IsA("BasePart") then return end

    local printGui = Instance.new("SurfaceGui")
    printGui.Name = TAG .. "logo"
    printGui.Adornee = torso
    printGui.Face = Enum.NormalId.Front
    printGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize

    -- Match the canvas aspect ratio to the actual torso face.  This avoids
    -- shrinking or stretching the wordmark on different avatar body types.
    local canvasWidth = math.max(200, math.floor(torso.Size.X * 200))
    local canvasHeight = math.max(200, math.floor(torso.Size.Y * 200))
    printGui.CanvasSize = Vector2.new(canvasWidth, canvasHeight)
    printGui.LightInfluence = 0
    printGui.AlwaysOnTop = true
    printGui.ZOffset = 2
    printGui.Parent = torso

    local wordmark = Instance.new("TextLabel")
    wordmark.Name = "MoonHubWordmark"
    wordmark.BackgroundTransparency = 1
    wordmark.BorderSizePixel = 0
    wordmark.Position = UDim2.new(0.02, 0, 0.14, 0)
    wordmark.Size = UDim2.new(0.96, 0, 0.72, 0)
    wordmark.Font = Enum.Font.GothamBlack
    wordmark.Text = "VEXA DUELS"
    wordmark.TextColor3 = Color3.fromRGB(255, 255, 255)
    wordmark.TextScaled = false
    -- Fixed, torso-scaled font size: the previous TextScaled layout rendered
    -- much too small in-game. This makes the single-line wordmark about
    -- 80–85% of the chest width on standard R6/R15 bodies.
    wordmark.TextSize = math.floor(math.clamp(torso.Size.X * 29, 46, 72))
    wordmark.TextWrapped = false
    wordmark.TextXAlignment = Enum.TextXAlignment.Center
    wordmark.TextYAlignment = Enum.TextYAlignment.Center
    wordmark.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    wordmark.TextStrokeTransparency = 0.35
    wordmark.Parent = printGui
    -- rainbow colors across the text
    local grad = Instance.new("UIGradient")
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 40, 40)),
        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 150, 0)),
        ColorSequenceKeypoint.new(0.34, Color3.fromRGB(255, 240, 0)),
        ColorSequenceKeypoint.new(0.51, Color3.fromRGB(40, 220, 60)),
        ColorSequenceKeypoint.new(0.68, Color3.fromRGB(0, 180, 255)),
        ColorSequenceKeypoint.new(0.84, Color3.fromRGB(80, 80, 255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(190, 60, 255)),
    })
    grad.Parent = wordmark
end

-- Moon skins: fully colored body (Black = skin 1, White = skin 2), rainbow VEXA DUELS shirt print
function applyMoonSkin(char, BODY, HAIR, HAIR2, HOLDER_NAME)
    if not char then char = LP.Character end
    if not char then return end
    pcall(captureOriginalAppearance, char)
    for _, d in ipairs(char:GetChildren()) do
        if d.Name:sub(1, #TAG) == TAG then pcall(function() d:Destroy() end) end
    end

    local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
    bc.HeadColor3 = BODY
    bc.TorsoColor3 = BODY
    bc.LeftArmColor3 = BODY
    bc.RightArmColor3 = BODY
    bc.LeftLegColor3 = BODY
    bc.RightLegColor3 = BODY
    bc.Parent = char

    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 0
        head.LocalTransparencyModifier = 0
        local f = head:FindFirstChild("face")
        if f then f.Transparency = 0 end
    end
    pcall(function() local neck = char:FindFirstChild("Neck"); if neck then neck.Enabled = true end end)

    local holder = Instance.new("Model")
    holder.Name = TAG .. HOLDER_NAME
    holder.Parent = char

    local function piece(base, size, offset, color, shape, material)
        local p = Instance.new("Part")
        p.Name = "Detail"
        p.Shape = shape or Enum.PartType.Ball
        p.Size = size
        p.Color = color
        p.Material = material or Enum.Material.SmoothPlastic
        p.CanCollide = false
        p.CanTouch = false
        p.CanQuery = false
        p.Massless = true
        p.Anchored = false
        p.CastShadow = false
        p.CFrame = base.CFrame * offset
        p.Parent = holder
        local w = Instance.new("Weld")
        w.Part0 = base
        w.Part1 = p
        w.C0 = offset
        w.Parent = p
        return p
    end

    -- Messy fluffy hair (like the reference): scalp cap + many layered pointed strands
    if false and head then
        local hs = head.Size
        local rx, rz = hs.X * 0.5, hs.Z * 0.5
        local top = hs.Y * 0.5
        local HAIR3 = Color3.fromRGB(52, 46, 40)
        -- scalp cap so no skin shows through
        piece(head, Vector3.new(hs.X * 1.12, hs.Y * 0.75, hs.Z * 1.14), CFrame.new(0, top * 0.62, rz * 0.04), HAIR, Enum.PartType.Ball, Enum.Material.Fabric)
        local k = 0
        local function strand(p, d, len, w, col)
            k = k + 1
            local u = d.Unit
            local up = math.abs(u.Y) > 0.95 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)
            local cf = CFrame.lookAt(p, p + u, up) * CFrame.Angles(0, 0, (k % 7) * 0.9) * CFrame.new(0, 0, -len / 2)
            piece(head, Vector3.new(w, w * 0.8, len), cf, col, Enum.PartType.Block, Enum.Material.Fabric)
        end
        -- layers (top -> bottom): strands start on the dome and FALL down/out like a fluffy mop
        local layers = {
            { y = top * 1.02, r = 0.35, n = 12,  len = 0.55, out = 0.35, down = 0.55 },
            { y = top * 0.92, r = 0.65, n = 20, len = 0.60, out = 0.45, down = 0.75 },
            { y = top * 0.75, r = 0.92, n = 28, len = 0.62, out = 0.50, down = 0.95 },
            { y = top * 0.50, r = 1.04, n = 30, len = 0.62, out = 0.35, down = 1.10 },
            { y = top * 0.20, r = 1.06, n = 26, len = 0.55, out = 0.25, down = 1.10 },
        }
        for li, ly in ipairs(layers) do
            for i = 1, ly.n do
                local ang = (i / ly.n) * math.pi * 2 + li * 0.41
                local cx, cz = math.cos(ang), math.sin(ang)
                if not (ly.y < top * 0.9 and cz < -0.5) then
                    local vary = 0.7 + ((k * 29) % 10) / 16
                    local pos = Vector3.new(cx * rx * ly.r, ly.y, cz * rz * ly.r)
                    local sway = ((k % 5) - 2) * 0.18
                    local dir = Vector3.new(cx * ly.out + sway, -ly.down, cz * ly.out + ((k % 3) - 1) * 0.15)
                    strand(pos, dir, ly.len * vary, 0.17, (k % 4 == 0) and HAIR3 or HAIR)
                end
            end
        end
        for i = 1, 14 do
            local ang = i * 0.95
            local rr = (i % 3) * 0.28 + 0.25
            piece(head, Vector3.new(0.42, 0.34, 0.42), CFrame.new(math.cos(ang) * rx * rr, top * (1.0 + (i % 2) * 0.08), math.sin(ang) * rz * rr + rz * 0.05), (i % 3 == 0) and HAIR3 or HAIR, Enum.PartType.Ball, Enum.Material.Fabric)
        end
        -- messy fringe over the forehead (short, drooping, face stays visible)
        for i = -4, 4 do
            local pos = Vector3.new(i * 0.2, top * 0.9, -rz * 0.92)
            strand(pos, Vector3.new(i * 0.2, -1, -0.25), 0.38 + ((i * 7) % 4) * 0.06, 0.15, (i % 2 == 0) and HAIR or HAIR3)
        end
    end

    -- remove any default shirt/pants graphics so the body stays pure black
    for _, item in ipairs(char:GetChildren()) do
        if item:IsA("Shirt") then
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

    -- headless + one leg removed (hidden on your side)
    local function hidePart(p)
        if p and p:IsA("BasePart") then
            p.Transparency = 1
            p.LocalTransparencyModifier = 1
            for _, c in ipairs(p:GetChildren()) do
                if c:IsA("Decal") or c:IsA("Texture") then c.Transparency = 1 end
            end
        end
    end
    hidePart(head)
    for _, acc in ipairs(char:GetChildren()) do
        if acc:IsA("Accessory") then
            local h = acc:FindFirstChildWhichIsA("BasePart")
            local weld = h and h:FindFirstChildWhichIsA("Weld")
            if weld and weld.Part1 == head or (weld and weld.Part0 == head) then
                for _, d in ipairs(acc:GetDescendants()) do hidePart(d) end
            end
        end
    end
    for _, n in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg"}) do
        hidePart(char:FindFirstChild(n))
    end

    addMoonHubPrint(char)
end

-- Skin 1: Black
local function applyMarhoobOutfit(char)
    applyMoonSkin(char,
        Color3.fromRGB(10, 10, 12),
        Color3.fromRGB(14, 12, 12),
        Color3.fromRGB(30, 26, 26),
        "Marhoob")
end

-- Skin 2: White (same as skin 1, white body instead of black)
function applyWhiteOutfit(char)
    applyMoonSkin(char,
        Color3.fromRGB(250, 250, 252),
        Color3.fromRGB(235, 235, 238),
        Color3.fromRGB(215, 215, 220),
        "White")
end


--------------------------------------------------------------------
-- ============================================================
-- Vision Display Skins (6 complete skins) ported into Moon OUTFITS
-- PURPLE / BLUE / RED / BLACK / GREEN / WHITE
-- ============================================================
do
local MDS = {
    displaySkin = "Off",
    customSkinEnabled = false,
    _skinApplyToken = 0,
    displaySkinSelectorLabel = nil,
    customSkinVisual = nil,
}
_G.MoonVisionSkinState = MDS

MoonVisionSkin = {}
VISION_SKIN_ORDER = {"Off", "PURPLE", "BLUE", "RED", "BLACK", "GREEN", "WHITE"}
VISION_SKIN_SETS = {
    PURPLE = {hats="1744060292,439945661,1125510,1029025", hair="", headless=true, korblox="Right", accessories={1744060292,439945661,1125510,1029025,11748356,8465506143,11444217173}, clothing={7424637509,7689651773}, color=Color3.fromRGB(145,88,255)},
    BLUE = {hats="74891470", hair="16630147,6346833550,6594911228,6594919952,6823338112,7097747842", headless=true, korblox="Right", accessories={74891470,16630147,6346833550,6594911228,6594919952,6823338112,7097747842}, clothing={18423061209,18423154566}, color=Color3.fromRGB(55,145,255)},
    RED = {hats="215718515,439945661", hair="7183785281", headless=true, korblox="Right", accessories={215718515,439945661,7183785281}, clothing={15998365201,7689651773}, color=Color3.fromRGB(235,62,72)},
    BLACK = {hats="10159600649,439946249,17798262442,92482095662016", hair="139101716417676", headless=true, korblox="Right", accessories={10159600649,439946249,17798262442,92482095662016,139101716417676,12490213797}, clothing={18766106994,13925390578}, color=Color3.fromRGB(24,24,30)},
    GREEN = {hats="553970961,1744060292", hair="93268856876777", headless=true, korblox="Right", accessories={553970961,1744060292,93268856876777}, clothing={9478068776,6348682339}, color=Color3.fromRGB(62,210,112)},
    WHITE = {hats="74891470,215718515,439945661,1016143686,1744060292,10159600649,89012651581593,88365652378427", hair="126447390530523", headless=true, korblox="Right", accessories={74891470,215718515,439945661,1016143686,1744060292,10159600649,89012651581593,126447390530523}, clothing={88032876921227,108259950755140}, color=Color3.fromRGB(238,238,244)},
}
VISION_ASSET_PROPERTIES = {
    [1744060292]="HatAccessory", [439945661]="HatAccessory", [1125510]="HatAccessory", [1029025]="HatAccessory", [8465506143]="HatAccessory", [74891470]="HatAccessory", [215718515]="HatAccessory", [10159600649]="HatAccessory", [439946249]="HatAccessory", [17798262442]="HatAccessory", [92482095662016]="HatAccessory", [553970961]="HatAccessory", [1016143686]="HatAccessory", [89012651581593]="HatAccessory", [88365652378427]="HatAccessory",
    [16630147]="HairAccessory", [6346833550]="HairAccessory", [6594911228]="HairAccessory", [6594919952]="HairAccessory", [6823338112]="HairAccessory", [7097747842]="HairAccessory", [7183785281]="HairAccessory", [139101716417676]="HairAccessory", [93268856876777]="HairAccessory", [126447390530523]="HairAccessory",
    [11748356]="FaceAccessory", [12490213797]="FaceAccessory", [11444217173]="NeckAccessory",
    [7424637509]="Shirt", [18423061209]="Shirt", [15998365201]="Shirt", [18766106994]="Shirt", [9478068776]="Shirt", [88032876921227]="Shirt",
    [7689651773]="Pants", [18423154566]="Pants", [13925390578]="Pants", [6348682339]="Pants", [108259950755140]="Pants",
}
MoonVisionOriginalDescriptions = setmetatable({}, {__mode="k"})
MoonVisionOriginalOutfits = setmetatable({}, {__mode="k"})

function MoonVisionSkin.assetInSet(id, setData)
    id=tonumber(id); if not id or not setData then return false end
    for _,v in ipairs(setData.accessories or {}) do if id==v then return true end end
    for _,v in ipairs(setData.clothing or {}) do if id==v then return true end end
    return false
end
function MoonVisionSkin.appendDescriptionAsset(description, id)
    local property=VISION_ASSET_PROPERTIES[tonumber(id)]
    if not property then return end
    if property=="Shirt" or property=="Pants" then description[property]=tonumber(id); return end
    local old=tostring(description[property] or "")
    if not old:find(tostring(id),1,true) then description[property]=(old=="" and tostring(id) or old..","..tostring(id)) end
end
function MoonVisionSkin.buildDescription(setName, character)
    local setData=VISION_SKIN_SETS[setName]; if not setData then return nil end
    local humanoid=character and character:FindFirstChildOfClass("Humanoid"); if not humanoid then return nil end
    local description
    pcall(function() description=humanoid:GetAppliedDescription():Clone() end)
    if not description then pcall(function() description=Players:GetHumanoidDescriptionFromUserId(LP.UserId) end) end
    if not description then description=Instance.new("HumanoidDescription") end
    for _,property in ipairs({"HatAccessory","HairAccessory","FaceAccessory","NeckAccessory","ShouldersAccessory","FrontAccessory","BackAccessory","WaistAccessory","ShirtAccessory","PantsAccessory","JacketAccessory","SweaterAccessory","ShortsAccessory","TShirtAccessory","DressSkirtAccessory"}) do pcall(function() description[property]="" end) end
    pcall(function() description.Shirt=0; description.Pants=0; description.GraphicTShirt=0; description.HatAccessory=setData.hats or ""; description.HairAccessory=setData.hair or "" end)
    for _,id in ipairs(setData.accessories or {}) do MoonVisionSkin.appendDescriptionAsset(description,id) end
    for _,id in ipairs(setData.clothing or {}) do MoonVisionSkin.appendDescriptionAsset(description,id) end
    return description
end
function MoonVisionSkin.applyDescription(humanoid, description)
    if not humanoid or not description then return false end
    for _,methodName in ipairs({"ApplyDescriptionClientServer","ApplyDescriptionReset","ApplyDescription"}) do
        local method
        pcall(function() method=humanoid[methodName] end)
        if type(method)=="function" then
            local copy=description:Clone(); local ok=pcall(method,humanoid,copy); copy:Destroy(); if ok then return true end
        end
    end
    return false
end
function MoonVisionSkin.captureOriginalOutfit(character)
    if MoonVisionOriginalOutfits[character] then return end
    local saved={}
    for _,child in ipairs(character:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Accoutrement") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
            local ok,clone=pcall(function() return child:Clone() end)
            if ok and clone then saved[#saved+1]=clone end
        end
    end
    MoonVisionOriginalOutfits[character]=saved
end
function MoonVisionSkin.restoreOriginalOutfit(character)
    local saved=MoonVisionOriginalOutfits[character]
    if not saved then return end
    for _,child in ipairs(character:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Accoutrement") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then pcall(function() child:Destroy() end) end
    end
    local humanoid=character:FindFirstChildOfClass("Humanoid")
    for _,clone in ipairs(saved) do
        local copy=clone:Clone()
        if copy:IsA("Accessory") and humanoid then MoonVisionSkin.attachAccessory(character,humanoid,copy) else copy.Parent=character end
    end
end

function MoonVisionSkin.clearMarked(character)
    for _,child in ipairs(character:GetChildren()) do
        if child:GetAttribute("MoonVisionCompleteSkin") then pcall(function() child:Destroy() end) end
    end
end
function MoonVisionSkin.markAndColor(character, setData)
    for _,child in ipairs(character:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Accoutrement") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
            local id
            pcall(function() id=tonumber(child.SourceAssetId) end)
            if MoonVisionSkin.assetInSet(id,setData) then child:SetAttribute("MoonVisionCompleteSkin",true) end
        end
    end
    for _,descendant in ipairs(character:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local parent=descendant
            while parent and parent~=character do
                if parent:GetAttribute("MoonVisionCompleteSkin") then descendant.Color=setData.color; break end
                parent=parent.Parent
            end
        end
    end
end
function MoonVisionSkin.setHeadless(character, enabled)
    local head=character and character:FindFirstChild("Head"); if not head then return end
    local transparency=enabled and 1 or 0; head.Transparency=transparency; head.LocalTransparencyModifier=transparency
    for _,child in ipairs(head:GetChildren()) do if child:IsA("Decal") or child:IsA("Texture") then child.Transparency=transparency end end
end
function MoonVisionSkin.attachAccessory(character, humanoid, accessory)
    local handle=accessory:FindFirstChild("Handle",true)
    pcall(function() humanoid:AddAccessory(accessory) end)
    if not accessory.Parent then accessory.Parent=character end
    if not handle or not handle:IsA("BasePart") then return accessory.Parent==character end
    local handleAttachment=handle:FindFirstChildWhichIsA("Attachment")
    if not handleAttachment then return accessory.Parent==character end
    local targetAttachment
    for _,descendant in ipairs(character:GetDescendants()) do
        if descendant:IsA("Attachment") and descendant.Name==handleAttachment.Name and not descendant:IsDescendantOf(accessory) then targetAttachment=descendant; break end
    end
    if targetAttachment and targetAttachment.Parent:IsA("BasePart") then
        handle.Anchored=false; handle.CanCollide=false; handle.CanTouch=false; handle.CanQuery=false; handle.Massless=true
        handle.CFrame=targetAttachment.Parent.CFrame*targetAttachment.CFrame*handleAttachment.CFrame:Inverse()
        if not handle:FindFirstChild("VisionAccessoryWeld") then
            local weld=Instance.new("WeldConstraint"); weld.Name="VisionAccessoryWeld"; weld.Part0=targetAttachment.Parent; weld.Part1=handle; weld.Parent=handle
        end
    end
    return accessory.Parent==character
end
function MoonVisionSkin.hasAsset(character, assetId)
    assetId=tonumber(assetId)
    for _,child in ipairs(character:GetChildren()) do
        local sourceId
        pcall(function() sourceId=tonumber(child.SourceAssetId) end)
        if assetId and assetId>0 then
            if sourceId==assetId or tonumber(child:GetAttribute("MoonVisionSkinAssetId"))==assetId then return true end
        end
    end
    return false
end
function MoonVisionSkin.addAsset(character, humanoid, assetId)
    if MoonVisionSkin.hasAsset(character,assetId) then return true end
    local ok, objects=pcall(function() return game:GetObjects("rbxassetid://"..tostring(assetId)) end)
    if not ok or type(objects)~="table" or #objects==0 then
        local loaded
        pcall(function() loaded=game:GetService("InsertService"):LoadAsset(tonumber(assetId)) end)
        objects=loaded and {loaded} or {}
    end
    local added=false
    for _,root in ipairs(objects) do
        local candidates={}
        if root:IsA("Accessory") or root:IsA("Shirt") or root:IsA("Pants") or root:IsA("ShirtGraphic") then table.insert(candidates,root) end
        for _,descendant in ipairs(root:GetDescendants()) do
            if descendant:IsA("Accessory") or descendant:IsA("Shirt") or descendant:IsA("Pants") or descendant:IsA("ShirtGraphic") then table.insert(candidates,descendant) end
        end
        for _,source in ipairs(candidates) do
            local clone=source:Clone(); clone:SetAttribute("MoonVisionCompleteSkin",true); clone:SetAttribute("MoonVisionSkinAssetId",tonumber(assetId))
            if clone:IsA("Accessory") then
                if MoonVisionSkin.attachAccessory(character,humanoid,clone) then added=true end
            else
                for _,old in ipairs(character:GetChildren()) do if old.ClassName==clone.ClassName and old:GetAttribute("MoonVisionCompleteSkin") then old:Destroy() end end
                clone.Parent=character; added=true
            end
        end
        pcall(function() root:Destroy() end)
    end
    return added
end

function MoonVisionSkin.applyAccessories(character, humanoid, description, setData)
    local source
    pcall(function() source=Players:CreateHumanoidModelFromDescriptionAsync(description,Enum.HumanoidRigType.R15) end)
    if not source then pcall(function() source=Players:CreateHumanoidModelFromDescription(description,Enum.HumanoidRigType.R15) end) end
    if not source then return end
    for _,child in ipairs(source:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
            if child:IsA("Accessory") then
                local sourceId; pcall(function() sourceId=tonumber(child.SourceAssetId) end)
                if not MoonVisionSkin.hasAsset(character,sourceId) then
                    local clone=child:Clone(); clone:SetAttribute("MoonVisionCompleteSkin",true); clone:SetAttribute("MoonVisionSkinAssetId",sourceId)
                    MoonVisionSkin.attachAccessory(character,humanoid,clone)
                end
            else
                for _,current in ipairs(character:GetChildren()) do if current.ClassName==child.ClassName then pcall(function() current:Destroy() end) end end
                local clone=child:Clone(); clone:SetAttribute("MoonVisionCompleteSkin",true); clone.Parent=character
            end
        end
    end
    source:Destroy(); MoonVisionSkin.markAndColor(character,setData)
end

function MoonVisionSkin.apply(token)
    token=token or MDS._skinApplyToken
    local character=LP.Character; local setName=MDS.displaySkin
    if token~=MDS._skinApplyToken or not character or setName=="Off" or not MDS.customSkinEnabled then return end
    local humanoid=character:FindFirstChildOfClass("Humanoid"); local setData=VISION_SKIN_SETS[setName]
    if not humanoid or not setData then return end
    if not MoonVisionOriginalDescriptions[character] then pcall(function() MoonVisionOriginalDescriptions[character]=humanoid:GetAppliedDescription():Clone() end) end
    MoonVisionSkin.captureOriginalOutfit(character)

    -- Vanta quita los accesorios actuales y aplica la descripción completa primero.
    for _,child in ipairs(character:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Accoutrement") then pcall(function() child:Destroy() end) end
    end
    local description=MoonVisionSkin.buildDescription(setName,character)
    if description then MoonVisionSkin.applyDescription(humanoid,description) end
    task.wait(0.18)
    if token~=MDS._skinApplyToken then if description then description:Destroy() end; return end

    -- Fallback directo: añade cada asset de la skin aunque ApplyDescription no lo adjunte.
    for _,id in ipairs(setData.accessories or {}) do MoonVisionSkin.addAsset(character,humanoid,id) end
    for _,id in ipairs(setData.clothing or {}) do MoonVisionSkin.addAsset(character,humanoid,id) end
    task.wait(0.35)
    if token~=MDS._skinApplyToken then if description then description:Destroy() end; return end
    for _,id in ipairs(setData.accessories or {}) do MoonVisionSkin.addAsset(character,humanoid,id) end
    for _,id in ipairs(setData.clothing or {}) do MoonVisionSkin.addAsset(character,humanoid,id) end
    if description then MoonVisionSkin.applyAccessories(character,humanoid,description,setData) end
    if description then description:Destroy() end
    MoonVisionSkin.markAndColor(character,setData)
    MoonVisionSkin.setHeadless(character,setData.headless==true)
    if type(_G._VisionApplyKroblox)=="function" then pcall(_G._VisionApplyKroblox,setData.korblox or "Off") end
end

function MoonVisionSkin.off()
    local character=LP.Character; if not character then return end
    local humanoid=character:FindFirstChildOfClass("Humanoid")
    MoonVisionSkin.clearMarked(character)
    if humanoid and MoonVisionOriginalDescriptions[character] then
        MoonVisionSkin.applyDescription(humanoid,MoonVisionOriginalDescriptions[character]:Clone())
        task.wait(0.2)
    end
    MoonVisionSkin.restoreOriginalOutfit(character)
    MoonVisionSkin.setHeadless(character,false)
    if type(_G._VisionApplyKroblox)=="function" then pcall(_G._VisionApplyKroblox,"Off") end
end
function MoonVisionSkin.setSkin(name,save)
    MDS._skinApplyToken=MDS._skinApplyToken+1
    local myToken=MDS._skinApplyToken
    local valid=false; for _,v in ipairs(VISION_SKIN_ORDER) do if v==name then valid=true end end
    MDS.displaySkin=valid and name or "Off"
    if MDS.displaySkin=="Off" then MDS.customSkinEnabled=false; MoonVisionSkin.off() else MDS.customSkinEnabled=true; task.spawn(function() pcall(MoonVisionSkin.apply,myToken) end) end
    if MDS.displaySkinSelectorLabel then MDS.displaySkinSelectorLabel.Text=MDS.displaySkin end
    if MDS.customSkinVisual then MDS.customSkinVisual(MDS.customSkinEnabled) end
    -- save handled by Moon auto-save
end
function MoonVisionSkin.cycleSkin(direction)
    local index=1; for i,v in ipairs(VISION_SKIN_ORDER) do if v==MDS.displaySkin then index=i end end
    index=index+(direction or 1); if index<1 then index=#VISION_SKIN_ORDER end; if index>#VISION_SKIN_ORDER then index=1 end
    MoonVisionSkin.setSkin(VISION_SKIN_ORDER[index],true)
end
function MoonVisionSkin.setCustom(on)
    MDS._skinApplyToken=MDS._skinApplyToken+1
    local myToken=MDS._skinApplyToken
    MDS.customSkinEnabled=on==true
    if MDS.customSkinEnabled then if MDS.displaySkin=="Off" then MDS.displaySkin="PURPLE" end; task.spawn(function() MoonVisionSkin.apply(myToken) end) else MoonVisionSkin.off() end
    if MDS.customSkinVisual then MDS.customSkinVisual(MDS.customSkinEnabled) end
    if MDS.displaySkinSelectorLabel then MDS.displaySkinSelectorLabel.Text=MDS.displaySkin end
    -- save handled by Moon auto-save
end


LP.CharacterAdded:Connect(function(character) task.wait(0.4); MoonVisionOriginalDescriptions[character]=nil; MoonVisionOriginalOutfits[character]=nil; if MDS.customSkinEnabled and MDS.displaySkin~="Off" then task.spawn(MoonVisionSkin.apply) end end)

function _G.MoonApplyVisionSkin(name)
    if type(MoonVisionSkin.setSkin) == "function" then
        MoonVisionSkin.setSkin(tostring(name or "Off"), false)
    end
end
function _G.MoonClearVisionSkin()
    if type(MoonVisionSkin.setSkin) == "function" then
        MoonVisionSkin.setSkin("Off", false)
    elseif type(MoonVisionSkin.off) == "function" then
        pcall(MoonVisionSkin.off)
    end
end
end -- Vision display skins module


local function applyVisionOutfitPurple(char)
    _G.MoonApplyVisionSkin("PURPLE")
end
local function applyVisionOutfitBlue(char)
    _G.MoonApplyVisionSkin("BLUE")
end
local function applyVisionOutfitRed(char)
    _G.MoonApplyVisionSkin("RED")
end
local function applyVisionOutfitVBlack(char)
    _G.MoonApplyVisionSkin("BLACK")
end
local function applyVisionOutfitGreen(char)
    _G.MoonApplyVisionSkin("GREEN")
end
local function applyVisionOutfitVWhite(char)
    _G.MoonApplyVisionSkin("WHITE")
end

-- Skins: OFF + Skin 1..Skin 8 (Moon body skins + Vision complete skins)
-- Auto-save key V:Outfit stores the index; Reset Settings returns to OFF (index 1).
local OUTFITS = {
    {label="OFF", customApply=function(char)
        pcall(function() if type(_G.MoonClearVisionSkin)=="function" then _G.MoonClearVisionSkin() end end)
        applyNoOutfit(char)
    end},
    -- Skin 1: Moon black body
    {label="Skin 1", customApply=function(char)
        pcall(function() if type(_G.MoonClearVisionSkin)=="function" then _G.MoonClearVisionSkin() end end)
        applyMarhoobOutfit(char)
    end},
    -- Skin 2: Moon white body
    {label="Skin 2", customApply=function(char)
        pcall(function() if type(_G.MoonClearVisionSkin)=="function" then _G.MoonClearVisionSkin() end end)
        applyWhiteOutfit(char)
    end},
    -- Skin 3..8: Vision complete skins (PURPLE/BLUE/RED/BLACK/GREEN/WHITE)
    {label="Skin 3", customApply=applyVisionOutfitPurple, visionSkin=true, visionKey="PURPLE"},
    {label="Skin 4", customApply=applyVisionOutfitBlue, visionSkin=true, visionKey="BLUE"},
    {label="Skin 5", customApply=applyVisionOutfitRed, visionSkin=true, visionKey="RED"},
    {label="Skin 6", customApply=applyVisionOutfitVBlack, visionSkin=true, visionKey="BLACK"},
    {label="Skin 7", customApply=applyVisionOutfitGreen, visionSkin=true, visionKey="GREEN"},
    {label="Skin 8", customApply=applyVisionOutfitVWhite, visionSkin=true, visionKey="WHITE"},
}
local currentOutfitIndex = 1
local outfitSelectorLabel = nil

-- ===== VX7 Avatars (portado de VX7 Hub) =====
VX7A = {
    index = 0, mod = nil, loading = false, busy = false, pending = nil, label = nil,
    labels = {"OFF"},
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
label = "RIVAL",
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
if head and head:IsA("BasePart") and (head.LocalTransparencyModifier < 1 or head.Transparency < 1) then
pcall(hideOriginalHead, character)
end
end
if opt and opt.hideLeftLeg then
pcall(hideLeftLeg, character)
end
if opt and opt.hideRightLeg then
pcall(hideRightLeg, character)
end
task.wait(0.1)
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
        local ch = LP.Character
        local lg = ch and ch:FindFirstChild(TAG .. "logo")
        if lg then pcall(function() lg:Destroy() end) end
    end
    VX7A.setLabel()
end

function VX7A.apply(index)
    index = math.clamp(math.floor(tonumber(index) or 0), 0, #VX7A.labels - 1)
    if index == 0 then VX7A.stop() return end
    local m = VX7A.load()
    if not m or type(m.apply) ~= "function" then
        warn("[Vexa Duels] No se pudo cargar el modulo de avatares VX7 (loadstring no disponible).")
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
        if VX7A.index ~= 0 and LP.Character then pcall(addMoonHubPrint, LP.Character) end
        if _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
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
-- ===== fin VX7 Avatars =====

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
local function addBubbleHair(char, assetId, accName)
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
    hair.Name = accName or "BubbleSkinChanger_Hair"
    for _, part in ipairs(hair:GetDescendants()) do
        if part:IsA("BasePart") then part.Anchored = false; part.CanCollide = false; part.Massless = true; part.LocalTransparencyModifier = 0 end
    end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local ok = pcall(function() if humanoid then humanoid:AddAccessory(hair) else hair.Parent = char end end)
    if not ok then pcall(function() hair:Destroy() end) end
    if ok then
        task.wait()
        if hair.Parent ~= char then pcall(function() hair.Parent = char end) end
        local handle = hair:FindFirstChild("Handle")
        if handle and handle:IsA("BasePart") and handle.Parent and not handle:FindFirstChildWhichIsA("Weld") and not handle:FindFirstChildWhichIsA("WeldConstraint") then
            pcall(function()
                local att = handle:FindFirstChildWhichIsA("Attachment")
                local target = att and char:FindFirstChild(att.Name, true)
                local weld = Instance.new("Weld")
                weld.Name = "AccessoryWeld"
                if target and target:IsA("Attachment") then
                    weld.Part0 = target.Parent
                    weld.C0 = target.CFrame
                    weld.C1 = att.CFrame
                else
                    weld.Part0 = head
                    weld.C0 = CFrame.new(0, head.Size.Y / 2, 0) * hair.AttachmentPoint:Inverse()
                end
                weld.Part1 = handle
                weld.Parent = handle
            end)
        end
    end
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

function applyBubbleKorbloxHeadless(char)
    if not char then return end
    local targetPart = char:FindFirstChild("RightUpperLeg")
    if targetPart then
        local old = char:FindFirstChild("Korblox_RightLeg")
        if old then old:Destroy() end
        for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
            local limb = char:FindFirstChild(partName)
            if limb and limb:IsA("BasePart") then
                if limb:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
                    limb:SetAttribute("RivalHubOutfitOriginalTransparency", limb.Transparency)
                end
                limb.Transparency = 1
            end
        end
        local success, objects = pcall(function() return game:GetObjects("rbxassetid://139607718") end)
        if success and objects and #objects > 0 then
            local assetModel = objects[1]
            assetModel.Name = "Korblox_RightLeg"
            local mainMesh = assetModel:IsA("BasePart") and assetModel or assetModel:FindFirstChildWhichIsA("BasePart", true)
            if mainMesh then
                mainMesh.CanCollide = false
                mainMesh.CFrame = targetPart.CFrame
                local weld = Instance.new("WeldConstraint")
                weld.Part0 = targetPart
                weld.Part1 = mainMesh
                weld.Parent = mainMesh
                assetModel.Parent = char
            end
        end
    end
    local head = char:FindFirstChild("Head")
    if head and head:IsA("BasePart") then
        if head:GetAttribute("RivalHubOutfitOriginalTransparency") == nil then
            head:SetAttribute("RivalHubOutfitOriginalTransparency", head.Transparency)
            head:SetAttribute("RivalHubOutfitOriginalLocalTransparency", head.LocalTransparencyModifier)
        end
        head.Transparency = 1
        head.LocalTransparencyModifier = 1
        local face = head:FindFirstChild("face")
        if face and face:IsA("Decal") then
            if face:GetAttribute("RivalHubOriginalFaceTransparency") == nil then
                face:SetAttribute("RivalHubOriginalFaceTransparency", face.Transparency)
            end
            face.Transparency = 1
        end
    end
end

-- Outfit 1: light blue fire on the head (replaces the old head tag accessory)
function addBlueHeadFire(char)
    local head = char and (char:FindFirstChild("Head") or char:WaitForChild("Head", 5))
    if not head then return end
    local old = char:FindFirstChild(TAG .. "BlueFire")
    if old then pcall(function() old:Destroy() end) end
    local p = Instance.new("Part")
    p.Name = TAG .. "BlueFire"
    p.Size = Vector3.new(0.2, 0.2, 0.2)
    p.Transparency = 1
    p.CanCollide = false
    p.CanTouch = false
    p.CanQuery = false
    p.Massless = true
    p.Anchored = false
    p.CastShadow = false
    p.CFrame = head.CFrame * CFrame.new(0, 0.6, 0)
    p.Parent = char
    local w = Instance.new("Weld")
    w.Part0 = head
    w.Part1 = p
    w.C0 = CFrame.new(0, 0.6, 0)
    w.Parent = p
    local fire = Instance.new("Fire")
    fire.Color = Color3.fromRGB(0, 140, 255)
    fire.SecondaryColor = Color3.fromRGB(160, 225, 255)
    fire.Size = 2.4
    fire.Heat = 4
    fire.Parent = p
    local light = Instance.new("PointLight")
    light.Color = Color3.fromRGB(60, 160, 255)
    light.Brightness = 1.2
    light.Range = 7
    light.Shadows = false
    light.Parent = p
end

-- ============================================================
-- OUTFIT LOOKS (Outfits 1-8). Each one now has its own look:
-- colors, glow, effects, wings / halo / horns fire / fin...
-- Outfit 9 "مرهوب" is NOT in this list and is never changed here.
-- Everything is added on YOUR character (you see it fully).
-- ============================================================
OUTFIT_THEMES = {
    -- Outfit 1: Blue Flame (keeps the blue head fire)
    ["Outfit 1"] = {
        skin = Color3.fromRGB(34, 40, 58),
        glow = Color3.fromRGB(0, 150, 255), glow2 = Color3.fromRGB(170, 230, 255),
        bands = true, belt = true, aura = "spark", light = true,
    },
    -- Outfit 2: Toxic Horns (poison green horns)
    ["Outfit 2"] = {
        skin = Color3.fromRGB(46, 62, 40),
        glow = Color3.fromRGB(120, 255, 60), glow2 = Color3.fromRGB(220, 255, 120),
        hornScale = 1.2, hornFire = true, eyes = true, bands = true, aura = "bubble", light = true,
    },
    -- Outfit 3: Inferno Horns (fire red horns)
    ["Outfit 3"] = {
        skin = Color3.fromRGB(70, 26, 24),
        glow = Color3.fromRGB(255, 50, 20), glow2 = Color3.fromRGB(255, 170, 40),
        hornScale = 1.25, hornFire = true, eyes = true, belt = true, aura = "ember", light = true,
    },
    -- Outfit 4: Night Queen (purple + silver halo)
    ["Outfit 4"] = {
        skin = Color3.fromRGB(58, 40, 82),
        glow = Color3.fromRGB(170, 90, 255), glow2 = Color3.fromRGB(235, 225, 255),
        halo = true, haloColor = Color3.fromRGB(225, 225, 255), bands = true, aura = "spark", light = true,
    },
    -- Outfit 5: Shark (fin on the back + water bubbles)
    ["Outfit 5"] = {
        skin = Color3.fromRGB(204, 142, 105),
        glow = Color3.fromRGB(0, 220, 255), glow2 = Color3.fromRGB(200, 250, 255),
        fin = true, finColor = Color3.fromRGB(92, 118, 140), bands = true, aura = "bubble",
    },
    -- Outfit 6: Halloween (orange eyes + purple / orange magic)
    ["Outfit 6"] = {
        skin = Color3.fromRGB(40, 30, 50),
        glow = Color3.fromRGB(255, 130, 0), glow2 = Color3.fromRGB(160, 60, 255),
        eyes = true, belt = true, bands = true, bandColor = Color3.fromRGB(160, 60, 255), aura = "ember", light = true,
    },
    -- Outfit 7: Angel (white wings + gold halo)
    ["Outfit 7"] = {
        skin = Color3.fromRGB(236, 198, 162),
        glow = Color3.fromRGB(255, 215, 90), glow2 = Color3.fromRGB(255, 255, 255),
        wings = "angel", halo = true, haloColor = Color3.fromRGB(255, 215, 90), aura = "spark",
    },
    -- Outfit 8: Demon (black wings with red edges + dark smoke)
    ["Outfit 8"] = {
        skin = Color3.fromRGB(176, 178, 190),
        glow = Color3.fromRGB(255, 30, 50), glow2 = Color3.fromRGB(120, 0, 20),
        wings = "demon", bands = true, aura = "smoke", light = true,
    },
}

function applyOutfitTheme(char, cfg)
    if not (char and type(cfg) == "table") then return end
    if cfg.customApply then return end -- OFF and Outfit 9 keep their own code
    local th = OUTFIT_THEMES[cfg.label]
    if not th then return end
    pcall(captureOriginalAppearance, char) -- so OFF can bring your real look back

    local old = char:FindFirstChild(TAG .. "Theme")
    if old then pcall(function() old:Destroy() end) end
    local holder = Instance.new("Model")
    holder.Name = TAG .. "Theme"
    holder.Parent = char

    local function find(...)
        for _, n in ipairs({...}) do
            local p = char:FindFirstChild(n)
            if p and p:IsA("BasePart") then return p end
        end
        return nil
    end
    local function piece(base, size, offset, color, material, shape, className, transparency)
        local p = Instance.new(className or "Part")
        p.Name = "ThemeDetail"
        if shape and p:IsA("Part") then p.Shape = shape end
        p.Size = size
        p.Color = color
        p.Material = material or Enum.Material.Neon
        p.Transparency = transparency or 0
        p.CanCollide = false
        p.CanTouch = false
        p.CanQuery = false
        p.Massless = true
        p.Anchored = false
        p.CastShadow = false
        p.CFrame = base.CFrame * offset
        p.Parent = holder
        p.LocalTransparencyModifier = 0
        local w = Instance.new("Weld")
        w.Part0 = base
        w.Part1 = p
        w.C0 = offset
        w.Parent = p
        return p
    end
    local function visible(part) return part and part.Transparency < 1 end

    local head = find("Head")
    local torso = find("UpperTorso", "Torso")
    local hip = find("LowerTorso", "Torso")

    -- skin color
    if th.skin then
        local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
        bc.HeadColor3 = th.skin
        bc.TorsoColor3 = th.skin
        bc.LeftArmColor3, bc.RightArmColor3 = th.skin, th.skin
        bc.LeftLegColor3, bc.RightLegColor3 = th.skin, th.skin
        bc.Parent = char
    end

    -- glowing wrist / ankle bands
    if th.bands then
        local bandColor = th.bandColor or th.glow
        for _, limb in ipairs({
            find("LeftLowerArm", "Left Arm"), find("RightLowerArm", "Right Arm"),
            find("LeftLowerLeg", "Left Leg"), find("RightLowerLeg", "Right Leg"),
        }) do
            if visible(limb) then
                piece(limb, Vector3.new(limb.Size.X * 1.12, 0.14, limb.Size.Z * 1.12),
                    CFrame.new(0, -limb.Size.Y * 0.36, 0), bandColor, Enum.Material.Neon, nil, nil, 0.05)
            end
        end
    end

    -- glowing belt
    if th.belt and hip then
        local y = (hip.Name == "Torso") and -hip.Size.Y * 0.42 or hip.Size.Y * 0.12
        piece(hip, Vector3.new(hip.Size.X * 1.06, 0.16, hip.Size.Z * 1.08), CFrame.new(0, y, 0), th.glow, Enum.Material.Neon)
        piece(hip, Vector3.new(0.34, 0.24, 0.06), CFrame.new(0, y, -hip.Size.Z * 0.54 - 0.03), th.glow2 or th.glow, Enum.Material.Neon)
    end

    -- halo ring above the head
    if th.halo and head then
        local y = head.Size.Y * 0.5 + 1.05
        local n, r = 16, 0.72
        for i = 1, n do
            local a = (i / n) * math.pi * 2
            piece(head, Vector3.new(0.17, 0.17, 0.17), CFrame.new(math.cos(a) * r, y, math.sin(a) * r),
                th.haloColor or th.glow, Enum.Material.Neon, Enum.PartType.Ball)
        end
    end

    -- floating glowing eyes (for the headless outfits)
    if th.eyes and head then
        for _, x in ipairs({ -0.2, 0.2 }) do
            piece(head, Vector3.new(0.2, 0.13, 0.08), CFrame.new(x, 0.12, -head.Size.Z * 0.5 + 0.02), th.glow, Enum.Material.Neon, Enum.PartType.Ball)
        end
    end

    -- horns: bigger + fire on top of them
    if th.hornScale then
        local horns = char:FindFirstChild("AuFfitAccessory")
        if horns and horns:IsA("BasePart") then
            pcall(function()
                local mesh = horns:FindFirstChildWhichIsA("SpecialMesh")
                if mesh then
                    if horns:GetAttribute("MoonBaseScale") == nil then horns:SetAttribute("MoonBaseScale", mesh.Scale) end
                    mesh.Scale = horns:GetAttribute("MoonBaseScale") * th.hornScale
                elseif horns:IsA("MeshPart") then
                    horns.Size = horns.Size * th.hornScale
                end
            end)
            pcall(function()
                for _, child in ipairs(horns:GetDescendants()) do
                    if child:IsA("BasePart") then child.LocalTransparencyModifier = 0 end
                end
                horns.LocalTransparencyModifier = 0
            end)
        end
    end
    if th.hornFire and head then
        for _, x in ipairs({ -0.5, 0.5 }) do
            local p = piece(head, Vector3.new(0.2, 0.2, 0.2), CFrame.new(x, head.Size.Y * 0.5 + 0.9, -0.1), th.glow, Enum.Material.Neon, nil, nil, 1)
            local fire = Instance.new("Fire")
            fire.Color = th.glow
            fire.SecondaryColor = th.glow2 or th.glow
            fire.Size = 1.6
            fire.Heat = 6
            fire.Parent = p
        end
    end

    -- shark fin on the back
    if th.fin and torso then
        local z = torso.Size.Z * 0.5
        piece(torso, Vector3.new(0.14, 1.0, 0.9), CFrame.new(0, 0.25, z + 0.42) * CFrame.Angles(0, math.rad(180), 0),
            th.finColor or th.glow, Enum.Material.SmoothPlastic, nil, "WedgePart")
        piece(torso, Vector3.new(0.16, 0.08, 0.9), CFrame.new(0, -0.25, z + 0.42), th.glow, Enum.Material.Neon)
    end

    -- wings
    if th.wings and torso then
        local z = torso.Size.Z * 0.5 + 0.12
        local main = th.wings == "angel" and Color3.fromRGB(250, 250, 255) or Color3.fromRGB(16, 12, 18)
        local edge = th.wings == "angel" and (th.glow or Color3.fromRGB(255, 215, 90)) or th.glow
        for _, side in ipairs({ -1, 1 }) do
            for i, f in ipairs({ { len = 2.3, y = 0.55, ang = 28 }, { len = 1.9, y = 0.25, ang = 14 }, { len = 1.5, y = -0.05, ang = 2 } }) do
                local cf = CFrame.new(side * (0.45 + f.len * 0.42), f.y + 0.25, z + i * 0.04) * CFrame.Angles(0, 0, math.rad(side * f.ang))
                piece(torso, Vector3.new(f.len, 0.42, 0.08), cf, main, Enum.Material.SmoothPlastic)
                piece(torso, Vector3.new(f.len, 0.07, 0.1), cf * CFrame.new(0, 0.22, 0), edge, Enum.Material.Neon)
            end
        end
    end

    -- particles around the body
    if th.aura and torso then
        local p = piece(torso, Vector3.new(torso.Size.X, torso.Size.Y * 1.6, torso.Size.Z), CFrame.new(0, -0.4, 0), th.glow, Enum.Material.Neon, nil, nil, 1)
        local e = Instance.new("ParticleEmitter")
        e.Color = ColorSequence.new(th.glow, th.glow2 or th.glow)
        e.LightEmission = (th.aura == "smoke") and 0.2 or 1
        e.Rate = (th.aura == "smoke") and 10 or 14
        e.Lifetime = NumberRange.new(0.8, 1.5)
        e.Speed = NumberRange.new(0.4, 1.4)
        e.SpreadAngle = Vector2.new(180, 180)
        e.Acceleration = (th.aura == "bubble" or th.aura == "ember" or th.aura == "smoke") and Vector3.new(0, 2.5, 0) or Vector3.new(0, 0.5, 0)
        local s = (th.aura == "smoke") and 0.9 or ((th.aura == "bubble") and 0.22 or 0.16)
        e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, s), NumberSequenceKeypoint.new(1, 0) })
        e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, (th.aura == "smoke") and 0.55 or 0.1), NumberSequenceKeypoint.new(1, 1) })
        if th.aura == "spark" then e.Texture = "rbxasset://textures/particles/sparkles_main.dds" end
        e.Parent = p
    end

    -- soft colored light
    if th.light and torso then
        local holderPart = piece(torso, Vector3.new(0.2, 0.2, 0.2), CFrame.new(0, 0, 0), th.glow, Enum.Material.Neon, nil, nil, 1)
        local light = Instance.new("PointLight")
        light.Color = th.glow
        light.Brightness = 1
        light.Range = 8
        light.Shadows = false
        light.Parent = holderPart
    end
end


function applyOutfitByIndex(index)
    local cfg = OUTFITS[index]
    if not cfg then return end
    local char = LP.Character
    if not char then return end

    -- Vision complete skins handle their own assets; skip Moon body-skin wipe.
    if cfg.visionSkin then
        pcall(function() clearPreviousOutfitAssets(char) end)
        if cfg.customApply then cfg.customApply(char) end
        if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
        if type(scheduleRivalHubSave) == "function" then pcall(scheduleRivalHubSave)
        elseif _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
        return
    end

    -- Leaving a Vision skin: restore original look first
    pcall(function()
        if type(_G.MoonClearVisionSkin) == "function" and _G.MoonVisionSkinState
            and _G.MoonVisionSkinState.displaySkin and _G.MoonVisionSkinState.displaySkin ~= "Off" then
            _G.MoonClearVisionSkin()
        end
    end)

    clearPreviousOutfitAssets(char)
    for _, item in ipairs(char:GetChildren()) do
        if item:IsA("Accessory") and item.Name:sub(1, #TAG) ~= TAG then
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
        if cfg.bubbleHat then addBubbleHair(char, cfg.bubbleHat, "BubbleSkinChanger_Hat") end
        if cfg.korbloxHeadless then pcall(applyBubbleKorbloxHeadless, char) end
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
    if cfg.blueFire then pcall(addBlueHeadFire, char) end
    if outfitSelectorLabel then outfitSelectorLabel.Text = cfg.label end
end

-- every outfit (except OFF) gets the VEXA DUELS print + instant save
do
    local _coreApplyOutfit = applyOutfitByIndex
    function applyOutfitByIndex(index)
        _coreApplyOutfit(index)
        local char = LP.Character
        -- new looks for Outfits 1-8 (the Arabic Outfit 9 keeps its own look, never themed)
                if index ~= 1 and char then pcall(addMoonHubPrint, char) end
        if _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
    end
end


-- ============================================================
-- Moon skins (Black / White) keep-alive (v225)
-- Head + right leg + head accessories stay hidden, and the skin (body color,
-- no shirt/pants, VEXA DUELS print) is rebuilt automatically whenever the game
-- resets it: ragdoll, bat hit, stun, Medusa, limb rebuild, etc.
-- ============================================================
;(function()
    local RunService = game:GetService("RunService")
    local lastApply = 0
    local acc = 0
    local RIGHT_LEG = {"RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg"}

    local function activeSkin()
        local cfg = OUTFITS[currentOutfitIndex]
        if not cfg then return nil end
        -- Skin 1 = Moon black body, Skin 2 = Moon white body
        if cfg.label == "Skin 1" or cfg.label == "Black" then return "Marhoob", Color3.fromRGB(10, 10, 12) end
        if cfg.label == "Skin 2" or cfg.label == "White" then return "White", Color3.fromRGB(250, 250, 252) end
        return nil
    end

    local cacheChar, cacheList, cacheAt = nil, {}, 0

    local function rebuild(char)
        local list = {}
        local function add(p)
            if p and p:IsA("BasePart") then
                list[#list + 1] = p
                for _, c in ipairs(p:GetChildren()) do
                    if c:IsA("Decal") or c:IsA("Texture") then list[#list + 1] = c end
                end
            end
        end
        add(char:FindFirstChild("Head"))
        for _, n in ipairs(RIGHT_LEG) do add(char:FindFirstChild(n)) end
        for _, a in ipairs(char:GetChildren()) do
            if a:IsA("Accessory") and a.Name:sub(1, #TAG) ~= TAG then
                for _, d in ipairs(a:GetDescendants()) do add(d) end
            end
        end
        cacheChar, cacheList, cacheAt = char, list, tick()
    end

    local function hideAll(char)
        if cacheChar ~= char or tick() - cacheAt > 0.25 then rebuild(char) end
        for i = 1, #cacheList do
            local p = cacheList[i]
            if p.Transparency ~= 1 then p.Transparency = 1 end
            if p:IsA("BasePart") and p.LocalTransparencyModifier ~= 1 then
                p.LocalTransparencyModifier = 1
            end
        end
    end

    local function intact(char, holderName, color)
        if not char:FindFirstChild(TAG .. holderName) then return false end
        local bc = char:FindFirstChildWhichIsA("BodyColors")
        if not bc or bc.TorsoColor3 ~= color or bc.HeadColor3 ~= color
            or bc.LeftLegColor3 ~= color or bc.RightLegColor3 ~= color then
            return false
        end
        for _, item in ipairs(char:GetChildren()) do
            if item:IsA("Shirt") and item.ShirtTemplate ~= "" then return false end
            if item:IsA("Pants") and item.PantsTemplate ~= "" then return false end
            if item:IsA("ShirtGraphic") and item.Graphic ~= "" then return false end
        end
        local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("LowerTorso")
        if torso and not torso:FindFirstChild(TAG .. "logo") then return false end
        return true
    end

    RunService.RenderStepped:Connect(function(dt)
        local holderName, color = activeSkin()
        if not holderName then return end
        if _G._AmbitiousInstantResetBusy then return end
        local char = LP.Character
        if not char or not char.Parent then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return end
        if not char:FindFirstChild("Head") then return end

        pcall(hideAll, char)   -- every frame: head / leg never flash back

        acc = acc + dt
        if acc < 0.1 then return end
        acc = 0
        local ok, good = pcall(intact, char, holderName, color)
        if ok and not good and tick() - lastApply > 0.4 then
            lastApply = tick()
            pcall(applyOutfitByIndex, currentOutfitIndex)
        end
    end)
end)()


-- ============================================================
-- FIRST RUN DEFAULTS: every feature OFF
-- ============================================================
speedMode = false
antiRagdollMode = "off"
antiDieEnabled = false
antiBatEnabled = false
antiFlingEnabled = false
antiVoidEnabled = false
jumpEnabled = false
laggerToggled = false
laggerCarryToggled = false
medusaCounterEnabled = false
batCounterEnabled = false
batCounterMode = 3 -- 1=bat hit only, 2=medusa only, 3=bat or medusa (all reply with BAT)
_G.batCounterMode = 3
autoLeftEnabled = false
autoRightEnabled = false
autoBatEnabled = false
-- A single pending action is kept while carrying; it resumes on the exact
-- Stealing attribute change instead of polling or waiting for a timer.
local moonPendingCarryResume = nil
-- While holding, a pressed feature is ONLY remembered here (its real *Enabled flag stays false),
-- so nothing else in the script (speed / motion / anti-fling) reacts until the brainrot is dropped.
function moonPendingVisual(name, on)
    if name == "AutoLeft" then
        if autoLeftSetVisual then pcall(autoLeftSetVisual, on) end
        if mobSetAutoLeft then pcall(mobSetAutoLeft, on) end
    elseif name == "AutoRight" then
        if autoRightSetVisual then pcall(autoRightSetVisual, on) end
        if mobSetAutoRight then pcall(mobSetAutoRight, on) end
    elseif name == "AutoBat" then
        if autoBatSetVisual then pcall(autoBatSetVisual, on) end
        if mobSetAutoBat then pcall(mobSetAutoBat, on) end
    end
end
function moonTogglePending(name)
    local old = moonPendingCarryResume
    if old == name then
        moonPendingCarryResume = nil
        moonPendingVisual(name, false)
        return
    end
    if old then moonPendingVisual(old, false) end
    moonPendingCarryResume = name
    moonPendingVisual(name, true)
end
antiLagEnabled = false
removeAccessoriesEnabled = false
stretchEnabled = false
stretchFOV = 120
uiLocked = false
mobileButtonsLocked = false
uiScaleValue = 91
stealBarScaleValue = 81
_G.RivalHubMobileHideList = {}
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
if CONFIG then CONFIG.AUTO_STEAL_ENABLED = false end
if type(Steal) == "table" then Steal.AutoStealEnabled = false end
currentAnimPack = "Off"
neonWeatherEnabled = false
skyTheme = "Off"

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

--=========================================================
--  Infinite Jump (lógica portada de Clean Anti Bat)
--  PreSimulation + IsKeyDown(Space/ButtonA) + hum.Jump
--=========================================================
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

function InfiniteJump.setMode(_mode)
    InfiniteJump.mode = "hold"
end

function InfiniteJump.isRunning() return InfiniteJump.enabled == true end

InfiniteJump.stop()

function getActiveMoveSpeed()
    if laggerCarryToggled then return LAGGER_CARRY_SPEED
    elseif laggerToggled then return LAGGER_SPEED
    elseif speedMode then return CS
    else return NS end
end

function getSpeedModeName()
    if laggerToggled or laggerCarryToggled then return "LAGGER"
    elseif speedMode then return "CARRY"
    else return "NORMAL" end
end

local _s2VelState = _G.__RivalHubSpeedHookState
if type(_s2VelState) ~= "table" then
    _s2VelState = {
        hooked = false,
        velChecked = setmetatable({}, { __mode = "k" }),
        root = nil,
        v = _V3zero,
    }
    _G.__RivalHubSpeedHookState = _s2VelState
end
local _velChecked = _s2VelState.velChecked
local _hookedVelParts = {}

local _hookVelSupported = nil
local function _hookVelHRP(hrp)
    if not hrp then return end
    _s2VelState.root = hrp
    _velChecked[hrp] = true
    if _s2VelState.hooked then return end
    if type(getrawmetatable) ~= "function" or type(setreadonly) ~= "function"
       or type(newcclosure) ~= "function" or type(checkcaller) ~= "function" then
        return
    end
    local ok = pcall(function()
        local mt = getrawmetatable(game)
        if not mt then return end

        setreadonly(mt, false)

        local originalIndex = rawget(mt, "__index")
        local originalNewIndex = rawget(mt, "__newindex")

        local function isOurRoot(t, k)
            local tk = tostring(k)
            if tk ~= "AssemblyLinearVelocity" and tk ~= "Velocity" then return false end
            if typeof(t) ~= "Instance" or not t:IsA("BasePart") then return false end
            local tn = t.Name
            if tn ~= "HumanoidRootPart" and tn ~= "Torso" and tn ~= "UpperTorso" then return false end
            local char = LP.Character
            return char ~= nil and t:IsDescendantOf(char)
        end

        if type(originalIndex) == "function" or type(originalIndex) == "table" then
            local replacementIndex = newcclosure(function(self, key)
                if not checkcaller() then
                    local good, mine = pcall(isOurRoot, self, key)
                    if good and mine then return _s2VelState.v end
                end
                if type(originalIndex) == "function" then
                    return originalIndex(self, key)
                else
                    return originalIndex[key]
                end
            end)
            mt.__index = replacementIndex
        end

        if type(originalNewIndex) == "function" then
            local replacementNewIndex = newcclosure(function(self, key, value)
                if not checkcaller() then
                    local good, mine = pcall(isOurRoot, self, key)
                    if good and mine then
                        _s2VelState.v = value
                        return
                    end
                end
                return originalNewIndex(self, key, value)
            end)
            mt.__newindex = replacementNewIndex
        end

        setreadonly(mt, true)
        _s2VelState.hooked = true
    end)
    if not ok then _s2VelState.hooked = false end
end

local function _setupVelChecked(char)
    _velChecked = setmetatable({}, { __mode = "k" })
    _s2VelState.velChecked = _velChecked
    if not char then _s2VelState.root = nil; return nil end
    local hrp = char:WaitForChild("HumanoidRootPart", 5)
    if hrp then
        _s2VelState.root = hrp
        _velChecked[hrp] = true
    end
    return hrp
end

if LP.Character then
    local _hrp0 = _setupVelChecked(LP.Character)
    _hookVelHRP(_hrp0)
end

local function _isRagdollState(hum)
    if not hum then return true end
    local st = hum:GetState()
    return hum.PlatformStand
        or st == Enum.HumanoidStateType.Physics
        or st == Enum.HumanoidStateType.Ragdoll
        or st == Enum.HumanoidStateType.FallingDown
end

local function _applyVelocitySpeed(dir, speed, hrp)
    if not hrp or not hrp.Parent then return end
    if autoBatEnabled then
        _G._AmbitiousAntiBatDesiredXZ = nil
        _G.MoonHubSpeedIntended = nil
        return
    end
    if type(speed) ~= "number" or speed ~= speed or speed <= 0 or speed == math.huge then return end

    local antiBatPulse = _G.MoonHubAntiBatPulsing == true or _G._AmbitiousAntiBatSpiking == true
    local verticalVelocity = hrp.AssemblyLinearVelocity.Y
    if _G._ZurichHub_MovementBlocked == true or _G._CrystalHub_MovementBlocked == true then
        _G._AmbitiousAntiBatDesiredXZ = nil
        _G.MoonHubSpeedIntended = nil
        if not antiBatPulse then
            hrp.AssemblyLinearVelocity = _V3new(0, math.min(verticalVelocity, 0), 0)
        end
        return
    end

    if dir and dir.Magnitude > 0.05 then
        pcall(function()
            if hrp.SetNetworkOwner then hrp:SetNetworkOwner(LP) end
        end)
        local unit = dir.Unit
        local _target = _V3new(unit.X * speed, verticalVelocity, unit.Z * speed)
        local now = os.clock()
        _G.MoonHubSpeedIntended = { t = now, v = _target }
        _G._AmbitiousAntiBatDesiredXZ = _V3new(_target.X, 0, _target.Z)
        if _G.VX7MotionCompat then _G.VX7MotionCompat.lastMoveDir = dir end
        lastMoveDir = dir
        if not antiBatPulse then
            hrp.AssemblyLinearVelocity = _target
        end
        local visibleSpeed = math.min(speed, 20)
        _s2VelState.v = _V3new(unit.X * visibleSpeed, verticalVelocity, unit.Z * visibleSpeed)
        _G.__RivalHubLiveSpeed = { t = now, v = speed }
    else
        _G._AmbitiousAntiBatDesiredXZ = nil
        _G.MoonHubSpeedIntended = nil
        _s2VelState.v = _V3new(0, verticalVelocity, 0)
        if not antiBatPulse then
            hrp.AssemblyLinearVelocity = _V3new(0, verticalVelocity, 0)
        end
    end
end

function getAutoPathSpeed()
    if laggerCarryToggled or laggerToggled then return LAGGER_SPEED end
    return NS
end

ANIM_PACKS = {
    -- 5 packs only (from Ambitious) — no extras
    ["Pack1"] = {
        idle1="rbxassetid://619542203", idle2="rbxassetid://619542203",
        walk="rbxassetid://619544080", run="rbxassetid://619543231",
        jump="rbxassetid://619542888", fall="rbxassetid://619541867",
        climb="rbxassetid://619542203", swim="rbxassetid://619542203", swimidle="rbxassetid://619542203",
    },
    ["Pack2"] = {
        idle1="rbxassetid://754637456", idle2="rbxassetid://754637456",
        walk="rbxassetid://754636298", run="rbxassetid://754635032",
        jump="rbxassetid://754637084", fall="rbxassetid://754636589",
        climb="rbxassetid://754637456", swim="rbxassetid://754637456", swimidle="rbxassetid://754637456",
    },
    ["Pack3"] = {
        idle1="rbxassetid://1113742618", idle2="rbxassetid://1113742618",
        walk="rbxassetid://1113741192", run="rbxassetid://1113740510",
        jump="rbxassetid://1113742359", fall="rbxassetid://1113742092",
        climb="rbxassetid://1113742618", swim="rbxassetid://1113742618", swimidle="rbxassetid://1113742618",
    },
    ["Pack4"] = {
        idle1="rbxassetid://126354114956642", idle2="rbxassetid://126354114956642",
        walk="rbxassetid://106810508343012", run="rbxassetid://124765145869332",
        jump="rbxassetid://115715495289805", fall="rbxassetid://93993406355955",
        climb="rbxassetid://126354114956642", swim="rbxassetid://126354114956642", swimidle="rbxassetid://126354114956642",
    },
    ["Pack5"] = {
        idle1="rbxassetid://619535834", idle2="rbxassetid://619535834",
        walk="rbxassetid://619537468", run="rbxassetid://619536621",
        jump="rbxassetid://619536283", fall="rbxassetid://619535616",
        climb="rbxassetid://619535834", swim="rbxassetid://619535834", swimidle="rbxassetid://619535834",
    },
}

ANIM_PACK_ORDER = {{"Off", "Off"}, {"Pack1", "Pack1"}, {"Pack2", "Pack2"}, {"Pack3", "Pack3"}, {"Pack4", "Pack4"}, {"Pack5", "Pack5"}}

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
    -- keep VX7 visual system in sync for walk packs
    pcall(function()
        if type(VX7PlayerAnim) == "table" then
            VX7PlayerAnim.enabled = (packName ~= nil and packName ~= "Off" and packName ~= "Unwalk")
            if packName == "Pack1" or packName == "Pack2" or packName == "Pack3" or packName == "Pack4" or packName == "Pack5" then
                VX7PlayerAnim.mode = packName
            end
        end
    end)
    pcall(function()
        if _G.VexaSetAnimPack then _G.VexaSetAnimPack(packName) end
    end)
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

-- Ambitious-style flat binds (source of truth)
DEFAULT_KB_FLAT = {
    DropBrainrot = Enum.KeyCode.X,
    AutoLeft     = Enum.KeyCode.Z,
    AutoRight    = Enum.KeyCode.C,
    TPFloor      = Enum.KeyCode.F,
    GuiHide      = Enum.KeyCode.LeftControl,
    CarryToggle  = Enum.KeyCode.Q,
    LaggerMode   = Enum.KeyCode.R,
    Aimbot       = Enum.KeyCode.E,
    InstantReset = Enum.KeyCode.G,
    AimbotBypass = Enum.KeyCode.V,
}
_G.RivalBindMap = {}
for __id, __key in pairs(DEFAULT_KB_FLAT) do
    _G.RivalBindMap[__id] = __key
end

DEFAULT_KB = {
    DropBrainrot = {kb = DEFAULT_KB_FLAT.DropBrainrot, gp = nil},
    AutoLeft     = {kb = DEFAULT_KB_FLAT.AutoLeft, gp = nil},
    AutoRight    = {kb = DEFAULT_KB_FLAT.AutoRight, gp = nil},
    TPFloor      = {kb = DEFAULT_KB_FLAT.TPFloor, gp = nil},
    GuiHide      = {kb = DEFAULT_KB_FLAT.GuiHide, gp = nil},
    CarryToggle  = {kb = DEFAULT_KB_FLAT.CarryToggle, gp = nil},
    LaggerMode   = {kb = DEFAULT_KB_FLAT.LaggerMode, gp = nil},
    Aimbot       = {kb = DEFAULT_KB_FLAT.Aimbot, gp = nil},
    InstantReset = {kb = DEFAULT_KB_FLAT.InstantReset, gp = nil},
    AimbotBypass = {kb = DEFAULT_KB_FLAT.AimbotBypass, gp = nil},
}

KB = {
    DropBrainrot = {kb = DEFAULT_KB.DropBrainrot.kb, gp = nil},
    AutoLeft     = {kb = DEFAULT_KB.AutoLeft.kb, gp = nil},
    AutoRight    = {kb = DEFAULT_KB.AutoRight.kb, gp = nil},
    TPFloor      = {kb = DEFAULT_KB.TPFloor.kb, gp = nil},
    GuiHide      = {kb = DEFAULT_KB.GuiHide.kb, gp = nil},
    CarryToggle  = {kb = DEFAULT_KB.CarryToggle.kb, gp = nil},
    LaggerMode   = {kb = DEFAULT_KB.LaggerMode.kb, gp = nil},
    Aimbot       = {kb = DEFAULT_KB.Aimbot.kb, gp = nil},
    InstantReset = {kb = DEFAULT_KB.InstantReset.kb, gp = nil},
    AimbotBypass = {kb = DEFAULT_KB.AimbotBypass.kb, gp = nil},
}
_G.RivalHubKB = KB
_G.KB = KB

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

-- (removed) workspace:WaitForChild("Plots") froze the whole script on any map without a Plots folder.
-- The folder is looked up lazily (and nil-safe) by getPlotsRoot() below.
local stealConnection = nil

local Steal = {
    AutoStealEnabled = false,
    StealRadius = CONFIG.STEAL_RANGE,
    StealDuration = 1.3,
    StealDelay = 0.25,
    Data = {}
}

local isStealing = false
local autoStealMode = "V2" -- V1 = Moon, V2 = Violette, V3 = Rival Auto Steal (stop @ 75%)
_G.MoonHubAutoStealMode = "V2"
local AUTO_STEAL_V1_RADIUS = 10 -- locked forever for V1
local autoStealRadiusRow = nil -- UI row shown only on V2 (editable radius)

-- Rival Auto Steal V3 stop point: 75% of hold duration
local rivalAutoGrabStopEnabled = true
local rivalAutoGrabSetDelayRadius = 9
local rivalAutoGrabStopFrac = 0.75 -- stop/hold phase at 75%

local function getAutoStealRadius()
    if autoStealMode == "V1" then
        return AUTO_STEAL_V1_RADIUS
    end
    -- V2 + V3 use saved CONFIG radius
    return tonumber(CONFIG and CONFIG.STEAL_RANGE) or tonumber(Steal and Steal.StealRadius) or 61
end

local function syncAutoStealRadiusUI()
    local show = (autoStealMode == "V2" or autoStealMode == "V3")
    if autoStealRadiusRow then
        autoStealRadiusRow.Visible = show
    end
    if show then
        if not tonumber(CONFIG.STEAL_RANGE) then CONFIG.STEAL_RANGE = 61 end
        local r = tonumber(CONFIG.STEAL_RANGE) or 61
        Steal.StealRadius = r
        if radInput then radInput.Text = tostring(r) end
    else
        Steal.StealRadius = AUTO_STEAL_V1_RADIUS
        if radInput then radInput.Text = tostring(AUTO_STEAL_V1_RADIUS) end
    end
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

do
-- ===== Auto Steal (V1 Moon Grab + V2 Violette) =====
local autoStealStopProgress = 0.73 -- (V2 only)
local V1_STEAL_START_PROGRESS = 0.60 -- V1: bar starts at exactly 60% on reaching the animal
local _stealLastScan = 0
local _stealPromptData = setmetatable({}, { __mode = "k" })

local function setProgress(value)
    value = _clamp(tonumber(value) or 0, 0, 1)
    updateStealProgress(value, value > 0 and "STEALING" or "READY")
end

local V2Grab = {
    busy = false,
    active = false,
    progress = 0,
    paused = false,
    pauseTime = nil,
    generation = 0,
    phase = "idle",
    data = setmetatable({}, { __mode = "k" }),
}
local V2GrabConfig = {
    STEAL_DURATION = 1.3,
    HOLD_TARGET = 0.8,
    TRIGGER_RADIUS = 18,
    PAUSE_TIMEOUT = 3.0,
    COOLDOWN = 0.05,
}

local function v2PromptDistance(prompt)
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root or not prompt then return math.huge end
    local pos = nil
    local parent = prompt.Parent
    if parent then
        if parent:IsA("BasePart") then
            pos = parent.Position
        elseif parent.Parent and parent.Parent:IsA("BasePart") then
            pos = parent.Parent.Position
        else
            local ok, pv = pcall(function()
                if parent:IsA("Model") then return parent:GetPivot().Position end
                return nil
            end)
            if ok then pos = pv end
        end
    end
    if not pos then
        pcall(function()
            local att = prompt:FindFirstAncestorWhichIsA("BasePart")
            if att then pos = att.Position end
        end)
    end
    if not pos then return math.huge end
    return (root.Position - pos).Magnitude
end

local function v2GrabGetCallbacks(prompt)
    local data = V2Grab.data[prompt]
    if data then return data end
    data = { hold = {}, trigger = {}, ready = true }
    pcall(function()
        if type(getconnections) == "function" then
            for _, conn in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                if conn.Function then table.insert(data.hold, conn.Function) end
            end
            for _, conn in ipairs(getconnections(prompt.Triggered)) do
                if conn.Function then table.insert(data.trigger, conn.Function) end
            end
        end
    end)
    V2Grab.data[prompt] = data
    return data
end

local function v2FireSteal(prompt, podName, data)
    pcall(function()
        for _, callback in ipairs(data.trigger) do
            task.spawn(function() pcall(callback) end)
        end
        local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
        if remote and podName then
            pcall(function() remote:FireServer(podName) end)
        end
        if prompt then
            pcall(function() prompt:InputHoldBegin() end)
            pcall(function() prompt:Fire() end)
            pcall(function() prompt:InputHoldEnd() end)
        end
    end)
end

local function v2GrabExecuteSteal(prompt, podName)
    if V2Grab.busy or not Steal.AutoStealEnabled or not prompt or not prompt.Parent then return end
    local data = v2GrabGetCallbacks(prompt)
    if not data.ready then return end

    data.ready = false
    V2Grab.busy = true
    V2Grab.active = true
    V2Grab.progress = 0
    V2Grab.paused = false
    V2Grab.pauseTime = nil
    V2Grab.phase = "holding"
    V2Grab.generation = V2Grab.generation + 1
    local runGen = V2Grab.generation
    local startTime = tick()
    local pauseArmed = true
    local fired = false
    isStealing = true
    setProgress(0)

    task.spawn(function()
        for _, callback in ipairs(data.hold) do
            task.spawn(function() pcall(callback) end)
        end
        pcall(function()
            if prompt.InputHoldBegin then prompt:InputHoldBegin() end
        end)

        while runGen == V2Grab.generation
            and Steal.AutoStealEnabled
            and prompt.Parent do -- V2 only

            local skipProgress = false
            local dist = v2PromptDistance(prompt)

            if V2Grab.paused then
                if dist <= V2GrabConfig.TRIGGER_RADIUS then
                    V2Grab.paused = false
                    V2Grab.pauseTime = nil
                    V2Grab.phase = "finishing"
                    startTime = tick() - (V2GrabConfig.HOLD_TARGET * V2GrabConfig.STEAL_DURATION)
                else
                    if not V2Grab.pauseTime then
                        V2Grab.pauseTime = tick()
                    elseif tick() - V2Grab.pauseTime >= V2GrabConfig.PAUSE_TIMEOUT then
                        break
                    end
                    V2Grab.progress = V2GrabConfig.HOLD_TARGET
                    setProgress(V2Grab.progress)
                    task.wait(0.05)
                    skipProgress = true
                end
            end

            if not skipProgress then
                local progress = _clamp((tick() - startTime) / V2GrabConfig.STEAL_DURATION, 0, 1)
                V2Grab.progress = progress
                setProgress(progress)

                if pauseArmed and progress >= V2GrabConfig.HOLD_TARGET then
                    if dist <= V2GrabConfig.TRIGGER_RADIUS then
                        pauseArmed = false
                        V2Grab.paused = false
                        V2Grab.phase = "finishing"
                    else
                        pauseArmed = false
                        V2Grab.paused = true
                        V2Grab.pauseTime = tick()
                        V2Grab.progress = V2GrabConfig.HOLD_TARGET
                        setProgress(V2Grab.progress)
                        V2Grab.phase = "waitingRange"
                    end
                elseif progress >= 1 then
                    V2Grab.phase = "triggering"
                    v2FireSteal(prompt, podName, data)
                    fired = true
                    break
                end
            end
            task.wait(0.05)
        end

        pcall(function()
            if prompt and prompt.Parent and prompt.InputHoldEnd then prompt:InputHoldEnd() end
        end)

        V2Grab.active = false
        V2Grab.busy = false
        V2Grab.paused = false
        V2Grab.pauseTime = nil
        data.ready = true
        isStealing = false
        V2Grab.phase = fired and "success" or "failed"
        task.wait(V2GrabConfig.COOLDOWN)
        if runGen == V2Grab.generation then
            V2Grab.progress = 0
            setProgress(0)
            V2Grab.phase = "idle"
        end
    end)
end

-- cancel any in-progress steal (used when the V1/V2 mode is switched)
function _G.__RivalStealResetState()
    isStealing = false
    V2Grab.generation = V2Grab.generation + 1
    V2Grab.busy = false
    V2Grab.active = false
    setProgress(0)
end

local function findNearestPrompt()
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local plots = getPlotsRoot()
    if not root or not plots then return nil, nil end

    local nearestPrompt, nearestDistance, nearestPodName = nil, _huge, nil
    for _, plot in ipairs(plots:GetChildren()) do
        if not isMyPlotByName(plot.Name) then
            local podiums = plot:FindFirstChild("AnimalPodiums")
            if podiums then
                for _, pod in ipairs(podiums:GetChildren()) do
                    pcall(function()
                        local base = pod:FindFirstChild("Base")
                        local spawnPart = base and base:FindFirstChild("Spawn")
                        if spawnPart and spawnPart:IsA("BasePart") then
                            local distance = (spawnPart.Position - root.Position).Magnitude
                            if distance <= getAutoStealRadius() and distance < nearestDistance then
                                local attachment = spawnPart:FindFirstChild("PromptAttachment")
                                if attachment then
                                    for _, child in ipairs(attachment:GetChildren()) do
                                        if child:IsA("ProximityPrompt") and child.ActionText and child.ActionText:find("Steal") then
                                            nearestPrompt = child
                                            nearestDistance = distance
                                            nearestPodName = pod.Name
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
    return nearestPrompt, nearestPodName
end

local function getPromptData(prompt)
    local data = _stealPromptData[prompt]
    if data then return data end
    data = { hold = {}, trigger = {}, ready = true }
    _stealPromptData[prompt] = data
    pcall(function()
        if getconnections then
            for _, connection in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                if connection.Function then table.insert(data.hold, connection.Function) end
            end
            for _, connection in ipairs(getconnections(prompt.Triggered)) do
                if connection.Function then table.insert(data.trigger, connection.Function) end
            end
        end
    end)
    return data
end

local function fireSteal(prompt, podName, data)
    pcall(function()
        for _, callback in ipairs(data.trigger) do task.spawn(callback) end
        local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
        if remote and podName then remote:FireServer(podName) end
        if prompt then prompt:Fire() end
    end)
end


-- ===== Auto Steal V2 (Violette half-hold steal) =====
local VioletteSteal = {
    StealDuration = 0.2,
    HalfFireRange = 10,
    HalfHoldMin = 1.3,
    HalfHoldMax = 2.6,
    HalfEntryDelay = 0.1,
    Data = setmetatable({}, { __mode = "k" }),
}
local violetteStealStartTime = nil

local function violettePromptDist(prompt)
    local char = LP.Character
    if not char then return math.huge end
    local root = char:FindFirstChild("HumanoidRootPart")
        or char:FindFirstChild("UpperTorso")
        or char:FindFirstChild("Torso")
    if not root then return math.huge end
    local part = prompt and prompt.Parent
    if part and part:IsA("Attachment") then part = part.Parent end
    if part and part:IsA("BasePart") then
        return (part.Position - root.Position).Magnitude
    end
    local ok, worldPos = pcall(function()
        return prompt.Parent and prompt.Parent.WorldPosition
    end)
    if ok and worldPos then
        return (worldPos - root.Position).Magnitude
    end
    return math.huge
end

local function violetteExecuteSteal(prompt)
    if isStealing or not prompt or not prompt.Parent then return end
    local data = VioletteSteal.Data[prompt]
    if not data then
        data = { hold = {}, trigger = {}, ready = true }
        VioletteSteal.Data[prompt] = data
        if getconnections then
            pcall(function()
                for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if c.Function then table.insert(data.hold, c.Function) end
                end
                for _, c in ipairs(getconnections(prompt.Triggered)) do
                    if c.Function then table.insert(data.trigger, c.Function) end
                end
            end)
        end
    end
    if not data.ready then return end
    data.ready = false
    isStealing = true
    violetteStealStartTime = tick()
    if type(updateStealProgress) == "function" then
        pcall(updateStealProgress, 0, "STEALING")
    end
    task.spawn(function()
        for _, fn in ipairs(data.hold) do task.spawn(fn) end
        task.wait(VioletteSteal.HalfHoldMin)
        local inRange = violettePromptDist(prompt) <= VioletteSteal.HalfFireRange
        while true do
            local elapsed = tick() - (violetteStealStartTime or tick())
            if elapsed > VioletteSteal.HalfHoldMax or not prompt.Parent then break end
            if type(updateStealProgress) == "function" then
                local p = math.clamp(elapsed / VioletteSteal.HalfHoldMax, 0, 1)
                pcall(updateStealProgress, p, "STEALING")
            end
            if violettePromptDist(prompt) <= VioletteSteal.HalfFireRange then
                if not inRange then task.wait(VioletteSteal.HalfEntryDelay) end
                for _, fn in ipairs(data.trigger) do task.spawn(fn) end
                break
            end
            task.wait()
        end
        task.wait(0.05)
        data.ready = true
        isStealing = false
        violetteStealStartTime = nil
        if type(updateStealProgress) == "function" then
            pcall(updateStealProgress, 0, "READY")
        end
    end)
end


-- ===== Auto Steal V3 (Rival Hub Auto Steal 1 — full, stop at 75%) =====
local function rivalV1ExecuteSteal(prompt, podName)
    if isStealing then return end
    if not Steal.AutoStealEnabled or not prompt or not prompt.Parent then return end

    if math.random(30) == 1 then
        for p in pairs(Steal.Data or {}) do
            if not p.Parent then Steal.Data[p] = nil end
        end
    end
    Steal.Data = Steal.Data or {}

    if not Steal.Data[prompt] then
        Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
        pcall(function()
            if getconnections then
                for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if c.Function then table.insert(Steal.Data[prompt].hold, c.Function) end
                end
                for _, c in ipairs(getconnections(prompt.Triggered)) do
                    if c.Function then table.insert(Steal.Data[prompt].trigger, c.Function) end
                end
            end
        end)
    end

    local data = Steal.Data[prompt]
    if not data.ready then return end
    data.ready = false
    isStealing = true

    if type(updateStealProgress) == "function" then
        pcall(updateStealProgress, 0, "STEALING")
    end

    task.spawn(function()
        for _, f in ipairs(data.hold) do task.spawn(f) end

        local startTime = (type(_tick) == "function" and _tick()) or tick()
        local duration = tonumber(Steal.StealDuration) or 1.3
        local stopTime = duration * (tonumber(rivalAutoGrabStopFrac) or 0.75)
        local promptFired = false
        local _clamp = math.clamp

        if rivalAutoGrabStopEnabled then
            while isStealing and Steal.AutoStealEnabled do
                local now = (type(_tick) == "function" and _tick()) or tick()
                local elapsed = now - startTime
                if elapsed >= stopTime then break end
                local progress = _clamp(elapsed / duration, 0, 1)
                if type(updateStealProgress) == "function" then
                    pcall(updateStealProgress, progress, "STEALING")
                end
                if not prompt.Parent or not prompt.Parent.Parent then break end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp and prompt.Parent and prompt.Parent.Parent and prompt.Parent.Parent:IsA("BasePart") then
                    if (hrp.Position - prompt.Parent.Parent.Position).Magnitude > (Steal.StealRadius or 61) then
                        break
                    end
                end
                task.wait()
            end

            local stopProgress = _clamp(stopTime / duration, 0, 1)
            if type(updateStealProgress) == "function" then
                pcall(updateStealProgress, stopProgress, "STEALING")
            end

            local phase2Timeout = math.max(2.99 - stopTime - math.max(duration - stopTime, 0), 0.05)
            local phase2Start = (type(_tick) == "function" and _tick()) or tick()

            while isStealing and Steal.AutoStealEnabled do
                local now = (type(_tick) == "function" and _tick()) or tick()
                if now - phase2Start >= phase2Timeout then
                    if type(updateStealProgress) == "function" then pcall(updateStealProgress, 0, "CANCELLED") end
                    data.ready = true
                    isStealing = false
                    task.wait()
                    local newPrompt, newName = findNearestPrompt()
                    if newPrompt then rivalV1ExecuteSteal(newPrompt, newName) end
                    return
                end
                if not prompt.Parent or not prompt.Parent.Parent then
                    isStealing = false
                    if type(updateStealProgress) == "function" then pcall(updateStealProgress, 0, "CANCELLED") end
                    data.ready = true
                    return
                end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp and prompt.Parent and prompt.Parent.Parent and prompt.Parent.Parent:IsA("BasePart") then
                    local dist = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
                    if dist <= (rivalAutoGrabSetDelayRadius or 9) then
                        break
                    elseif dist > (Steal.StealRadius or 61) then
                        isStealing = false
                        if type(updateStealProgress) == "function" then pcall(updateStealProgress, 0, "CANCELLED") end
                        data.ready = true
                        return
                    end
                end
                task.wait()
            end

            if isStealing and Steal.AutoStealEnabled then
                local fillStart = (type(_tick) == "function" and _tick()) or tick()
                local fillDuration = math.max(duration - stopTime, 0.05)
                while true do
                    local now = (type(_tick) == "function" and _tick()) or tick()
                    local fp = _clamp((now - fillStart) / fillDuration, 0, 1)
                    local totalProgress = stopProgress + fp * (1 - stopProgress)
                    if type(updateStealProgress) == "function" then
                        pcall(updateStealProgress, totalProgress, "STEALING")
                    end
                    if fp >= 1 and not promptFired then
                        promptFired = true
                        pcall(function()
                            for _, f in ipairs(data.trigger) do task.spawn(f) end
                            local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
                            if remote and podName then remote:FireServer(podName) end
                            if prompt and prompt.Fire then prompt:Fire() end
                        end)
                        break
                    end
                    task.wait()
                end
            end
        else
            while isStealing and Steal.AutoStealEnabled do
                local now = (type(_tick) == "function" and _tick()) or tick()
                local elapsed = now - startTime
                local progress = _clamp(elapsed / duration, 0, 1)
                if type(updateStealProgress) == "function" then
                    pcall(updateStealProgress, progress, "STEALING")
                end
                if not prompt.Parent or not prompt.Parent.Parent then break end
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp and prompt.Parent.Parent and prompt.Parent.Parent:IsA("BasePart") then
                    if (hrp.Position - prompt.Parent.Parent.Position).Magnitude > (Steal.StealRadius or 61) then break end
                end
                if elapsed >= duration and not promptFired then
                    promptFired = true
                    pcall(function()
                        for _, f in ipairs(data.trigger) do task.spawn(f) end
                        local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
                        if remote and podName then remote:FireServer(podName) end
                        if prompt and prompt.Fire then prompt:Fire() end
                    end)
                    break
                end
                task.wait()
            end
        end

        if type(updateStealProgress) == "function" then pcall(updateStealProgress, 0, "READY") end
        data.ready = true
        isStealing = false
    end)
end


local function executeSteal(prompt, podName)
    if not Steal.AutoStealEnabled or isStealing or not prompt or not prompt.Parent then return end
    if autoStealMode == "V2" then
        violetteExecuteSteal(prompt)
        return
    end
    if autoStealMode == "V3" then
        rivalV1ExecuteSteal(prompt, podName)
        return
    end
    -- V1 = current Moon grab path
    v2GrabExecuteSteal(prompt, podName)
end

function startAutoSteal()
    if autoStealMode ~= "V1" and autoStealMode ~= "V2" and autoStealMode ~= "V3" then autoStealMode = "V2" end
    _G.MoonHubAutoStealMode = autoStealMode
    stopAutoSteal()
    CONFIG.AUTO_STEAL_ENABLED = true
    Steal.AutoStealEnabled = true
    Steal.StealRadius = getAutoStealRadius()
    pcall(syncAutoStealRadiusUI)
    _stealLastScan = 0
    stealConnection = RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or isStealing then return end
        if autoStealMode == "V1" and V2Grab and V2Grab.busy then return end
        local now = os.clock()
        if now - _stealLastScan < 0.1 then return end
        _stealLastScan = now
        local p, n = findNearestPrompt()
        if p then
            pcall(executeSteal, p, n)
        end
    end)
    if pbFrame and savedProgressBarPos then
        pcall(function() pbFrame.Position = savedProgressBarPos end)
    end
    updateProgressBarVisibility()
    return true
end
end

function stopAutoSteal()
    CONFIG.AUTO_STEAL_ENABLED = false
    if stealConnection then
        pcall(function() stealConnection:Disconnect() end)
        stealConnection = nil
    end
    isStealing = false
    Steal.AutoStealEnabled = false
    CONFIG.AUTO_STEAL_ENABLED = false
    if type(updateStealProgress) == "function" then
        pcall(updateStealProgress, 0, "READY")
    end
    updateProgressBarVisibility()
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
if type(Conns) == "table" and Conns.batCounter then
    pcall(function() Conns.batCounter:Disconnect() end)
end
if _G.__RivalHubBatCounterV1Conn then
    pcall(function() _G.__RivalHubBatCounterV1Conn:Disconnect() end)
    _G.__RivalHubBatCounterV1Conn = nil
end
Conns = {autoSteal = nil, batCounter = nil, anchor = {}, progress = nil, autoLeft = nil, autoRight = nil}
keyButtonRefs = {}
progressFill = nil
progressPct = nil
progressStatus = nil
progressTween = nil
pbFrame = nil
speedLabel = nil
modeValLbl = nil
normalBox, carryBox, laggerBox, lagger2Box, radInput, batSpeedBox, uiScaleBox = nil, nil, nil, nil, nil, nil, nil
modeSelectBtn = nil
autoBatSetVisual, autoLeftSetVisual, autoRightSetVisual, setBatCounterVisual, setMedusaVisual = nil, nil, nil, nil, nil
setAntiRagVisual, setAntiLagVisual, setLockUIVisual, setInstaGrab = nil, nil, nil, nil
infJumpSetVisual = nil
autoStealModeBtn = nil
setAntiDieVisual = nil
setAntiBatVisual = nil
setAntiFlingVisual = nil
setESPVIsual = nil
setESPLineVisual = nil
mobSetAutoBat, mobSetAutoLeft, mobSetAutoRight, mobSetDropBR, mobSetTpDown, mobSetCarry, mobSetLagger1, mobSetLagger2, mobSetBatV2, mobSetAimbot = nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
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

function kbMatch(entryOrId, kc)
    if kc == nil then return false end
    local bound = nil
    if type(entryOrId) == "string" then
        bound = _G.RivalBindMap and _G.RivalBindMap[entryOrId]
    elseif type(entryOrId) == "table" then
        if type(KB) == "table" then
            for id, ent in pairs(KB) do
                if ent == entryOrId then
                    bound = _G.RivalBindMap and _G.RivalBindMap[id]
                    break
                end
            end
        end
        if bound == nil then bound = entryOrId.kb or entryOrId.gp end
    else
        bound = entryOrId
    end
    if not bound then return false end
    if bound == "MB3" then return kc == "MB3" or tostring(kc) == "MB3" end
    return bound == kc
end

-- Init bind map from KB defaults (single source of truth)
_G.RivalBindMap = _G.RivalBindMap or {}
local function syncBindMapFromKB()
    if type(KB) ~= "table" then return end
    for id, entry in pairs(KB) do
        if type(entry) == "table" then
            _G.RivalBindMap[id] = entry.kb or entry.gp
        end
    end
end
task.defer(syncBindMapFromKB)

function updateStealProgress(value, state)
    value = _clamp(tonumber(value) or 0, 0, 1)
    state = state or (value > 0 and "STEALING" or "READY")

    if progressTween then pcall(function() progressTween:Cancel() end) end
    if progressFill then
        local target = UDim2.new(value, 0, 1, 0)
        progressTween = TS:Create(progressFill, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = target})
        progressTween:Play()
        if state == "STEALING" then
            progressFill.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
        elseif state == "COMPLETE" then
            progressFill.BackgroundColor3 = Color3.fromRGB(220, 230, 240)
        elseif state == "CANCELLED" then
            progressFill.BackgroundColor3 = Color3.fromRGB(105, 110, 125)
        else
            progressFill.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
        end
    end
    if progressPct then progressPct.Text = _floor(value * 100 + 0.5) .. "%" end
    -- status text not used on Vexa Duels style bar (FPS/PING shown instead)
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

do
    local motion = {
        antiBatPulseActive = false,
        antiBatPulseEndedAt = 0,
        recoveryUntil = 0,
        lastMoveDir = _V3zero,
        moveKeys = {
            [Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true,
            [Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
            [Enum.KeyCode.Up] = true, [Enum.KeyCode.Left] = true,
            [Enum.KeyCode.Down] = true, [Enum.KeyCode.Right] = true,
        },
    }
    _G.VX7MotionCompat = motion

    -- A REAL hit (bat / Medusa) in progress, while Anti Ragdoll is ON. Aimbots must step
    -- aside on these frames: they keep writing velocity / angular velocity / AutoRotate and
    -- would otherwise fight Anti Ragdoll's recovery, so the hit lands "normally".
    -- Safety valve: after 0.8s of continuous "hit" the aimbot is let through again.
    function motion.isHardHit()
        if antiRagdollMode == nil or antiRagdollMode == "off" then
            motion._hardSince = nil
            return false
        end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 or _G._AmbitiousInstantResetBusy then
            motion._hardSince = nil
            return false
        end
        local hit = false
        local st
        pcall(function() st = hum:GetState() end)
        if hum.PlatformStand == true then
            hit = true
        elseif st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll then
            hit = not (motion.isAntiBatNoise and motion.isAntiBatNoise())
        end
        if not hit then
            local medT = tonumber(_G._AmbitiousMedusaHitTime) or 0
            if medT > 0 and (tick() - medT) < 0.5 then hit = true end
        end
        if not hit then
            motion._hardSince = nil
            return false
        end
        local now = os.clock()
        if not motion._hardSince then motion._hardSince = now end
        if now - motion._hardSince > 0.8 then return false end
        return true
    end
    _G.MoonHubHardHit = function() return motion.isHardHit() end

    function motion.isRagdolled(humanoid)
        if not humanoid then return false end
        local state
        pcall(function() state = humanoid:GetState() end)
        if humanoid.PlatformStand == true
            or state == Enum.HumanoidStateType.Physics
            or state == Enum.HumanoidStateType.Ragdoll
            or state == Enum.HumanoidStateType.FallingDown then
            return true
        end
        local endTime = LP:GetAttribute("RagdollEndTime")
        if endTime ~= nil then
            local ok, serverNow = pcall(function() return workspace:GetServerTimeNow() end)
            if ok and tonumber(endTime) and tonumber(endTime) > serverNow then return true end
        end
        return false
    end

    function motion.getMoveDirection(humanoid)
        local moveDirection = humanoid and humanoid.MoveDirection or _V3zero
        if moveDirection.Magnitude > 0 then
            motion.lastMoveDir = moveDirection
            lastMoveDir = moveDirection
        elseif antiRagdollMode ~= "off" and motion.lastMoveDir.Magnitude > 0 then
            local moveKeyDown = false
            for key in pairs(motion.moveKeys) do
                local ok, down = pcall(function() return UIS:IsKeyDown(key) end)
                if ok and down then moveKeyDown = true; break end
            end
            if moveKeyDown then moveDirection = motion.lastMoveDir end
        end
        return moveDirection
    end

    -- Anti Bat / Anti Ragdoll coordination: the Anti Bat velocity pulse can make the
    -- Humanoid briefly report Physics / FallingDown. That is NOT a real ragdoll, so
    -- Anti Ragdoll must ignore it. A real game ragdoll (RagdollEndTime in the future
    -- or ball-socket constraints on the character) is never ignored.
    function motion.isAntiBatNoise()
        if antiBatEnabled ~= true and _G.MoonHubAntiBatPulsing ~= true then return false end
        local inWindow = motion.antiBatPulseActive == true
            or _G.MoonHubAntiBatPulsing == true
            or _G._AmbitiousAntiBatSpiking == true
            or (os.clock() - (tonumber(motion.antiBatPulseEndedAt) or 0)) < 0.08
        if not inWindow then return false end
        local endTime = LP:GetAttribute("RagdollEndTime")
        if endTime ~= nil then
            local ok, serverNow = pcall(function() return workspace:GetServerTimeNow() end)
            if ok and tonumber(endTime) and tonumber(endTime) > serverNow then return false end
        end
        -- Medusa freeze / recent Medusa hit is always a real hit, never pulse noise.
        local medT = tonumber(_G._AmbitiousMedusaHitTime) or 0
        if medT > 0 and (tick() - medT) < 4 then return false end
        local char = LP.Character
        if char then
            -- PlatformStand is never produced by the Anti Bat pulse: it is the game's ragdoll.
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand == true then return false end
            for _, d in ipairs(char:GetDescendants()) do
                if d:IsA("BallSocketConstraint") then return false end
            end
        end
        return true
    end

    function motion.isRecoveryWindow()
        return os.clock() < (tonumber(motion.recoveryUntil) or 0)
    end

    function motion.beginRecovery()
        motion.recoveryUntil = os.clock() + 0.18
    end

    function motion.shouldPreserveMotion(humanoid)
        if motion.isHardHit() then return false end
        if autoBatEnabled == true or autoLeftEnabled == true or autoRightEnabled == true then return true end
        if _G._AmbitiousAntiBatSpiking == true
            or _G.MoonHubAntiBatPulsing == true
            or motion.antiBatPulseActive == true then
            return true
        end
        if autoTPEnabled == true or dropActive == true or _G.IsDropping == true
            or _G._AmbitiousZigZagFalling == true then
            return true
        end
        local speedEngine = _G.__RivalHubSpeedEngine
        local speedActive = speedMode == true or laggerToggled == true or laggerCarryToggled == true
            or (speedEngine and speedEngine.started == true)
        local intended = _G.MoonHubSpeedIntended
        if type(intended) == "table" and tonumber(intended.t)
            and (os.clock() - intended.t) <= 0.15 then
            speedActive = true
        end
        if speedActive and motion.getMoveDirection(humanoid).Magnitude > 0.05 then return true end
        return false
    end

    function motion.reset()
        motion.antiBatPulseActive = false
        motion.recoveryUntil = 0
        motion.lastMoveDir = _V3zero
    end
end

local AntiRagdollV1 = {}
AntiRagdollV1.__index = AntiRagdollV1

local BOOST_SPEED = 400
local AR_DEFAULT_SPEED = 16

local stateV1 = {
    active = false,
    isBoosting = false,
    savedWalkSpeed = nil,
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
    local _m = _G.VX7MotionCompat
    if _m and _m.isAntiBatNoise() then return false end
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
    local motion = _G.VX7MotionCompat
    if motion then motion.beginRecovery() end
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
        stateV1.savedWalkSpeed = hum.WalkSpeed
    end
    -- Keep the selected speed/automated movement owner from being overwritten by V1's boost.
    local preserveMotion = motion and motion.shouldPreserveMotion(hum)
    if preserveMotion then
        if stateV1.savedWalkSpeed ~= nil then hum.WalkSpeed = stateV1.savedWalkSpeed end
    else
        hum.WalkSpeed = BOOST_SPEED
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
                stateV1.cachedChar.humanoid.WalkSpeed = stateV1.savedWalkSpeed or AR_DEFAULT_SPEED
            end
            stateV1.savedWalkSpeed = nil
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
        stateV1.savedWalkSpeed = nil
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
        stateV1.cachedChar.humanoid.WalkSpeed = stateV1.savedWalkSpeed or AR_DEFAULT_SPEED
    end
    stateV1.isBoosting = false
    stateV1.savedWalkSpeed = nil
    if _G.VX7MotionCompat then _G.VX7MotionCompat.recoveryUntil = 0 end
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

function AntiRagdollV2.step(force)
    if not AntiRagdollV2.Enabled then return end
    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end
    if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then return end
    local state = hum:GetState()
    local now = _tick()
    local _m = _G.VX7MotionCompat
    -- force = Anti Bat just detected a real hit: never skip it as "pulse noise"
    if not force and _m and _m.isAntiBatNoise() then return end
    if state == Enum.HumanoidStateType.Physics or
       state == Enum.HumanoidStateType.Ragdoll or
       state == Enum.HumanoidStateType.FallingDown then
        if force or now - AntiRagdollV2.ResetCooldown > 0.15 then
            AntiRagdollV2.ResetCooldown = now
            local motion = _G.VX7MotionCompat
            if motion then motion.beginRecovery() end
            pcall(function()
                if hum:GetState() == Enum.HumanoidStateType.GettingUp then return end
                if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then return end
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                -- Vx7 ownership guard: do not zero velocity owned by Anti Bat,
                -- selected speed, Auto Left/Right, or another movement mode.
                local preserveMotion = motion and motion.shouldPreserveMotion(hum)
                if not preserveMotion then
                    root.Velocity = _V3zero
                    root.RotVelocity = _V3zero
                    root.AssemblyLinearVelocity = _V3zero
                    root.AssemblyAngularVelocity = _V3zero
                end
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
end

local function startAntiRagdollV2()
    if AntiRagdollV2.Connection then return end
    AntiRagdollV2.Enabled = true
    AntiRagdollV2.Connection = RunService.Heartbeat:Connect(function()
        AntiRagdollV2.step(false)
    end)
end

local function stopAntiRagdollV2()
    AntiRagdollV2.Enabled = false
    if AntiRagdollV2.Connection then
        AntiRagdollV2.Connection:Disconnect()
        AntiRagdollV2.Connection = nil
    end
    AntiRagdollV2.ResetCooldown = 0
    if _G.VX7MotionCompat then _G.VX7MotionCompat.recoveryUntil = 0 end
end

function setAntiRagdollMode(mode)
    if AntiRagdollV1.isRunning() then AntiRagdollV1.stop() end
    if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
    antiRagdollMode = mode
    if mode == "v1" then AntiRagdollV1.start()
    elseif mode == "v2" then startAntiRagdollV2() end
    if _G.updateAntiRagdollUI then _G.updateAntiRagdollUI(mode) end
    -- save removed
end

-- Instant Reset hooks: pause Anti Ragdoll while the character is being reset
-- (it would stand the body back up and cancel the reset). Mode/UI/save untouched.
_G.MoonHubPauseAntiRagdoll = function()
    pcall(function() if AntiRagdollV1.isRunning() then AntiRagdollV1.stop() end end)
    pcall(function() if AntiRagdollV2.Enabled then stopAntiRagdollV2() end end)
end
-- Anti Bat -> Anti Ragdoll hand-over. When Anti Bat steps aside because a hit landed,
-- Anti Ragdoll recovers in that very same frame (no waiting for the next Heartbeat).
_G.MoonHubAntiRagdollNow = function()
    pcall(function()
        if AntiRagdollV2.Enabled then AntiRagdollV2.step(true) end
    end)
    pcall(function()
        if AntiRagdollV1.isRunning() and isRagdolledV1() then forceExitRagdollV1() end
    end)
end
_G.MoonHubResumeAntiRagdoll = function()
    pcall(function()
        if antiRagdollMode == "v1" then
            if not AntiRagdollV1.isRunning() then AntiRagdollV1.start() end
        elseif antiRagdollMode == "v2" then
            if not AntiRagdollV2.Enabled then startAntiRagdollV2() end
        end
    end)
end


-- ============================================================
-- ============================================================


-- ============================================================
-- GROUND DETECTION (TP Down / Auto TP Down)
-- Prima si teletrasportava sempre a Y = -7 alla cieca: se stai sopra
-- una montagna o una piattaforma alta, -7 e' molto sotto il pavimento
-- reale, quindi sembra un no-clip attraverso mezza mappa.
-- Adesso si lancia un raycast verso il basso, si trova la Y reale del
-- suolo sotto di noi e ci si posiziona esattamente sopra.
-- Se sotto non c'e' niente (void) si torna al vecchio -7.
-- Tutto dentro un do-block + funzioni globali per non consumare
-- slot di local nel main chunk.
-- ============================================================
do
  local TP_DOWN_FALLBACK_Y = -7.00
  local TP_DOWN_MAX_DISTANCE = 4000
  local TP_DOWN_MAX_STEPS = 12

  -- Exclude sulle versioni nuove, Blacklist su quelle vecchie.
  local EXCLUDE_FILTER = (function()
    local ok, v = pcall(function() return Enum.RaycastFilterType.Exclude end)
    if ok and v then return v end
    local ok2, v2 = pcall(function() return Enum.RaycastFilterType.Blacklist end)
    if ok2 then return v2 end
    return nil
  end)()

  -- Altezza del centro dell'HumanoidRootPart quando si sta in piedi sul pavimento.
  local function standOffset(hum, hrp)
    local half = 1
    pcall(function() half = hrp.Size.Y * 0.5 end)
    if half <= 0 then half = 1 end
    local off = half * 3
    pcall(function()
      if hum and hum.RigType == Enum.HumanoidRigType.R6 then
        off = half * 3
      elseif hum then
        off = half + (hum.HipHeight or (half * 2))
      end
    end)
    -- SANITY CLAMP: l'InstantReset scrive HipHeight = 1e30 come exploit
    -- per uccidere il character. Se il TP Down parte durante quella
    -- finestra (fino a ~2s) leggeremmo 1e30 e la Y finale sarebbe assurda.
    -- Stesso discorso per NaN o valori negativi.
    if off ~= off or off < 1 or off > 12 then off = half * 3 end
    return off + 0.15
  end

  local function rayDown(fromY, x, z, filter)
    local params = RaycastParams.new()
    params.FilterDescendantsInstances = filter
    if EXCLUDE_FILTER then params.FilterType = EXCLUDE_FILTER end
    params.IgnoreWater = true
    pcall(function() params.RespectCanCollide = true end)
    local res
    pcall(function()
      res = Workspace:Raycast(Vector3.new(x, fromY, z), Vector3.new(0, -TP_DOWN_MAX_DISTANCE, 0), params)
    end)
    return res
  end

  -- Ritorna: Y a cui teletrasportarsi, Y del suolo, distanza dal suolo.
  -- Ritorna nil se sotto non c'e' nessun pavimento.
  function _G.AmbitiousGetGroundTPY(char, hrp, hum)
    char = char or LP.Character
    if not char then return nil end
    hrp = hrp or char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    hum = hum or char:FindFirstChildOfClass("Humanoid")

    -- Si escludono il proprio personaggio e quelli degli altri player,
    -- altrimenti si atterra sulla testa di qualcuno.
    local filter = {char}
    pcall(function()
      for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
          table.insert(filter, plr.Character)
        end
      end
    end)

    local origin = hrp.Position
    local halfY = 1
    pcall(function() halfY = hrp.Size.Y * 0.5 end)
    local startY = origin.Y - halfY - 0.1
    local groundY = nil

    for _ = 1, TP_DOWN_MAX_STEPS do
      local res = rayDown(startY, origin.X, origin.Z, filter)
      if not res then break end
      local part = res.Instance
      local skip = false
      if part then
        pcall(function()
          if part:IsA("BasePart") and part.CanCollide == false then skip = true end
          local model = part:FindFirstAncestorOfClass("Model")
          if model and model:FindFirstChildOfClass("Humanoid") then skip = true end
        end)
      else
        skip = true
      end
      if skip then
        if part then table.insert(filter, part) end
        startY = res.Position.Y - 0.05
      else
        groundY = res.Position.Y
        break
      end
    end

    if not groundY then return nil end
    local targetY = groundY + standOffset(hum, hrp)
    return targetY, groundY, (origin.Y - groundY)
  end

  -- Y finale da usare per il TP: suolo reale se c'e', altrimenti -7 come prima.
  -- Secondo valore = true se il suolo e' stato trovato davvero.
  function _G.AmbitiousResolveTPDownY(char, hrp, hum)
    local ok, y = pcall(_G.AmbitiousGetGroundTPY, char, hrp, hum)
    if ok and type(y) == "number" then return y, true end
    return TP_DOWN_FALLBACK_Y, false
  end
end

-- Ingresso globale al TP Down (identico al percorso NORMAL di Ambitious:
-- Y del suolo reale tramite raycast, yaw mantenuto, velocita' azzerata,
-- jump bloccato finche' non si tocca terra). TP Ragdoll lo chiama sempre
-- con forceNormal = true.
_G._AmbitiousTPDownJumpLocked = false
function _G.AmbitiousRunTPDown(forceNormal)
  pcall(function()
    local char = LP.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local hum2 = char:FindFirstChildOfClass("Humanoid")
    if not hum2 then return end
    local targetY = _G.AmbitiousResolveTPDownY(char, hrp, hum2)
    hrp.CFrame = CFrame.new(hrp.Position.X, targetY, hrp.Position.Z) * CFrame.Angles(0, select(2, hrp.CFrame:ToEulerAnglesYXZ()), 0)
    hrp.AssemblyLinearVelocity = Vector3.zero
    pcall(function() hrp.AssemblyAngularVelocity = Vector3.zero end)
    _G._AmbitiousTPDownJumpLocked = true
    task.spawn(function()
      local groundDeadline = os.clock() + 8
      while os.clock() < groundDeadline do
        local c2 = LP.Character
        local h2 = c2 and c2:FindFirstChildOfClass("Humanoid")
        if not h2 or h2.Health <= 0 then break end
        if h2.FloorMaterial ~= Enum.Material.Air then break end
        RunService.Heartbeat:Wait()
      end
      _G._AmbitiousTPDownJumpLocked = false
    end)
  end)
end

function _G.AmbitiousSafeModeGetCountdownLabel()
  local ok, label = pcall(function()
    return LP.PlayerGui
      and LP.PlayerGui:FindFirstChild("DuelsMachineTopFrame")
      and LP.PlayerGui.DuelsMachineTopFrame:FindFirstChild("DuelsMachineTopFrame")
      and LP.PlayerGui.DuelsMachineTopFrame.DuelsMachineTopFrame:FindFirstChild("Timer")
      and LP.PlayerGui.DuelsMachineTopFrame.DuelsMachineTopFrame.Timer:FindFirstChild("Label")
  end)
  return (ok and label) or nil
end

function _G.AmbitiousSafeModeCountdownNumber(text)
  local t = tostring(text or ""):upper():gsub("^%s+", ""):gsub("%s+$", "")
  if t == "GO" or t == "START" or t == "READY" then return true end
  local n = tonumber(t)
  return n ~= nil and n >= 0 and n <= 10
end

-- Il numero che il cartello sta mostrando, oppure nil se non e' un conto
-- alla rovescia. "GO"/"START" valgono 0: il conto e' finito.
function _G.AmbitiousSafeModeCountdownValue()
  local label = _G.AmbitiousSafeModeGetCountdownLabel()
  if not label then return nil end
  local t = tostring(label.Text or ""):upper():gsub("^%s+", ""):gsub("%s+$", "")
  if t == "GO" or t == "START" or t == "READY" then return 0 end
  local n = tonumber(t)
  if n ~= nil and n >= 0 and n <= 10 then return n end
  return nil
end

function _G.AmbitiousSafeModeInDuelCountdown()
  local label = _G.AmbitiousSafeModeGetCountdownLabel()
  return label and _G.AmbitiousSafeModeCountdownNumber(label.Text) or false
end

_G._AmbitiousIsMedusaHit = _G._AmbitiousIsMedusaHit or function()
  return (tick() - (_G._AmbitiousMedusaHitTime or 0)) < 4
end

_G.AmbitiousBatCounterRagdollSeconds = _G.AmbitiousBatCounterRagdollSeconds or 2.6
_G.AmbitiousBatCounterEnemyLock = _G.AmbitiousBatCounterEnemyLock or {}
_G.AmbitiousBatCounterWatchConns = _G.AmbitiousBatCounterWatchConns or {}

function _G.AmbitiousBCMarkEnemyRagdoll(plr)
  if not plr or plr == LP then return end
  local secs = tonumber(_G.AmbitiousBatCounterRagdollSeconds) or 2.6
  _G.AmbitiousBatCounterEnemyLock[plr] = tick() + secs
end

function _G.AmbitiousStopBatCounterWatcher()
  local conns = _G.AmbitiousBatCounterWatchConns
  for k, c in pairs(conns) do
    pcall(function() c:Disconnect() end)
    conns[k] = nil
  end
  for k in pairs(_G.AmbitiousBatCounterEnemyLock) do
    _G.AmbitiousBatCounterEnemyLock[k] = nil
  end
end

function _G.AmbitiousStartBatCounterWatcher()
  _G.AmbitiousStopBatCounterWatcher()
  local conns = _G.AmbitiousBatCounterWatchConns

  local function hookChar(plr, char)
    if not char then return end
    local key = tostring(plr.UserId) .. "_char"
    if conns[key] then pcall(function() conns[key]:Disconnect() end) end
    conns[key] = char.DescendantAdded:Connect(function(d)
      if d:IsA("BallSocketConstraint") then
        _G.AmbitiousBCMarkEnemyRagdoll(plr)
      end
    end)
  end

  local function watchPlayer(plr)
    if plr == LP then return end
    local key = tostring(plr.UserId) .. "_added"
    if conns[key] then pcall(function() conns[key]:Disconnect() end) end
    conns[key] = plr.CharacterAdded:Connect(function(char)
      hookChar(plr, char)
    end)
    if plr.Character then hookChar(plr, plr.Character) end
  end

  conns["_playerAdded"] = Players.PlayerAdded:Connect(watchPlayer)
  conns["_playerRemoving"] = Players.PlayerRemoving:Connect(function(plr)
    _G.AmbitiousBatCounterEnemyLock[plr] = nil
    local ka = tostring(plr.UserId) .. "_added"
    local kc = tostring(plr.UserId) .. "_char"
    if conns[ka] then pcall(function() conns[ka]:Disconnect() end) conns[ka] = nil end
    if conns[kc] then pcall(function() conns[kc]:Disconnect() end) conns[kc] = nil end
  end)

  for _, plr in ipairs(Players:GetPlayers()) do
    watchPlayer(plr)
  end
end

-- Giocatore piu' vicino a noi (vivo), senza limiti di distanza
function _G.AmbitiousGetNearestEnemy()
  local char = LP.Character
  local hrp = char and char:FindFirstChild("HumanoidRootPart")
  if not hrp then return nil end
  local myPos = hrp.Position
  local best, bestDist = nil, math.huge
  for _, plr in ipairs(Players:GetPlayers()) do
    if plr ~= LP then
      local ec = plr.Character
      local ehrp = ec and ec:FindFirstChild("HumanoidRootPart")
      local ehum = ec and ec:FindFirstChildOfClass("Humanoid")
      if ehrp and ehum and ehum.Health > 0 then
        local d = (ehrp.Position - myPos).Magnitude
        if d < bestDist then
          bestDist = d
          best = plr
        end
      end
    end
  end
  return best
end

-- true se il nemico piu' vicino e' stato ragdollato da meno di 2.6s
function _G.AmbitiousIsNearestEnemyRagdolled()
  local plr = _G.AmbitiousGetNearestEnemy()
  if not plr then return false end
  local lockUntil = _G.AmbitiousBatCounterEnemyLock[plr]
  return lockUntil ~= nil and lockUntil > tick()
end

-- ============================================================
-- AUTO PLAY
-- Un solo comando al posto di Auto Left e Auto Right. La direzione non la
-- scegli tu: la decide DOVE SEI quando parte il primo duello. Da quel
-- momento Auto Play e' a tutti gli effetti il pulsante di quella
-- direzione — si accende, si spegne e si comporta esattamente come
-- l'Auto Right (o l'Auto Left) di sempre, e ad accenderlo sei sempre tu.
-- La rilevazione serve solo a capire QUALE dei due sei, e si fa una volta
-- per tutte.
--
-- IL SEGNALE. Il timer del duello, quello che la Safe Mode gia' guarda e
-- che l'Auto Carry Speed usa per non toccare la velocita' durante il
-- conto alla rovescia, e se ne legge il NUMERO. Dal 2 in giu' si comincia
-- a guardare dove sei e si prende il primo istante in cui sei davvero su
-- una base; prima si e' ancora per strada. Fuori dal countdown non si
-- guarda affatto, perche' passare di li' in un momento qualsiasi non vuol
-- dire nulla.
--
-- LE ZONE si confrontano su X e Z soltanto. La Y cambia con il piano su
-- cui ti trovi, e includerla vorrebbe dire non riconoscere piu' la base
-- appena salti o sali su una rampa.
--
-- RILEVARE NON E' AVVIARE. Il countdown serve solo a capire da che parte
-- sei: finita la rilevazione non parte niente e Auto Play resta spento.
-- Proprio per questo l'ascolto non va acceso a mano — gira da solo
-- dall'avvio dello script. Chiedere una pressione per abilitare un
-- ascoltatore che non agisce sarebbe un passaggio in piu' senza motivo, e
-- per giunta facile da dimenticare proprio prima del duello.
--
-- IL RICORDO DEL SERVER. Se ti buttano fuori e rientri NELLO STESSO
-- server, un secondo duello di apertura non c'e' piu': il countdown non
-- ricomparira', e senza un appiglio Auto Play resterebbe muto per tutta
-- la sessione. Per questo il lato rilevato viene salvato insieme al JobId
-- del server; al rientro, se il JobId coincide, la rilevazione si salta e
-- si riprende il lato di prima (solo il lato: Auto Play resta spento e
-- lo accendi tu). Il JobId e' proprio l'identita' di
-- quella partita: cambiare server significa JobId diverso, quindi nessun
-- ricordo e si ricomincia da capo, che e' il comportamento giusto.
-- Tutto questo vale SOLO nel posto di gioco previsto: altrove non si
-- salva e non si ricorda niente, perche' quelle due coordinate li' non
-- vogliono dire nulla.
--
-- Tutto su _G: zero local aggiunti al chunk principale.
-- ============================================================
_G.AmbitiousAutoPlay = _G.AmbitiousAutoPlay or {}

_G.AmbitiousAutoPlay.cfg = {
  RADIUS = 10,
  -- Da quale numero del conto alla rovescia in giu' si comincia a
  -- guardare dove sei. Prima si e' ancora per strada, e una posizione
  -- letta li' e' una posizione di passaggio.
  AT     = 2,
  LEFT   = {x = -466.48, z = 6.65},
  RIGHT  = {x = -466.90, z = 113.56},
  WAIT   = 25,               -- tetto all'attesa della fine del countdown
  PLACE  = 99606176102979,   -- solo qui si salva e ci si ricorda
}

-- Si riparte da spento e senza lato, anche rieseguendo lo script nella
-- stessa sessione: _G sopravvive, e un watcher vecchio resterebbe appeso
-- qui dentro. Il lato non va perso pero': lo rimette restore() leggendo
-- il salvataggio, che e' la stessa strada del rientro dopo un kick.
if _G.AmbitiousAutoPlay.conn then
  pcall(function() _G.AmbitiousAutoPlay.conn:Disconnect() end)
  _G.AmbitiousAutoPlay.conn = nil
end
_G.AmbitiousAutoPlay.side = nil

function _G.AmbitiousAutoPlay.placeOk()
  local ok, id = pcall(function() return game.PlaceId end)
  return ok and id == _G.AmbitiousAutoPlay.cfg.PLACE
end

-- "L", "R" oppure nil se non sei vicino a nessuna delle due basi.
function _G.AmbitiousAutoPlay.zoneDir()
  local A = _G.AmbitiousAutoPlay
  local char = LP.Character
  local hrp = char and char:FindFirstChild("HumanoidRootPart")
  if not hrp then return nil end
  local p = hrp.Position
  local function near(z)
    local dx, dz = p.X - z.x, p.Z - z.z
    return math.sqrt(dx * dx + dz * dz) <= A.cfg.RADIUS
  end
  if near(A.cfg.LEFT)  then return "L" end
  if near(A.cfg.RIGHT) then return "R" end
  return nil
end

-- Il lato rilevato sta girando?
function _G.AmbitiousAutoPlay.running()
  local A = _G.AmbitiousAutoPlay
  if A.side == "L" then return autoLeftEnabled == true end
  if A.side == "R" then return autoRightEnabled == true end
  return false
end

function _G.AmbitiousAutoPlay.save()
  local A = _G.AmbitiousAutoPlay
  if not A.placeOk() then return end
  local ok, job = pcall(function() return tostring(game.JobId or "") end)
  if not ok or job == "" then return end
  A.saveJob  = job
  A.saveSide = A.side
  -- Si ricorda il LATO, non se era acceso: rientrando decidi tu quando
  -- farlo partire. Ripristinare anche l'acceso vorrebbe dire ritrovarsi a
  -- correre da soli appena finito di caricare.
  if _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
  if _G.MoonSave and _G.MoonSave.saveNow then pcall(_G.MoonSave.saveNow, true) end
end

-- Accende o spegne il lato rilevato. Da qui in poi Auto Play non e' altro
-- che il pulsante di quella direzione.
function _G.AmbitiousAutoPlay.setSideOn(on)
  local A = _G.AmbitiousAutoPlay
  if A.side == "L" then
    if _G.AmbitiousSetAutoLeft then _G.AmbitiousSetAutoLeft(on and true or false) end
  elseif A.side == "R" then
    if _G.AmbitiousSetAutoRight then _G.AmbitiousSetAutoRight(on and true or false) end
  else
    return
  end
  A.save()
  if _G.AmbitiousRefreshMobileButtonStates then
    pcall(_G.AmbitiousRefreshMobileButtonStates)
  end
end

-- Stato per il bottone: e' semplicemente il lato acceso o spento. La
-- rilevazione non e' uno stato da mostrare — gira per conto suo e non
-- comanda niente.
function _G.AmbitiousAutoPlay.active()
  return _G.AmbitiousAutoPlay.running()
end

-- Smette di ascoltare. Non tocca la direzione.
function _G.AmbitiousAutoPlay.stop()
  local A = _G.AmbitiousAutoPlay
  if A.conn then pcall(function() A.conn:Disconnect() end); A.conn = nil end
end

-- Mette in ascolto del countdown. Parte da sola all'avvio dello script:
-- non c'e' niente da "armare", perche' rilevare non fa succedere nulla —
-- serve solo a sapere da che parte sei. Chiedere una pressione per
-- accendere un ascoltatore che non agisce sarebbe un passaggio in piu'
-- senza motivo, e per giunta facile da dimenticare prima del duello.
function _G.AmbitiousAutoPlay.watch()
  local A = _G.AmbitiousAutoPlay
  if A.side then return end     -- lato gia' noto: non c'e' piu' niente da rilevare
  if A.conn then pcall(function() A.conn:Disconnect() end) end

  A.conn = RunService.Heartbeat:Connect(function()
    if A.side then return end

    -- SI LEGGE IL NUMERO, non un cronometro. Il cartello mostra 5, 4, 3 e
    -- via cosi', quindi l'informazione "a che punto siamo" e' gia' li' —
    -- contare i secondi per conto proprio voleva dire ricostruire a mano
    -- una cosa gia' scritta, e infatti sbagliava: tra un numero e l'altro
    -- il cartello sparisce per un istante e il conto ripartiva da zero.
    -- Dal numero AT in giu' si comincia a guardare: prima si e' ancora per
    -- strada. Fuori dal countdown non si guarda niente, perche' passare
    -- vicino a una base in un momento qualsiasi non vuol dire nulla.
    local ok, n = pcall(_G.AmbitiousSafeModeCountdownValue)
    if not ok or n == nil or n > A.cfg.AT then return end

    local dir = A.zoneDir()
    if not dir then
      -- Ancora per strada, o countdown di passaggio con te da tutt'altra
      -- parte: non si decide niente e non si smette di ascoltare. Quella
      -- che conta e' la prima volta UTILE, se no un cartello visto per
      -- caso spegnerebbe la rilevazione per tutta la sessione.
      return
    end

    -- Arrivato. Si rileva e basta: NON si avvia niente, da qui in poi Auto
    -- Play e' il pulsante di quella direzione e a premerlo sei tu.
    A.side = dir
    A.stop()
    A.save()
    if _G.AmbitiousRefreshMobileButtonStates then
      pcall(_G.AmbitiousRefreshMobileButtonStates)
    end
  end)
end

-- Butta via il ricordo. Serve quando il ricordo e' di un'altra partita:
-- tenerlo non farebbe danni (il confronto sul JobId lo scarterebbe
-- comunque) ma resterebbe li' a sporcare, e soprattutto il ricordo giusto
-- di questa partita deve poterlo sostituire senza ambiguita'.
function _G.AmbitiousAutoPlay.forget()
  local A = _G.AmbitiousAutoPlay
  A.saveJob, A.saveSide = nil, nil
  _G._AmbAutoPlaySavedJob  = nil
  _G._AmbAutoPlaySavedSide = nil
  -- QUI NON SI SALVA. Dimenticare capita quasi sempre mentre la config si
  -- sta ancora caricando, e far partire un salvataggio in quel momento
  -- vorrebbe dire scrivere su disco uno stato applicato a meta' — cioe'
  -- perdere impostazioni che non c'entrano niente con Auto Play.
  -- Azzerare i campi basta: il ricordo e' gia' morto, e il primo
  -- salvataggio normale (un toggle qualsiasi) lo toglie anche dal file.
end

-- Rientro nello stesso server dopo un kick: si salta la rilevazione.
function _G.AmbitiousAutoPlay.restore()
  local A = _G.AmbitiousAutoPlay
  if A.side then return end
  -- Fuori dal posto di gioco previsto non si tocca niente: la config e'
  -- una sola per tutti i giochi, e cancellare da qui vorrebbe dire
  -- buttare il ricordo di una partita che magari e' ancora valida.
  if not A.placeOk() then return end
  local side = _G._AmbAutoPlaySavedSide
  if side ~= "L" and side ~= "R" then return end

  local ok, job = pcall(function() return tostring(game.JobId or "") end)
  if not (ok and job ~= "" and job == _G._AmbAutoPlaySavedJob) then
    -- Server diverso: il vecchio ricordo non vale piu' e viene buttato
    -- subito. Auto Play riparte in ascolto e il prossimo 1v1 scrive il
    -- ricordo nuovo — se restasse il vecchio, con il lato gia' deciso,
    -- resteresti inchiodato alla direzione di un'altra partita.
    A.forget()
    return
  end

  -- Si riprende SOLO il lato. Auto Play resta spento: sapere da che parte
  -- andare non vuol dire volerci andare adesso, e ritrovarsi a correre
  -- appena rientrati sarebbe una sorpresa, non una comodita'. Da qui in
  -- poi il bottone e' quello di quella direzione, e lo premi tu.
  A.side = side           -- lato noto: il countdown non serve piu' guardarlo
  A.stop()
  -- Il ricordo viene riportato anche nei campi che la config riscrive: se
  -- restassero vuoti, il primo salvataggio qualsiasi (basta accendere
  -- un'altra opzione) cancellerebbe il ricordo appena ripreso, e un
  -- secondo kick ti troverebbe senza niente.
  A.saveJob, A.saveSide = job, side
  if _G.AmbitiousRefreshMobileButtonStates then
    pcall(_G.AmbitiousRefreshMobileButtonStates)
  end
end

-- Per controllare a occhio cosa sta facendo, senza riempire lo schermo di
-- avvisi: nella console dell'executor basta
--   print(_G.AmbitiousAutoPlayStatus())
-- Dice il lato (o che sta ancora ascoltando), il server di adesso e
-- quello a cui appartiene il ricordo: se i due JobId sono diversi e il
-- lato risulta ancora quello vecchio, allora il ricordo non e' stato
-- scartato — ed e' quello il sintomo da riportare.
function _G.AmbitiousAutoPlayStatus()
  local A = _G.AmbitiousAutoPlay
  local ok, job = pcall(function() return tostring(game.JobId or "") end)
  return table.concat({
    "lato=" .. tostring(A.side or "nessuno"),
    "ascolto=" .. tostring(A.conn ~= nil),
    "placeOk=" .. tostring(A.placeOk()),
    "jobOra=" .. ((ok and job ~= "" and job) or "?"),
    "jobRicordo=" .. tostring(A.saveJob or _G._AmbAutoPlaySavedJob or "nessuno"),
  }, " | ")
end

function _G.AmbitiousAutoPlayToggle()
  local A = _G.AmbitiousAutoPlay
  -- Nessun lato ancora rilevato: non c'e' niente da accendere, e accendere
  -- "a caso" una delle due direzioni sarebbe peggio che non fare nulla.
  if not A.side then return end
  A.setSideOn(not A.running())
end

-- La config puo' essere gia' stata letta prima che questo blocco
-- esistesse: si prova subito, e ci riprova anche chi la legge.
-- Vexa Duels: il ricordo (lato + JobId) viene letto dal save automatico.
pcall(function()
  local MS = _G.MoonSave
  if MS and MS.get then
    local s, j = MS.get("V:AutoPlay Side"), MS.get("V:AutoPlay Job")
    if s == "L" or s == "R" then _G._AmbAutoPlaySavedSide = s end
    if type(j) == "string" and j ~= "" then _G._AmbAutoPlaySavedJob = j end
  end
end)
pcall(_G.AmbitiousAutoPlay.restore)
-- E si mette in ascolto da subito: se il lato e' gia' noto watch() esce
-- da sola, se no aspetta il primo countdown senza che nessuno debba
-- ricordarsi di accendere niente.
pcall(_G.AmbitiousAutoPlay.watch)

-- ============================================================
-- BLOCCO DURANTE IL TP RAGDOLL (equivalente Vexa Duels della Safe Mode di
-- Ambitious): Auto Left/Right, TP Bat e Bat Aimbot non devono partire
-- mentre il personaggio viene spostato a forza.
-- ============================================================
function _G.AmbitiousSafeModeForceStop(reason)
  pcall(function()
    if _G.RivalSmartAimbot and _G.RivalSmartAimbot.enabled and _G.RivalSmartAimbot.stop then _G.RivalSmartAimbot.stop() end
  end)
  pcall(function() if autoBatEnabled and disableAutoBat then disableAutoBat() end end)
  pcall(function()
    if TPBatState and TPBatState.enabled and tpBatSetEnabled then tpBatSetEnabled(false) end
  end)
  pcall(function()
    if autoLeftEnabled then autoLeftEnabled = false; if stopAutoLeft then stopAutoLeft() end end
  end)
  pcall(function()
    if autoRightEnabled then autoRightEnabled = false; if stopAutoRight then stopAutoRight() end end
  end)
end

function _G.AmbitiousSafeModeIsLocked()
  return _G.AmbitiousTPRagdollBusy == true
end

if _G._AmbitiousTPRBlockConn then pcall(function() _G._AmbitiousTPRBlockConn:Disconnect() end) end
_G._AmbitiousTPRBlockConn = RunService.Heartbeat:Connect(function()
  if _G.AmbitiousTPRagdollBusy == true then
    _G.AmbitiousSafeModeForceStop("TP RAGDOLL")
  end
end)

-- ============================================================
-- TP RAGDOLL
-- Quando ti stendono, invece di restare a terra dove sei caduto ti
-- riporta in tre salti alla tua base — quella giusta, cioe' la stessa che
-- Auto Play ha rilevato.
--
-- IL LATO NON LO RILEVA DA SOLO: legge quello di Auto Play. E' rilevato
-- una volta per partita e vale per entrambi, quindi rifarne un secondo
-- sarebbe lavoro doppio per arrivare allo stesso numero. Ha anche un
-- effetto utile: la rilevazione di Auto Play gira SEMPRE, anche con TP
-- Ragdoll spento, quindi il giorno che lo accendi il lato e' gia' li'.
--
-- I TRE PUNTI sono in fila: uno fuori, uno lungo il fianco e l'ultimo
-- sulla base. Non e' un teletrasporto solo perche' servono tre pivot —
-- passare per i punti intermedi e' il modo di non attraversare mezza
-- mappa in linea retta.
--
-- IL TEMPO. 1.4 secondi dall'istante in cui vieni colpito: un decimo
-- prima che il ragdoll finisca (1.5). Arrivare a terra gia' spostato vale
-- molto di piu' che spostarsi dopo essersi rialzati.
--
-- LA MEDUSA NO. Li' il recupero e' molto piu' lungo: partire a 1.4
-- secondi vorrebbe dire teletrasportarsi mentre si e' ancora bloccati, e
-- ritrovarsi fermi chissa' dove. Una medusata, per questo sistema, e'
-- come se non fosse successo niente.
--
-- IL BLOCCO. Dal colpo fino alla fine dei salti, Auto Left/Right, TP Bat
-- e i Bat Aimbot non devono partire: ognuno ti trascinerebbe da un'altra
-- parte proprio mentre ti stai spostando. E' esattamente il mestiere del
-- blocco della Safe Mode, quindi la condizione e' stata aggiunta li'
-- invece di scriverne un secondo che fa la stessa cosa.
--
-- Tutto su _G: zero local aggiunti al chunk principale.
-- ============================================================
_G.AmbitiousTPRagdoll = _G.AmbitiousTPRagdoll or {}
_G.AmbitiousTPRagdollEnabled = _G.AmbitiousTPRagdollEnabled == true
_G.AmbitiousTPRagdollBusy = false
-- TP Ragdoll trigger mode: 1 = Bat, 2 = Medusa, 3 = Two (bat + medusa, one TP per hit window)
_G.AmbitiousTPRagdollMode = tonumber(_G.AmbitiousTPRagdollMode) or 1
if _G.AmbitiousTPRagdollMode < 1 or _G.AmbitiousTPRagdollMode > 3 then _G.AmbitiousTPRagdollMode = 1 end

-- Single entry for every trigger: a second hit (bat or medusa) during the
-- same sequence never starts a second TP.
function _G.AmbitiousTPRagdollTrigger(isMedusa)
  local T = _G.AmbitiousTPRagdoll
  if type(_G.RivalAntiBatPanicOff) == "function" then pcall(_G.RivalAntiBatPanicOff, "tp-ragdoll-trigger") end
  local now = tick()
  -- In Two mode (Bat + Medusa), allow only one TP per 3-second hit window.
  -- Keep the original 2-second cooldown for the individual modes.
  local mode = tonumber(_G.AmbitiousTPRagdollMode) or 1
  local cooldown = (mode == 3) and 3.0 or 2.0
  if (now - (tonumber(T.lastTrig) or 0)) < cooldown then return end
  T.lastTrig = now
  _G.AmbitiousTPRagdoll.run(isMedusa == true)
end

_G.AmbitiousTPRagdoll.cfg = {
  -- Due momenti distinti, tutti contati dall'istante del colpo.
  BLOCK = 1.40,   -- si blocca quello che ti muove, e parte il TP Down (era 1.15)
  PIVOT = 1.50,   -- i tre salti (era 1.25)
  -- Solo per la MEDUSA: tempi piu' lunghi (1.59 / 1.69, stessa distanza di 0.10)
  -- MEDUSA: TP exactly 3.10s after the Medusa hit (TP Down 0.10s before)
  BLOCK_MED = 3.12,
  PIVOT_MED = 3.22,
  STEP  = 0.095,  -- pausa dopo ogni salto, ultimo compreso
  -- Solo X e Z: la quota non viene imposta, si tiene quella che hai gia'.
  -- Scriverla vorrebbe dire incastrarti nel terreno o lasciarti appeso a
  -- mezz'aria se il piano non e' esattamente quello previsto — e tanto un
  -- attimo prima il TP Down ti ha gia' messo a terra.
  R = {
    {x = -461.00, z =  62.58},
    {x = -459.24, z = -11.13},
    {x = -484.88, z =  24.08},
  },
  L = {
    {x = -461.00, z =  62.58},
    {x = -468.65, z = 133.95},
    {x = -484.88, z =  96.05},
  },
}

function _G.AmbitiousTPRagdoll.run(isMedusa)
  local T = _G.AmbitiousTPRagdoll
  local side = _G.AmbitiousAutoPlay and _G.AmbitiousAutoPlay.side
  if side ~= "L" and side ~= "R" then return end
  local pts = T.cfg[side]
  if not pts then return end

  T.gen = (T.gen or 0) + 1
  T.done = nil
  local myGen = T.gen

  -- BLOCK - IL BLOCCO. Non serve prima: per un secondo e mezzo sei a terra
  -- e non ti muove niente comunque. Serve da qui in poi, perche' da qui in
  -- poi ti si sposta a forza.
  local blockT = isMedusa and T.cfg.BLOCK_MED or T.cfg.BLOCK
  local pivotT = isMedusa and T.cfg.PIVOT_MED or T.cfg.PIVOT
  if isMedusa then
    -- count from the real Medusa hit moment, not from when we noticed it
    local medT = tonumber(_G._AmbitiousMedusaHitTime) or 0
    local late = (medT > 0) and math.max(0, tick() - medT) or 0
    if late > 0.5 then late = 0 end
    blockT = math.max(0, blockT - late)
    pivotT = math.max(0, pivotT - late)
  end
  task.delay(blockT, function()
    if myGen ~= T.gen then return end
    _G.AmbitiousTPRagdollBusy = true
    if _G.AmbitiousSafeModeForceStop then
      pcall(_G.AmbitiousSafeModeForceStop, "TP RAGDOLL")
    end
    -- TP Down, e sempre quello NORMAL anche se hai scelto Slow Fall o
    -- ZigZag: quelli scendono piano, e qui di tempo ce n'e' un decimo di
    -- secondo prima dei salti. Serve ad arrivare a terra prima di essere
    -- spostato, cosi' la quota da cui partono i pivot e' quella buona.
    if _G.AmbitiousRunTPDown then pcall(_G.AmbitiousRunTPDown, true) end
  end)

  -- PIVOT - I SALTI.
  task.delay(pivotT, function()
    if myGen ~= T.gen then return end
    local char = LP.Character
    if not char then
      _G.AmbitiousTPRagdollBusy = false
      return
    end
    for _, pos in ipairs(pts) do
      if myGen ~= T.gen then return end
      pcall(function()
        -- La quota e' quella attuale, non una scritta a mano.
        local here = char:GetPivot().Position
        char:PivotTo(CFrame.new(pos.x, here.Y, pos.z))
      end)
      -- Pausa dopo OGNI salto, ultimo compreso. Senza, i pivot
      -- finirebbero tutti nello stesso frame e il motore vedrebbe solo
      -- l'ultimo: i punti intermedi sarebbe come non averli mai scritti.
      -- Un frame solo bastava a farli registrare, ma a 240 fps sono
      -- quattro millesimi — un tempo fisso non dipende dagli fps. E dopo
      -- l'ultimo serve comunque, se no il blocco cade nello stesso istante
      -- in cui arrivi e qualcosa puo' ripartire prima che la posizione
      -- sia davvero assestata.
      task.wait(T.cfg.STEP)
    end
    _G.AmbitiousTPRagdollBusy = false
    T.done = myGen
  end)
end

function _G.AmbitiousTPRagdoll.stop()
  local T = _G.AmbitiousTPRagdoll
  T.gen = (T.gen or 0) + 1
  _G.AmbitiousTPRagdollBusy = false
  if T.conn then pcall(function() T.conn:Disconnect() end); T.conn = nil end
  -- Il registro dei ragdoll nemici si spegne solo se non lo sta usando
  -- anche il Bat Counter.
  if not batCounterEnabled and _G.AmbitiousStopBatCounterWatcher then
    pcall(_G.AmbitiousStopBatCounterWatcher)
  end
end

function _G.AmbitiousTPRagdoll.start()
  local T = _G.AmbitiousTPRagdoll
  if T.conn then pcall(function() T.conn:Disconnect() end) end
  T.was = false
  T.medStamp = tonumber(_G._AmbitiousMedusaHitTime) or 0
  -- Serve il registro di chi e' stato ragdollato di recente: senza, non
  -- c'e' modo di sapere se il nemico era gia' a terra. E' lo stesso
  -- watcher del Bat Counter, e riavviarlo quando gira gia' non fa danni
  -- (la prima cosa che fa e' ripulirsi).
  if _G.AmbitiousStartBatCounterWatcher then
    pcall(_G.AmbitiousStartBatCounterWatcher)
  end
  T.conn = RunService.Heartbeat:Connect(function()
    if not _G.AmbitiousTPRagdollEnabled then return end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    -- MORTO, oppure Instant Reset in corso. Gli stessi due casi che il Bat
    -- Counter gia' scarta, e per lo stesso motivo: il ragdoll che si vede
    -- li' non e' un colpo preso, e' la morte o il nostro stesso reset. Non
    -- basta pero' non far partire: se una sequenza era gia' in corso va
    -- anche annullata, se no i salti arriverebbero addosso al cadavere o
    -- al personaggio appena rinato.
    if not hum or hum.Health <= 0 or _G._AmbitiousInstantResetBusy then
      T.was = false
      if (T.gen or 0) ~= (T.done or -1) then
        T.gen = (T.gen or 0) + 1
        T.done = T.gen
        _G.AmbitiousTPRagdollBusy = false
      end
      return
    end
    local mode = tonumber(_G.AmbitiousTPRagdollMode) or 1
    -- MEDUSA trigger (modes 2 and 3): same timing as the bat sequence.
    if mode == 2 or mode == 3 then
      local medT = tonumber(_G._AmbitiousMedusaHitTime) or 0
      if medT > 0 and medT ~= T.medStamp and (tick() - medT) < 0.5 then
        T.medStamp = medT
        _G.AmbitiousTPRagdollTrigger(true)
      end
    end
    local st = hum:GetState()
    -- Stessi due stati che guarda il Synchronize After Hit. FallingDown e'
    -- escluso apposta: quello e' un inciampo, non un colpo.
    local down = (st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll)
    if down and not T.was then
      T.was = true
      -- Medusa: si lascia perdere del tutto.
      local med = _G._AmbitiousIsMedusaHit and _G._AmbitiousIsMedusaHit() or false
      -- NEMICO GIA' A TERRA. Se il piu' vicino e' stato ragdollato da meno
      -- di 2.6 secondi, quello a terra per primo sei stato tu a metterlo:
      -- quindi questo non e' un colpo che hai subito, e' lo strascico dello
      -- scambio. E' lo stesso ragionamento (e lo stesso lock) che usa il
      -- Bat Counter V2 per non contare quell'evento come hit.
      local enemyDown = _G.AmbitiousIsNearestEnemyRagdolled
        and _G.AmbitiousIsNearestEnemyRagdolled() or false
      if (mode == 1 or mode == 3) and not med and not enemyDown then _G.AmbitiousTPRagdollTrigger() end
    elseif not down then
      T.was = false
    end
  end)
end

function _G.AmbitiousTPRagdoll.set(on)
  _G.AmbitiousTPRagdollEnabled = on and true or false
  if _G.AmbitiousTPRagdollEnabled then
    _G.AmbitiousTPRagdoll.start()
  else
    _G.AmbitiousTPRagdoll.stop()
  end
end

if _G.AmbitiousTPRagdollEnabled then _G.AmbitiousTPRagdoll.start() end








_antiDieEnabled = false
_antiDieStopped = false
_antiDieSources = { toggle = false, autobat = false, carry = false, spin = false }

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
    _antiDieSetEnabled(manual or _antiDieSources.autobat or _antiDieSources.carry or _antiDieSources.spin)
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
    _antiDieSources.carry = false
    _antiDieSources.spin = false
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

-- ============================================================
-- INSTANT RESET (character reset) — full port from Ambitious
--   V1 = HipHeight (default, the normal one)   V2 = physical fling
--   * camera frozen from the press until the NEW character is ready
--   * Anti Die / Anti Ragdoll paused silently (menu switch + save untouched)
--     and brought back on the new character
--   * FOV / Stretch skip their frames while it runs (MoonHubInstaResetInProgress)
--   * Anti Bat / ragdoll detectors already ignore it (_AmbitiousInstantResetBusy)
-- ============================================================
do
_G._AmbitiousInstantResetBusy = false
_G.MoonHubInstaResetInProgress = false
_G.AmbitiousInstantResetVersion = 1

-- Wait until Head / HumanoidRootPart / Humanoid really exist on this character
if type(_G._AmbitiousWaitCharReady) ~= "function" then
    _G._AmbitiousWaitCharReady = function(character, timeout)
        character = character or LP.Character
        if not character then return false end
        local deadline = os.clock() + (tonumber(timeout) or 5)
        while os.clock() < deadline do
            if not character.Parent then return false end
            if LP.Character and LP.Character ~= character then return false end
            if character:FindFirstChild("HumanoidRootPart")
                and character:FindFirstChildOfClass("Humanoid") then
                return true
            end
            task.wait(0.05)
        end
        return false
    end
end

-- V2 was removed by request. Instant Reset always uses V1 (HipHeight).
_G._AmbitiousDoInstantResetV2 = nil

-- ---------- V1: HIPHEIGHT ----------
_G._AmbitiousDoInstantResetV1 = function()
    _G._AmbitiousResetGaveUp = false
    local character = LP.Character
    if not character then _G._AmbitiousResetGaveUp = true return end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then _G._AmbitiousResetGaveUp = true return end

    local originalHipHeight = humanoid.HipHeight
    local attempts = 0
    local done = false

    while character and character.Parent and humanoid
          and humanoid.Health > 0 and LP.Character == character
          and attempts < 40 do
        pcall(function()
            humanoid.HipHeight = 1e30
            humanoid.AutoRotate = true
            for _, part in ipairs(character:GetChildren()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end)
        if not character.Parent or humanoid.Health <= 0 or LP.Character ~= character then
            done = true
            break
        end
        attempts = attempts + 1
        task.wait(0.05)
    end

    if not done and character and character.Parent and humanoid and humanoid.Health > 0 then
        pcall(function() humanoid.Health = 0 end)
        task.wait(0.1)
        if not character.Parent or humanoid.Health <= 0 then done = true end
    end

    if not done then
        _G._AmbitiousResetGaveUp = true
        if character and character.Parent and humanoid then
            pcall(function()
                humanoid.HipHeight = originalHipHeight
                for _, part in ipairs(character:GetChildren()) do
                    if part:IsA("BasePart") then part.CanCollide = true end
                end
            end)
        end
    end
end

_G._AmbitiousDoInstantReset = function()
    _G.AmbitiousInstantResetVersion = 1
    _G._AmbitiousDoInstantResetV1()
end

-- ---------- camera frozen during the reset ----------
_G._AmbitiousResetCamConn = nil
_G._AmbitiousResetCamSaved = nil

_G._AmbitiousUnlockResetCamera = function()
    if _G._AmbitiousResetCamConn then
        pcall(function() _G._AmbitiousResetCamConn:Disconnect() end)
        _G._AmbitiousResetCamConn = nil
    end
    local saved = _G._AmbitiousResetCamSaved
    _G._AmbitiousResetCamSaved = nil
    if not saved then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    pcall(function()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        cam.CameraType = (saved.type == Enum.CameraType.Scriptable)
            and Enum.CameraType.Custom or saved.type
        cam.CameraSubject = hum or saved.subject
    end)
end

_G._AmbitiousLockResetCamera = function()
    local cam = workspace.CurrentCamera
    if not cam then return end
    _G._AmbitiousUnlockResetCamera()
    _G._AmbitiousResetCamSaved = {
        cframe  = cam.CFrame,
        type    = cam.CameraType,
        subject = cam.CameraSubject,
    }
    cam.CameraType = Enum.CameraType.Scriptable
    _G._AmbitiousResetCamConn = RunService.RenderStepped:Connect(function()
        local c = workspace.CurrentCamera
        local saved = _G._AmbitiousResetCamSaved
        if not c or not saved then return end
        if c.CameraType ~= Enum.CameraType.Scriptable then
            c.CameraType = Enum.CameraType.Scriptable
        end
        c.CFrame = saved.cframe
    end)
end

-- ---------- entry point (key G, mobile button INSTANT RESET) ----------
_G.AmbitiousInstantReset = function()
    if _G._AmbitiousInstantResetBusy then return end
    local oldChar = LP.Character
    local oldHum = oldChar and oldChar:FindFirstChildOfClass("Humanoid")
    if not oldHum or oldHum.Health <= 0 then return end   -- already dead / respawning

    _G._AmbitiousInstantResetBusy = true
    _G.MoonHubInstaResetInProgress = true
    _G._AmbitiousResetOldChar = oldChar
    _G._AmbitiousResetGaveUp = false

    -- Anti Die: technical, silent stop (switch stays ON, save stays ON)
    local wasAntiDie = (_antiDieEnabled == true)
    if wasAntiDie then pcall(_antiDie.StopEngine) end
    -- Anti Ragdoll: would stand the body back up
    pcall(_G.MoonHubPauseAntiRagdoll)

    pcall(_G._AmbitiousLockResetCamera)

    task.spawn(function()
        pcall(_G._AmbitiousDoInstantReset)
    end)

    task.spawn(function()
        local deadline = tick() + 25
        local newChar = nil
        while tick() < deadline do
            if _G._AmbitiousResetGaveUp then break end
            local ch = LP.Character
            if ch and ch.Parent and ch ~= oldChar then
                pcall(_G._AmbitiousWaitCharReady, ch, 10)
                local hum = ch:FindFirstChildOfClass("Humanoid")
                local hrp = ch:FindFirstChild("HumanoidRootPart")
                if hum and hrp and hum.Health > 0 then newChar = ch break end
            end
            task.wait(0.05)
        end
        pcall(_G._AmbitiousUnlockResetCamera)
        _G.MoonHubInstaResetInProgress = false

        -- everything the user had ON comes back on the (new or same) character
        pcall(_G.MoonHubResumeAntiRagdoll)
        if wasAntiDie or (AntiDieModule and AntiDieModule.enabled) then
            pcall(_antiDieRefresh)
            if newChar then pcall(activateOnCharacter, newChar) end
        end
        pcall(function()
            if type(resetMovementState) == "function" then resetMovementState() end
            if type(applyHideButtons) == "function" then applyHideButtons(hideButtonsEnabled == true) end
            if mobSetInstantReset then mobSetInstantReset(false) end
        end)
        if _G._AmbitiousResetGaveUp then
            warn("[Vexa Duels] Instant Reset V1: the game blocked this reset; try again")
        end
        _G._AmbitiousInstantResetBusy = false
    end)
end
end
-- <<< INSTANT RESET END


--=========================================================
--  Anti Bat (lógica portada de Clean Anti Bat)
--=========================================================
local AntiBat = { Connection = nil, PulseActive = false }
local ANTIBAT_RANGE = 4000

function stopAntiBat()
    antiBatEnabled = false
    -- Invalidate any pulse still waiting on RenderStepped: it must not write anything later.
    AntiBat.gen = (AntiBat.gen or 0) + 1
    if AntiBat.PulseActive == true then
        pcall(function()
            local c = LP.Character
            local h = c and c:FindFirstChild("HumanoidRootPart")
            if h then
                local o = AntiBat.origXZ or Vector3.zero
                local cur = h.Velocity
                h.Velocity = Vector3.new(o.X, cur.Y, o.Z)
            end
        end)
    end
    if AntiBat.Connection then
        pcall(function() AntiBat.Connection:Disconnect() end)
        AntiBat.Connection = nil
    end
    -- Full wipe — even mid-pulse (needed so Medusa/bat never leaves spikes alive)
    AntiBat.PulseActive = false
    _G.MoonHubAntiBatPulsing = false
    _G._AmbitiousAntiBatSpiking = false
    _G._AmbitiousAntiBatDesiredXZ = nil
    if _G.VX7MotionCompat then
        _G.VX7MotionCompat.antiBatPulseActive = false
        _G.VX7MotionCompat.antiBatPulseEndedAt = os.clock()
    end
end

function startAntiBat()
    stopAntiBat()
    antiBatEnabled = true

    AntiBat.Connection = RunService.Heartbeat:Connect(function()
        if not antiBatEnabled then return end
        -- FASTEST path: kill Anti Bat BEFORE any velocity write if Medusa/ragdoll
        do
            local medT = tonumber(_G._AmbitiousMedusaHitTime) or 0
            if medT > 0 and (tick() - medT) < 1.0 then
                if type(_G.RivalAntiBatPanicOff) == "function" then
                    _G.RivalAntiBatPanicOff("medusa-in-pulse")
                else
                    antiBatEnabled = false
                end
                return
            end
            local char0 = LP.Character
            local hum0 = char0 and char0:FindFirstChildOfClass("Humanoid")
            if hum0 then
                local st0
                pcall(function() st0 = hum0:GetState() end)
                if hum0.PlatformStand == true
                    or st0 == Enum.HumanoidStateType.Physics
                    or st0 == Enum.HumanoidStateType.Ragdoll
                    or st0 == Enum.HumanoidStateType.FallingDown then
                    if type(_G.RivalAntiBatPanicOff) == "function" then
                        _G.RivalAntiBatPanicOff("state-in-pulse")
                    else
                        antiBatEnabled = false
                    end
                    return
                end
            end
            local et0 = LP:GetAttribute("RagdollEndTime")
            if et0 ~= nil then
                local ok0, sn0 = pcall(function() return workspace:GetServerTimeNow() end)
                if ok0 and tonumber(et0) and tonumber(et0) > (sn0 or 0) then
                    if type(_G.RivalAntiBatPanicOff) == "function" then
                        _G.RivalAntiBatPanicOff("attr-in-pulse")
                    else
                        antiBatEnabled = false
                    end
                    return
                end
            end
        end
        if AntiBat.PulseActive or _G.MoonHubAntiBatPulsing then return end
        if dropActive or _G.IsDropping then return end
        local character = LP.Character
        if not character then return end
        local hrp = character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local v = hrp.Velocity
        local originalXZ = _V3new(v.X, 0, v.Z)
        AntiBat.origXZ = originalXZ

        -- Mark the one-frame pulse as the temporary motion owner. The speed
        -- engine publishes its target but does not overwrite this pulse.
        local pulseGen = AntiBat.gen
        AntiBat.PulseActive = true
        _G.MoonHubAntiBatPulsing = true
        _G._AmbitiousAntiBatSpiking = true
        if _G.VX7MotionCompat then _G.VX7MotionCompat.antiBatPulseActive = true end
        hrp.Velocity = Vector3.new(
            math.random(-ANTIBAT_RANGE, ANTIBAT_RANGE),
            v.Y,
            math.random(-ANTIBAT_RANGE, ANTIBAT_RANGE)
        )
        RunService.RenderStepped:Wait()
        -- Anti Bat was switched off / wiped while this pulse was in flight: everything was
        -- already restored and cleared at that instant, so do NOTHING here.
        if AntiBat.gen ~= pulseGen then return end
        if hrp and hrp.Parent then
            local cur = hrp.Velocity
            local desiredXZ = _G._AmbitiousAntiBatDesiredXZ
            if typeof(desiredXZ) == "Vector3" then
                hrp.Velocity = Vector3.new(desiredXZ.X, cur.Y, desiredXZ.Z)
            else
                hrp.Velocity = Vector3.new(originalXZ.X, cur.Y, originalXZ.Z)
            end
        end
        AntiBat.PulseActive = false
        _G.MoonHubAntiBatPulsing = false
        _G._AmbitiousAntiBatSpiking = false
        if _G.VX7MotionCompat then
            _G.VX7MotionCompat.antiBatPulseActive = false
            _G.VX7MotionCompat.antiBatPulseEndedAt = os.clock()
        end
        if not antiBatEnabled then _G._AmbitiousAntiBatDesiredXZ = nil end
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

-- Anti Fling removed (stub keeps old calls safe)
function startAntiFling()
    antiFlingEnabled = false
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
local GUI2_ESP_COLOR = Color3.fromRGB(139, 72, 246)
local GUI2_ESP_TEXT_STROKE = Color3.fromRGB(48, 16, 92)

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
    local antiVoidApi = _G.AmbitiousAntiVoid
    if antiVoidApi and antiVoidApi.isOut and antiVoidApi.isOut(plr) then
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

-- Anti Void removed
pcall(function() local o=_G.AmbitiousAntiVoid; if o and o.destroy then o.destroy() elseif o and o.setEnabled then o.setEnabled(false) end end)
_G.AmbitiousAntiVoid = nil
_G.MoonAntiVoidPosition = nil
_G.AmbitiousAntiVoidEnabled = false

local _espLineGui = nil
local _espLineFrame = nil
local _espLineOutline = nil
local _espLineConn = nil
local _espLineState = { scanElapsed = math.huge, targetRoot = nil, targetPlayer = nil }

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
                local closestRoot, closestPlayer, closestDistanceSq = nil, nil, math.huge
                for _, otherPlayer in ipairs(Players:GetPlayers()) do
                    if otherPlayer ~= LP then
                        local character = otherPlayer.Character
                        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                        local root = character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("LowerTorso") or character:FindFirstChild("Torso"))
                        if root and root:IsA("BasePart") and (not humanoid or humanoid.Health > 0) then
                            local targetPosition = root.Position
                            if type(_G.MoonAntiVoidPosition) == "function" then targetPosition = _G.MoonAntiVoidPosition(otherPlayer, targetPosition) end
                            local delta = targetPosition - myPosition
                            local distanceSq = delta:Dot(delta)
                            if distanceSq < closestDistanceSq then
                                closestRoot, closestPlayer, closestDistanceSq = root, otherPlayer, distanceSq
                            end
                        end
                    end
                end
                _espLineState.targetRoot = closestRoot
                _espLineState.targetPlayer = closestPlayer
            end

            local closestRoot = _espLineState.targetRoot
            if not closestRoot or not closestRoot.Parent then
                if _espLineFrame then _espLineFrame.Visible = false end
                return
            end
            local closestPosition = closestRoot.Position
            if type(_G.MoonAntiVoidPosition) == "function" then
                closestPosition = _G.MoonAntiVoidPosition(_espLineState.targetPlayer, closestPosition)
            end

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
    if type(_G.MoonHubRememberAutoRotate) == "function" then
        pcall(_G.MoonHubRememberAutoRotate)
    end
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


-- ============================================================
-- Vexa Duels: Shift Lock + AutoRotate restore (after any feature)
-- Keeps player's Shift Lock feeling correct after Lock Enemy / Look /
-- aim features release control of the character.
-- ============================================================
_G.MoonHubShiftLock = _G.MoonHubShiftLock or {
    baselineAutoRotate = true,
    baselineChar = nil,
    lastRestore = 0,
}

local function _moonShiftLockOn()
    local ok, r = pcall(function()
        return UserSettings():GetService("UserGameSettings").RotationType == Enum.RotationType.CameraRelative
    end)
    return ok and r == true
end
_G.MoonHubIsShiftLockOn = _moonShiftLockOn

function _G.MoonHubRestoreAutoRotate(hum, _ignoredPreferred)
    hum = hum or (LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"))
    if not hum or hum.Health <= 0 then return end
    -- While Spin owns yaw during Shift Lock, AutoRotate must not compete with
    -- the spin actuator. The camera lock itself remains enabled by Roblox.
    local spinOwnsYaw = (_G.MoonSpin and _G.MoonSpin.enabled == true)
        and type(_G.MoonHubIsShiftLockOn) == "function"
        and _G.MoonHubIsShiftLockOn()
    local desiredAutoRotate = not spinOwnsYaw
    if hum.AutoRotate ~= desiredAutoRotate then hum.AutoRotate = desiredAutoRotate end
    local S = _G.MoonHubShiftLock
    S.baselineAutoRotate = true
    S.baselineChar = LP.Character
    S.lastRestore = tick()
end

function _G.MoonHubRememberAutoRotate(hum)
    local S = _G.MoonHubShiftLock
    S.baselineAutoRotate = true
    S.baselineChar = LP.Character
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
    if hum2 then
        if type(_G.MoonHubRestoreAutoRotate) == "function" then
            pcall(_G.MoonHubRestoreAutoRotate, hum2)
        else
            hum2.AutoRotate = true
        end
    end
    -- second pass after a short delay (Lock Enemy / lag frames)
    task.delay(0.08, function()
        if type(_G.MoonHubRestoreAutoRotate) == "function" then
            pcall(_G.MoonHubRestoreAutoRotate)
        end
    end)
    task.delay(0.25, function()
        if type(_G.MoonHubRestoreAutoRotate) == "function" then
            pcall(_G.MoonHubRestoreAutoRotate)
        end
    end)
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
    -- Vexa Duels exact overhead: "VEXA DUELS" + "Speed: X.X"
    if not char then return end
    local head = char:FindFirstChild("Head") or char:WaitForChild("Head", 5)
    if not head then return end
    for _, n in ipairs({"RivalHubSpeedIndicator", "MoonHubSpeedIndicator", "RaptureDuelSpeedIndicator", "DiscordText"}) do
        local oldBB = head:FindFirstChild(n)
        if oldBB then oldBB:Destroy() end
    end

    local theme = (getThemeColor and getThemeColor()) or Color3.fromRGB(160, 140, 255)
    local bb = Instance.new("BillboardGui")
    bb.Name = "MoonHubSpeedIndicator"
    bb.Size = UDim2.new(0, 120, 0, 40)
    bb.StudsOffset = Vector3.new(0, 3.6, 0)
    bb.AlwaysOnTop = true
    bb.Parent = head

    local title = Instance.new("TextLabel", bb)
    title.Name = "RaptureLinkLabel"
    title.Size = UDim2.new(1, 0, 0, 30)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = ""
    title.Visible = false
    title.TextColor3 = theme
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 34
    title.TextStrokeTransparency = 0
    title.TextStrokeColor3 = Color3.fromRGB(18, 20, 32)
    title.TextXAlignment = Enum.TextXAlignment.Center
    title.ZIndex = 5

    local best = Instance.new("TextLabel", bb)
    best.Name = "BestScripLabel"
    best.Size = UDim2.new(1, 0, 0, 22)
    best.Position = UDim2.new(0, 0, 0, 34)
    best.BackgroundTransparency = 1
    best.Text = ""
    best.Visible = false
    best.TextColor3 = theme
    best.Font = Enum.Font.GothamBold
    best.TextSize = 18
    best.TextStrokeTransparency = 0
    best.TextStrokeColor3 = Color3.fromRGB(18, 20, 32)
    best.TextXAlignment = Enum.TextXAlignment.Center
    best.ZIndex = 5

    local spd = 0
    pcall(function()
        if type(getActiveMoveSpeed) == "function" then spd = tonumber(getActiveMoveSpeed()) or 0 end
    end)
    speedLabel = Instance.new("TextLabel", bb)
    speedLabel.Name = "SpeedLabel"
    speedLabel.Size = UDim2.new(1, 0, 0, 28)
    speedLabel.Position = UDim2.new(0, 0, 0, 60)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "Speed: " .. string.format("%.1f", spd)
    speedLabel.TextColor3 = theme
    speedLabel.Font = Enum.Font.GothamBold
    speedLabel.TextSize = 13
    speedLabel.TextStrokeTransparency = 0
    speedLabel.TextStrokeColor3 = Color3.fromRGB(18, 20, 32)
    speedLabel.ZIndex = 5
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
    if mobSetLagger1 then mobSetLagger1(laggerCarryToggled) end
    if mobSetLagger2 then mobSetLagger2(laggerToggled) end
    if setLaggerModeVisual then setLaggerModeVisual(laggerToggled) end
    if setLaggerCarryVisual then setLaggerCarryVisual(laggerCarryToggled) end
end

-- Vexa Duels speed modes: exactly one of Normal / Carry / Lagger / Lagger Carry is active.
function getCurrentSpeedModeName()
    if laggerCarryToggled then return "Lagger Carry"
    elseif laggerToggled then return "Lagger"
    elseif speedMode then return "Carry" end
    return "Normal"
end

function setSpeedMode(mode)
    if mode ~= "Carry" and mode ~= "Lagger" and mode ~= "Lagger Carry" then mode = "Normal" end
    _G.VexaLastSpeedMode = mode
    -- Auto Carry lock: while the game's carry slowdown is detected, stay in a Carry mode
    if _AutoCarry and _AutoCarry.enabled and _AutoCarry.locked and not _AutoCarry.restoring then
        if mode ~= "Carry" and mode ~= "Lagger Carry" then return end
    end
    speedMode = (mode == "Carry")
    laggerToggled = (mode == "Lagger")
    laggerCarryToggled = (mode == "Lagger Carry")
    resetMovementState()
    if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end
end

-- ============================================================
-- AUTO CARRY SPEED (ported from MoonHub)
-- Detects the game's carry slowdown (WalkSpeed < 25) -> switches to Carry / Lagger Carry,
-- locks the mode while carrying, then restores the previous mode when carry ends.
-- ============================================================
_AutoCarry = _AutoCarry or {enabled = false, wasLow = false, locked = false, savedMode = nil, restoring = false}
_AutoCarry.enabled = false
_AutoCarry.wasLow, _AutoCarry.locked, _AutoCarry.savedMode, _AutoCarry.restoring = false, false, nil, false

function _autoCarryRestore()
    _AutoCarry.locked = false
    _AutoCarry.wasLow = false
    if _AutoCarry.savedMode then
        local m = _AutoCarry.savedMode
        _AutoCarry.savedMode = nil
        _AutoCarry.restoring = true
        pcall(setSpeedMode, m)
        _AutoCarry.restoring = false
    end
end

-- Carry detection ported 1:1 from Rival (_spd_scanPodiums / _spd_nearAnimalTarget / _spd_detectAnimalHold)
autoCarryMode = "NORMAL" -- Fixed mode: Soft option removed
autoCarryModeBtn = nil
_acLastScan = _acLastScan or 0
_acPodiums = _acPodiums or {}

function _autoCarryScanPodiums()
    local list = {}
    local plots = workspace:FindFirstChild("Plots")
    if not plots then return list end
    for _, plot in ipairs(plots:GetChildren()) do
        local sign = plot:FindFirstChild("PlotSign")
        local isMine = false
        if sign then
            local yb = sign:FindFirstChild("YourBase")
            if yb and yb:IsA("BillboardGui") and yb.Enabled then isMine = true end
        end
        if not isMine then
            local podiums = plot:FindFirstChild("AnimalPodiums")
            if podiums then
                for _, podium in ipairs(podiums:GetChildren()) do
                    if podium:IsA("Model") then
                        local base = podium:FindFirstChild("Base")
                        local spawn = base and base:FindFirstChild("Spawn")
                        if spawn and spawn:IsA("BasePart") then
                            table.insert(list, spawn.Position)
                        end
                    end
                end
            end
        end
    end
    return list
end

function _autoCarryNearAnimalTarget()
    local now = tick()
    if now - _acLastScan > 2 then
        _acLastScan = now
        _acPodiums = _autoCarryScanPodiums()
    end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return false end
    local rp = root.Position
    for _, pos in ipairs(_acPodiums) do
        if (rp - pos).Magnitude <= 10 then return true end
    end
    return false
end

function _autoCarryDetectHold()
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum and hum.WalkSpeed > 0 and hum.WalkSpeed < 25 then
        return true
    end
    if LP:GetAttribute("Stealing") == true or (char and char:GetAttribute("Stealing") == true) then
        return true
    end
    return false
end

function setAutoCarry(on)
    on = on == true
    _AutoCarry.enabled = on
    if not on then _autoCarryRestore() end
    if _G.RivalAutoCarrySetVisual then pcall(_G.RivalAutoCarrySetVisual, on) end
end
_G.RivalSetAutoCarry = setAutoCarry

function _autoCarryStep()
    if not _AutoCarry.enabled then return end
    local char = LP and LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local isLow = _autoCarryDetectHold()
    if isLow == _AutoCarry.wasLow then return end
    _AutoCarry.wasLow = isLow
    if isLow then
        _AutoCarry.locked = true
        local cur = getCurrentSpeedModeName()
        if cur ~= "Carry" and cur ~= "Lagger Carry" then
            _AutoCarry.savedMode = cur
            _AutoCarry.restoring = true
            pcall(setSpeedMode, cur == "Lagger" and "Lagger Carry" or "Carry")
            _AutoCarry.restoring = false
        end
    else
        _autoCarryRestore()
    end
end

_G._RivalAutoCarryGen = (_G._RivalAutoCarryGen or 0) + 1
do
    local gen = _G._RivalAutoCarryGen
    task.spawn(function()
        while _G._RivalAutoCarryGen == gen do
            task.wait(0.05)
            pcall(_autoCarryStep)
        end
    end)
end

-- Carry key: Lagger* -> Carry, Carry -> Normal, Normal -> Carry (same as Vexa Duels)
function toggleCarryMode()
    local mode = getCurrentSpeedModeName()
    if mode == "Lagger" or mode == "Lagger Carry" then setSpeedMode("Carry")
    elseif mode == "Carry" then setSpeedMode("Normal")
    else setSpeedMode("Carry") end
end

-- Lagger key: Normal/Carry -> Lagger Carry, Lagger Carry -> Lagger, Lagger -> Lagger Carry (same as Vexa Duels)
function toggleLaggerMode()
    local mode = getCurrentSpeedModeName()
    if mode == "Lagger Carry" then setSpeedMode("Lagger")
    else setSpeedMode("Lagger Carry") end
end

function toggleLaggerCarryMode()
    setSpeedMode(getCurrentSpeedModeName() == "Lagger Carry" and "Normal" or "Lagger Carry")
end

function toggleLaggerCycle()
    toggleLaggerMode()
end

function _flatUnit(d)
    local v = _V3new(d.X, 0, d.Z)
    if v.Magnitude < 1e-4 then return _V3zero end
    return v.Unit
end

_alSuppressed, _arSuppressed = false, false
function _alAcquire() if not _alSuppressed then _alSuppressed = true; _suppressBodyLock() end end
function _alRelease() if _alSuppressed then _alSuppressed = false; _unsuppressBodyLock(true) end end
function _arAcquire() if not _arSuppressed then _arSuppressed = true; _suppressBodyLock() end end
function _arRelease() if _arSuppressed then _arSuppressed = false; _unsuppressBodyLock(true) end end

_autoToggleStamp = 0
function _autoToggleDebounced()
    local now = tick()
    if now - _autoToggleStamp < 0.12 then return true end
    _autoToggleStamp = now
    return false
end

function stopAutoLeft()
    if moonPendingCarryResume == "AutoLeft" then moonPendingCarryResume = nil end
    if alConn then alConn:Disconnect(); alConn = nil end
    alPhase = 1
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum:Move(_V3zero, false) end
    end
    if autoLeftSetVisual then autoLeftSetVisual(false) end
    if mobSetAutoLeft then mobSetAutoLeft(false) end
    _alRelease()
end

function startAutoLeft()
    if _G.MoonIsHoldingBrainrot() then
        autoLeftEnabled = false
        moonTogglePending("AutoLeft")
        return
    end
    if moonPendingCarryResume == "AutoLeft" then moonPendingCarryResume = nil end
    if autoRightEnabled then
        autoRightEnabled = false
        stopAutoRight()
        if autoRightSetVisual then autoRightSetVisual(false) end
        if mobSetAutoRight then mobSetAutoRight(false) end
    end
    _G._AmbitiousAntiBatDesiredXZ = nil
    _G.MoonHubSpeedIntended = nil
    _alAcquire()
    if alConn then alConn:Disconnect() end
    alPhase = 1
    alConn = RunService.Heartbeat:Connect(function()
        if not autoLeftEnabled then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        local spd = getAutoPathSpeed()
        if alPhase == 1 then
            local tgt = _V3new(AP.L1.X, root.Position.Y, AP.L1.Z)
            if (tgt - root.Position).Magnitude < 1 then
                alPhase = 2
                local d = AP.L2 - root.Position
                local mv = _flatUnit(d)
                hum:Move(mv, false)
                if not (_G.MoonHubAntiBatPulsing or _G._AmbitiousAntiBatSpiking) then
                    root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                end
                return
            end
            local d = AP.L1 - root.Position
            local mv = _flatUnit(d)
            hum:Move(mv, false)
            if not (_G.MoonHubAntiBatPulsing or _G._AmbitiousAntiBatSpiking) then
                    root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                end
        elseif alPhase == 2 then
            local tgt = _V3new(AP.L2.X, root.Position.Y, AP.L2.Z)
            if (tgt - root.Position).Magnitude < 1 then
                hum:Move(_V3zero, false)
                if not (_G.MoonHubAntiBatPulsing or _G._AmbitiousAntiBatSpiking) then
                    root.AssemblyLinearVelocity = _V3zero
                end
                autoLeftEnabled = false
                if alConn then alConn:Disconnect(); alConn = nil end
                alPhase = 1
                if autoLeftSetVisual then autoLeftSetVisual(false) end
                if mobSetAutoLeft then mobSetAutoLeft(false) end
                _alRelease()
                local facePos = _V3new(AP.L_FACE.X, root.Position.Y, AP.L_FACE.Z)
                if (facePos - root.Position).Magnitude > 0.01 then
                    root.CFrame = _CFnew(root.Position, facePos)
                end
                return
            end
            local d = AP.L2 - root.Position
            local mv = _flatUnit(d)
            hum:Move(mv, false)
            if not (_G.MoonHubAntiBatPulsing or _G._AmbitiousAntiBatSpiking) then
                    root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                end
        end
    end)
end

function stopAutoRight()
    if moonPendingCarryResume == "AutoRight" then moonPendingCarryResume = nil end
    if arConn then arConn:Disconnect(); arConn = nil end
    arPhase = 1
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum:Move(_V3zero, false) end
    end
    if autoRightSetVisual then autoRightSetVisual(false) end
    if mobSetAutoRight then mobSetAutoRight(false) end
    _arRelease()
end

function startAutoRight()
    if _G.MoonIsHoldingBrainrot() then
        autoRightEnabled = false
        moonTogglePending("AutoRight")
        return
    end
    if moonPendingCarryResume == "AutoRight" then moonPendingCarryResume = nil end
    if autoLeftEnabled then
        autoLeftEnabled = false
        stopAutoLeft()
        if autoLeftSetVisual then autoLeftSetVisual(false) end
        if mobSetAutoLeft then mobSetAutoLeft(false) end
    end
    _G._AmbitiousAntiBatDesiredXZ = nil
    _G.MoonHubSpeedIntended = nil
    _arAcquire()
    if arConn then arConn:Disconnect() end
    arPhase = 1
    arConn = RunService.Heartbeat:Connect(function()
        if not autoRightEnabled then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        local spd = getAutoPathSpeed()
        if arPhase == 1 then
            local tgt = _V3new(AP.R1.X, root.Position.Y, AP.R1.Z)
            if (tgt - root.Position).Magnitude < 1 then
                arPhase = 2
                local d = AP.R2 - root.Position
                local mv = _flatUnit(d)
                hum:Move(mv, false)
                if not (_G.MoonHubAntiBatPulsing or _G._AmbitiousAntiBatSpiking) then
                    root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                end
                return
            end
            local d = AP.R1 - root.Position
            local mv = _flatUnit(d)
            hum:Move(mv, false)
            if not (_G.MoonHubAntiBatPulsing or _G._AmbitiousAntiBatSpiking) then
                    root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                end
        elseif arPhase == 2 then
            local tgt = _V3new(AP.R2.X, root.Position.Y, AP.R2.Z)
            if (tgt - root.Position).Magnitude < 1 then
                hum:Move(_V3zero, false)
                if not (_G.MoonHubAntiBatPulsing or _G._AmbitiousAntiBatSpiking) then
                    root.AssemblyLinearVelocity = _V3zero
                end
                autoRightEnabled = false
                if arConn then arConn:Disconnect(); arConn = nil end
                arPhase = 1
                if autoRightSetVisual then autoRightSetVisual(false) end
                if mobSetAutoRight then mobSetAutoRight(false) end
                _arRelease()
                local facePos = _V3new(AP.R_FACE.X, root.Position.Y, AP.R_FACE.Z)
                if (facePos - root.Position).Magnitude > 0.01 then
                    root.CFrame = _CFnew(root.Position, facePos)
                end
                return
            end
            local d = AP.R2 - root.Position
            local mv = _flatUnit(d)
            hum:Move(mv, false)
            if not (_G.MoonHubAntiBatPulsing or _G._AmbitiousAntiBatSpiking) then
                    root.AssemblyLinearVelocity = _V3new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                end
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
local ACTIVATE_DISTANCE = 13
local MIN_FOLLOW_DISTANCE = 1
local PREDICTION_TIME = 0.22
local PREDICT_AHEAD = 3
local JUMP_SPEED_BOOST = 1.5
local JUMP_THRESHOLD = 8
local ACTIVATION_DELAY = 0.2
local AIRBORNE_THRESHOLD = 0.15
local FLOAT_Y_THRESHOLD = 3
local FALLING_THRESHOLD = -8
local RISING_THRESHOLD = 8
local VERTICAL_OFFSET_MULTIPLIER = 0.15
local JUMPBOOST_Y_THRESHOLD = 35
local EXTREME_JUMPBOOST_THRESHOLD = 50
local JUMPBOOST_SUSTAINED_TIME = 0.15
local MAX_VELOCITY_CHANGE = 150
local VELOCITY_SMOOTHING = 0.2
local MAX_HORIZONTAL_VELOCITY = 80
local ERRATIC_MOVEMENT_THRESHOLD = 3
local SERVER_TICKRATE = 1/60
local PING_SAMPLE_SIZE = 10
local MIN_PING_COMPENSATION = 0.03
local MAX_PING_COMPENSATION = 0.25
local ACCELERATION_PREDICTION_WEIGHT = 0.3
local DIRECTION_CHANGE_DETECTION_TIME = 0.12
local QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5
local GRAVITY = 196.2
local AIR_CONTROL_FACTOR = 0.8
local AERIAL_VELOCITY_DECAY = 0.95
local AERIAL_DIRECTION_CHANGE_WEIGHT = 0.6
local MIN_AIRBORNE_TIME = 0.08
local AERIAL_SMOOTHING = 0.15
local STRAFE_DETECTION_THRESHOLD = 0.7
local HIGH_JUMP_THRESHOLD = 20
local FALLING_SPEED_THRESHOLD = -15
local GRAVITY_PREDICTION_WEIGHT = 1.0
local MULTI_JUMP_DETECTION_WINDOW = 0.2
local UPWARD_VELOCITY_RESET_THRESHOLD = 10
local VERTICAL_POSITION_LEAD = 2.5
local FALLING_VERTICAL_LEAD = 3.5

local predictionSphere = nil
local targetPlayer = nil
local lastTargetPos = nil
local targetVelocity = Vector3.new(0, 0, 0)
local smoothedVelocity = Vector3.new(0, 0, 0)
local velocityHistory = {}
local MAX_HISTORY = 8
local airborneTime = 0
local lastActivationTime = 0
local highYVelocityTime = 0
local pingHistory = {}
local currentPing = 0.1
local accelerationHistory = {}
local MAX_ACCEL_HISTORY = 4
local lastDirectionChangeTime = 0
local previousDirection = nil
local wasAirborne = false
local aerialVelocityHistory = {}
local MAX_AERIAL_HISTORY = 6
local aerialSmoothVelocity = Vector3.new(0, 0, 0)
local lastYVelocity = 0
local peakHeight = 0
local groundHeight = 0
local lastJumpTime = 0
local isMultiJumping = false
local verticalVelocityHistory = {}
local MAX_VERTICAL_HISTORY = 5

local function getNearestPlayer()
    local char = LP.Character
    if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local myPos = root.Position
    local nearestDist = math.huge
    local nearestPlayer = nil
    local MAX_TARGET_DISTANCE = 250
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local otherRoot = p.Character:FindFirstChild("HumanoidRootPart")
            local otherHum = p.Character:FindFirstChildOfClass("Humanoid")
            if otherRoot and otherHum and otherHum.Health > 0 then
                local targetPos = otherRoot.Position
                if type(_G.MoonAntiVoidPosition) == "function" then targetPos = _G.MoonAntiVoidPosition(p, targetPos) end
                local dist = (myPos - targetPos).Magnitude
                if dist <= MAX_TARGET_DISTANCE and dist < nearestDist then
                    nearestDist = dist
                    nearestPlayer = p
                end
            end
        end
    end
    return nearestPlayer
end

local function getAverageVelocity()
    if #velocityHistory == 0 then return Vector3.new(0, 0, 0) end
    local sum = Vector3.new(0, 0, 0)
    for _, vel in ipairs(velocityHistory) do sum = sum + vel end
    return sum / #velocityHistory
end

local function getAverageAcceleration()
    if #accelerationHistory == 0 then return Vector3.new(0, 0, 0) end
    local sum = Vector3.new(0, 0, 0)
    for _, a in ipairs(accelerationHistory) do sum = sum + a end
    return sum / #accelerationHistory
end

local function getAverageAerialVelocity()
    if #aerialVelocityHistory == 0 then return Vector3.new(0, 0, 0) end
    local sum = Vector3.new(0, 0, 0)
    for _, vel in ipairs(aerialVelocityHistory) do
        sum = sum + Vector3.new(vel.X, 0, vel.Z)
    end
    return sum / #aerialVelocityHistory
end

local function getAverageVerticalVelocity()
    if #verticalVelocityHistory == 0 then return 0 end
    local sum = 0
    for _, y in ipairs(verticalVelocityHistory) do sum = sum + y end
    return sum / #verticalVelocityHistory
end

local function detectMultiJump(currentYVel, wasRising)
    local t = tick()
    if lastYVelocity < -5 and currentYVel > UPWARD_VELOCITY_RESET_THRESHOLD then
        if t - lastJumpTime < MULTI_JUMP_DETECTION_WINDOW then return true end
        lastJumpTime = t
        return true
    end
    return false
end

local function isFallingFromHeight(currentPos, yVel)
    return (currentPos.Y - groundHeight > HIGH_JUMP_THRESHOLD) and yVel < FALLING_SPEED_THRESHOLD
end

local function isAerialStrafing()
    if #aerialVelocityHistory < 3 then return false end
    local dc = 0
    for i = 2, #aerialVelocityHistory do
        local v1 = Vector3.new(aerialVelocityHistory[i-1].X, 0, aerialVelocityHistory[i-1].Z)
        local v2 = Vector3.new(aerialVelocityHistory[i].X, 0, aerialVelocityHistory[i].Z)
        if v1.Magnitude > 3 and v2.Magnitude > 3 then
            if v1.Unit:Dot(v2.Unit) < STRAFE_DETECTION_THRESHOLD then
                dc = dc + 1
            end
        end
    end
    return dc >= 2
end

local function detectDirectionChange(currentVel)
    local horizontal = Vector3.new(currentVel.X, 0, currentVel.Z)
    if horizontal.Magnitude < 5 then return false end
    if previousDirection then
        local dot = previousDirection:Dot(horizontal.Unit)
        if dot < 0.5 then
            local t = tick()
            if t - lastDirectionChangeTime < DIRECTION_CHANGE_DETECTION_TIME then
                previousDirection = horizontal.Unit
                lastDirectionChangeTime = t
                return true
            end
            lastDirectionChangeTime = t
        end
    end
    previousDirection = horizontal.Unit
    return false
end

local function isErraticMovement()
    if #velocityHistory < 3 then return false end
    local changes = 0
    for i = 2, #velocityHistory do
        local v1 = Vector3.new(velocityHistory[i-1].X, 0, velocityHistory[i-1].Z)
        local v2 = Vector3.new(velocityHistory[i].X, 0, velocityHistory[i].Z)
        if v1.Magnitude > 5 and v2.Magnitude > 5 then
            if v1.Unit:Dot(v2.Unit) < 0.3 then changes = changes + 1 end
        end
    end
    return changes >= ERRATIC_MOVEMENT_THRESHOLD
end

local function isInfiniteJumping()
    if #velocityHistory < 3 then return false end
    local yc = 0
    for i = 2, #velocityHistory do
        if math.abs(velocityHistory[i].Y - velocityHistory[i-1].Y) > 15 then
            yc = yc + 1
        end
    end
    return yc >= 2
end

local function isJumpBoostCheat()
    return math.abs(targetVelocity.Y) > JUMPBOOST_Y_THRESHOLD and highYVelocityTime > JUMPBOOST_SUSTAINED_TIME
end

local function isExtremeJumpBoost()
    return math.abs(targetVelocity.Y) > EXTREME_JUMPBOOST_THRESHOLD
end

local function isFloating()
    return airborneTime > AIRBORNE_THRESHOLD and math.abs(targetVelocity.Y) > FLOAT_Y_THRESHOLD
end

local function checkAirborne(targetRoot)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {targetPlayer.Character, LP.Character}
    local rayResult = workspace:Raycast(targetRoot.Position, Vector3.new(0, -100, 0), params)
    if rayResult then
        groundHeight = rayResult.Position.Y
        return false
    end
    return true
end

local function clampVelocityChange(newVel, oldVel, maxChange)
    local delta = newVel - oldVel
    if delta.Magnitude > maxChange then
        return oldVel + (delta.Unit * maxChange)
    end
    return newVel
end

local function smoothVelocity(current, target, alpha)
    return current:Lerp(target, alpha)
end

local function predictAerialPosition(currentPos, velocity, dt, isStrafing, isFastFalling, isMultiJump)
    local horizVel = Vector3.new(velocity.X, 0, velocity.Z)
    local vertVel = velocity.Y

    if isStrafing then
        local avgAerial = getAverageAerialVelocity()
        horizVel = Vector3.new(avgAerial.X, 0, avgAerial.Z) * AIR_CONTROL_FACTOR
    else
        horizVel = horizVel * AIR_CONTROL_FACTOR
    end

    horizVel = horizVel * AERIAL_VELOCITY_DECAY

    local gravityEffect = GRAVITY * GRAVITY_PREDICTION_WEIGHT
    if isMultiJump then
        gravityEffect = gravityEffect * 0.3
        vertVel = vertVel * 0.9
    end

    local verticalDisplacement
    if isFastFalling then
        verticalDisplacement = (vertVel * dt) - (0.5 * gravityEffect * 1.2 * dt * dt) - (FALLING_VERTICAL_LEAD * dt)
    else
        verticalDisplacement = (vertVel * dt) - (0.5 * gravityEffect * dt * dt)
    end

    if vertVel > RISING_THRESHOLD and not isMultiJump then
        verticalDisplacement = verticalDisplacement + (VERTICAL_POSITION_LEAD * dt)
    end

    return currentPos + horizVel * dt + Vector3.new(0, verticalDisplacement, 0)
end

local function predictServerPosition(currentPos, velocity, acceleration, ping, isQuickTurn, isAerial, isStrafing, isFastFalling, isMultiJump)
    local serverDelay = ping + SERVER_TICKRATE
    if isQuickTurn then serverDelay = serverDelay * QUICK_DIRECTION_CHANGE_MULTIPLIER end
    if isAerial then
        return predictAerialPosition(currentPos, velocity, serverDelay, isStrafing, isFastFalling, isMultiJump)
    end

    local predictedPos = currentPos + velocity * serverDelay
    if acceleration.Magnitude > 1 then
        predictedPos = predictedPos + (acceleration * ACCELERATION_PREDICTION_WEIGHT) * (serverDelay * serverDelay * 0.5)
    end
    return predictedPos
end

local SPHERE_SMOOTH_SPEED = 15

local function createPredictionSphere()
    if predictionSphere then predictionSphere:Destroy() end
    predictionSphere = Instance.new("Part")
    predictionSphere.Name = "PredictionSphere"
    predictionSphere.Shape = Enum.PartType.Ball
    predictionSphere.Size = Vector3.new(2, 2, 2)
    predictionSphere.Anchored = true
    predictionSphere.CanCollide = false
    predictionSphere.Material = Enum.Material.Neon
    predictionSphere.Color = Color3.fromRGB(100, 180, 255)
    predictionSphere.Transparency = 0.4
    local light = Instance.new("PointLight")
    light.Color = Color3.fromRGB(100, 180, 255)
    light.Range = 8
    light.Brightness = 2
    light.Parent = predictionSphere
    predictionSphere.Parent = workspace
    return predictionSphere
end

local function updatePredictionSphere(targetPosition, dt)
    if not predictionSphere then return end
    local alpha = math.min(1, dt * SPHERE_SMOOTH_SPEED)
    predictionSphere.CFrame = predictionSphere.CFrame:Lerp(CFrame.new(targetPosition), alpha)
end

local function updateRotationAngular(lookDirection, rootPart)
    if not rootPart then return end
    if lookDirection.Magnitude < 0.01 then return end
    local currentLook = rootPart.CFrame.LookVector
    local targetDir = lookDirection.Unit
    local axis = currentLook:Cross(targetDir)
    local angle = math.asin(math.clamp(axis.Magnitude, -1, 1))
    if axis.Magnitude > 0.01 then
        local rotSpeed = 80
        rootPart.AssemblyAngularVelocity = axis.Unit * angle * rotSpeed
    else
        rootPart.AssemblyAngularVelocity = Vector3.zero
    end
end

local circleConnection = nil
local circleSafetyConn = nil

-- Ported from Vision's Bat Aimbot: ping-compensated prediction + hybrid legacy/predicted steering.
local _mba = { C = {
    ACTIVATE_DISTANCE = 13, MIN_FOLLOW_DISTANCE = 1, PREDICTION_TIME = 0.22, PREDICT_AHEAD = 3,
    MAX_VELOCITY_CHANGE = 150, VELOCITY_SMOOTHING = 0.2, MAX_HORIZONTAL_VELOCITY = 80,
    SERVER_TICKRATE = 1 / 60, MIN_PING_COMPENSATION = 0.03, MAX_PING_COMPENSATION = 0.25,
    ACCELERATION_PREDICTION_WEIGHT = 0.3, DIRECTION_CHANGE_DETECTION_TIME = 0.12,
    QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5, GRAVITY = 196.2, AIR_CONTROL_FACTOR = 0.8,
    MIN_AIRBORNE_TIME = 0.08,
} }   -- single local (Lua local-variable limit); helpers live on this table
function _mba.avg(list)
    if #list == 0 then return Vector3.zero end
    local sum = Vector3.zero
    for _, v in ipairs(list) do sum = sum + v end
    return sum / #list
end
function _mba.push(list, value, maxCount)
    table.insert(list, value)
    if #list > maxCount then table.remove(list, 1) end
end
function _mba.reset()
    _mba.targetPlayer = nil
    _mba.lastTargetPos = nil
    _mba.targetVelocity = Vector3.zero
    _mba.smoothedVelocity = Vector3.zero
    _mba.velocityHistory = {}
    _mba.accelerationHistory = {}
    _mba.aerialVelocityHistory = {}
    _mba.previousDirection = nil
    _mba.lastDirectionChangeTime = 0
    _mba.airborneTime = 0
end
_mba.reset()
_mba.currentPing, _mba.realPingMs, _mba.lastPingCheck = 0.1, 0, 0

local function getRivalHubAimbotBat(char)
    local equipped = char and char:FindFirstChildOfClass("Tool")
    if equipped then
        local name = equipped.Name:lower()
        if name:find("bat", 1, true) or name:find("slap", 1, true) then return equipped end
    end
    local backpack = LP:FindFirstChildOfClass("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                local name = tool.Name:lower()
                if name:find("bat", 1, true) or name:find("slap", 1, true) then return tool end
            end
        end
    end
    return nil
end

local function getRivalHubRenderCFrame(root)
    if not root then return nil end
    local ok, rendered = pcall(root.GetRenderCFrame, root)
    return ok and rendered or root.CFrame
end

startCircleCombat = function()
    if circleConnection then return end
    local bubbleAimbot = _G.__RivalHubBubbleAimbotState or { nextSwingAt = 0, target = nil, intendedVelocity = Vector3.zero }
    _G.__RivalHubBubbleAimbotState = bubbleAimbot

    local function clearAngV()
        local c = LP.Character
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if r then
            local a = r:FindFirstChild("_RivalHub_AngV"); if a then a:Destroy() end
            local at = r:FindFirstChild("_RivalHub_Att"); if at then at:Destroy() end
        end
    end

    local function ensureAngV(r)
        if not r then return nil end
        local a = r:FindFirstChild("_RivalHub_AngV"); if a then a:Destroy() end
        local at = r:FindFirstChild("_RivalHub_Att"); if at then at:Destroy() end
        local att = Instance.new("Attachment")
        att.Name = "_RivalHub_Att"
        att.Parent = r
        local angV = Instance.new("AngularVelocity")
        angV.Name = "_RivalHub_AngV"
        angV.Attachment0 = att
        angV.RelativeTo = Enum.ActuatorRelativeTo.World
        angV.MaxTorque = math.huge
        angV.AngularVelocity = Vector3.zero
        angV.Parent = r
        return angV
    end

    circleConnection = RunService.RenderStepped:Connect(function(deltaTime)
        if not State.bypassBatEnabled then
            if circleConnection then circleConnection:Disconnect(); circleConnection = nil end
            if circleSafetyConn then circleSafetyConn:Disconnect(); circleSafetyConn = nil end
            clearAngV()
            return
        end

        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local humanoid = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid or humanoid.Health <= 0 then
            clearAngV()
            return
        end
        if _G.MoonHubHardHit and _G.MoonHubHardHit() then
            clearAngV()
            return
        end
        humanoid.AutoRotate = false

        local angV = nil
        clearAngV()   -- direct AssemblyAngularVelocity (Vision method); no AngularVelocity constraint

        local bat = getRivalHubAimbotBat(char)
        if bat and bat.Parent ~= char then
            pcall(humanoid.EquipTool, humanoid, bat)
        end
        if not bat then return end

        targetPlayer = getNearestPlayer()
        local targetRoot = targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
        local targetHum = targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChildOfClass("Humanoid")
        if not targetRoot or not targetHum or targetHum.Health <= 0 then
            bubbleAimbot.target = nil
            _mba.reset()
            root.AssemblyAngularVelocity = Vector3.zero
            local nv = root.AssemblyLinearVelocity
            root.AssemblyLinearVelocity = Vector3.new(0, nv.Y * 0.5, 0)   -- Vision: stop drifting with no target
            pcall(function() humanoid:Move(Vector3.zero, false) end)
            humanoid.AutoRotate = true
            return
        end

        bubbleAimbot.target = targetRoot
        local C = _mba.C
        local targetPosition, isGhost = targetRoot.Position, false
        if type(_G.MoonAntiVoidPosition) == "function" then targetPosition, isGhost = _G.MoonAntiVoidPosition(targetPlayer, targetPosition) end

        -- ping compensation (every 0.5 s)
        if tick() - _mba.lastPingCheck >= 0.5 then
            _mba.lastPingCheck = tick()
            local okP, ping = pcall(function() return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() end)
            if okP and type(ping) == "number" then _mba.realPingMs = math.floor(ping) end
            _mba.currentPing = math.clamp(_mba.realPingMs / 1000, C.MIN_PING_COMPENSATION, C.MAX_PING_COMPENSATION)
        end

        if _mba.targetPlayer ~= targetPlayer then
            _mba.reset()
            _mba.targetPlayer = targetPlayer
            _mba.lastTargetPos = targetPosition
            _mba.targetVelocity = isGhost and Vector3.zero or targetRoot.AssemblyLinearVelocity
            _mba.smoothedVelocity = _mba.targetVelocity
        end

        local dt = math.max(deltaTime or 0, 1 / 240)
        if isGhost then
            _mba.targetVelocity, _mba.smoothedVelocity, _mba.lastTargetPos = Vector3.zero, Vector3.zero, targetPosition
        elseif _mba.lastTargetPos then
            local velocity = (targetPosition - _mba.lastTargetPos) / dt
            local change = velocity - _mba.targetVelocity
            if change.Magnitude > C.MAX_VELOCITY_CHANGE then
                velocity = _mba.targetVelocity + change.Unit * C.MAX_VELOCITY_CHANGE
            end
            local hz = Vector3.new(velocity.X, 0, velocity.Z)
            if hz.Magnitude > C.MAX_HORIZONTAL_VELOCITY then
                hz = hz.Unit * C.MAX_HORIZONTAL_VELOCITY
                velocity = Vector3.new(hz.X, velocity.Y, hz.Z)
            end
            _mba.push(_mba.accelerationHistory, (velocity - _mba.targetVelocity) / dt, 4)
            _mba.push(_mba.velocityHistory, velocity, 8)
            _mba.targetVelocity = velocity
            _mba.smoothedVelocity = _mba.smoothedVelocity:Lerp(velocity, C.VELOCITY_SMOOTHING)
            _mba.lastTargetPos = targetPosition
        end

        local airborne = targetHum.FloorMaterial == Enum.Material.Air
        _mba.airborneTime = airborne and (_mba.airborneTime + dt) or 0
        if airborne and _mba.airborneTime >= C.MIN_AIRBORNE_TIME then
            _mba.push(_mba.aerialVelocityHistory, _mba.targetVelocity, 6)
        elseif not airborne then
            _mba.aerialVelocityHistory = {}
        end
        local velocity = _mba.smoothedVelocity
        if airborne and #_mba.aerialVelocityHistory > 0 then
            local aerial = _mba.avg(_mba.aerialVelocityHistory)
            velocity = Vector3.new(aerial.X, _mba.targetVelocity.Y, aerial.Z) * C.AIR_CONTROL_FACTOR
        end

        local quickChange = false
        local hv = Vector3.new(_mba.targetVelocity.X, 0, _mba.targetVelocity.Z)
        if hv.Magnitude > 5 then
            local direction = hv.Unit
            if _mba.previousDirection and _mba.previousDirection:Dot(direction) < 0.5 then
                quickChange = tick() - _mba.lastDirectionChangeTime < C.DIRECTION_CHANGE_DETECTION_TIME
                _mba.lastDirectionChangeTime = tick()
            end
            _mba.previousDirection = direction
        end

        local lead = _mba.currentPing + C.SERVER_TICKRATE
        if quickChange then lead = lead * C.QUICK_DIRECTION_CHANGE_MULTIPLIER end
        local acceleration = _mba.avg(_mba.accelerationHistory)
        local predicted = targetPosition + velocity * lead
            + acceleration * C.ACCELERATION_PREDICTION_WEIGHT * (lead * lead * 0.5)
        local predictionTime = C.PREDICTION_TIME * 1.1
        if airborne then
            predicted = predicted + velocity * predictionTime
                + Vector3.new(0, -0.5 * C.GRAVITY * predictionTime * predictionTime, 0)
        else
            predicted = predicted + velocity * predictionTime
        end
        local flatVelocity = Vector3.new(velocity.X, 0, velocity.Z)
        local predictedTarget = flatVelocity.Magnitude > 1 and (predicted + flatVelocity.Unit * C.PREDICT_AHEAD) or predicted
        local bubbleGoal = predictedTarget - root.Position

        -- legacy (target-version) approach offset + rotation, blended with the predicted one
        local legacyTarget = targetPosition + _G.MoonSafeFacingOffset(targetRoot, 0.3)
        local legacyDirection = legacyTarget - root.Position
        local legacyFlat = Vector3.new(legacyDirection.X, 0, legacyDirection.Z)
        local legacyFlatUnit = legacyFlat.Magnitude > 0 and legacyFlat.Unit or Vector3.zero
        local legacyY = (targetPosition.Y + 3.7 - root.Position.Y) * 19.5 + velocity.Y * 0.8
        if humanoid.FloorMaterial ~= Enum.Material.Air then legacyY = math.max(legacyY, 13) end
        legacyY = math.clamp(legacyY, -70, 110)

        local spd = tonumber(State.bypassBatSpeed) or tonumber(BYPASS_AIMBOT_SPEED) or 58
        if spd ~= spd or spd <= 0 or spd == math.huge then spd = 58 end
        spd = math.clamp(spd, 1, 120)
        local legacyVelocity = Vector3.new(legacyFlatUnit.X * spd, legacyY, legacyFlatUnit.Z * spd)
        local bubbleVelocity = bubbleGoal.Magnitude > C.MIN_FOLLOW_DISTANCE and bubbleGoal.Unit * spd or Vector3.zero

        if bubbleGoal.Magnitude > 0.01 then
            local cross = root.CFrame.LookVector:Cross(bubbleGoal.Unit)
            local angle = math.asin(math.clamp(cross.Magnitude, -1, 1))
            root.AssemblyAngularVelocity = cross.Magnitude > 0.01 and cross.Unit * angle * 80 or Vector3.zero
        end
        if legacyDirection.Magnitude > 0.1 then
            local goalCF = CFrame.lookAt(root.Position, legacyTarget)
            local diffCF = root.CFrame:ToObjectSpace(goalCF)
            local rx, ry, rz = diffCF:ToOrientation()
            rx = math.clamp(rx, -2.5, 2.5); ry = math.clamp(ry, -2.5, 2.5); rz = math.clamp(rz, -2.5, 2.5)
            local legacyAngular = root.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42))
            root.AssemblyAngularVelocity = root.AssemblyAngularVelocity:Lerp(legacyAngular, 0.45)
        end

        local distance = (targetPosition - root.Position).Magnitude
        if distance <= C.ACTIVATE_DISTANCE then
            local now = tick()
            if now >= (bubbleAimbot.nextSwingAt or 0) then
                bubbleAimbot.nextSwingAt = now + 0.08
                pcall(bat.Activate, bat)
                local remote = bat:FindFirstChildWhichIsA("RemoteEvent")
                if remote then pcall(function() remote:FireServer() end) end
            end
        end

        if bubbleGoal.Magnitude > C.MIN_FOLLOW_DISTANCE then
            local hybrid = bubbleVelocity:Lerp(legacyVelocity, 0.45)
            bubbleAimbot.intendedVelocity = hybrid
            root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(hybrid, 0.8)
            pcall(function() humanoid:Move(legacyFlatUnit, false) end)
        else
            bubbleAimbot.intendedVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y * 0.5, 0)
            root.AssemblyLinearVelocity = bubbleAimbot.intendedVelocity
            pcall(function() humanoid:Move(Vector3.zero, false) end)
        end
    end)

    circleSafetyConn = RunService.Heartbeat:Connect(function()
        if not State.bypassBatEnabled then
            if circleSafetyConn then circleSafetyConn:Disconnect(); circleSafetyConn = nil end
            return
        end
        local c = LP.Character
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if not r then return end
        local v = r.AssemblyLinearVelocity
        if math.abs(v.X) > 350 or math.abs(v.Z) > 350 then
            r.AssemblyLinearVelocity = bubbleAimbot.intendedVelocity or Vector3.zero
        end
    end)
end

stopCircleCombat = function()
    if circleConnection then
        circleConnection:Disconnect()
        circleConnection = nil
    end
    if circleSafetyConn then
        circleSafetyConn:Disconnect()
        circleSafetyConn = nil
    end
    do
        local c = LP.Character
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if r then
            local a = r:FindFirstChild("_RivalHub_AngV"); if a then a:Destroy() end
            local at = r:FindFirstChild("_RivalHub_Att"); if at then at:Destroy() end
        end
    end
    if predictionSphere then
        predictionSphere:Destroy()
        predictionSphere = nil
    end
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = true end
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then root.AssemblyAngularVelocity = Vector3.zero end
    end
    _mba.reset()
    targetPlayer = nil
    lastTargetPos = nil
    targetVelocity = Vector3.zero
    smoothedVelocity = Vector3.zero
    velocityHistory = {}
    accelerationHistory = {}
    aerialVelocityHistory = {}
    verticalVelocityHistory = {}
    aerialSmoothVelocity = Vector3.zero
    airborneTime = 0
    highYVelocityTime = 0
    previousDirection = nil
    wasAirborne = false
    lastYVelocity = 0
    peakHeight = 0
    isMultiJumping = false
    lastActivationTime = 0
    if _G.__RivalHubBubbleAimbotState then
        _G.__RivalHubBubbleAimbotState.target = nil
        _G.__RivalHubBubbleAimbotState.nextSwingAt = 0
    end
end

end

function stopAimbotAdapt()
    State.bypassBatEnabled = false
    if stopCircleCombat then pcall(stopCircleCombat) end
    _aimbotConn = nil
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.AutoRotate = true
        hum.PlatformStand = false
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
    end
    if root then
        local sv = root.AssemblyLinearVelocity   -- Vision resetAutoBatMotion: keep 30% of horizontal speed
        root.AssemblyLinearVelocity = _V3new(sv.X * 0.3, sv.Y, sv.Z * 0.3)
        root.AssemblyAngularVelocity = _V3zero
    end
    _prevAutoRotate = nil
    lastMoveDir = _V3zero
    _unsuppressBodyLock(true)
end

function startAimbotAdapt()
    State.bypassBatSpeed = tonumber(State.bypassBatSpeed) or tonumber(BYPASS_AIMBOT_SPEED) or 58
    State.bypassBatEnabled = true
    _suppressBodyLock()
    local hum0 = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum0 and _prevAutoRotate == nil then _prevAutoRotate = hum0.AutoRotate end
    startCircleCombat()
end

function disableAutoBat()
    if moonPendingCarryResume == "AutoBat" then moonPendingCarryResume = nil end
    autoBatEnabled = false
    if autoBatSetVisual then autoBatSetVisual(false) end
    if mobSetAutoBat then mobSetAutoBat(false) end
    stopAimbotAdapt()
end

function enableAutoBat()
    if _G.MoonIsHoldingBrainrot() then
        autoBatEnabled = false
        moonTogglePending("AutoBat")
        return
    end
    if moonPendingCarryResume == "AutoBat" then moonPendingCarryResume = nil end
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
    autoBatEnabled = true
    if autoBatSetVisual then autoBatSetVisual(true) end
    if mobSetAutoBat then mobSetAutoBat(true) end
    startAimbotAdapt()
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

--------------------------------------------------------------------
-- Bat Counter (V1, from Ambitious): when you get ragdolled it turns you toward the
-- nearest enemy and swings your bat for 0.7s, then releases the aim.
--------------------------------------------------------------------
do
    local SLAPS = {"Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap", "Emerald Slap",
        "Ruby Slap", "Dark Matter Slap", "Flame Slap", "Nuclear Slap", "Galaxy Slap", "Glitched Slap"}
    local debounce = false
    local runtimeEnabled = false
    local medusaHandledStamp = 0
    -- Same filter TP Ragdoll uses: ignore the ragdoll if the nearest enemy is already down.
    local BAT_SKIP_IF_ENEMY_DOWN = true

    -- Keep the source's Medusa timestamp signal available in this host script.
    if _G.MoonHubMedusaWatcherCleanup then pcall(_G.MoonHubMedusaWatcherCleanup) end
    local medusaWatchConns = {}
    local medusaCharConn
    local function clearMedusaWatcher()
        for _, c in ipairs(medusaWatchConns) do pcall(function() c:Disconnect() end) end
        medusaWatchConns = {}
    end
    local function hookMedusaPart(part)
        if not part:IsA("BasePart") then return end
        table.insert(medusaWatchConns, part:GetPropertyChangedSignal("Anchored"):Connect(function()
            if part.Anchored and part.Transparency == 1 then
                _G._AmbitiousMedusaHitTime = tick()
                if type(_G.RivalAntiBatPanicOff) == "function" then
                    pcall(_G.RivalAntiBatPanicOff, "medusa")
                end
                -- Instant medusa path for modes 2 and 3 (reply with BAT only, never medusa tool)
                local mode = tonumber(_G.batCounterMode) or tonumber(batCounterMode) or 3
                if batCounterEnabled and runtimeEnabled and (mode == 2 or mode == 3) then
                    local st = tonumber(_G._AmbitiousMedusaHitTime) or 0
                    if st ~= 0 and st ~= medusaHandledStamp then
                        medusaHandledStamp = st
                        if type(_G.__MoonHubFireBatCounterReply) == "function" then
                            pcall(_G.__MoonHubFireBatCounterReply, "medusa-instant")
                        end
                    end
                end
            end
        end))
    end
    local function attachMedusaWatcher(char)
        clearMedusaWatcher()
        _G._AmbitiousMedusaHitTime = 0
        if not char then return end
        for _, part in ipairs(char:GetDescendants()) do hookMedusaPart(part) end
        table.insert(medusaWatchConns, char.DescendantAdded:Connect(hookMedusaPart))
    end
    if LP.Character then attachMedusaWatcher(LP.Character) end
    medusaCharConn = LP.CharacterAdded:Connect(function(char)
        task.wait()
        attachMedusaWatcher(char)
    end)
    _G.MoonHubMedusaWatcherCleanup = function()
        clearMedusaWatcher()
        if medusaCharConn then pcall(function() medusaCharConn:Disconnect() end); medusaCharConn = nil end
    end

    -- look at nearest enemy (unlimited radius)
    local look = { part = nil, align = nil, conn = nil, died = nil, humanoid = nil, prevAutoRotate = nil }
    local lookParent = workspace:FindFirstChild("Terrain") or workspace

    local function restoreLookAutoRotate(hum, clearSaved)
        hum = hum or look.humanoid
        if hum then
            if type(_G.MoonHubRestoreAutoRotate) == "function" then
                pcall(_G.MoonHubRestoreAutoRotate, hum, look.prevAutoRotate)
            elseif look.prevAutoRotate ~= nil then
                hum.AutoRotate = look.prevAutoRotate
            else
                hum.AutoRotate = true
            end
        end
        if clearSaved then
            look.humanoid = nil
            look.prevAutoRotate = nil
        end
    end

    local function nearestEnemyRoot()
        local char = LP.Character
        local myRoot = char and char:FindFirstChild("HumanoidRootPart")
        if not myRoot then return nil end
        local best, bestDist = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP then
                local c = plr.Character
                local r = c and c:FindFirstChild("HumanoidRootPart")
                local h = c and c:FindFirstChildOfClass("Humanoid")
                if r and h and h.Health > 0 then
                    local targetPos = r.Position
                    if type(_G.MoonAntiVoidPosition) == "function" then targetPos = _G.MoonAntiVoidPosition(plr, targetPos) end
                    local d = (targetPos - myRoot.Position).Magnitude
                    if d < bestDist then bestDist, best = d, r end
                end
            end
        end
        return best
    end

    local function lookStop()
        if look.conn then look.conn:Disconnect() look.conn = nil end
        if look.died then look.died:Disconnect() look.died = nil end
        if look.part then look.part:Destroy() look.part = nil end
        if look.align then look.align:Destroy() look.align = nil end
        local char = LP.Character
        local hum = look.humanoid or (char and char:FindFirstChildOfClass("Humanoid"))
        restoreLookAutoRotate(hum, true)
    end

    local function lookStart()
        lookStop()
        local char = LP.Character
        local myRoot = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not myRoot or not hum or hum.Health <= 0 then return end
        look.humanoid = hum
        look.prevAutoRotate = hum.AutoRotate
        look.died = hum.Died:Connect(lookStop)

        local ep = Instance.new("Part")
        ep.Name = "MoonLookAnchor"
        ep.Size = Vector3.new(1, 1, 1)
        ep.Transparency = 1
        ep.CanCollide = false
        ep.Anchored = true
        ep.CFrame = myRoot.CFrame
        ep.Parent = lookParent
        look.part = ep

        local attExt = Instance.new("Attachment", ep)
        local attLocal = myRoot:FindFirstChild("RootAttachment")
        if not attLocal then
            attLocal = Instance.new("Attachment")
            attLocal.Name = "RootAttachment"
            attLocal.Parent = myRoot
        end
        local ao = Instance.new("AlignOrientation")
        ao.Name = "MoonLookOrientation"
        ao.Mode = Enum.OrientationAlignmentMode.TwoAttachment
        ao.Attachment0 = attLocal
        ao.Attachment1 = attExt
        ao.MaxTorque = 999999
        ao.MaxAngularVelocity = 999999
        ao.Responsiveness = 200
        ao.Enabled = false
        ao.Parent = lookParent
        look.align = ao

        look.conn = RunService.Heartbeat:Connect(function()
            local c = LP.Character
            local root = c and c:FindFirstChild("HumanoidRootPart")
            local h = c and c:FindFirstChildOfClass("Humanoid")
            if not root or not h or h.Health <= 0 then lookStop() return end
            local target = nearestEnemyRoot()
            if target and look.part and look.align then
                h.AutoRotate = false
                look.align.Enabled = true
                local targetPos = target.Position
                local targetPlayer = Players:GetPlayerFromCharacter(target.Parent)
                if type(_G.MoonAntiVoidPosition) == "function" then targetPos = _G.MoonAntiVoidPosition(targetPlayer, targetPos) end
                local flat = Vector3.new(targetPos.X, root.Position.Y, targetPos.Z)
                look.part.CFrame = CFrame.lookAt(root.Position, flat)
            else
                restoreLookAutoRotate(h, false)
                if look.align then look.align.Enabled = false end
            end
        end)
    end

    local function findBat()
        local char = LP.Character
        if not char then return nil end
        local bp = LP:FindFirstChildOfClass("Backpack")
        for _, name in ipairs(SLAPS) do
            local t = char:FindFirstChild(name) or (bp and bp:FindFirstChild(name))
            if t then return t end
        end
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
        end
        if bp then
            for _, ch in ipairs(bp:GetChildren()) do
                if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
            end
        end
        return nil
    end

    local function swingBat(bat, char)
        local hum = char:FindFirstChildOfClass("Humanoid")
        if bat.Parent ~= char then
            if hum then pcall(function() hum:EquipTool(bat) end) end
            task.wait(0.05)
        end
        local remote = bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
        if remote and remote:IsA("RemoteEvent") then
            pcall(function() remote:FireServer() end)
            task.wait(0.15)
            pcall(function() remote:FireServer() end)
        else
            pcall(function() bat:Activate() end)
            task.wait(0.15)
            pcall(function() bat:Activate() end)
        end
    end

    -- ragdoll check used by the bat counter (FallingDown is ignored on purpose)
    -- (same definition TP Ragdoll uses to detect a bat hit: Physics / Ragdoll state only)
    local function isRagdolled(hum)
        local st = hum:GetState()
        return st == Enum.HumanoidStateType.Physics
            or st == Enum.HumanoidStateType.Ragdoll
    end

    -- Connected once at load, BEFORE Anti Ragdoll V1 (Heartbeat) is ever started, so each frame
    -- the counter reads the humanoid state first and Anti Ragdoll clears it afterwards
    -- (Anti Ragdoll V2 runs on RenderStepped, i.e. before the physics/replicated state arrives).
    -- Rising-edge memory so we only counter on a NEW bat ragdoll hit
    local wasRagdolled = false
    local stateConn = nil
    local charHookConn = nil

    -- Shared: always reply with BAT only (never medusa tool)
    local function fireBatCounterReply(reason)
        -- Anti Bat OFF first, synchronously, before the reply starts
        if type(_G.RivalAntiBatPanicOff) == "function" then pcall(_G.RivalAntiBatPanicOff, "bat-counter-reply") end
        if not batCounterEnabled or not runtimeEnabled or debounce then return end
        if _G._AmbitiousInstantResetBusy then return end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return end
        debounce = true
        if _G.AmbitiousAntiDieArmNow then pcall(_G.AmbitiousAntiDieArmNow) end
        -- face the nearest enemy THIS instant (the smooth look-at below only keeps it locked)
        pcall(function()
            local root = char:FindFirstChild("HumanoidRootPart")
            local tr = nearestEnemyRoot()
            if root and tr then
                root.CFrame = CFrame.lookAt(root.Position, Vector3.new(tr.Position.X, root.Position.Y, tr.Position.Z))
            end
        end)
        task.spawn(function()
            lookStart()
            local bat = findBat()
            if bat then
                task.spawn(function() swingBat(bat, char) end)
            end
            task.wait(0.7)
            lookStop()
            task.wait(0.5)
            debounce = false
        end)
    end
    _G.__MoonHubFireBatCounterReply = fireBatCounterReply

    local function getMode()
        local mode = tonumber(_G.batCounterMode) or tonumber(batCounterMode) or 3
        if mode < 1 or mode > 3 then mode = 3 end
        return mode
    end

    -- Bat-hit detection copied from TP Ragdoll: ragdoll edge that is NOT a Medusa hit
    -- and NOT "nearest enemy already down".
    local function isMedusaHitNow()
        if type(_G._AmbitiousIsMedusaHit) == "function" then
            local ok, r = pcall(_G._AmbitiousIsMedusaHit)
            if ok and r == true then return true end
        end
        -- instant check (no waiting): Medusa freezes parts of your character (anchored + invisible)
        local char = LP.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Anchored and part.Transparency == 1 then
                    return true
                end
            end
        end
        return false
    end

    local function isEnemyAlreadyDown()
        if not BAT_SKIP_IF_ENEMY_DOWN then return false end
        if type(_G.AmbitiousIsNearestEnemyRagdolled) == "function" then
            local ok, r = pcall(_G.AmbitiousIsNearestEnemyRagdolled)
            return ok and r == true
        end
        return false
    end

    local function tryBatHitReply()
        -- A bat ragdoll edge: Anti Bat must already be OFF before any decision below
        if type(_G.RivalAntiBatPanicOff) == "function" then pcall(_G.RivalAntiBatPanicOff, "bat-hit") end
        local mode = getMode()
        if mode == 2 then return end            -- mode 2: Medusa only, bat is ignored
        if mode == 3 then                       -- mode 3: bat or Medusa, reply instantly
            fireBatCounterReply("bat")
            return
        end
        -- mode 1: BAT only (never Medusa) - decided instantly, no delay
        if isMedusaHitNow() then return end
        if isEnemyAlreadyDown() then return end
        fireBatCounterReply("bat")
    end

    local function tryMedusaReply()
        local mode = getMode()
        if mode == 1 then return end -- mode 1 never reacts to medusa
        local stamp = tonumber(_G._AmbitiousMedusaHitTime) or 0
        if stamp == 0 or stamp == medusaHandledStamp then return end
        if (tick() - stamp) > 1.5 then return end
        medusaHandledStamp = stamp
        fireBatCounterReply("medusa")
    end

    local function onBatCounterHeartbeat()
        if not batCounterEnabled or not runtimeEnabled then
            wasRagdolled = false
            return
        end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then
            wasRagdolled = false
            return
        end
        if hum.Health <= 0 or _G._AmbitiousInstantResetBusy then
            wasRagdolled = false
            return
        end

        local rag = isRagdolled(hum)
        local justGotBatHit = rag and not wasRagdolled
        wasRagdolled = rag

        if justGotBatHit then
            tryBatHitReply()
        end
        -- medusa path also polled here (modes 2/3)
        tryMedusaReply()
    end

    -- StateChanged: catches bat ragdoll even if Anti Ragdoll clears it before next Heartbeat
    local function hookBatCounterState(hum)
        if stateConn then pcall(function() stateConn:Disconnect() end); stateConn = nil end
        if not hum then return end
        stateConn = hum.StateChanged:Connect(function(_, newSt)
            if not batCounterEnabled or not runtimeEnabled then return end
            if newSt == Enum.HumanoidStateType.Physics
                or newSt == Enum.HumanoidStateType.Ragdoll then
                if not wasRagdolled then
                    wasRagdolled = true
                    tryBatHitReply()
                end
            elseif newSt ~= Enum.HumanoidStateType.Physics
                and newSt ~= Enum.HumanoidStateType.Ragdoll then
                -- only clear if not PlatformStand still
                local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
                if h and not isRagdolled(h) then
                    wasRagdolled = false
                end
            end
        end)
    end

    -- Connect before optional Anti Ragdoll Heartbeat handlers, as in the source.
    if _G.__RivalHubBatCounterV1Conn then
        pcall(function() _G.__RivalHubBatCounterV1Conn:Disconnect() end)
    end
    _G.__RivalHubBatCounterV1Conn = RunService.Heartbeat:Connect(onBatCounterHeartbeat)
    Conns.batCounter = _G.__RivalHubBatCounterV1Conn

    if LP.Character then
        hookBatCounterState(LP.Character:FindFirstChildOfClass("Humanoid"))
    end
    if charHookConn then pcall(function() charHookConn:Disconnect() end) end
    charHookConn = LP.CharacterAdded:Connect(function(ch)
        wasRagdolled = false
        task.defer(function()
            hookBatCounterState(ch:FindFirstChildOfClass("Humanoid") or ch:WaitForChild("Humanoid", 5))
        end)
    end)

    function startBatCounter()
        runtimeEnabled = true
        wasRagdolled = false
        -- enemy-ragdoll watcher (needed by the bat detection); TP Ragdoll normally starts it
        pcall(function()
            local c = _G.AmbitiousBatCounterWatchConns
            if type(_G.AmbitiousStartBatCounterWatcher) == "function" and (type(c) ~= "table" or next(c) == nil) then
                _G.AmbitiousStartBatCounterWatcher()
            end
        end)
        if not _G.__RivalHubBatCounterV1Conn then
            _G.__RivalHubBatCounterV1Conn = RunService.Heartbeat:Connect(onBatCounterHeartbeat)
        end
        Conns.batCounter = _G.__RivalHubBatCounterV1Conn
        local ch = LP.Character
        if ch then hookBatCounterState(ch:FindFirstChildOfClass("Humanoid")) end
    end

    -- Source stop behavior: clear debounce and release the aim; listener remains idle.
    function stopBatCounter()
        runtimeEnabled = false
        debounce = false
        wasRagdolled = false
        pcall(lookStop)
    end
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
    -- Anti Bat OFF first, synchronously, before the counter does anything
    if type(_G.RivalAntiBatPanicOff) == "function" then pcall(_G.RivalAntiBatPanicOff, "medusa-counter") end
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
        if part.Anchored and part.Transparency == 1 then
            -- Medusa hit: Anti Bat dies this very instant, whatever the listener order
            if type(_G.RivalAntiBatPanicOff) == "function" then pcall(_G.RivalAntiBatPanicOff, "medusa-anchor") end
        end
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
            if mobSetDropBR then mobSetDropBR(false) end
            return
        end
        r.Velocity = _V3new(r.Velocity.X, DROP_ASCEND_SPEED, r.Velocity.Z)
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
    local env = (getgenv and getgenv()) or _G
    local setter = rawget(env, "setfflag") or rawget(_G, "set_fflag")
    local getter = rawget(env, "getfflag") or rawget(_G, "get_fflag")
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
            while #pending > 0 and shouldContinue() do
                local deadline = os.clock() + 0.0008
                local n = 0
                while #pending > 0 and n < 40 and os.clock() < deadline do
                    local obj = table.remove(pending)
                    pcall(apply, obj)
                    local ok, children = pcall(function() return obj:GetChildren() end)
                    if ok then for _, c in ipairs(children) do table.insert(pending, c) end end
                    n = n + 1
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

SKY_PRESETS_LIST = {"Off","Night","Aurora","Sunset","Galaxy","Cyber","Sakura","Pink Night","Blood Moon","Emerald Dawn","Volcanic","Arctic","Midnight Ocean","Vaporwave","Toxic","Solar Eclipse","Hellscape","Heaven","Storm","Sunrise","Deep Space","Lavender Dream","Inferno","Mint Sky"}

SKY_PRESETS = {
    ["Off"]={kind="off"},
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
    -- save removed
end

-- Split Aimbot: the "Aimbot Bypass" mobile button + its key row exist only while the feature is ON
_G.MoonAimbotSplit = true          -- VEXA: Split ON so BAT BYPASS floating button is visible
_G.MoonAimbotFixed = false          -- Fixed Aimbot: OFF by default
_G.MoonAimbotFixedMode = "normal"   -- "normal" | "bypass"
function _G.MoonRefreshAimbotBypassUI()
    local on = true -- VEXA: always show BAT BYPASS floating button
    _G.MoonAimbotSplit = true
    local panel = MobilePanel or _G.RivalHubMobilePanel
    if panel then
        local b = panel:FindFirstChild("AimbotBypass")
        if b then
            local list = _G.RivalHubMobileHideList
            local listOn = not (type(list) == "table" and list.AimbotBypass == false)
            b:SetAttribute("RivalForceHidden", false)
            b.Visible = listOn and (hideButtonsEnabled ~= true)
            b.Active = true
        end
    end
    local row = _G.MoonAimbotBypassKeyRow
    if row and row.Parent then row.Visible = true end
end

function applyHideButtons(state)
    hideButtonsEnabled = state == true
    _G.RivalHubHideMobileButtons = hideButtonsEnabled
    local list = _G.RivalHubMobileHideList
    if type(list) ~= "table" then list = {} end
    local panel = MobilePanel or _G.RivalHubMobilePanel
    if panel then
        -- Moon-style: scan descendants so nested buttons also hide/show
        for _, child in ipairs(panel:GetDescendants()) do
            if child:IsA("TextButton") or child:IsA("ImageButton") then
                local key = child.Name
                local listOn = true
                if list[key] == false then listOn = false end
                -- Master ON = hide all; Master OFF = show only buttons still ON in list
                if hideButtonsEnabled then
                    child.Visible = false
                else
                    child.Visible = listOn
                end
            end
        end
        -- also direct children (some builds parent buttons directly)
        for _, child in ipairs(panel:GetChildren()) do
            if child:IsA("TextButton") or child:IsA("ImageButton") then
                local key = child.Name
                local listOn = true
                if list[key] == false then listOn = false end
                if hideButtonsEnabled then
                    child.Visible = false
                else
                    child.Visible = listOn
                end
            end
        end
    end
    if type(_G.MoonRefreshAimbotBypassUI) == "function" then pcall(_G.MoonRefreshAimbotBypassUI) end
end

function toggleHideButtons(on)
    applyHideButtons(on)
    if setHideButtonsVisual then setHideButtonsVisual(on) end
    -- save removed
end

function resetMobileButtonPositions()
    -- First-run mobile buttons: default grid, all visible, hide master OFF
    if not MobilePanel then return end
    local BTN_W, BTN_H = 54, 54
    savedButtonPositions = {}
    for _, child in ipairs(MobilePanel:GetChildren()) do
        if child:IsA("TextButton") then
            local defX, defY = 0, 0
            if type(getDefaultButtonPosition) == "function" then
                defX, defY = getDefaultButtonPosition(child.Name)
            end
            child.Position = UDim2.new(0, defX, 0, defY)
            child.Size = UDim2.new(0, BTN_W, 0, BTN_H)
            child.Visible = (child.Name ~= "AimbotBypass") or (_G.MoonAimbotSplit == true)
            child.Active = true
            savedButtonPositions[child.Name] = { X = defX, Y = defY }
            -- paint inactive (first-run look)
            if type(paintFloatingBtn) == "function" then
                pcall(paintFloatingBtn, child, false)
            end
        end
    end
    floatingButtonScale = 1
    if type(applyFloatingButtonScale) == "function" then
        pcall(applyFloatingButtonScale)
    end
    -- every hide-list item ON + master OFF (all buttons shown)
    _G.RivalHubMobileHideList = {
        DropBR = true, AutoLeft = true, Aimbot = true, AutoRight = true,
        TpDown = true, Carry = true, Lagger1 = true, Lagger2 = true,
        InstantReset = true, AimbotBypass = true,
    }
    hideButtonsEnabled = false
    applyHideButtons(false)
    if setHideButtonsVisual then pcall(setHideButtonsVisual, false) end
    -- refresh hide-list option switches in Settings UI if present
    pcall(function()
        local guiRoot = main or gui
        if not guiRoot then return end
        local holder = guiRoot:FindFirstChild("Hide Mobile Buttons Options", true)
        if not holder then return end
        for _, r in ipairs(holder:GetChildren()) do
            if r:IsA("Frame") and r.Name:match("^HideOpt_") then
                local track = r:FindFirstChild("Track")
                local knob = track and track:FindFirstChild("Knob")
                if track and knob then
                    track.BackgroundColor3 = Color3.fromRGB(80, 150, 255)
                    knob.Position = UDim2.new(1, -18, 0.5, -8)
                end
            end
        end
    end)
end
_G.RivalHubResetMobileButtons = resetMobileButtonPositions

if _G.MoonHubRainbowConn then pcall(function() _G.MoonHubRainbowConn:Disconnect() end) end
_G.MoonHubRainbowConn = nil

--=========================================================
--  paintFloatingBtn  (OFF = clean logo, ON = solid blue)
--=========================================================
function paintFloatingBtn(btnFrame, active)
    if not btnFrame then return end
    active = active == true
    local label  = btnFrame:FindFirstChild("TextLabel")
    local stroke = btnFrame:FindFirstChildOfClass("UIStroke")
    local img = btnFrame:FindFirstChild("ButtonImage")
    local bg = btnFrame:FindFirstChild("BtnGrad")
    if bg then bg.Enabled = false end
    for _, name in ipairs({"RainbowFill"}) do
        local g = btnFrame:FindFirstChild(name)
        if g then pcall(function() g:Destroy() end) end
    end
    if stroke then
        local g = stroke:FindFirstChild("RainbowStroke")
        if g then pcall(function() g:Destroy() end) end
    end
    if active then
        btnFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        btnFrame.BackgroundTransparency = 0
        if stroke then
            stroke.Color = Color3.fromRGB(0, 0, 0)
            stroke.Transparency = 0
            stroke.Thickness = 1.5
        end
        if img then
            img.Visible = false
            img.ImageTransparency = 1
        end
    else
        btnFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
        btnFrame.BackgroundTransparency = 0.1
        if img then
            img.Visible = false
            img.Image = ""
            img.ImageColor3 = Color3.fromRGB(255, 255, 255)
            img.ImageTransparency = 0.12
        end
    end
    if label then
        if active then
            label.TextColor3 = Color3.fromRGB(20, 20, 20)
            label.TextStrokeTransparency = 1
        else
            label.TextColor3 = Color3.fromRGB(255, 255, 255)
            label.TextStrokeTransparency = 0.45
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        end
    end
    if stroke then
        stroke.Color = active and Color3.fromRGB(90, 190, 255) or Color3.fromRGB(70, 90, 130)
        stroke.Thickness = active and 2 or 1.5
        stroke.Transparency = active and 0 or 0.12
    end
end


function applyFloatingButtonScale()
    for _, uiScale in ipairs(_floatingUIScales) do
        if uiScale and uiScale.Parent then
            uiScale.Scale = floatingButtonScale
        end
    end
end

function applyMobileButtonShape()
    local style = "Square"
    local radius = style == "_hidden_Circle" and UDim.new(1, 0)
        or (style == "Rounded" and UDim.new(0, 18) or UDim.new(0, 0))
    local function applyTo(btn)
        if not btn then return end
        local corner = btn:FindFirstChildOfClass("UICorner")
        if corner then corner.CornerRadius = radius end
        local image = btn:FindFirstChild("ButtonImage")
        if image then
            local ic = image:FindFirstChildOfClass("UICorner")
            if ic then ic.CornerRadius = radius end
        end
    end
    if MobilePanel then
        for _, child in ipairs(MobilePanel:GetChildren()) do
            if child:IsA("TextButton") then applyTo(child) end
        end
    end
    for _, uiScale in ipairs(_floatingUIScales or {}) do
        if uiScale and uiScale.Parent and uiScale.Parent:IsA("GuiButton") then
            applyTo(uiScale.Parent)
        end
    end
end


local function drag(f, dragZoneHeight)
    -- Reference drag method: record the initial pointer and frame position,
    -- then apply the pointer delta. Lock always cancels an active drag.
    local dragging, dragStart, startPos, moved = false, nil, nil, false
    local zone = dragZoneHeight or math.huge

    f.Active = true
    f.InputBegan:Connect(function(input)
        if uiLocked or _isDraggingButton then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then return end

        local absPos = f.AbsolutePosition
        if input.Position.Y > absPos.Y + zone then return end

        dragging = true
        dragStart = input.Position
        startPos = f.Position
        moved = false
    end)

    UIS.InputChanged:Connect(function(input)
        if not dragging then return end
        if uiLocked then
            dragging = false
            return
        end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement
            and input.UserInputType ~= Enum.UserInputType.Touch then return end

        local delta = input.Position - dragStart
        if delta.Magnitude > 5 then moved = true end
        if moved then
            f.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        local isRelease = input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
        if dragging and isRelease then
            dragging = false
            if moved then
                -- Persist Auto Steal bar / any dragged frame position immediately
                if f == pbFrame or (type(f.Name) == "string" and f.Name == "RivalHubAutoStealHud") then
                    savedProgressBarPos = f.Position
                end
                if _G.MoonSave and _G.MoonSave.markDirty then
                    pcall(_G.MoonSave.markDirty)
                end
            end
        end
    end)
end

_G.__RivalHubSpeedEngine = _G.__RivalHubSpeedEngine or { started = false, conn = nil }
_G.__RivalHubSpeedEngine.signal = nil
do
    _G.__RivalHubSpeedEngine.signal = RunService.RenderStepped
end

local function _spd_isRagdollState(hum)
    if not hum then return true end
    local st = hum:GetState()
    return hum.PlatformStand or st == Enum.HumanoidStateType.Physics
        or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown
end

local function _spd_shouldUseStealSpeed(_isStealing)
    return speedMode == true
end

local function _spd_getSelectedBoostSpeed()
    if laggerToggled or laggerCarryToggled then return LAGGER_SPEED end
    return NS
end

local function _spd_getSelectedStealSpeed()
    if laggerCarryToggled then return LAGGER_CARRY_SPEED end
    if laggerToggled then return LAGGER_SPEED end
    return CS
end

local function _spd_getTargetSpeed(isStealing)
    if laggerCarryToggled then return LAGGER_CARRY_SPEED end
    if laggerToggled then return LAGGER_SPEED end
    if speedMode then return CS end
    return NS
end

local function _spd_resetMovement()
    lastMoveDir = _V3zero
    _s2VelState.v = _V3new(0, _s2VelState.v.Y or 0, 0)
end

local function _spd_stop()
    if _G.__RivalHubSpeedEngine.conn then
        _G.__RivalHubSpeedEngine.conn:Disconnect()
        _G.__RivalHubSpeedEngine.conn = nil
    end
    _spd_resetMovement()
end

local function _spd_start()
    _spd_stop()
    _G.__RivalHubSpeedEngine.started = true
    _G.__RivalHubSpeedEngine.acc = 0

    _G.__RivalHubSpeedEngine.conn = _G.__RivalHubSpeedEngine.signal:Connect(function(dt)
        _G.__RivalHubSpeedEngine.acc = (_G.__RivalHubSpeedEngine.acc or 0) + (dt or 0)
        if _G.__RivalHubSpeedEngine.acc < 0.016 then return end
        _G.__RivalHubSpeedEngine.acc = 0

        local character = LP.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not humanoid or not root or humanoid.Health <= 0 then return end
        if autoBatEnabled
           or autoLeftEnabled or autoRightEnabled
           or dropActive or _G.IsDropping
           or (_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2()) then
            _G._AmbitiousAntiBatDesiredXZ = nil
            _G.MoonHubSpeedIntended = nil
            _spd_resetMovement()
            return
        end
        if _spd_isRagdollState(humanoid) then
            _G._AmbitiousAntiBatDesiredXZ = nil
            _G.MoonHubSpeedIntended = nil
            lastMoveDir = _V3zero
            return
        end
        if _s2VelState.root ~= root or not _velChecked[root] then
            lastMoveDir = _V3zero
            _setupVelChecked(character)
            _hookVelHRP(root)
        end
        local direction
        if humanoid.MoveDirection.Magnitude > 0 then
            lastMoveDir = humanoid.MoveDirection
            direction = humanoid.MoveDirection
        elseif lastMoveDir.Magnitude > 0 then
            for key in pairs(MOVE_KEYS) do
                if UIS:IsKeyDown(key) then
                    direction = lastMoveDir
                    break
                end
            end
        end
        local selectedSpeed = _spd_getTargetSpeed(LP:GetAttribute("Stealing") == true)
        _applyVelocitySpeed(direction, tonumber(selectedSpeed) or 16, root)
    end)
end

local function _spd_applyNow()
    local character = LP.Character
    local hum = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 or _spd_isRagdollState(hum) then return end
    local direction = hum.MoveDirection.Magnitude > 0.05 and hum.MoveDirection or nil
    _applyVelocitySpeed(direction, _spd_getTargetSpeed(LP:GetAttribute("Stealing") == true), root)
end

local function _spd_refresh()
    _spd_start()
end

_G.__RivalHubRefreshSpeedEngine = _spd_refresh
_G.__RivalHubStopSpeedEngine = _spd_stop
_G.__RivalHubApplySpeedNow = _spd_applyNow

pcall(_spd_start)

LP.CharacterAdded:Connect(function(character)
    task.wait(0.5)
    _spd_resetMovement()
    local root = character:WaitForChild("HumanoidRootPart", 5)
    if root then _setupVelChecked(character); _hookVelHRP(root) end
    _spd_start()
end)
LP.CharacterRemoving:Connect(function()
    _spd_stop()
    _s2VelState.root = nil
end)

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

    local _mvUiAcc, _mvLastTxt, _mvLastCol = 0, nil, nil
    movementLoop = RunService.RenderStepped:Connect(function(_mvDt)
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
        _mvUiAcc = _mvUiAcc + (_mvDt or 0)
        if _mvUiAcc >= 0.1 and speedLabel and speedLabel.Parent then
            _mvUiAcc = 0
            local displaySpeed = getActiveMoveSpeed and getActiveMoveSpeed() or 0
            local theme = (getThemeColor and getThemeColor()) or Color3.fromRGB(160, 140, 255)
            local txt = "Speed: " .. string.format("%.1f", tonumber(displaySpeed) or 0)
            if txt ~= _mvLastTxt then
                _mvLastTxt = txt
                speedLabel.Text = txt
            end
            if theme ~= _mvLastCol then
                _mvLastCol = theme
                speedLabel.TextColor3 = theme
                local title = speedLabel.Parent and speedLabel.Parent:FindFirstChild("RaptureLinkLabel")
                if title then title.TextColor3 = theme end
            end
        end
    end)
    setupSpeedIndicator(char)
    startEnemySpeed()
end

function toggleLockUI(state)
    -- Lock ON  => nothing can be dragged
    -- Lock OFF => main + mobile buttons + progress bar move normally
    if state == nil then
        uiLocked = not uiLocked
    else
        uiLocked = state == true
    end
    mobileButtonsLocked = uiLocked
    if uiLocked then
        _isDraggingButton = false
    end
    if setLockUIVisual then
        pcall(setLockUIVisual, uiLocked)
    end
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
    antiVoidEnabled = false
    if _G.AmbitiousAntiVoid then pcall(_G.AmbitiousAntiVoid.setEnabled, false) end
    stopBatCounter()
    stopMedusaCounter()
    stopAutoSteal()
    disableAutoBat()
    stopAutoLeft()
    stopAutoRight()
    if _G.__RivalHubStopBatV2 then pcall(_G.__RivalHubStopBatV2) end
    if TPBatState and TPBatState.enabled and tpBatSetEnabled then pcall(tpBatSetEnabled, false) end
    if antiLagEnabled then disableAntiLag() end
    pcall(function() if _G.MoonHubAntiLag1 then _G.MoonHubAntiLag1.disable() end end)
    pcall(function() if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.disable() end end)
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

function forceResetUI()
    if normalBox then normalBox.Text = tostring(NS) end
    if carryBox then carryBox.Text = tostring(CS) end
    if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
    if laggerBox then laggerBox.Text = tostring(LAGGER_SPEED) end
    if lagger2Box then lagger2Box.Text = tostring(LAGGER_CARRY_SPEED) end
    if batSpeedBox then batSpeedBox.Text = tostring(BYPASS_AIMBOT_SPEED) end
    if uiScaleBox then uiScaleBox.Text = tostring(uiScaleValue) end
    if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
    local function safeSet(fn, val) if fn then fn(val) end end
    safeSet(autoBatSetVisual, false)
    safeSet(autoLeftSetVisual, false)
    safeSet(autoRightSetVisual, false)
    safeSet(setBatCounterVisual, false)
    safeSet(setMedusaVisual, false)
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
    safeSet(setAntiVoidVisual, false)
    safeSet(setAntiRagVisual, false)
    safeSet(infJumpSetVisual, false)
    safeSet(mobSetBatV2, false)
    safeSet(mobSetAimbot, false)
    safeSet(mobSetAimbotBypass, false)
    if _G.RivalSmartAimbot then pcall(_G.RivalSmartAimbot.stop) end
    _G.MoonAimbotSplit = false
    if _G.RivalSmartAimbot and _G.RivalSmartAimbot.setSplit then pcall(_G.RivalSmartAimbot.setSplit, false) end
    safeSet(_G.MoonAimbotSplitSetVisual, false)
    _G.MoonAimbotFixed = false
    _G.MoonAimbotFixedMode = "normal"
    if _G.RivalSmartAimbot and _G.RivalSmartAimbot.setFixed then pcall(_G.RivalSmartAimbot.setFixed, false) end
    safeSet(_G.MoonAimbotFixedSetVisual, false)
    if _G.MoonSaveRefs and _G.MoonSaveRefs.fixedModePaint then pcall(_G.MoonSaveRefs.fixedModePaint) end
    if type(_G.MoonRefreshAimbotBypassUI) == "function" then pcall(_G.MoonRefreshAimbotBypassUI) end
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
    antiVoidEnabled = false
    if _G.AmbitiousAntiVoid then pcall(_G.AmbitiousAntiVoid.setEnabled, false) end
    if stopESPLine then stopESPLine() end
    pcall(function()
        if _G.MoonHubAntiLagVisual then _G.MoonHubAntiLagVisual(false) end
        if _G.MoonHubAntiLag and _G.MoonHubAntiLag.undo then _G.MoonHubAntiLag.undo() end
        if _G.MoonHubPotatoGraphicsVisual then _G.MoonHubPotatoGraphicsVisual(false) end
        if _G.MoonHubPlayerAnimVisual then _G.MoonHubPlayerAnimVisual(false) end
        if _G.MoonHubResetPlayerAnim then _G.MoonHubResetPlayerAnim() end
        if _G.MoonHubSetVX7Sky then _G.MoonHubSetVX7Sky(false) end
        if _G.MoonHubSetVX7Fov then _G.MoonHubSetVX7Fov(false) end
        if _G.MoonHubSetVX7Stretch then _G.MoonHubSetVX7Stretch(false) end
        if _G.MoonHubSetVX7PlayerESP then _G.MoonHubSetVX7PlayerESP(false) end
        if _G.MoonHubVX7VisualCleanup then _G.MoonHubVX7VisualCleanup() end
    end)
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
    currentColorTheme = "Gray"
    selectedColor = Color3.fromRGB(255, 255, 255)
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
    -- save removed
end

function resetFloatingPositions()
    savedButtonPositions = {}
    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") and btn.Name then
                local defX, defY = getDefaultButtonPosition(btn.Name)
                btn.Position = UDim2.new(0, defX, 0, defY)
                -- open / default look
                if type(paintFloatingBtn) == "function" then
                    pcall(paintFloatingBtn, btn, btn:GetAttribute("MobActive") == true)
                end
            end
        end
    end
    if type(applyFloatingButtonScale) == "function" then pcall(applyFloatingButtonScale) end
    if type(applyMobileButtonShape) == "function" then pcall(applyMobileButtonShape) end
    if pbFrame then
        -- Vexa Duels exact default Auto Steal bar position
        pbFrame.AnchorPoint = Vector2.new(0.5, 1)
        pbFrame.Position = UDim2.new(0.5, 0, 1, -32)
        pbFrame.Size = UDim2.new(0, 560, 0, 86)
        if not pbScale then
            pbScale = Instance.new("UIScale", pbFrame)
        end
        pbScale.Scale = (tonumber(stealBarScaleValue) or 81) / 100
        savedProgressBarPos = nil
    end
    savedMobilePanelPos = nil
end

function resetToFactoryDefaults()
    _isResetting = true
    local ok, err = pcall(function()
        stopAutoSteal()
        stopBatCounter()
        stopMedusaCounter()
        if AntiRagdollV2.Enabled then stopAntiRagdollV2() end
        if antiDieEnabled then AntiDieModule.stop() end
        if antiBatEnabled and stopAntiBat then stopAntiBat() end
        if antiFlingEnabled and stopAntiFling then stopAntiFling() end
        antiVoidEnabled = false
        if _G.AmbitiousAntiVoid then pcall(_G.AmbitiousAntiVoid.setEnabled, false) end
        if _G.__RivalHubStopBatV2 then pcall(_G.__RivalHubStopBatV2) end
        InfiniteJump.stop()
        InfiniteJump.setMode("hold")
        disableAutoBat()
        stopBodyLock()
        if espEnabled then toggleESP(false) end
        if espLineEnabled and stopESPLine then stopESPLine() end
        if stretchEnabled then disableStretch() end
        if antiLagEnabled then disableAntiLag() end
    pcall(function() if _G.MoonHubAntiLag1 then _G.MoonHubAntiLag1.disable() end end)
    pcall(function() if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.disable() end end)
        if vividGraphicsEnabled then disableVividGraphics() end
        if hideButtonsEnabled then applyHideButtons(false) end
        if dropActive then stopDropBrainrot() end
        skyTheme = "Off"
        pcall(applyCustomSky, "Off")
        if skySelectorLabel then skySelectorLabel.Text = "Off" end
        if antiDieEnabled then AntiDieModule.stop(); antiDieEnabled = false end
        NS = 60; CS = 29; LAGGER_SPEED = 45; LAGGER_CARRY_SPEED = 15
        CONFIG.STEAL_RANGE = 65
        CONFIG.HOLD_MIN = 0.05
        CONFIG.HOLD_MAX = 0.15
        CONFIG.ENTRY_DELAY = 0.1
        CONFIG.COOLDOWN = 0.2
        CONFIG.PRIME_RANGE = 60
        if setAutoCarry then pcall(setAutoCarry, false) end
        autoCarryMode = "NORMAL"
        speedMode = false; laggerToggled = false; laggerCarryToggled = false
        antiRagdollMode = "off"; antiDieEnabled = false
        if _G.updateAntiRagdollUI then pcall(_G.updateAntiRagdollUI, "off") end
        antiBatEnabled = false
        antiFlingEnabled = false
        antiVoidEnabled = false
        medusaCounterEnabled = false; batCounterEnabled = false; batCounterMode = 3
        autoBatEnabled = false; autoLeftEnabled = false; autoRightEnabled = false
        antiLagEnabled = false
        pcall(function()
            if _G.MoonHubAntiLag1 then _G.MoonHubAntiLag1.disable() end
            if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.disable() end
            if _G.MoonHubAntiLag and _G.MoonHubAntiLag.undo then _G.MoonHubAntiLag.undo() end
            if _G.MoonHubAntiLagVisual then _G.MoonHubAntiLagVisual(false) end
            if _G.MoonHubAntiLag1Visual then _G.MoonHubAntiLag1Visual(false) end
            if _G.MoonHubAntiLag2Visual then _G.MoonHubAntiLag2Visual(false) end
        end)
        _G.MoonHubAntiLagMode = "Default"
        pcall(function()
            if _G.AmbitiousTPRagdoll and _G.AmbitiousTPRagdoll.set then
                _G.AmbitiousTPRagdoll.set(false)
            end
            _G.AmbitiousTPRagdollEnabled = false
            _G.AmbitiousTPRagdollBusy = false
            _G.AmbitiousTPRagdollMode = 1
            if _G._RivalSetTPRagdollModeVisual then pcall(_G._RivalSetTPRagdollModeVisual, 1) end
            if _G._RivalSetTPRagdollVisual then _G._RivalSetTPRagdollVisual(false) end
        end)
        pcall(function()
            if _G.RivalSmartAimbot and _G.RivalSmartAimbot.enabled and _G.RivalSmartAimbot.stop then
                _G.RivalSmartAimbot.stop()
            end
        end)
        _G.RivalAimbotBypassVersion = 1
        _G.RivalAimbotNormalVersion = 1
        _G.AmbitiousInstantResetVersion = 1
        pcall(function()
            _G.AmbitiousInstantResetVersion = 1
            if _G.MoonSaveRefs and _G.MoonSaveRefs.bypassLbl then
                _G.MoonSaveRefs.bypassLbl.Text = "v1"
            end
            if _G.MoonSaveRefs and _G.MoonSaveRefs.normalAimLbl then
                _G.MoonSaveRefs.normalAimLbl.Text = "v1"
            end
        end)
        uiLocked = false; mobileButtonsLocked = false
        CONFIG.AUTO_STEAL_ENABLED = false
        autoStealMode = "V2"
        _G.MoonHubAutoStealMode = "V2"
        CONFIG.STEAL_RANGE = 65
        Steal.StealRadius = AUTO_STEAL_V1_RADIUS or 10
        pcall(function()
            if type(stopAutoSteal) == "function" then stopAutoSteal() end
        end)
        pcall(function()
            if _G._rivalHubStealModeSetter then
                _G._rivalHubStealModeSetter("V1")
            end
            if autoStealModeBtn then autoStealModeBtn.Text = "V 2" end
            if type(syncAutoStealRadiusUI) == "function" then syncAutoStealRadiusUI() end
            if radInput then radInput.Text = tostring(AUTO_STEAL_V1_RADIUS or 10) end
            if type(updateProgressBarVisibility) == "function" then updateProgressBarVisibility() end
            if type(updateStealProgress) == "function" then updateStealProgress(0, "READY") end
        end)
        _G.AmbitiousInstantResetVersion = 1
        BAT_AIMBOT_SPEED = 58
        BYPASS_AIMBOT_SPEED = BAT_AIMBOT_SPEED
        if State then State.bypassBatSpeed = BYPASS_AIMBOT_SPEED end
        _G.MoonAimbotSpeed = BAT_AIMBOT_SPEED
        if _G.MoonSaveRefs and _G.MoonSaveRefs.aimbotSpeedBox then
            pcall(function() _G.MoonSaveRefs.aimbotSpeedBox.Text = tostring(BAT_AIMBOT_SPEED) end)
        end
        stretchEnabled = false; stretchFOV = 120
        uiScaleValue = 91
        -- Keep the live UI scale identical to the factory value that gets saved.
        if mainUIScale then mainUIScale.Scale = uiScaleValue / 100 end
        if pbScale then pbScale.Scale = 1 end
        espEnabled = false; espLineEnabled = false; vividGraphicsEnabled = false; hideButtonsEnabled = false
        bodyLockEnabled = false; bodyLockRange = 20
        floatingButtonScale = 1
        currentAnimPack = "Off"; stopAnimPack()
        currentOutfitIndex = 1
        pcall(VX7A.stop)
        currentColorTheme = "Gray"; selectedColor = Color3.fromRGB(255, 255, 255)
        currentRivalTitleTheme = "Blue"
        applyRivalTitleTheme("Blue")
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
    if ok and _G.MoonSave and type(_G.MoonSave.markDirty) == "function" then
        pcall(_G.MoonSave.markDirty)
        task.defer(function()
            -- resetAll() owns the final save when a full reset is in progress.
            if _G.MoonSave and _G.MoonSave._resettingAll ~= true
                and type(_G.MoonSave.saveNow) == "function" then
                pcall(_G.MoonSave.saveNow, true)
            end
        end)
    end
    return ok
end

function updateProgressBarVisibility()
    if pbFrame then
        pbFrame.Visible = (CONFIG and CONFIG.AUTO_STEAL_ENABLED) == true
    end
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

function getDefaultButtonPosition(btnName)
    -- NXZ-style: 2 columns top-right, 54x54
    -- Instant Reset ALWAYS glued to the right of Lagger Normal (Lagger2)
    local BTN_W, BTN_H = 54, 54
    local GAP, RIGHT_MARGIN, TOP_MARGIN = 8, 12, 12
    local cam = workspace.CurrentCamera
    local vw = (cam and cam.ViewportSize.X) or 1920
    local vh = (cam and cam.ViewportSize.Y) or 1080
    local orderMap = {
        DropBR = 0, AutoLeft = 1,
        Aimbot = 2, AimbotBypass = 3,
        AutoRight = 4, TpDown = 5,
        Carry = 6, Lagger1 = 7,
        Lagger2 = 8, InstantReset = 9,
    }
    -- force InstantReset beside Lagger2 (same row, right column)
    if btnName == "InstantReset" then
        local orderL = 8
        local row = math.floor(orderL / 2)
        local col = 1 -- right of Lagger2
        local groupW = 2 * BTN_W + GAP
        local baseX = math.max(8, math.floor(vw - RIGHT_MARGIN - groupW))
        local baseY = TOP_MARGIN
        return baseX + col * (BTN_W + GAP), baseY + row * (BTN_H + GAP)
    end
    if btnName == "Lagger2" then
        local orderL = 8
        local row = math.floor(orderL / 2)
        local col = 0 -- left of InstantReset
        local groupW = 2 * BTN_W + GAP
        local baseX = math.max(8, math.floor(vw - RIGHT_MARGIN - groupW))
        local baseY = TOP_MARGIN
        return baseX + col * (BTN_W + GAP), baseY + row * (BTN_H + GAP)
    end
    local order = orderMap[btnName] or 0
    local row = math.floor(order / 2)
    local col = order % 2
    local groupW = 2 * BTN_W + GAP
    local baseX = math.max(8, math.floor(vw - RIGHT_MARGIN - groupW))
    local baseY = TOP_MARGIN
    local x = baseX + col * (BTN_W + GAP)
    local y = baseY + row * (BTN_H + GAP)
    return x, y
end

local function clampGuiToScreen(guiObject)
    if not guiObject or not guiObject.Parent then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vw, vh = cam.ViewportSize.X, cam.ViewportSize.Y
    local size = guiObject.AbsoluteSize
    local pos = guiObject.AbsolutePosition
    local x = math.clamp(pos.X, 0, math.max(0, vw - size.X))
    local y = math.clamp(pos.Y, 0, math.max(0, vh - size.Y))
    if guiObject:IsA("GuiObject") then
        local ap = guiObject.AnchorPoint
        -- convert absolute to offset from parent (ScreenGui => absolute)
        guiObject.Position = UDim2.new(0, x + ap.X * size.X, 0, y + ap.Y * size.Y)
    end
end


--=========================================================
--  TP BAT motor (queda inactivo permanentemente)
--=========================================================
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
    table.insert(TPBatState.antiDieConnections,
        humanoid:GetPropertyChangedSignal("Health"):Connect(function()
            if TPBatState.enabled and humanoid.Parent and humanoid.Health <= 0 then
                pcall(function()
                    humanoid.Health = humanoid.MaxHealth
                    humanoid:ChangeState(Enum.HumanoidStateType.Running)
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
        local remote = bat:FindFirstChildWhichIsA("RemoteEvent")
        if remote then remote:FireServer() end
    end)
    task.delay(0.08, function()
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

    local animator = humanoid:FindFirstChildOfClass("Animator")
    if animator then
        pcall(function()
            for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
                track:Stop()
            end
        end)
    end

    local bat = tpBatFindBat()
    if bat and bat.Parent ~= character then
        pcall(function() humanoid:EquipTool(bat) end)
    end

    local closestPlayer, closestDistance = nil, math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character then
            local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
            local targetHumanoid = player.Character:FindFirstChildOfClass("Humanoid")
            if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then
                local targetPos = targetRoot.Position
                if type(_G.MoonAntiVoidPosition) == "function" then targetPos = _G.MoonAntiVoidPosition(player, targetPos) end
                local distance = (root.Position - targetPos).Magnitude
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

    pcall(function()
        if root.SetNetworkOwner then root:SetNetworkOwner(nil) end
    end)
    if not TPBatState.enabled or root.Parent ~= character or not targetRoot.Parent then return end
    local targetPosition, targetIsGhost = targetRoot.Position, false
    if type(_G.MoonAntiVoidPosition) == "function" then targetPosition, targetIsGhost = _G.MoonAntiVoidPosition(closestPlayer, targetPosition) end
    root.CFrame = CFrame.new(targetPosition + Vector3.new(0, 0.9, 0))
    root.AssemblyLinearVelocity = targetIsGhost and Vector3.zero or targetRoot.AssemblyLinearVelocity
    pcall(function()
        if root.SetNetworkOwner then root:SetNetworkOwner(LP) end
    end)

    local cam = workspace.CurrentCamera
    if cam then
        cam.CFrame = CFrame.new(cam.CFrame.Position, targetPosition)
    end

    tpBatSwing()

    pcall(function()
        for _, descendant in ipairs(character:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
            end
        end
    end)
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
--=========================================================
--  FIN TP BAT
--=========================================================

function buildGui()
    local ROW_BG = Color3.fromRGB(10,10,10)
    local ROW_BORDER = Color3.fromRGB(50,50,50)
    local WHITE = Color3.fromRGB(255,255,255)
    local INP = Color3.fromRGB(15,15,15)
    local GUI_W, GUI_H = 330, 450

    local GUI_NAMES = {"RivalHub", "RivalHubMobilePanel", "RivalHubSpeedIndicator", "RivalHubBootErrors"}

    local _okCg, _coreGui = pcall(function() return game:GetService("CoreGui") end)
    local _pgOld = LP:FindFirstChild("PlayerGui")
    for _, n in ipairs(GUI_NAMES) do
        if _okCg and _coreGui then
            local okFind, oldCg = pcall(function() return _coreGui:FindFirstChild(n) end)
            if okFind and oldCg then pcall(function() oldCg:Destroy() end) end
        end
        if _pgOld then
            local okFind2, o = pcall(function() return _pgOld:FindFirstChild(n) end)
            if okFind2 and o then pcall(function() o:Destroy() end) end
        end
    end

    gui = Instance.new("ScreenGui")
    gui.Name = "RivalHub"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 10
    gui.IgnoreGuiInset = true
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    local guiOk = pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not guiOk then gui.Parent = LP:WaitForChild("PlayerGui") end

    main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0, GUI_W, 0, GUI_H)
    main.Position = UDim2.new(0, 20, 0, 2)
    main.BackgroundColor3 = Color3.fromRGB(16,16,20)
    main.BackgroundTransparency = 0
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 18)

    -- Vexa Duels logo background (exact)
local LOGO_B64 = [==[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]==]
local function b64decode(data)
    local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local map = {}
    for i = 1, #chars do map[string.byte(chars, i)] = i - 1 end
    local out, buf, bits = {}, 0, 0
    for i = 1, #data do
        local v = map[string.byte(data, i)]
        if v ~= nil then
            buf = buf * 64 + v
            bits += 6
            if bits >= 8 then
                bits -= 8
                out[#out + 1] = string.char(math.floor(buf / 2 ^ bits) % 256)
                buf = buf % 2 ^ bits
            end
        end
    end
    return table.concat(out)
end

local LOGO_FILE = "MoonHub_logo_v214.jpg"
local function resolveLogo()
    local ok, result = pcall(function()
        if type(getcustomasset) ~= "function" then return nil end
        if not moonLocalFileExists(LOGO_FILE) then
            if type(writefile) ~= "function" then return nil end
            writefile(LOGO_FILE, b64decode(LOGO_B64))
        end
        return getcustomasset(LOGO_FILE)
    end)
    if ok and result then return result end
    return ""
end

-- Use the known fallback immediately. The embedded high-resolution logo is
-- decoded/loaded in the background so its work cannot hold up GUI creation.
local logoAsset = ""
    _G.RivalHubLogoAsset = logoAsset

    local bgImage = Instance.new("ImageLabel", main)
    bgImage.Name = "Background"
    bgImage.Size = UDim2.new(1, 0, 1, 0)
    bgImage.Position = UDim2.new(0, 0, 0, 0)
    bgImage.BackgroundTransparency = 1
    bgImage.Image = "rbxassetid://105126916213037"
    bgImage.ImageTransparency = 0.05
    bgImage.ScaleType = Enum.ScaleType.Crop
    _G._vexaBgImageRef = bgImage
    bgImage.ZIndex = 1
    bgImage.Active = false
    Instance.new("UICorner", bgImage).CornerRadius = UDim.new(0, 18)

    task.spawn(function()
        local resolved = resolveLogo()
        if resolved and bgImage and bgImage.Parent then
            bgImage.Image = "rbxassetid://105126916213037"
            _G.RivalHubLogoAsset = resolved
        end
    end)

    local scriptHeader = Instance.new("Frame", main)
    scriptHeader.Name = "ScriptHeader"
    scriptHeader.Size = UDim2.new(1, -20, 0, 42)
    scriptHeader.Position = UDim2.new(0, 10, 0, 0)
    scriptHeader.BackgroundTransparency = 1
    scriptHeader.BorderSizePixel = 0
    scriptHeader.ZIndex = 8
    Instance.new("UICorner", scriptHeader).CornerRadius = UDim.new(0, 13)

    -- Vexa Duels exact menu title (top-left)
    local titleLabel = Instance.new("TextLabel", main)
    titleLabel.Name = "MoonHubTitle"
    titleLabel.Size = UDim2.new(0, 220, 0, 34)
    titleLabel.Position = UDim2.new(0, 16, 0, 7)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = UIS.TouchEnabled and "" or "VEXA DUELS"
    titleLabel.TextColor3 = Color3.fromRGB(160, 140, 255)
    titleLabel.Font = Enum.Font.GothamBlack
    titleLabel.TextSize = 21
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.TextYAlignment = Enum.TextYAlignment.Center
    titleLabel.ZIndex = 20
    local titleStroke = Instance.new("UIStroke", titleLabel)
    titleStroke.Color = getThemeColor and getThemeColor() or Color3.fromRGB(160, 140, 255)
    titleStroke.Transparency = 0.88
    titleStroke.Thickness = 0.5

    local displayNameLbl = nil
    local usernameLbl = nil
    scriptLogoRef = nil

    mainUIScale = Instance.new("UIScale", main)
    mainUIScale.Scale = (uiScaleValue or 91) / 100

    -- Main window drag (header zone). Respects Lock.
    main.Active = true
    pcall(function()
        drag(main, 48)
    end)

    local closeBtn = Instance.new("TextButton", main)
    closeBtn.Size = UDim2.new(0, 32, 0, 32)
    closeBtn.Position = UDim2.new(1, -42, 0, 8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(30,30,35)
    closeBtn.BackgroundTransparency = 1
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "-"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 30
    closeBtn.AutoButtonColor = false
    closeBtn.ZIndex = 200

    closeBtn.MouseEnter:Connect(function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = getThemeColor()}):Play()
    end)
    closeBtn.MouseLeave:Connect(function()
        TS:Create(closeBtn, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
    end)

    -- Vexa Duels style minimize restore button (text only, no big bar)
    miniBtn = Instance.new("TextButton", gui)
    miniBtn.Name = "MinimizedFrame"
    -- bar/strip shape (not only square) + zoomed logo
    miniBtn.Size = UDim2.new(0, 148, 0, 42)
    miniBtn.Position = UDim2.new(0, 16, 0, 58)
    miniBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    miniBtn.BackgroundTransparency = 0
    miniBtn.BorderSizePixel = 0
    miniBtn.ClipsDescendants = true
    miniBtn.Text = ""
    miniBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    miniBtn.Font = Enum.Font.GothamBlack
    miniBtn.TextSize = 1
    miniBtn.AutoButtonColor = false
    local miniStroke = Instance.new("UIStroke", miniBtn)
    miniStroke.Color = Color3.fromRGB(180, 160, 255)
    miniStroke.Thickness = 1.4
    miniStroke.Transparency = 0.25
    Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 10)
    local miniLogo = Instance.new("ImageLabel", miniBtn)
    miniLogo.Name = "VexaLogo"
    miniLogo.BackgroundTransparency = 1
    -- medium zoom, readable
    miniLogo.Size = UDim2.new(1, -6, 1, -6)
    miniLogo.Position = UDim2.new(0.5, 0, 0.5, 0)
    miniLogo.AnchorPoint = Vector2.new(0.5, 0.5)
    miniLogo.Image = "rbxassetid://131815602543535"
    miniLogo.ScaleType = Enum.ScaleType.Fit
    miniLogo.ImageTransparency = 0
    miniLogo.Visible = true
    miniLogo.ZIndex = (miniBtn.ZIndex or 1) + 2
    _G._vexaMiniLogo = miniLogo
    Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 8)
    Instance.new("UICorner", miniLogo).CornerRadius = UDim.new(0, 8)
    miniBtn.AutoButtonColor = false
    miniBtn.ZIndex = 20
    miniBtn.Active = true
    miniBtn.Visible = false
    Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 12)
    local miniStroke = Instance.new("UIStroke", miniBtn)
    miniStroke.Color = getThemeColor and getThemeColor() or Color3.fromRGB(160, 140, 255)
    miniStroke.Thickness = 1.5
    miniStroke.Transparency = 0.15

    local shownPos = main.Position
    local hiddenPos = UDim2.new(0, -350, 0, 2)
    local slideTween = nil
    local slideToken = 0
    local guiOpen = true
    local TWEEN_TIME = 0.4
    _G.__RivalHubMainOriginalPos = shownPos
    _G.RivalHubGuiOpen = true

    showGui = function()
        -- open in place: exactly where the menu was, no sliding
        if not main then return end
        if guiOpen then return end
        guiOpen = true
        _G.RivalHubGuiOpen = true
        slideToken = slideToken + 1
        if slideTween then pcall(function() slideTween:Cancel() end); slideTween = nil end
        if miniBtn then miniBtn.Visible = false end
        local p = shownPos
        if typeof(_G.__RivalHubMainOriginalPos) == "UDim2" then p = _G.__RivalHubMainOriginalPos end
        shownPos = p
        main.Position = p
        _G.__RivalHubMainOriginalPos = p
        main.Visible = true
    end

    hideGui = function()
        -- close in place: remember the exact position, no sliding
        if not main then return end
        if not guiOpen then return end
        guiOpen = false
        _G.RivalHubGuiOpen = false
        slideToken = slideToken + 1
        if slideTween then pcall(function() slideTween:Cancel() end); slideTween = nil end
        if main.Visible then
            shownPos = main.Position
            _G.__RivalHubMainOriginalPos = shownPos
        end
        main.Visible = false
        if miniBtn then miniBtn.Visible = true end
    end

    closeBtn.MouseButton1Click:Connect(hideGui)
    -- "VEXA DUELS" open button: tap = open menu, drag = move (position auto-saved)
    do
        local mDragging, mInput, mStart, mStartPos, mStartAbs, mMoved = false, nil, nil, nil, nil, false
        local function mIsPress(input)
            return input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch
        end
        miniBtn.InputBegan:Connect(function(input)
            if not mIsPress(input) then return end
            mDragging = true
            mInput = input
            mStart = input.Position
            mStartPos = miniBtn.Position
            mStartAbs = miniBtn.AbsolutePosition
            mMoved = false
        end)
        UIS.InputChanged:Connect(function(input)
            if not mDragging then return end
            local same
            if mInput and mInput.UserInputType == Enum.UserInputType.Touch then
                same = input == mInput
            else
                same = input.UserInputType == Enum.UserInputType.MouseMovement
            end
            if not same then return end
            local delta = input.Position - mStart
            if not mMoved and delta.Magnitude > 8 then mMoved = true end
            if mMoved then
                local cam = workspace.CurrentCamera
                local vp = cam and cam.ViewportSize or Vector2.new(1920, 1080)
                local sz = miniBtn.AbsoluteSize
                local nx = math.clamp(mStartAbs.X + delta.X, -sz.X / 2, vp.X - sz.X / 2)
                local ny = math.clamp(mStartAbs.Y + delta.Y, -sz.Y / 2, vp.Y - sz.Y / 2)
                miniBtn.Position = UDim2.new(
                    mStartPos.X.Scale, mStartPos.X.Offset + (nx - mStartAbs.X),
                    mStartPos.Y.Scale, mStartPos.Y.Offset + (ny - mStartAbs.Y)
                )
            end
        end)
        UIS.InputEnded:Connect(function(input)
            if not mDragging then return end
            local same
            if mInput and mInput.UserInputType == Enum.UserInputType.Touch then
                same = input == mInput
            else
                same = input.UserInputType == Enum.UserInputType.MouseButton1
            end
            if not same then return end
            mDragging = false
            mInput = nil
            if mMoved then
                mMoved = false
                _G.__RivalHubMiniOriginalPos = miniBtn.Position
                -- save the new position immediately
                pcall(function()
                    if _G.MoonSave and _G.MoonSave.markDirty then _G.MoonSave.markDirty() end
                end)
            else
                showGui()
            end
        end)
    end


    local tabBar = Instance.new("Frame", main)
    tabBar.Visible = true
    tabBar.Size = UDim2.new(0, 78, 1, -100)
    tabBar.Position = UDim2.new(0, 8, 0, 48)
    tabBar.BackgroundTransparency = 1
    tabBar.ZIndex = 10

    local tabLayout = Instance.new("UIListLayout", tabBar)
    tabLayout.FillDirection = Enum.FillDirection.Vertical
    tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    tabLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    tabLayout.Padding = UDim.new(0, 4)
    tabLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local tabContent = Instance.new("Frame", main)
    tabContent.Size = UDim2.new(1, -90, 1, -100)
    tabContent.Position = UDim2.new(0, 88, 0, 48)
    tabContent.BackgroundTransparency = 1
    tabContent.ClipsDescendants = true
    tabContent.ZIndex = 5

    local tabs = {"Speed", "Combat", "Visual", "Config", "Keybinds"}
    tabButtons = {}
    local contentPages = {}

    for i, name in ipairs(tabs) do
        -- VEXA tab: exact shape + text size/font
        local btn = Instance.new("TextButton", tabBar)
        btn.Size = UDim2.new(1, 0, 0, 32)
        btn.BackgroundColor3 = Color3.fromRGB(22, 20, 34)
        btn.BackgroundTransparency = 0.35
        btn.BorderSizePixel = 0
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(170, 150, 255)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 12
        btn.AutoButtonColor = false
        btn.ZIndex = 11
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

        local tabStroke = Instance.new("UIStroke", btn)
        tabStroke.Name = "TabStroke"
        tabStroke.Color = Color3.fromRGB(90, 70, 200)
        tabStroke.Thickness = 1
        tabStroke.Transparency = 0.55

        local underline = Instance.new("Frame", btn)
        underline.Name = "Underline"
        underline.Size = UDim2.new(0, 0, 0, 0)
        underline.Visible = false
        underline.ZIndex = 12

        local page = Instance.new("ScrollingFrame", tabContent)
        page.Size = UDim2.new(1, 0, 1, 0)
        page.Position = UDim2.new(0, 0, 0, 0)
        page.BackgroundTransparency = 1
        page.BorderSizePixel = 0
        page.ClipsDescendants = true
        page.ScrollBarThickness = 2
        page.ScrollBarImageColor3 = Color3.fromRGB(30, 30, 35)
        page.ScrollBarImageTransparency = 0.3
        page.CanvasSize = UDim2.new(0, 0, 0, 0)
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.ScrollingDirection = Enum.ScrollingDirection.Y
        page.ZIndex = 6
        page.Visible = (i == 1)

        local layout = Instance.new("UIListLayout", page)
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 6)
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

        local padding = Instance.new("UIPadding", page)
        padding.PaddingLeft = UDim.new(0, 8)
        padding.PaddingRight = UDim.new(0, 8)
        padding.PaddingTop = UDim.new(0, 6)
        padding.PaddingBottom = UDim.new(0, 20)

        contentPages[name] = page

        _G.MoonSaveRefs.tabSelect[i] = function()
            for _, pg2 in pairs(contentPages) do pg2.Visible = false end
            page.Visible = true
            -- Vexa Duels: inactive tabs
            for _, b in ipairs(tabButtons) do
                b:SetAttribute("MoonTabActive", false)
                local bs = b:FindFirstChild("TabStroke")
                TS:Create(b, TweenInfo.new(0.15), {
                    BackgroundTransparency = 0.35,
                    BackgroundColor3 = Color3.fromRGB(22, 20, 34),
                    TextColor3 = Color3.fromRGB(170, 150, 255)
                }):Play()
                if bs then TS:Create(bs, TweenInfo.new(0.15), {Color = Color3.fromRGB(90, 70, 200), Transparency = 0.55}):Play() end
            end
            -- Vexa Duels: active tab
            btn:SetAttribute("MoonTabActive", true)
            local bs = btn:FindFirstChild("TabStroke")
            TS:Create(btn, TweenInfo.new(0.15), {
                BackgroundTransparency = 0,
                BackgroundColor3 = Color3.fromRGB(90, 70, 200),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }):Play()
            if bs then TS:Create(bs, TweenInfo.new(0.15), {Color = Color3.fromRGB(90, 70, 200), Transparency = 0.25}):Play() end
        end
        btn.MouseButton1Click:Connect(_G.MoonSaveRefs.tabSelect[i])

        btn.MouseEnter:Connect(function()
            if btn:GetAttribute("MoonTabActive") == true then return end
            TS:Create(btn, TweenInfo.new(0.12), {
                BackgroundTransparency = 0.2,
                TextColor3 = Color3.fromRGB(120, 190, 255)
            }):Play()
        end)
        btn.MouseLeave:Connect(function()
            if btn:GetAttribute("MoonTabActive") == true then return end
            TS:Create(btn, TweenInfo.new(0.12), {
                BackgroundTransparency = 0.35,
                BackgroundColor3 = Color3.fromRGB(22, 20, 34),
                TextColor3 = Color3.fromRGB(170, 150, 255)
            }):Play()
        end)

        table.insert(tabButtons, btn)
    end

    -- Vexa Duels: first tab selected by default
    if tabButtons[1] then
        tabButtons[1]:SetAttribute("MoonTabActive", true)
        tabButtons[1].BackgroundColor3 = Color3.fromRGB(90, 70, 200)
        tabButtons[1].BackgroundTransparency = 0
        tabButtons[1].TextColor3 = Color3.fromRGB(255, 255, 255)
        local bs = tabButtons[1]:FindFirstChild("TabStroke")
        if bs then bs.Color = Color3.fromRGB(90, 70, 200); bs.Transparency = 0.25 end
    end
    for i = 2, #tabButtons do
        tabButtons[i]:SetAttribute("MoonTabActive", false)
        tabButtons[i].BackgroundColor3 = Color3.fromRGB(22, 20, 34)
        tabButtons[i].BackgroundTransparency = 0.35
        tabButtons[i].TextColor3 = Color3.fromRGB(170, 150, 255)
    end

    local pageCounters = {}

    local function getNextOrder(page)
        if not pageCounters[page] then pageCounters[page] = 0 end
        pageCounters[page] = pageCounters[page] + 1
        return pageCounters[page]
    end

    local function mkSect(page, txt)
        if type(txt) == "string" and string.sub(txt, 1, 8) == "_hidden_" then return end
        local f = Instance.new("Frame", page)
        f.Size = UDim2.new(1, 0, 0, 30)
        f.BackgroundTransparency = 1
        f.BorderSizePixel = 0
        f.LayoutOrder = getNextOrder(page)
        f.ZIndex = 7

        local accent = Instance.new("Frame", f)
        accent.Name = "SectAccent"
        accent.Size = UDim2.new(0, 3, 0, 15)
        accent.Position = UDim2.new(0, 5, 0.5, -7)
        accent.AnchorPoint = Vector2.new(0, 0.5)
        accent.BackgroundColor3 = getThemeColor()
        accent.BorderSizePixel = 0
        accent.ZIndex = 8
        Instance.new("UICorner", accent).CornerRadius = UDim.new(1, 0)
        local accentGrad = Instance.new("UIGradient", accent)
        accentGrad.Color = rivalHubGradient(getThemeColor())
        accentGrad.Rotation = 90

        local l = Instance.new("TextLabel", f)
        l.Size = UDim2.new(0.5, -24, 1, 0)
        l.Position = UDim2.new(0, 14, 0, 0)
        l.BackgroundTransparency = 1
        l.Text = txt:upper()
        l.TextColor3 = Color3.fromRGB(235, 235, 245)
        l.Font = Enum.Font.GothamBlack
        l.TextSize = 11
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextStrokeColor3 = Color3.fromRGB(0,0,0)
        l.TextStrokeTransparency = 0.55
        l.ZIndex = 8

        local line = Instance.new("Frame", f)
        line.Name = "SectLine"
        line.Size = UDim2.new(0, 110, 0, 1)
        line.Position = UDim2.new(1, -6, 0.5, 0)
        line.AnchorPoint = Vector2.new(1, 0.5)
        line.BackgroundColor3 = getThemeColor()
        line.BorderSizePixel = 0
        line.ZIndex = 8
        local lineGrad = Instance.new("UIGradient", line)
        lineGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0.00, 0.45),
            NumberSequenceKeypoint.new(1.00, 1.00),
        })

        return f
    end

    local function mkRow(page, h)
        local f = Instance.new("Frame", page)
        f.Size = UDim2.new(1, -4, 0, h or 42)
        f.BackgroundColor3 = ROW_BG
        f.BackgroundTransparency = 0.7
        f.BorderSizePixel = 0
        f.LayoutOrder = getNextOrder(page)
        f.ZIndex = 7
        Instance.new("UICorner", f).CornerRadius = UDim.new(0, 11)

        local rowGrad = Instance.new("UIGradient", f)
        rowGrad.Name = "RowGrad"
        rowGrad.Rotation = 90
        rowGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0.00, 0.00),
            NumberSequenceKeypoint.new(1.00, 0.30),
        })

        local rowStroke = Instance.new("UIStroke", f)
        rowStroke.Color = ROW_BORDER
        rowStroke.Thickness = 1
        rowStroke.Transparency = 0.55

        f.MouseEnter:Connect(function()
            TS:Create(f, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(22,22,26)}):Play()
            TS:Create(rowStroke, TweenInfo.new(0.15), {Color = getThemeColor(), Transparency = 0.35}):Play()
        end)
        f.MouseLeave:Connect(function()
            TS:Create(f, TweenInfo.new(0.15), {BackgroundColor3 = ROW_BG}):Play()
            TS:Create(rowStroke, TweenInfo.new(0.15), {Color = ROW_BORDER, Transparency = 0.55}):Play()
        end)
        return f
    end

    local function mkLabel(row, txt)
        local l = Instance.new("TextLabel", row)
        l.Size = UDim2.new(0.55, 0, 1, 0)
        l.Position = UDim2.new(0, 12, 0, 0)
        l.BackgroundTransparency = 1
        l.Text = txt
        l.TextColor3 = Color3.fromRGB(240, 240, 250)
        l.Font = Enum.Font.GothamMedium
        l.TextSize = 13
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextTruncate = Enum.TextTruncate.AtEnd
        l.TextStrokeColor3 = Color3.fromRGB(0,0,0)
        l.TextStrokeTransparency = 0.5
        l.ZIndex = 8
        return l
    end

    local function mkPill(row, offset)
        -- Vexa Duels exact switch look
        local pill = Instance.new("Frame", row)
        pill.Name = "Track"
        pill.Size = UDim2.new(0, 34, 0, 18)
        pill.AnchorPoint = Vector2.new(0.5, 0.5)
        pill.Position = UDim2.new(1, -(offset or 48), 0.5, 0)
        pill.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
        pill.BackgroundTransparency = 0.05
        pill.BorderSizePixel = 0
        pill.ZIndex = 8
        Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 9)
        local stroke = Instance.new("UIStroke", pill)
        stroke.Name = "TrackStroke"
        stroke.Color = Color3.fromRGB(150, 30, 30)
        stroke.Thickness = 1
        stroke.Transparency = 0.45
        local dot = Instance.new("Frame", pill)
        dot.Name = "Knob"
        dot.Size = UDim2.new(0, 13, 0, 13)
        dot.Position = UDim2.new(0, 3, 0.5, -6)
        dot.BackgroundColor3 = Color3.fromRGB(22, 20, 34)
        dot.BorderSizePixel = 0
        dot.ZIndex = 9
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
        return pill, dot
    end

    local function animPill(pill, dot, on)
        -- Vexa Duels exact: ON blue / OFF red
        local stroke = pill:FindFirstChildOfClass("UIStroke")
        local onColor = Color3.fromRGB(40, 200, 90)
        local offColor = Color3.fromRGB(245, 245, 245)
        local info = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        TS:Create(dot, info, {
            Position = on and UDim2.new(1, -16, 0.5, -6) or UDim2.new(0, 3, 0.5, -6),
            BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(40, 40, 45),
        }):Play()
        TS:Create(pill, info, {
            BackgroundColor3 = on and onColor or offColor,
            BackgroundTransparency = on and 0 or 0.05,
        }):Play()
        if stroke then
            TS:Create(stroke, info, {
                Color = on and Color3.fromRGB(90, 190, 255) or Color3.fromRGB(150, 30, 30),
                Transparency = on and 0.2 or 0.45,
                Thickness = on and 1.5 or 1,
            }):Play()
        end
    end

    local function mkToggle(page, txt, cb)
        if type(txt) == "string" and string.sub(txt, 1, 8) == "_hidden_" then
            return function() end
        end
        local row = mkRow(page, 42)
        mkLabel(row, txt)
        local pill, dot = mkPill(row, 48)
        local on = false
        local function sv(s) on = s; animPill(pill, dot, s) end
        local clk = Instance.new("TextButton", pill)
        clk.Size = UDim2.new(1,0,1,0)
        clk.BackgroundTransparency = 1
        clk.Text = ""
        clk.AutoButtonColor = false
        clk.ZIndex = 10
        clk.MouseButton1Click:Connect(function()
            on = not on
            sv(on)
            pcall(cb, on)
            if _G.MoonSave then _G.MoonSave.markDirty() end
        end)
        if _G.MoonSave then
            local key = "T:" .. tostring(txt)
            local n = 1
            while _G.MoonSave.items[key] do n = n + 1; key = "T:" .. tostring(txt) .. "#" .. n end
            _G.MoonSave.register(key, function() return on end, function(v)
                v = v == true
                if on ~= v then
                    on = v
                    sv(v)
                    pcall(cb, v)
                end
            end, 50)
        end
        return sv
    end

    local function mkSelector(parent, default, options, cb)
        local container = Instance.new("Frame", parent)
        container.Size = UDim2.new(0, 160, 1, 0)
        container.Position = UDim2.new(1, -168, 0, 0)
        container.BackgroundTransparency = 1
        container.ZIndex = 8
        local leftBtn = Instance.new("TextButton", container)
        leftBtn.Size = UDim2.new(0, 28, 0, 26)
        leftBtn.Position = UDim2.new(0, 0, 0.5, -13)
        leftBtn.BackgroundColor3 = INP
        leftBtn.BackgroundTransparency = 0.7
        leftBtn.BorderSizePixel = 0
        leftBtn.Text = "<"
        leftBtn.TextColor3 = WHITE
        leftBtn.Font = Enum.Font.GothamBold
        leftBtn.TextSize = 13
        leftBtn.AutoButtonColor = false
        leftBtn.ZIndex = 9
        Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
        local label = Instance.new("TextLabel", container)
        label.Size = UDim2.new(0, 80, 0, 26)
        label.Position = UDim2.new(0.5, -40, 0.5, -13)
        label.BackgroundTransparency = 1
        label.Text = default
        label.TextColor3 = WHITE
        label.Font = Enum.Font.GothamBold
        label.TextSize = 12
        label.TextXAlignment = Enum.TextXAlignment.Center
        label.ZIndex = 9
        local rightBtn = Instance.new("TextButton", container)
        rightBtn.Size = UDim2.new(0, 28, 0, 26)
        rightBtn.Position = UDim2.new(1, -28, 0.5, -13)
        rightBtn.BackgroundColor3 = INP
        rightBtn.BackgroundTransparency = 0.7
        rightBtn.BorderSizePixel = 0
        rightBtn.Text = ">"
        rightBtn.TextColor3 = WHITE
        rightBtn.Font = Enum.Font.GothamBold
        rightBtn.TextSize = 13
        rightBtn.AutoButtonColor = false
        rightBtn.ZIndex = 9
        Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
        local function updateLabel(newText) label.Text = newText end
        leftBtn.MouseButton1Click:Connect(function()
            if cb then cb(-1, updateLabel) end
        end)
        rightBtn.MouseButton1Click:Connect(function()
            if cb then cb(1, updateLabel) end
        end)
        return label
    end

    local function mkBox(parent, default, w, xOff, cb)
        local tb = Instance.new("TextBox", parent)
        local bw = w or 50
        local xo = math.max(xOff or 56, bw + 12)
        local initialValue = tonumber(default) or 0
        local lastCommitted = initialValue
        local committing = false
        tb.Size = UDim2.new(0, bw, 0, 24)
        tb.Position = UDim2.new(1, -xo, 0.5, -12)
        tb.BackgroundColor3 = INP
        tb.BackgroundTransparency = 0.7
        tb.BorderSizePixel = 0
        tb.Text = tostring(default)
        tb.TextColor3 = WHITE
        tb.Font = Enum.Font.GothamMedium
        tb.TextSize = 11
        tb.ClearTextOnFocus = false
        tb.ZIndex = 8
        Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 6)
        local bs = Instance.new("UIStroke", tb)
        bs.Color = ROW_BORDER
        bs.Thickness = 1.2
        bs.Transparency = 0.25

        local function animateStroke(color, transparency)
            pcall(function()
                TS:Create(bs, TweenInfo.new(0.12), {Color = color, Transparency = transparency}):Play()
            end)
        end
        tb.Focused:Connect(function()
            animateStroke(getThemeColor(), 0)
        end)

        local function commitBox(rawValue, silent)
            if committing then return false end
            committing = true
            local value = tonumber(rawValue)
            if not value or value ~= value or value == math.huge or value == -math.huge then
                tb.Text = tostring(lastCommitted)
                committing = false
                return false
            end
            if value == lastCommitted then
                tb.Text = tostring(lastCommitted)
                committing = false
                return true
            end

            local ok, result = true, nil
            if cb then ok, result = pcall(cb, value) end
            if not ok or result == false then
                tb.Text = tostring(lastCommitted)
                committing = false
                return false
            end

            -- Callbacks may clamp the value and update the TextBox themselves.
            local displayed = tonumber(tb.Text)
            if not displayed or displayed ~= displayed or displayed == math.huge or displayed == -math.huge then
                displayed = value
                tb.Text = tostring(displayed)
            end
            lastCommitted = displayed
            if not silent and _G.MoonSave and type(_G.MoonSave.markDirty) == "function" then
                pcall(_G.MoonSave.markDirty)
            end
            committing = false
            return true
        end

        tb.FocusLost:Connect(function()
            animateStroke(ROW_BORDER, 0.25)
            commitBox(tb.Text, false)
        end)

        if _G.MoonSave then
            local lbl = parent:FindFirstChildWhichIsA("TextLabel")
            local key = "B:" .. (lbl and lbl.Text or tostring(default))
            local n = 1
            while _G.MoonSave.items[key] do
                n = n + 1
                key = "B:" .. (lbl and lbl.Text or "Box") .. "#" .. n
            end
            _G.MoonSave.register(key, function()
                return lastCommitted
            end, function(v)
                local restored = tonumber(v)
                if not restored or restored ~= restored or restored == math.huge or restored == -math.huge then return end
                tb.Text = tostring(restored)
                commitBox(restored, true)
            end, 10)
        end
        return tb
    end

    -- Vexa Duels style keybinds: click -> Press... -> press key (works reliably)
    KeySys = KeySys or {
        listenId = nil,
        listenStarted = 0,
        buttons = {},
        entries = {},
        listenConn = nil,
    }

    local function keyNameFromEntry(entry)
        if not entry then return "None" end
        if entry.kb == "MB3" then return "MB3" end
        if entry.gp then
            return (tostring(entry.gp):gsub("Enum.KeyCode.", ""):gsub("Button", "BTN "):gsub("DPad", "DPad "))
        end
        if entry.kb then
            return tostring(entry.kb):gsub("Enum.KeyCode.", "")
        end
        return "None"
    end

    local function refreshKeybindButton(keyId)
        local btn = KeySys.buttons[keyId]
        if not btn then return end
        if KeySys.listenId == keyId then
            btn.Text = "Press..."
            btn.TextColor3 = WHITE
            btn.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
            btn.BackgroundTransparency = 0.18
        else
            local bound = type(_G.RivalBindMap)=="table" and _G.RivalBindMap[keyId] or nil
            if bound ~= nil then
                if type(KB[keyId]) ~= "table" then KB[keyId] = { kb = nil, gp = nil } end
                if bound == "MB3" then KB[keyId].kb = "MB3"; KB[keyId].gp = nil
                else KB[keyId].kb = bound; KB[keyId].gp = nil end
                KeySys.entries[keyId] = KB[keyId]
                btn.Text = keyNameFromEntry(KB[keyId])
            else
                local entry = KB[keyId] or KeySys.entries[keyId]
                btn.Text = keyNameFromEntry(entry)
            end
            btn.TextColor3 = WHITE
        end
    end

    local function refreshAllKeybindButtons()
        for keyId in pairs(KeySys.buttons) do
            refreshKeybindButton(keyId)
        end
    end
    KeySys.refreshAll = refreshAllKeybindButtons
    _G.RivalHubRefreshKeybinds = refreshAllKeybindButtons

    local function stopListening()
        KeySys.listenId = nil
        _anyKeyListening = false
        _G.RivalHubKeySysListenId = nil
        if KeySys.listenConn then
            pcall(function() KeySys.listenConn:Disconnect() end)
            KeySys.listenConn = nil
        end
        refreshAllKeybindButtons()
    end

    local function clearDuplicateBinds(targetId, isGp, code)
        for id, entry in pairs(KB) do
            if id ~= targetId and type(entry) == "table" then
                if isGp then
                    if entry.gp == code then entry.gp = nil end
                else
                    if entry.kb == code then entry.kb = nil end
                end
            end
        end
    end

        local function beginListen(keyId)
        -- Instant arm: no debounce, refresh only this button
        if type(KB[keyId]) ~= "table" then KB[keyId] = { kb = nil, gp = nil } end
        -- switch target without full stopListening (avoids lag)
        if type(KeySys) == "table" then
            local prev = KeySys.listenId
            KeySys.entries[keyId] = KB[keyId]
            KeySys.listenId = keyId
            KeySys.listenStarted = tick()
            if prev and prev ~= keyId and KeySys.buttons[prev] then
                pcall(refreshKeybindButton, prev)
            end
        end
        _anyKeyListening = true
        _G.RivalHubKeySysListenId = keyId
        _G.RivalHubListenStarted = tick()
        -- Press... text only — no color change
        local btn = KeySys.buttons and KeySys.buttons[keyId]
        if btn then
            btn.Text = "Press..."
            btn.TextColor3 = WHITE
            btn.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
            btn.BackgroundTransparency = 0.18
        end
    end

    local function addKeybindProp(page, labelText, kbEntry, keyId)
        keyId = keyId or labelText
        if type(kbEntry) ~= "table" then
            kbEntry = { kb = nil, gp = nil }
            KB[keyId] = kbEntry
        end
        local row = mkRow(page, 40)
        mkLabel(row, labelText)

        local clearBtn = Instance.new("TextButton", row)
        clearBtn.Size = UDim2.new(0, 22, 0, 24)
        clearBtn.Position = UDim2.new(1, -110, 0.5, -12)
        clearBtn.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
        clearBtn.BackgroundTransparency = 0.18
        clearBtn.BorderSizePixel = 0
        clearBtn.Text = "×"
        clearBtn.TextColor3 = WHITE
        clearBtn.Font = Enum.Font.GothamBlack
        clearBtn.TextSize = 14
        clearBtn.ZIndex = 9
        clearBtn.AutoButtonColor = false
        Instance.new("UICorner", clearBtn).CornerRadius = UDim.new(0, 7)

        local btn = Instance.new("TextButton", row)
        btn.Size = UDim2.new(0, 72, 0, 24)
        btn.Position = UDim2.new(1, -84, 0.5, -12)
        btn.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
        btn.BackgroundTransparency = 0.18
        btn.BorderSizePixel = 0
        btn.Text = keyNameFromEntry(kbEntry)
        btn.TextColor3 = WHITE
        btn.Font = Enum.Font.GothamSemibold
        btn.TextSize = 11
        btn.ZIndex = 9
        btn.AutoButtonColor = false
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

        KeySys.buttons[keyId] = btn
        KeySys.entries[keyId] = kbEntry
        KB[keyId] = kbEntry

        local function doBegin()
            beginListen(keyId)
        end
        btn.MouseButton1Click:Connect(doBegin)
        local function doClear()
            kbEntry.kb = nil
            kbEntry.gp = nil
            if type(_G.RivalBindMap) == "table" then _G.RivalBindMap[keyId] = nil end
            if type(KB) == "table" then KB[keyId] = kbEntry end
            if type(stopListening) == "function" then stopListening() end
            if type(refreshAllKeybindButtons) == "function" then refreshAllKeybindButtons() end
        end
        clearBtn.MouseButton1Click:Connect(doClear)

        table.insert(keyButtonRefs, {btn = btn, entry = kbEntry, keyId = keyId})
        return btn
    end

    local speedPage = contentPages["Speed"]

    mkSect(speedPage, "Movement Speeds")
    local function vexaSpeedPM(row, box, getV, setV)
        local function apply(delta)
            local v = math.floor((tonumber(getV()) or 1) + delta)
            if v < 1 then v = 1 end
            if v > 500 then v = 500 end
            setV(v)
            if box then box.Text = tostring(v) end
            if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end
            if _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
        end
        local minus = Instance.new("TextButton", row)
        minus.Size = UDim2.new(0, 22, 0, 22)
        minus.Position = UDim2.new(1, -108, 0.5, -11)
        minus.BackgroundColor3 = Color3.fromRGB(40, 42, 58)
        minus.BorderSizePixel = 0
        minus.Text = "-"
        minus.TextColor3 = Color3.fromRGB(255, 255, 255)
        minus.Font = Enum.Font.GothamBold
        minus.TextSize = 16
        minus.ZIndex = 12
        Instance.new("UICorner", minus).CornerRadius = UDim.new(0, 6)
        minus.MouseButton1Click:Connect(function() apply(-1) end)
        local plus = Instance.new("TextButton", row)
        plus.Size = UDim2.new(0, 22, 0, 22)
        plus.Position = UDim2.new(1, -28, 0.5, -11)
        plus.BackgroundColor3 = Color3.fromRGB(40, 42, 58)
        plus.BorderSizePixel = 0
        plus.Text = "+"
        plus.TextColor3 = Color3.fromRGB(255, 255, 255)
        plus.Font = Enum.Font.GothamBold
        plus.TextSize = 16
        plus.ZIndex = 12
        Instance.new("UICorner", plus).CornerRadius = UDim.new(0, 6)
        plus.MouseButton1Click:Connect(function() apply(1) end)
    end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Normal Speed"); normalBox = mkBox(row, NS, 44, 80, function(v) if v == v and v > 0 and v < math.huge then NS = v; if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end else return false end end); vexaSpeedPM(row, normalBox, function() return NS end, function(v) NS = v end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Carry Speed"); carryBox = mkBox(row, CS, 44, 80, function(v) if v == v and v > 0 and v < math.huge then CS = v; if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end else return false end end); vexaSpeedPM(row, carryBox, function() return CS end, function(v) CS = v end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Lagger Normal Speed"); laggerBox = mkBox(row, LAGGER_SPEED, 44, 80, function(v) if v == v and v > 0 and v < math.huge then LAGGER_SPEED = v; if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end else return false end end); vexaSpeedPM(row, laggerBox, function() return LAGGER_SPEED end, function(v) LAGGER_SPEED = v end) end
    do local row = mkRow(speedPage, 42); mkLabel(row, "Lagger Carry Speed"); lagger2Box = mkBox(row, LAGGER_CARRY_SPEED, 44, 80, function(v) if v == v and v > 0 and v < math.huge then LAGGER_CARRY_SPEED = v; if _G.__RivalHubApplySpeedNow then pcall(_G.__RivalHubApplySpeedNow) end else return false end end); vexaSpeedPM(row, lagger2Box, function() return LAGGER_CARRY_SPEED end, function(v) LAGGER_CARRY_SPEED = v end) end

    _G.RivalAutoCarrySetVisual = mkToggle(speedPage, "Auto Carry Speed", function(on)
        setAutoCarry(on == true)
    end)

    -- Auto Carry always uses NORMAL mode; the mode selector was removed.
        autoCarryMode = "NORMAL"

    -- ============================================================
    -- SPIN (fixed ordinary rotation) + Anti Die lock
    -- While Spin is ON (manual) OR Auto Spin is actively spinning
    -- (holding a brainrot): Anti Die is forced ON and locked (cannot be
    -- switched off). When both Spin and active Auto-carry spin are OFF,
    -- Anti Die unlocks and follows the manual switch again.
    -- ============================================================
    mkSect(speedPage, "Spin")
    do
        local old = _G.MoonSpin
        if type(old) == "table" then
            old.alive = false
            if old.conn then pcall(function() old.conn:Disconnect() end) end
        end
        -- One fixed spin behavior: the old Normal/Root mode selector is removed.
        local SP = { enabled = false, userWanted = false, carryLock = false, antiDieCarryLock = false, speed = 360, autoCarry = true, alive = true, wasAutoBat = false, pauseForAutoBat = false, lastCharacter = LP.Character }
        _G.MoonSpin = SP
        local MIN_S, MAX_S = 1, 10000000000
        local setSpinVisual, speedBox, setAutoVisual

        local function getHR()
            local c = LP.Character
            return c and c:FindFirstChildOfClass("Humanoid"), c and c:FindFirstChild("HumanoidRootPart")
        end
        local function clearAngular(root)
            if not root then return end
            local actuator = root:FindFirstChild("MoonRootSpin")
            if actuator then pcall(function() actuator:Destroy() end) end
            pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)
        end
        local function applySpinAngularVelocity(root)
            if not root then return end
            local actuator = root:FindFirstChild("MoonRootSpin")
            if not actuator or not actuator:IsA("BodyAngularVelocity") then
                if actuator then pcall(function() actuator:Destroy() end) end
                actuator = Instance.new("BodyAngularVelocity")
                actuator.Name = "MoonRootSpin"
                actuator.P = 3000
                actuator.MaxTorque = Vector3.new(0, math.huge, 0)
                actuator.Parent = root
            end
            actuator.AngularVelocity = Vector3.new(0, math.rad(SP.speed), 0)
        end
        local function stopLoop()
            if SP.conn then SP.conn:Disconnect(); SP.conn = nil end
            local h, r = getHR()
            clearAngular(r)
            if h then pcall(function() h.AutoRotate = true end) end
        end
        local function startLoop()
            if SP.conn then return end
            SP.conn = RunService.Stepped:Connect(function(_, dt)
                if not SP.enabled or not SP.alive then return end
                local h, r = getHR()
                if not h or not r or h.Health <= 0 then return end

                -- Pause the ordinary spin while Auto Bat is running. A character
                -- reset releases the pause even if Auto Bat was still marked active.
                local currentCharacter = LP.Character
                local characterChanged = currentCharacter ~= SP.lastCharacter
                if characterChanged then
                    SP.lastCharacter = currentCharacter
                    SP.pauseForAutoBat = false
                    SP.wasAutoBat = (autoBatEnabled == true)
                end
                local autoBatNow = (autoBatEnabled == true)
                if autoBatNow and not SP.wasAutoBat then
                    SP.pauseForAutoBat = true
                elseif not autoBatNow then
                    SP.pauseForAutoBat = false
                end
                SP.wasAutoBat = autoBatNow
                if SP.pauseForAutoBat then
                    clearAngular(r)
                    h.AutoRotate = true
                    return
                end

                -- Shift Lock and Spin both want to control yaw. When Shift Lock
                -- is active, let Spin own yaw for this short interval so Roblox
                -- AutoRotate cannot cancel the angular actuator. Mouse-lock/camera
                -- mode stays active; when Spin stops, AutoRotate is restored.
                local shiftLockActive = false
                pcall(function()
                    shiftLockActive = UserSettings():GetService("UserGameSettings").RotationType
                        == Enum.RotationType.CameraRelative
                end)
                local desiredAutoRotate = not shiftLockActive
                if h.AutoRotate ~= desiredAutoRotate then h.AutoRotate = desiredAutoRotate end
                applySpinAngularVelocity(r)
            end)
        end
        -- Anti Die is forced ON + locked while Spin (manual) OR Auto Spin
        -- is active (or currently carry-locked). User cannot turn Anti Die off until
        -- both Spin and Auto Spin are off (and no active carry lock).
        local function syncSpinAntiDie()
            -- Force + lock Anti Die only while Spin is actually running:
            -- manual Spin ON, or Auto Spin currently active (holding).
            local force = (SP.userWanted == true) or (SP.carryLock == true)
            SP.antiDieCarryLock = force
            pcall(_G.__CrystalAntiDieSource, "spin", force)
            if setAntiDieVisual then
                local show = force
                    or (_antiDieSources and (_antiDieSources.toggle == true or _antiDieSources.carry == true or _antiDieSources.autobat == true))
                pcall(setAntiDieVisual, show)
            end
            if _G.MoonSave and _G.MoonSave.markDirty then
                pcall(_G.MoonSave.markDirty)
            end
        end
        SP.syncSpinAntiDie = syncSpinAntiDie

        local function apply()
            local want = (SP.userWanted or SP.carryLock) == true
            SP.enabled = want
            if want then
                local _, r = getHR(); clearAngular(r)
                startLoop()
            else
                stopLoop()
            end
            if setSpinVisual then pcall(setSpinVisual, want) end
            syncSpinAntiDie()
        end
        SP.apply = apply

        setSpinVisual = mkToggle(speedPage, "Spin", function(on)
            if SP.carryLock and not on then
                task.defer(function() if setSpinVisual then pcall(setSpinVisual, true) end end)
                return
            end
            SP.userWanted = on == true
            apply()
            if _G.MoonSave then _G.MoonSave.markDirty() end
        end)

        do
            local row = mkRow(speedPage, 42); -- spin speed UI removed
            speedBox = mkBox(row, SP.speed, 70, 78, function(v)
                if v == v and v >= MIN_S and v <= MAX_S then
                    SP.speed = v
                    if _G.MoonSave then _G.MoonSave.markDirty() end
                else
                    return false
                end
            end)
        end
        setAutoVisual = mkToggle(speedPage, "Auto Spin", function(on)
            SP.autoCarry = on == true
            -- if Auto turns off while not holding, release carryLock; apply syncs Anti Die
            if not SP.autoCarry then
                SP.carryLock = false
            end
            apply()
            if _G.MoonSave then _G.MoonSave.markDirty() end
        end)
        if setAutoVisual then setAutoVisual(true) end

        -- auto save / reset (defaults: Spin OFF, fixed ordinary spin, 360, Auto ON)
        if _G.MoonSave then
            local MSv = _G.MoonSave
            MSv.register("T:Spin", function() return SP.userWanted == true end, function(v)
                SP.userWanted = v == true
                apply()
            end, 50)
            MSv.register("V:Spin Speed", function() return SP.speed end, function(v)
                v = tonumber(v)
                if v and v == v and v >= MIN_S and v <= MAX_S then
                    SP.speed = v
                    if speedBox then speedBox.Text = tostring(v) end
                end
            end, 20)
            MSv.register("T:Auto Spin", function() return SP.autoCarry == true end, function(v)
                SP.autoCarry = v == true
                if setAutoVisual then setAutoVisual(SP.autoCarry) end
                if not SP.autoCarry then SP.carryLock = false end
                apply()
            end, 50)
        end

        -- While holding a brainrot + Auto Spin: force spin (carryLock).
        -- Anti Die lock follows Spin OR Auto (via syncSpinAntiDie), not hold alone.
        task.spawn(function()
            local wasAutoSpinCarry = false
            while SP.alive and _G.MoonSpin == SP do
                task.wait(0.1)
                local holding = false
                local ok, a = pcall(_G.MoonIsHoldingBrainrot)
                local ok2, b = pcall(_autoCarryDetectHold)
                holding = (ok and a == true) or (ok2 and b == true)

                local autoSpinCarry = holding and SP.autoCarry
                if autoSpinCarry ~= wasAutoSpinCarry then
                    wasAutoSpinCarry = autoSpinCarry
                    SP.carryLock = autoSpinCarry
                    apply()
                else
                    -- still refresh Anti Die lock if user toggled Spin/Auto mid-hold
                    syncSpinAntiDie()
                end
            end
            SP.carryLock = false
            SP.antiDieCarryLock = false
            pcall(_G.__CrystalAntiDieSource, "spin", false)
            pcall(_G.__CrystalAntiDieSource, "carry", false)
        end)

        -- Apply initial Anti Die lock (only if Spin is already ON / carry-locked)
        task.defer(function()
            syncSpinAntiDie()
        end)
    end


    local combatPage = contentPages["Combat"]

    infJumpSetVisual = mkToggle(speedPage, "Infinite Jump", function(on)
        InfiniteJump.setMode("hold")
        if on then InfiniteJump.start() else InfiniteJump.stop() end
    end)

    -- VEXA style: normal ON/OFF switch + arrow that opens a V1 / V2 selector.
    -- Switch ON starts the engine picked in the selector (default V2); OFF stops it.
    do
        local ACTIVE = Color3.fromRGB(140, 120, 255)
        local arChoice = (antiRagdollMode == "v1") and "v1" or "v2"
        local expanded = false

        local arToggleSet
        arToggleSet = mkToggle(combatPage, "Anti Ragdoll", function(on)
            setAntiRagdollMode(on and arChoice or "off")
        end)

        local arRow
        for _, ch in ipairs(combatPage:GetChildren()) do
            if ch:IsA("Frame") and ch.LayoutOrder == pageCounters[combatPage] then arRow = ch end
        end

        local holder = Instance.new("Frame", combatPage)
        holder.Name = "Anti Ragdoll Mode Selector"
        holder.Size = UDim2.new(1, -4, 0, 0)
        holder.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
        holder.BackgroundTransparency = 0.7
        holder.BorderSizePixel = 0
        holder.LayoutOrder = getNextOrder(combatPage)
        holder.ClipsDescendants = true
        holder.Visible = false
        holder.ZIndex = 7
        Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 10)
        local holderStroke = Instance.new("UIStroke", holder)
        holderStroke.Color = Color3.fromRGB(50, 50, 50)
        holderStroke.Transparency = 0.5

        local slide = Instance.new("Frame", holder)
        slide.Name = "SelectedSlide"
        slide.Size = UDim2.new(0.5, -8, 1, -10)
        slide.BackgroundColor3 = ACTIVE
        slide.BackgroundTransparency = 0.1
        slide.BorderSizePixel = 0
        slide.ZIndex = 8
        Instance.new("UICorner", slide).CornerRadius = UDim.new(0, 8)

        local function mkModeBtn(text, xScale)
            local b = Instance.new("TextButton", holder)
            b.Name = text .. "Btn"
            b.Size = UDim2.new(0.5, 0, 1, 0)
            b.Position = UDim2.new(xScale, 0, 0, 0)
            b.BackgroundTransparency = 1
            b.Text = text
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.Font = Enum.Font.GothamBlack
            b.TextSize = 12
            b.AutoButtonColor = false
            b.ZIndex = 10
            return b
        end
        local btnV1 = mkModeBtn("V1", 0)
        local btnV2 = mkModeBtn("V2", 0.5)

        local function selectorVisual(choice)
            local isV2 = (choice ~= "v1")
            TS:Create(slide, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = isV2 and UDim2.new(0.5, 4, 0, 5) or UDim2.new(0, 4, 0, 5),
            }):Play()
            TS:Create(btnV1, TweenInfo.new(0.14), { TextTransparency = isV2 and 0.5 or 0 }):Play()
            TS:Create(btnV2, TweenInfo.new(0.14), { TextTransparency = isV2 and 0 or 0.5 }):Play()
        end

        if arRow then
            local arrow = Instance.new("TextButton", arRow)
            arrow.Name = "ModeArrow"
            arrow.Size = UDim2.new(0, 26, 0, 24)
            arrow.Position = UDim2.new(1, -104, 0.5, -12)
            arrow.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
            arrow.BackgroundTransparency = 0.18
            arrow.BorderSizePixel = 0
            arrow.Text = "▼"
            arrow.TextColor3 = Color3.fromRGB(255, 255, 255)
            arrow.Font = Enum.Font.GothamBold
            arrow.TextSize = 11
            arrow.AutoButtonColor = false
            arrow.ZIndex = 10
            Instance.new("UICorner", arrow).CornerRadius = UDim.new(0, 7)
            local arrowStroke = Instance.new("UIStroke", arrow)
            arrowStroke.Color = Color3.fromRGB(50, 50, 50)
            arrowStroke.Transparency = 0.5

            local function setExpanded(v)
                expanded = v
                arrow.Text = v and "▲" or "▼"
                if v then
                    holder.Visible = true
                    TS:Create(holder, TweenInfo.new(0.16), { Size = UDim2.new(1, -4, 0, 42) }):Play()
                else
                    local t = TS:Create(holder, TweenInfo.new(0.16), { Size = UDim2.new(1, -4, 0, 0) })
                    t.Completed:Connect(function() if not expanded then holder.Visible = false end end)
                    t:Play()
                end
            end
            arrow.MouseButton1Click:Connect(function() setExpanded(not expanded) end)
        end

        -- picking V1 / V2: switches the running engine live if the switch is ON, otherwise just remembers it
        local function applyChoice(choice)
            arChoice = (choice == "v1") and "v1" or "v2"
            selectorVisual(arChoice)
            if antiRagdollMode ~= "off" then setAntiRagdollMode(arChoice) end
        end
        btnV1.MouseButton1Click:Connect(function() applyChoice("v1") end)
        btnV2.MouseButton1Click:Connect(function() applyChoice("v2") end)
        if _G.MoonSave then
            _G.MoonSave.register("V:Anti Ragdoll Mode", function() return arChoice end, function(v)
                if v == "v1" or v == "v2" then applyChoice(v) end
            end, 20)
        end

        slide.Position = (arChoice == "v1") and UDim2.new(0, 4, 0, 5) or UDim2.new(0.5, 4, 0, 5)
        btnV1.TextTransparency = (arChoice == "v1") and 0 or 0.5
        btnV2.TextTransparency = (arChoice == "v1") and 0.5 or 0

        -- called by setAntiRagdollMode / config load / reset: keeps switch + selector in sync
        _G.updateAntiRagdollUI = function(mode)
            if mode == "v1" or mode == "v2" then
                arChoice = mode
                selectorVisual(mode)
                arToggleSet(true)
            else
                arToggleSet(false)
            end
        end
        _G.updateAntiRagdollUI(antiRagdollMode)
        setAntiRagVisual = function(on)
            if not on then setAntiRagdollMode("off") end
        end
    end


    -- TP Ragdoll UI removed (not mixed with Bat Counter)
    do
        local setTPRagdollVisual = function() end
        _G._RivalSetTPRagdollVisual = function() end
        _G._RivalSetTPRagdollModeVisual = function() end
        if _G.AmbitiousTPRagdoll and _G.AmbitiousTPRagdoll.set then
            pcall(_G.AmbitiousTPRagdoll.set, false)
        end
        _G.AmbitiousTPRagdollEnabled = false
    end

    setAntiDieVisual = mkToggle(combatPage, "Anti Die", function(on)
        if not on and _G.MoonSpin and _G.MoonSpin.antiDieCarryLock then
            -- locked ON while Spin or Auto Spin is active
            task.defer(function() if setAntiDieVisual then pcall(setAntiDieVisual, true) end end)
            return
        end
        antiDieEnabled = on
        if on then AntiDieModule.start() else AntiDieModule.stop() end
        if _G.MoonSave then _G.MoonSave.markDirty() end
    end)
    if setAntiDieVisual then setAntiDieVisual(antiDieEnabled) end
    if _G.MoonSave then
        -- save only the manual switch (never the forced Spin/Auto lock)
        _G.MoonSave.register("T:Anti Die", function() return _antiDieSources.toggle == true end, function(v)
            v = v == true
            if v then AntiDieModule.start() else AntiDieModule.stop() end
            local forced = _G.MoonSpin and _G.MoonSpin.antiDieCarryLock == true
            if setAntiDieVisual then
                pcall(setAntiDieVisual, v or forced or (_antiDieSources.carry == true) or (_antiDieSources.spin == true))
            end
        end, 50)
    end

    setAntiBatVisual = mkToggle(combatPage, "Anti Bat", function(on)
        if on then startAntiBat() else stopAntiBat() end
    end)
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
        mkLabel(row, "Lock Enemy")
        bodyLockRangeBox = mkBox(row, bodyLockRange, 50, 56, function(v)
            if v and v > 0 then
                bodyLockRange = _clamp(_floor(v), 5, 200)
                if bodyLockRangeBox then bodyLockRangeBox.Text = tostring(bodyLockRange) end
            end
        end)
    end

    setBatCounterVisual = mkToggle(combatPage, "Bat Counter", function(on)
        batCounterEnabled = on
        if on then startBatCounter() else stopBatCounter() end
    end)

    -- Bat Counter modes removed — fixed bat-only
    batCounterMode = 1

    setMedusaVisual = mkToggle(combatPage, "Medusa Counter", function(on)
        medusaCounterEnabled = on
        if on then
            if LP.Character then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
        else
            stopMedusaCounter()
        end
        if setMedusaVisual then setMedusaVisual(on) end
    end)

    -- Auto Steal last in Custom (like Vexa Duels)
    setInstaGrab = mkToggle(speedPage, "Auto Steal", function(on)
        CONFIG.AUTO_STEAL_ENABLED = on == true
        if on then
            pcall(startAutoSteal)
        else
            pcall(stopAutoSteal)
        end
        updateProgressBarVisibility()
    end)

    -- Auto Steal Mode: V1 = Moon, V2 = Violette, V3 = Rival (stop 75%)
    do
        local row = mkRow(speedPage, 42)
        mkLabel(row, "Auto Steal Mode")
        local WHITE = Color3.fromRGB(255, 255, 255)
        local carousel = Instance.new("Frame", row)
        carousel.Size = UDim2.new(0, 124, 0, 28)
        carousel.Position = UDim2.new(1, -132, 0.5, -14)
        carousel.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
        carousel.BorderSizePixel = 0
        carousel.ZIndex = 8
        Instance.new("UICorner", carousel).CornerRadius = UDim.new(0, 6)
        local cStroke = Instance.new("UIStroke", carousel)
        cStroke.Color = Color3.fromRGB(70, 75, 85)
        cStroke.Thickness = 1
        cStroke.Transparency = 0.5
        local modeBtn = Instance.new("TextButton", carousel)
        modeBtn.Size = UDim2.new(1, -8, 1, -4)
        modeBtn.Position = UDim2.new(0, 4, 0, 2)
        modeBtn.BackgroundColor3 = Color3.fromRGB(30, 28, 45)
        modeBtn.BackgroundTransparency = 0.15
        modeBtn.BorderSizePixel = 0
        modeBtn.Text = "V " .. tostring(autoStealMode or "V2"):gsub("V", "")
        modeBtn.TextColor3 = Color3.fromRGB(200, 180, 255)
        modeBtn.Font = Enum.Font.GothamBlack
        modeBtn.TextSize = 13
        modeBtn.AutoButtonColor = false
        modeBtn.ZIndex = 9
        Instance.new("UICorner", modeBtn).CornerRadius = UDim.new(0, 6)
        autoStealModeBtn = modeBtn
        local function applyMode(newMode)
            if newMode ~= "V1" and newMode ~= "V2" and newMode ~= "V3" then return end
            autoStealMode = newMode
            _G.MoonHubAutoStealMode = autoStealMode
            modeBtn.Text = "V " .. tostring(autoStealMode):gsub("V", "")
            isStealing = false
            pcall(syncAutoStealRadiusUI)
            Steal.StealRadius = getAutoStealRadius()
            if CONFIG.AUTO_STEAL_ENABLED then
                pcall(stopAutoSteal)
                pcall(startAutoSteal)
            end
            if type(updateStealProgress) == "function" then pcall(updateStealProgress, 0, "READY") end
            if type(scheduleRivalHubSave) == "function" then pcall(scheduleRivalHubSave)
            elseif _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
        end
        modeBtn.MouseButton1Click:Connect(function()
            pcall(function() if playVexaMenuSound then playVexaMenuSound() end end)
            local o = {V1="V2", V2="V3", V3="V1"}
            applyMode(o[autoStealMode] or "V2")
        end)
        local function mkArrow(glyph, x) return nil end
        _G._rivalHubStealModeSetter = function(m)
            if m == "V1" or m == "V2" or m == "V3" then applyMode(m) end
        end
        if _G.MoonSave then
            _G.MoonSave.register("V:Auto Steal Mode", function() return autoStealMode end, function(v)
                if (v == "V1" or v == "V2" or v == "V3") and v ~= autoStealMode then applyMode(v) end
            end, 20)
        end
    end

    do
        local row = mkRow(combatPage, 42)
        autoStealRadiusRow = row
        mkLabel(row, "Steal Radius")
        radInput = mkBox(row, CONFIG.STEAL_RANGE or 61, 50, 56, function(v)
            -- Radius editable only on Auto Steal V2
            if autoStealMode == "V1" then
                if radInput then radInput.Text = tostring(AUTO_STEAL_V1_RADIUS) end
                Steal.StealRadius = AUTO_STEAL_V1_RADIUS
                return
            end
            local n = tonumber(v)
            if n and n >= 5 and n <= 300 then
                CONFIG.STEAL_RANGE = _floor(n + 0.5)
                Steal.StealRadius = CONFIG.STEAL_RANGE
                if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
                if type(scheduleRivalHubSave) == "function" then pcall(scheduleRivalHubSave)
                elseif _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
            end
        end)
        -- initial visibility: V1 hides radius, V2 shows it
        pcall(syncAutoStealRadiusUI)
        if _G.MoonSave and not _G.MoonSave.items["N:Steal Radius"] then
            _G.MoonSave.register("N:Steal Radius", function()
                return tonumber(CONFIG and CONFIG.STEAL_RANGE) or 61
            end, function(v)
                local n = tonumber(v)
                if n and n >= 5 and n <= 300 then
                    CONFIG.STEAL_RANGE = _floor(n + 0.5)
                    if autoStealMode == "V2" or autoStealMode == "V3" then
                        Steal.StealRadius = CONFIG.STEAL_RANGE
                        if radInput then radInput.Text = tostring(CONFIG.STEAL_RANGE) end
                    end
                end
            end, 25)
        end
    end

    -- Aimbot (last item of the Custom tab): which Bypass aimbot the AIMBOT button uses when the enemy has Anti Bat
    do
        local row = mkRow(combatPage, 42)
        mkLabel(row, "Bypass Aimbot")
        local function mkArrowPick(parent, width, getText, onStep)
            local box = Instance.new("Frame", parent)
            box.Size = UDim2.new(0, width, 1, 0)
            box.Position = UDim2.new(1, -(width + 8), 0, 0)
            box.BackgroundTransparency = 1
            box.ZIndex = 8
            local lbl = Instance.new("TextLabel", box)
            lbl.Size = UDim2.new(1, -60, 0, 26)
            lbl.Position = UDim2.new(0, 30, 0.5, -13)
            lbl.BackgroundTransparency = 1
            lbl.Text = getText()
            lbl.TextColor3 = WHITE
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 11
            lbl.ZIndex = 9
            local function mk(glyph, x, dir)
                local b = Instance.new("TextButton", box)
                b.Size = UDim2.new(0, 28, 0, 26)
                b.Position = UDim2.new(0, x, 0.5, -13)
                b.BackgroundColor3 = INP
                b.BackgroundTransparency = 0.7
                b.BorderSizePixel = 0
                b.Text = glyph
                b.TextColor3 = WHITE
                b.Font = Enum.Font.GothamBold
                b.TextSize = 13
                b.AutoButtonColor = false
                b.ZIndex = 9
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
                b.Activated:Connect(function()
                    onStep(dir)
                    lbl.Text = getText()
                end)
            end
            mk("<", 0, -1)
            mk(">", width - 28, 1)
            return lbl
        end
        do local bv = tonumber(_G.RivalAimbotBypassVersion) or 1; if bv < 1 or bv > 4 then bv = 1 end; _G.RivalAimbotBypassVersion = bv end
_G.RivalAimbotNormalVersion = (tonumber(_G.RivalAimbotNormalVersion) == 2) and 2 or 1
        _G.MoonSaveRefs.bypassLbl = mkArrowPick(row, 100, function()
            local bv = tonumber(_G.RivalAimbotBypassVersion) or 1
            if bv == 4 then return "v4" elseif bv == 3 then return "v3" elseif bv == 2 then return "v2" else return "v1" end
        end, function(dir)
            local bv = tonumber(_G.RivalAimbotBypassVersion) or 1
            local step = (tonumber(dir) or 1) >= 0 and 1 or -1
            bv = bv + step
            if bv > 4 then bv = 1 end
            if bv < 1 then bv = 4 end
            _G.RivalAimbotBypassVersion = bv
            if _G.RivalSmartAimbot and _G.RivalSmartAimbot.enabled and _G.RivalSmartAimbot.setVersion then
                pcall(_G.RivalSmartAimbot.setVersion, bv)
            end
        end)
        if _G.MoonSave then
            _G.MoonSave.register("V:Bypass Aimbot", function() return _G.RivalAimbotBypassVersion end, function(v)
                local n = tonumber(v) or 1; if n < 1 or n > 3 then n = 1 end; _G.RivalAimbotBypassVersion = n
                local l = _G.MoonSaveRefs.bypassLbl
                if l then l.Text = (n == 3 and "v3") or (n == 2 and "v2") or "v1" end
            end, 20)
        end
    end

    -- Normal Aimbot: v1 = current Moon, v2 = Clean Hub full (under Bypass Aimbot)
    do
        local row = mkRow(combatPage, 42)
        mkLabel(row, "Normal Aimbot")
        local function mkArrowPick(parent, width, getText, onStep)
            local box = Instance.new("Frame", parent)
            box.Size = UDim2.new(0, width, 1, 0)
            box.Position = UDim2.new(1, -(width + 8), 0, 0)
            box.BackgroundTransparency = 1
            box.ZIndex = 8
            local lbl = Instance.new("TextLabel", box)
            lbl.Size = UDim2.new(1, -60, 0, 26)
            lbl.Position = UDim2.new(0, 30, 0.5, -13)
            lbl.BackgroundTransparency = 1
            lbl.Text = getText()
            lbl.TextColor3 = WHITE
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 11
            lbl.ZIndex = 9
            local function mk(glyph, x, dir)
                local b = Instance.new("TextButton", box)
                b.Size = UDim2.new(0, 28, 0, 26)
                b.Position = UDim2.new(0, x, 0.5, -13)
                b.BackgroundColor3 = INP
                b.BackgroundTransparency = 0.7
                b.BorderSizePixel = 0
                b.Text = glyph
                b.TextColor3 = WHITE
                b.Font = Enum.Font.GothamBold
                b.TextSize = 13
                b.AutoButtonColor = false
                b.ZIndex = 9
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
                b.Activated:Connect(function()
                    onStep(dir)
                    lbl.Text = getText()
                end)
            end
            mk("<", 0, -1)
            mk(">", width - 28, 1)
            return lbl
        end
        _G.RivalAimbotNormalVersion = (tonumber(_G.RivalAimbotNormalVersion) == 2) and 2 or 1
        _G.MoonSaveRefs.normalAimLbl = mkArrowPick(row, 100, function()
            return (_G.RivalAimbotNormalVersion == 2) and "v2" or "v1"
        end, function(dir)
            _G.RivalAimbotNormalVersion = (_G.RivalAimbotNormalVersion == 1) and 2 or 1
            if _G.RivalSmartAimbot and _G.RivalSmartAimbot.enabled and _G.RivalSmartAimbot.mode == "normal" then
                pcall(function()
                    stopNormal(true)
                    startNormal()
                end)
            end
            if type(scheduleRivalHubSave) == "function" then pcall(scheduleRivalHubSave)
            elseif _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
        end)
        if _G.MoonSave then
            _G.MoonSave.register("V:Normal Aimbot", function() return _G.RivalAimbotNormalVersion end, function(v)
                _G.RivalAimbotNormalVersion = (tonumber(v) == 2) and 2 or 1
                local l = _G.MoonSaveRefs.normalAimLbl
                if l then l.Text = (_G.RivalAimbotNormalVersion == 2) and "v2" or "v1" end
            end, 20)
        end
    end

    -- Split Aimbot: turns OFF the automatic Anti-Bat switch. AUTO BAT button = Normal aimbot (v1/v2),
    -- new AIMBOT BYPASS button + key = Bypass aimbot (v1/v2/v3). Turn it OFF = auto switch again.
    _G.MoonAimbotSplitSetVisual = function() end

    -- Fixed Aimbot: same AUTO BAT button / key, no new button. Turns OFF the automatic Anti-Bat switch.
    -- Open the arrow: Normal (left) | Bypass (right). AUTO BAT then always runs the chosen one
    -- (Normal v1/v2 or Bypass v1/v2/v3, following the versions selected above).
    do
        local BLUE_ON = Color3.fromRGB(140, 120, 255)
        local DARK_OFF = Color3.fromRGB(18, 28, 42)
        local fixedPaint = nil

        _G.MoonAimbotFixedSetVisual = function() end

        local fixedRow = nil
        for _, child in ipairs(combatPage:GetChildren()) do
            if child:IsA("Frame") then
                local lbl = child:FindFirstChildWhichIsA("TextLabel")
                if lbl and lbl.Text == "_hidden_ManualMode" then fixedRow = child end
            end
        end

        local ROW_H = 38
        local holder = Instance.new("Frame")
        holder.Name = "Fixed Aimbot Options"
        holder.BackgroundTransparency = 1
        holder.Size = UDim2.new(1, -4, 0, 0)
        holder.BorderSizePixel = 0
        holder.LayoutOrder = getNextOrder(combatPage)
        holder.ZIndex = 7
        holder.ClipsDescendants = true
        holder.Visible = false
        holder.Parent = combatPage

        local opt = Instance.new("Frame")
        opt.BackgroundColor3 = Color3.fromRGB(28, 30, 38)
        opt.BackgroundTransparency = 0.35
        opt.Size = UDim2.new(1, -8, 0, ROW_H)
        opt.Position = UDim2.new(0, 4, 0, 4)
        opt.BorderSizePixel = 0
        opt.ZIndex = 8
        opt.Parent = holder
        Instance.new("UICorner", opt).CornerRadius = UDim.new(0, 8)

        local function mkSide(text, xScale, xOff, mode)
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(0.5, -9, 1, -10)
            b.Position = UDim2.new(xScale, xOff, 0, 5)
            b.BackgroundColor3 = DARK_OFF
            b.BorderSizePixel = 0
            b.Text = text
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.Font = Enum.Font.GothamBold
            b.TextSize = 12
            b.AutoButtonColor = false
            b.ZIndex = 10
            b.Parent = opt
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
            b.MouseButton1Click:Connect(function()
                local S = _G.RivalSmartAimbot
                if S and S.setFixedMode then pcall(S.setFixedMode, mode)
                else _G.MoonAimbotFixedMode = mode end
                if fixedPaint then fixedPaint() end
                if _G.MoonSave then _G.MoonSave.markDirty() end
            end)
            return b
        end
        local normalBtn = mkSide("Normal", 0, 6, "normal")   -- left
        local bypassBtn = mkSide("Bypass", 0.5, 3, "bypass") -- right

        fixedPaint = function()
            local isBypass = _G.MoonAimbotFixedMode == "bypass"
            normalBtn.BackgroundColor3 = isBypass and DARK_OFF or BLUE_ON
            bypassBtn.BackgroundColor3 = isBypass and BLUE_ON or DARK_OFF
        end
        fixedPaint()
        _G.MoonSaveRefs.fixedModePaint = fixedPaint

        local HOLDER_H = ROW_H + 8
        local function expandHolder(open)
            local info = TweenInfo.new(0.22, Enum.EasingStyle.Quart, open and Enum.EasingDirection.Out or Enum.EasingDirection.In)
            holder:SetAttribute("_expandToken", (holder:GetAttribute("_expandToken") or 0) + 1)
            local token = holder:GetAttribute("_expandToken")
            if open then
                holder.Visible = true
                holder.Size = UDim2.new(1, -4, 0, 0)
                TS:Create(holder, info, { Size = UDim2.new(1, -4, 0, HOLDER_H) }):Play()
            else
                local tw = TS:Create(holder, info, { Size = UDim2.new(1, -4, 0, 0) })
                tw.Completed:Connect(function()
                    if holder and holder.Parent and holder:GetAttribute("_expandToken") == token then
                        holder.Visible = false
                    end
                end)
                tw:Play()
            end
        end

        if fixedRow then
            local arrow = Instance.new("TextButton")
            arrow.Name = "FixedAimbotArrow"
            arrow.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
            arrow.BackgroundTransparency = 0.15
            arrow.BorderSizePixel = 0
            arrow.Size = UDim2.new(0, 28, 0, 24)
            arrow.Position = UDim2.new(1, -104, 0.5, -12)
            arrow.Text = "▼"
            arrow.TextColor3 = Color3.fromRGB(255, 255, 255)
            arrow.TextSize = 14
            arrow.Font = Enum.Font.GothamBold
            arrow.AutoButtonColor = false
            arrow.ZIndex = 12
            arrow.Parent = fixedRow
            Instance.new("UICorner", arrow).CornerRadius = UDim.new(0, 7)
            local expanded = false
            arrow.MouseButton1Click:Connect(function()
                expanded = not expanded
                arrow.Text = expanded and "▲" or "▼"
                expandHolder(expanded)
            end)
        end

        if _G.MoonSave then
            _G.MoonSave.register("V:Fixed Aimbot Mode", function()
                return _G.MoonAimbotFixedMode == "bypass" and "bypass" or "normal"
            end, function(v)
                local m = (v == "bypass") and "bypass" or "normal"
                local S = _G.RivalSmartAimbot
                if S and S.setFixedMode then pcall(S.setFixedMode, m) else _G.MoonAimbotFixedMode = m end
                if fixedPaint then fixedPaint() end
            end, 20)
        end
    end




    -- Aimbot Speed (very last item of the Custom tab): ONE speed for every aimbot in the script
    -- (Normal v1 / v2 and Bypass v1 / v2 / v3 / v4). Default 58 = the normal aimbot default.
    -- Saved + restored + reset by the MoonSave system (mkBox registers "B:Aimbot Speed").
    do
        local AIMBOT_SPEED_DEFAULT = 58
        local row = mkRow(combatPage, 42)
        mkLabel(row, "Aimbot Speed")
        local aimSpeedBox
        aimSpeedBox = mkBox(row, AIMBOT_SPEED_DEFAULT, 50, 56, function(v)
            v = tonumber(v)
            if not v or v ~= v or v == math.huge or v == -math.huge then
                if aimSpeedBox then aimSpeedBox.Text = tostring(State.bypassBatSpeed or AIMBOT_SPEED_DEFAULT) end
                return
            end
            v = math.clamp(math.floor(v + 0.5), 1, 500)
            BAT_AIMBOT_SPEED = v
            BYPASS_AIMBOT_SPEED = v
            State.bypassBatSpeed = v      -- read live by Normal v1/v2 and Bypass v1/v2/v3/v4
            _G.MoonAimbotSpeed = v
            if aimSpeedBox then aimSpeedBox.Text = tostring(v) end
        end)
        _G.MoonSaveRefs.aimbotSpeedBox = aimSpeedBox
        _G.MoonAimbotSpeed = tonumber(State.bypassBatSpeed) or AIMBOT_SPEED_DEFAULT
    end

    local visualPage = contentPages["Visual"]
    -- ===================================================================
    -- Visual tab (VEXA: Performance / Player Animations / Visual / ESP / Outfit)
    -- ===================================================================
    do
        local function VexaVisualBuild(visual, createSection, createRow, userMkLabel, userMkToggle, mkPill, animPill, nextOrder)
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local localPlayer = Players.LocalPlayer
local color2 = Color3.fromRGB(10, 10, 10)
local color3 = Color3.fromRGB(50, 50, 50)
local color4 = Color3.fromRGB(255, 255, 255)
local color5 = Color3.fromRGB(15, 15, 15)
local MoonPersistence = { ToggleStates = {}, ToggleSetters = {}, Values = {}, ValueSetters = {}, FeatureFlags = {} }
_G.MoonHubPersistence = MoonPersistence
local function mkLabel(row, text, widthScale)
    local l = userMkLabel(row, text)
    if widthScale then l.Size = UDim2.new(widthScale, 0, 1, 0) end
    return l
end
local function mkToggle(page, txt, cb)
    local set = userMkToggle(page, txt, function(on)
        MoonPersistence.ToggleStates[txt] = on == true
        if cb then cb(on) end
    end)
    MoonPersistence.ToggleStates[txt] = false
    MoonPersistence.ToggleSetters[txt] = function(value)
        value = value == true
        set(value)
        MoonPersistence.ToggleStates[txt] = value
        if cb then pcall(cb, value) end
    end
    return function(value)
        value = value and true or false
        set(value)
        MoonPersistence.ToggleStates[txt] = value
    end
end
-- Stop the previous animation implementation cleanly when this script is re-run.
if type(_G.MoonHubAnimationCleanup) == "function" then pcall(_G.MoonHubAnimationCleanup) end
_G.MoonHubAnimationCleanup = nil
_G.MoonHubSetAnimPack = nil
_G.MoonHubReloadCustomAnimPack = nil
_G.MoonHubSetCustomAnimRowsVisible = nil
_G.MoonHubCustomAnimIds = nil

--------------------------------------------------------------------
-- ============================================================
-- _hidden_AL1 — full Clean Hub system (Fiction/Clean hub port)
-- ============================================================
_G.MoonHubAntiLag1 = _G.MoonHubAntiLag1 or {
    enabled = false,
    descConn = nil,
    removeAccessories = true,
}

local function _al1ApplyDerender(obj)
    pcall(function()
        if not obj or not obj.Parent then return end
        if obj:GetAttribute("_AmbitiousHubSky") ~= nil then return end
        if obj:IsA("Sky") or obj:IsA("Atmosphere") or obj:IsA("Clouds") then return end
        -- protect local character accessories from wipe
        if obj:IsA("Accessory") or obj:IsA("Hat") then
            local char = LP.Character
            if char and obj:IsDescendantOf(char) then return end
            pcall(function() obj:Destroy() end)
            return
        end
        if obj:IsA("BasePart") then
            local char = LP.Character
            if char and obj:IsDescendantOf(char) then return end
            obj.Material = Enum.Material.Plastic
            obj.Reflectance = 0
            obj.CastShadow = false
            pcall(function()
                obj.TopSurface = Enum.SurfaceType.Smooth
                obj.BottomSurface = Enum.SurfaceType.Smooth
                obj.FrontSurface = Enum.SurfaceType.Smooth
                obj.BackSurface = Enum.SurfaceType.Smooth
                obj.LeftSurface = Enum.SurfaceType.Smooth
                obj.RightSurface = Enum.SurfaceType.Smooth
            end)
            for _, child in ipairs(obj:GetChildren()) do
                if child:IsA("Decal") or child:IsA("Texture") then
                    child.Transparency = 0.5
                end
            end
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            obj.Transparency = 1
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
            or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
            obj.Enabled = false
        elseif obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
            obj.Enabled = false
        elseif obj:IsA("SelectionBox") and obj.Name ~= "AmbitiousHubESP" and obj.Name ~= "MoonHubESP" then
            pcall(function() obj:Destroy() end)
        end
    end)
end

function _G.MoonHubAntiLag1.enable()
    local A = _G.MoonHubAntiLag1
    if A.enabled then return end
    A.enabled = true
    antiLagEnabled = true

    _G._MoonAL1_Brightness = _G._MoonAL1_Brightness or Lighting.Brightness
    _G._MoonAL1_Clock = _G._MoonAL1_Clock or Lighting.ClockTime
    _G._MoonAL1_Ambient = _G._MoonAL1_Ambient or Lighting.OutdoorAmbient

    pcall(function()
        settings().Rendering.QualityLevel = 1
        settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Disabled
    end)

    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 1e10
        Lighting.FogStart = 0
        Lighting.Brightness = 1
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.ShadowSoftness = 0
        Lighting.ExposureCompensation = 0
        pcall(function() Lighting.Technology = Enum.Technology.Compatibility end)
        for _, e in ipairs(Lighting:GetChildren()) do
            pcall(function()
                if e:GetAttribute("_AmbitiousVivid") or e:GetAttribute("_MoonHubSky") then return end
                if e:IsA("BlurEffect") or e:IsA("SunRaysEffect")
                    or e:IsA("ColorCorrectionEffect") or e:IsA("BloomEffect")
                    or e:IsA("DepthOfFieldEffect") or e:IsA("BrightnessEffect")
                    or e:IsA("DitheringEffect") then
                    e.Enabled = false
                end
            end)
        end
    end)

    -- batch workspace (soft: delay + hard per-frame cap to avoid FPS spike on enable)
    task.spawn(function()
        task.wait(0.4)
        if not A.enabled then return end
        local pending = {}
        for _, c in ipairs(workspace:GetChildren()) do table.insert(pending, c) end
        while A.enabled and #pending > 0 do
            local n = 0
            local deadline = os.clock() + 0.00035
            while #pending > 0 and n < 32 and os.clock() < deadline do
                local obj = table.remove(pending)
                _al1ApplyDerender(obj)
                local ok, kids = pcall(function() return obj:GetChildren() end)
                if ok then for _, k in ipairs(kids) do table.insert(pending, k) end end
                n = n + 1
            end
            RunService.Heartbeat:Wait()
        end
    end)

    if A.descConn then pcall(function() A.descConn:Disconnect() end) end
    A.descConn = workspace.DescendantAdded:Connect(function(obj)
        if not A.enabled then return end
        task.defer(function() _al1ApplyDerender(obj) end)
    end)
end

function _G.MoonHubAntiLag1.disable()
    local A = _G.MoonHubAntiLag1
    A.enabled = false
    if A.descConn then
        pcall(function() A.descConn:Disconnect() end)
        A.descConn = nil
    end
    pcall(function()
        if _G._MoonAL1_Brightness then Lighting.Brightness = _G._MoonAL1_Brightness end
        if _G._MoonAL1_Clock then Lighting.ClockTime = _G._MoonAL1_Clock end
        if _G._MoonAL1_Ambient then Lighting.OutdoorAmbient = _G._MoonAL1_Ambient end
        Lighting.ExposureCompensation = 0
        Lighting.GlobalShadows = true
    end)
end

function _G.MoonHubAntiLag1.isOn()
    return _G.MoonHubAntiLag1.enabled == true
end

--------------------------------------------------------------------
-- ============================================================
-- _hidden_AL2 — full Vision Hub system (ported 1:1 from Vision)
-- Mutual-exclusive with Default Anti Lag and _hidden_AL1
-- ============================================================
_G.MoonHubAntiLag2 = _G.MoonHubAntiLag2 or { enabled = false }
do
local AL2 = _G.MoonHubAntiLag2
AL2.enabled = false
AL2._alSaved = setmetatable({}, { __mode = "k" })
AL2._alDetached = {}
AL2._alAnimators = setmetatable({}, { __mode = "k" })
AL2._alStoppedTracks = setmetatable({}, { __mode = "k" })
AL2._alGeneration = 0
AL2._alScanCancel = nil
AL2._alConns = {}
AL2._alLightOrig = nil
AL2._alWorldOrig = {}
AL2._alFlagOriginals = {}
AL2._alRunning = false

AL2.AL_LOW_FLAGS = {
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

function AL2._alApplyLowFlags()
    local env = (getgenv and getgenv()) or _G
    local setter = rawget(env, "setfflag") or rawget(_G, "set_fflag")
    local getter = rawget(env, "getfflag") or rawget(_G, "get_fflag")
    -- Only change flags when the original values can also be queried and restored.
    if type(setter) ~= "function" or type(getter) ~= "function" then return end
    for _, flag in ipairs(AL2.AL_LOW_FLAGS) do
        local ok, current = pcall(getter, flag[1])
        if ok and current ~= nil then
            if AL2._alFlagOriginals[flag[1]] == nil then
                AL2._alFlagOriginals[flag[1]] = tostring(current)
            end
            pcall(setter, flag[1], tostring(flag[2]))
        end
    end
end

function AL2._alSaveLighting()
    if AL2._alLightOrig then return end
    AL2._alLightOrig = {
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

function AL2._alApplyLowPermanentSettings()
    if next(AL2._alWorldOrig) == nil then
        pcall(function() AL2._alWorldOrig.renderQuality = settings().Rendering.QualityLevel end)
        pcall(function() AL2._alWorldOrig.savedQuality = UserSettings():GetService("UserGameSettings").SavedQualityLevel end)
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            AL2._alWorldOrig.terrainObject = terrain
            AL2._alWorldOrig.terrain = {
                Decoration = terrain.Decoration, WaterWaveSize = terrain.WaterWaveSize,
                WaterWaveSpeed = terrain.WaterWaveSpeed, WaterReflectance = terrain.WaterReflectance,
                WaterTransparency = terrain.WaterTransparency,
            }
            local clouds = terrain:FindFirstChildOfClass("Clouds")
            if clouds then AL2._alWorldOrig.cloudsObject = clouds; AL2._alWorldOrig.cloudsEnabled = clouds.Enabled end
        end
        AL2._alWorldOrig.atmospheres = {}
        for _, atmosphere in ipairs(Lighting:GetChildren()) do
            if atmosphere:IsA("Atmosphere") then
                AL2._alWorldOrig.atmospheres[atmosphere] = {
                    Density = atmosphere.Density, Glare = atmosphere.Glare, Haze = atmosphere.Haze,
                }
            end
        end
    end
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    pcall(function()
        UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
    end)
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.FogStart = 0
        Lighting.FogEnd = 1e10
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

function AL2._alChange(object, property, value)
    pcall(function()
        local original = object[property]
        if original == value then return end
        object[property] = value
        local bucket = AL2._alSaved[object]
        if not bucket then bucket = {}; AL2._alSaved[object] = bucket end
        if not bucket[property] then bucket[property] = { value = original } end
    end)
end

function AL2._alIsProtectedVisual(object)
    local char = LP.Character
    if char and (object == char or object:IsDescendantOf(char)) then return true end
    if object:GetAttribute("_AdaptDuelsSky") then return true end
    for _, effect in ipairs((_G.MoonHubVividEffects or {}) or {}) do if effect == object then return true end end
    local parent = object
    while parent and parent ~= workspace do
        if parent:IsA("LayerCollector") or parent:IsA("GuiObject") or parent:IsA("GuiBase2d") then
            return true
        end
        local name = parent.Name or ""
        if name:match("^Crystal") or name:match("^Eclipse") or name:match("^ESP_")
            or name:match("^BloodHounds") or name:match("^Yout") or name:match("^Vision") then
            return true
        end
        parent = parent.Parent
    end
    return false
end

function AL2.applyAntiLagDerender(obj)
    pcall(function()
        if not AL2._alRunning then return end
        if AL2._alIsProtectedVisual(obj) then return end

        if obj:IsA("Terrain") then
            AL2._alChange(obj, "Decoration", false)
            AL2._alChange(obj, "WaterWaveSize", 0)
            AL2._alChange(obj, "WaterWaveSpeed", 0)
            AL2._alChange(obj, "WaterReflectance", 0)
            AL2._alChange(obj, "WaterTransparency", 1)
        end
        if obj:IsA("BasePart") then
            AL2._alChange(obj, "Material", Enum.Material.Plastic)
            AL2._alChange(obj, "MaterialVariant", "")
            AL2._alChange(obj, "Reflectance", 0)
            AL2._alChange(obj, "CastShadow", false)
            if obj:IsA("MeshPart") then
                AL2._alChange(obj, "TextureID", "")
                AL2._alChange(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
                AL2._alChange(obj, "DoubleSided", false)
            elseif obj:IsA("PartOperation") then
                AL2._alChange(obj, "RenderFidelity", Enum.RenderFidelity.Performance)
            end
        elseif obj:IsA("SpecialMesh") then
            AL2._alChange(obj, "TextureId", "")
        elseif obj:IsA("SurfaceAppearance") then
            AL2._alDetached[obj] = true
            AL2._alChange(obj, "Parent", nil)
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            AL2._alChange(obj, "Transparency", 1)
            AL2._alChange(obj, "Texture", "")
        elseif obj:IsA("ParticleEmitter") then
            AL2._alChange(obj, "Enabled", false)
            AL2._alChange(obj, "Rate", 0)
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Trail") then
            AL2._alChange(obj, "Enabled", false)
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke")
            or obj:IsA("Sparkles") or obj:IsA("Light") or obj:IsA("PostEffect")
            or obj:IsA("Clouds") then
            AL2._alChange(obj, "Enabled", false)
        elseif obj:IsA("Atmosphere") then
            AL2._alChange(obj, "Density", 0)
            AL2._alChange(obj, "Haze", 0)
            AL2._alChange(obj, "Glare", 0)
        elseif obj:IsA("Sky") then
            for _, face in ipairs({"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp","SunTextureId","MoonTextureId"}) do
                AL2._alChange(obj, face, "")
            end
            AL2._alChange(obj, "StarCount", 0)
            AL2._alChange(obj, "CelestialBodiesShown", false)
        elseif obj:IsA("Shirt") then
            AL2._alChange(obj, "ShirtTemplate", "")
        elseif obj:IsA("Pants") then
            AL2._alChange(obj, "PantsTemplate", "")
        elseif obj:IsA("ShirtGraphic") then
            AL2._alChange(obj, "Graphic", "")
        elseif obj:IsA("Animator") then
            if not AL2._alAnimators[obj] then
                local char = LP.Character
                if not (char and obj:IsDescendantOf(char)) then
                    AL2._alAnimators[obj] = true
                    local token = AL2._alGeneration
                    local ok, conn = pcall(function()
                        return obj.AnimationPlayed:Connect(function(track)
                            if not AL2._alRunning or AL2._alGeneration ~= token then return end
                            task.defer(function()
                                if AL2._alRunning and AL2._alGeneration == token then
                                    pcall(function() track:Stop(0) end)
                                end
                            end)
                        end)
                    end)
                    if ok then table.insert(AL2._alConns, conn) end
                    pcall(function()
                        for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
                            if track.IsPlaying then
                                AL2._alStoppedTracks[track] = {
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

function AL2.enable()
    if AL2._alRunning then return end
    AL2._alRunning = true
    AL2.enabled = true
    antiLagEnabled = true
    AL2._alGeneration = AL2._alGeneration + 1
    local token = AL2._alGeneration

    AL2._alSaveLighting()
    AL2._alApplyLowFlags()
    AL2._alApplyLowPermanentSettings()

    for _, delaySeconds in ipairs({2, 6, 12, 20}) do
        task.delay(delaySeconds, function()
            if AL2._alRunning and AL2._alGeneration == token then
                AL2._alApplyLowFlags()
            end
        end)
    end

    pcall(function() game:GetService("ReplicatedFirst"):RemoveDefaultLoadingScreen() end)

    table.insert(AL2._alConns, workspace.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if AL2._alRunning and AL2._alGeneration == token then
                pcall(AL2.applyAntiLagDerender, obj)
            end
        end)
    end))
    table.insert(AL2._alConns, Lighting.DescendantAdded:Connect(function(obj)
        task.defer(function()
            if AL2._alRunning and AL2._alGeneration == token then
                pcall(AL2.applyAntiLagDerender, obj)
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
            while #pending > 0 and shouldContinue() do
                local deadline = os.clock() + 0.0008
                local n = 0
                while #pending > 0 and n < 40 and os.clock() < deadline do
                    local obj = table.remove(pending)
                    pcall(apply, obj)
                    local ok, children = pcall(function() return obj:GetChildren() end)
                    if ok then for _, c in ipairs(children) do table.insert(pending, c) end end
                    n = n + 1
                end
                RunService.Heartbeat:Wait()
            end
        end)
    end

    walkBatched({workspace, Lighting}, AL2.applyAntiLagDerender, function()
        return AL2._alRunning and AL2._alGeneration == token
    end)
end

function AL2.disable()
    if not AL2._alRunning then
        AL2.enabled = false
        return
    end
    AL2._alRunning = false
    AL2.enabled = false
    -- only clear shared flag if no other anti-lag is active
    if not ((_G.MoonHubAntiLag1 and _G.MoonHubAntiLag1.enabled) or (_G.MoonHubAntiLag and _G.MoonHubAntiLag.enabled)) then
        antiLagEnabled = false
    end
    AL2._alGeneration = AL2._alGeneration + 1

    if AL2._alScanCancel then pcall(AL2._alScanCancel); AL2._alScanCancel = nil end

    for _, conn in ipairs(AL2._alConns) do pcall(function() conn:Disconnect() end) end
    AL2._alConns = {}

    for object, properties in pairs(AL2._alSaved) do
        for property, original in pairs(properties) do
            pcall(function() object[property] = original.value end)
        end
    end
    AL2._alSaved = setmetatable({}, { __mode = "k" })
    AL2._alDetached = {}
    AL2._alAnimators = setmetatable({}, { __mode = "k" })

    for track, state in pairs(AL2._alStoppedTracks) do
        pcall(function()
            if state.animator.Parent and not track.IsPlaying then
                track:Play(0, 1, state.speed)
                track.TimePosition = state.time
            end
        end)
    end
    AL2._alStoppedTracks = setmetatable({}, { __mode = "k" })

    if AL2._alLightOrig then
        pcall(function()
            Lighting.Brightness = AL2._alLightOrig.Brightness
            Lighting.ClockTime = AL2._alLightOrig.ClockTime
            Lighting.OutdoorAmbient = AL2._alLightOrig.OutdoorAmbient
            Lighting.Ambient = AL2._alLightOrig.Ambient
            Lighting.GlobalShadows = AL2._alLightOrig.GlobalShadows
            Lighting.EnvironmentDiffuseScale = AL2._alLightOrig.EnvironmentDiffuseScale
            Lighting.EnvironmentSpecularScale = AL2._alLightOrig.EnvironmentSpecularScale
            Lighting.FogStart = AL2._alLightOrig.FogStart
            Lighting.FogEnd = AL2._alLightOrig.FogEnd
        end)
    end
    pcall(function()
        if AL2._alWorldOrig.renderQuality ~= nil then settings().Rendering.QualityLevel = AL2._alWorldOrig.renderQuality end
        if AL2._alWorldOrig.savedQuality ~= nil then UserSettings():GetService("UserGameSettings").SavedQualityLevel = AL2._alWorldOrig.savedQuality end
        local terrain, state = AL2._alWorldOrig.terrainObject, AL2._alWorldOrig.terrain
        if terrain and terrain.Parent and state then
            for property, value in pairs(state) do terrain[property] = value end
        end
        local clouds = AL2._alWorldOrig.cloudsObject
        if clouds and clouds.Parent and AL2._alWorldOrig.cloudsEnabled ~= nil then clouds.Enabled = AL2._alWorldOrig.cloudsEnabled end
        for atmosphere, values in pairs(AL2._alWorldOrig.atmospheres or {}) do
            if atmosphere.Parent then for property, value in pairs(values) do atmosphere[property] = value end end
        end
    end)
    AL2._alWorldOrig = {}
    local env = (getgenv and getgenv()) or _G
    local setter = rawget(env, "setfflag") or rawget(_G, "set_fflag")
    if type(setter) == "function" then
        for name, value in pairs(AL2._alFlagOriginals) do pcall(setter, name, value) end
    end
    AL2._alFlagOriginals = {}
end

function AL2.isOn()
    return AL2.enabled == true or AL2._alRunning == true
end
end -- _hidden_AL2 module


-- Unified Anti Lag controller (Default / _hidden_AL1 / _hidden_AL2)
_G.MoonHubAntiLagMode = _G.MoonHubAntiLagMode or "Default"
_G.MoonHubAntiLagModes = { "Default", "_hidden_AL1", "_hidden_AL2" }

function _G.MoonHubAntiLagApply(on)
    on = on == true
    -- always stop all three first
    pcall(function()
        if _G.MoonHubAntiLag1 and _G.MoonHubAntiLag1.disable then _G.MoonHubAntiLag1.disable() end
    end)
    pcall(function()
        if _G.MoonHubAntiLag2 and _G.MoonHubAntiLag2.disable then _G.MoonHubAntiLag2.disable() end
    end)
    pcall(function()
        if type(disableAntiLag) == "function" then disableAntiLag() end
    end)
    pcall(function()
        if _G.MoonHubAntiLag and _G.MoonHubAntiLag.undo then _G.MoonHubAntiLag.undo() end
    end)
    antiLagEnabled = false
    if not on then
        if type(scheduleRivalHubSave) == "function" then pcall(scheduleRivalHubSave)
        elseif _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
        return
    end
    local mode = tostring(_G.MoonHubAntiLagMode or "Default")
    if mode == "_hidden_AL1" then
        if _G.MoonHubAntiLag1 then _G.MoonHubAntiLag1.enable() end
        antiLagEnabled = true
    elseif mode == "_hidden_AL2" then
        if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.enable() end
        antiLagEnabled = true
    else
        -- Default Moon / VX7 path
        if type(enableAntiLag) == "function" then
            enableAntiLag()
        elseif _G.MoonHubAntiLag and _G.MoonHubAntiLag.apply then
            _G.MoonHubAntiLag.apply()
        end
        antiLagEnabled = true
    end
    if type(scheduleRivalHubSave) == "function" then pcall(scheduleRivalHubSave)
    elseif _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
end


-- Anti Lag (ported from VX7)
--------------------------------------------------------------------
if type(_G.MoonHubAntiLag) == "table" and type(_G.MoonHubAntiLag.undo) == "function" then
    pcall(_G.MoonHubAntiLag.undo)
end
_G.MoonHubAntiLag = {
    enabled = false,
    connections = {},
    loop = nil,
    whitelist = {},
    mapWhitelist = {},
}

function _G.MoonHubAntiLag.isProtected(instance)
    if not instance then return true end
    local character = localPlayer.Character
    if character and (instance == character or instance:IsDescendantOf(character)) then return true end
    local backpack = localPlayer:FindFirstChild("Backpack")
    if backpack and (instance == backpack or instance:IsDescendantOf(backpack)) then return true end
    local ok, result = pcall(function()
        local parent = instance
        while parent and parent ~= workspace and parent ~= game do
            if parent:GetAttribute("VX7ESP") == true
                or parent:GetAttribute("VX7GhostBody") == true
                or parent:GetAttribute("VX7AntiTPBatProxy") == true
                or (type(parent.Name) == "string" and parent.Name:match("^VX7"))
                or (parent:IsA("BasePart") and type(parent.Name) == "string" and parent.Name:match("^Sentry_%d+$")) then
                return true
            end
            parent = parent.Parent
        end
        return false
    end)
    if ok and result then return true end
    local movingAnimals = workspace:FindFirstChild("RenderedMovingAnimals")
    if movingAnimals and (instance == movingAnimals or instance:IsDescendantOf(movingAnimals)) then return true end
    ok, result = pcall(function()
        local parent = instance
        while parent and parent ~= workspace and parent ~= game do
            if parent:FindFirstChildOfClass("Humanoid") then return true end
            if parent:IsA("Model") and parent:FindFirstChildOfClass("AnimationController") then return true end
            parent = parent.Parent
        end
        return false
    end)
    if ok and result then return true end
    ok, result = pcall(function()
        local root = character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso"))
        if not root then return false end
        if instance:IsA("Model") then
            local part = instance.PrimaryPart or instance:FindFirstChildWhichIsA("BasePart")
            if part and (root.Position - part.Position).Magnitude <= 10 then return true end
        end
        return false
    end)
    return ok and result == true
end

function _G.MoonHubAntiLag.add(set, instance)
    if instance then set[instance] = true end
end

function _G.MoonHubAntiLag.findPath(...)
    local current = workspace
    for _, name in ipairs({...}) do
        current = current and current:FindFirstChild(name)
        if not current then return nil end
    end
    return current
end

function _G.MoonHubAntiLag.rebuildWhitelist()
    local A = _G.MoonHubAntiLag
    table.clear(A.whitelist)
    table.clear(A.mapWhitelist)
    _G.MoonHubAntiLag.add(A.whitelist, workspace:FindFirstChild("Camera"))
    _G.MoonHubAntiLag.add(A.whitelist, workspace:FindFirstChild("Terrain"))
    _G.MoonHubAntiLag.add(A.whitelist, workspace:FindFirstChild("Debris"))
    _G.MoonHubAntiLag.add(A.whitelist, workspace:FindFirstChild("Plots"))
    _G.MoonHubAntiLag.add(A.whitelist, workspace:FindFirstChild("RenderedMovingAnimals"))
    _G.MoonHubAntiLag.add(A.whitelist, _G.MoonHubAntiLag.findPath("Map"))
    _G.MoonHubAntiLag.add(A.mapWhitelist, _G.MoonHubAntiLag.findPath("Map", "WallModels"))
    _G.MoonHubAntiLag.add(A.mapWhitelist, _G.MoonHubAntiLag.findPath("Map", "__StreamCheck_DontDelete"))
    _G.MoonHubAntiLag.add(A.mapWhitelist, _G.MoonHubAntiLag.findPath("Map", "Carpet"))
    _G.MoonHubAntiLag.add(A.mapWhitelist, _G.MoonHubAntiLag.findPath("Map", "Ground"))
    _G.MoonHubAntiLag.add(A.mapWhitelist, _G.MoonHubAntiLag.findPath("Map", "Ground_Left"))
    _G.MoonHubAntiLag.add(A.mapWhitelist, _G.MoonHubAntiLag.findPath("Map", "Ground_Right"))
end

function _G.MoonHubAntiLag.isUUID(name)
    return type(name) == "string" and name:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
end

function _G.MoonHubAntiLag.removeAnimControllers()
    local A = _G.MoonHubAntiLag
    for index, descendant in ipairs(workspace:GetDescendants()) do
        if not A.enabled then return end
        if not A.isProtected(descendant) and descendant:IsA("AnimationController") then
            pcall(function() descendant:Destroy() end)
        end
        if index % 50 == 0 then RunService.Heartbeat:Wait() end
    end
end

function _G.MoonHubAntiLag.removeVisuals()
    local A = _G.MoonHubAntiLag
    -- Soft pass: never freeze the client on enable
    local list = {}
    pcall(function()
        for _, d in ipairs(workspace:GetDescendants()) do
            table.insert(list, d)
            if #list % 120 == 0 then RunService.Heartbeat:Wait() end
            if not A.enabled then return end
        end
    end)
    for index, descendant in ipairs(list) do
        if not A.enabled then return end
        if index % 25 == 0 then RunService.Heartbeat:Wait() end
        if not A.isProtected(descendant) then
            pcall(function()
                if descendant:IsA("AnimationController") then
                    descendant:Destroy()
                elseif descendant:IsA("Texture") or descendant:IsA("Decal") or descendant:IsA("SurfaceAppearance") then
                    descendant:Destroy()
                elseif descendant:IsA("SpecialMesh") then
                    descendant.TextureId = ""
                elseif descendant:IsA("MeshPart") then
                    descendant.TextureID = ""
                    descendant.CastShadow = false
                elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam")
                    or descendant:IsA("Fire") or descendant:IsA("Smoke") or descendant:IsA("Sparkles")
                    or descendant:IsA("Highlight") or descendant:IsA("Explosion") or descendant:IsA("PointLight")
                    or descendant:IsA("SpotLight") or descendant:IsA("SurfaceLight") then
                    descendant:Destroy()
                elseif descendant:IsA("BasePart") then
                    descendant.CastShadow = false
                    descendant.Material = Enum.Material.Plastic
                    descendant.MaterialVariant = ""
                    descendant.Reflectance = 0
                end
            end)
        end
    end
end

function _G.MoonHubAntiLag.hasSound(instance)
    if instance:IsA("Sound") or instance:IsA("SoundGroup") then return true end
    return instance:FindFirstChildOfClass("Sound", true) ~= nil
        or instance:FindFirstChildOfClass("SoundGroup", true) ~= nil
end

function _G.MoonHubAntiLag.cleanMap()
    local A = _G.MoonHubAntiLag
    local map = workspace:FindFirstChild("Map")
    if not map then return end
    local kids = map:GetChildren()
    for i, child in ipairs(kids) do
        if not A.enabled then return end
        if not A.mapWhitelist[child] and not A.hasSound(child) and not A.isProtected(child) then
            pcall(function() child:Destroy() end)
        end
        if i % 5 == 0 then RunService.Heartbeat:Wait() end
    end
end

function _G.MoonHubAntiLag.cleanWorkspace()
    local A = _G.MoonHubAntiLag
    A.rebuildWhitelist()
    local kids = workspace:GetChildren()
    for i, child in ipairs(kids) do
        if not A.enabled then return end
        if not A.whitelist[child] and not A.isUUID(child.Name)
            and not Players:FindFirstChild(child.Name) and not A.isProtected(child) and not A.hasSound(child) then
            pcall(function() child:Destroy() end)
        end
        if i % 4 == 0 then RunService.Heartbeat:Wait() end
    end
    A.cleanMap()
end

function _G.MoonHubAntiLag.cleanLighting()
    for _, child in ipairs(game:GetService("Lighting"):GetChildren()) do
        if not child:IsA("Sky") and not child:IsA("Atmosphere") and not child:IsA("Clouds") and child:IsA("PostEffect") then
            pcall(function() child:Destroy() end)
        end
    end
end

function _G.MoonHubAntiLag.apply()
    local A = _G.MoonHubAntiLag
    if A.enabled then return end
    A.enabled = true
    _G.MoonHubAntiLagEnabled = true
    task.spawn(function()
        -- Old-style fast path: high-impact cleanup first (soft yields inside clean*)
        pcall(A.cleanWorkspace)
        if not A.enabled then return end
        pcall(A.cleanLighting)
        if not A.enabled then return end
        for _, connection in ipairs(A.connections) do pcall(function() connection:Disconnect() end) end
        A.connections = {}
        table.insert(A.connections, workspace.DescendantAdded:Connect(function(descendant)
            if not A.enabled or A.isProtected(descendant) then return end
            task.defer(function()
                if not A.enabled or A.isProtected(descendant) then return end
                pcall(function()
                    if descendant:IsA("Texture") or descendant:IsA("Decal") or descendant:IsA("SurfaceAppearance")
                        or descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam")
                        or descendant:IsA("Fire") or descendant:IsA("Smoke") or descendant:IsA("Sparkles")
                        or descendant:IsA("Highlight") or descendant:IsA("AnimationController") then
                        descendant:Destroy()
                    end
                end)
            end)
        end))
        table.insert(A.connections, game:GetService("Lighting").DescendantAdded:Connect(function(descendant)
            if not A.enabled or descendant:IsA("Sky") or descendant:IsA("Atmosphere") or descendant:IsA("Clouds") then return end
            if descendant:IsA("PostEffect") then pcall(function() descendant:Destroy() end) end
        end))
        local materialService = game:GetService("MaterialService")
        table.insert(A.connections, materialService.DescendantAdded:Connect(function(descendant)
            if not A.enabled or A.isProtected(descendant) then return end
            pcall(function() descendant:Destroy() end)
        end))
        if A.loop then pcall(task.cancel, A.loop) end
        task.spawn(function()
            -- one combined heavy pass (anim controllers + visuals)
            pcall(A.removeVisuals)
        end)
        A.loop = task.spawn(function()
            while A.enabled do
                task.wait(2)
                if A.enabled then
                    pcall(A.cleanWorkspace)
                    pcall(A.cleanLighting)
                end
            end
        end)
    end)
end

function _G.MoonHubAntiLag.undo()
    local A = _G.MoonHubAntiLag
    A.enabled = false
    _G.MoonHubAntiLagEnabled = false
    for _, connection in ipairs(A.connections) do pcall(function() connection:Disconnect() end) end
    A.connections = {}
    if A.loop then pcall(task.cancel, A.loop); A.loop = nil end
    -- VX7 behavior: disabling stops future cleanup; deleted items/materials are not restored.
end

createSection(visual, "Performance")
-- Anti Lag / _hidden_AL1 / _hidden_AL2: only ONE can be ON. Must turn the active one OFF before enabling another.
do
    local _alGuard = false -- prevent re-entry from visual setters

    local function isMainRunning()
        return (_G.MoonHubAntiLag and _G.MoonHubAntiLag.enabled == true) or false
    end
    local function isAL1Running()
        return (_G.MoonHubAntiLag1 and _G.MoonHubAntiLag1.enabled == true) or false
    end
    local function isAL2Running()
        return (_G.MoonHubAntiLag2 and (_G.MoonHubAntiLag2.enabled == true or _G.MoonHubAntiLag2._alRunning == true)) or false
    end
    local function anyOtherRunning(except)
        if except ~= "main" and isMainRunning() then return true end
        if except ~= "al1" and isAL1Running() then return true end
        if except ~= "al2" and isAL2Running() then return true end
        return false
    end
    local function anyRunning()
        return isMainRunning() or isAL1Running() or isAL2Running()
    end
    local function flushSave()
        if type(scheduleRivalHubSave) == "function" then pcall(scheduleRivalHubSave)
        elseif _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
        if _G.MoonSave and _G.MoonSave.saveNow then pcall(_G.MoonSave.saveNow, true) end
    end
    local function stopAllExcept(keep)
        if keep ~= "main" then
            pcall(function()
                if _G.MoonHubAntiLag and _G.MoonHubAntiLag.undo then _G.MoonHubAntiLag.undo() end
                if type(disableAntiLag) == "function" then disableAntiLag() end
            end)
        end
        if keep ~= "al1" then
            pcall(function() if _G.MoonHubAntiLag1 then _G.MoonHubAntiLag1.disable() end end)
    pcall(function() if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.disable() end end)
        end
        if keep ~= "al2" then
            pcall(function() if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.disable() end end)
        end
    end

    _G.MoonHubAntiLagVisual = mkToggle(visual, "Anti Lag", function(on)
        if _alGuard then return end
        if on then
            if anyOtherRunning("main") then
                _alGuard = true
                if _G.MoonHubAntiLagVisual then pcall(_G.MoonHubAntiLagVisual, false) end
                _alGuard = false
                return
            end
            _G.MoonHubAntiLagMode = "Default"
            stopAllExcept("main")
            pcall(function()
                if _G.MoonHubAntiLag and _G.MoonHubAntiLag.apply then
                    _G.MoonHubAntiLag.apply()
                elseif type(enableAntiLag) == "function" then
                    enableAntiLag()
                end
            end)
            antiLagEnabled = true
        else
            pcall(function()
                if _G.MoonHubAntiLag and _G.MoonHubAntiLag.undo then _G.MoonHubAntiLag.undo() end
                if type(disableAntiLag) == "function" then disableAntiLag() end
            end)
            antiLagEnabled = anyRunning()
        end
        flushSave()
    end)
    if _G.MoonHubAntiLagVisual then _G.MoonHubAntiLagVisual(false) end

    -- VEXA Ultra Anti Lag (stronger visual cleanup)
    _G.VexaUltraAntiLag = false
    _G.MoonHubUltraAntiLagVisual = mkToggle(visual, "Ultra Anti Lag", function(on)
        _G.VexaUltraAntiLag = on == true
        pcall(function()
            local Lighting = game:GetService("Lighting")
            if on then
                -- enable base anti lag too
                stopAllExcept("main")
                if _G.MoonHubAntiLag and _G.MoonHubAntiLag.apply then
                    _G.MoonHubAntiLag.apply()
                elseif type(enableAntiLag) == "function" then
                    enableAntiLag()
                end
                antiLagEnabled = true
                if _G.MoonHubAntiLagVisual then pcall(_G.MoonHubAntiLagVisual, true) end
                -- extra ultra cleanup
                for _, fx in ipairs(Lighting:GetChildren()) do
                    if fx:IsA("BloomEffect") or fx:IsA("BlurEffect") or fx:IsA("SunRaysEffect")
                        or fx:IsA("DepthOfFieldEffect") or fx:IsA("ColorCorrectionEffect") then
                        fx.Enabled = false
                    end
                end
                pcall(function() Lighting.GlobalShadows = false end)
                pcall(function() Lighting.EnvironmentDiffuseScale = 0 end)
                pcall(function() Lighting.EnvironmentSpecularScale = 0 end)
                pcall(function()
                    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
                end)
            else
                -- leave base anti lag as user left it; only clear ultra flag
            end
        end)
        flushSave()
    end)

    -- Anti Lag 1/2 UI removed from Visual
    _G.MoonHubAntiLag1Visual = function() end
    _G.MoonHubAntiLag2Visual = function() end
end

-- Early apply from save (only one anti-lag) — old fast activation
pcall(function()
    local MS = _G.MoonSave
    if not (MS and MS.get) then return end
    local al2 = MS.get("T:_hidden_AL2") == true
    local al1 = MS.get("T:_hidden_AL1") == true
    local al  = MS.get("T:Anti Lag") == true

    if al2 then
        _G.MoonHubAntiLagMode = "_hidden_AL2"
        if _G.MoonHubAntiLag2Visual then pcall(_G.MoonHubAntiLag2Visual, true) end
        antiLagEnabled = true
        task.defer(function()
            if _G.MoonHubAntiLagMode == "_hidden_AL2" and _G.MoonHubAntiLag2 then
                pcall(function() _G.MoonHubAntiLag2.enable() end)
            end
        end)
    elseif al1 then
        _G.MoonHubAntiLagMode = "_hidden_AL1"
        if _G.MoonHubAntiLag1Visual then pcall(_G.MoonHubAntiLag1Visual, true) end
        antiLagEnabled = true
        task.defer(function()
            if _G.MoonHubAntiLagMode == "_hidden_AL1" and _G.MoonHubAntiLag1 then
                pcall(function() _G.MoonHubAntiLag1.enable() end)
            end
        end)
    elseif al then
        _G.MoonHubAntiLagMode = "Default"
        if _G.MoonHubAntiLagVisual then pcall(_G.MoonHubAntiLagVisual, true) end
        antiLagEnabled = true
        task.defer(function()
            if _G.MoonHubAntiLagMode == "Default" then
                pcall(function()
                    if _G.MoonHubAntiLag and _G.MoonHubAntiLag.apply then
                        _G.MoonHubAntiLag.apply()
                    elseif type(enableAntiLag) == "function" then
                        enableAntiLag()
                    end
                end)
            end
        end)
    else
        _G.MoonHubAntiLagMode = "Default"
        pcall(function() if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.disable() end end)
        pcall(function() if _G.MoonHubAntiLag1 then _G.MoonHubAntiLag1.disable() end end)
    pcall(function() if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.disable() end end)
        pcall(function() if _G.MoonHubAntiLag and _G.MoonHubAntiLag.undo then _G.MoonHubAntiLag.undo() end end)
        antiLagEnabled = false
    end
end)
do
local vx7SetPotatoGraphics
_G.MoonHubPotatoGraphicsVisual = function() end -- Potato Graphics removed from menu


--------------------------------------------------------------------
-- Player Anim (VX7 walking packs; cyclic arrow carousel)
--------------------------------------------------------------------
local VX7PlayerAnimModes, VX7PlayerAnimPacks =
	{
		"Unwalk",
		"Pack1",
		"Pack2",
		"Pack3",
		"Pack4",
		"Pack5",
	}, {
		-- 5 packs only (from Ambitious): idle1, idle2, walk, run, jump, fall, climb, swim, swimidle
		Pack1 = { 619542203, 619542203, 619544080, 619543231, 619542888, 619541867, 619542203, 619542203, 619542203 },
		Pack2 = { 754637456, 754637456, 754636298, 754635032, 754637084, 754636589, 754637456, 754637456, 754637456 },
		Pack3 = { 1113742618, 1113742618, 1113741192, 1113740510, 1113742359, 1113742092, 1113742618, 1113742618, 1113742618 },
		Pack4 = { 126354114956642, 126354114956642, 106810508343012, 124765145869332, 115715495289805, 93993406355955, 126354114956642, 126354114956642, 126354114956642 },
		Pack5 = { 619535834, 619535834, 619537468, 619536621, 619536283, 619535616, 619535834, 619535834, 619535834 },
	}


local function normalizeVX7PlayerAnimMode(mode)
    mode = tostring(mode or "")
    if mode == "Pack 1" or mode == "Pack1" then return "Pack1" end
    if mode == "Pack 2" or mode == "Pack2" then return "Pack2" end
    if mode == "Pack 3" or mode == "Pack3" then return "Pack3" end
    if mode == "Pack 4" or mode == "Pack4" then return "Pack4" end
    if mode == "Pack 5" or mode == "Pack5" then return "Pack5" end
    for _, choice in ipairs(VX7PlayerAnimModes) do
        if choice == mode then return mode end
    end
    return "Unwalk"
end

local VX7PlayerAnim = {
    enabled = false,
    mode = "Unwalk",
    unwalkConnection = nil,
    packConnections = {},
    characterConnection = nil,
    savedCharacter = nil,
    savedIds = nil,
    applying = false,
    refreshQueued = false,
}
local VX7AnimSlots = {"idle1", "idle2", "walk", "run", "jump", "fall", "climb", "swim", "swimidle"}

local function vx7GetAnimateObjects(animate)
    if not animate then return nil end
    local function child(parent, name, objectName)
        local folder = parent and parent:FindFirstChild(name)
        local object = folder and folder:FindFirstChild(objectName)
        if object and object:IsA("Animation") then return object end
        return nil
    end
    return {
        idle1 = child(animate, "idle", "Animation1"),
        idle2 = child(animate, "idle", "Animation2"),
        walk = child(animate, "walk", "WalkAnim"),
        run = child(animate, "run", "RunAnim"),
        jump = child(animate, "jump", "JumpAnim"),
        fall = child(animate, "fall", "FallAnim"),
        climb = child(animate, "climb", "ClimbAnim"),
        swim = child(animate, "swim", "Swim"),
        swimidle = child(animate, "swimidle", "SwimIdle"),
    }
end

local function vx7DisconnectPackConnections()
    for _, connection in ipairs(VX7PlayerAnim.packConnections) do pcall(function() connection:Disconnect() end) end
    VX7PlayerAnim.packConnections = {}
end

local function vx7CaptureDefaults(character)
    if VX7PlayerAnim.savedCharacter == character and VX7PlayerAnim.savedIds then return end
    local objects = vx7GetAnimateObjects(character and character:FindFirstChild("Animate"))
    if not objects then return end
    VX7PlayerAnim.savedCharacter = character
    VX7PlayerAnim.savedIds = {}
    for _, slot in ipairs(VX7AnimSlots) do
        local animation = objects[slot]
        VX7PlayerAnim.savedIds[slot] = animation and animation.AnimationId or nil
    end
end

local function vx7StopCharacterTracks(character)
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do pcall(function() track:Stop(0) end) end
end

local function vx7RestartAnimate(animate)
    if not animate then return end
    pcall(function() animate.Disabled = true; task.wait(); animate.Disabled = false end)
end

local function vx7RestorePlayerAnimPack(character)
    vx7DisconnectPackConnections()
    character = character or VX7PlayerAnim.savedCharacter or localPlayer.Character
    if not (VX7PlayerAnim.savedIds and character and VX7PlayerAnim.savedCharacter == character) then return end
    local animate = character:FindFirstChild("Animate")
    local objects = vx7GetAnimateObjects(animate)
    if not objects then return end
    VX7PlayerAnim.applying = true
    for _, slot in ipairs(VX7AnimSlots) do
        local animation = objects[slot]
        local originalId = VX7PlayerAnim.savedIds[slot]
        if animation and originalId then pcall(function() animation.AnimationId = originalId end) end
    end
    vx7StopCharacterTracks(character)
    vx7RestartAnimate(animate)
    VX7PlayerAnim.applying = false
    VX7PlayerAnim.savedCharacter = nil
    VX7PlayerAnim.savedIds = nil
end

local function vx7ApplyPlayerAnimPack(character)
    if not VX7PlayerAnim.enabled or VX7PlayerAnim.mode == "Unwalk" then return end
    character = character or localPlayer.Character
    local pack = VX7PlayerAnimPacks[normalizeVX7PlayerAnimMode(VX7PlayerAnim.mode)]
    local animate = character and character:FindFirstChild("Animate")
    local objects = vx7GetAnimateObjects(animate)
    if not (pack and objects) then return end
    vx7CaptureDefaults(character)
    if not VX7PlayerAnim.savedIds then return end
    vx7DisconnectPackConnections()
    VX7PlayerAnim.applying = true
    for index, slot in ipairs(VX7AnimSlots) do
        local animation = objects[slot]
        local assetId = pack[index]
        if animation and assetId then
            pcall(function() animation.AnimationId = "rbxassetid://" .. tostring(assetId) end)
        end
    end
    vx7StopCharacterTracks(character)
    vx7RestartAnimate(animate)
    VX7PlayerAnim.applying = false

    for _, slot in ipairs(VX7AnimSlots) do
        local animation = objects[slot]
        if animation then
            table.insert(VX7PlayerAnim.packConnections, animation:GetPropertyChangedSignal("AnimationId"):Connect(function()
                if VX7PlayerAnim.applying or not VX7PlayerAnim.enabled or VX7PlayerAnim.refreshQueued then return end
                VX7PlayerAnim.refreshQueued = true
                task.defer(function()
                    VX7PlayerAnim.refreshQueued = false
                    if VX7PlayerAnim.enabled and VX7PlayerAnim.mode ~= "Unwalk" then
                        VX7PlayerAnim.applying = true
                        vx7ApplyPlayerAnimPack(character)
                        VX7PlayerAnim.applying = false
                    end
                end)
            end))
        end
    end
    table.insert(VX7PlayerAnim.packConnections, character.ChildAdded:Connect(function(child)
        if child.Name == "Animate" and VX7PlayerAnim.enabled and VX7PlayerAnim.mode ~= "Unwalk" then
            task.delay(0.08, function()
                if VX7PlayerAnim.enabled and VX7PlayerAnim.mode ~= "Unwalk" then
                    VX7PlayerAnim.savedCharacter = nil
                    VX7PlayerAnim.savedIds = nil
                    vx7ApplyPlayerAnimPack(character)
                end
            end)
        end
    end))
end

local function vx7SetUnwalk(enabled)
    enabled = enabled == true
    if VX7PlayerAnim.unwalkConnection then
        pcall(function() VX7PlayerAnim.unwalkConnection:Disconnect() end)
        VX7PlayerAnim.unwalkConnection = nil
    end
    local character = localPlayer.Character
    if not enabled then
        if VX7PlayerAnim.mode == "Unwalk" or not VX7PlayerAnim.enabled then
            vx7RestorePlayerAnimPack(character)
        end
        return
    end
    local animate = character and character:FindFirstChild("Animate")
    local objects = vx7GetAnimateObjects(animate)
    if not objects then return end
    vx7CaptureDefaults(character)
    local ids = VX7PlayerAnim.savedIds
    local idle = ids and (ids.idle1 or ids.idle2)
    if not idle then return end
    VX7PlayerAnim.applying = true
    for _, slot in ipairs({"walk", "run"}) do
        local animation = objects[slot]
        if animation then pcall(function() animation.AnimationId = idle end) end
    end
    vx7StopCharacterTracks(character)
    vx7RestartAnimate(animate)
    VX7PlayerAnim.applying = false
end

local function vx7ApplySelectedMode()
    if not VX7PlayerAnim.enabled then return end
    if VX7PlayerAnim.mode == "Unwalk" then
        vx7SetUnwalk(true)
    else
        vx7SetUnwalk(false)
        vx7ApplyPlayerAnimPack(localPlayer.Character)
    end
end

local function vx7SetPlayerAnimEnabled(enabled)
    VX7PlayerAnim.enabled = enabled == true
    if VX7PlayerAnim.enabled then
        pcall(function()
            if _G.VexaSetAnimPack then _G.VexaSetAnimPack(VX7PlayerAnim.mode) end
        end)
        local m = VX7PlayerAnim.mode
        if m ~= "Pack1" and m ~= "Pack2" and m ~= "Pack3" and m ~= "Pack4" and m ~= "Pack5" then
            vx7ApplySelectedMode()
        end
    else
        pcall(function()
            if _G.VexaSetAnimPack then _G.VexaSetAnimPack("Off") end
        end)
        vx7DisconnectPackConnections()
        vx7RestorePlayerAnimPack(localPlayer.Character)
        vx7SetUnwalk(false)
    end
end

local function vx7SetPlayerAnimMode(mode)
    VX7PlayerAnim.mode = normalizeVX7PlayerAnimMode(mode)
    local m = VX7PlayerAnim.mode
    local isVexaPack = (m == "Pack1" or m == "Pack2" or m == "Pack3" or m == "Pack4" or m == "Pack5")
    if VX7PlayerAnim.enabled then
        vx7DisconnectPackConnections()
        if not isVexaPack then
            vx7RestorePlayerAnimPack(localPlayer.Character)
            vx7SetUnwalk(false)
            vx7ApplySelectedMode()
        else
            vx7SetUnwalk(false)
            -- Ambitious-style tracks (real walk) — do NOT restore default Animate over them
            pcall(function()
                if _G.VexaSetAnimPack then _G.VexaSetAnimPack(m) end
            end)
        end
    else
        pcall(function()
            if _G.VexaSetAnimPack then _G.VexaSetAnimPack("Off") end
        end)
    end
end

VX7PlayerAnim.characterConnection = localPlayer.CharacterAdded:Connect(function(character)
    if not VX7PlayerAnim.enabled then
        VX7PlayerAnim.savedCharacter = nil
        VX7PlayerAnim.savedIds = nil
        return
    end
    if VX7PlayerAnim.mode == "Unwalk" then
        task.delay(0.15, function()
            if VX7PlayerAnim.enabled and VX7PlayerAnim.mode == "Unwalk" then vx7SetUnwalk(true) end
        end)
    else
        if not character:WaitForChild("Animate", 5) then return end
        VX7PlayerAnim.savedCharacter = nil
        VX7PlayerAnim.savedIds = nil
        task.wait(0.2)
        if VX7PlayerAnim.enabled and VX7PlayerAnim.mode ~= "Unwalk" then vx7ApplyPlayerAnimPack(character) end
    end
end)

_G.MoonHubAnimationCleanup = function()
    VX7PlayerAnim.enabled = false
    vx7DisconnectPackConnections()
    vx7RestorePlayerAnimPack(localPlayer.Character)
    vx7SetUnwalk(false)
    if VX7PlayerAnim.characterConnection then
        pcall(function() VX7PlayerAnim.characterConnection:Disconnect() end)
        VX7PlayerAnim.characterConnection = nil
    end
end
_G.MoonHubSetPlayerAnimEnabled = vx7SetPlayerAnimEnabled
_G.MoonHubSetPlayerAnimMode = vx7SetPlayerAnimMode

createSection(visual, "Animation Pack")

do
    local store = {}
    function store.save() end
    function store.load() return nil end
    _G.MoonHubPlayerAnimStore = store
end

_G.MoonHubPlayerAnimVisual = mkToggle(visual, "Player Anim", function(on)
    vx7SetPlayerAnimEnabled(on)
end)
_G.MoonHubPlayerAnimVisual(false)
local vx7ModeRow = createRow(visual, 38)
mkLabel(vx7ModeRow, "Player Anim Mode", 0.36)
local vx7ModeSelector = Instance.new("Frame", vx7ModeRow)
vx7ModeSelector.Size = UDim2.new(0, 166, 0, 28)
vx7ModeSelector.Position = UDim2.new(0.40, 0, 0.5, -14)
vx7ModeSelector.BackgroundColor3 = color5
vx7ModeSelector.BackgroundTransparency = 0.18
vx7ModeSelector.BorderSizePixel = 0
vx7ModeSelector.ZIndex = 8
Instance.new("UICorner", vx7ModeSelector).CornerRadius = UDim.new(0, 9)
local vx7ModeStroke = Instance.new("UIStroke", vx7ModeSelector)
vx7ModeStroke.Color = color3
vx7ModeStroke.Transparency = 0.55
local vx7ModeLabel = Instance.new("TextLabel", vx7ModeSelector)
vx7ModeLabel.Size = UDim2.new(1, -60, 1, 0)
vx7ModeLabel.Position = UDim2.new(0, 30, 0, 0)
vx7ModeLabel.BackgroundTransparency = 1
vx7ModeLabel.Text = VX7PlayerAnim.mode
vx7ModeLabel.TextColor3 = color4
vx7ModeLabel.Font = Enum.Font.GothamBold
vx7ModeLabel.TextSize = 9
vx7ModeLabel.TextTruncate = Enum.TextTruncate.AtEnd
vx7ModeLabel.TextXAlignment = Enum.TextXAlignment.Center
vx7ModeLabel.ZIndex = 9
local function makeVX7ModeArrow(text, direction)
    local button = Instance.new("TextButton", vx7ModeSelector)
    button.Size = UDim2.new(0, 30, 1, 0)
    button.Position = direction < 0 and UDim2.new(0, 0, 0, 0) or UDim2.new(1, -30, 0, 0)
    button.BackgroundTransparency = 1
    button.Text = text
    button.TextColor3 = color4
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.AutoButtonColor = false
    button.ZIndex = 10
    button.MouseButton1Click:Connect(function()
        local index = table.find(VX7PlayerAnimModes, VX7PlayerAnim.mode) or 1
        index = (index - 1 + direction) % #VX7PlayerAnimModes + 1
        local mode = VX7PlayerAnimModes[index]
        vx7ModeLabel.Text = mode
        TweenService:Create(vx7ModeStroke, TweenInfo.new(0.12), {Color = getThemeColor(), Transparency = 0.2}):Play()
        vx7SetPlayerAnimMode(mode)
        MoonPersistence.Values["Player Anim Mode"] = mode
        
    end)
    return button
end
makeVX7ModeArrow("<", -1)
makeVX7ModeArrow(">", 1)
MoonPersistence.Values["Player Anim Mode"] = VX7PlayerAnim.mode

-- Factory-reset hook: Player Anim mode back to the default ("Unwalk") and saved file rewritten.
_G.MoonHubResetPlayerAnim = function()
    pcall(vx7SetPlayerAnimEnabled, false)
    VX7PlayerAnim.mode = "Unwalk"
    pcall(vx7SetPlayerAnimMode, "Unwalk")
    VX7PlayerAnim.mode = "Unwalk"
    vx7ModeLabel.Text = "Unwalk"
    MoonPersistence.Values["Player Anim Mode"] = "Unwalk"
    
end

-- Restore from the dedicated file first (before anything can overwrite it with defaults).
do
local vx7SavedAnim = _G.MoonHubPlayerAnimStore and _G.MoonHubPlayerAnimStore.load() or nil
if vx7SavedAnim and type(vx7SavedAnim.mode) == "string" and table.find(VX7PlayerAnimModes, vx7SavedAnim.mode) then
    VX7PlayerAnim.mode = vx7SavedAnim.mode
    vx7ModeLabel.Text = vx7SavedAnim.mode
    MoonPersistence.Values["Player Anim Mode"] = vx7SavedAnim.mode
end

MoonPersistence.ValueSetters["Player Anim Mode"] = function(value)
    -- while the global restore runs, the dedicated file wins over the generic config
    if _G._MoonHubRestoreDone ~= true and vx7SavedAnim and type(vx7SavedAnim.mode) == "string" then
        value = vx7SavedAnim.mode
    end
    if table.find(VX7PlayerAnimModes, value) then
        VX7PlayerAnim.mode = value
        vx7ModeLabel.Text = value
        MoonPersistence.Values["Player Anim Mode"] = value
        vx7SetPlayerAnimMode(value)
    end
end
if _G.MoonSave then
    _G.MoonSave.register("V:Player Anim Mode", function() return VX7PlayerAnim.mode end, function(v)
        if type(v) == "string" and table.find(VX7PlayerAnimModes, v) then
            VX7PlayerAnim.mode = v
            vx7ModeLabel.Text = v
            MoonPersistence.Values["Player Anim Mode"] = v
            pcall(vx7SetPlayerAnimMode, v)
        end
    end, 20)
end

do
    local origToggleSetter = MoonPersistence.ToggleSetters["Player Anim"]
    MoonPersistence.ToggleSetters["Player Anim"] = function(value)
        if _G._MoonHubRestoreDone ~= true and vx7SavedAnim and type(vx7SavedAnim.enabled) == "boolean" then
            value = vx7SavedAnim.enabled
        end
        if origToggleSetter then origToggleSetter(value == true) end
    end
    -- apply the saved ON/OFF state right away as well
    if vx7SavedAnim and vx7SavedAnim.enabled == true and origToggleSetter then
        pcall(origToggleSetter, true)
    end
end
end

--------------------------------------------------------------------
--------------------------------------------------------------------
-- VX7 Visuals / ESP (ported from the supplied VX7 reference)
--------------------------------------------------------------------
if type(_G.MoonHubVX7VisualCleanup) == "function" then
    pcall(_G.MoonHubVX7VisualCleanup)
end

local VX7VisualState = {
    SkyEnabled = false,
    SkyMode = "Cyber",
    FovEnabled = false,
    FovValue = 80,
    StretchEnabled = false,
    StretchFov = 100,
    EspPlayerEnabled = false,
    EspLinesEnabled = false,
    EspLineOrigin = "Below",
}

local function vx7NewTextButton(parent, text, size, position, zIndex)
    local button = Instance.new("TextButton", parent)
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = color5
    button.BackgroundTransparency = 0.28
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = color4
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.AutoButtonColor = false
    button.ZIndex = zIndex or 9
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
    local stroke = Instance.new("UIStroke", button)
    stroke.Color = color3
    stroke.Transparency = 0.35
    return button
end

local function vx7MakeToggleRow(parent, text, expandable, callback)
    local row = createRow(parent, 40)
    local label = mkLabel(row, text, 0.58)
    local offset = 10
    if expandable then
        local expander = vx7NewTextButton(row, "⌄", UDim2.fromOffset(25, 25), UDim2.new(0, 6, 0.5, -12), 9)
        expander.TextSize = 14
        label.Position = UDim2.new(0, 39, 0, 0)
        label.Size = UDim2.new(0.52, 0, 1, 0)
        offset = 44
    end
    local pill, dot = mkPill(row, offset)
    local enabled = false
    local function set(value, silent)
        enabled = value == true
        animPill(pill, dot, enabled)
        MoonPersistence.ToggleStates[text] = enabled
        if not silent and callback then pcall(callback, enabled) end
    end
    MoonPersistence.ToggleSetters[text] = function(value) set(value == true, false) end
    if _G.MoonSave then
        _G.MoonSave.register("T:" .. text, function() return enabled end, function(v)
            v = v == true
            if enabled ~= v then set(v, false) end
        end, 50)
    end
    local hit = Instance.new("TextButton", pill)
    hit.Size = UDim2.new(1, 0, 1, 0)
    hit.BackgroundTransparency = 1
    hit.Text = ""
    hit.AutoButtonColor = false
    hit.ZIndex = 10
    hit.MouseButton1Click:Connect(function()
        set(not enabled, false)
    end)
    local panel
    if expandable then
        panel = Instance.new("Frame", parent)
        panel.Name = text:gsub("%s+", "") .. "Controls"
        panel.Size = UDim2.new(1, -4, 0, 38)
        panel.BackgroundTransparency = 1
        panel.BorderSizePixel = 0
        panel.ClipsDescendants = true
        panel.LayoutOrder = nextOrder(parent)
        panel.ZIndex = 7
        local expanded = true
        panel:SetAttribute("Expanded", true)
        local expander = row:FindFirstChildOfClass("TextButton")
        if expander then
            expander.MouseButton1Click:Connect(function()
                expanded = not expanded
                panel:SetAttribute("Expanded", expanded)
                expander.Text = expanded and "⌄" or ">"
                panel.Visible = expanded
                panel.Size = expanded and UDim2.new(1, -4, 0, 38) or UDim2.new(1, -4, 0, 0)
            end)
        end
    end
    return row, set, panel
end

local function vx7MakeStepper(parent, caption, value, minimum, maximum, onChanged)
    local row = createRow(parent, 38)
    local label = mkLabel(row, caption, 0.48)
    label.TextSize = 10
    local minus = vx7NewTextButton(row, "-", UDim2.fromOffset(25, 25), UDim2.new(1, -112, 0.5, -12), 9)
    minus.TextSize = 15
    local valueBox = Instance.new("TextBox", row)
    valueBox.Size = UDim2.fromOffset(54, 25)
    valueBox.Position = UDim2.new(1, -83, 0.5, -12)
    valueBox.BackgroundColor3 = color5
    valueBox.BackgroundTransparency = 0.18
    valueBox.BorderSizePixel = 0
    valueBox.Text = tostring(value)
    valueBox.TextColor3 = color4
    valueBox.Font = Enum.Font.GothamBold
    valueBox.TextSize = 10
    valueBox.ClearTextOnFocus = true
    valueBox.PlaceholderText = tostring(minimum) .. "-" .. tostring(maximum)
    valueBox.ZIndex = 9
    Instance.new("UICorner", valueBox).CornerRadius = UDim.new(0, 6)
    local valueStroke = Instance.new("UIStroke", valueBox)
    valueStroke.Color = color3
    valueStroke.Transparency = 0.35
    local plus = vx7NewTextButton(row, "+", UDim2.fromOffset(25, 25), UDim2.new(1, -28, 0.5, -12), 9)
    plus.TextSize = 14
    local current = value
    local function commit(nextValue, silent)
        current = math.clamp(math.floor(tonumber(nextValue) or current), minimum, maximum)
        valueBox.Text = tostring(current)
        if onChanged then pcall(onChanged, current) end
        MoonPersistence.Values[caption] = current
    end
    MoonPersistence.Values[caption] = current
    MoonPersistence.ValueSetters[caption] = function(nextValue) commit(nextValue, true) end
    if _G.MoonSave then
        _G.MoonSave.register("S:" .. caption, function() return current end, function(v)
            if tonumber(v) then commit(v, true) end
        end, 20)
    end
    minus.MouseButton1Click:Connect(function() commit(current - 5) end)
    plus.MouseButton1Click:Connect(function() commit(current + 5) end)
    valueBox.FocusLost:Connect(function() commit(valueBox.Text) end)
    return row, valueBox, commit
end

-- Potato Graphics: full VX7 logic (copied 1:1 from VX7).
do
	local Lighting = game:GetService("Lighting")
	_G.MoonHubVX7PotatoGraphicsActive = false
			local flag15, tbl57, tbl58, obj3, tbl59, tbl60 =
				false, {}, {}, setmetatable({}, { __mode = "k" }), {
					"Shirt",
					"Pants",
					"ShirtGraphic",
					"Accessory",
					"Hat",
					"HairAccessory",
					"FaceAccessory",
					"NeckAccessory",
					"ShoulderAccessory",
					"FrontAccessory",
					"BackAccessory",
					"WaistAccessory",
				}, { baseplate = true, spawnlocation = true, ["spawn location"] = true, spawn = true }
			local function fn86(arg)
				tbl57[#tbl57 + 1] = task.spawn(arg)
			end
			local function fn87(arg)
				tbl58[#tbl58 + 1] = arg
			end
			local function fn88()
				for i, v45 in ipairs(tbl58) do
					if typeof(v45) == "RBXScriptConnection" then
						pcall(v45.Disconnect, v45)
					end
				end
				tbl58 = {}
				for i, v45 in ipairs(tbl57) do
					pcall(task.cancel, v45)
				end
				tbl57 = {}
			end
			local function fn89(arg)
				if not arg or arg.Name == "Overhead" then
					return
				end
				pcall(function()
					arg:Destroy()
				end)
			end
			local function fn90(arg)
				for i, v45 in ipairs(tbl59) do
					if arg:IsA(v45) then
						return true
					end
				end
				return false
			end
			local function fn91(arg)
				local parent = arg.Parent
				while parent and parent ~= workspace do
					if parent:IsA("Model") and (Players:GetPlayerFromCharacter(parent)) then
						return true
					end
					parent = parent.Parent
				end
				return false
			end
			local function fn92(arg)
				if not arg:IsA("BasePart") then
					return false
				end
				local str5 = arg.Name:lower()
				if tbl60[str5] then
					return true
				end
				for k in pairs(tbl60) do
					if str5:find(k, 1, true) then
						return true
					end
				end
				return false
			end
			local function fn93(arg)
				local parent = arg.Parent
				while parent and parent ~= workspace do
					if fn92(parent) then
						return true
					end
					parent = parent.Parent
				end
				return false
			end
			local function fn94(arg)
				if not arg then
					return false
				end
				local function fn95(arg2)
					arg2 = arg2:lower()
					return arg2:find("laser", 1, true)
						or (arg2:find("door", 1, true))
						or (arg2:find("gate", 1, true))
						or (arg2:find("shield", 1, true))
						or (arg2:find("barrier", 1, true))
						or (arg2:find("fence", 1, true))
						or (arg2:find("forcefield", 1, true))
						or (arg2:find("wall", 1, true))
						or (arg2:find("protect", 1, true))
						or (arg2:find("plotlaser", 1, true))
						or (arg2:find("basedefense", 1, true))
						or (arg2:find("defense", 1, true))
				end
				if fn95(arg.Name) then
					return true
				end
				local parent = arg.Parent
				while parent and parent ~= workspace do
					if fn95(parent.Name) then
						return true
					end
					parent = parent.Parent
				end
				return false
			end
			local function fn95(arg)
				pcall(function()
					if fn92(arg) and not fn91(arg) then
						if obj3[arg] == nil then
							obj3[arg] = { trans = arg.Transparency, shadow = arg.CastShadow }
						end
						arg.Transparency = 1
						arg.CastShadow = false
					end
				end)
			end
			local function fn96(arg)
				pcall(function()
					if
						arg:IsA("Texture")
						or (arg:IsA("Decal"))
						or (arg:IsA("SpecialMesh"))
						or (arg:IsA("SurfaceAppearance"))
					then
						fn89(arg)
					elseif
						arg:IsA("ParticleEmitter")
						or (arg:IsA("Trail"))
						or (arg:IsA("Beam"))
						or (arg:IsA("Smoke"))
						or (arg:IsA("Fire"))
						or (arg:IsA("Sparkles"))
					then
						pcall(function()
							arg.Enabled = false
						end)
						fn89(arg)
					elseif arg:IsA("BasePart") then
						arg.CastShadow = false
						arg.Material = Enum.Material.Plastic
						arg.MaterialVariant = ""
						arg.Reflectance = 0
					end
				end)
			end
			local function fn97(arg)
				pcall(function()
					if arg:IsA("SurfaceAppearance") then
						fn89(arg)
					elseif arg:IsA("Decal") or (arg:IsA("Texture")) then
						if not (arg.Name == "face" and arg.Parent and arg.Parent.Name == "Head") then
							fn89(arg)
						end
					elseif arg:IsA("SpecialMesh") then
						arg.TextureId = ""
					elseif
						arg:IsA("ParticleEmitter")
						or (arg:IsA("Trail"))
						or (arg:IsA("Beam"))
						or (arg:IsA("PointLight"))
						or (arg:IsA("SpotLight"))
						or (arg:IsA("SurfaceLight"))
						or (arg:IsA("Fire"))
						or (arg:IsA("Smoke"))
						or (arg:IsA("Sparkles"))
						or (arg:IsA("Explosion"))
						or (arg:IsA("Animation"))
						or (arg:IsA("AnimationController"))
					then
						fn89(arg)
					elseif arg:IsA("BasePart") then
						arg.CastShadow = false
						arg.Material = Enum.Material.Plastic
						arg.MaterialVariant = ""
						arg.Reflectance = 0
					end
				end)
			end
			local function fn98(arg)
				pcall(function()
					for i, v45 in ipairs(arg:GetPlayingAnimationTracks()) do
						i = false
						for i2, player in ipairs(Players:GetPlayers()) do
							if player.Character and (arg:IsDescendantOf(player.Character)) then
								i = true
								break
							end
						end
						if not i then
							v45:Stop()
						end
					end
				end)
			end
			local function fn99(character2)
				if not character2 then
					return
				end
				fn86(function()
					task.wait(0.3)
					if not flag15 then
						return
					end
					local flag16 = false
					pcall(function()
						local character3 = localPlayer.Character
						if character2 == character3 then
							flag16 = true
						else
							local playerFromCharacter = Players:GetPlayerFromCharacter(character2)
							if playerFromCharacter == localPlayer then
								flag16 = true
							end
						end
					end)
					for i, descendant in ipairs(character2:GetDescendants()) do
						if
							not (
								descendant:IsA("Animation")
								or (descendant:IsA("AnimationController"))
								or (descendant:IsA("Animator"))
							)
						then
							if fn90(descendant) then
								local flag17 = false
								pcall(function()
									local attribute = descendant:GetAttribute("VX7AssetId")
										or (descendant:GetAttribute("VX7NewSkinDirect"))
									if attribute then
										flag17 = true
									end
								end)
								if flag16 and not flag17 and descendant.Name ~= "Overhead" then
									fn89(descendant)
								end
							elseif flag16 and _G.MoonHubSkinGalaxyEnabled then
								i = descendant.Name or ""
								if not (i == "GalaxyFire" or (string.find(i, "SkinCustomDecal_", 1, true))) then
									if
										not (
											descendant:IsA("Decal")
											or (descendant:IsA("Texture"))
											or (descendant:IsA("SurfaceAppearance"))
											or (descendant:IsA("ParticleEmitter"))
											or (descendant:IsA("Fire"))
											or (descendant:IsA("Smoke"))
											or (descendant:IsA("Sparkles"))
										)
									then
										fn97(descendant)
									end
								end
							else
								fn97(descendant)
							end
						end
					end
					if flag16 then
						pcall(function()
							if character2.DescendantAdded then
								character2.DescendantAdded:Connect(function(descendant)
									if not flag15 then
										return
									end
									if not descendant or not descendant.Parent then
										return
									end
									if descendant.Name == "Overhead" then
										return
									end
									local flag17 = false
									pcall(function()
										local attribute = descendant:GetAttribute("VX7AssetId")
											or (descendant:GetAttribute("VX7NewSkinDirect"))
										if attribute then
											flag17 = true
										end
										attribute = descendant.Parent
										while not flag17 and attribute and attribute ~= character2 do
											local attribute2 = attribute:GetAttribute("VX7AssetId")
												or (attribute:GetAttribute("VX7NewSkinDirect"))
											if attribute2 then
												flag17 = true
											end
											attribute = attribute.Parent
										end
									end)
									if flag17 then
										return
									end
									if fn90(descendant) then
										fn89(descendant)
									end
								end)
							end
						end)
					end
				end)
			end
			local function fn100()
				pcall(function()
					Lighting.GlobalShadows = false
					Lighting.FogEnd = 9000000000
					Lighting.FogStart = 9000000000
					Lighting.EnvironmentDiffuseScale = 0
					Lighting.EnvironmentSpecularScale = 0
					Lighting.Brightness = 1.5
					Lighting.Ambient = Color3.fromRGB(60, 60, 60)
					for i, child in ipairs(Lighting:GetChildren()) do
						if child:IsA("PostEffect") then
							child.Enabled = false
						elseif child:IsA("Atmosphere") or (child:IsA("Clouds")) or (child:IsA("Sky")) then
							child:Destroy()
						end
					end
					local sky = Instance.new("Sky")
					sky.Name = "VX7PotatoSky"
					sky.SkyboxBk = ""
					sky.SkyboxDn = ""
					sky.SkyboxFt = ""
					sky.SkyboxLf = ""
					sky.SkyboxRt = ""
					sky.SkyboxUp = ""
					sky.CelestialBodiesShown = false
					sky.Parent = Lighting
				end)
			end
			local function fn101()
				pcall(function()
					local terrain = workspace.Terrain
					terrain.Decoration = false
					terrain.WaterWaveSize = 0
					terrain.WaterWaveSpeed = 0
					terrain.WaterReflectance = 0
					terrain.WaterTransparency = 1
				end)
			end
			local function fn102(arg)
				if not flag15 or not arg or not arg.Parent then
					return
				end
				if fn92(arg) then
					fn95(arg)
					return
				end
				if fn91(arg) or (fn93(arg)) or (fn94(arg)) then
					return
				end
				if fn90(arg) then
					fn89(arg)
				else
					fn97(arg)
					fn96(arg)
					if arg:IsA("Animator") then
						fn98(arg)
					end
				end
			end
			local function applyPotatoGraphics()
				if flag15 then
					_G.MoonHubVX7PotatoGraphicsActive = true
					return
				end
				flag15 = true
				_G.MoonHubVX7PotatoGraphicsActive = true
				fn88()
				local flag16 = false
				pcall(function()
					settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
					settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
					settings().Physics.AllowSleep = true
				end)
				pcall(function()
					settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.Skip
				end)
				pcall(_G.__VX7_APPLY_FPS_CAP)
				if not flag16 then
					fn100()
					fn101()
					local descendants = workspace:GetDescendants()
					for i = 1, #descendants, 200 do
						if not flag15 then
							return
						end
						for i2 = i, math.min(i + 200 - 1, #descendants), 1 do
							pcall(fn102, descendants[i2])
						end
						if i + 200 <= #descendants then
							RunService.Heartbeat:Wait()
						end
					end
				end
				fn87(workspace.DescendantAdded:Connect(function(descendant)
					task.defer(fn102, descendant)
				end))
				fn87(Lighting.DescendantAdded:Connect(function(descendant)
					if not flag15 then
						return
					end
					if descendant:IsA("PostEffect") then
						pcall(function()
							descendant.Enabled = false
						end)
					elseif descendant:IsA("Atmosphere") or (descendant:IsA("Clouds")) then
						fn89(descendant)
					end
				end))
				fn87(game:GetService("MaterialService").DescendantAdded:Connect(function(descendant)
					if flag15 then
						fn89(descendant)
					end
				end))
				for i, player in ipairs(Players:GetPlayers()) do
					fn99(player.Character)
					fn87(player.CharacterAdded:Connect(fn99))
				end
				fn87(Players.PlayerAdded:Connect(function(player)
					fn87(player.CharacterAdded:Connect(fn99))
				end))
			end
			local function undoPotatoGraphics()
				_G.MoonHubVX7PotatoGraphicsActive = false
				flag15 = false
				fn88()
				pcall(function()
					for k, v45 in pairs(obj3) do
						if k and k.Parent then
							k.Transparency = v45.trans
							k.CastShadow = v45.shadow
						end
					end
					obj3 = setmetatable({}, { __mode = "k" })
					settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
					settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Automatic
					Lighting.GlobalShadows = true
					Lighting.Brightness = 2
					Lighting.FogEnd = 100000
					workspace.Terrain.WaterWaveSize = 0.15
					workspace.Terrain.WaterWaveSpeed = 1
					workspace.Terrain.WaterReflectance = 0.5
					workspace.Terrain.WaterTransparency = 0.3
					workspace.Terrain.Decoration = true
				end)
				task.delay(0.5, function()
					if _G.MoonHubVX7SkyEnabled and type(_G.MoonHubSetVX7Sky) == "function" then
						pcall(_G.MoonHubSetVX7Sky, false)
						task.wait()
						pcall(_G.MoonHubSetVX7Sky, true)
					end
				end)
			end
	vx7SetPotatoGraphics = function(enabled)
		if enabled == true then
			applyPotatoGraphics()
		elseif flag15 then
			undoPotatoGraphics()
		end
	end
end

-- Sky presets from VX7. Original Lighting objects/properties are restored on disable.
local Lighting = game:GetService("Lighting")
local VX7Sky = { originals = nil, created = {}, enabled = false, mode = "Cyber" }
local function vx7SkySaveOriginals()
    if VX7Sky.originals then return end
    local snapshot = { props = {}, objects = {} }
    for _, property in ipairs({"Technology", "Brightness", "ClockTime", "ExposureCompensation", "Ambient", "OutdoorAmbient", "FogEnd", "GlobalShadows"}) do
        pcall(function() snapshot.props[property] = Lighting[property] end)
    end
    if _G.MoonHubVX7PotatoGraphicsActive then
        snapshot.props.GlobalShadows = false
    end
    for _, object in ipairs(Lighting:GetChildren()) do
        if object:IsA("Sky") or object:IsA("Atmosphere") or object:IsA("PostEffect") then
            local parent = object.Parent
            object.Parent = nil
            table.insert(snapshot.objects, { object = object, parent = parent })
        end
    end
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        for _, object in ipairs(terrain:GetChildren()) do
            if object:IsA("Clouds") then
                local parent = object.Parent
                object.Parent = nil
                table.insert(snapshot.objects, { object = object, parent = parent })
            end
        end
    end
    VX7Sky.originals = snapshot
end
local function vx7SkyClearCreated()
    for _, object in ipairs(VX7Sky.created) do pcall(function() object:Destroy() end) end
    table.clear(VX7Sky.created)
end
local function vx7SkyAdd(className, name, parent, properties)
    local object = Instance.new(className)
    object.Name = name
    for property, value in pairs(properties or {}) do pcall(function() object[property] = value end) end
    object.Parent = parent
    table.insert(VX7Sky.created, object)
    return object
end
local VX7SkyPresets = {
    Cyber = {
        asset = "9994573642", nightOnly = false, day = {1.5, -0.15, Color3.fromRGB(30,30,50), Color3.fromRGB(40,40,70)}, night = {3, 0.05, Color3.fromRGB(0,20,40), Color3.fromRGB(10,30,60)},
        dayBloom = {0.15,30,0.9}, nightBloom = {0.35,36,0.8}, dayTint = Color3.fromRGB(0,100,200), nightTint = Color3.fromRGB(0,150,255),
        dayAtmo = {0.4,0.15,Color3.fromRGB(0,80,160),Color3.fromRGB(0,30,80),0.1,0.5}, nightAtmo = {0.25,0.1,Color3.fromRGB(0,100,200),Color3.fromRGB(0,40,100),0.3,0.8},
    },
    Sakura = {
        asset = "10174567842", day = {2,-0.1,Color3.fromRGB(80,60,100),Color3.fromRGB(100,70,130)}, night = {4,0.08,Color3.fromRGB(60,40,70),Color3.fromRGB(80,50,100)},
        dayBloom = {0.25,35,0.85}, nightBloom = {0.5,42,0.7}, dayTint = Color3.fromRGB(200,100,150), nightTint = Color3.fromRGB(255,150,200),
        dayAtmo = {0.45,0.12,Color3.fromRGB(200,120,170),Color3.fromRGB(100,40,80),0.15,0.6}, nightAtmo = {0.3,0.08,Color3.fromRGB(255,160,210),Color3.fromRGB(140,60,100),0.4,1},
    },
    Moonlight = {
        asset = "9994573642", day = {2.8,0.02,Color3.fromRGB(180,130,160),Color3.fromRGB(200,150,180)}, night = {2.2,0.05,Color3.fromRGB(120,60,110),Color3.fromRGB(140,70,120)},
        dayBloom = {0.2,32,0.85}, nightBloom = {0.4,38,0.75}, dayTint = Color3.fromRGB(200,100,160), nightTint = Color3.fromRGB(255,120,200),
        dayAtmo = {0.45,0.1,Color3.fromRGB(220,120,200),Color3.fromRGB(160,60,130),0.5,1}, nightAtmo = {0.5,0.08,Color3.fromRGB(255,80,180),Color3.fromRGB(140,30,100),0.7,1.4},
    },
    Heaven = {
        asset = "9994573642", time = 12, all = {4.5,-0.02,Color3.fromRGB(250,245,230),Color3.fromRGB(255,250,240)}, bloom = {0.6,45,0.85}, tint = Color3.fromRGB(255,252,235),
        atmo = {0.2,0.05,Color3.fromRGB(255,252,235),Color3.fromRGB(255,245,215),3.5,1.2}, clouds = {0.9,0.4,Color3.fromRGB(255,255,255)},
    },
    ["Lavender Dream"] = {
        asset = "9994573642", time = 18.5, all = {2.6,0.02,Color3.fromRGB(180,160,220),Color3.fromRGB(190,170,230)}, bloom = {0.3,35,0.8}, tint = Color3.fromRGB(200,160,255),
        atmo = {0.4,0.08,Color3.fromRGB(200,160,255),Color3.fromRGB(160,120,220),1.4,1.8}, clouds = {0.55,0.5,Color3.fromRGB(220,200,255)}, stars = 800,
    },
}
local function vx7SkyApply(mode)
    local preset = VX7SkyPresets[mode]
    if not preset then return end
    vx7SkySaveOriginals()
    vx7SkyClearCreated()
    local isNight = Lighting.ClockTime < 6 or Lighting.ClockTime > 18
    local base = preset.all or (isNight and preset.night or preset.day)
    pcall(function() Lighting.Technology = Enum.Technology.Future end)
    Lighting.Brightness = base[1]
    Lighting.ExposureCompensation = base[2]
    Lighting.Ambient = base[3]
    Lighting.OutdoorAmbient = base[4]
    if preset.time then Lighting.ClockTime = preset.time end
    local sky = vx7SkyAdd("Sky", "CustomSky", Lighting, {
        SkyboxBk = "rbxassetid://" .. preset.asset, SkyboxDn = "rbxassetid://" .. preset.asset,
        SkyboxFt = "rbxassetid://" .. preset.asset, SkyboxLf = "rbxassetid://" .. preset.asset,
        SkyboxRt = "rbxassetid://" .. preset.asset, SkyboxUp = "rbxassetid://" .. preset.asset,
    })
    if mode == "Moonlight" then sky.StarCount = 5000; sky.MoonAngularSize = 22; sky.MoonTextureId = "rbxasset://sky/moon.jpg" end
    if mode == "Heaven" then sky.SunAngularSize = 18; sky.StarCount = 0 end
    if mode == "Lavender Dream" then sky.StarCount = 800; sky.MoonAngularSize = 16; sky.MoonTextureId = "rbxasset://sky/moon.jpg" end
    local bloom = preset.bloom or (isNight and preset.nightBloom or preset.dayBloom)
    vx7SkyAdd("BloomEffect", "CustomBloom", Lighting, {Intensity=bloom[1], Size=bloom[2], Threshold=bloom[3]})
    local tint = preset.tint or (isNight and preset.nightTint or preset.dayTint)
    local ccProps
    if mode == "Cyber" then
        ccProps = isNight and {Brightness=0.05,Contrast=0.15,Saturation=0.2,TintColor=tint} or {Brightness=-0.08,Contrast=0.05,Saturation=0.1,TintColor=tint}
    elseif mode == "Sakura" then
        ccProps = isNight and {Brightness=0.03,Contrast=0.1,Saturation=0.25,TintColor=tint} or {Brightness=-0.05,Contrast=0.05,Saturation=0.15,TintColor=tint}
    elseif mode == "Moonlight" then
        ccProps = isNight and {Brightness=0.02,Contrast=0.08,Saturation=0.2,TintColor=tint} or {Brightness=-0.03,Contrast=0.05,Saturation=0.15,TintColor=tint}
    else
        ccProps = {Brightness=mode == "Heaven" and 0.02 or 0.02, Contrast=0.05, Saturation=mode == "Heaven" and 0.1 or 0.15, TintColor=tint}
    end
    vx7SkyAdd("ColorCorrectionEffect", "CustomCC", Lighting, ccProps)
    local atmo = preset.atmo or (isNight and preset.nightAtmo or preset.dayAtmo)
    vx7SkyAdd("Atmosphere", "CustomAtmo", Lighting, {Density=atmo[1],Offset=atmo[2],Color=atmo[3],Decay=atmo[4],Glare=atmo[5],Haze=atmo[6]})
    if preset.clouds then
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then vx7SkyAdd("Clouds", "CustomClouds", terrain, {Cover=preset.clouds[1],Density=preset.clouds[2],Color=preset.clouds[3]}) end
    end
    VX7Sky.mode = mode
    VX7VisualState.SkyMode = mode
end
local function vx7SkyRestore()
    vx7SkyClearCreated()
    local snapshot = VX7Sky.originals
    if not snapshot then return end
    for property, value in pairs(snapshot.props) do
        local restoreValue = value
        if property == "GlobalShadows" and _G.MoonHubVX7PotatoGraphicsActive then restoreValue = false end
        pcall(function() Lighting[property] = restoreValue end)
    end
    for _, item in ipairs(snapshot.objects) do
        if item.object and item.object.Parent == nil then pcall(function() item.object.Parent = item.parent end) end
    end
    VX7Sky.originals = nil
end
local function vx7SetSky(enabled)
    VX7Sky.enabled = enabled == true
    VX7VisualState.SkyEnabled = VX7Sky.enabled
    if VX7Sky.enabled then vx7SkyApply(VX7VisualState.SkyMode) else vx7SkyRestore() end
end

-- FOV and Stretch controls.
local vx7SavedFov = nil
local vx7FovBound = false
local vx7StretchBound = false
local function vx7ApplyCameraFov(value, referenceFov)
    local camera = workspace.CurrentCamera
    if not camera then return end
    pcall(function()
        local target = math.min(value, 120)
        camera.FieldOfView = target
        local focusPos, cameraPos = camera.Focus.Position, camera.CFrame.Position
        local delta = focusPos - cameraPos
        local magnitude = delta.Magnitude
        if magnitude > 0.001 then
            local ratio = value / (referenceFov or 70)
            camera.CFrame = CFrame.new(focusPos - delta.Unit * magnitude * ratio, focusPos)
        end
    end)
end
local function vx7SetFov(enabled)
    enabled = enabled == true
    VX7VisualState.FovEnabled = enabled
    if enabled then
        if workspace.CurrentCamera and not vx7SavedFov then vx7SavedFov = workspace.CurrentCamera.FieldOfView end
        if not vx7FovBound then
            RunService:BindToRenderStep("MoonHub_VX7_FOV", Enum.RenderPriority.Camera.Value + 1, function()
                if VX7VisualState.FovEnabled and not _G.MoonHubInstaResetInProgress then
                    vx7ApplyCameraFov(VX7VisualState.FovValue, vx7SavedFov)
                end
            end)
            vx7FovBound = true
        end
    else
        if vx7FovBound then pcall(function() RunService:UnbindFromRenderStep("MoonHub_VX7_FOV") end); vx7FovBound = false end
        if workspace.CurrentCamera and vx7SavedFov then pcall(function() workspace.CurrentCamera.FieldOfView = vx7SavedFov end) end
        vx7SavedFov = nil
    end
end
local function vx7SetStretch(enabled)
    enabled = enabled == true
    VX7VisualState.StretchEnabled = enabled
    if enabled then
        if not vx7StretchBound then
            RunService:BindToRenderStep("MoonHub_VX7_StretchRes", Enum.RenderPriority.Camera.Value + 1, function()
                if _G.MoonHubInstaResetInProgress then return end
                local camera = workspace.CurrentCamera
                if not camera then return end
                pcall(function()
                    camera.CFrame = camera.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0.7, 0, 0, 0, 1)
                    camera.FieldOfView = VX7VisualState.StretchFov
                end)
            end)
            vx7StretchBound = true
        end
    else
        if vx7StretchBound then pcall(function() RunService:UnbindFromRenderStep("MoonHub_VX7_StretchRes") end); vx7StretchBound = false end
        pcall(function() if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = 70 end end)
    end
end

-- Speed displays from Vexa Duels v8.1.3 (exact method):
-- 1) Local overhead: BillboardGui on Head → "VEXA DUELS" + "Speed: X.X"
-- 2) Enemy speed: BillboardGui on enemy Head → horizontal velocity number
local vx7SyncOpponentSpeed
do
    local speedLabel = nil
    local localSpeedConn = nil
    local localSpeedAcc = 0
    local enemySpeedLabels = {}
    local enemySpeedConn = nil
    local enemySpeedAcc = 0

    local function getLocalActiveSpeed()
        -- FIX: use this script's real speed (Normal/Carry/Lagger boxes), not State.* defaults
        if type(getActiveMoveSpeed) == "function" then
            local okS, realSpd = pcall(getActiveMoveSpeed)
            if okS and tonumber(realSpd) then return tonumber(realSpd) end
        end
        -- Prefer configured mode speed (same idea as v8.1.3 getActiveMoveSpeed / CarrySystem)
        local mode = currentSpeedMode or (State and State.SpeedMode) or "Normal"
        if mode == "Carry" then
            return tonumber(State and State.CarrySpeed) or 29
        elseif mode == "Lagger" then
            return tonumber(State and State.LaggerSpeed) or 45
        elseif mode == "Lagger Carry" then
            return tonumber(State and State.LaggerCarrySpeed) or 15
        end
        return tonumber(State and State.NormalSpeed) or 60
    end

    -- ============================================================
    -- LOCAL SPEED INDICATOR (exact v8.1.3 setupSpeedIndicator style)
    -- ============================================================
    local function setupSpeedIndicator(char)
        if not char then return end
        local head = char:FindFirstChild("Head") or char:WaitForChild("Head", 5)
        if not head then return end
        local oldBB = head:FindFirstChild("RaptureDuelSpeedIndicator")
            or head:FindFirstChild("MoonHubSpeedIndicator")
        if oldBB then oldBB:Destroy() end

        local theme = getThemeColor()
        local bb = Instance.new("BillboardGui")
        bb.Name = "MoonHubSpeedIndicator"
        bb.Size = UDim2.new(0, 120, 0, 40)
        bb.StudsOffset = Vector3.new(0, 3.6, 0)
        bb.AlwaysOnTop = true
        bb.Parent = head

        local title = Instance.new("TextLabel", bb)
        title.Name = "RaptureLinkLabel"
        title.Size = UDim2.new(1, 0, 0, 30)
        title.Position = UDim2.new(0, 0, 0, 0)
        title.BackgroundTransparency = 1
        title.Text = ""
    title.Visible = false
        title.TextColor3 = theme
        title.Font = Enum.Font.GothamBlack
        title.TextSize = 34
        title.TextStrokeTransparency = 0
        title.TextStrokeColor3 = Color3.fromRGB(18, 20, 32)
        title.TextXAlignment = Enum.TextXAlignment.Center
        title.ZIndex = 5

        local best = Instance.new("TextLabel", bb)
        best.Name = "BestScripLabel"
        best.Size = UDim2.new(1, 0, 0, 22)
        best.Position = UDim2.new(0, 0, 0, 34)
        best.BackgroundTransparency = 1
        best.Text = ""
        best.Visible = false
        best.TextColor3 = theme
        best.Font = Enum.Font.GothamBold
        best.TextSize = 18
        best.TextStrokeTransparency = 0
        best.TextStrokeColor3 = Color3.fromRGB(18, 20, 32)
        best.TextXAlignment = Enum.TextXAlignment.Center
        best.ZIndex = 5

        speedLabel = Instance.new("TextLabel", bb)
        speedLabel.Name = "SpeedLabel"
        speedLabel.Size = UDim2.new(1, 0, 0, 28)
        speedLabel.Position = UDim2.new(0, 0, 0, 60)
        speedLabel.BackgroundTransparency = 1
        speedLabel.Text = "Speed: " .. string.format("%.1f", tonumber(getLocalActiveSpeed()) or 0)
        speedLabel.TextColor3 = theme
        speedLabel.Font = Enum.Font.GothamBold
        speedLabel.TextSize = 13
        speedLabel.TextStrokeTransparency = 0
        speedLabel.TextStrokeColor3 = Color3.fromRGB(18, 20, 32)
        speedLabel.ZIndex = 5
    end

    local function startLocalSpeedLoop()
        if localSpeedConn then localSpeedConn:Disconnect() end
        localSpeedAcc = 0
        local speedSig = RunService.PreSimulation or RunService.Heartbeat
        localSpeedConn = speedSig:Connect(function(dt)
            localSpeedAcc = localSpeedAcc + (typeof(dt) == "number" and dt or 0.016)
            if not speedLabel or not speedLabel.Parent then return end
            if localSpeedAcc < 0.12 then return end
            localSpeedAcc = 0
            local theme = getThemeColor()
            speedLabel.Text = "Speed: " .. string.format("%.1f", tonumber(getLocalActiveSpeed()) or 0)
            if speedLabel.TextColor3 ~= theme then speedLabel.TextColor3 = theme end
        end)
    end

    -- ============================================================
    -- ENEMY SPEED LABELS (exact v8.1.3 updateEnemySpeedLabels method)
    -- ============================================================
    local function clearOpponentDisplay(player)
        local label = enemySpeedLabels[player]
        if label then
            local bb = label.Parent
            if bb then pcall(function() bb:Destroy() end) end
        end
        enemySpeedLabels[player] = nil
    end

    local function clearAllOpponentDisplays()
        for player in pairs(enemySpeedLabels) do clearOpponentDisplay(player) end
    end

    local function updateEnemySpeedLabels()
        enemySpeedAcc = enemySpeedAcc + 1
        if enemySpeedAcc < 6 then return end
        enemySpeedAcc = 0
        local theme = getThemeColor()
        local players = Players:GetPlayers()
        for i = 1, #players do
            local player = players[i]
            if player ~= localPlayer then
                local char = player.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local v = hrp.AssemblyLinearVelocity
                    local speed = math.sqrt(v.X * v.X + v.Z * v.Z)
                    local label = enemySpeedLabels[player]
                    local head = char:FindFirstChild("Head")
                    if label and (not label.Parent or not label.Parent.Parent or label.Parent.Parent ~= head) then
                        clearOpponentDisplay(player)
                        label = nil
                    end
                    if not label and head then
                        local bb = Instance.new("BillboardGui")
                        bb.Size = UDim2.new(0, 100, 0, 25)
                        bb.StudsOffset = Vector3.new(0, 5.5, 0)
                        bb.AlwaysOnTop = true
                        bb.Name = "EnemySpeedGui"
                        bb.Parent = head
                        local tl = Instance.new("TextLabel", bb)
                        tl.Size = UDim2.new(1, 0, 1, 0)
                        tl.BackgroundTransparency = 1
                        tl.TextColor3 = theme
                        tl.Font = Enum.Font.GothamBold
                        tl.TextScaled = true
                        tl.TextStrokeTransparency = 0
                        tl.TextStrokeColor3 = Color3.fromRGB(18, 20, 32)
                        enemySpeedLabels[player] = tl
                        label = tl
                    end
                    if label then
                        label.Text = string.format("%.1f", tonumber(speed) or 0)
                        if label.TextColor3 ~= theme then label.TextColor3 = theme end
                    end
                else
                    clearOpponentDisplay(player)
                end
            end
        end
    end

    local function startEnemySpeed()
        if enemySpeedConn then enemySpeedConn:Disconnect() end
        enemySpeedConn = RunService.Heartbeat:Connect(updateEnemySpeedLabels)
    end

    local function setupAll(char)
        setupSpeedIndicator(char)
        startLocalSpeedLoop()
        startEnemySpeed()
    end

    if localPlayer.Character then
        task.defer(function() setupAll(localPlayer.Character) end)
    end
    localPlayer.CharacterAdded:Connect(function(char)
        task.defer(function()
            task.wait(0.15)
            setupAll(char)
        end)
    end)

    vx7SyncOpponentSpeed = function()
        startEnemySpeed()
    end

    _G.MoonHubSpeedDisplayCleanup = function()
        if localSpeedConn then localSpeedConn:Disconnect(); localSpeedConn = nil end
        if enemySpeedConn then enemySpeedConn:Disconnect(); enemySpeedConn = nil end
        clearAllOpponentDisplays()
        speedLabel = nil
        local char = localPlayer.Character
        local head = char and char:FindFirstChild("Head")
        if head then
            local bb = head:FindFirstChild("MoonHubSpeedIndicator") or head:FindFirstChild("RaptureDuelSpeedIndicator")
            if bb then pcall(function() bb:Destroy() end) end
        end
    end
end

-- Player ESP: local Highlights on other players only.
local VX7Esp = { highlights = {}, characterConnections = {}, added = nil, removing = nil }
local function vx7ClearHighlight(player)
    local item = VX7Esp.highlights[player]
    if item then pcall(function() item:Destroy() end) end
    VX7Esp.highlights[player] = nil
end
local function vx7HighlightCharacter(player, character)
    vx7ClearHighlight(player)
    if not VX7VisualState.EspPlayerEnabled or player == localPlayer or not character then return end
    local highlight = Instance.new("Highlight")
    highlight.Name = "MoonHub_VX7_ESPPlayer"
    highlight.Adornee = character
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillTransparency = 0.78
    highlight.OutlineTransparency = 0.2
    highlight.FillColor = getThemeColor()
    highlight.OutlineColor = getThemeColor()
    pcall(function() highlight:SetAttribute("VX7ESP", true) end)
    highlight.Parent = character
    VX7Esp.highlights[player] = highlight
end
local function vx7WatchPlayer(player)
    if player == localPlayer then return end
    if VX7Esp.characterConnections[player] then pcall(function() VX7Esp.characterConnections[player]:Disconnect() end) end
    if player.Character then vx7HighlightCharacter(player, player.Character) end
    VX7Esp.characterConnections[player] = player.CharacterAdded:Connect(function(character)
        task.wait(0.1)
        vx7HighlightCharacter(player, character)
    end)
end
local function vx7SetPlayerEsp(enabled)
    VX7VisualState.EspPlayerEnabled = enabled == true
    vx7SyncOpponentSpeed()
    if enabled then
        for _, player in ipairs(Players:GetPlayers()) do vx7WatchPlayer(player) end
        if not VX7Esp.added then VX7Esp.added = Players.PlayerAdded:Connect(vx7WatchPlayer) end
        if not VX7Esp.removing then
            VX7Esp.removing = Players.PlayerRemoving:Connect(function(player)
                vx7ClearHighlight(player)
                local connection = VX7Esp.characterConnections[player]
                if connection then pcall(function() connection:Disconnect() end) end
                VX7Esp.characterConnections[player] = nil
            end)
        end
    else
        if VX7Esp.added then VX7Esp.added:Disconnect(); VX7Esp.added = nil end
        if VX7Esp.removing then VX7Esp.removing:Disconnect(); VX7Esp.removing = nil end
        for player, connection in pairs(VX7Esp.characterConnections) do pcall(function() connection:Disconnect() end); VX7Esp.characterConnections[player] = nil end
        for player in pairs(VX7Esp.highlights) do vx7ClearHighlight(player) end
    end
end

-- ESP Lines: one lightweight ScreenGui and one RenderStep updater.
local VX7LineEsp = { gui = nil, lines = {}, added = nil, removing = nil, bound = false }
local function vx7EnsureLine(player)
    if player == localPlayer or VX7LineEsp.lines[player] then return end
    local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui") or localPlayer:WaitForChild("PlayerGui")
    if not VX7LineEsp.gui or not VX7LineEsp.gui.Parent then
        VX7LineEsp.gui = Instance.new("ScreenGui")
        VX7LineEsp.gui.Name = "MoonHub_VX7_ESPLine"
        VX7LineEsp.gui.ResetOnSpawn = false
        VX7LineEsp.gui.IgnoreGuiInset = true
        VX7LineEsp.gui.DisplayOrder = 5
        VX7LineEsp.gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
        VX7LineEsp.gui.Parent = playerGui
    end
    local line = Instance.new("Frame")
    line.Name = "Line_" .. tostring(player.UserId)
    line.AnchorPoint = Vector2.new(0.5, 0.5)
    line.BackgroundColor3 = getThemeColor()
    line.BorderSizePixel = 0
    line.Size = UDim2.fromOffset(1, 1)
    line.Visible = false
    line.ZIndex = 3
    line.Parent = VX7LineEsp.gui
    VX7LineEsp.lines[player] = line
end
local function vx7SetLineEsp(enabled)
    enabled = false
    VX7VisualState.EspLinesEnabled = false
    vx7SyncOpponentSpeed()
    if enabled then
        for _, player in ipairs(Players:GetPlayers()) do vx7EnsureLine(player) end
        if not VX7LineEsp.added then VX7LineEsp.added = Players.PlayerAdded:Connect(vx7EnsureLine) end
        if not VX7LineEsp.removing then
            VX7LineEsp.removing = Players.PlayerRemoving:Connect(function(player)
                local line = VX7LineEsp.lines[player]
                if line then pcall(function() line:Destroy() end) end
                VX7LineEsp.lines[player] = nil
            end)
        end
        if not VX7LineEsp.bound then
            RunService:BindToRenderStep("MoonHub_VX7_ESPLine", Enum.RenderPriority.Last.Value, function()
                if not VX7VisualState.EspLinesEnabled then return end
                local camera = workspace.CurrentCamera
                if not camera then return end
                local viewport = camera.ViewportSize
                local origin = Vector2.new(viewport.X / 2, viewport.Y)
                if VX7VisualState.EspLineOrigin == "Top" then origin = Vector2.new(viewport.X / 2, 0)
                elseif VX7VisualState.EspLineOrigin == "Middle" then origin = Vector2.new(viewport.X / 2, viewport.Y / 2) end
                for player, line in pairs(VX7LineEsp.lines) do
                    local character = player.Character
                    local root = character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head"))
                    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                    if root and humanoid and humanoid.Health > 0 then
                        local point, onScreen = camera:WorldToViewportPoint(root.Position)
                        if point.Z > 0 and onScreen then
                            local target = Vector2.new(point.X, point.Y)
                            local delta = target - origin
                            line.Position = UDim2.fromOffset((target.X + origin.X) * 0.5, (target.Y + origin.Y) * 0.5)
                            line.Size = UDim2.fromOffset(math.max(delta.Magnitude, 1), 2)
                            line.Rotation = math.deg(math.atan2(delta.Y, delta.X))
                            line.BackgroundColor3 = getThemeColor()
                            line.Visible = true
                        else
                            line.Visible = false
                        end
                    else
                        line.Visible = false
                    end
                end
            end)
            VX7LineEsp.bound = true
        end
    else
        if VX7LineEsp.added then VX7LineEsp.added:Disconnect(); VX7LineEsp.added = nil end
        if VX7LineEsp.removing then VX7LineEsp.removing:Disconnect(); VX7LineEsp.removing = nil end
        if VX7LineEsp.bound then pcall(function() RunService:UnbindFromRenderStep("MoonHub_VX7_ESPLine") end); VX7LineEsp.bound = false end
        for player, line in pairs(VX7LineEsp.lines) do pcall(function() line:Destroy() end); VX7LineEsp.lines[player] = nil end
        if VX7LineEsp.gui then pcall(function() VX7LineEsp.gui:Destroy() end); VX7LineEsp.gui = nil end
    end
end


createSection(visual, "Visual")
local skyRow, setSkyVisual, skyPanel = vx7MakeToggleRow(visual, "Sky", true, function(on)
    _G.MoonHubVX7SkyEnabled = on == true
    vx7SetSky(on)
end)
local skyModeRow = createRow(skyPanel, 36)
local skyModes = {"Cyber", "Sakura", "Moonlight", "Heaven", "Lavender Dream"}
local skyModeIndex = 1
local skyLeft = vx7NewTextButton(skyModeRow, "<", UDim2.fromOffset(26, 26), UDim2.new(0, 5, 0.5, -13), 9)
local skyModeLabel = Instance.new("TextLabel", skyModeRow)
skyModeLabel.Size = UDim2.new(1, -70, 1, 0)
skyModeLabel.Position = UDim2.new(0, 35, 0, 0)
skyModeLabel.BackgroundTransparency = 1
skyModeLabel.Text = skyModes[skyModeIndex]
skyModeLabel.TextColor3 = color4
skyModeLabel.Font = Enum.Font.GothamBold
skyModeLabel.TextSize = 10
skyModeLabel.TextXAlignment = Enum.TextXAlignment.Center
skyModeLabel.ZIndex = 8
local skyRight = vx7NewTextButton(skyModeRow, ">", UDim2.fromOffset(26, 26), UDim2.new(1, -31, 0.5, -13), 9)
local function vx7SelectSky(index)
    skyModeIndex = (index - 1) % #skyModes + 1
    local mode = skyModes[skyModeIndex]
    skyModeLabel.Text = mode
    VX7VisualState.SkyMode = mode
    MoonPersistence.Values["Sky Mode"] = mode
    if VX7Sky.enabled then vx7SkyApply(mode) end
end
MoonPersistence.Values["Sky Mode"] = VX7VisualState.SkyMode
MoonPersistence.ValueSetters["Sky Mode"] = function(value)
    local index = table.find(skyModes, value)
    if index then vx7SelectSky(index) end
end
if _G.MoonSave then
    _G.MoonSave.register("V:Sky Mode", function() return VX7VisualState.SkyMode end, function(v)
        local index = table.find(skyModes, v)
        if index then vx7SelectSky(index) end
    end, 20)
end
skyLeft.MouseButton1Click:Connect(function() vx7SelectSky(skyModeIndex - 1) end)
skyRight.MouseButton1Click:Connect(function() vx7SelectSky(skyModeIndex + 1) end)

local fovRow, setFovVisual, fovPanel = vx7MakeToggleRow(visual, "FOV", true, vx7SetFov)
vx7MakeStepper(fovPanel, "FOV Edit", VX7VisualState.FovValue, 60, 200, function(value)
    VX7VisualState.FovValue = value
end)

local stretchRow, setStretchVisual, stretchPanel = vx7MakeToggleRow(visual, "Stretch", true, vx7SetStretch)
vx7MakeStepper(stretchPanel, "Stretch Edit", VX7VisualState.StretchFov, 70, 179, function(value)
    VX7VisualState.StretchFov = value
end)

createSection(visual, "ESP")
_G.MoonHubVX7PlayerESPVisual = mkToggle(visual, "Player ESP", vx7SetPlayerEsp)
_G.MoonHubVX7PlayerESPVisual(false)
_G.MoonHubVX7ESPLinesVisual = function() end
pcall(function() if type(vx7SetLineEsp) == "function" then vx7SetLineEsp(false) end end)

_G.MoonHubSetVX7Sky = function(enabled)
    _G.MoonHubVX7SkyEnabled = enabled == true
    setSkyVisual(enabled == true)
    if VX7Sky.enabled ~= (enabled == true) then vx7SetSky(enabled) end
end
_G.MoonHubSetVX7Fov = function(enabled) setFovVisual(enabled == true); if VX7VisualState.FovEnabled ~= (enabled == true) then vx7SetFov(enabled) end end
_G.MoonHubSetVX7Stretch = function(enabled) setStretchVisual(enabled == true); if VX7VisualState.StretchEnabled ~= (enabled == true) then vx7SetStretch(enabled) end end
_G.MoonHubSetVX7PlayerESP = function(enabled)
    enabled = enabled == true
    if _G.MoonHubVX7PlayerESPVisual then pcall(_G.MoonHubVX7PlayerESPVisual, enabled) end
    if VX7VisualState.EspPlayerEnabled ~= enabled then vx7SetPlayerEsp(enabled) end
end
_G.MoonHubSetVX7ESPLines = function(enabled)
    pcall(function() if type(vx7SetLineEsp) == "function" then vx7SetLineEsp(false) end end)
end
_G.MoonHubVX7VisualCleanup = function()
    _G.MoonHubVX7SkyEnabled = false
    pcall(vx7SetPotatoGraphics, false)
    pcall(vx7SetSky, false)
    pcall(vx7SetFov, false)
    pcall(vx7SetStretch, false)
    pcall(vx7SetPlayerEsp, false)
    pcall(vx7SetLineEsp, false)
end

end -- end VX7 local scope

-- Same compact left/right outfit selector shown in Zeyyhub.
local moonOutfitRow = createRow(visual, 42)
mkLabel(moonOutfitRow, "Outfit")
local moonOutfitControl = Instance.new("Frame", moonOutfitRow)
moonOutfitControl.Size = UDim2.new(0, 148, 1, 0)
moonOutfitControl.Position = UDim2.new(1, -154, 0, 0)
moonOutfitControl.BackgroundTransparency = 1
moonOutfitControl.ZIndex = 8
local moonOutfitLeft = Instance.new("TextButton", moonOutfitControl)
moonOutfitLeft.Size = UDim2.new(0, 28, 0, 26)
moonOutfitLeft.Position = UDim2.new(0, 0, 0.5, -13)
moonOutfitLeft.BackgroundColor3 = color3
moonOutfitLeft.BackgroundTransparency = 0.35
moonOutfitLeft.BorderSizePixel = 0
moonOutfitLeft.Text = "<"
moonOutfitLeft.TextColor3 = color4
moonOutfitLeft.Font = Enum.Font.GothamBold
moonOutfitLeft.TextSize = 13
moonOutfitLeft.AutoButtonColor = false
moonOutfitLeft.ZIndex = 9
Instance.new("UICorner", moonOutfitLeft).CornerRadius = UDim.new(0, 6)
local moonOutfitLabel = Instance.new("TextLabel", moonOutfitControl)
moonOutfitLabel.Size = UDim2.new(0, 80, 0, 26)
moonOutfitLabel.Position = UDim2.new(0.5, -40, 0.5, -13)
moonOutfitLabel.BackgroundTransparency = 1
moonOutfitLabel.Text = OUTFITS[currentOutfitIndex].label
moonOutfitLabel.TextColor3 = color4
moonOutfitLabel.Font = Enum.Font.GothamBold
moonOutfitLabel.TextSize = 12
moonOutfitLabel.TextXAlignment = Enum.TextXAlignment.Center
moonOutfitLabel.ZIndex = 9
outfitSelectorLabel = moonOutfitLabel
local moonOutfitRight = Instance.new("TextButton", moonOutfitControl)
moonOutfitRight.Size = UDim2.new(0, 28, 0, 26)
moonOutfitRight.Position = UDim2.new(1, -28, 0.5, -13)
moonOutfitRight.BackgroundColor3 = color3
moonOutfitRight.BackgroundTransparency = 0.35
moonOutfitRight.BorderSizePixel = 0
moonOutfitRight.Text = ">"
moonOutfitRight.TextColor3 = color4
moonOutfitRight.Font = Enum.Font.GothamBold
moonOutfitRight.TextSize = 13
moonOutfitRight.AutoButtonColor = false
moonOutfitRight.ZIndex = 9
Instance.new("UICorner", moonOutfitRight).CornerRadius = UDim.new(0, 6)
local function moonOutfitChange(direction)
    local nextIndex = currentOutfitIndex + direction
    if nextIndex < 1 then nextIndex = #OUTFITS end
    if nextIndex > #OUTFITS then nextIndex = 1 end
    currentOutfitIndex = nextIndex
    pcall(applyOutfitByIndex, currentOutfitIndex)
    moonOutfitLabel.Text = OUTFITS[currentOutfitIndex].label
    if _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
end
moonOutfitLeft.Activated:Connect(function() moonOutfitChange(-1) end)
moonOutfitRight.Activated:Connect(function() moonOutfitChange(1) end)
if _G.MoonSave then
    _G.MoonSave.register("V:Outfit", function() return currentOutfitIndex end, function(v)
        v = math.floor(tonumber(v) or 1)
        if not OUTFITS[v] then v = 1 end -- unknown / old saved value -> OFF
        currentOutfitIndex = v
        pcall(applyOutfitByIndex, v)
        moonOutfitLabel.Text = OUTFITS[v].label
    end, 60)
    _G.MoonSave.register("V:VX7 Avatar", function() return VX7A and VX7A.index or 0 end, function(v)
        v = tonumber(v)
        -- VX7 skins removed
    end, 61)
end

        end
        local okV, errV = pcall(VexaVisualBuild, visualPage, mkSect, mkRow, mkLabel, mkToggle, mkPill, animPill, getNextOrder)
        if not okV then warn("[Vexa Duels] Visual tab error: " .. tostring(errV)) end

        -- Menu Background 1 / 2 / 3
        pcall(function()
            mkSect(visualPage, "Menu Background")
            local function setBg(n)
                if playVexaMenuSound then pcall(playVexaMenuSound) end
                applyVexaMenuBackground(n)
            end
            mkToggle(visualPage, "Background 1", function(on)
                if on then setBg(1) end
            end)
            mkToggle(visualPage, "Background 2", function(on)
                if on then setBg(2) end
            end)
            mkToggle(visualPage, "Background 3", function(on)
                if on then setBg(3) end
            end)
            -- also simple cycle row
            do
                local row = mkRow(visualPage, 42)
                mkLabel(row, "BG Select")
                local btn = Instance.new("TextButton", row)
                btn.Size = UDim2.new(0, 72, 0, 24)
                btn.Position = UDim2.new(1, -80, 0.5, -12)
                btn.BackgroundColor3 = Color3.fromRGB(40, 36, 58)
                btn.BorderSizePixel = 0
                btn.Text = "1 / 2 / 3"
                btn.TextColor3 = Color3.fromRGB(220, 200, 255)
                btn.Font = Enum.Font.GothamBold
                btn.TextSize = 11
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
                btn.MouseButton1Click:Connect(function()
                    local n = ((_G.VexaMenuBgIndex or 1) % 3) + 1
                    setBg(n)
                    btn.Text = tostring(n) .. " / 3"
                end)
            end
        end)
    end

    local configPage = contentPages["Config"]

    local function mkStepperRow(page, labelText, minV, maxV, default, onChange)
        if type(labelText) == "string" and string.sub(labelText, 1, 8) == "_hidden_" then return function() end end
        local row = mkRow(page, 42)
        mkLabel(row, labelText)
        local value = _clamp(_floor(tonumber(default) or minV), minV, maxV)

        local function mkStepBtn(txt, xOff)
            local b = Instance.new("TextButton", row)
            b.Size = UDim2.new(0, 26, 0, 24)
            b.Position = UDim2.new(1, xOff, 0.5, -12)
            b.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
            b.BackgroundTransparency = 0.3
            b.BorderSizePixel = 0
            b.Text = txt
            b.TextColor3 = WHITE
            b.Font = Enum.Font.GothamBold
            b.TextSize = 18
            b.AutoButtonColor = false
            b.ZIndex = 9
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
            return b
        end
        local minus = mkStepBtn("-", -120)
        local plus = mkStepBtn("+", -34)

        local valLabel = Instance.new("TextLabel", row)
        valLabel.Size = UDim2.new(0, 52, 0, 24)
        valLabel.Position = UDim2.new(1, -90, 0.5, -12)
        valLabel.BackgroundTransparency = 1
        valLabel.Text = tostring(value) .. "%"
        valLabel.TextColor3 = WHITE
        valLabel.Font = Enum.Font.GothamBold
        valLabel.TextSize = 12
        valLabel.ZIndex = 9

        local function apply(v, force)
            v = _clamp(_floor(tonumber(v) or value), minV, maxV)
            if v == value and not force then return end
            value = v
            valLabel.Text = tostring(value) .. "%"
            if onChange then pcall(onChange, value) end
        end

        minus.MouseButton1Click:Connect(function() apply(value - 1) end)
        plus.MouseButton1Click:Connect(function() apply(value + 1) end)
        if _G.MoonSave then
            _G.MoonSave.register("S:" .. labelText, function() return value end, function(v)
                if tonumber(v) then apply(v, true) end
            end, 15)
        end
        return apply, valLabel
    end

    -- VEXA: Interface / scale / steal bar size / button style UI removed
    local setMenuSize = function() end
    local setMobileSize = function() end
    local setStealBarSize = function() end

    setLockUIVisual = mkToggle(configPage, "Lock", function(on)
        if type(toggleLockUI) == "function" then
            pcall(toggleLockUI, on == true)
        else
            uiLocked = on == true
        end
    end)

    local setSkipIntroVisual = function() end


    -- Reflect saved state on the toggle (ON = no intro next run)
    if type(setSkipIntroVisual) == "function" then
        setSkipIntroVisual(skipIntroEnabled == true)
    end
    -- the big save file must never switch Skip Intro back OFF behind the user's back:
    -- its own file decides; only "Reset Settings" is allowed to change it from here
    pcall(function()
        local item = _G.MoonSave and _G.MoonSave.items and _G.MoonSave.items["T:Skip Intro"]
        if item and type(item.set) == "function" then
            local originalSet = item.set
            item.set = function(v)
                if _G.MoonSave and _G.MoonSave._resettingAll then return originalSet(v) end
                if type(setSkipIntroVisual) == "function" then setSkipIntroVisual(skipIntroEnabled == true) end
            end
        end
    end)

    -- Hide Mobile Buttons + arrow list
    do
        local HIDE_ITEMS = {
            { key = "DropBR", label = "Drop" },
            { key = "AutoLeft", label = "Auto Left" },
            { key = "Aimbot", label = "Auto Bat" },
            { key = "AutoRight", label = "Auto Right" },
            { key = "TpDown", label = "TP Down" },
            { key = "Carry", label = "Carry Speed" },
            { key = "Lagger1", label = "Lagger Carry" },
            { key = "Lagger2", label = "Lagger Normal" },
            { key = "InstantReset", label = "Instant Reset" },
            { key = "AimbotBypass", label = "Aimbot Bypass" },
        }
        if type(_G.RivalHubMobileHideList) ~= "table" then
            _G.RivalHubMobileHideList = {}
        end

        setHideButtonsVisual = mkToggle(configPage, "Hide Mobile Buttons", function(on)
            toggleHideButtons(on == true)
        end)
        if setHideButtonsVisual then pcall(setHideButtonsVisual, hideButtonsEnabled == true) end

        local hideRow = nil
        for _, child in ipairs(configPage:GetChildren()) do
            if child:IsA("Frame") then
                local lbl = child:FindFirstChildWhichIsA("TextLabel")
                if lbl and lbl.Text == "Hide Mobile Buttons" then
                    hideRow = child
                end
            end
        end

        local ROW_H, GAP = 34, 6
        local HOLDER_H = #HIDE_ITEMS * ROW_H + (#HIDE_ITEMS - 1) * GAP + 8

        local hmHolder = Instance.new("Frame")
        hmHolder.Name = "Hide Mobile Buttons Options"
        hmHolder.BackgroundTransparency = 1
        hmHolder.Size = UDim2.new(1, 0, 0, 0)
        hmHolder.BorderSizePixel = 0
        hmHolder.LayoutOrder = (hideRow and hideRow.LayoutOrder or 0) + 1
        hmHolder.ZIndex = 7
        hmHolder.ClipsDescendants = true
        hmHolder.Visible = false
        hmHolder.Parent = configPage

        local hmList = Instance.new("UIListLayout")
        hmList.Padding = UDim.new(0, GAP)
        hmList.SortOrder = Enum.SortOrder.LayoutOrder
        hmList.HorizontalAlignment = Enum.HorizontalAlignment.Center
        hmList.Parent = hmHolder

        local hmPad = Instance.new("UIPadding")
        hmPad.PaddingTop = UDim.new(0, 4)
        hmPad.Parent = hmHolder

        local function expandHolder(open)
            local info = TweenInfo.new(0.22, Enum.EasingStyle.Quart, open and Enum.EasingDirection.Out or Enum.EasingDirection.In)
            local sx, ox = hmHolder.Size.X.Scale, hmHolder.Size.X.Offset
            hmHolder:SetAttribute("_expandToken", (hmHolder:GetAttribute("_expandToken") or 0) + 1)
            local token = hmHolder:GetAttribute("_expandToken")
            if open then
                hmHolder.Visible = true
                if hmHolder.Size.Y.Offset >= HOLDER_H then
                    hmHolder.Size = UDim2.new(sx, ox, 0, 0)
                end
                TS:Create(hmHolder, info, { Size = UDim2.new(sx, ox, 0, HOLDER_H) }):Play()
            else
                local tw = TS:Create(hmHolder, info, { Size = UDim2.new(sx, ox, 0, 0) })
                tw.Completed:Connect(function()
                    if hmHolder and hmHolder.Parent and hmHolder:GetAttribute("_expandToken") == token then
                        hmHolder.Visible = false
                    end
                end)
                tw:Play()
            end
        end

        for i, item in ipairs(HIDE_ITEMS) do
            local r = Instance.new("Frame")
            r.Name = "HideOpt_" .. item.key
            r.BackgroundColor3 = Color3.fromRGB(28, 30, 38)
            r.BackgroundTransparency = 0.35
            r.Size = UDim2.new(1, -8, 0, ROW_H)
            r.BorderSizePixel = 0
            r.LayoutOrder = i
            r.ZIndex = 8
            r.Parent = hmHolder
            Instance.new("UICorner", r).CornerRadius = UDim.new(0, 8)

            local lbl = Instance.new("TextLabel")
            lbl.BackgroundTransparency = 1
            lbl.Text = item.label
            lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            lbl.TextSize = 12
            lbl.Font = Enum.Font.GothamSemibold
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Position = UDim2.new(0, 12, 0, 0)
            lbl.Size = UDim2.new(1, -70, 1, 0)
            lbl.ZIndex = 9
            lbl.Parent = r

            local startOn = _G.RivalHubMobileHideList[item.key]
            if startOn == nil then startOn = true end

            local track = Instance.new("Frame")
            track.Name = "Track"
            track.BackgroundColor3 = startOn and Color3.fromRGB(140, 120, 255) or Color3.fromRGB(225, 55, 55)
            track.Size = UDim2.new(0, 42, 0, 20)
            track.Position = UDim2.new(1, -52, 0.5, -10)
            track.BorderSizePixel = 0
            track.ZIndex = 9
            track.Parent = r
            Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

            local knob = Instance.new("Frame")
            knob.Name = "Knob"
            knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            knob.Size = UDim2.new(0, 16, 0, 16)
            knob.Position = startOn and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
            knob.BorderSizePixel = 0
            knob.ZIndex = 10
            knob.Parent = track
            Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

            local function paint(on)
                on = on and true or false
                TS:Create(track, TweenInfo.new(0.15), {
                    BackgroundColor3 = on and Color3.fromRGB(140, 120, 255) or Color3.fromRGB(225, 55, 55)
                }):Play()
                TS:Create(knob, TweenInfo.new(0.15), {
                    Position = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
                }):Play()
            end

            local hit = Instance.new("TextButton")
            hit.BackgroundTransparency = 1
            hit.Size = UDim2.fromScale(1, 1)
            hit.Text = ""
            hit.ZIndex = 11
            hit.Parent = r
            hit.MouseButton1Click:Connect(function()
                local on = not (_G.RivalHubMobileHideList[item.key] ~= false)
                _G.RivalHubMobileHideList[item.key] = on
                paint(on)
                applyHideButtons(hideButtonsEnabled)
                if _G.MoonSave then _G.MoonSave.markDirty() end
            end)
            paint(startOn)
            _G.MoonSaveRefs.hidePainters[item.key] = paint
        end
        if _G.MoonSave then
            _G.MoonSave.register("V:Hide Mobile List", function()
                local out = {}
                for _, it in ipairs(HIDE_ITEMS) do
                    out[it.key] = _G.RivalHubMobileHideList[it.key] ~= false
                end
                return out
            end, function(t)
                if type(t) ~= "table" then return end
                for _, it in ipairs(HIDE_ITEMS) do
                    if t[it.key] ~= nil then
                        local on = t[it.key] == true
                        _G.RivalHubMobileHideList[it.key] = on
                        local p = _G.MoonSaveRefs.hidePainters[it.key]
                        if p then pcall(p, on) end
                    end
                end
                if type(applyHideButtons) == "function" then pcall(applyHideButtons, hideButtonsEnabled) end
            end, 15)
        end

        if hideRow then
            local hmArrow = Instance.new("TextButton")
            hmArrow.Name = "HideMobileArrow"
            hmArrow.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
            hmArrow.BackgroundTransparency = 0.15
            hmArrow.BorderSizePixel = 0
            hmArrow.Size = UDim2.new(0, 28, 0, 24)
            hmArrow.Position = UDim2.new(1, -104, 0.5, -12)
            hmArrow.Text = "▼"
            hmArrow.TextColor3 = Color3.fromRGB(255, 255, 255)
            hmArrow.TextSize = 14
            hmArrow.Font = Enum.Font.GothamBold
            hmArrow.AutoButtonColor = false
            hmArrow.ZIndex = 12
            hmArrow.Parent = hideRow
            Instance.new("UICorner", hmArrow).CornerRadius = UDim.new(0, 7)

            local hmExpanded = false
            hmArrow.MouseButton1Click:Connect(function()
                hmExpanded = not hmExpanded
                hmArrow.Text = hmExpanded and "▲" or "▼"
                expandHolder(hmExpanded)
            end)
        end
    end

    mkSect(configPage, "Management")

    local function mkFullBtn(parent, text, textColor)
        local row = mkRow(parent, 44)
        row.Size = UDim2.new(1, 0, 0, 44)
        local btn = Instance.new("TextButton", row)
        btn.Size = UDim2.new(1, -12, 0.8, 0)
        btn.Position = UDim2.new(0, 6, 0.1, 0)
        local BLUE = Color3.fromRGB(140, 120, 255)
        local BG = Color3.fromRGB(18, 28, 42)
        btn.BackgroundColor3 = BG
        btn.BorderSizePixel = 0
        btn.Text = text
        btn.TextColor3 = textColor or Color3.fromRGB(230, 240, 255)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 13
        btn.AutoButtonColor = false
        btn.ZIndex = 8
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = BLUE
        stroke.Thickness = 1.5
        stroke.Transparency = 0.35
        btn.MouseEnter:Connect(function()
            btn.BackgroundColor3 = BLUE
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end)
        btn.MouseLeave:Connect(function()
            btn.BackgroundColor3 = BG
            btn.TextColor3 = textColor or Color3.fromRGB(230, 240, 255)
        end)
        return btn
    end

    -- Apply loaded config toggles (Vexa Duels save)
    do
        local pend = _G._MoonHubPendingConfig
        if type(pend) == "table" and pend.Loaded and type(pend.Toggles) == "table" then
            local T = pend.Toggles
            if T["Anti Bat"] == true and type(startAntiBat) == "function" then
                pcall(startAntiBat)
                if setAntiBatVisual then pcall(setAntiBatVisual, true) end
            end
            if false and type(startAntiFling) == "function" then
                antiFlingEnabled = true
                pcall(startAntiFling)
                if setAntiFlingVisual then pcall(setAntiFlingVisual, true) end
            end
            if T["Anti Die"] == true then
                antiDieEnabled = true
                if setAntiDieVisual then pcall(setAntiDieVisual, true) end
                if AntiDieModule and AntiDieModule.start then pcall(AntiDieModule.start) end
            end
            if _G.AmbitiousTPRagdollEnabled == true and _G.AmbitiousTPRagdoll and _G.AmbitiousTPRagdoll.set then
                pcall(_G.AmbitiousTPRagdoll.set, true)
                if _G._RivalSetTPRagdollVisual then pcall(_G._RivalSetTPRagdollVisual, true) end
            end
            if type(antiRagdollMode) == "string" and antiRagdollMode ~= "off" and type(setAntiRagdollMode) == "function" then
                pcall(setAntiRagdollMode, antiRagdollMode)
                if _G.updateAntiRagdollUI then pcall(_G.updateAntiRagdollUI, antiRagdollMode) end
            end
            if hideButtonsEnabled == true and type(toggleHideButtons) == "function" then
                pcall(toggleHideButtons, true)
                if setHideButtonsVisual then pcall(setHideButtonsVisual, true) end
            end
            if mainUIScale and tonumber(uiScaleValue) then
                mainUIScale.Scale = uiScaleValue / 100
            end
            if type(applyFloatingButtonScale) == "function" then pcall(applyFloatingButtonScale) end
            if type(applyMobileButtonShape) == "function" then pcall(applyMobileButtonShape) end
            if pbScale and tonumber(stealBarScaleValue) then pbScale.Scale = stealBarScaleValue / 100 end
            if type(_G.RivalHubRefreshKeybinds) == "function" then pcall(_G.RivalHubRefreshKeybinds) end
        end
    end

    -- Auto-save is active (Vexa Duels config)


    local resetMobBtn = mkFullBtn(configPage, "RESET MOBILE BUTTONS")
    resetMobBtn.MouseButton1Click:Connect(function()
        pcall(function()
            if type(resetMobileButtonPositions) == "function" then
                resetMobileButtonPositions()
            elseif type(_G.RivalHubResetMobileButtons) == "function" then
                _G.RivalHubResetMobileButtons()
            end
        end)
        resetMobBtn.Text = "DONE"
        task.delay(1.0, function()
            if resetMobBtn and resetMobBtn.Parent then resetMobBtn.Text = "RESET MOBILE BUTTONS" end
        end)
    end)

    -- RESET SETTINGS: the whole script goes back to first-run state (save file deleted)
    local _resetLayoutConfirm = false
    local _resetLayoutTimer = nil
    local resetLayoutBtn = mkFullBtn(configPage, "RESET SETTINGS")
    resetLayoutBtn.MouseButton1Click:Connect(function()
        if not _resetLayoutConfirm then
            _resetLayoutConfirm = true
            resetLayoutBtn.Text = "CLICK AGAIN TO CONFIRM"
            if _resetLayoutTimer then task.cancel(_resetLayoutTimer) end
            _resetLayoutTimer = task.delay(3, function()
                _resetLayoutConfirm = false
                if resetLayoutBtn and resetLayoutBtn.Parent then
                    resetLayoutBtn.Text = "RESET SETTINGS"
                end
            end)
            return
        end
        if _resetLayoutTimer then task.cancel(_resetLayoutTimer); _resetLayoutTimer = nil end
        _resetLayoutConfirm = false
        resetLayoutBtn.Text = "RESETTING..."
        local ok, err = false, "save system not loaded"
        if _G.MoonSave and type(_G.MoonSave.resetAll) == "function" then
            local callOK, result = pcall(_G.MoonSave.resetAll)
            ok = callOK and result == true
            if not callOK then err = result
            elseif result ~= true then err = "reset or disk save failed" end
        end
        if not ok then warn("[Vexa Duels] Reset Settings: " .. tostring(err)) end
        resetLayoutBtn.Text = ok and "DONE" or "RESET FAILED"
        task.delay(1.2, function()
            if resetLayoutBtn and resetLayoutBtn.Parent then
                resetLayoutBtn.Text = "RESET SETTINGS"
            end
        end)
    end)

    local keyPage = contentPages["Keybinds"]
    mkSect(keyPage, "MOVEMENT KEYBINDS")
    addKeybindProp(keyPage, "Carry Mode", KB.CarryToggle, "CarryToggle")
    addKeybindProp(keyPage, "Lagger Mode", KB.LaggerMode, "LaggerMode")
    addKeybindProp(keyPage, "Auto Left", KB.AutoLeft, "AutoLeft")
    addKeybindProp(keyPage, "Auto Right", KB.AutoRight, "AutoRight")
    addKeybindProp(keyPage, "TP Down", KB.TPFloor, "TPFloor")
    addKeybindProp(keyPage, "Drop Brainrot", KB.DropBrainrot, "DropBrainrot")

    mkSect(keyPage, "COMBAT KEYBINDS")
    addKeybindProp(keyPage, "Auto Bat", KB.Aimbot, "Aimbot")
    do
        local kbBtn = addKeybindProp(keyPage, "Aimbot Bypass", KB.AimbotBypass, "AimbotBypass")
        _G.MoonAimbotBypassKeyRow = kbBtn and kbBtn.Parent or nil
        if _G.MoonAimbotBypassKeyRow then _G.MoonAimbotBypassKeyRow.Visible = (_G.MoonAimbotSplit == true) end
    end
    addKeybindProp(keyPage, "Instant Reset", KB.InstantReset, "InstantReset")

    mkSect(keyPage, "MENU KEYBINDS")
    addKeybindProp(keyPage, "Hide GUI", KB.GuiHide, "GuiHide")

    local spacer = Instance.new("Frame", keyPage)
    spacer.Size = UDim2.new(1, 0, 0, 16)
    spacer.BackgroundTransparency = 1
    spacer.LayoutOrder = getNextOrder(keyPage)
    spacer.ZIndex = 7

    -- Keep all five pages separate; each top tab owns its own controls.

    pbFrame = Instance.new("Frame", gui)
    pbFrame.Name = "VexaAutoStealHud"
    -- NXZ Packet Lagger style panel for Auto Steal
    local ICE = Color3.fromRGB(120, 175, 255)
    local PKT_BG = Color3.fromRGB(10, 12, 18)
    local PKT_SURFACE = Color3.fromRGB(22, 26, 36)
    local BAR_W, BAR_H = 300, 72
    pbFrame.Size = UDim2.new(0, BAR_W, 0, BAR_H)
    pbFrame.AnchorPoint = Vector2.new(0.5, 1)
    pbFrame.Position = UDim2.new(0.5, 0, 1, -24)
    pbFrame.BackgroundColor3 = PKT_BG
    pbFrame.BackgroundTransparency = 0
    pbFrame.BorderSizePixel = 0
    pbFrame.Active = true
    pbFrame.Visible = false
    pbFrame.ClipsDescendants = true
    pbFrame.ZIndex = 500
    Instance.new("UICorner", pbFrame).CornerRadius = UDim.new(0, 20)
    local mainStroke = Instance.new("UIStroke", pbFrame)
    mainStroke.Color = ICE
    mainStroke.Thickness = 2.2
    mainStroke.Transparency = 0.2
    local edgeInner = Instance.new("Frame", pbFrame)
    edgeInner.Size = UDim2.new(1, -4, 1, -4)
    edgeInner.Position = UDim2.fromOffset(2, 2)
    edgeInner.BackgroundTransparency = 1
    edgeInner.Active = false
    edgeInner.ZIndex = 501
    Instance.new("UICorner", edgeInner).CornerRadius = UDim.new(0, 18)
    local edgeStroke = Instance.new("UIStroke", edgeInner)
    edgeStroke.Color = Color3.fromRGB(185, 230, 255)
    edgeStroke.Thickness = 1
    edgeStroke.Transparency = 0.55
    if pbScale and pbScale.Parent then pcall(function() pbScale:Destroy() end) end
    pbScale = Instance.new("UIScale", pbFrame)
    pbScale.Scale = (tonumber(stealBarScaleValue) or 90) / 100

    local hudTitle = Instance.new("TextLabel", pbFrame)
    hudTitle.Name = "AutoStealTitle"
    hudTitle.Size = UDim2.new(1, -24, 0, 20)
    hudTitle.Position = UDim2.new(0, 12, 0, 8)
    hudTitle.BackgroundTransparency = 1
    hudTitle.Text = "AUTO STEAL"
    hudTitle.TextColor3 = Color3.fromRGB(245, 248, 255)
    hudTitle.Font = Enum.Font.GothamBlack
    hudTitle.TextSize = 14
    hudTitle.TextXAlignment = Enum.TextXAlignment.Left
    hudTitle.ZIndex = 510

    local fpsLabel = Instance.new("TextLabel", pbFrame)
    fpsLabel.Name = "FPSLabel"
    fpsLabel.Size = UDim2.new(0, 120, 0, 16)
    fpsLabel.Position = UDim2.new(0, 12, 0, 28)
    fpsLabel.BackgroundTransparency = 1
    fpsLabel.Text = "FPS: --"
    fpsLabel.TextColor3 = Color3.fromRGB(130, 145, 170)
    fpsLabel.Font = Enum.Font.GothamBold
    fpsLabel.TextSize = 12
    fpsLabel.TextXAlignment = Enum.TextXAlignment.Left
    fpsLabel.ZIndex = 510

    local pingLabel = Instance.new("TextLabel", pbFrame)
    pingLabel.Name = "PingLabel"
    pingLabel.Size = UDim2.new(0, 120, 0, 16)
    pingLabel.Position = UDim2.new(0, 120, 0, 28)
    pingLabel.BackgroundTransparency = 1
    pingLabel.Text = "PING: --"
    pingLabel.TextColor3 = Color3.fromRGB(130, 145, 170)
    pingLabel.Font = Enum.Font.GothamBold
    pingLabel.TextSize = 12
    pingLabel.TextXAlignment = Enum.TextXAlignment.Left
    pingLabel.ZIndex = 510

    progressPct = Instance.new("TextLabel", pbFrame)
    progressPct.Name = "ProgressPercent"
    progressPct.Size = UDim2.new(0, 60, 0, 16)
    progressPct.Position = UDim2.new(1, -72, 0, 28)
    progressPct.BackgroundTransparency = 1
    progressPct.Text = "0%"
    progressPct.TextColor3 = ICE
    progressPct.Font = Enum.Font.GothamBlack
    progressPct.TextSize = 12
    progressPct.TextXAlignment = Enum.TextXAlignment.Right
    progressPct.ZIndex = 510

    progressStatus = fpsLabel
    infoLabel = pingLabel

    local stealTrack = Instance.new("Frame", pbFrame)
    stealTrack.Name = "ProgressTrack"
    stealTrack.Size = UDim2.new(1, -24, 0, 14)
    stealTrack.Position = UDim2.new(0, 12, 1, -22)
    stealTrack.BackgroundColor3 = PKT_SURFACE
    stealTrack.BackgroundTransparency = 0
    stealTrack.BorderSizePixel = 0
    stealTrack.ClipsDescendants = true
    stealTrack.ZIndex = 510
    Instance.new("UICorner", stealTrack).CornerRadius = UDim.new(0, 8)
    local trackStroke = Instance.new("UIStroke", stealTrack)
    trackStroke.Color = Color3.fromRGB(50, 65, 95)
    trackStroke.Thickness = 1
    trackStroke.Transparency = 0.4

    progressFill = Instance.new("Frame", stealTrack)
    progressFill.Name = "ProgressFill"
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressFill.BackgroundColor3 = ICE
    progressFill.BorderSizePixel = 0
    progressFill.ZIndex = 511
    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(0, 8)
    local fillGrad = Instance.new("UIGradient", progressFill)
    fillGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 160, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(160, 210, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 175, 255)),
    })

    -- FPS + Ping live update (Vexa Duels style)
    do
        local fpsValue, frameCount, sampleStart = 0, 0, os.clock()
        RunService.RenderStepped:Connect(function()
            frameCount = frameCount + 1
            local now = os.clock()
            local elapsed = now - sampleStart
            if elapsed >= 0.5 then
                fpsValue = frameCount / elapsed
                frameCount = 0
                sampleStart = now
            end
        end)
        task.spawn(function()
            while pbFrame and pbFrame.Parent do
                local ping = 0
                pcall(function() ping = LP:GetNetworkPing() * 1000 end)
                if fpsLabel and fpsLabel.Parent then
                    fpsLabel.Text = string.format("FPS: %d", math.floor(fpsValue + 0.5))
                end
                if pingLabel and pingLabel.Parent then
                    pingLabel.Text = string.format("PING: %d", math.floor(ping + 0.5))
                end
                task.wait(0.5)
            end
        end)
    end

    drag(pbFrame)
    -- Restore last saved Auto Steal bar position (if any)
    if savedProgressBarPos then
        pcall(function()
            pbFrame.Position = savedProgressBarPos
        end)
    elseif _G.MoonSave and _G.MoonSave.get then
        local tpos = _G.MoonSave.get("P:Steal Bar")
        if type(tpos) == "table" then
            local xs, xo = tonumber(tpos.xs), tonumber(tpos.xo)
            local ys, yo = tonumber(tpos.ys), tonumber(tpos.yo)
            if xs and xo and ys and yo then
                savedProgressBarPos = UDim2.new(xs, xo, ys, yo)
                pbFrame.Position = savedProgressBarPos
            end
        end
    end

end

do
    local BAV2_ANG = "_GB_AngV"
    local BAV2_ATT = "_GB_Att"
    local BAV2_CLEAN = {
        "LockBAV","LockAngVel","LockBodyAtt","BatLock","LockBAVAtt",
        "AutoBatAtt","AutoBatAV","AntiBatDet","AntiAim","VelocityLock"
    }

    local V2 = {
        enabled = false,
        conn = nil,
        safetyConn = nil,
        target = nil,
        equipped = false,
        intendedVelocity = Vector3.zero,
        attachment = nil,
        angularVelocity = nil,
        speed = 58,
        swingRange = 12,
    }
    _G.__RivalHubBatV2 = V2

    local function cleanMovers(root)
        if not root then return end
        pcall(function()
            for _, n in ipairs(BAV2_CLEAN) do
                local c = root:FindFirstChild(n)
                if c then c:Destroy() end
            end
            for _, child in ipairs(root:GetChildren()) do
                if child.Name ~= BAV2_ANG and child.Name ~= BAV2_ATT then
                    local ln = child.Name:lower()
                    if ln:find("lockb") or ln:find("lockangv")
                       or ln:find("batlock") or ln:find("antiaim")
                       or ln:find("velocitylock") then
                        child:Destroy()
                    end
                end
            end
        end)
    end

    local function ensureAngular(root)
        if not root then return end
        pcall(function()
            local a = root:FindFirstChild(BAV2_ANG); if a then a:Destroy() end
            local b = root:FindFirstChild(BAV2_ATT); if b then b:Destroy() end
        end)
        local att = Instance.new("Attachment")
        att.Name = BAV2_ATT
        att.Parent = root
        local angV = Instance.new("AngularVelocity")
        angV.Name = BAV2_ANG
        angV.Attachment0 = att
        angV.RelativeTo = Enum.ActuatorRelativeTo.World
        angV.MaxTorque = math.huge
        angV.AngularVelocity = Vector3.zero
        angV.Parent = root
        V2.attachment = att
        V2.angularVelocity = angV
    end

    local function removeAngular()
        pcall(function() if V2.angularVelocity and V2.angularVelocity.Parent then V2.angularVelocity:Destroy() end end)
        pcall(function() if V2.attachment and V2.attachment.Parent then V2.attachment:Destroy() end end)
        V2.angularVelocity = nil
        V2.attachment = nil
    end

    local function pickTarget(root)
        local best, bestD = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local d = (hrp.Position - root.Position).Magnitude
                    if d < bestD then bestD = d; best = hrp end
                end
            end
        end
        return best, bestD
    end

    local function getBat(char)
        local eq = char and char:FindFirstChildOfClass("Tool")
        if eq then
            local n = eq.Name:lower()
            if n:find("bat") or n:find("slap") then return eq end
        end
        local bp = LP:FindFirstChildOfClass("Backpack")
        if bp then
            for _, t in ipairs(bp:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("bat") or n:find("slap") then return t end
                end
            end
        end
        return nil
    end

    local function stopBatV2()
        V2.enabled = false
        V2.equipped = false
        V2.target = nil
        if V2.conn then V2.conn:Disconnect(); V2.conn = nil end
        if V2.safetyConn then V2.safetyConn:Disconnect(); V2.safetyConn = nil end
        local c = LP.Character
        local root = c and c:FindFirstChild("HumanoidRootPart")
        if root then pcall(function() root.Velocity = root.Velocity * 0.3 end) end
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = true end
        if V2.angularVelocity then
            pcall(function() V2.angularVelocity.AngularVelocity = Vector3.zero end)
        end
        removeAngular()
        if _unsuppressBodyLock then pcall(_unsuppressBodyLock, true) end
    end

    local function startBatV2()
        stopBatV2()
        pcall(function() if _G.__RivalHubStopBatV3 then _G.__RivalHubStopBatV3() end end)
        pcall(function() if _G.__RivalHubStopBatV4 then _G.__RivalHubStopBatV4() end end)
        V2.enabled = true
        V2.equipped = false
        V2.target = nil
        V2.intendedVelocity = Vector3.zero
        V2.speed = tonumber(State and State.bypassBatSpeed) or 58
        if _suppressBodyLock then pcall(_suppressBodyLock) end

        local c = LP.Character
        local root = c and c:FindFirstChild("HumanoidRootPart")
        if root then
            cleanMovers(root)
            ensureAngular(root)
        end

        V2.conn = RunService.Heartbeat:Connect(function()
            if not V2.enabled then return end
            local char = LP.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp or not hum or hum.Health <= 0 then return end
            if _G.MoonHubHardHit and _G.MoonHubHardHit() then
                if V2.angularVelocity then pcall(function() V2.angularVelocity.AngularVelocity = Vector3.zero end) end
                return
            end

            cleanMovers(hrp)
            if not V2.angularVelocity or not V2.angularVelocity.Parent then
                ensureAngular(hrp)
            end

            if not V2.equipped then
                V2.equipped = true
                if not char:FindFirstChildOfClass("Tool") then
                    local b = getBat(char)
                    if b then pcall(function() hum:EquipTool(b) end) end
                end
            end

            local target, dist = pickTarget(hrp)
            if not target then
                V2.target = nil
                hum.AutoRotate = true
                if V2.angularVelocity then
                    V2.angularVelocity.AngularVelocity = Vector3.zero
                end
                return
            end
            V2.target = target

            local aimPos = target.Position
                + _G.MoonSafeFacingOffset(target, (target.Velocity.Magnitude < 0.1 and 1.5 or 5))
            local delta = aimPos - hrp.Position
            local flat  = Vector3.new(delta.X, 0, delta.Z)
            hum.AutoRotate = false

            if delta.Magnitude > 0.01 and flat.Magnitude > 0.01 then
                local curY   = hrp.Orientation.Y
                local yawD   = (math.deg(math.atan2(-flat.X, -flat.Z)) - curY + 180) % 360 - 180
                local curX   = hrp.Orientation.X
                local pitchD = (math.deg(math.atan2(delta.Y, flat.Magnitude)) - curX + 180) % 360 - 180
                local rotY   = math.clamp(math.rad(yawD)   * 40, -28, 28)
                local rotX   = math.clamp(math.rad(pitchD) * 40, -28, 28)
                local yawR   = math.rad(hrp.Orientation.Y)
                local fwd    = Vector3.new(math.cos(yawR), 0, -math.sin(yawR))
                V2.angularVelocity.AngularVelocity = Vector3.new(0, rotY, 0) + fwd * rotX
            else
                V2.angularVelocity.AngularVelocity = Vector3.zero
            end

            local spd = tonumber(State and State.bypassBatSpeed) or tonumber(V2.speed) or 58
            V2.intendedVelocity =
                (flat.Magnitude > 0.1 and flat.Unit * spd or Vector3.zero)
                + (math.abs(delta.Y) > 0.8
                    and Vector3.new(0, math.sign(delta.Y) * spd, 0)
                    or  Vector3.new(0, -2, 0))
            hrp.AssemblyLinearVelocity = V2.intendedVelocity
            hrp.Velocity = V2.intendedVelocity

            if flat.Magnitude > 0.3 then
                pcall(function() hum:Move(flat.Unit, false) end)
            else
                pcall(function() hum:Move(Vector3.zero, false) end)
            end

            if dist <= V2.swingRange then
                local bat = char:FindFirstChildOfClass("Tool")
                if bat and (bat.Name:lower():find("bat") or bat.Name:lower():find("slap")) then
                    pcall(function()
                        bat:Activate()
                        local re = bat:FindFirstChildWhichIsA("RemoteEvent")
                        if re then re:FireServer() end
                    end)
                end
            end
        end)

        V2.safetyConn = RunService.RenderStepped:Connect(function()
            if not V2.enabled then return end
            local char = LP.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum then return end

            if V2.target and V2.target.Parent then
                local delta = V2.target.Position - hrp.Position
                local flat = Vector3.new(delta.X, 0, delta.Z)
                if flat.Magnitude > 0.3 then
                    pcall(function() hum:Move(flat.Unit, false) end)
                end
                if math.abs(hrp.AssemblyLinearVelocity.X - V2.intendedVelocity.X) > 30
                   or math.abs(hrp.AssemblyLinearVelocity.Z - V2.intendedVelocity.Z) > 30 then
                    hrp.AssemblyLinearVelocity = V2.intendedVelocity
                end
            end

            local v = hrp.Velocity
            if math.abs(v.X) > 350 or math.abs(v.Z) > 350 then
                hrp.Velocity = V2.intendedVelocity
            end
            cleanMovers(hrp)
        end)
    end

    _G.__RivalHubStartBatV2 = startBatV2
    _G.__RivalHubStopBatV2  = stopBatV2
    _G.__RivalHubIsBatV2    = function() return V2.enabled == true end

    LP.CharacterAdded:Connect(function()
        task.wait(0.5)
        if V2.enabled then
            V2.equipped = false
            V2.target = nil
            local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                cleanMovers(hrp)
                ensureAngular(hrp)
            end
        end
    end)
end


-- Moon-style mobile buttons visibility (open/closed)
_G.RivalHubHideMobileButtons = _G.RivalHubHideMobileButtons == true
_G.RivalHubApplyMobileButtonsHidden = function()
    local hideAll = _G.RivalHubHideMobileButtons == true
    local panel = MobilePanel or _G.RivalHubMobilePanel
    if not panel then return end
    for _, d in ipairs(panel:GetDescendants()) do
        if d:IsA("TextButton") or d:IsA("ImageButton") then
            if hideAll then
                d.Visible = false
            else
                -- restore: if button was user-hidden via attribute keep it
                local forced = d:GetAttribute("RivalForceHidden")
                if forced == true then
                    d.Visible = false
                else
                    d.Visible = true
                end
            end
        end
    end
    if panel:IsA("ScreenGui") or panel:IsA("Frame") then
        -- panel itself stays; only buttons hide
    end
    if type(_G.MoonRefreshAimbotBypassUI) == "function" then pcall(_G.MoonRefreshAimbotBypassUI) end
end

function createMobilePanel()
    if not _G.RivalHubLogoAsset then
        _G.RivalHubLogoAsset = ""
        pcall(function()
            if type(resolveLogo) == "function" then
                _G.RivalHubLogoAsset = resolveLogo()
            end
        end)
    end
    local panel = Instance.new("ScreenGui")
    panel.Name = "RivalHubMobilePanel"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(panel) end end)
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local BTN_W, BTN_H = 54, 54
    local buttons = {}
    local buttonNames = {"DropBR", "AutoLeft", "Aimbot", "AutoRight", "TpDown", "Carry", "Lagger1", "Lagger2", "InstantReset", "AimbotBypass"}
    local buttonTexts = {"DROP\nBR", "AUTO\nLEFT", "AIM\nBOT", "AUTO\nRIGHT", "TP\nDOWN", "CARRY\nSPD", "LAGGER\nCARRY", "LAGGER\nNORMAL", "INSTANT\nRESET", "BAT\nBYPASS"}

    local function createButton(name, text, order, isToggle, callback)
        local btn = Instance.new("TextButton", panel)
        btn.Name = name
        btn.Size = UDim2.new(0, BTN_W, 0, BTN_H)
        btn.BackgroundColor3 = Color3.fromRGB(10,10,10)
        btn.BorderSizePixel = 0
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.ZIndex = 10

        local savedPos = savedButtonPositions[name]
        -- InstantReset + Lagger2 always use default grid (next to each other)
        if name == "InstantReset" or name == "Lagger2" then
            savedPos = nil
            savedButtonPositions[name] = nil
        end
        if savedPos and name ~= "AimbotBypass" and name ~= "Aimbot" and name ~= "InstantReset" then
            btn.Position = UDim2.new(0, savedPos.X or 0, 0, savedPos.Y or 0)
        else
            local defX, defY = getDefaultButtonPosition(name)
            btn.Position = UDim2.new(0, defX, 0, defY)
        end

        -- VEXA square buttons
        btn.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
        local corner = Instance.new("UICorner", btn)
        corner.CornerRadius = UDim.new(0, 0)

        local buttonImage = Instance.new("ImageLabel", btn)
        buttonImage.Name = "ButtonImage"
        buttonImage.Size = UDim2.new(1, 0, 1, 0)
        buttonImage.BackgroundTransparency = 1
        buttonImage.Image = ""
        buttonImage.ImageTransparency = 1
        buttonImage.Visible = false
        buttonImage.ScaleType = Enum.ScaleType.Crop
        buttonImage.ZIndex = 10
        btn.BackgroundTransparency = 0.55
        buttonImage.Active = false
        Instance.new("UICorner", buttonImage).CornerRadius = UDim.new(0, 18)

        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = Color3.fromRGB(70, 90, 130)
        stroke.Thickness = 1.5
        stroke.Transparency = 0.12
        stroke.Name = "NormalStroke"

        local label = Instance.new("TextLabel", btn)
        label.Name = "TextLabel"
        label.Size = UDim2.new(1, -6, 1, -6)
        label.Position = UDim2.fromOffset(3, 3)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.GothamBlack
        label.TextSize = 11
        label.TextScaled = true
        label.TextWrapped = true
        label.TextStrokeTransparency = 0.45
        label.TextStrokeColor3 = Color3.fromRGB(18, 20, 32)
        label.ZIndex = 11
        local textLimit = Instance.new("UITextSizeConstraint", label)
        textLimit.MinTextSize = 8
        textLimit.MaxTextSize = 12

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

        -- Match the reference script's per-button drag behavior:
        -- use the original touch input, a movement threshold, and keep at least
        -- half of each button visible at the screen edges.
        local dragging, dragInput, dragStart, startPos, startAbs, hasMoved = false, nil, nil, nil, nil, false
        local movedDistance = 0

        local function isPress(input)
            return input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch
        end

        btn.InputBegan:Connect(function(input)
            if not isPress(input) then return end
            -- fire right away on the very first touch, anywhere on the button
            if callback then
                task.spawn(function()
                    if isToggle then callback(setActive) else callback(setActive, active) end
                end)
            end
            if uiLocked then return end

            dragging = true
            dragInput = input
            dragStart = input.Position
            startPos = btn.Position
            startAbs = btn.AbsolutePosition
            hasMoved = false
            movedDistance = 0
            _isDraggingButton = false
        end)

        UIS.InputChanged:Connect(function(input)
            if not dragging then return end
            if uiLocked then
                dragging = false
                dragInput = nil
                _isDraggingButton = false
                return
            end

            local sameInput
            if dragInput and dragInput.UserInputType == Enum.UserInputType.Touch then
                sameInput = input == dragInput
            else
                sameInput = input.UserInputType == Enum.UserInputType.MouseMovement
            end
            if not sameInput then return end

            local delta = input.Position - dragStart
            movedDistance = delta.Magnitude
            if not hasMoved and movedDistance > 14 then
                hasMoved = true
                _isDraggingButton = true
            end

            if hasMoved then
                local camera = workspace.CurrentCamera
                local viewport = camera and camera.ViewportSize or Vector2.new(1920, 1080)
                local size = btn.AbsoluteSize
                local nx = math.clamp(startAbs.X + delta.X, -size.X / 2, viewport.X - size.X / 2)
                local ny = math.clamp(startAbs.Y + delta.Y, -size.Y / 2, viewport.Y - size.Y / 2)

                local scaleObj = btn:FindFirstChildOfClass("UIScale")
                local scale = scaleObj and math.max(scaleObj.Scale, 0.01) or 1
                btn.Position = UDim2.fromOffset(
                    startPos.X.Offset + (nx - startAbs.X) / scale,
                    startPos.Y.Offset + (ny - startAbs.Y) / scale
                )
            end
        end)

        local function finishMobileDrag(input)
            if not dragging then return end
            local released = input == dragInput
                or (dragInput and dragInput.UserInputType == Enum.UserInputType.MouseButton1
                    and input.UserInputType == Enum.UserInputType.MouseButton1)
            if not released then return end

            dragging = false
            dragInput = nil

            if hasMoved then
                savedButtonPositions[name] = {
                    X = btn.Position.X.Offset,
                    Y = btn.Position.Y.Offset
                }
            end

            hasMoved = false
            movedDistance = 0
            _isDraggingButton = false
        end

        btn.InputEnded:Connect(finishMobileDrag)
        UIS.InputEnded:Connect(finishMobileDrag)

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
                if _autoToggleDebounced() then return end
                autoLeftEnabled = not autoLeftEnabled
                if autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
                setActive((autoLeftEnabled or moonPendingCarryResume == "AutoLeft"))
                if autoLeftSetVisual then autoLeftSetVisual((autoLeftEnabled or moonPendingCarryResume == "AutoLeft")) end
            end
        elseif name == "AutoBat" then
            callback = function(setActive)
                if not autoBatEnabled then enableAutoBat() else disableAutoBat() end
                setActive(autoBatEnabled or moonPendingCarryResume == "AutoBat")
            end
        elseif name == "AutoRight" then
            callback = function(setActive)
                if _autoToggleDebounced() then return end
                autoRightEnabled = not autoRightEnabled
                if autoRightEnabled then startAutoRight() else stopAutoRight() end
                setActive((autoRightEnabled or moonPendingCarryResume == "AutoRight"))
                if autoRightSetVisual then autoRightSetVisual((autoRightEnabled or moonPendingCarryResume == "AutoRight")) end
            end
        elseif name == "TpDown" then
            callback = function(setActive)
                doTpDown()
                setActive(true)
                task.delay(0.2, function() setActive(false) end)
            end
        elseif name == "Carry" then
            callback = function(setActive)
                setSpeedMode(getCurrentSpeedModeName() == "Carry" and "Normal" or "Carry")
            end
        elseif name == "Lagger1" then
            callback = function(setActive)
                setSpeedMode(getCurrentSpeedModeName() == "Lagger Carry" and "Normal" or "Lagger Carry")
            end
        elseif name == "Lagger2" then
            callback = function(setActive)
                setSpeedMode(getCurrentSpeedModeName() == "Lagger" and "Normal" or "Lagger")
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
        elseif name == "Aimbot" then
            callback = function(setActive)
                local S = _G.RivalSmartAimbot
                if not S then return end
                -- Normal aimbot only
                if S.enabled and S.forced ~= "bypass" then
                    S.stop()
                elseif S.enabled then
                    S.forced = nil
                    if S.applyMode and S.desiredMode then pcall(function() S.applyMode(S.desiredMode()) end) end
                else
                    if S.start then S.start("normal") else S.toggle() end
                end
                if S.refreshButtons then S.refreshButtons()
                else setActive(S.enabled == true and S.forced ~= "bypass") end
            end
        elseif name == "AimbotBypass" then
            callback = function(setActive)
                local S = _G.RivalSmartAimbot
                if not S then setActive(false); return end
                S.split = true
                if type(S.toggleBypass) == "function" then
                    S.toggleBypass()
                elseif S.start then
                    if S.enabled and S.forced == "bypass" then S.stop()
                    else S.start("bypass") end
                end
                if S.refreshButtons then S.refreshButtons()
                else setActive(S.enabled == true and S.forced == "bypass") end
            end
        elseif name == "InstantReset" then
            callback = function(setActive)
                -- one-shot: flash ON, run the reset, back to the idle look
                setActive(true)
                if type(_G.AmbitiousInstantReset) == "function" then
                    task.spawn(_G.AmbitiousInstantReset)
                end
                task.delay(0.3, function() setActive(false) end)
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
        if name == "Aimbot" then mobSetAimbot = setActive end
        if name == "AimbotBypass" then mobSetAimbotBypass = setActive end
        if name == "InstantReset" then mobSetInstantReset = setActive end
    end
    -- VEXA: always show BAT BYPASS floating button
    _G.RivalHubMobilePanel = panel
    _G.MoonAimbotSplit = true
    pcall(function()
        if type(_G.MoonRefreshAimbotBypassUI) == "function" then
            _G.MoonRefreshAimbotBypassUI()
        end
        local b = panel:FindFirstChild("AimbotBypass")
        if b then
            b.Visible = true
            b.Active = true
            b:SetAttribute("RivalForceHidden", false)
        end
    end)

    if buttons.AutoBat and buttons.AutoBat.setActive then buttons.AutoBat.setActive(autoBatEnabled) end
    if buttons.AutoLeft and buttons.AutoLeft.setActive then buttons.AutoLeft.setActive(autoLeftEnabled) end
    if buttons.AutoRight and buttons.AutoRight.setActive then buttons.AutoRight.setActive(autoRightEnabled) end
    if buttons.Carry and buttons.Carry.setActive then buttons.Carry.setActive(speedMode) end
    if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(laggerCarryToggled) end
    if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(laggerToggled) end
    if buttons.BatV2 and buttons.BatV2.setActive then
        buttons.BatV2.setActive(_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() or false)
    end
    if buttons.Aimbot and buttons.Aimbot.setActive then
        buttons.Aimbot.setActive(_G.RivalSmartAimbot and _G.RivalSmartAimbot.enabled == true or false)
    end

    return panel
end


local _bootErrors = {}

local function _bootSection(name, fn)
    local startedAt = os.clock()
    print("[Vexa Duels Boot] Iniciando:", name)
    local ok, err = pcall(fn)
    local elapsed = os.clock() - startedAt
    if not ok then
        print("[Vexa Duels Boot] FALLÓ:", name, tostring(err), string.format("(%.2fs)", elapsed))
        table.insert(_bootErrors, {name = name, err = tostring(err)})
        warn("[Vexa Duels Boot] Error en '" .. name .. "': " .. tostring(err))
    else
        print("[Vexa Duels Boot] OK:", name, string.format("(%.2fs)", elapsed))
    end
    return ok
end

_bootSection("buildGui", function()
    buildGui()
end)

if gui and main then

    _bootSection("createMobilePanel", function()
        MobilePanel = createMobilePanel()
        _G.RivalHubMobilePanel = MobilePanel
        if type(_G.RivalHubApplyMobileButtonsHidden) == "function" then
            pcall(_G.RivalHubApplyMobileButtonsHidden)
        end
        if type(applyMobileButtonShape) == "function" then pcall(applyMobileButtonShape) end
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

    
-- First-run safety: force features OFF only when there is NO save to restore.
-- If MoonSave already loaded a file, skip this wipe so restore is not racing it.
task.defer(function()
    pcall(function()
        local hasSave = false
        pcall(function()
            local MS = _G.MoonSave
            if type(MS) == "table" and type(MS.data) == "table" and type(MS.data.values) == "table" then
                local n = 0
                for _ in pairs(MS.data.values) do n = n + 1; if n > 0 then break end end
                hasSave = n > 0
            end
            if type(_G.MoonSaveMemory) == "string" and #_G.MoonSaveMemory > 2 then hasSave = true end
        end)
        if hasSave then
            return -- MoonSave.restore() will apply real saved state
        end
        speedMode = false
        laggerToggled = false
        laggerCarryToggled = false
        antiRagdollMode = "off"
        if _G.updateAntiRagdollUI then pcall(_G.updateAntiRagdollUI, "off") end
        antiDieEnabled = false
        antiBatEnabled = false
        antiFlingEnabled = false
        antiVoidEnabled = false
        if _G.AmbitiousAntiVoid then pcall(_G.AmbitiousAntiVoid.setEnabled, false) end
        autoLeftEnabled = false
        autoRightEnabled = false
        autoBatEnabled = false
        antiLagEnabled = false
        medusaCounterEnabled = false
        batCounterEnabled = false
        batCounterMode = 3
        stretchEnabled = false
        espEnabled = false
        espLineEnabled = false
        vividGraphicsEnabled = false
        hideButtonsEnabled = false
        bodyLockEnabled = false
        jumpEnabled = false
        if CONFIG then CONFIG.AUTO_STEAL_ENABLED = false end
        if type(Steal) == "table" then Steal.AutoStealEnabled = false end
        if type(stopAutoSteal) == "function" then stopAutoSteal() end
        if type(stopAntiBat) == "function" then stopAntiBat() end
        if type(stopAntiFling) == "function" then stopAntiFling() end
        if type(disableAutoBat) == "function" then disableAutoBat() end
        if type(stopAutoLeft) == "function" then stopAutoLeft() end
        if type(stopAutoRight) == "function" then stopAutoRight() end
        if type(disableESP) == "function" then disableESP() end
        if type(disableVividGraphics) == "function" then disableVividGraphics() end
        if type(stopBodyLock) == "function" then stopBodyLock() end
        if type(disableAntiLag) == "function" then disableAntiLag() end
        if InfiniteJump and type(InfiniteJump.stop) == "function" then InfiniteJump.stop() end
        if AntiDieModule and type(AntiDieModule.stop) == "function" then pcall(AntiDieModule.stop) end
        if _G.__RivalHubStopBatV2 then pcall(_G.__RivalHubStopBatV2) end
        if type(stopAnimPack) == "function" then pcall(stopAnimPack) end
        -- UI visuals OFF
        local offs = {
            autoBatSetVisual, autoLeftSetVisual, autoRightSetVisual,
            setBatCounterVisual, setMedusaVisual, setAntiLagVisual,
            setAntiDieVisual, setAntiBatVisual, setAntiFlingVisual, setAntiVoidVisual, setAntiRagVisual,
            setESPVIsual, setESPLineVisual, setVividVisual, setHideButtonsVisual,
            bodyLockSetVisual, infJumpSetVisual, mobSetAutoBat, mobSetAutoLeft,
            mobSetAutoRight, mobSetBatV2, mobSetCarry, mobSetLagger1, mobSetLagger2,
        }
        for _, fn in ipairs(offs) do
            if type(fn) == "function" then pcall(fn, false) end
        end
        if type(refreshSpeedModeLabel) == "function" then pcall(refreshSpeedModeLabel) end
        if type(updateProgressBarVisibility) == "function" then pcall(updateProgressBarVisibility) end
    end)
end)

if #_bootErrors > 0 then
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
                Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
                local stroke = Instance.new("UIStroke", frame)
                stroke.Color = Color3.fromRGB(255, 80, 90)
                stroke.Thickness = 1.5

                local title = Instance.new("TextLabel", frame)
                title.Size = UDim2.new(1, -20, 0, 24)
                title.Position = UDim2.new(0, 10, 0, 8)
                title.BackgroundTransparency = 1
                title.Text = "⚠ Vexa Duels: " .. #_bootErrors .. " sección(es) fallaron"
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
                Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 6)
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
                Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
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
    warn("[Vexa Duels Boot] Fatal: buildGui falló. El script no puede continuar.")
end

if LP and LP.CharacterAdded then
    pcall(function()
        local _respawnQueue = 0
        LP.CharacterAdded:Connect(function(char)
            pcall(function()
                _respawnQueue = _respawnQueue + 1
                local myId = _respawnQueue

                if stealConnection then stealConnection:Disconnect(); stealConnection = nil end
                isStealing = false
                -- flags follow the visuals (stopAutoLeft/Right paint OFF), so a
                -- respawn / Instant Reset never leaves a "ghost ON" state behind
                autoLeftEnabled = false
                autoRightEnabled = false
                if stopAutoLeft then stopAutoLeft() end
                if stopAutoRight then stopAutoRight() end
                if stopBatCounter then stopBatCounter() end
                        if stopMedusaCounter then stopMedusaCounter() end
                if stopDropBrainrot then stopDropBrainrot() end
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
                if currentAnimPack ~= "Off" then task.wait(0.3); startAnimPack(currentAnimPack) end

                updateProgressBarVisibility()
                refreshSpeedModeLabel()

                -- after a respawn / Instant Reset: every mobile button + menu row
                -- shows the real state, hidden buttons stay hidden
                pcall(function() if type(resetMovementState) == "function" then resetMovementState() end end)
                pcall(function()
                    if mobSetAimbot then mobSetAimbot(_G.RivalSmartAimbot and _G.RivalSmartAimbot.enabled == true or false) end
                    if mobSetAutoBat then mobSetAutoBat(autoBatEnabled == true) end
                    if mobSetInstantReset then mobSetInstantReset(false) end
                    if mobSetDropBR then mobSetDropBR(false) end
                    if mobSetTpDown then mobSetTpDown(false) end
                end)
                pcall(function() if type(applyHideButtons) == "function" then applyHideButtons(hideButtonsEnabled == true) end end)
                pcall(function() if type(applyMobileButtonShape) == "function" then applyMobileButtonShape() end end)
                if AntiDieModule.enabled and not _G._AmbitiousInstantResetBusy then
                    pcall(_antiDieRefresh)
                end

                pcall(function() applyOutfitByIndex(currentOutfitIndex) end)
                if outfitSelectorLabel and OUTFITS[currentOutfitIndex] then
                    outfitSelectorLabel.Text = OUTFITS[currentOutfitIndex].label
                end
            end)
        end)
    end)
end

local lastLaggerToggle = 0
local LAGGER_COOLDOWN = 0.12

if _G._RivalMainInputConn then pcall(function() _G._RivalMainInputConn:Disconnect() end) end
_G._RivalMainInputConn = UIS.InputBegan:Connect(function(input, gpe)
    if input == _G.RivalHubBindConsumedInput then return end
    if UIS:GetFocusedTextBox() then return end

    local isMB3 = input.UserInputType == Enum.UserInputType.MouseButton3
    local isKb = input.UserInputType == Enum.UserInputType.Keyboard
    local isGp = isGamepadInput and isGamepadInput(input)
    if not isMB3 and not isKb and not isGp then return end
    if isKb and input.KeyCode == Enum.KeyCode.Unknown then return end

    local kc = input.KeyCode
    -- Never shadow global KB with a broken reference
    do
        local live = _G.RivalHubKB
        if type(live) == "table" then
            for id, entry in pairs(live) do
                if type(KB) == "table" then KB[id] = entry end
            end
        end
    end

    -- Keybind rebind handled ONLY by Ambitious listener at file end
    if _G.RivalHubKeySysListenId or (KeySys and KeySys.listenId) or _anyKeyListening then
        return -- don't fire features while binding
    end


    -- Toggle UI first (works even if gpe, like Vexa Duels LeftControl)
    if KB and KB.GuiHide and kbMatch(KB.GuiHide, kc) then
        if _G.RivalHubGuiOpen then
            if type(hideGui) == "function" then hideGui() end
        else
            if type(showGui) == "function" then showGui() end
        end
        return
    end

    -- gpe ignored on purpose: the game/GUI often marks keys as processed and the bind silently dies.
    -- Typing in a TextBox / chat is already blocked at the top of this handler.
    if not isBindableInput(input) then return end

    -- Sync KB entries from RivalBindMap so matches always see latest bind
    if type(_G.RivalBindMap) == "table" and type(KB) == "table" then
        for id, bound in pairs(_G.RivalBindMap) do
            if type(KB[id]) ~= "table" then KB[id] = { kb = nil, gp = nil } end
            if bound == "MB3" then
                KB[id].kb = "MB3"; KB[id].gp = nil
            elseif typeof(bound) == "EnumItem" then
                local isPad = tostring(bound):find("Button") or tostring(bound):find("DPad")
                if isPad then KB[id].gp = bound; KB[id].kb = nil
                else KB[id].kb = bound; KB[id].gp = nil end
            end
        end
    end

    if kbMatch(KB.InstantReset, kc) or kbMatch("InstantReset", kc) then
        if type(_G.AmbitiousInstantReset) == "function" then
            task.spawn(_G.AmbitiousInstantReset)
        end
        if mobSetInstantReset then
            pcall(mobSetInstantReset, true)
            task.delay(0.3, function() if mobSetInstantReset then pcall(mobSetInstantReset, false) end end)
        end
        return
    end
    if kbMatch(KB.LaggerMode, kc) or kbMatch("LaggerMode", kc) then
        if _tick() - lastLaggerToggle >= LAGGER_COOLDOWN then
            lastLaggerToggle = _tick()
            setSpeedMode(getCurrentSpeedModeName() == "Lagger Carry" and "Lagger" or "Lagger Carry")
        end
        return
    end
    if kbMatch(KB.CarryToggle, kc) or kbMatch("CarryToggle", kc) then
        setSpeedMode(getCurrentSpeedModeName() == "Carry" and "Normal" or "Carry"); return
    end
    if kbMatch(KB.DropBrainrot, kc) or kbMatch("DropBrainrot", kc) then
        if autoBatEnabled then return end
        if mobSetDropBR then pcall(mobSetDropBR, true) end
        executeDropWithToggle(function(v)
            if dropBrainrotSetVisual then dropBrainrotSetVisual(v) end
        end)
        task.delay(0.3, function() if mobSetDropBR then pcall(mobSetDropBR, false) end end)
        return
    end
    if kbMatch(KB.TPFloor, kc) or kbMatch("TPFloor", kc) then
        doTpDown()
        if mobSetTpDown then pcall(mobSetTpDown, true) end
        task.delay(0.2, function() if mobSetTpDown then pcall(mobSetTpDown, false) end end)
        return
    end
    if kbMatch(KB.AutoLeft, kc) or kbMatch("AutoLeft", kc) then
        if _autoToggleDebounced() then return end
        autoLeftEnabled = not autoLeftEnabled
        if autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
        if autoLeftSetVisual then autoLeftSetVisual((autoLeftEnabled or moonPendingCarryResume == "AutoLeft")) end
        if mobSetAutoLeft then mobSetAutoLeft((autoLeftEnabled or moonPendingCarryResume == "AutoLeft")) end
        return
    end
    if kbMatch(KB.AutoRight, kc) or kbMatch("AutoRight", kc) then
        if _autoToggleDebounced() then return end
        autoRightEnabled = not autoRightEnabled
        if autoRightEnabled then startAutoRight() else stopAutoRight() end
        if autoRightSetVisual then autoRightSetVisual((autoRightEnabled or moonPendingCarryResume == "AutoRight")) end
        if mobSetAutoRight then mobSetAutoRight((autoRightEnabled or moonPendingCarryResume == "AutoRight")) end
        return
    end
    if kbMatch(KB.Aimbot, kc) or kbMatch("Aimbot", kc) then
        if _G.RivalSmartAimbot then
            _G.RivalSmartAimbot.toggle()
            if _G.RivalSmartAimbot.refreshButtons then _G.RivalSmartAimbot.refreshButtons()
            elseif mobSetAimbot then mobSetAimbot(_G.RivalSmartAimbot.enabled == true) end
        end
        return
    end
    if _G.MoonAimbotSplit == true and (kbMatch(KB.AimbotBypass, kc) or kbMatch("AimbotBypass", kc)) then
        local S = _G.RivalSmartAimbot
        if S and S.split and S.toggleBypass then
            S.toggleBypass()
            if S.refreshButtons then S.refreshButtons() end
        end
        return
    end
end)

-- Removed the old always-on bat/Medusa cosmetic overrides.
-- Clean residual replicas left by an earlier execution of this script.
do
    local Players = game:GetService("Players")
    local player = Players.LocalPlayer
    local function cleanTool(tool)
        if not tool or not tool:IsA("Tool") then return end
        local handle = tool:FindFirstChild("Handle")
        local swordReplica = handle and handle:FindFirstChild("ShelSwordReplica")
        if swordReplica then
            pcall(function() swordReplica:Destroy() end)
            -- The previous cosmetic hid the original bat handle.
            pcall(function() handle.Transparency = 0 end)
        end

        local skinFolder = tool:FindFirstChild("ShelMedusaBombSkin")
        local hadMedusaSkin = tool:GetAttribute("ShelMedusaBombSkin") == true or skinFolder ~= nil
        local hadCustomSound = false
        for _, obj in ipairs(tool:GetDescendants()) do
            if obj:IsA("Sound") and (obj.Name == "ShelBombSound" or obj.Name == "ShelCustomToolSound") then
                hadCustomSound = true
                break
            end
        end
        if hadMedusaSkin or hadCustomSound then
            for _, obj in ipairs(tool:GetDescendants()) do
                if hadMedusaSkin and obj:IsA("BasePart") and not (skinFolder and obj:IsDescendantOf(skinFolder)) then
                    pcall(function() obj.LocalTransparencyModifier = 0 end)
                elseif obj:IsA("Sound") and obj.Name ~= "ShelBombSound" and obj.Name ~= "ShelCustomToolSound" then
                    pcall(function() if obj.Volume == 0 then obj.Volume = 1 end end)
                end
            end
        end
        if skinFolder then pcall(function() skinFolder:Destroy() end) end
        pcall(function() tool:SetAttribute("ShelMedusaBombSkin", nil) end)

        for _, obj in ipairs(tool:GetDescendants()) do
            if obj:IsA("Sound") and (obj.Name == "ShelBombSound" or obj.Name == "ShelCustomToolSound") then
                pcall(function() obj:Destroy() end)
            end
        end
    end
    local function cleanContainer(container)
        if not container then return end
        for _, child in ipairs(container:GetChildren()) do cleanTool(child) end
    end
    if player then
        cleanContainer(player.Character)
        cleanContainer(player:FindFirstChildOfClass("Backpack"))
    end
    _G.ShelSwordVisual = nil
    _G.ShelSwordSound = nil
    _G.ShelBombSound = nil
    _G.ShelMedusaSkin = nil
    _G.ShelSwordRainbowParts = {}
    _G.ShelSwordRainbowSpeed = nil
end


-- ============================================================
-- SINGLE KEYBIND LISTENER (Ambitious-style) — one system only
-- ============================================================
do
    local UIS = game:GetService("UserInputService")

    -- Ensure map exists
    _G.RivalBindMap = _G.RivalBindMap or {}
    local defaults = {
        DropBrainrot = Enum.KeyCode.X,
        AutoLeft = Enum.KeyCode.Z,
        AutoRight = Enum.KeyCode.C,
        TPFloor = Enum.KeyCode.F,
        GuiHide = Enum.KeyCode.LeftControl,
        CarryToggle = Enum.KeyCode.Q,
        LaggerMode = Enum.KeyCode.R,
        Aimbot = Enum.KeyCode.E,
        InstantReset = Enum.KeyCode.G,
        AimbotBypass = Enum.KeyCode.V,
    }
    for id, k in pairs(defaults) do
        if _G.RivalBindMap[id] == nil then _G.RivalBindMap[id] = k end
    end

    local function keyName(key)
        if key == nil then return "None" end
        if key == "MB3" then return "MB3" end
        return tostring(key):gsub("Enum.KeyCode.", ""):gsub("Button", "BTN "):gsub("DPad", "DPad ")
    end

    local function syncKB(id, bound)
        if type(KB) ~= "table" then return end
        if type(KB[id]) ~= "table" then KB[id] = { kb = nil, gp = nil } end
        if bound == nil then
            KB[id].kb = nil; KB[id].gp = nil
        elseif bound == "MB3" then
            KB[id].kb = "MB3"; KB[id].gp = nil
        else
            KB[id].kb = bound; KB[id].gp = nil
        end
    end

    local function refreshAll()
        if type(KeySys) ~= "table" or type(KeySys.buttons) ~= "table" then return end
        local listenId = _G.RivalHubKeySysListenId
        for id, btn in pairs(KeySys.buttons) do
            if typeof(btn) == "Instance" then
                if listenId == id then
                    btn.Text = "Press..."
                    pcall(function() btn.TextColor3 = Color3.fromRGB(255, 255, 255) end)
                else
                    btn.Text = keyName(_G.RivalBindMap[id])
                    pcall(function() btn.TextColor3 = Color3.fromRGB(255, 255, 255) end)
                end
            end
        end
    end

    -- Push map into KB now
    for id, bound in pairs(_G.RivalBindMap) do
        syncKB(id, bound)
    end

    if _G._RivalSingleKeyConn then pcall(function() _G._RivalSingleKeyConn:Disconnect() end) end
    _G._RivalSingleKeyConn = UIS.InputBegan:Connect(function(input, gameProcessed)
        local targetKey = _G.RivalHubKeySysListenId
        if not targetKey then return end

        local isMB3 = input.UserInputType == Enum.UserInputType.MouseButton3
        local isKb = input.UserInputType == Enum.UserInputType.Keyboard
        local isGp = tostring(input.UserInputType):find("Gamepad") ~= nil

        -- While listening: ignore gameProcessed (Ambitious)
        if UIS:GetFocusedTextBox() then return end
        if not isMB3 and not isKb and not isGp then return end
        if isKb and input.KeyCode == Enum.KeyCode.Unknown then return end

        local started = _G.RivalHubListenStarted or 0
        if tick() - started < 0.02 then return end

        -- same InputObject reaches the main handler too: tell it to ignore this press
        _G.RivalHubBindConsumedInput = input
        task.defer(function()
            if _G.RivalHubBindConsumedInput == input then _G.RivalHubBindConsumedInput = nil end
        end)

        if isKb and input.KeyCode == Enum.KeyCode.Escape then
            _G.RivalHubKeySysListenId = nil
            _anyKeyListening = false
            if KeySys then KeySys.listenId = nil end
            refreshAll()
            return
        end

        if isKb and (input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Delete) then
            _G.RivalBindMap[targetKey] = nil
            syncKB(targetKey, nil)
            _G.RivalHubKeySysListenId = nil
            _anyKeyListening = false
            if KeySys then KeySys.listenId = nil end
            refreshAll()
            return
        end

        local pressed = isMB3 and "MB3" or input.KeyCode

        -- clear duplicates
        for id, bound in pairs(_G.RivalBindMap) do
            if id ~= targetKey and bound == pressed then
                _G.RivalBindMap[id] = nil
                syncKB(id, nil)
            end
        end

        _G.RivalBindMap[targetKey] = pressed
        syncKB(targetKey, pressed)
        _G.RivalLastBind = { id = targetKey, key = pressed, name = keyName(pressed) }
        _G.RivalHubKeySysListenId = nil
        _anyKeyListening = false
        if KeySys then KeySys.listenId = nil end
        refreshAll()
    end)

    -- Refresh button labels after GUI ready
    task.spawn(function()
        for _ = 1, 100 do
            if type(KeySys) == "table" and type(KeySys.buttons) == "table" then
                local n = 0
                for _ in pairs(KeySys.buttons) do n += 1 end
                if n > 0 then
                    refreshAll()
                    break
                end
            end
            task.wait(0.1)
        end
    end)

    _G.RivalRefreshKeybinds = refreshAll
end

-- ##############################################################################
-- # ANTI BAT DETECTOR — enemy head tag "ANTI BAT" (ported 1:1 from MoonHub_v2)
-- # + SMART AIMBOT. Wrapped in its own function: own 200-locals budget.
-- ##############################################################################
;(function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local localPlayer = Players.LocalPlayer

local ANTI_BAT_TAG_NAME = "YassinAntiBatHeadTag"
local ANTI_BAT_ATTR = "YassinAntiBat"

function _YassinInternal_destroyAntiBatTagOnChar(char)
    if not char then return end
    local head = char:FindFirstChild("Head")
    if head then
        local old = head:FindFirstChild(ANTI_BAT_TAG_NAME)
        if old then pcall(function() old:Destroy() end) end
    end
    local old2 = char:FindFirstChild(ANTI_BAT_TAG_NAME)
    if old2 then pcall(function() old2:Destroy() end) end
end

function _YassinInternal_createEnemyAntiBatTag(char)
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end
    local existing = head:FindFirstChild(ANTI_BAT_TAG_NAME)
    if existing and existing:IsA("BillboardGui") then return existing end
    _YassinInternal_destroyAntiBatTagOnChar(char)
    local bb = Instance.new("BillboardGui")
    bb.Name = ANTI_BAT_TAG_NAME
    bb.Adornee = head
    bb.Size = UDim2.new(0, 120, 0, 36)
    bb.StudsOffset = Vector3.new(0, 3.15, 0)
    bb.AlwaysOnTop = true
    bb.MaxDistance = math.huge
    bb.AlwaysOnTop = true
    bb.Parent = head

    local box = Instance.new("Frame")
    box.Name = "Box"
    box.Size = UDim2.new(1, 0, 1, 0)
    box.BackgroundColor3 = Color3.fromRGB(20, 8, 28)
    box.BackgroundTransparency = 0.15
    box.BorderSizePixel = 0
    box.Parent = bb
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
    local stroke = Instance.new("UIStroke", box)
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Thickness = 2
    stroke.Transparency = 0.1

    local lbl = Instance.new("TextLabel")
    lbl.Name = "Label"
    lbl.Size = UDim2.new(1, -6, 1, -4)
    lbl.Position = UDim2.new(0, 3, 0, 2)
    lbl.BackgroundTransparency = 1
    lbl.Text = "ANTI BAT"
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.Font = Enum.Font.GothamBlack
    lbl.TextSize = 18
    lbl.TextStrokeTransparency = 0.3
    lbl.TextStrokeColor3 = Color3.fromRGB(18, 20, 32)
    lbl.Parent = box
    return bb
end

-- NEVER put the tag on local player (visual only). Attribute still broadcasts to others.
function _YassinInternal_clearLocalAntiBatTag()
    local char = localPlayer.Character
    if char then _YassinInternal_destroyAntiBatTagOnChar(char) end
end

-- Publish a local Anti Bat marker attribute; Roblox does not guarantee client-set attributes replicate to other clients.
function _YassinInternal_publishAntiBatAttr(on)
    local char = localPlayer.Character
    if not char then return end
    pcall(function()
        if on then
            char:SetAttribute(ANTI_BAT_ATTR, true)
            char:SetAttribute("AmbitiousAntiBat", true)
            char:SetAttribute("AntiBatEnabled", true)
        else
            char:SetAttribute(ANTI_BAT_ATTR, nil)
            char:SetAttribute("AmbitiousAntiBat", nil)
            char:SetAttribute("AntiBatEnabled", nil)
            char:SetAttribute("AntiBat", nil)
        end
    end)
end

-- Evidence tracker per other player (velocity spoof pattern)
-- Vx7 / similar anti-bat: brief huge random XZ velocity spikes then restore.
local _abEvidence = {} -- [userId] = { score, lastSpike, lastSeen, samples }
local _abTagByUser = {} -- [userId] = BillboardGui
_G._MoonHubAntiBatEvidence = _abEvidence
_G._MoonHubAntiBatTags = _abTagByUser
local ANTI_BAT_TAG_STICKY_SECONDS = 5.0 -- stable tag; clears after real OFF (v8.1.3 exact)

function _YassinInternal_clearEnemy(uid, char)
    local bb = _abTagByUser[uid]
    if bb then pcall(function() bb:Destroy() end) end
    _abTagByUser[uid] = nil
    if char then _YassinInternal_destroyAntiBatTagOnChar(char) end
end

function _YassinInternal_readHorizSpeed(root)
    local ok, v = pcall(function() return root.AssemblyLinearVelocity end)
    if not ok or not v then
        ok, v = pcall(function() return root.Velocity end)
    end
    if not ok or not v then return 0 end
    return math.sqrt(v.X * v.X + v.Z * v.Z)
end

function _YassinInternal_enemyHasAttrFlag(char)
    local on = false
    pcall(function()
        if char:GetAttribute(ANTI_BAT_ATTR) == true then on = true end
        if char:GetAttribute("AmbitiousAntiBat") == true then on = true end
        if char:GetAttribute("AntiBat") == true then on = true end
        if char:GetAttribute("AntiBatEnabled") == true then on = true end
    end)
    return on
end

function _YassinInternal_sampleEnemy(plr)
    if not plr or plr == localPlayer then return end
    local uid = plr.UserId
    local char = plr.Character
    if not char or not char.Parent then
        _YassinInternal_clearEnemy(uid, nil)
        _abEvidence[uid] = nil
        return
    end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then
        _YassinInternal_clearEnemy(uid, char)
        return
    end

    local ev = _abEvidence[uid]
    -- Reset evidence only when this player gets a new character; keep a confirmed
    -- head tag stable through distance changes and ordinary movement states.
    if ev and ev.char ~= char then
        _YassinInternal_clearEnemy(uid, nil)
        ev = nil
    end
    if not ev then
        ev = {
            char = char,
            confirmed = false,
            score = 0,
            lastSpike = 0,
            lastPos = root.Position,
            lastT = os.clock(),
            lastHSpeed = 0,
            hardSpikes = 0,
            pulsePairs = 0, -- spike then drop = classic anti-bat
            windowStart = os.clock(),
        }
        _abEvidence[uid] = ev
    end

    local now = os.clock()
    local dt = math.clamp(now - (ev.lastT or now), 0.02, 0.35)
    ev.lastT = now

    if (now - (ev.windowStart or now)) > 6 then
        ev.windowStart = now
        if not ev.confirmed then
            ev.hardSpikes = math.max((ev.hardSpikes or 0) - 2, 0)
            ev.pulsePairs = math.max((ev.pulsePairs or 0) - 1, 0)
            ev.score = math.max((ev.score or 0) * 0.5, 0)
        else
            ev.hardSpikes = math.max((ev.hardSpikes or 0) - 1, 0)
            ev.score = math.max((ev.score or 0) * 0.7, 0)
        end
    end

    -- Skip unreliable states (knockback / ragdoll / freefall look like "spikes")
    local stOk, st = pcall(function() return hum:GetState() end)
    local state = stOk and st or nil
    local ignoreState = state == Enum.HumanoidStateType.Ragdoll
        or state == Enum.HumanoidStateType.FallingDown
        or state == Enum.HumanoidStateType.Physics
        or state == Enum.HumanoidStateType.Jumping
        or state == Enum.HumanoidStateType.Freefall
        or state == Enum.HumanoidStateType.GettingUp
    if hum.PlatformStand or ignoreState then
        ev.lastPos = root.Position
        ev.lastHSpeed = _YassinInternal_readHorizSpeed(root)
        if ev.confirmed or (ev.fromAttr and _YassinInternal_enemyHasAttrFlag(char)) then
            local last = ev.lastConfirmTime or ev.lastSpike or 0
            if (now - last) < ANTI_BAT_TAG_STICKY_SECONDS or ev.fromAttr then
                local bb = _YassinInternal_createEnemyAntiBatTag(char)
                _abTagByUser[uid] = bb
            end
        end
        return
    end

    local attrOn = _YassinInternal_enemyHasAttrFlag(char)
    local hSpeed = _YassinInternal_readHorizSpeed(root)
    local walk = tonumber(hum.WalkSpeed) or 16
    -- Legitimate combat/speed scripts often sit 30–70. Anti-bat pulse is extreme + brief.
    local pos = root.Position
    local dist = (Vector3.new(pos.X, 0, pos.Z) - Vector3.new(ev.lastPos.X, 0, ev.lastPos.Z)).Magnitude
    local instSpeed = dist / dt
    ev.lastPos = pos

    local prev = tonumber(ev.lastHSpeed) or 0
    ev.lastHSpeed = hSpeed

    -- Max confidence Anti-Bat velocity thresholds (Vexa Duels v8.1.3 exact)
    local hardVel = hSpeed >= 350
    local hardInst = instSpeed >= 320
    local megaVel = hSpeed >= 600

    local pulsePair = false
    if prev >= 300 and hSpeed <= math.max(walk * 2.2, 55) and (prev - hSpeed) >= 200 then
        pulsePair = true
    end
    if prev >= 300 and instSpeed <= math.max(walk * 2.5, 60) and hSpeed <= math.max(walk * 2.2, 55) then
        pulsePair = true
    end

    if attrOn then
        ev.score = math.min(ev.score + 4, 18)
        ev.lastSpike = now
        ev.hardSpikes = (ev.hardSpikes or 0) + 1
        ev.pulsePairs = (ev.pulsePairs or 0) + 1
    elseif megaVel then
        ev.score = math.min(ev.score + 4, 18)
        ev.lastSpike = now
        ev.hardSpikes = (ev.hardSpikes or 0) + 1
    elseif hardVel or hardInst then
        ev.score = math.min(ev.score + 1.8, 18)
        ev.lastSpike = now
        ev.hardSpikes = (ev.hardSpikes or 0) + 1
    elseif pulsePair then
        ev.score = math.min(ev.score + 3, 18)
        ev.lastSpike = now
        ev.pulsePairs = (ev.pulsePairs or 0) + 1
    else
        if ev.confirmed then
            ev.score = math.max(ev.score - 0.6, 0)
        else
            ev.score = math.max(ev.score - 2.0, 0)
        end
    end

    local recent = (now - (ev.lastSpike or 0)) < 2.0

    local active = false
    if attrOn then
        active = true
        ev.confirmed = true
        ev.lastConfirmTime = now
        ev.fromAttr = true
    elseif ev.fromAttr then
        active = false
        ev.confirmed = false
        ev.fromAttr = false
    elseif recent and (ev.hardSpikes or 0) >= 5 and (ev.pulsePairs or 0) >= 2 and (ev.score or 0) >= 10 then
        active = true
        ev.fromAttr = false
        ev.lastConfirmTime = now
    elseif recent and (ev.hardSpikes or 0) >= 8 and (ev.score or 0) >= 12 then
        active = true
        ev.fromAttr = false
        ev.lastConfirmTime = now
    elseif ev.confirmed and not ev.fromAttr then
        local last = ev.lastConfirmTime or ev.lastSpike or 0
        active = (now - last) < ANTI_BAT_TAG_STICKY_SECONDS
    end

    if active then
        ev.confirmed = true
        local bb = _YassinInternal_createEnemyAntiBatTag(char)
        if bb then
            pcall(function()
                bb.MaxDistance = math.huge
                bb.AlwaysOnTop = true
            end)
        end
        _abTagByUser[uid] = bb
    else
        ev.confirmed = false
        ev.fromAttr = false
        _YassinInternal_clearEnemy(uid, char)
    end
end


-- Anti Bat detector-- Anti Bat detector: sample every other player (any distance / walls).
_G.__YASSIN_ANTIBAT_DETECTOR_GEN = (_G.__YASSIN_ANTIBAT_DETECTOR_GEN or 0) + 1
local _antiBatDetectorGen = _G.__YASSIN_ANTIBAT_DETECTOR_GEN
task.spawn(function()
    while _antiBatDetectorGen == _G.__YASSIN_ANTIBAT_DETECTOR_GEN do
        local alive = {}
        for _, enemy in ipairs(Players:GetPlayers()) do
            if enemy ~= localPlayer then
                alive[enemy.UserId] = true
                pcall(_YassinInternal_sampleEnemy, enemy)
            end
        end
        for uid, evidence in pairs(_abEvidence) do
            if not alive[uid] then
                local oldPlayer = Players:GetPlayerByUserId(uid)
                _YassinInternal_clearEnemy(uid, oldPlayer and oldPlayer.Character or (evidence and evidence.char))
                _abEvidence[uid] = nil
            end
        end
        task.wait(0.05) -- v8.1.3 detector tick
    end
end)

Players.PlayerRemoving:Connect(function(plr)
    if plr then
        _YassinInternal_clearEnemy(plr.UserId, plr.Character)
        _abEvidence[plr.UserId] = nil
    end
end)


-- ---- Hook into this script's own Anti Bat toggle -------------------------------
do
    local origStart, origStop = startAntiBat, stopAntiBat
    if type(origStop) == "function" then
        stopAntiBat = function(...)
            local r = origStop(...)
            pcall(_YassinInternal_publishAntiBatAttr, false)
            return r
        end
    end
    if type(origStart) == "function" then
        startAntiBat = function(...)
            local r = origStart(...)
            pcall(_YassinInternal_publishAntiBatAttr, true)
            return r
        end
    end
    localPlayer.CharacterAdded:Connect(function()
        task.wait(0.4)
        if antiBatEnabled then pcall(_YassinInternal_publishAntiBatAttr, true) end
    end)
end

do
    local V3 = {
        enabled = false,
        equipped = false,
        targetPlayer = nil,
        conn = nil,
        lastActivationTime = 0,
        speed = 58
    }
    local V3_ATT = "VynxAimbotV2Attachment"
    local V3_MOVER = "VynxAimbotV2Velocity"
    local v3Pred = {}

    local function clearV3Mover(root)
        if not root then return end
        pcall(function()
            local m = root:FindFirstChild(V3_MOVER); if m then m:Destroy() end
            local a = root:FindFirstChild(V3_ATT); if a then a:Destroy() end
        end)
    end

    local function ensureV3Mover(root, speed)
        local att = root:FindFirstChild(V3_ATT)
        if not att then
            att = Instance.new("Attachment")
            att.Name = V3_ATT
            att.Parent = root
        end
        local lv = root:FindFirstChild(V3_MOVER)
        if not lv then
            lv = Instance.new("LinearVelocity")
            lv.Name = V3_MOVER
            lv.Attachment0 = att
            lv.RelativeTo = Enum.ActuatorRelativeTo.World
            lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
            lv.ForceLimitsEnabled = true
            lv.ForceLimitMode = Enum.ForceLimitMode.PerAxis
            lv.VectorVelocity = Vector3.zero
            lv.Parent = root
        end
        local f = math.clamp(root.AssemblyMass * math.max(speed * 220, 6000), 1000000, 50000000)
        lv.MaxAxesForce = Vector3.new(f, f, f)
        lv.Enabled = true
        return lv
    end

    local function pickTargetPlayer(currentRoot)
        local bestPlayer, bestDist = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local d = (hrp.Position - currentRoot.Position).Magnitude
                    if d < bestDist then
                        bestDist = d
                        bestPlayer = p
                    end
                end
            end
        end
        return bestPlayer
    end

    local function getBatTool(char)
        local eq = char and char:FindFirstChildOfClass("Tool")
        if eq then
            local n = eq.Name:lower()
            if n:find("bat") or n:find("slap") then return eq end
        end
        local bp = LP:FindFirstChildOfClass("Backpack")
        if bp then
            for _, t in ipairs(bp:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("bat") or n:find("slap") then return t end
                end
            end
        end
        return nil
    end

    local function stopBatV3()
        V3.enabled = false
        V3.equipped = false
        V3.targetPlayer = nil
        if V3.conn then V3.conn:Disconnect(); V3.conn = nil end
        local c = LP.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        local root = c and c:FindFirstChild("HumanoidRootPart")
        if hum then hum.AutoRotate = true end
        if root then
            root.AssemblyAngularVelocity = Vector3.zero
            clearV3Mover(root)
            pcall(function() root.Velocity = root.Velocity * 0.3 end)
        end
    end

    local function startBatV3()
        stopBatV3()
        if _G.__RivalHubStopBatV2 then pcall(_G.__RivalHubStopBatV2); if mobSetBatV2 then mobSetBatV2(false) end end
        if _G.__RivalHubStopBatV4 then pcall(_G.__RivalHubStopBatV4) end
        V3.enabled = true
        V3.equipped = false
        V3.targetPlayer = nil
        V3.lastActivationTime = 0
        V3.speed = tonumber(State and State.bypassBatSpeed) or 58

        V3.conn = RunService.RenderStepped:Connect(function(deltaTime)
            if not V3.enabled then return end
            local currentCharacter = LP.Character
            local currentRoot = currentCharacter and currentCharacter:FindFirstChild("HumanoidRootPart")
            local currentHumanoid = currentCharacter and currentCharacter:FindFirstChildOfClass("Humanoid")
            if not currentRoot or not currentHumanoid or currentHumanoid.Health <= 0 then return end
            if _G.MoonHubHardHit and _G.MoonHubHardHit() then
                pcall(clearV3Mover, currentRoot)
                return
            end

            if not V3.equipped then
                V3.equipped = true
                if not currentCharacter:FindFirstChildOfClass("Tool") then
                    local tool = getBatTool(currentCharacter)
                    if tool then pcall(function() currentHumanoid:EquipTool(tool) end) end
                end
            end

            local targetPlayer = pickTargetPlayer(currentRoot)
            local tChar = targetPlayer and targetPlayer.Character
            local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
            if not tRoot then
                currentHumanoid.AutoRotate = true
                currentRoot.AssemblyAngularVelocity = Vector3.zero
                clearV3Mover(currentRoot)
                return
            end

            V3.targetPlayer = targetPlayer
            local speed = math.clamp(tonumber(State and State.bypassBatSpeed) or tonumber(V3.speed) or 58, 1, 500)
            currentHumanoid.AutoRotate = false
            local now = tick()
            local tPos = tRoot.Position

            local rec = v3Pred[tRoot]
            local vel
            if not rec then
                v3Pred[tRoot] = { pos = tPos, time = now, vel = Vector3.zero }
                vel = Vector3.zero
            else
                local dt = math.clamp(now - rec.time, 1 / 120, 0.25)
                local raw = (tPos - rec.pos) / dt
                rec.vel = rec.vel:Lerp(raw.Magnitude > 80 and raw.Unit * 80 or raw, 0.25)
                rec.pos, rec.time = tPos, now
                vel = rec.vel
            end

            local aim = tPos + vel * math.clamp(vel.Magnitude / 130, 0.05, 0.12) + Vector3.new(0, 1, 0)
            local d = aim - currentRoot.Position
            local dirUnit = d.Magnitude > 0.01 and d.Unit or Vector3.zero
            local flat = Vector3.new(d.X, 0, d.Z)
            if d.Magnitude > 0.01 and flat.Magnitude > 0.01 then
                local yawErr = (math.deg(math.atan2(-flat.X, -flat.Z)) - currentRoot.Orientation.Y + 180) % 360 - 180
                local pitchErr = (math.deg(math.atan2(d.Y, flat.Magnitude)) - currentRoot.Orientation.X + 180) % 360 - 180
                local yawRate = math.clamp(math.rad(yawErr) * 285, -28, 28)
                local pitchRate = math.clamp(math.rad(pitchErr) * 285, -28, 28)
                local yawRad = math.rad(currentRoot.Orientation.Y)
                local axis = Vector3.new(math.cos(yawRad), 0, -math.sin(yawRad))
                currentRoot.AssemblyAngularVelocity = Vector3.new(0, yawRate, 0) + axis * pitchRate
            else
                currentRoot.AssemblyAngularVelocity = Vector3.zero
            end

            local off = aim + dirUnit * 2.8 + Vector3.new(0, 4.75, 0) - currentRoot.Position
            local hOff = Vector3.new(off.X, 0, off.Z)
            local hVel = hOff.Magnitude > 0.1 and hOff.Unit * speed or Vector3.zero
            local vVel = math.abs(off.Y) > 0.1 and Vector3.new(0, math.sign(off.Y) * 52, 0) or Vector3.new(0, -2, 0)
            local lv = ensureV3Mover(currentRoot, speed)
            local k = 1 - math.exp(-math.max(deltaTime or 1 / 60, 0) * 26)
            lv.VectorVelocity = lv.VectorVelocity:Lerp(hVel + vVel, k)
            if hOff.Magnitude > 0.5 then currentHumanoid:Move(hOff.Unit, false) end

            local tool = currentCharacter:FindFirstChildOfClass("Tool")
            if tool and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then
                if now - (V3.lastActivationTime or 0) >= 0.08 then
                    V3.lastActivationTime = now
                    pcall(tool.Activate, tool)
                    local re = tool:FindFirstChildWhichIsA("RemoteEvent")
                    if re then re:FireServer() end
                end
            end
        end)
    end

    _G.__RivalHubStartBatV3 = startBatV3
    _G.__RivalHubStopBatV3  = stopBatV3
    _G.__RivalHubIsBatV3    = function() return V3.enabled == true end

--------------------------------------------------------------------
-- ============================================================
-- Bypass Aimbot v4 — full Vision Bat Aimbot (angles / prediction / hybrid)
-- Ported 1:1 from Vision startBatAimbot + BUBBLE_BAT_AIM system
-- ============================================================
do
    local V4 = {
        enabled = false,
        conn = nil,
        previousAutoRotate = nil,
        lastWarn = 0,
        autoBatTarget = nil,
        autoBatLastScan = 0,
        equippedThisRun = false,
    }
    _G.__RivalHubBatV4 = V4

    local bubbleBatAim = {
        targetPlayer = nil,
        lastTargetPos = nil,
        targetVelocity = Vector3.zero,
        smoothedVelocity = Vector3.zero,
        velocityHistory = {},
        accelerationHistory = {},
        aerialVelocityHistory = {},
        previousDirection = nil,
        lastDirectionChangeTime = 0,
        airborneTime = 0,
        lastActivationTime = 0,
        currentPing = 0.1,
        realPingMs = 0,
        lastPingCheck = 0,
    }

    local BUBBLE_BAT_AIM = {
        ACTIVATE_DISTANCE = 13,
        MIN_FOLLOW_DISTANCE = 1,
        PREDICTION_TIME = 0.22,
        PREDICT_AHEAD = 3,
        MAX_VELOCITY_CHANGE = 150,
        VELOCITY_SMOOTHING = 0.2,
        MAX_HORIZONTAL_VELOCITY = 80,
        SERVER_TICKRATE = 1 / 60,
        MIN_PING_COMPENSATION = 0.03,
        MAX_PING_COMPENSATION = 0.25,
        ACCELERATION_PREDICTION_WEIGHT = 0.3,
        DIRECTION_CHANGE_DETECTION_TIME = 0.12,
        QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5,
        GRAVITY = 196.2,
        AIR_CONTROL_FACTOR = 0.8,
        MIN_AIRBORNE_TIME = 0.08,
    }

    local AUTO_BAT_SPEED = 58

    local function bubbleAverage(list)
        if #list == 0 then return Vector3.zero end
        local sum = Vector3.zero
        for _, value in ipairs(list) do sum = sum + value end
        return sum / #list
    end

    local function bubblePush(list, value, maxCount)
        table.insert(list, value)
        if #list > maxCount then table.remove(list, 1) end
    end

    local function bubbleResetAimState()
        bubbleBatAim.targetPlayer = nil
        bubbleBatAim.lastTargetPos = nil
        bubbleBatAim.targetVelocity = Vector3.zero
        bubbleBatAim.smoothedVelocity = Vector3.zero
        bubbleBatAim.velocityHistory = {}
        bubbleBatAim.accelerationHistory = {}
        bubbleBatAim.aerialVelocityHistory = {}
        bubbleBatAim.previousDirection = nil
        bubbleBatAim.airborneTime = 0
        bubbleBatAim.lastActivationTime = 0
    end

    local function findAimbotBat(character)
        if not character then return nil end
        local backpack = LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")
        local function isBatTool(item)
            if not item or not item:IsA("Tool") then return false end
            local name = string.lower(item.Name)
            return name:find("bat", 1, true) ~= nil or name:find("slap", 1, true) ~= nil
        end
        for _, item in ipairs(character:GetChildren()) do
            if isBatTool(item) then return item end
        end
        if backpack then
            for _, item in ipairs(backpack:GetChildren()) do
                if isBatTool(item) then return item end
            end
        end
        return nil
    end

    local function getAutoBatTarget()
        local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not root then return nil end
        local now = tick()
        if now - V4.autoBatLastScan <= 0.1 and V4.autoBatTarget and V4.autoBatTarget.Parent then
            local hum = V4.autoBatTarget.Parent:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then return V4.autoBatTarget end
        end
        V4.autoBatLastScan = now
        V4.autoBatTarget = nil
        local closest, minDist = nil, math.huge
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LP and player.Character then
                local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
                local targetHumanoid = player.Character:FindFirstChildOfClass("Humanoid")
                if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then
                    local distance = (targetRoot.Position - root.Position).Magnitude
                    if distance < minDist then
                        minDist = distance
                        closest = targetRoot
                    end
                end
            end
        end
        V4.autoBatTarget = closest
        return closest
    end

    local function resetAutoBatMotion()
        local character = LP.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if root then
            root.AssemblyAngularVelocity = Vector3.zero
            local velocity = root.AssemblyLinearVelocity
            root.AssemblyLinearVelocity = Vector3.new(velocity.X * 0.3, velocity.Y, velocity.Z * 0.3)
        end
        if humanoid then
            if type(_G.MoonHubRestoreAutoRotate) == "function" then
                pcall(_G.MoonHubRestoreAutoRotate, humanoid, V4.previousAutoRotate)
            else
                humanoid.AutoRotate = (V4.previousAutoRotate == nil) and true or V4.previousAutoRotate
            end
        end
        V4.previousAutoRotate = nil
    end

    local function stopBatV4()
        if V4.conn then
            pcall(function() V4.conn:Disconnect() end)
            V4.conn = nil
        end
        V4.enabled = false
        V4.autoBatTarget = nil
        V4.equippedThisRun = false
        bubbleResetAimState()
        resetAutoBatMotion()
    end

    local function startBatV4()
        stopBatV4()
        -- stop other bypass engines so only one runs
        pcall(function() if _G.__RivalHubStopBatV2 then _G.__RivalHubStopBatV2() end end)
        pcall(function() if _G.__RivalHubStopBatV3 then _G.__RivalHubStopBatV3() end end)
        pcall(function() if type(stopAimbotAdapt) == "function" then stopAimbotAdapt() end end)

        V4.enabled = true
        V4.equippedThisRun = false
        V4.speed = tonumber(State and State.bypassBatSpeed)
            or tonumber(_G.MoonAimbotSpeed)
            or tonumber(BYPASS_AIMBOT_SPEED)
            or 58
        bubbleResetAimState()

        V4.conn = RunService.RenderStepped:Connect(function(deltaTime)
            if not V4.enabled then return end
            local character = LP.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if not root or not humanoid or humanoid.Health <= 0 then return end
            if _G.MoonHubHardHit and _G.MoonHubHardHit() then return end

            local ok, err = pcall(function()
                if V4.previousAutoRotate == nil then
                    V4.previousAutoRotate = humanoid.AutoRotate
                end
                humanoid.AutoRotate = false

                local bat = findAimbotBat(character)
                if bat and bat.Parent ~= character then
                    pcall(function() humanoid:EquipTool(bat) end)
                    V4.equippedThisRun = true
                end

                if tick() - (bubbleBatAim.lastPingCheck or 0) >= 0.5 then
                    bubbleBatAim.lastPingCheck = tick()
                    local ping = 100
                    pcall(function()
                        local stats = game:GetService("Stats")
                        local item = stats and stats.Network and stats.Network.ServerStatsItem
                        local pingItem = item and item["Data Ping"]
                        if pingItem and pingItem.GetValue then
                            ping = tonumber(pingItem:GetValue()) or ping
                        end
                    end)
                    bubbleBatAim.realPingMs = math.floor(ping)
                    bubbleBatAim.currentPing = math.clamp(
                        bubbleBatAim.realPingMs / 1000,
                        BUBBLE_BAT_AIM.MIN_PING_COMPENSATION,
                        BUBBLE_BAT_AIM.MAX_PING_COMPENSATION
                    )
                end

                local targetRoot = getAutoBatTarget()
                if not targetRoot then
                    bubbleResetAimState()
                    return
                end
                local targetPlayer = Players:GetPlayerFromCharacter(targetRoot.Parent)
                local targetHumanoid = targetRoot.Parent and targetRoot.Parent:FindFirstChildOfClass("Humanoid")
                if not targetHumanoid or targetHumanoid.Health <= 0 then
                    bubbleResetAimState()
                    return
                end

                if bubbleBatAim.targetPlayer ~= targetPlayer then
                    bubbleResetAimState()
                    bubbleBatAim.targetPlayer = targetPlayer
                    bubbleBatAim.lastTargetPos = targetRoot.Position
                    bubbleBatAim.targetVelocity = targetRoot.AssemblyLinearVelocity
                    bubbleBatAim.smoothedVelocity = targetRoot.AssemblyLinearVelocity
                end

                local dt = math.clamp(deltaTime or 0.016, 0.001, 0.05)
                local targetPosition = targetRoot.Position

                if bubbleBatAim.lastTargetPos then
                    local velocity = (targetPosition - bubbleBatAim.lastTargetPos) / dt
                    local change = velocity - bubbleBatAim.targetVelocity
                    if change.Magnitude > BUBBLE_BAT_AIM.MAX_VELOCITY_CHANGE then
                        velocity = bubbleBatAim.targetVelocity + change.Unit * BUBBLE_BAT_AIM.MAX_VELOCITY_CHANGE
                    end
                    local horizontal = Vector3.new(velocity.X, 0, velocity.Z)
                    if horizontal.Magnitude > BUBBLE_BAT_AIM.MAX_HORIZONTAL_VELOCITY then
                        horizontal = horizontal.Unit * BUBBLE_BAT_AIM.MAX_HORIZONTAL_VELOCITY
                        velocity = Vector3.new(horizontal.X, velocity.Y, horizontal.Z)
                    end
                    bubblePush(bubbleBatAim.accelerationHistory, (velocity - bubbleBatAim.targetVelocity) / dt, 4)
                    bubblePush(bubbleBatAim.velocityHistory, velocity, 8)
                    bubbleBatAim.targetVelocity = velocity
                end
                bubbleBatAim.lastTargetPos = targetPosition

                local avgVel = bubbleAverage(bubbleBatAim.velocityHistory)
                bubbleBatAim.smoothedVelocity = bubbleBatAim.smoothedVelocity:Lerp(
                    avgVel.Magnitude > 0.01 and avgVel or bubbleBatAim.targetVelocity,
                    BUBBLE_BAT_AIM.VELOCITY_SMOOTHING
                )

                local isAirborne = targetHumanoid.FloorMaterial == Enum.Material.Air
                if isAirborne then
                    bubbleBatAim.airborneTime = bubbleBatAim.airborneTime + dt
                    bubblePush(bubbleBatAim.aerialVelocityHistory, bubbleBatAim.smoothedVelocity, 6)
                else
                    bubbleBatAim.airborneTime = 0
                    bubbleBatAim.aerialVelocityHistory = {}
                end

                local lead = bubbleBatAim.currentPing + BUBBLE_BAT_AIM.SERVER_TICKRATE * BUBBLE_BAT_AIM.PREDICT_AHEAD
                local acceleration = bubbleAverage(bubbleBatAim.accelerationHistory)
                local predicted = targetPosition
                    + bubbleBatAim.smoothedVelocity * lead
                    + acceleration * BUBBLE_BAT_AIM.ACCELERATION_PREDICTION_WEIGHT * (lead * lead * 0.5)

                if isAirborne and bubbleBatAim.airborneTime >= BUBBLE_BAT_AIM.MIN_AIRBORNE_TIME then
                    local aerial = bubbleAverage(bubbleBatAim.aerialVelocityHistory)
                    if aerial.Magnitude > 0.01 then
                        predicted = predicted + aerial * lead * BUBBLE_BAT_AIM.AIR_CONTROL_FACTOR * 0.35
                    end
                    predicted = predicted + Vector3.new(0, -0.5 * BUBBLE_BAT_AIM.GRAVITY * lead * lead * 0.15, 0)
                end

                local predictionTime = BUBBLE_BAT_AIM.PREDICTION_TIME * 1.1
                local bubbleGoal = predicted - root.Position
                local legacyTarget = targetPosition + bubbleBatAim.smoothedVelocity * predictionTime
                local legacyDirection = legacyTarget - root.Position
                local legacyFlat = Vector3.new(legacyDirection.X, 0, legacyDirection.Z)
                local legacyFlatUnit = legacyFlat.Magnitude > 0.1 and legacyFlat.Unit or root.CFrame.LookVector
                local heightDiff = (legacyTarget.Y + 0.35) - root.Position.Y
                local legacyYVelocity = heightDiff * 12
                if heightDiff > 2 then legacyYVelocity = legacyYVelocity + 18 end
                if heightDiff < -2 then legacyYVelocity = legacyYVelocity - 10 end
                legacyYVelocity = math.clamp(legacyYVelocity, -70, 110)

                -- Same shared Aimbot Speed as Bypass v1/v2/v3/v4 and Normal (live)
                local speed = math.clamp(
                    tonumber(State and State.bypassBatSpeed)
                        or tonumber(_G.MoonAimbotSpeed)
                        or tonumber(BYPASS_AIMBOT_SPEED)
                        or tonumber(BAT_AIMBOT_SPEED)
                        or AUTO_BAT_SPEED
                        or 58,
                    1, 500
                )
                local legacyVelocity = Vector3.new(legacyFlatUnit.X * speed, legacyYVelocity, legacyFlatUnit.Z * speed)
                local bubbleVelocity = bubbleGoal.Magnitude > BUBBLE_BAT_AIM.MIN_FOLLOW_DISTANCE
                    and bubbleGoal.Unit * speed or Vector3.zero

                -- Vision angle system (cross product + lookAt orientation clamp)
                if bubbleGoal.Magnitude > 0.01 then
                    local cross = root.CFrame.LookVector:Cross(bubbleGoal.Unit)
                    local angle = math.asin(math.clamp(cross.Magnitude, -1, 1))
                    root.AssemblyAngularVelocity = cross.Magnitude > 0.01 and cross.Unit * angle * 80 or Vector3.zero
                end
                if legacyDirection.Magnitude > 0.1 then
                    local legacyGoalCF = CFrame.lookAt(root.Position, legacyTarget)
                    local legacyDiffCF = root.CFrame:ToObjectSpace(legacyGoalCF)
                    local rx, ry, rz = legacyDiffCF:ToOrientation()
                    rx = math.clamp(rx, -2.5, 2.5)
                    ry = math.clamp(ry, -2.5, 2.5)
                    rz = math.clamp(rz, -2.5, 2.5)
                    local legacyAngular = root.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42))
                    root.AssemblyAngularVelocity = root.AssemblyAngularVelocity:Lerp(legacyAngular, 0.45)
                end

                if (targetPosition - root.Position).Magnitude <= BUBBLE_BAT_AIM.ACTIVATE_DISTANCE
                    and tick() - bubbleBatAim.lastActivationTime >= 0.3 then
                    if bat then pcall(function() bat:Activate() end) end
                    bubbleBatAim.lastActivationTime = tick()
                end
                if bubbleGoal.Magnitude > BUBBLE_BAT_AIM.MIN_FOLLOW_DISTANCE then
                    local hybridVelocity = bubbleVelocity:Lerp(legacyVelocity, 0.45)
                    root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(hybridVelocity, 0.8)
                else
                    root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y * 0.5, 0)
                end
            end)
            if not ok and tick() - V4.lastWarn >= 3 then
                V4.lastWarn = tick()
                warn("[Vexa Duels] Bypass Aimbot v4 frame error: " .. tostring(err))
            end
        end)
    end

    _G.__RivalHubStartBatV4 = startBatV4
    _G.__RivalHubStopBatV4 = stopBatV4
    _G.__RivalHubIsBatV4 = function() return V4.enabled == true end
end


    LP.CharacterAdded:Connect(function()
        task.wait(0.5)
        if V3.enabled then
            V3.equipped = false
            V3.targetPlayer = nil
            local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if hrp then clearV3Mover(hrp) end
        end
    end)
end


-- [VEXA DUELS signature 2/3]
do
    local env = (type(getgenv) == "function" and getgenv()) or _G
    local sig, name = {77,79,79,78,32,72,85,66}, ""
    for _, b in ipairs(sig) do name = name .. string.char(b) end
    env.MOON_HUB_SIGNATURE = name
    env.MoonHubWhoAmI = env.MoonHubWhoAmI or function() return name .. " (Moon_v230)" end
end

-- ############################################################################
-- # SMART AIMBOT  (one button "AIMBOT" + one key)
-- #   enemy has NO Anti Bat  -> Adapt Volt normal aimbot only (angles + prediction)
-- #   enemy HAS Anti Bat     -> Bypass aimbot: version 1 = Bypass Bat, 2 = Bat V2
-- #   Version is chosen in the Custom tab (last item): "Bypass Aimbot Version"
-- ############################################################################
do
    local bv = tonumber(_G.RivalAimbotBypassVersion) or 1
    if bv < 1 or bv > 4 then bv = 1 end
    _G.RivalAimbotBypassVersion = bv
end

local Smart = { enabled = false, mode = nil, applying = false, split = true, forced = nil, fixed = (_G.MoonAimbotFixed == true) }
_G.RivalSmartAimbot = Smart

-- front-hit tuning
local FRONT_DIST   = 4.5   -- studs in front of the target to aim at first
local SIDE_DIST    = 5     -- sidestep so the path goes AROUND the target, not through it
local CHARGE_ON    = 1.0   -- once this far in front (along its look direction) -> charge in
local CHARGE_OFF   = -1.5  -- if it turns and you end up this far behind -> reposition again
local SWING_GRACE  = 1.2   -- seconds: if stuck behind, swing anyway so you never get stuck

local normalConn, normalPrevAR, normalSuppressed = nil, nil, false
local charging, behindSince = false, nil

local function aimSpeed()
    -- Shared speed for Normal V1, Normal V2 (Clean), Bypass V1, Bypass V2
    local s = tonumber(State and State.bypassBatSpeed)
        or tonumber(BYPASS_AIMBOT_SPEED)
        or tonumber(BAT_AIMBOT_SPEED)
        or tonumber(_G.RivalSmartAimbot and _G.RivalSmartAimbot.aimSpd)
        or 58
    if s ~= s or s <= 0 or s == math.huge then s = 58 end
    return s
end

local function stopNormal(soft)
    if normalConn then pcall(function() normalConn:Disconnect() end); normalConn = nil end
    if normalSuppressed then
        normalSuppressed = false
        if type(_unsuppressBodyLock) == "function" then pcall(_unsuppressBodyLock, true) end
    end
    charging, behindSince = false, nil
    if soft then return end
    local char = localPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.AutoRotate = true
        hum.PlatformStand = false
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
    end
    if root then
        root.AssemblyLinearVelocity = Vector3.new(0, -0.1, 0)
        root.AssemblyAngularVelocity = Vector3.zero
    end
    normalPrevAR = nil
end

local function startNormal()
    -- V1 = current Moon/Adapt | V2 = Clean Hub normal (full angles + prediction)
    if normalConn then return end
    if _G.AmbitiousAntiDieArmNow then pcall(_G.AmbitiousAntiDieArmNow) end
    if not normalSuppressed then
        normalSuppressed = true
        if type(_suppressBodyLock) == "function" then pcall(_suppressBodyLock) end
    end
    local hum0 = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum0 then
        if normalPrevAR == nil then normalPrevAR = hum0.AutoRotate end
        hum0.AutoRotate = false
    end
    charging, behindSince = false, nil
    local swingCooldown = false

    normalConn = RunService.RenderStepped:Connect(function()
        if not Smart.enabled or Smart.mode ~= "normal" then return end
        local char = localPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return end
        if _G.MoonHubHardHit and _G.MoonHubHardHit() then return end
        if hum.AutoRotate then hum.AutoRotate = false end

        local tool = char:FindFirstChildOfClass("Tool")
        if not tool then
            local bat = (type(findBat) == "function" and findBat())
                or (type(getRivalHubAimbotBat) == "function" and getRivalHubAimbotBat(char))
            if bat then
                pcall(function() hum:EquipTool(bat) end)
                tool = bat
            end
        end

        local target = (type(getClosestTarget) == "function" and getClosestTarget()) or nil
        if not target then return end
        local tHum = target.Parent and target.Parent:FindFirstChildOfClass("Humanoid")
        if tHum and tHum.Health <= 0 then return end

        local spd = aimSpeed() -- shared across Normal V1/V2 and Bypass V1/V2
        local myPos = root.Position
        local tPos = target.Position
        local tVel = target.AssemblyLinearVelocity or Vector3.zero
        local useClean = (tonumber(_G.RivalAimbotNormalVersion) == 2)

        if useClean then
            -- Clean Hub normal aimbot (exact angles + prediction + swing)
            local predictPos = tPos + tVel * 0.14 + _G.MoonSafeFacingOffset(target, 0.3)
            local direction = predictPos - myPos
            local flatDir = Vector3.new(direction.X, 0, direction.Z)
            if flatDir.Magnitude > 0 then flatDir = flatDir.Unit else flatDir = Vector3.zero end
            local desiredHeight = tPos.Y + 3.7
            local yVel = (desiredHeight - myPos.Y) * 19.5 + tVel.Y * 0.8
            if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end
            yVel = math.clamp(yVel, -70, 110)
            local desiredVel = Vector3.new(flatDir.X * spd, yVel, flatDir.Z * spd)
            root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8)

            local speed3 = tVel.Magnitude
            local predictTime = math.clamp(speed3 / 150, 0.05, 0.2)
            local predictedPos = tPos + tVel * predictTime
            local toPredict = predictedPos - myPos
            if toPredict.Magnitude > 0.1 then
                local goalCF = CFrame.lookAt(myPos, predictedPos)
                local diffCF = root.CFrame:Inverse() * goalCF
                local rx, ry, rz = diffCF:ToEulerAnglesXYZ()
                rx = math.clamp(rx, -2.5, 2.5)
                ry = math.clamp(ry, -2.5, 2.5)
                rz = math.clamp(rz, -2.5, 2.5)
                root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42))
            end

            if (root.Position - tPos).Magnitude <= 8 then
                if tool and tool.Parent == char and not swingCooldown then
                    local n = string.lower(tool.Name or "")
                    if n:find("bat") or n:find("slap") then
                        swingCooldown = true
                        pcall(function() tool:Activate() end)
                        task.delay(0.12, function() swingCooldown = false end)
                    end
                end
            end
            return
        end

        -- V1: current Moon / Adapt normal
        local aimOffset = tPos + tVel * 0.14 + _G.MoonSafeFacingOffset(target, 0.3) - myPos
        local horiz = Vector3.new(aimOffset.X, 0, aimOffset.Z)
        local unit = (horiz.Magnitude > 0.01) and horiz.Unit or Vector3.zero
        local vert = (tPos.Y + 3.7 - myPos.Y) * 19.5 + tVel.Y * 0.8
        if hum.FloorMaterial ~= Enum.Material.Air then
            vert = math.max(vert, 13)
        end
        vert = math.clamp(vert, -70, 110)
        local desired = Vector3.new(unit.X * spd, vert, unit.Z * spd)
        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desired, 0.8)

        local pred = tPos + tVel * math.clamp(tVel.Magnitude / 140, 0.05, 0.2)
        if (pred - myPos).Magnitude > 0.4 then
            local goalCF = CFrame.lookAt(myPos, pred)
            local rx, ry, rz = (root.CFrame:Inverse() * goalCF):ToEulerAnglesXYZ()
            root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(
                math.clamp(rx, -1.6, 1.6) * 42,
                math.clamp(ry, -1.6, 2.5) * 42,
                math.clamp(rz, -1.6, 1.6) * 42
            ))
        end

        if (root.Position - tPos).Magnitude <= 8 then
            if tool and tool.Parent == char and not swingCooldown then
                local n = string.lower(tool.Name or "")
                if n:find("bat") or n:find("slap") then
                    swingCooldown = true
                    pcall(function() tool:Activate() end)
                    task.delay(0.12, function() swingCooldown = false end)
                end
            end
        end
    end)
end

-- ---- anti-bat check on the nearest enemy (same logic as Vexa Duels) -----------
local function getNearestLivingEnemy()
    if type(getClosestTarget) == "function" then
        local ok, tRoot = pcall(getClosestTarget)
        if ok and tRoot then
            local plr = Players:GetPlayerFromCharacter(tRoot.Parent)
            if plr then return plr end
        end
    end
    if type(_YassinInternal_getNearestEnemy) == "function" then
        local ok, plr = pcall(_YassinInternal_getNearestEnemy)
        if ok and plr then return plr end
    end
    return nil
end

local function enemyHasAntiBat(plr)
    if not plr then return false end
    local uid = plr.UserId
    local now = os.clock()
    -- v8.1.3 timing: confirmed sticky window (ANTI_BAT_TAG_STICKY_SECONDS)
    local ev = nil
    pcall(function()
        if type(_abEvidence) == "table" then ev = _abEvidence[uid] end
    end)
    if not ev and type(_G._MoonHubAntiBatEvidence) == "table" then
        ev = _G._MoonHubAntiBatEvidence[uid]
    end
    if type(ev) == "table" then
        if ev.fromAttr == true then return true end
        if ev.confirmed == true then
            local last = tonumber(ev.lastConfirmTime) or tonumber(ev.lastSpike) or 0
            if (now - last) <= (ANTI_BAT_TAG_STICKY_SECONDS or 5.0) then
                return true
            end
        end
    end
    if type(_abTagByUser) == "table" and _abTagByUser[uid] and _abTagByUser[uid].Parent then
        return true
    end
    if type(_G._MoonHubAntiBatTags) == "table" then
        local bb = _G._MoonHubAntiBatTags[uid]
        if bb and bb.Parent then return true end
    end
    local char = plr.Character
    if char and type(_YassinInternal_enemyHasAttrFlag) == "function" then
        local ok, on = pcall(_YassinInternal_enemyHasAttrFlag, char)
        if ok and on then return true end
    end
    return false
end

local function bypassModeName()
    local bv = tonumber(_G.RivalAimbotBypassVersion) or 1
    if bv == 4 then return "v4" elseif bv == 3 then return "v3" elseif bv == 2 then return "v2" else return "v1" end
end

local function desiredMode()
    -- Split Aimbot ON: no automatic Anti-Bat switching. AUTO BAT = normal, AIMBOT BYPASS = bypass.
    if Smart.split then
        if Smart.forced == "bypass" then return bypassModeName() end
        return "normal"
    end
    -- Fixed Aimbot ON: no automatic Anti-Bat switching, AUTO BAT always runs the chosen side
    if Smart.fixed then
        if _G.MoonAimbotFixedMode == "bypass" then return bypassModeName() end
        return "normal"
    end
    local enemy = getNearestLivingEnemy()
    if enemy and enemyHasAntiBat(enemy) then
        local bv = tonumber(_G.RivalAimbotBypassVersion) or 1
        if bv == 4 then return "v4" elseif bv == 3 then return "v3" elseif bv == 2 then return "v2" else return "v1" end
    end
    return "normal"
end

-- ---- originals (captured before we wrap them) --------------------------------
local origStartAim      = startAimbotAdapt      -- Bypass Bat engine (Circle Combat)
local origStopAim       = stopAimbotAdapt
local origEnableAutoBat = enableAutoBat
local origStartV2       = _G.__RivalHubStartBatV2
local origStopV2        = _G.__RivalHubStopBatV2

local function refreshButtons()
    local on = Smart.enabled == true
    local byp = on and Smart.split == true and Smart.forced == "bypass"
    if mobSetAimbot then pcall(mobSetAimbot, on and not byp) end
    if mobSetAimbotBypass then pcall(mobSetAimbotBypass, byp == true) end
end
Smart.refreshButtons = refreshButtons

local function setBtn(_on)
    refreshButtons()
end

local function stopCurrent(soft)
    local m = Smart.mode
    if m == "normal" then
        stopNormal(soft)
    elseif m == "v1" then
        if origStopAim then pcall(origStopAim) end
    elseif m == "v2" then
        if origStopV2 then pcall(origStopV2) end
    elseif m == "v3" then
        if _G.__RivalHubStopBatV3 then pcall(_G.__RivalHubStopBatV3) end
            if _G.__RivalHubStopBatV4 then pcall(_G.__RivalHubStopBatV4) end
    elseif m == "v4" then
        if _G.__RivalHubStopBatV4 then pcall(_G.__RivalHubStopBatV4) end
    end
    Smart.mode = nil
end

local function applyMode(mode)
    if Smart.mode == mode then return end
    local prev = Smart.mode
    -- normal -> bypass: only detach the normal loop (no velocity reset => no visible "reset" on switch)
    stopCurrent(prev == "normal" and mode ~= "normal")
    Smart.mode = mode
    Smart.applying = true
    if mode == "normal" then
        autoBatEnabled = true
        startNormal()
    elseif mode == "v1" then
        autoBatEnabled = true
        if origStartAim then pcall(origStartAim) end
    elseif mode == "v2" then
        autoBatEnabled = false
        if origStartV2 then pcall(origStartV2) end
    elseif mode == "v3" then
        autoBatEnabled = false
        if _G.__RivalHubStartBatV3 then pcall(_G.__RivalHubStartBatV3) end
    elseif mode == "v4" then
        autoBatEnabled = false
        if _G.__RivalHubStartBatV4 then pcall(_G.__RivalHubStartBatV4) end
    end
    Smart.applying = false
end

function Smart.start(forcedMode)
    if Smart.enabled then return end
    -- same hand-over as Auto Bat: stop auto-path + any manual aimbot first
    if autoLeftEnabled then
        autoLeftEnabled = false
        if autoLeftSetVisual then autoLeftSetVisual(false) end
        if mobSetAutoLeft then mobSetAutoLeft(false) end
        if stopAutoLeft then pcall(stopAutoLeft) end
    end
    if autoRightEnabled then
        autoRightEnabled = false
        if autoRightSetVisual then autoRightSetVisual(false) end
        if mobSetAutoRight then mobSetAutoRight(false) end
        if stopAutoRight then pcall(stopAutoRight) end
    end
    if autoBatEnabled then
        autoBatEnabled = false
        if autoBatSetVisual then autoBatSetVisual(false) end
        if mobSetAutoBat then mobSetAutoBat(false) end
        if origStopAim then pcall(origStopAim) end
    end
    if origStopV2 and _G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() then
        pcall(origStopV2)
        if mobSetBatV2 then mobSetBatV2(false) end
    end
    if _G.__RivalHubIsBatV3 and _G.__RivalHubIsBatV3() and _G.__RivalHubStopBatV3 then
        pcall(_G.__RivalHubStopBatV3)
    end
    if _G.__RivalHubIsBatV4 and _G.__RivalHubIsBatV4() and _G.__RivalHubStopBatV4 then
        pcall(_G.__RivalHubStopBatV4)
    end
    Smart.enabled = true
    Smart.mode = nil
    Smart.forced = Smart.split and (forcedMode or "normal") or nil
    applyMode(desiredMode())
    setBtn(true)
end

function Smart.stop()
    if moonPendingCarryResume == "SmartNormal" or moonPendingCarryResume == "SmartBypass" then
        moonPendingCarryResume = nil
    end
    if not Smart.enabled then return end
    Smart.enabled = false
    Smart.forced = nil
    stopCurrent(false)
    autoBatEnabled = false
    setBtn(false)
end

function Smart.toggle()
    if not Smart.enabled and _G.MoonIsHoldingBrainrot() then
        moonTogglePending("SmartNormal")
        return false
    end
    if Smart.split then
        -- AUTO BAT button in Split mode = normal aimbot only
        if Smart.enabled and Smart.forced ~= "bypass" then
            Smart.stop()
        elseif Smart.enabled then
            Smart.forced = "normal"
            pcall(applyMode, desiredMode())
            refreshButtons()
        else
            Smart.start("normal")
        end
        return Smart.enabled
    end
    if Smart.enabled then Smart.stop() else Smart.start() end
    return Smart.enabled
end

-- AIMBOT BYPASS button / key (only works while Split Aimbot is ON): bypass aimbot only (v1/v2/v3)
function Smart.toggleBypass()
    if not Smart.split then return false end
    if not Smart.enabled and _G.MoonIsHoldingBrainrot() then
        moonTogglePending("SmartBypass")
        return false
    end
    if Smart.enabled and Smart.forced == "bypass" then
        Smart.stop()
    elseif Smart.enabled then
        Smart.forced = "bypass"
        pcall(applyMode, desiredMode())
        refreshButtons()
    else
        Smart.start("bypass")
    end
    return Smart.enabled
end

-- Resume the last requested carry-blocked feature immediately when the game
-- clears Stealing. Attribute signals are event-driven: no Heartbeat polling,
-- task.wait, debounce, or artificial delay is added.
local function moonResumeAfterCarry()
    if _G.MoonIsHoldingBrainrot() then return end
    local pending = moonPendingCarryResume
    if not pending then return end
    moonPendingCarryResume = nil
    if pending == "AutoLeft" then
        if type(startAutoLeft) == "function" then autoLeftEnabled = true; startAutoLeft() end
    elseif pending == "AutoRight" then
        if type(startAutoRight) == "function" then autoRightEnabled = true; startAutoRight() end
    elseif pending == "AutoBat" then
        if type(enableAutoBat) == "function" then enableAutoBat() end
    elseif pending == "SmartNormal" then
        if not Smart.enabled then Smart.start("normal") end
    elseif pending == "SmartBypass" then
        if not Smart.enabled then Smart.start("bypass") end
    end
end

local moonCarryCharConnection
local function moonBindCarryCharacter(character)
    if moonCarryCharConnection then
        pcall(function() moonCarryCharConnection:Disconnect() end)
        moonCarryCharConnection = nil
    end
    if character then
        moonCarryCharConnection = character:GetAttributeChangedSignal("Stealing"):Connect(moonResumeAfterCarry)
    end
end

LP:GetAttributeChangedSignal("Stealing"):Connect(moonResumeAfterCarry)
LP.CharacterAdded:Connect(function(character)
    moonBindCarryCharacter(character)
    moonResumeAfterCarry()
end)
moonBindCarryCharacter(LP.Character)

-- Fixed Aimbot ON/OFF. OFF = back to the automatic Anti-Bat switch.
function Smart.setFixed(on)
    on = on == true
    _G.MoonAimbotFixed = on
    Smart.fixed = on
    if on and Smart.split then
        -- exclusive with Split Aimbot: Smart.setSplit(false) applies the mode once (fixed already set)
        Smart.setSplit(false)
        if _G.MoonAimbotSplitSetVisual then pcall(_G.MoonAimbotSplitSetVisual, false) end
    elseif Smart.enabled then
        pcall(applyMode, desiredMode())
    end
    refreshButtons()
end

-- Normal / Bypass side of Fixed Aimbot (applies live if the aimbot is already running)
function Smart.setFixedMode(m)
    _G.MoonAimbotFixedMode = (m == "bypass") and "bypass" or "normal"
    if Smart.enabled and Smart.fixed then pcall(applyMode, desiredMode()) end
    refreshButtons()
end

-- Split Aimbot ON/OFF. OFF = back to the automatic Anti-Bat switch.
function Smart.setSplit(on)
    on = on == true
    _G.MoonAimbotSplit = on
    if on and Smart.fixed then
        Smart.fixed = false
        _G.MoonAimbotFixed = false
        if _G.MoonAimbotFixedSetVisual then pcall(_G.MoonAimbotFixedSetVisual, false) end
    end
    if Smart.split ~= on then
        Smart.split = on
        if on then
            Smart.forced = (Smart.enabled and Smart.mode and Smart.mode ~= "normal") and "bypass" or "normal"
        else
            Smart.forced = nil
        end
        if Smart.enabled then pcall(applyMode, desiredMode()) end
    end
    refreshButtons()
    if type(_G.MoonRefreshAimbotBypassUI) == "function" then pcall(_G.MoonRefreshAimbotBypassUI) end
end

function Smart.setVersion(v)
    local n = tonumber(v) or 1
    if n < 1 or n > 3 then n = 1 end
    _G.RivalAimbotBypassVersion = n
    if Smart.enabled then
        pcall(function() applyMode(desiredMode()) end)
    end
    if type(scheduleRivalHubSave) == "function" then pcall(scheduleRivalHubSave)
    elseif _G.MoonSave and _G.MoonSave.markDirty then pcall(_G.MoonSave.markDirty) end
end

-- auto-switch loop (same tick as the detector: 0.05s)
_G.__RIVAL_SMART_AIMBOT_GEN = (_G.__RIVAL_SMART_AIMBOT_GEN or 0) + 1
local _smartGen = _G.__RIVAL_SMART_AIMBOT_GEN
task.spawn(function()
    while _smartGen == _G.__RIVAL_SMART_AIMBOT_GEN do
        task.wait(0.05)
        if Smart.enabled then
            -- something else (drop, reset, manual Auto Bat, ...) stopped our aimbot -> follow it
            local m = Smart.mode
            local dead = false
            if m == "v2" then
                dead = not (_G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2())
            elseif m == "v3" then
                dead = not (_G.__RivalHubIsBatV3 and _G.__RivalHubIsBatV3())
            elseif m == "v4" then
                dead = not (_G.__RivalHubIsBatV4 and _G.__RivalHubIsBatV4())
            elseif m == "normal" or m == "v1" then
                dead = not autoBatEnabled
            end
            if dead then
                Smart.enabled = false
                Smart.forced = nil
                stopCurrent(false)
                setBtn(false)
            else
                pcall(function() applyMode(desiredMode()) end)
            end
        end
    end
end)

-- manual Auto Bat / Bat V2 buttons take over: Smart steps aside
enableAutoBat = function(...)
    if Smart.enabled then Smart.stop() end
    return origEnableAutoBat(...)
end
if origStartV2 then
    _G.__RivalHubStartBatV2 = function(...)
        if Smart.enabled and not Smart.applying then Smart.stop() end
        return origStartV2(...)
    end
end

_G.MoonHubEnemyHasAntiBat = function(plr) return enemyHasAntiBat(plr) end
end)()


-- ============================================================
-- Shift Lock auto-restore (v224)
-- After ANY feature ends (Auto Bat / Left / Right / Aimbot / TP Bat / Lock Enemy /
-- Look / Instant Reset) the character goes back to 100% normal so Shift Lock
-- works exactly like before. AutoRotate is always forced back to true (what
-- Shift Lock needs); no more "remembered" false values.
-- ============================================================
;(function()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP = Players.LocalPlayer
    if not LP then return end

    local wasActive = false
    local idleSince = tick()
    local nextEnforce = 0

    local function getHum()
        local char = LP.Character
        return char and char:FindFirstChildOfClass("Humanoid"), char
    end

    local function lookBusy()
        local t = workspace:FindFirstChild("Terrain")
        if t and (t:FindFirstChild("MoonLookAnchor") or t:FindFirstChild("MoonLookOrientation")) then return true end
        if workspace:FindFirstChild("MoonLookAnchor") or workspace:FindFirstChild("MoonLookOrientation") then return true end
        return false
    end

    local function isActive()
        local ok, r = pcall(function()
            return autoBatEnabled == true
                or autoLeftEnabled == true
                or autoRightEnabled == true
                or bodyLockEnabled == true
                or (State ~= nil and State.bypassBatEnabled == true)
                or (TPBatState ~= nil and TPBatState.enabled == true)
                or (_G.RivalSmartAimbot and _G.RivalSmartAimbot.enabled == true)
                or (_G.AmbitiousTPRagdollBusy == true)
                or (_G.AmbitiousNormalAimbotOn == true)
                or (_G.AmbitiousBatAimbotV2On == true)
                or (_G._AmbitiousInstantResetBusy == true)
                or (type(_G.MoonLookAtEnemyOn) == "boolean" and _G.MoonLookAtEnemyOn == true)
                or (_G.MoonSpin and _G.MoonSpin.enabled == true)
                or lookBusy()
        end)
        return ok and r == true
    end

    local function gameControlsRotation(hum)
        -- ragdoll / stun etc: let the game own AutoRotate, do not fight it
        if hum.PlatformStand then return true end
        local st
        pcall(function() st = hum:GetState() end)
        return st == Enum.HumanoidStateType.Physics
            or st == Enum.HumanoidStateType.Ragdoll
            or st == Enum.HumanoidStateType.FallingDown
            or st == Enum.HumanoidStateType.Dead
    end

    local function fullRestore()
        local hum, char = getHum()
        if not hum or hum.Health <= 0 then return end
        pcall(_G.MoonHubRestoreAutoRotate, hum)
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            -- leftovers of Aimbot / Bat V2 rotation helpers
            local a = root:FindFirstChild("_RivalHub_AngV"); if a then pcall(function() a:Destroy() end) end
            local at = root:FindFirstChild("_RivalHub_Att"); if at then pcall(function() at:Destroy() end) end
            if root.AssemblyAngularVelocity.Magnitude > 0.5 then
                root.AssemblyAngularVelocity = Vector3.zero
            end
        end
    end

    local _slAcc = 0
    RunService.Heartbeat:Connect(function(_slDt)
        _slAcc = _slAcc + (_slDt or 0)
        if _slAcc < 0.05 then return end
        _slAcc = 0
        local now = tick()
        if isActive() then
            wasActive = true
            idleSince = now
            return
        end
        if wasActive then
            wasActive = false
            idleSince = now
            pcall(fullRestore)
            task.delay(0.1, function() pcall(fullRestore) end)
            task.delay(0.3, function() pcall(fullRestore) end)
            return
        end
        -- idle: keep AutoRotate true (Shift Lock needs it) unless the game itself took over
        if now - idleSince > 0.25 and now >= nextEnforce then
            nextEnforce = now + 0.1
            local hum = getHum()
            if hum and hum.Health > 0 and hum.AutoRotate == false and not gameControlsRotation(hum) then
                pcall(_G.MoonHubRestoreAutoRotate, hum)
            end
        end
    end)

    LP.CharacterAdded:Connect(function()
        task.delay(0.6, function() pcall(fullRestore) end)
    end)
end)()


-- ============================================================
-- Anti Bat HARD OFF on Medusa OR bat — visual OFF, full wipe
-- When ragdoll/Medusa danger is FULLY over → auto ON again (fast)
-- ============================================================
;(function()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP = Players.LocalPlayer
    if not LP then return end

    local wasDanger = false
    local wantBackOn = false
    local resumeToken = 0
    local lastOffAt = 0

    local function isDanger(hum)
        if not hum then return false end
        local st
        pcall(function() st = hum:GetState() end)
        if hum.PlatformStand == true
            or st == Enum.HumanoidStateType.Physics
            or st == Enum.HumanoidStateType.Ragdoll
            or st == Enum.HumanoidStateType.FallingDown
            or st == Enum.HumanoidStateType.GettingUp then
            return true
        end
        local et = LP:GetAttribute("RagdollEndTime")
        if et ~= nil then
            local ok, now = pcall(function() return workspace:GetServerTimeNow() end)
            if ok and tonumber(et) and tonumber(et) > now then return true end
        end
        local medT = tonumber(_G._AmbitiousMedusaHitTime) or 0
        if medT > 0 and (tick() - medT) < 0.45 then return true end
        return false
    end

    -- Resume check: the hit itself only (GettingUp no longer blocks resume)
    local function isHitActive(hum)
        local st
        pcall(function() st = hum:GetState() end)
        if hum.PlatformStand == true
            or st == Enum.HumanoidStateType.Physics
            or st == Enum.HumanoidStateType.Ragdoll
            or st == Enum.HumanoidStateType.FallingDown then
            return true
        end
        local et = LP:GetAttribute("RagdollEndTime")
        if et ~= nil then
            local ok, now = pcall(function() return workspace:GetServerTimeNow() end)
            if ok and tonumber(et) and tonumber(et) > now then return true end
        end
        local medT = tonumber(_G._AmbitiousMedusaHitTime) or 0
        if medT > 0 and (tick() - medT) < 0.35 then return true end
        return false
    end

    local function wipeAntiBatCompletely(fromUserWantedOn)
        -- FASTEST OFF: kill the pulse loop before doing anything else
        if type(AntiBat) == "table" and AntiBat.Connection then
            local c0 = AntiBat.Connection
            AntiBat.Connection = nil
            pcall(function() c0:Disconnect() end)
        end
        _G.MoonHubAntiBatPulsing = false
        -- INSTANT OFF: if a pulse is mid-flight (random +-4000 velocity already written),
        -- put the real velocity back right now instead of waiting for the next frame.
        if type(AntiBat) == "table" then
            if AntiBat.PulseActive == true then
                pcall(function()
                    local c = LP.Character
                    local h = c and c:FindFirstChild("HumanoidRootPart")
                    if h then
                        local o = AntiBat.origXZ or Vector3.zero
                        local cur = h.Velocity
                        h.Velocity = Vector3.new(o.X, cur.Y, o.Z)
                    end
                end)
            end
            AntiBat.gen = (AntiBat.gen or 0) + 1
        end
        if fromUserWantedOn == true or antiBatEnabled == true then
            wantBackOn = true
            _G._RivalAntiBatWantOn = true
        end
        antiBatEnabled = false
        if type(AntiBat) == "table" then
            local c = AntiBat.Connection
            AntiBat.Connection = nil
            AntiBat.PulseActive = false
            if c then pcall(function() c:Disconnect() end) end
        end
        _G.MoonHubAntiBatPulsing = false
        _G._AmbitiousAntiBatSpiking = false
        _G._AmbitiousAntiBatDesiredXZ = nil
        if _G.VX7MotionCompat then
            _G.VX7MotionCompat.antiBatPulseActive = false
            _G.VX7MotionCompat.antiBatPulseEndedAt = os.clock()
        end
        pcall(stopAntiBat)
        pcall(function()
            if type(AntiBat) == "table" then
                if AntiBat.Connection then
                    AntiBat.Connection:Disconnect()
                    AntiBat.Connection = nil
                end
                AntiBat.PulseActive = false
            end
        end)
        -- Hand the hit over to Anti Ragdoll immediately (Anti Bat is fully OFF here)
        if type(_G.MoonHubAntiRagdollNow) == "function" then pcall(_G.MoonHubAntiRagdollNow) end
        -- UI stays as user left it (no visible toggle flicker)
        lastOffAt = tick()
        resumeToken = resumeToken + 1
        local myToken = resumeToken

        -- Auto-ON the very first instant the hit is over (no fixed waits): checked on
        -- Stepped, Heartbeat AND RenderStepped, whichever fires first.
        do
            local conns = {}
            local function dropAll()
                for i = 1, #conns do pcall(function() conns[i]:Disconnect() end) end
                conns = {}
            end
            local function check()
                if myToken ~= resumeToken or not wantBackOn then dropAll(); return end
                local char = LP.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                -- Anti Bat returns exactly 2 seconds after the stick / Medusa hit
                if hum and hum.Health > 0 and (tick() - lastOffAt) >= 2 then
                    dropAll()
                    wantBackOn = false
                    _G._RivalAntiBatWantOn = false
                    pcall(startAntiBat)
                end
            end
            conns[1] = RunService.Heartbeat:Connect(check)
        end
    end

    function _G.RivalAntiBatPanicOff(reason)
        local wasOn = antiBatEnabled == true
            or (type(AntiBat) == "table" and AntiBat.Connection ~= nil)
            or _G.MoonHubAntiBatPulsing == true
            or (type(AntiBat) == "table" and AntiBat.PulseActive == true)
        if not wasOn and not wantBackOn then
            return
        end
        wipeAntiBatCompletely(true)
    end

    local function panicStep()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then
            wasDanger = false
            return
        end
        local danger = isHitActive(hum)
        local medT = tonumber(_G._AmbitiousMedusaHitTime) or 0
        local medusaRecent = medT > 0 and (tick() - medT) < 0.35

        if antiBatEnabled == true or _G.MoonHubAntiBatPulsing == true
            or (type(AntiBat) == "table" and (AntiBat.Connection or AntiBat.PulseActive)) then
            if (danger and not wasDanger) or medusaRecent or (danger and antiBatEnabled == true) then
                wipeAntiBatCompletely(true)
            end
        end
        wasDanger = danger
    end

    -- One early render bind + Heartbeat only (avoids GUI hitch from 4x panicStep/frame)
    local stepName = "RivalAntiBatPanic_" .. tostring(math.random(1, 1e9))
    pcall(function()
        RunService:BindToRenderStep(stepName, Enum.RenderPriority.First.Value - 100000, panicStep)
    end)
    RunService.Heartbeat:Connect(panicStep)
    pcall(function() RunService.Stepped:Connect(panicStep) end)

    -- Event driven triggers: they fire the moment the hit is replicated, before the next
    -- frame step even runs, so Anti Bat is OFF as early as the engine allows.
    do
        local function instantWipe()
            if antiBatEnabled == true or _G.MoonHubAntiBatPulsing == true
                or (type(AntiBat) == "table" and (AntiBat.Connection or AntiBat.PulseActive)) then
                wipeAntiBatCompletely(true)
            end
        end
        local function hookHitEvents(char)
            if not char then return end
            task.spawn(function()
                local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
                if not hum then return end
                hum.StateChanged:Connect(function(_, new)
                    if new == Enum.HumanoidStateType.Physics
                        or new == Enum.HumanoidStateType.Ragdoll
                        or new == Enum.HumanoidStateType.FallingDown then
                        instantWipe()
                    end
                end)
                hum:GetPropertyChangedSignal("PlatformStand"):Connect(function()
                    if hum.PlatformStand == true then instantWipe() end
                end)
            end)
            char.DescendantAdded:Connect(function(d)
                if d:IsA("BallSocketConstraint") then instantWipe() end
            end)
        end
        if LP.Character then hookHitEvents(LP.Character) end
        LP.CharacterAdded:Connect(hookHitEvents)
    end

    pcall(function()
        LP:GetAttributeChangedSignal("RagdollEndTime"):Connect(function()
            local et = LP:GetAttribute("RagdollEndTime")
            if et == nil then return end
            local ok, now = pcall(function() return workspace:GetServerTimeNow() end)
            if ok and tonumber(et) and tonumber(et) > (now or 0) then
                if antiBatEnabled == true or (type(AntiBat) == "table" and AntiBat.Connection) then
                    wipeAntiBatCompletely(true)
                end
            end
        end)
    end)
end)()


-- ============================================================
-- VEXA DUELS AUTO SAVE — registrations that live outside the menu + restore + auto save loop
-- ============================================================
;(function()
    local MS = _G.MoonSave
    if type(MS) ~= "table" then return end
    local UIS = game:GetService("UserInputService")
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer

    local function toUDim2(t)
        if type(t) ~= "table" then return nil end
        local xs, xo, ys, yo = tonumber(t.xs), tonumber(t.xo), tonumber(t.ys), tonumber(t.yo)
        if not (xs and xo and ys and yo) then return nil end
        return UDim2.new(xs, xo, ys, yo)
    end

    local function onScreen(obj)
        local ok, res = pcall(function()
            local cam = workspace.CurrentCamera
            if not cam then return true end
            local vp = cam.ViewportSize
            local p, s = obj.AbsolutePosition, obj.AbsoluteSize
            -- at least a part of the object must stay visible
            return p.X + s.X * 0.5 > 0 and p.Y + s.Y * 0.5 > 0
                and p.X + s.X * 0.5 < vp.X and p.Y + s.Y * 0.5 < vp.Y
        end)
        return (not ok) or res == true
    end

    local function setPosSafe(obj, t)
        local pos = toUDim2(t)
        if not (obj and pos) then return false end
        local old = obj.Position
        obj.Position = pos
        if not onScreen(obj) then obj.Position = old return false end
        return true
    end

    -- ---------- Keybinds ----------
    local function bindIds()
        local ids, seen = {}, {}
        for _, src in ipairs({ DEFAULT_KB_FLAT or {}, KB or {}, _G.RivalBindMap or {} }) do
            for id in pairs(src) do
                if type(id) == "string" and not seen[id] then seen[id] = true; table.insert(ids, id) end
            end
        end
        return ids
    end
    MS.register("K:Keybinds", function()
        local out = {}
        local map = _G.RivalBindMap or {}
        for _, id in ipairs(bindIds()) do
            local b = map[id]
            if b == nil then out[id] = "None"
            elseif b == "MB3" then out[id] = "MB3"
            elseif typeof(b) == "EnumItem" then out[id] = b.Name end
        end
        return out
    end, function(t)
        if type(t) ~= "table" then return end
        _G.RivalBindMap = _G.RivalBindMap or {}
        for id, name in pairs(t) do
            local bound = nil
            if name == "MB3" then bound = "MB3"
            elseif type(name) == "string" and name ~= "None" then
                local ok, kc = pcall(function() return Enum.KeyCode[name] end)
                if ok then bound = kc end
            end
            _G.RivalBindMap[id] = bound
            if type(KB) == "table" then
                if type(KB[id]) ~= "table" then KB[id] = { kb = nil, gp = nil } end
                KB[id].kb = nil; KB[id].gp = nil
                if bound == "MB3" then KB[id].kb = "MB3"
                elseif bound then
                    if name:find("Button") or name:find("DPad") then KB[id].gp = bound else KB[id].kb = bound end
                end
                if type(KeySys) == "table" and type(KeySys.entries) == "table" then KeySys.entries[id] = KB[id] end
            end
        end
        if type(_G.RivalRefreshKeybinds) == "function" then pcall(_G.RivalRefreshKeybinds) end
        if type(_G.RivalHubRefreshKeybinds) == "function" then pcall(_G.RivalHubRefreshKeybinds) end
    end, 15)

    -- ---------- Speed mode (Normal / Carry / Lagger / Lagger Carry) ----------
    MS.register("V:Speed Mode", function()
        return type(getCurrentSpeedModeName) == "function" and getCurrentSpeedModeName() or nil
    end, function(v)
        if type(setSpeedMode) == "function" and type(v) == "string" then setSpeedMode(v) end
    end, 70)

    -- ---------- Positions: main menu ----------
    MS.register("P:Main Menu", function()
        if not main then return nil end
        if _G.RivalHubGuiOpen == false and typeof(_G.__RivalHubMainOriginalPos) == "UDim2" then
            return _G.__RivalHubMainOriginalPos
        end
        return main.Position
    end, function(t)
        if main and setPosSafe(main, t) then _G.__RivalHubMainOriginalPos = main.Position end
    end, 5)

    MS.register("P:Mini Button", function()
        return miniBtn and miniBtn.Position or nil
    end, function(t)
        if miniBtn and setPosSafe(miniBtn, t) then _G.__RivalHubMiniOriginalPos = miniBtn.Position end
    end, 5)

    MS.register("V:Menu Open", function()
        return _G.RivalHubGuiOpen ~= false
    end, function(v)
        if v == false then
            if type(hideGui) == "function" then hideGui() end
        elseif v == true then
            if type(showGui) == "function" then showGui() end
        end
    end, 95)

    -- ---------- Position: auto steal bar ----------
    MS.register("P:Steal Bar", function()
        if pbFrame and pbFrame.Parent then
            return {
                xs = pbFrame.Position.X.Scale,
                xo = pbFrame.Position.X.Offset,
                ys = pbFrame.Position.Y.Scale,
                yo = pbFrame.Position.Y.Offset,
            }
        end
        if savedProgressBarPos then
            local p = savedProgressBarPos
            return { xs = p.X.Scale, xo = p.X.Offset, ys = p.Y.Scale, yo = p.Y.Offset }
        end
        return nil
    end, function(t)
        if type(t) ~= "table" then return end
        local pos = toUDim2(t)
        if not pos then return end
        savedProgressBarPos = pos
        if pbFrame then
            -- Always apply saved position (do not reject via onScreen while hidden)
            local wasVisible = pbFrame.Visible
            pbFrame.Visible = true
            pbFrame.Position = pos
            pbFrame.Visible = wasVisible
            -- If still somehow invalid, keep the saved value for next show
            savedProgressBarPos = pbFrame.Position
        end
    end, 5)

    -- Steal bar size (scale %)
    if MS.items and not MS.items["N:Steal Bar Size"] then
        MS.register("N:Steal Bar Size", function()
            return tonumber(stealBarScaleValue) or 81
        end, function(v)
            v = tonumber(v)
            if not v then return end
            v = math.clamp(math.floor(v + 0.5), 50, 150)
            stealBarScaleValue = v
            if pbFrame then
                if not pbScale then pbScale = Instance.new("UIScale", pbFrame) end
                pbScale.Scale = v / 100
            end
        end, 20)
    end

    -- ---------- Positions: every mobile button ----------
    local panel = MobilePanel or _G.RivalHubMobilePanel
    if panel then
        for _, child in ipairs(panel:GetChildren()) do
            if child:IsA("TextButton") or child:IsA("ImageButton") then
                local btn = child
                MS.register("P:Mobile/" .. btn.Name, function()
                    return btn.Parent and btn.Position or nil
                end, function(t)
                    if btn.Parent and setPosSafe(btn, t) then
                        savedButtonPositions = savedButtonPositions or {}
                        savedButtonPositions[btn.Name] = { X = btn.Position.X.Offset, Y = btn.Position.Y.Offset }
                    end
                end, 5)
            end
        end
    end

    -- ---------- Active tab ----------
    MS.register("V:Active Tab", function()
        if type(tabButtons) ~= "table" then return nil end
        for i, b in ipairs(tabButtons) do
            if b:GetAttribute("MoonTabActive") == true then return i end
        end
        return nil
    end, function(v)
        local f = _G.MoonSaveRefs and _G.MoonSaveRefs.tabSelect[tonumber(v) or 0]
        if type(f) == "function" then f() end
    end, 90)

    
-- Anti Lag / _hidden_AL1 / _hidden_AL2 mode + toggle save (mutual exclusive)
pcall(function()
    local MS = _G.MoonSave
    if type(MS) ~= "table" or type(MS.register) ~= "function" then return end
    local function isAL2()
        return _G.MoonHubAntiLag2 and (_G.MoonHubAntiLag2.enabled == true or _G.MoonHubAntiLag2._alRunning == true)
    end
    local function stopAllAntiLag()
        pcall(function() if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.disable() end end)
        pcall(function() if _G.MoonHubAntiLag1 then _G.MoonHubAntiLag1.disable() end end)
        pcall(function()
            if _G.MoonHubAntiLag and _G.MoonHubAntiLag.undo then _G.MoonHubAntiLag.undo() end
            if type(disableAntiLag) == "function" then disableAntiLag() end
        end)
        if _G.MoonHubAntiLag2Visual then pcall(_G.MoonHubAntiLag2Visual, false) end
        if _G.MoonHubAntiLag1Visual then pcall(_G.MoonHubAntiLag1Visual, false) end
        if _G.MoonHubAntiLagVisual then pcall(_G.MoonHubAntiLagVisual, false) end
    end
    MS.register("T:Anti Lag", function()
        if (_G.MoonHubAntiLag1 and _G.MoonHubAntiLag1.enabled) or isAL2() then return false end
        return (_G.MoonHubAntiLag and _G.MoonHubAntiLag.enabled == true) or false
    end, function(v)
        local on = v == true
        if on then
            stopAllAntiLag()
            if _G.MoonHubAntiLagVisual then pcall(_G.MoonHubAntiLagVisual, true) end
            pcall(function() if _G.MoonHubAntiLag and _G.MoonHubAntiLag.apply then _G.MoonHubAntiLag.apply() end end)
            antiLagEnabled = true
            _G.MoonHubAntiLagMode = "Default"
        else
            pcall(function() if _G.MoonHubAntiLag and _G.MoonHubAntiLag.undo then _G.MoonHubAntiLag.undo() end end)
            if _G.MoonHubAntiLagVisual then pcall(_G.MoonHubAntiLagVisual, false) end
            antiLagEnabled = (_G.MoonHubAntiLag1 and _G.MoonHubAntiLag1.enabled == true) or isAL2() or false
        end
    end, 40)
    MS.register("T:_hidden_AL1", function()
        return (_G.MoonHubAntiLag1 and _G.MoonHubAntiLag1.enabled) == true
    end, function(v)
        local on = v == true
        if on then
            stopAllAntiLag()
            if _G.MoonHubAntiLag1Visual then pcall(_G.MoonHubAntiLag1Visual, true) end
            if _G.MoonHubAntiLag1 then _G.MoonHubAntiLag1.enable() end
            antiLagEnabled = true
            _G.MoonHubAntiLagMode = "_hidden_AL1"
        else
            if _G.MoonHubAntiLag1 then _G.MoonHubAntiLag1.disable() end
            if _G.MoonHubAntiLag1Visual then pcall(_G.MoonHubAntiLag1Visual, false) end
            antiLagEnabled = (_G.MoonHubAntiLag and _G.MoonHubAntiLag.enabled == true) or isAL2() or false
        end
    end, 40)
    MS.register("T:_hidden_AL2", function()
        return isAL2() == true
    end, function(v)
        local on = v == true
        if on then
            stopAllAntiLag()
            if _G.MoonHubAntiLag2Visual then pcall(_G.MoonHubAntiLag2Visual, true) end
            if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.enable() end
            antiLagEnabled = true
            _G.MoonHubAntiLagMode = "_hidden_AL2"
        else
            if _G.MoonHubAntiLag2 then _G.MoonHubAntiLag2.disable() end
            if _G.MoonHubAntiLag2Visual then pcall(_G.MoonHubAntiLag2Visual, false) end
            antiLagEnabled = (_G.MoonHubAntiLag and _G.MoonHubAntiLag.enabled == true)
                or (_G.MoonHubAntiLag1 and _G.MoonHubAntiLag1.enabled == true) or false
        end
    end, 40)
    MS.register("V:Anti Lag Mode", function()
        if isAL2() then return "_hidden_AL2" end
        if _G.MoonHubAntiLag1 and _G.MoonHubAntiLag1.enabled then return "_hidden_AL1" end
        return "Default"
    end, function(v)
        if v == "_hidden_AL2" or v == "_hidden_AL1" or v == "Default" then
            _G.MoonHubAntiLagMode = v
        end
    end, 41)
end)


    -- Explicit feature keys (balanced with reset defaults)
    pcall(function()
        local MS = _G.MoonSave
        if type(MS) ~= "table" or type(MS.register) ~= "function" then return end
        -- AutoPlay side memory used by TP Ragdoll (lato + JobId, same as Ambitious)
        if not MS.items["V:AutoPlay Job"] then
            MS.register("V:AutoPlay Job", function()
                local A = _G.AmbitiousAutoPlay
                return A and A.saveJob or nil
            end, function(v)
                if type(v) == "string" and v ~= "" then _G._AmbAutoPlaySavedJob = v end
            end, 44)
            MS.register("V:AutoPlay Side", function()
                local A = _G.AmbitiousAutoPlay
                return A and A.saveSide or nil
            end, function(v)
                if v == "L" or v == "R" then
                    _G._AmbAutoPlaySavedSide = v
                    if _G.AmbitiousAutoPlay and _G.AmbitiousAutoPlay.restore then
                        pcall(_G.AmbitiousAutoPlay.restore)
                    end
                end
            end, 45)
        end
        if not MS.items["T:TP Ragdoll"] then
            MS.register("T:TP Ragdoll", function()
                return _G.AmbitiousTPRagdollEnabled == true
            end, function(v)
                local on = v == true
                if _G.AmbitiousTPRagdoll and _G.AmbitiousTPRagdoll.set then
                    _G.AmbitiousTPRagdoll.set(on)
                else
                    _G.AmbitiousTPRagdollEnabled = on
                end
                if _G._RivalSetTPRagdollVisual then pcall(_G._RivalSetTPRagdollVisual, on) end
            end, 45)
        end
        if not MS.items["V:Normal Aimbot"] then
            MS.register("V:Normal Aimbot", function()
                return tonumber(_G.RivalAimbotNormalVersion) == 2 and 2 or 1
            end, function(v)
                _G.RivalAimbotNormalVersion = (tonumber(v) == 2) and 2 or 1
                local l = _G.MoonSaveRefs and _G.MoonSaveRefs.normalAimLbl
                if l then l.Text = (_G.RivalAimbotNormalVersion == 2) and "v2" or "v1" end
            end, 20)
        end
        if not MS.items["V:Bypass Aimbot"] then
            MS.register("V:Bypass Aimbot", function()
                local n = tonumber(_G.RivalAimbotBypassVersion) or 1
                if n < 1 or n > 3 then n = 1 end
                return n
            end, function(v)
                local n = tonumber(v) or 1
                if n < 1 or n > 3 then n = 1 end
                _G.RivalAimbotBypassVersion = n
                local l = _G.MoonSaveRefs and _G.MoonSaveRefs.bypassLbl
                if l then l.Text = (n == 3 and "v3") or (n == 2 and "v2") or "v1" end
            end, 20)
        end
    end)

-- ---------- RESET SETTINGS: whole script back to first-run, save file deleted ----------
    local NO_RESET = { ["V:Active Tab"] = true }
    function MS.resetAll()
        MS.restoring = true
        MS._resettingAll = true
        -- one-shot actions that are not menu switches
        pcall(function()
            if _G.RivalSmartAimbot and _G.RivalSmartAimbot.enabled then _G.RivalSmartAimbot.stop() end
            if _G.__RivalHubStopBatV3 then pcall(_G.__RivalHubStopBatV3) end
            if _G.__RivalHubStopBatV4 then pcall(_G.__RivalHubStopBatV4) end
            if _G.AmbitiousTPRagdoll and _G.AmbitiousTPRagdoll.set then _G.AmbitiousTPRagdoll.set(false) end
            _G.AmbitiousTPRagdollMode = 1
            if _G._RivalSetTPRagdollModeVisual then pcall(_G._RivalSetTPRagdollModeVisual, 1) end
            if _G.MoonHubAntiLag1 and _G.MoonHubAntiLag1.disable then _G.MoonHubAntiLag1.disable() end
            if _G.MoonHubAntiLag2 and _G.MoonHubAntiLag2.disable then _G.MoonHubAntiLag2.disable() end
            if _G.MoonSpin then
                _G.MoonSpin.userWanted = false
                _G.MoonSpin.autoCarry = true -- factory default for Auto Spin
                _G.MoonSpin.carryLock = false
                if _G.MoonSpin.apply then _G.MoonSpin.apply() end
            end
            if _G.MoonHubAntiLag and _G.MoonHubAntiLag.undo then _G.MoonHubAntiLag.undo() end
            _G.RivalAimbotBypassVersion = 1
            _G.RivalAimbotNormalVersion = 1
            _G.MoonAimbotFixedMode = "normal"
            _G.MoonHubAntiLagMode = "Default"
            -- Auto Steal reset
            autoStealMode = "V2"
            _G.MoonHubAutoStealMode = "V2"
            if CONFIG then
                CONFIG.AUTO_STEAL_ENABLED = false
                CONFIG.STEAL_RANGE = 65
            end
            if Steal then Steal.StealRadius = (AUTO_STEAL_V1_RADIUS or 10); Steal.AutoStealEnabled = false end
            if type(stopAutoSteal) == "function" then pcall(stopAutoSteal) end
            if autoStealModeBtn then autoStealModeBtn.Text = "V 2" end
            if type(syncAutoStealRadiusUI) == "function" then pcall(syncAutoStealRadiusUI) end
        end)
        pcall(function()
            if autoLeftEnabled then autoLeftEnabled = false; if stopAutoLeft then stopAutoLeft() end end
            if autoRightEnabled then autoRightEnabled = false; if stopAutoRight then stopAutoRight() end end
            if autoBatEnabled and disableAutoBat then disableAutoBat() end
            if dropActive and stopDropBrainrot then stopDropBrainrot() end
            if _G.__RivalHubIsBatV2 and _G.__RivalHubIsBatV2() and _G.__RivalHubStopBatV2 then _G.__RivalHubStopBatV2() end
            for _, fn in ipairs({ mobSetAutoLeft, mobSetAutoRight, mobSetAimbot, mobSetAutoBat, mobSetDropBR, mobSetTpDown, mobSetBatV2, mobSetAimbotBypass }) do
                if type(fn) == "function" then pcall(fn, false) end
            end
            if type(VX7A) == "table" and tonumber(VX7A.index) and VX7A.index ~= 0 and VX7A.stop then pcall(VX7A.stop) end
        end)
        -- every saved item back to its first-run value: switches first (features stop), then values / positions
        local list = {}
        for _, key in ipairs(MS.order) do
            local it = MS.items[key]
            if it.set and it.default ~= nil and not NO_RESET[key] then table.insert(list, { key = key, it = it }) end
        end
        table.sort(list, function(a, b)
            if a.it.prio == b.it.prio then return a.key < b.key end
            return a.it.prio > b.it.prio
        end)
        for _, e in ipairs(list) do
            local ok, err = pcall(e.it.set, e.it.default)
            if not ok then warn("[Vexa Duels Save] reset '" .. e.key .. "': " .. tostring(err)) end
        end
        pcall(function() if type(resetMovementState) == "function" then resetMovementState() end end)
        pcall(function() if type(updateProgressBarVisibility) == "function" then updateProgressBarVisibility() end end)
        -- delete the save: next run is exactly like the very first run
        MS.clear()
        MS.lastSig = MS.sig(MS.snapshot().values)
        MS.restoring = false
        -- Keep reset batching active while the runtime factory reset runs.
        -- This prevents its callbacks from racing the final verified save.
        -- Also force runtime defaults (Anti Lag, TP Ragdoll, aimbot versions, speeds...)
        local factoryResetOK, factoryResetResult = true, true
        if type(resetToFactoryDefaults) == "function" then
            factoryResetOK, factoryResetResult = pcall(resetToFactoryDefaults)
        end
        MS._resettingAll = false
        if not factoryResetOK or factoryResetResult == false then
            warn("[Vexa Duels Save] factory reset reported an error")
        end
        MS.data = nil
        MS._dirty = true
        MS.lastSig = nil
        MS.restoring = false
        local persisted = false
        local saveCallOK, saveResult = pcall(MS.saveNow, true)
        persisted = saveCallOK and saveResult == true
        if not persisted then
            warn("[Vexa Duels Save] reset applied in-session, but defaults could not be written to disk")
            return false
        end
        if not factoryResetOK or factoryResetResult == false then
            return false
        end
        print("[Vexa Duels Save] Reset Settings done - defaults saved")
        return true
    end

    -- ---------- restore (after the first-run "everything OFF" pass) ----------
    task.delay(0.2, function()
        if _G.MoonSave ~= MS then return end
        local applied = MS.restore()
        _G._MoonHubRestoreDone = true
        -- respawn handler re-applies features from these globals; keep mobile buttons painted
        pcall(function() if type(resetMovementState) == "function" then resetMovementState() end end)
        pcall(function() if type(updateProgressBarVisibility) == "function" then updateProgressBarVisibility() end end)
        -- re-sync Spin → Anti Die lock after all toggles restored
        pcall(function()
            if _G.MoonSpin and type(_G.MoonSpin.syncSpinAntiDie) == "function" then
                _G.MoonSpin.syncSpinAntiDie()
            elseif _G.MoonSpin and type(_G.MoonSpin.apply) == "function" then
                _G.MoonSpin.apply()
            end
        end)
        -- re-apply steal bar position after UI is fully up
        pcall(function()
            if pbFrame and savedProgressBarPos then
                pbFrame.Position = savedProgressBarPos
            end
        end)
        MS.ready = true
        MS.lastSig = MS.data and MS.data.values and MS.sig(MS.snapshot().values) or nil
        if applied > 0 then
            print(("[Vexa Duels Save] restored %d saved settings"):format(applied))
        else
            print("[Vexa Duels Save] no save yet - auto save is ON")
        end
        pcall(MS.saveNow, true)

        -- Autosave watchdog: inspect registered settings/positions every 0.5s,
        -- so even a control without a direct callback is saved well within 2s.
        task.spawn(function()
            while _G.MoonSave == MS do
                task.wait(0.5)
                if _G.MoonSave ~= MS then break end
                local okSnapshot, snapshot = pcall(function() return MS.snapshot() end)
                if okSnapshot and type(snapshot) == "table" and type(snapshot.values) == "table" then
                    local currentSig = MS.sig(snapshot.values)
                    if currentSig ~= MS.lastSig then MS._dirty = true end
                end
                if MS._dirty then
                    local okSave, saved = pcall(MS.saveNow)
                    if not okSave or saved ~= true then MS._dirty = true end
                end
            end
        end)
    end)

    -- save right when the mouse / finger is released (end of every drag or click)
    if _G._MoonSaveInputConn then pcall(function() _G._MoonSaveInputConn:Disconnect() end) end
    local _lastInputSave = 0
    _G._MoonSaveInputConn = UIS.InputEnded:Connect(function(input)
        -- Only end-of-drag / click: not every key. Debounced for Android FPS.
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            local now = os.clock()
            if now - _lastInputSave < 0.15 then
                MS._dirty = true
                return
            end
            _lastInputSave = now
            MS.markDirty()
        elseif input.UserInputType == Enum.UserInputType.Keyboard then
            MS.markDirty()
        end
    end)

    -- Last-chance saves: PlayerRemoving is not consistently fired for the local
    -- client, so also flush on teleport and DataModel shutdown when supported.
    pcall(function()
        Players.PlayerRemoving:Connect(function(p)
            if p == LP then pcall(MS.saveNow, true) end
        end)
    end)
    pcall(function()
        if LP and LP.OnTeleport then
            LP.OnTeleport:Connect(function()
                pcall(MS.saveNow, true)
            end)
        end
    end)
    pcall(function()
        game:BindToClose(function()
            pcall(MS.saveNow, true)
        end)
    end)
end)()

-- [VEXA DUELS signature 3/3]
do
    local env = (type(getgenv) == "function" and getgenv()) or _G
    local sig, name = {77,79,79,78,32,72,85,66}, ""
    for _, b in ipairs(sig) do name = name .. string.char(b) end
    env.MOON_HUB_SIGNATURE = name
    env.MoonHubWhoAmI = env.MoonHubWhoAmI or function() return name .. " (Moon_v230)" end
end


-- force menu-open button logo
pcall(function()
    task.defer(function()
        task.wait(0.5)
        local function applyLogo(btn)
            if not btn then return end
            local logo = btn:FindFirstChild("VexaLogo")
            if not logo then
                logo = Instance.new("ImageLabel")
                logo.Name = "VexaLogo"
                logo.Parent = btn
            end
            logo.BackgroundTransparency = 1
            logo.AnchorPoint = Vector2.new(0.5, 0.5)
            logo.Size = UDim2.new(1, -6, 1, -6)
            logo.Position = UDim2.new(0.5, 0, 0.5, 0)
            logo.Image = "rbxassetid://131815602543535"
            logo.ScaleType = Enum.ScaleType.Fit
            logo.ImageTransparency = 0
            logo.Visible = true
            logo.ZIndex = (btn.ZIndex or 20) + 2
            btn.Text = ""
            btn.Size = UDim2.new(0, 148, 0, 42)
            btn.ClipsDescendants = true
        end
        pcall(function()
            for _, root in ipairs({game:GetService("CoreGui"), game:GetService("Players").LocalPlayer and game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")}) do
                if root then
                    local m = root:FindFirstChild("MinimizedFrame", true)
                    if m then applyLogo(m) end
                end
            end
        end)
    end)
end)


-- ============================================================
-- VEXA EXTRAS (safe layer — does not touch core combat logic)
-- ============================================================
pcall(function()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UIS = game:GetService("UserInputService")
    local TS = game:GetService("TweenService")
    local Lighting = game:GetService("Lighting")
    local LP = Players.LocalPlayer
    if not LP then return end

    local function parentGui()
        local g
        pcall(function() g = game:GetService("CoreGui") end)
        if g then return g end
        return LP:FindFirstChild("PlayerGui")
    end

    -- ---------- elegant toast ----------
    local function vexaToast(msg, dur)
        pcall(function()
            dur = dur or 1.6
            local parent = parentGui()
            if not parent then return end
            local old = parent:FindFirstChild("VexaExtraToast")
            if old then old:Destroy() end
            local gui = Instance.new("ScreenGui")
            gui.Name = "VexaExtraToast"
            gui.ResetOnSpawn = false
            gui.IgnoreGuiInset = true
            gui.DisplayOrder = 250000
            gui.Parent = parent
            local bar = Instance.new("Frame", gui)
            bar.AnchorPoint = Vector2.new(0.5, 0)
            bar.Position = UDim2.new(0.5, 0, 0, -40)
            bar.Size = UDim2.new(0, math.clamp(#tostring(msg) * 7 + 40, 140, 320), 0, 32)
            bar.BackgroundColor3 = Color3.fromRGB(16, 14, 28)
            bar.BackgroundTransparency = 0.08
            bar.BorderSizePixel = 0
            Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 10)
            local st = Instance.new("UIStroke", bar)
            st.Color = Color3.fromRGB(160, 130, 255)
            st.Thickness = 1.2
            st.Transparency = 0.25
            local lbl = Instance.new("TextLabel", bar)
            lbl.Size = UDim2.new(1, -12, 1, 0)
            lbl.Position = UDim2.new(0, 6, 0, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = tostring(msg)
            lbl.TextColor3 = Color3.fromRGB(240, 235, 255)
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 13
            TS:Create(bar, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, 0, 0, 12)
            }):Play()
            task.delay(dur, function()
                pcall(function()
                    local tw = TS:Create(bar, TweenInfo.new(0.22), {
                        Position = UDim2.new(0.5, 0, 0, -44),
                        BackgroundTransparency = 1
                    })
                    tw:Play()
                    tw.Completed:Wait()
                    gui:Destroy()
                end)
            end)
        end)
    end
    _G.vexaToast = vexaToast

    -- ---------- Ping Guard (small, top, not covering) ----------
    local pingGui, pingLbl
    local lastPingWarn = 0
    pcall(function()
        local parent = parentGui()
        if not parent then return end
        pingGui = Instance.new("ScreenGui")
        pingGui.Name = "VexaPingGuard"
        pingGui.ResetOnSpawn = false
        pingGui.IgnoreGuiInset = true
        pingGui.DisplayOrder = 240000
        pingGui.Parent = parent
        pingLbl = Instance.new("TextLabel", pingGui)
        pingLbl.AnchorPoint = Vector2.new(0.5, 0)
        pingLbl.Position = UDim2.new(0.5, 0, 0, 4)
        pingLbl.Size = UDim2.new(0, 200, 0, 18)
        pingLbl.BackgroundColor3 = Color3.fromRGB(20, 12, 12)
        pingLbl.BackgroundTransparency = 0.35
        pingLbl.BorderSizePixel = 0
        pingLbl.Text = ""
        pingLbl.TextColor3 = Color3.fromRGB(255, 210, 120)
        pingLbl.Font = Enum.Font.GothamBold
        pingLbl.TextSize = 11
        pingLbl.Visible = false
        Instance.new("UICorner", pingLbl).CornerRadius = UDim.new(0, 6)
    end)

    task.spawn(function()
        while true do
            task.wait(1.2)
            pcall(function()
                local ping = 0
                local ok, stats = pcall(function() return game:GetService("Stats") end)
                if ok and stats then
                    local net = stats:FindFirstChild("Network")
                    local item = net and net:FindFirstChild("ServerStatsItem")
                    local pingItem = item and item:FindFirstChild("Data Ping")
                    if pingItem and pingItem.GetValueString then
                        local s = pingItem:GetValueString()
                        ping = tonumber((tostring(s):match("(%d+)"))) or 0
                    end
                end
                if ping >= 120 and pingLbl then
                    pingLbl.Text = "  PING " .. tostring(ping) .. " · don't duel  "
                    pingLbl.Visible = true
                    if os.clock() - lastPingWarn > 8 then
                        lastPingWarn = os.clock()
                        -- no big toast — label only
                    end
                elseif pingLbl then
                    pingLbl.Visible = false
                end
            end)
        end
    end)

    -- ---------- Overhead speed: current mode + value only (white) ----------
    local speedBillboard
    local function attachSpeedHud(char)
        pcall(function()
            if speedBillboard then pcall(function() speedBillboard:Destroy() end) end
            local head = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))
            if not head then return end
            local bb = Instance.new("BillboardGui")
            bb.Name = "VexaSpeedHud"
            bb.AlwaysOnTop = true
            bb.Size = UDim2.new(0, 140, 0, 22)
            bb.StudsOffset = Vector3.new(0, 2.45, 0)
            bb.MaxDistance = 90
            bb.Parent = head
            speedBillboard = bb
            local lbl = Instance.new("TextLabel", bb)
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            lbl.Font = Enum.Font.GothamBlack
            lbl.TextSize = 14
            lbl.TextStrokeTransparency = 0.35
            lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            lbl.Text = "Normal 16"
            task.spawn(function()
                while bb.Parent do
                    pcall(function()
                        local ns = tonumber(rawget(_G, "NS")) or (type(NS) == "number" and NS) or 16
                        local cs = tonumber(rawget(_G, "CS")) or (type(CS) == "number" and CS) or 16
                        local ls = tonumber(rawget(_G, "LAGGER_SPEED")) or (type(LAGGER_SPEED) == "number" and LAGGER_SPEED) or 45
                        local lcs = tonumber(rawget(_G, "LAGGER_CARRY_SPEED")) or (type(LAGGER_CARRY_SPEED) == "number" and LAGGER_CARRY_SPEED) or 15

                        -- Prefer real script speed mode (floating / menu toggles)
                        local mode = "Normal"
                        pcall(function()
                            if type(getCurrentSpeedModeName) == "function" then
                                mode = getCurrentSpeedModeName() or "Normal"
                            end
                        end)
                        -- also allow external override
                        if type(_G.VexaForceSpeedMode) == "string" and _G.VexaForceSpeedMode ~= "" then
                            mode = _G.VexaForceSpeedMode
                        end

                        local spd = ns
                        if mode == "Lagger Carry" then
                            spd = lcs
                        elseif mode == "Lagger" then
                            spd = ls
                        elseif mode == "Carry" then
                            spd = cs
                        else
                            mode = "Normal"
                            spd = ns
                        end

                        lbl.Text = tostring(mode) .. "  " .. tostring(math.floor(tonumber(spd) or 0))
                        _G.VexaSpeedHudText = lbl.Text
                    end)
                    task.wait(0.15)
                end
            end)
        end)
    end
    if LP.Character then attachSpeedHud(LP.Character) end
    LP.CharacterAdded:Connect(attachSpeedHud)

    -- ---------- Panic Hide ----------
    local panicHidden = false
    local function setPanic(on)
        panicHidden = on == true
        local roots = {}
        pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
        pcall(function() table.insert(roots, LP:FindFirstChild("PlayerGui")) end)
        for _, root in ipairs(roots) do
            if root then
                for _, name in ipairs({"RivalHubGui", "VexaDuelsGui", "VexaDuelsMobilePanel", "MoonHubGui"}) do
                    local g = root:FindFirstChild(name, true)
                    if g and g:IsA("ScreenGui") then
                        if panicHidden then
                            g:SetAttribute("VexaPrevEnabled", g.Enabled)
                            g.Enabled = false
                        else
                            local prev = g:GetAttribute("VexaPrevEnabled")
                            g.Enabled = (prev ~= false)
                        end
                    end
                end
                -- hide floating mobile panel frames
                for _, d in ipairs(root:GetDescendants()) do
                    if d:IsA("ScreenGui") and (d.Name:find("Mobile") or d.Name:find("Floating") or d.Name == "VexaDuelsMobilePanel") then
                        if panicHidden then
                            d:SetAttribute("VexaPrevEnabled", d.Enabled)
                            d.Enabled = false
                        else
                            d.Enabled = d:GetAttribute("VexaPrevEnabled") ~= false
                        end
                    end
                end
            end
        end
        -- still show mini open if not panic? hide all
        vexaToast(panicHidden and "UI hidden" or "UI restored", 1.2)
    end
    _G.VexaPanicHide = setPanic

    -- ---------- Theme cycle (menu main colors soft) ----------
    local themes = {
        {name = "Violet", accent = Color3.fromRGB(160, 120, 255), bg = Color3.fromRGB(22, 18, 36)},
        {name = "Ice", accent = Color3.fromRGB(120, 175, 255), bg = Color3.fromRGB(12, 16, 24)},
        {name = "Clean", accent = Color3.fromRGB(220, 220, 230), bg = Color3.fromRGB(18, 18, 22)},
    }
    _G.VexaThemeIndex = 1
    function _G.VexaCycleTheme()
        _G.VexaThemeIndex = (_G.VexaThemeIndex % #themes) + 1
        local th = themes[_G.VexaThemeIndex]
        pcall(function()
            for _, root in ipairs({game:GetService("CoreGui"), LP:FindFirstChild("PlayerGui")}) do
                if root then
                    for _, d in ipairs(root:GetDescendants()) do
                        if d:IsA("Frame") and d.Name == "Main" then
                            d.BackgroundColor3 = th.bg
                            local st = d:FindFirstChildOfClass("UIStroke")
                            if st then st.Color = th.accent end
                        end
                    end
                end
            end
        end)
        vexaToast("Theme: " .. th.name, 1.2)
    end

    -- ---------- Steal % color soft boost on existing fill ----------
    task.spawn(function()
        while true do
            task.wait(0.4)
            pcall(function()
                if progressFill and progressFill.Parent then
                    local sz = progressFill.Size and progressFill.Size.X.Scale or 0
                    if sz > 0.75 then
                        progressFill.BackgroundColor3 = Color3.fromRGB(140, 255, 180)
                    elseif sz > 0.4 then
                        progressFill.BackgroundColor3 = Color3.fromRGB(160, 200, 255)
                    else
                        progressFill.BackgroundColor3 = Color3.fromRGB(120, 175, 255)
                    end
                end
            end)
        end
    end)

    print("[Vexa Duels] extras ready")
end)


-- VEXA: menu-wide click sound (covers toggles, tabs, boxes, steppers)
pcall(function()
    task.defer(function()
        task.wait(1.0)
        local LP = game:GetService("Players").LocalPlayer
        local connected = setmetatable({}, { __mode = "k" })
        local function trySound()
            pcall(function()
                if playVexaMenuSound then playVexaMenuSound() end
            end)
        end
        local function hook(obj)
            if not obj or connected[obj] then return end
            if not (obj:IsA("TextButton") or obj:IsA("ImageButton") or obj:IsA("TextBox")) then return end
            connected[obj] = true
            if obj:IsA("TextBox") then
                obj.Focused:Connect(trySound)
            else
                obj.MouseButton1Click:Connect(trySound)
            end
        end
        local function scan(root)
            if not root then return end
            for _, d in ipairs(root:GetDescendants()) do
                hook(d)
            end
            root.DescendantAdded:Connect(function(d)
                task.defer(hook, d)
            end)
        end
        local function scanAll()
            pcall(function() scan(game:GetService("CoreGui")) end)
            pcall(function()
                if LP then scan(LP:FindFirstChild("PlayerGui")) end
            end)
        end
        scanAll()
        -- re-scan occasionally for rebuilt pages
        task.spawn(function()
            for _ = 1, 8 do
                task.wait(1.5)
                scanAll()
            end
        end)
    end)
end)


-- ============================================================
-- VEXA ANIM PACKS (Ambitious-style track system — real walk/run)
-- ============================================================
do
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer

    local VEXA_ANIM_PACKS = {
        Pack1 = {
            idle = "rbxassetid://619542203",
            walk = "rbxassetid://619544080",
            run  = "rbxassetid://619543231",
            jump = "rbxassetid://619542888",
            fall = "rbxassetid://619541867",
        },
        Pack2 = {
            idle = "rbxassetid://754637456",
            walk = "rbxassetid://754636298",
            run  = "rbxassetid://754635032",
            jump = "rbxassetid://754637084",
            fall = "rbxassetid://754636589",
        },
        Pack3 = {
            idle = "rbxassetid://1113742618",
            walk = "rbxassetid://1113741192",
            run  = "rbxassetid://1113740510",
            jump = "rbxassetid://1113742359",
            fall = "rbxassetid://1113742092",
        },
        Pack4 = {
            idle = "rbxassetid://126354114956642",
            walk = "rbxassetid://106810508343012",
            run  = "rbxassetid://124765145869332",
            jump = "rbxassetid://115715495289805",
            fall = "rbxassetid://93993406355955",
        },
        Pack5 = {
            idle = "rbxassetid://619535834",
            walk = "rbxassetid://619537468",
            run  = "rbxassetid://619536621",
            jump = "rbxassetid://619536283",
            fall = "rbxassetid://619535616",
        },
    }

    local enabled = false
    local currentName = "Off"
    local tracks = {}
    local currentAnim = "idle"
    local conns = {}
    local charConn = nil

    local function stopAll()
        for _, t in pairs(tracks) do
            pcall(function() t:Stop(0) end)
        end
        tracks = {}
        for _, c in ipairs(conns) do
            pcall(function() c:Disconnect() end)
        end
        conns = {}
    end

    local function loadTrack(animator, id)
        local animation = Instance.new("Animation")
        local resolved = id
        pcall(function()
            local objects = game:GetObjects(id)
            for _, obj in pairs(objects) do
                if obj:IsA("Animation") then
                    resolved = obj.AnimationId
                    break
                end
                local deep = obj:FindFirstChildWhichIsA("Animation", true)
                if deep then
                    resolved = deep.AnimationId
                    break
                end
            end
        end)
        animation.AnimationId = resolved
        return animator:LoadAnimation(animation)
    end

    local function restoreDefault(char)
        stopAll()
        if not char then return end
        local Animate = char:FindFirstChild("Animate")
        if Animate then
            Animate.Disabled = false
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            local animator = hum:FindFirstChildOfClass("Animator")
            if animator then
                for _, t in ipairs(animator:GetPlayingAnimationTracks()) do
                    pcall(function() t:Stop(0) end)
                end
            end
        end
    end

    local function playAnim(name, forceRestart)
        if not enabled then return end
        if not tracks[name] then return end
        if currentAnim == name and not forceRestart then return end
        if tracks[currentAnim] and currentAnim ~= name then
            pcall(function() tracks[currentAnim]:Stop(0.15) end)
        end
        currentAnim = name
        if forceRestart then
            pcall(function() tracks[name]:Stop() end)
        end
        pcall(function() tracks[name]:Play(0.15) end)
    end

    local function startOnChar(char)
        stopAll()
        if not enabled then return end
        local pack = VEXA_ANIM_PACKS[currentName]
        if not pack or not char then return end

        local humanoid = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
        if not humanoid then return end
        local animator = humanoid:FindFirstChildOfClass("Animator")
        if not animator then
            animator = Instance.new("Animator")
            animator.Parent = humanoid
        end

        local Animate = char:FindFirstChild("Animate")
        if Animate then Animate.Disabled = true end
        task.wait(0.08)
        for _, t in ipairs(animator:GetPlayingAnimationTracks()) do
            pcall(function() t:Stop(0) end)
        end

        for name, id in pairs(pack) do
            local ok, track = pcall(loadTrack, animator, id)
            if ok and track then
                track.Looped = (name == "idle" or name == "walk" or name == "run" or name == "fall")
                if name == "idle" then
                    track.Priority = Enum.AnimationPriority.Idle
                elseif name == "walk" or name == "run" then
                    track.Priority = Enum.AnimationPriority.Movement
                else
                    track.Priority = Enum.AnimationPriority.Action
                end
                tracks[name] = track
            end
        end

        table.insert(conns, humanoid.Running:Connect(function(speed)
            if not enabled then return end
            local state = humanoid:GetState()
            if state == Enum.HumanoidStateType.Freefall or state == Enum.HumanoidStateType.Jumping then return end
            if speed > 14 then
                playAnim("run")
            elseif speed > 0.5 then
                playAnim("walk")
            else
                playAnim("idle")
            end
        end))
        table.insert(conns, humanoid.Jumping:Connect(function(active)
            if not enabled or not active then return end
            playAnim("jump", true)
        end))
        table.insert(conns, humanoid.FreeFalling:Connect(function(active)
            if not enabled or not active then return end
            playAnim("fall")
        end))
        table.insert(conns, humanoid.StateChanged:Connect(function(_, newState)
            if not enabled then return end
            if newState == Enum.HumanoidStateType.Landed or newState == Enum.HumanoidStateType.Running then
                local sp = humanoid.MoveDirection.Magnitude * (humanoid.WalkSpeed or 16)
                if sp > 14 then playAnim("run")
                elseif sp > 0.5 then playAnim("walk")
                else playAnim("idle") end
            end
        end))

        playAnim("idle", true)
    end

    function _G.VexaSetAnimPack(name)
        name = tostring(name or "Off")
        if name == "Off" or name == "Unwalk" or name == "NONE" or name == "" then
            enabled = false
            currentName = "Off"
            restoreDefault(LP.Character)
            return
        end
        -- accept Pack 1 style
        name = name:gsub("%s+", "")
        if name == "Pack1" or name == "Pack2" or name == "Pack3" or name == "Pack4" or name == "Pack5" then
            enabled = true
            currentName = name
            task.spawn(function()
                startOnChar(LP.Character)
            end)
        end
    end

    function _G.VexaGetAnimPack()
        return currentName
    end

    if charConn then pcall(function() charConn:Disconnect() end) end
    charConn = LP.CharacterAdded:Connect(function(char)
        if enabled then
            task.defer(function()
                task.wait(0.3)
                startOnChar(char)
            end)
        end
    end)

    print("[Vexa Duels] Ambitious-style anim packs ready (Pack1-5)")
end