local mainOriginalPosition = nil
local applySpeedNow
local triggerInstaReset
local fovToggleSetter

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
    local names = {"Duels", "DuelsMobilePanel", "DuelsInstaResetButton", "DuelsStealBar", "DuelsESPLine",
                   "K7", "K7MobilePanel", "K7InstaResetButton", "K7AutoGrabBar"}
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
            if descendant:GetAttribute("_DuelsSpeed") then pcall(function() descendant:Destroy() end) end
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
_isDraggingButton = false

floatingButtonScale = 1
_floatingUIScales = {}

-- Fixed palette: flat black surfaces, white accent. Not user-changeable.
-- No gradients anywhere: a UIGradient multiplies the background colour, so a
-- dark gradient over a dark surface renders as pure black.
DUELS = {
    SHELL       = Color3.fromRGB(8, 8, 8),
    PANEL       = Color3.fromRGB(14, 14, 14),
    CARD        = Color3.fromRGB(26, 26, 26),
    CARD_HOVER  = Color3.fromRGB(38, 38, 38),
    CARD_ON     = Color3.fromRGB(52, 52, 52),
    LINE        = Color3.fromRGB(58, 58, 58),
    TEXT        = Color3.fromRGB(245, 245, 245),
    TEXT_DIM    = Color3.fromRGB(135, 135, 135),
    ACCENT      = Color3.fromRGB(255, 255, 255),
    ACCENT_DEEP = Color3.fromRGB(150, 150, 150),
    ACCENT_SOFT = Color3.fromRGB(225, 225, 225),
    INK         = Color3.fromRGB(0, 0, 0),
}

-- the window registers its controls here so the settings file can read and
-- restore them without the config code knowing any row by name
DUELS_UI = { toggles = {}, boxes = {}, choices = {} }

currentColorTheme = "Duels"
selectedColor = DUELS.ACCENT

function getThemeColor() return DUELS.ACCENT end

local refreshESPThemeColors

function updateAllUIThemeColors(color)
    if refreshESPThemeColors then pcall(refreshESPThemeColors, DUELS.ACCENT) end
    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") then
                paintFloatingBtn(btn, btn:GetAttribute("MobActive") == true)
            end
        end
    end
end

-- -----------------------------------------------------------------------
-- background picture
-- Pulled once with HttpGet, written to the executor's workspace folder and
-- handed to the UI through getcustomasset. Swap DUELS_BG_URL to change it.
-- -----------------------------------------------------------------------
DUELS_BG_URL = "https://files.catbox.moe/fqabxv.png"
DUELS_BG_FILE = "duels_bg.png"

local function duelsAssetFn()
    if type(getcustomasset) == "function" then return getcustomasset end
    if type(getsynasset) == "function" then return getsynasset end
    return nil
end

-- returns a content id, or nil plus the reason it could not be produced
function duelsBackgroundId()
    local assetFn = duelsAssetFn()
    if not assetFn then return nil, "executor has no getcustomasset" end

    local hasFile = false
    if type(isfile) == "function" then
        local okCheck, res = pcall(isfile, DUELS_BG_FILE)
        hasFile = okCheck and res == true
    end

    if not hasFile then
        if type(writefile) ~= "function" then return nil, "executor has no writefile" end
        local okGet, body = pcall(function() return game:HttpGet(DUELS_BG_URL) end)
        if not okGet or type(body) ~= "string" or #body < 1024 then
            return nil, "download failed"
        end
        local okWrite = pcall(writefile, DUELS_BG_FILE, body)
        if not okWrite then return nil, "writefile failed" end
    end

    local okId, id = pcall(assetFn, DUELS_BG_FILE)
    if not okId or type(id) ~= "string" or id == "" then return nil, "getcustomasset failed" end
    return id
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
-- Detecta si el jugador esta en PC (teclado + mouse, sin consola) o en movil
function duelsIsPC()
    local ok, res = pcall(function()
        if game:GetService("GuiService"):IsTenFootInterface() then return false end
        return UIS.KeyboardEnabled and UIS.MouseEnabled
    end)
    return ok and res == true
end
DUELS_PC_UI_SCALE = 150
function duelsApplyPCScale()
    if not duelsIsPC() then return false end
    uiScaleValue = DUELS_PC_UI_SCALE
    if mainUIScale then mainUIScale.Scale = uiScaleValue / 100 end
    return true
end
espEnabled = false
espBoxEnabled = false
espLineEnabled = false

hideButtonsEnabled = false
setHideButtonsVisual = nil

bodyLockEnabled = false
bodyLockRange = 20
_bodyLockConn = nil
_blSuppressCount = 0
_blWasEnabled = false
_blRestoreTimer = nil

savedProgressBarPos = nil
savedButtonPositions = {}
instaResetFloatingPos = nil
instaResetFloatingButton = nil

skyTheme = "OFF"  -- no sky presets in this build; anti-lag reads this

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
        att:SetAttribute("_DuelsSpeed", true)
        att.Parent = root
        lv = Instance.new("LinearVelocity")
        lv:SetAttribute("_DuelsSpeed", true)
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
        att:SetAttribute("_DuelsSpeed", true)
        att.Parent = hrp
        lv = Instance.new("LinearVelocity")
        lv:SetAttribute("_DuelsSpeed", true)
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

-- =======================================================================
-- speed engines
--   v1  velocity: the original mover, LinearVelocity constraint plus the
--       AssemblyLinearVelocity hook
-- =======================================================================
local function _speedV1(dir, speed, hrp, frameDt)
    if not hrp or not hrp.Parent then return end
    if autoBatEnabled then HIJACK.release(); return end
    if type(speed) ~= "number" or speed ~= speed or speed <= 0 or speed == math.huge then return end

    local now = os.clock()
    local dt = (frameDt and frameDt > 0) and math.clamp(frameDt, 0, 0.1) or math.clamp(now - (HIJACK.lastStep or now), 0, 0.1)
    HIJACK.lastStep = now

    local current = hrp.AssemblyLinearVelocity
    local verticalVelocity = current.Y
    local lv = HIJACK.useConstraint and HIJACK.constraint(hrp) or nil
    local mass = math.max(hrp.AssemblyMass, 1)
    local planar, force

    if dir and dir.Magnitude > 0.22 then
        _claimNetworkOwnership(hrp)
        local base = _easedSpeed or speed
        _easedSpeed = base + (speed - base) * (1 - math.exp(-dt * 30))
        _duelsEngineSpeed = _easedSpeed
        local unit = dir.Unit
        local jx = _k7VelRng:NextNumber(-0.003, 0.003)
        local jz = _k7VelRng:NextNumber(-0.003, 0.003)
        HIJACK.v = _V3new(unit.X * HIJACK_FAKE_SPEED + jx, verticalVelocity, unit.Z * HIJACK_FAKE_SPEED + jz)
        planar = Vector2.new(unit.X * _easedSpeed + jx, unit.Z * _easedSpeed + jz)
        force = mass * HIJACK.accel * (LP:GetAttribute("Stealing") == true and 6 or 1)
    else
        _easedSpeed = nil
        _duelsEngineSpeed = (_duelsEngineSpeed or 0) * math.exp(-dt * 9)
        if _duelsEngineSpeed < 0.3 then _duelsEngineSpeed = 0 end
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

local function _applyVelocitySpeed(dir, speed, hrp, frameDt)
    return _speedV1(dir, speed, hrp, frameDt)
end

-- Default hotkeys. Every one of them is rebindable in the window and the
-- choice is written to the settings file.
KB = {
    ToggleUI     = {kb = Enum.KeyCode.Insert, gp = nil},
    DropBrainrot = {kb = Enum.KeyCode.Z, gp = nil},
    AutoLeft     = {kb = Enum.KeyCode.G, gp = nil},
    AutoRight    = {kb = Enum.KeyCode.H, gp = nil},
    AutoBat      = {kb = Enum.KeyCode.F, gp = nil},
    TPFloor      = {kb = Enum.KeyCode.X, gp = nil},
    CarryToggle  = {kb = Enum.KeyCode.V, gp = nil},
    LaggerMode   = {kb = Enum.KeyCode.B, gp = nil},
    InstaReset   = {kb = Enum.KeyCode.C, gp = nil},
}

-- live references for the keybind buttons in the window
keyButtonRefs = {}

_isResetting = false
_lastSavedJSON = nil
_isLoading = false

CONFIG = { AUTO_STEAL_ENABLED = false, STEAL_RANGE = 15 }  -- forced radius

local stealConnection = nil

local Steal = { AutoStealEnabled = false, StealRadius = CONFIG.STEAL_RANGE, StealDuration = 1.3, StealDelay = 0.04 }

local autoGrabSetDelayRadius = 9
local autoGrabStopEnabled = true

do
    local ReplicatedStorageS = game:GetService("ReplicatedStorage")

    local DEFAULT_RADIUS, DEFAULT_DURATION, DEFAULT_DELAY = 70, 1.3, 0.02
    local LIST_MAX_AGE, LIST_EMPTY_AGE, LIST_DIRTY_AGE = 1, 0.05, 0.02
    local LEASH_FACTOR = 1.15
    local MAX_SKIP = 0.35
    local FLASH_TIME = 0.15
    local PAUSE_FRACTION = 0.75
    local PAUSE_TIMEOUT = 1.3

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
        local radius = number(Steal.StealRadius, 0.5, 500, DEFAULT_RADIUS)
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
            local lastT = started
            local released = false
            local pauseStart = nil

            local function alive()
                return generation == Scan.generation and Steal.AutoStealEnabled
                    and prompt.Parent ~= nil and prompt.Enabled
            end

            pcall(function()
                pcall(function() prompt.HoldDuration = 0 end)
                fireAll(callbacks.hold)
                while alive() do
                    local nowT = os.clock()
                    local dt = nowT - lastT
                    lastT = nowT
                    local character = LP.Character
                    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                    local root = getRootS(character)
                    if not (humanoid and root and part.Parent and canAct(humanoid)) then break end
                    if isCarrying() then
                        outcome = "fired"
                        break
                    end
                    local dist = (root.Position - part.Position).Magnitude
                    if dist > leash then break end

                    local progress = math.clamp((nowT - started) / duration, 0, 1)
                    if autoGrabStopEnabled and not released and progress >= PAUSE_FRACTION then
                        if dist <= autoGrabSetDelayRadius then
                            released = true
                        else
                            pauseStart = pauseStart or nowT
                            if nowT - pauseStart > PAUSE_TIMEOUT then break end
                            started = started + dt
                            progress = PAUSE_FRACTION
                        end
                    end

                    showProgress(progress)
                    if progress >= 1 then
                        outcome = fireSteal(prompt, callbacks, podiumName, 1) and "fired" or "missed"
                        break
                    end
                    RunService.Heartbeat:Wait()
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
progressFill = nil
_pfCur, _pfTarget, _pfConn = 0, 0, nil
function setProgressTarget(v)
    v = math.clamp(tonumber(v) or 0, 0, 1)
    _pfTarget = v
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
_duelsEngineSpeed = 0
tpDownSetVisual = nil
instaResetSetVisual = nil
autoBatSetVisual, autoLeftSetVisual, autoRightSetVisual, setBatCounterVisual, setMedusaVisual = nil, nil, nil, nil, nil
setAntiRagVisual, setUnwalkVisual, setAntiLagVisual, setLockUIVisual, setInstaGrab = nil, nil, nil, nil, nil
setAntiDieVisual = nil
setESPLineVisual = nil
mobSetAutoBat, mobSetAutoLeft, mobSetAutoRight, mobSetDropBR, mobSetTpDown, mobSetCarry, mobSetLagger1, mobSetLagger2 = nil, nil, nil, nil, nil, nil, nil, nil
miniBtn, main, gui = nil, nil, nil
MobilePanel = nil
instaResetFloatingButton = nil
showGui = nil
hideGui = nil
mainUIScale = nil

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
local function removeOldESPVisual(root)
    if not root then return end
    for _, name in ipairs({"Duels_PlayerESP_Visual", "K7_PlayerESP_Visual"}) do
        local old = root:FindFirstChild(name)
        if old then pcall(function() old:Destroy() end) end
    end
end
local oldHui
pcall(function() if type(gethui) == "function" then oldHui = gethui() end end)
local oldCore
pcall(function() oldCore = game:GetService("CoreGui") end)
local oldPlayerGui = LP:FindFirstChildOfClass("PlayerGui")
for _, root in pairs({oldHui, oldCore, oldPlayerGui}) do removeOldESPVisual(root) end
local ESPState = {}
ESPState.ESPColor = getThemeColor() or Color3.fromRGB(46, 166, 255)
ESPState.ESPEnabled = espEnabled
ESPState.ESPShowBox = espBoxEnabled
ESPState.ESPShowTracer = espLineEnabled
    do
        ESPState.ESPColor = getThemeColor() or Color3.fromRGB(46, 166, 255)
        ESPState.ESPEnabled = espEnabled
        ESPState.ESPShowBox = espBoxEnabled
        if type(ESPState.ESPBoxFill) ~= "number" then ESPState.ESPBoxFill = 0.72 end
        ESPState.ESPShowTracer = espLineEnabled

        local espData = {}
        local espSG = Instance.new("ScreenGui")
        espSG.Name = "Duels_PlayerESP_Visual"
        espSG.ResetOnSpawn = false
        espSG.IgnoreGuiInset = true
        espSG.DisplayOrder = -1000
        pcall(function() espSG.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
        if not espSG.Parent then espSG.Parent = LP:WaitForChild("PlayerGui") end

        local function attachHL(_, char)
            if not char then return end
            local old = char:FindFirstChild("Duels_PlayerESP_HL"); if old then old:Destroy() end
            local col = ESPState.ESPColor
            local hl = Instance.new("Highlight")
            hl.Name = "Duels_PlayerESP_HL"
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
            box.Name = "Duels_ESP_BOX_" .. player.Name
            box.BackgroundColor3 = col
            box.BackgroundTransparency = 1
            box.BorderSizePixel = 0
            box.Visible = false; box.ZIndex = 9999
            local boxSt = Instance.new("UIStroke", box)
            boxSt.Color = col; boxSt.Thickness = 1.5
            boxSt.Transparency = 0.1
            boxSt.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

            local tracer = Instance.new("Frame", espSG)
            tracer.Name = "Duels_ESP_TRACER_" .. player.Name
            tracer.AnchorPoint = Vector2.new(0.5, 0.5)
            tracer.BackgroundColor3 = col
            tracer.BackgroundTransparency = 0.05
            tracer.BorderSizePixel = 0; tracer.Visible = false; tracer.ZIndex = 9998

            local offscreen = Instance.new("TextLabel", espSG)
            offscreen.Name = "Duels_ESP_DIRECTION_" .. player.Name
            offscreen.AnchorPoint = Vector2.new(0.5, 0.5)
            offscreen.Size = UDim2.fromOffset(24, 24)
            offscreen.BackgroundTransparency = 1
            offscreen.Text = utf8.char(0x25B2)
            offscreen.TextColor3 = col
            offscreen.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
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
    for _, legacy in ipairs({"DuelsSpeedIndicator", "K7SpeedIndicator"}) do
        local oldBB = head:FindFirstChild(legacy)
        if oldBB then oldBB:Destroy() end
    end

    local bb = Instance.new("BillboardGui", head)
    bb.Name = "DuelsSpeedIndicator"
    bb.Size = UDim2.fromOffset(160, 42)
    bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.AlwaysOnTop = true
    bb.LightInfluence = 0
    bb.MaxDistance = 0

    -- the overhead is a flat card
    local card = Instance.new("Frame", bb)
    card.Name = "Card"
    card.Size = UDim2.new(1, -12, 1, -8)
    card.Position = UDim2.new(0, 6, 0, 4)
    card.BackgroundColor3 = DUELS.PANEL
    card.BorderSizePixel = 0
    card.ZIndex = 2
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)

    local edge = Instance.new("UIStroke", card)
    edge.Color = DUELS.ACCENT
    edge.Thickness = 1
    edge.Transparency = 0.35

    local dot = Instance.new("Frame", card)
    dot.Name = "Dot"
    dot.Size = UDim2.new(0, 6, 0, 6)
    dot.AnchorPoint = Vector2.new(0, 0.5)
    dot.Position = UDim2.new(0, 12, 0.5, 0)
    dot.BackgroundColor3 = DUELS.ACCENT
    dot.BorderSizePixel = 0
    dot.ZIndex = 4
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    speedLabel = Instance.new("TextLabel", card)
    speedLabel.Name = "SpeedLabel"
    speedLabel.Size = UDim2.new(1, -34, 1, 0)
    speedLabel.Position = UDim2.new(0, 24, 0, 0)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "Speed : 0.0"
    speedLabel.TextColor3 = DUELS.TEXT
    speedLabel.Font = Enum.Font.GothamBold
    speedLabel.TextSize = 16
    speedLabel.TextXAlignment = Enum.TextXAlignment.Left
    speedLabel.TextYAlignment = Enum.TextYAlignment.Center
    speedLabel.ZIndex = 4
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
    if carrySetVisual then pcall(carrySetVisual, speedMode == true) end
    if laggerNormalSetVisual then pcall(laggerNormalSetVisual, laggerToggled == true) end
    if laggerCarrySetVisual then pcall(laggerCarrySetVisual, laggerCarryToggled == true) end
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
                if not brainrotVisual then
                    obj.Material = Enum.Material.SmoothPlastic
                    obj.MaterialVariant = ""
                end
                obj.Reflectance = 0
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
                if obj.Name ~= "Duels_PlayerESP_HL" then obj:Destroy() end
            elseif obj:IsA("Light") then
                local sourcePart = obj:FindFirstAncestorWhichIsA("BasePart")
                if sourcePart then sourcePart.LocalTransparencyModifier = 1 end
                obj:Destroy()
            elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
                obj.Image = ""
            elseif obj:IsA("Sky") or obj:IsA("Atmosphere") or obj:IsA("Clouds") then
                obj:Destroy()
            elseif obj:IsA("PostEffect") then
                obj:Destroy()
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
    local char = LP.Character
    if char and (object == char or object:IsDescendantOf(char)) then return true end
    local parent = object
    while parent and parent ~= workspace do
        if parent:IsA("LayerCollector") or parent:IsA("GuiObject") or parent:IsA("GuiBase2d") then
            return true
        end
        local name = parent.Name or ""
        if name:match("^Duels") or name:match("^K7") then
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

function applyHideButtons(state)
    hideButtonsEnabled = state == true

    if MobilePanel then
        MobilePanel.Enabled = not hideButtonsEnabled
        for _, child in ipairs(MobilePanel:GetChildren()) do
            if child:IsA("GuiObject") then child.Visible = not hideButtonsEnabled end
        end
    end
    if instaResetFloatingButton then
        local frame = instaResetFloatingButton:FindFirstChild("Frame")
        if frame then frame.Visible = not hideButtonsEnabled end
        instaResetFloatingButton.Enabled = not hideButtonsEnabled
    end
end

function toggleHideButtons(on)
    applyHideButtons(on)
    if setHideButtonsVisual then setHideButtonsVisual(on) end
    saveAllSettings(true)
end

function paintFloatingBtn(btnFrame, active)
    if not btnFrame then return end
    local label = btnFrame:FindFirstChild("TextLabel")
    local stroke = btnFrame:FindFirstChildOfClass("UIStroke")
    local info = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    if active then
        TS:Create(btnFrame, info, {BackgroundColor3 = DUELS.ACCENT}):Play()
        if label then TS:Create(label, info, {TextColor3 = DUELS.INK}):Play() end
        if stroke then TS:Create(stroke, info, {Color = DUELS.ACCENT, Thickness = 1, Transparency = 0}):Play() end
    else
        TS:Create(btnFrame, info, {BackgroundColor3 = DUELS.PANEL}):Play()
        if label then TS:Create(label, info, {TextColor3 = DUELS.TEXT}):Play() end
        if stroke then TS:Create(stroke, info, {Color = DUELS.LINE, Thickness = 1, Transparency = 0.1}):Play() end
    end
end

function applyFloatingButtonScale()
    for _, uiScale in ipairs(_floatingUIScales) do
        if uiScale and uiScale.Parent then
            uiScale.Scale = floatingButtonScale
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
    _duelsEngineSpeed = 0
    HIJACK.v = _V3new(0, HIJACK.v.Y or 0, 0)
end

local function _spd_step(frameDt)
    local character = LP.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then _duelsEngineSpeed = 0; HIJACK.release(); return end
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
    if move.Magnitude > 0.22 and selectedSpeed > 0 then
        _applyVelocitySpeed(move, selectedSpeed, root, frameDt)
    else
        lastMoveDir = _V3zero
        _applyVelocitySpeed(nil, 1, root, frameDt)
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
    local direction = hum.MoveDirection.Magnitude > 0.22 and hum.MoveDirection or nil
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
            local shown = _floor((_duelsEngineSpeed or 0) * 10 + 0.5)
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

-- =======================================================================
-- settings file
-- Written beside the executor as duels_<userid>.json. Saving is debounced:
-- callers fire saveAllSettings() freely and one write lands ~0.35s later.
-- =======================================================================
CONFIG_FILE = "duels_" .. tostring(LP.UserId) .. ".json"

local _saveQueued = false

local function duelsFileApi()
    local readFn = type(readfile) == "function" and readfile or nil
    local writeFn = type(writefile) == "function" and writefile or nil
    return readFn, writeFn
end

local function posToTable(udim)
    if not udim then return nil end
    return {udim.X.Scale, udim.X.Offset, udim.Y.Scale, udim.Y.Offset}
end

local function tableToPos(t)
    if type(t) ~= "table" or #t < 4 then return nil end
    local xs, xo, ys, yo = tonumber(t[1]), tonumber(t[2]), tonumber(t[3]), tonumber(t[4])
    if not (xs and xo and ys and yo) then return nil end
    return UDim2.new(xs, xo, ys, yo)
end

local function keyCodeName(code)
    if not code or code == Enum.KeyCode.Unknown then return nil end
    local ok, name = pcall(function() return code.Name end)
    if ok then return name end
    return nil
end

local function nameToKeyCode(name)
    if type(name) ~= "string" or name == "" then return nil end
    local ok, code = pcall(function() return Enum.KeyCode[name] end)
    if ok and code then return code end
    return nil
end

function buildConfigTable()
    local cfg = {
        normalSpeed = NS,
        carrySpeed = CS,
        laggerSpeed1 = LAGGER_SPEED,
        laggerSpeed2 = LAGGER_CARRY_SPEED,
        toggles = {},
        choices = {},
        keys = {},
        positions = {},
    }

    for key, entry in pairs(DUELS_UI.toggles) do
        local ok, state = pcall(entry.get)
        cfg.toggles[key] = ok and state == true or false
    end

    for key, entry in pairs(DUELS_UI.choices) do
        local okChoice, value = pcall(entry.get)
        if okChoice and type(value) == "string" then cfg.choices[key] = value end
    end

    for name, entry in pairs(KB) do
        cfg.keys[name] = {kb = keyCodeName(entry.kb), gp = keyCodeName(entry.gp)}
    end

    if main then cfg.positions.window = posToTable(main.Position) end
    if miniBtn then cfg.positions.launcher = posToTable(miniBtn.Position) end
    if pbFrame then cfg.positions.stealBar = posToTable(pbFrame.Position) end
    if instaResetFloatingButton then
        local frame = instaResetFloatingButton:FindFirstChild("Frame")
        if frame then cfg.positions.instaReset = posToTable(frame.Position) end
    end
    if MobilePanel then
        for _, btn in ipairs(MobilePanel:GetChildren()) do
            if btn:IsA("TextButton") then
                cfg.positions["btn_" .. btn.Name] = posToTable(btn.Position)
            end
        end
    end

    return cfg
end

local function writeSettingsNow()
    local _, writeFn = duelsFileApi()
    if not writeFn then return false end
    local okBuild, cfg = pcall(buildConfigTable)
    if not okBuild or type(cfg) ~= "table" then return false end
    local okJson, encoded = pcall(function() return HS:JSONEncode(cfg) end)
    if not okJson or type(encoded) ~= "string" then return false end
    if encoded == _lastSavedJSON then return true end
    local okWrite = pcall(writeFn, CONFIG_FILE, encoded)
    if okWrite then _lastSavedJSON = encoded end
    return okWrite
end

function saveAllSettings(immediate)
    if _isLoading or _isResetting then return false end
    if immediate then
        _saveQueued = false
        return writeSettingsNow()
    end
    if _saveQueued then return true end
    _saveQueued = true
    task.delay(0.35, function()
        _saveQueued = false
        pcall(writeSettingsNow)
    end)
    return true
end

function loadAllSettings()
    local readFn = duelsFileApi()
    if not readFn then return false end
    local okRead, raw = pcall(readFn, CONFIG_FILE)
    if not okRead or type(raw) ~= "string" or raw == "" then return false end
    local okJson, data = pcall(function() return HS:JSONDecode(raw) end)
    if not okJson or type(data) ~= "table" then return false end

    _isLoading = true

    NS = tonumber(data.normalSpeed) or NS
    CS = tonumber(data.carrySpeed) or CS
    LAGGER_SPEED = tonumber(data.laggerSpeed1) or LAGGER_SPEED
    LAGGER_CARRY_SPEED = tonumber(data.laggerSpeed2) or LAGGER_CARRY_SPEED
    if applySpeedNow then pcall(applySpeedNow) end
    for key, box in pairs(DUELS_UI.boxes) do
        local value = nil
        if key == "normalSpeed" then value = NS end
        if key == "carrySpeed" then value = CS end
        if key == "laggerSpeed1" then value = LAGGER_SPEED end
        if key == "laggerSpeed2" then value = LAGGER_CARRY_SPEED end
        if value and box.Parent then box.Text = tostring(value) end
    end

    if type(data.keys) == "table" then
        for name, saved in pairs(data.keys) do
            local entry = KB[name]
            if entry and type(saved) == "table" then
                entry.kb = nameToKeyCode(saved.kb)
                entry.gp = nameToKeyCode(saved.gp)
            end
        end
        for _, ref in ipairs(keyButtonRefs) do
            if ref.btn.Parent then
                local key = ref.entry and (ref.entry.gp or ref.entry.kb)
                ref.btn.Text = key and key.Name or "None"
            end
        end
    end

    if type(data.choices) == "table" then
        for key, value in pairs(data.choices) do
            local entry = DUELS_UI.choices[key]
            if entry and type(value) == "string" then pcall(entry.set, value) end
        end
    end

    if type(data.toggles) == "table" then
        for key, state in pairs(data.toggles) do
            local entry = DUELS_UI.toggles[key]
            if entry then
                local want = state == true
                pcall(entry.set, want)
                pcall(entry.apply, want)
            end
        end
    end

    if type(data.positions) == "table" then
        local p = data.positions
        if main and tableToPos(p.window) then main.Position = tableToPos(p.window) end
        if miniBtn and tableToPos(p.launcher) then miniBtn.Position = tableToPos(p.launcher) end
        if pbFrame and tableToPos(p.stealBar) then pbFrame.Position = tableToPos(p.stealBar) end
        if instaResetFloatingButton then
            local frame = instaResetFloatingButton:FindFirstChild("Frame")
            if frame and tableToPos(p.instaReset) then frame.Position = tableToPos(p.instaReset) end
        end
        if MobilePanel then
            for _, btn in ipairs(MobilePanel:GetChildren()) do
                if btn:IsA("TextButton") then
                    local saved = tableToPos(p["btn_" .. btn.Name])
                    if saved then btn.Position = saved end
                end
            end
        end
    end

    _isLoading = false
    _lastSavedJSON = raw
    return true
end


function updateProgressBarVisibility()
    if pbFrame then pbFrame.Visible = CONFIG.AUTO_STEAL_ENABLED end
end

function getDefaultButtonPosition(btnName)
    local BTN_W, BTN_H = 60, 60
    local GAP, EDGE, ROWS = 5, 12, 4
    local layout = {
        TpDown = {0, 0}, Lagger2 = {1, 0}, AutoLeft = {2, 0},
        AutoRight = {0, 1}, DropBR = {1, 1},
        AutoBat = {0, 2}, Carry = {1, 2},
        InstaReset = {0, 3}, Lagger1 = {1, 3},
    }
    local cell = layout[btnName] or {0, 0}
    local col, row = cell[1], cell[2]
    local cam = Workspace.CurrentCamera
    local vp = (cam and cam.ViewportSize) or Vector2.new(800, 600)
    local x = vp.X - ((col + 1) * BTN_W + col * GAP + EDGE)
    local y = vp.Y * 0.5 - 90 + (row - (ROWS - 1) / 2) * (BTN_H + GAP) - BTN_H / 2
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

-- =======================================================================
-- window: flat black panel, one scrolling list of settings, no title bar
-- =======================================================================
function buildGui()
    local GUI_W, GUI_H = 318, 408
    local GRAB_H = 88
    local ROW_H = 34
    local BG_FADE = 0     -- how far the picture sits behind the panel
    local CARD_FADE = 0.72  -- how much of it shows through a row

    local GUI_NAMES = {
        "Duels", "DuelsMobilePanel", "DuelsInstaResetButton", "DuelsStealBar",
        "K7", "K7MobilePanel", "K7InstaResetButton", "K7AutoGrabBar",
    }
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
    gui.Name = "Duels"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 10
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local guiOk = pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not guiOk then gui.Parent = LP:WaitForChild("PlayerGui") end

    -- ------------------------------------------------------------------ panel
    main = Instance.new("Frame", gui)
    main.Name = "Window"
    main.Size = UDim2.new(0, GUI_W, 0, GUI_H)
    main.Position = UDim2.new(0, 28, 0, 28)
    main.BackgroundColor3 = DUELS.SHELL
    main.BackgroundTransparency = 0
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.Active = true
    main.ZIndex = 2
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 20)

    local panelEdge = Instance.new("UIStroke", main)
    panelEdge.Color = DUELS.LINE
    panelEdge.Thickness = 1
    panelEdge.Transparency = 0.1
    panelEdge.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    mainUIScale = Instance.new("UIScale", main)
    mainUIScale.Scale = uiScaleValue / 100

    -- background picture, pushed back behind the rows
    local bg = Instance.new("ImageLabel", main)
    bg.Name = "Background"
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.Position = UDim2.new(0, 0, 0, 0)
    bg.BackgroundTransparency = 1
    bg.BorderSizePixel = 0
    bg.Image = "rbxassetid://77154994727054"
    bg.ImageTransparency = BG_FADE
    bg.ImageColor3 = Color3.new(1.35, 1.35, 1.35)
    bg.ScaleType = Enum.ScaleType.Crop
    bg.ZIndex = 1
    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 20)



    -- banner: el logo arriba del menu
    local banner = Instance.new("ImageLabel", main)
    banner.Name = "BannerLogo"
    banner.Size = UDim2.new(1, -76, 0, GRAB_H - 12)
    banner.AnchorPoint = Vector2.new(0.5, 0)
    banner.Position = UDim2.new(0.5, -14, 0, 4)
    banner.BackgroundTransparency = 1
    banner.BorderSizePixel = 0
    banner.Image = "rbxassetid://101905747019411"
    banner.ScaleType = Enum.ScaleType.Fit
    banner.ZIndex = 9

    -- the top strip is the drag handle; it carries no title
    local grip = Instance.new("Frame", main)
    grip.Name = "Grip"
    grip.Size = UDim2.new(0, 34, 0, 3)
    grip.AnchorPoint = Vector2.new(0.5, 0)
    grip.Position = UDim2.new(0.5, 0, 0, GRAB_H - 7)
    grip.BackgroundColor3 = DUELS.LINE
    grip.BorderSizePixel = 0
    grip.ZIndex = 9
    Instance.new("UICorner", grip).CornerRadius = UDim.new(1, 0)

    local minimizeBtn = Instance.new("TextButton", main)
    minimizeBtn.Name = "MinimizeButton"
    minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
    minimizeBtn.AnchorPoint = Vector2.new(1, 0)
    minimizeBtn.Position = UDim2.new(1, -8, 0, 6)
    minimizeBtn.BackgroundColor3 = DUELS.PANEL
    minimizeBtn.BackgroundTransparency = 0.15
    minimizeBtn.BorderSizePixel = 0
    minimizeBtn.Text = "-"
    minimizeBtn.TextColor3 = DUELS.TEXT
    minimizeBtn.TextSize = 24
    minimizeBtn.Font = Enum.Font.GothamBold
    minimizeBtn.AutoButtonColor = false
    minimizeBtn.ZIndex = 30
    Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 10)
    local minimizeEdge = Instance.new("UIStroke", minimizeBtn)
    minimizeEdge.Color = DUELS.LINE
    minimizeEdge.Thickness = 1
    minimizeEdge.Transparency = 0.1

    -- -------------------------------------------------------------- launcher
    miniBtn = Instance.new("TextButton", gui)
    miniBtn.Name = "MinimizedFrame"
    miniBtn.Size = UDim2.new(0, 150, 0, 52)
    miniBtn.Position = UDim2.new(0, 16, 0, 70)
    miniBtn.BackgroundTransparency = 1
    miniBtn.BorderSizePixel = 0
    miniBtn.Text = ""
    miniBtn.AutoButtonColor = false
    miniBtn.ZIndex = 21
    miniBtn.Visible = false
    local miniBg = Instance.new("ImageLabel", miniBtn)
    miniBg.Name = "MinimizedLogo"
    miniBg.Size = UDim2.new(1, 0, 1, 0)
    miniBg.BackgroundTransparency = 1
    miniBg.BorderSizePixel = 0
    miniBg.Image = "rbxassetid://101905747019411"
    miniBg.ScaleType = Enum.ScaleType.Fit
    miniBg.ZIndex = 21
    local miniScale = Instance.new("UIScale", miniBtn)
    miniScale.Scale = 1

    hubConnect(miniBtn.MouseEnter, function()
        TS:Create(miniScale, TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = 1.07}):Play()
    end)
    hubConnect(miniBtn.MouseLeave, function()
        TS:Create(miniScale, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = 1}):Play()
    end)

    mainOriginalPosition = main.Position
    hubConnect(main:GetPropertyChangedSignal("Position"), function()
        mainOriginalPosition = main.Position
    end)

    local function windowScale()
        return uiScaleValue / 100
    end

    showGui = function()
        if not main then return end
        if miniBtn then miniBtn.Visible = false end
        main.Visible = true
        mainUIScale.Scale = windowScale() * 0.92
        TS:Create(mainUIScale, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = windowScale()}):Play()
    end

    hideGui = function()
        if not main or not main.Visible then return end
        TS:Create(mainUIScale, TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = windowScale() * 0.9}):Play()
        task.delay(0.16, function()
            if main then main.Visible = false end
            if mainUIScale then mainUIScale.Scale = windowScale() end
            if miniBtn then
                miniBtn.Visible = true
                miniScale.Scale = 0.75
                TS:Create(miniScale, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = 1}):Play()
            end
        end)
    end

    hubConnect(miniBtn.MouseButton1Click, showGui)
    hubConnect(minimizeBtn.MouseButton1Click, hideGui)
    drag(main, GRAB_H, true)
    drag(miniBtn)

    -- ------------------------------------------------------------------- list
    local list = Instance.new("ScrollingFrame", main)
    list.Name = "List"
    list.Size = UDim2.new(1, -16, 1, -(GRAB_H + 10))
    list.Position = UDim2.new(0, 8, 0, GRAB_H)
    list.BackgroundTransparency = 1
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 2
    list.ScrollBarImageColor3 = DUELS.ACCENT
    list.ScrollBarImageTransparency = 0.6
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    list.ScrollingDirection = Enum.ScrollingDirection.Y
    list.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
    list.ZIndex = 5

    local layout = Instance.new("UIListLayout", list)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 4)

    local pad = Instance.new("UIPadding", list)
    pad.PaddingLeft = UDim.new(0, 2)
    pad.PaddingRight = UDim.new(0, 8)
    pad.PaddingTop = UDim.new(0, 2)
    pad.PaddingBottom = UDim.new(0, 16)

    local order = 0
    local function nextOrder()
        order = order + 1
        return order
    end

    local function tap(button, handler)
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
                if startPosition and (input.Position - startPosition).Magnitude <= 14 then handler() end
            end
        end)
    end

    local function mkSection(txt)
        local holder = Instance.new("Frame", list)
        holder.Name = "Section"
        holder.Size = UDim2.new(1, 0, 0, 22)
        holder.BackgroundTransparency = 1
        holder.BorderSizePixel = 0
        holder.LayoutOrder = nextOrder()
        holder.ZIndex = 5

        local lbl = Instance.new("TextLabel", holder)
        lbl.Name = "SectionLabel"
        lbl.Size = UDim2.new(1, -6, 1, 0)
        lbl.Position = UDim2.new(0, 6, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = txt
        lbl.TextColor3 = DUELS.TEXT_DIM
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 10
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.TextYAlignment = Enum.TextYAlignment.Bottom
        lbl.ZIndex = 6
        return holder
    end

    local function mkCard(h)
        local card = Instance.new("Frame", list)
        card.Name = "Card"
        card.Size = UDim2.new(1, 0, 0, h or ROW_H)
        card.BackgroundColor3 = DUELS.CARD
        card.BackgroundTransparency = CARD_FADE
        card.BorderSizePixel = 0
        card.LayoutOrder = nextOrder()
        card.ZIndex = 6
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)

        local edge = Instance.new("UIStroke", card)
        edge.Name = "Edge"
        edge.Color = DUELS.LINE
        edge.Thickness = 1
        edge.Transparency = 0.45

        card:SetAttribute("DuelsOn", false)
        hubConnect(card.MouseEnter, function()
            if card:GetAttribute("DuelsOn") then return end
            TS:Create(card, TweenInfo.new(0.14), {BackgroundColor3 = DUELS.CARD_HOVER}):Play()
        end)
        hubConnect(card.MouseLeave, function()
            if card:GetAttribute("DuelsOn") then return end
            TS:Create(card, TweenInfo.new(0.18), {BackgroundColor3 = DUELS.CARD}):Play()
        end)
        return card
    end

    local function mkLabel(card, txt, rightReserve)
        local lbl = Instance.new("TextLabel", card)
        lbl.Name = "Label"
        lbl.Size = UDim2.new(1, -(12 + rightReserve), 1, 0)
        lbl.Position = UDim2.new(0, 12, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = txt
        lbl.TextColor3 = DUELS.TEXT
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 12
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.TextTruncate = Enum.TextTruncate.AtEnd
        lbl.ZIndex = 8
        return lbl
    end

    local function pressFeel(button, card)
        local scale = Instance.new("UIScale", card)
        scale.Scale = 1
        hubConnect(button.InputBegan, function(input)
            local kind = input.UserInputType
            if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
                TS:Create(scale, TweenInfo.new(0.09, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = 0.982}):Play()
            end
        end)
        hubConnect(button.InputEnded, function(input)
            local kind = input.UserInputType
            if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
                TS:Create(scale, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = 1}):Play()
            end
        end)
    end

    local function mkSwitch(card)
        local track = Instance.new("Frame", card)
        track.Name = "Switch"
        track.Size = UDim2.new(0, 40, 0, 22)
        track.AnchorPoint = Vector2.new(1, 0.5)
        track.Position = UDim2.new(1, -10, 0.5, 0)
        track.BackgroundColor3 = DUELS.PANEL
        track.BorderSizePixel = 0
        track.ZIndex = 9
        Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
        local edge = Instance.new("UIStroke", track)
        edge.Color = DUELS.LINE
        edge.Thickness = 1
        edge.Transparency = 0.1

        local knob = Instance.new("Frame", track)
        knob.Name = "Knob"
        knob.Size = UDim2.new(0, 16, 0, 16)
        knob.AnchorPoint = Vector2.new(0, 0.5)
        knob.Position = UDim2.new(0, 3, 0.5, 0)
        knob.BackgroundColor3 = Color3.fromRGB(120, 120, 120)
        knob.BorderSizePixel = 0
        knob.ZIndex = 11
        Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

        local generation = 0
        local api = {}
        function api.set(on)
            generation = generation + 1
            local mine = generation
            local restX = on and 21 or 3
            local overX = on and 25 or -1
            local colorInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            TS:Create(track, colorInfo, {BackgroundColor3 = on and DUELS.ACCENT or DUELS.PANEL}):Play()
            TS:Create(edge, colorInfo, {Color = on and DUELS.ACCENT or DUELS.LINE}):Play()
            TS:Create(knob, colorInfo, {BackgroundColor3 = on and DUELS.INK or Color3.fromRGB(120, 120, 120)}):Play()
            TS:Create(knob, TweenInfo.new(0.13, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = UDim2.new(0, overX, 0.5, 0),
                Size = UDim2.new(0, 18, 0, 16),
            }):Play()
            task.delay(0.12, function()
                if mine ~= generation then return end
                if not knob.Parent then return end
                TS:Create(knob, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Position = UDim2.new(0, restX, 0.5, 0),
                    Size = UDim2.new(0, 16, 0, 16),
                }):Play()
            end)
        end
        return api
    end

    local function paintCard(card, on)
        card:SetAttribute("DuelsOn", on and true or false)
        local label = card:FindFirstChild("Label")
        local edge = card:FindFirstChild("Edge")
        local info = TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        TS:Create(card, info, {BackgroundColor3 = on and DUELS.CARD_ON or DUELS.CARD}):Play()
        if label then
            TS:Create(label, info, {TextColor3 = on and DUELS.ACCENT or DUELS.TEXT}):Play()
        end
        if edge then
            TS:Create(edge, info, {Color = on and DUELS.ACCENT or DUELS.LINE, Transparency = on and 0.2 or 0.45}):Play()
        end
    end

    local function mkHit(card)
        local hit = Instance.new("TextButton", card)
        hit.Name = "Hit"
        hit.Size = UDim2.new(1, 0, 1, 0)
        hit.BackgroundTransparency = 1
        hit.Text = ""
        hit.AutoButtonColor = false
        hit.ZIndex = 14
        return hit
    end

    -- key is the name this row is stored under; nil means it is not saved
    local function mkToggle(key, txt, cb)
        local card = mkCard()
        mkLabel(card, txt, 58)
        local switch = mkSwitch(card)
        local on = false
        local hit = mkHit(card)
        pressFeel(hit, card)

        local function setVisual(state)
            on = state and true or false
            switch.set(on)
            paintCard(card, on)
        end
        setVisual(false)

        if key then
            DUELS_UI.toggles[key] = {
                get = function() return on end,
                set = setVisual,
                apply = function(state) pcall(cb, state) end,
            }
        end

        tap(hit, function()
            on = not on
            setVisual(on)
            pcall(cb, on)
            saveAllSettings()
        end)
        return setVisual, card
    end

    -- segmented row: one value out of a short list
    local function mkChoice(key, txt, options, initial, onPick)
        local card = mkCard()
        mkLabel(card, txt, 92)

        local buttons = {}
        local current = initial
        local BTN_W, GAP = 34, 4

        local function paint()
            local info = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            for _, item in ipairs(buttons) do
                local on = item.value == current
                TS:Create(item.btn, info, {
                    BackgroundColor3 = on and DUELS.ACCENT or DUELS.PANEL,
                    TextColor3 = on and DUELS.INK or DUELS.TEXT_DIM,
                }):Play()
                TS:Create(item.edge, info, {Color = on and DUELS.ACCENT or DUELS.LINE}):Play()
            end
        end

        local function select(value, fire)
            current = value
            paint()
            if fire then pcall(onPick, value) end
        end

        for index, value in ipairs(options) do
            local fromRight = #options - index
            local btn = Instance.new("TextButton", card)
            btn.Name = "Choice_" .. tostring(value)
            btn.Size = UDim2.new(0, BTN_W, 0, 22)
            btn.AnchorPoint = Vector2.new(1, 0.5)
            btn.Position = UDim2.new(1, -(10 + fromRight * (BTN_W + GAP)), 0.5, 0)
            btn.BackgroundColor3 = DUELS.PANEL
            btn.BorderSizePixel = 0
            btn.Text = string.upper(tostring(value))
            btn.TextColor3 = DUELS.TEXT_DIM
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 11
            btn.AutoButtonColor = false
            btn.ZIndex = 12
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
            local edge = Instance.new("UIStroke", btn)
            edge.Color = DUELS.LINE
            edge.Thickness = 1
            edge.Transparency = 0.1
            pressFeel(btn, btn)

            buttons[#buttons + 1] = {btn = btn, edge = edge, value = value}
            tap(btn, function()
                if current == value then return end
                select(value, true)
                saveAllSettings()
            end)
        end

        paint()

        if key then
            DUELS_UI.choices[key] = {
                get = function() return current end,
                set = function(value)
                    for _, item in ipairs(buttons) do
                        if item.value == value then select(value, true); return end
                    end
                end,
            }
        end
        return select
    end

    -- read-only row: a live value on the right
    local function mkStat(txt)
        local card = mkCard()
        mkLabel(card, txt, 92)

        local value = Instance.new("TextLabel", card)
        value.Name = "Value"
        value.Size = UDim2.new(0, 84, 1, 0)
        value.AnchorPoint = Vector2.new(1, 0.5)
        value.Position = UDim2.new(1, -12, 0.5, 0)
        value.BackgroundTransparency = 1
        value.Text = "-"
        value.TextColor3 = DUELS.ACCENT
        value.Font = Enum.Font.GothamBold
        value.TextSize = 12
        value.TextXAlignment = Enum.TextXAlignment.Right
        value.ZIndex = 10
        return function(text)
            if value.Parent then value.Text = text end
        end
    end

    local function fmtNumber(v)
        v = tonumber(v) or 0
        if _floor(v) == v then return tostring(_floor(v)) end
        return string.format("%.1f", v)
    end

    -- numeric field: commit on focus loss, the setter decides the stored value
    local function mkNumber(key, txt, getValue, apply)
        local card = mkCard()
        mkLabel(card, txt, 80)

        local box = Instance.new("TextBox", card)
        box.Name = "Box"
        box.Size = UDim2.new(0, 64, 0, 24)
        box.AnchorPoint = Vector2.new(1, 0.5)
        box.Position = UDim2.new(1, -10, 0.5, 0)
        box.BackgroundColor3 = DUELS.PANEL
        box.BorderSizePixel = 0
        box.Text = fmtNumber(getValue())
        box.PlaceholderText = ""
        box.TextColor3 = DUELS.TEXT
        box.Font = Enum.Font.GothamBold
        box.TextSize = 12
        box.ClearTextOnFocus = false
        box.ClipsDescendants = true
        box.ZIndex = 12
        Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
        local boxEdge = Instance.new("UIStroke", box)
        boxEdge.Color = DUELS.LINE
        boxEdge.Thickness = 1
        boxEdge.Transparency = 0.1

        if key then DUELS_UI.boxes[key] = box end

        hubConnect(box.Focused, function()
            TS:Create(boxEdge, TweenInfo.new(0.14), {Color = DUELS.ACCENT, Transparency = 0}):Play()
        end)
        hubConnect(box.FocusLost, function()
            local typed = tonumber(box.Text)
            local stored = apply(typed)
            box.Text = fmtNumber(stored)
            TS:Create(boxEdge, TweenInfo.new(0.16), {Color = DUELS.LINE, Transparency = 0.1}):Play()
            saveAllSettings()
        end)
        return box
    end

    -- ------------------------------------------------------------- keybinds
    local function keyLabel(entry)
        if not entry then return "None" end
        local key = entry.gp or entry.kb
        if not key or key == Enum.KeyCode.Unknown then return "None" end
        return key.Name
    end

    local function clearDuplicates(changed, slot)
        for _, entry in pairs(KB) do
            if entry ~= changed then
                if slot == "kb" and entry.kb == changed.kb then entry.kb = nil end
                if slot == "gp" and entry.gp == changed.gp then entry.gp = nil end
            end
        end
    end

    local function refreshKeyButtons()
        for _, ref in ipairs(keyButtonRefs) do
            if ref.btn.Parent then ref.btn.Text = keyLabel(ref.entry) end
        end
    end

    local function mkKeybind(txt, entry)
        local card = mkCard()
        mkLabel(card, txt, 86)

        local btn = Instance.new("TextButton", card)
        btn.Name = "KeyButton"
        btn.Size = UDim2.new(0, 70, 0, 24)
        btn.AnchorPoint = Vector2.new(1, 0.5)
        btn.Position = UDim2.new(1, -10, 0.5, 0)
        btn.BackgroundColor3 = DUELS.PANEL
        btn.BorderSizePixel = 0
        btn.Text = keyLabel(entry)
        btn.TextColor3 = DUELS.TEXT
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        btn.TextScaled = true
        btn.AutoButtonColor = false
        btn.ZIndex = 12
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
        local sizeLimit = Instance.new("UITextSizeConstraint", btn)
        sizeLimit.MaxTextSize = 12
        sizeLimit.MinTextSize = 7
        local btnPad = Instance.new("UIPadding", btn)
        btnPad.PaddingLeft = UDim.new(0, 4)
        btnPad.PaddingRight = UDim.new(0, 4)
        local btnEdge = Instance.new("UIStroke", btn)
        btnEdge.Color = DUELS.LINE
        btnEdge.Thickness = 1
        btnEdge.Transparency = 0.1
        pressFeel(btn, card)

        table.insert(keyButtonRefs, {btn = btn, entry = entry})

        local listening, conn, startedAt = false, nil, 0

        local function stopListening(restore)
            listening = false
            _anyKeyListening = false
            if conn then conn:Disconnect(); conn = nil end
            if restore then btn.Text = keyLabel(entry) end
            TS:Create(btnEdge, TweenInfo.new(0.16), {Color = DUELS.LINE, Transparency = 0.1}):Play()
            TS:Create(btn, TweenInfo.new(0.16), {BackgroundColor3 = DUELS.PANEL}):Play()
        end

        hubConnect(btn.Activated, function()
            if listening then stopListening(true); return end
            listening = true
            _anyKeyListening = true
            startedAt = _tick()
            btn.Text = "press a key"
            TS:Create(btnEdge, TweenInfo.new(0.14), {Color = DUELS.ACCENT, Transparency = 0}):Play()
            TS:Create(btn, TweenInfo.new(0.14), {BackgroundColor3 = DUELS.CARD_HOVER}):Play()
            conn = hubConnect(UIS.InputBegan, function(inp)
                if not listening then return end
                if inp.KeyCode == Enum.KeyCode.Escape then
                    entry.kb = nil
                    entry.gp = nil
                    stopListening(true)
                    refreshKeyButtons()
                    saveAllSettings()
                    return
                end
                local isGp = isGamepadInput(inp)
                if isGp and _tick() - startedAt < 0.15 then return end
                if not isBindableInput(inp) then return end
                if isGp then
                    entry.gp = inp.KeyCode
                    entry.kb = nil
                    clearDuplicates(entry, "gp")
                else
                    entry.kb = inp.KeyCode
                    entry.gp = nil
                    clearDuplicates(entry, "kb")
                end
                stopListening(false)
                refreshKeyButtons()
                saveAllSettings()
            end)
        end)
        return btn
    end

    -- --------------------------------------------------------------- content
    -- Two different measurements, both read on the client:
    --   your ping    Player:GetNetworkPing(), the round trip this client measures
    --   server ping  Stats.Network.ServerStatsItem["Data Ping"], what the server reports
    local applyPingOverlay

    mkSection("NETWORK")
    local setYourPing = mkStat("Your Ping")
    local setServerPing = mkStat("Server Ping")
    setPingOverlayVisual = mkToggle("pingOverlay", "Ping Overlay", function(on)
        if applyPingOverlay then applyPingOverlay(on) end
    end)

    mkSection("MAIN")
    mkNumber("normalSpeed", "Normal Speed", function() return NS end, function(v)
        if v and v > 0 and v <= 500 then
            NS = v
            if applySpeedNow then applySpeedNow() end
        end
        return NS
    end)
    mkNumber("carrySpeed", "Carry Speed", function() return CS end, function(v)
        if v and v > 0 and v <= 500 then
            CS = v
            if applySpeedNow then applySpeedNow() end
        end
        return CS
    end)
    mkNumber("laggerSpeed1", "Lagger Normal", function() return LAGGER_SPEED end, function(v)
        if v and v > 0 and v <= 500 then
            LAGGER_SPEED = v
            if applySpeedNow then applySpeedNow() end
        end
        return LAGGER_SPEED
    end)
    mkNumber("laggerSpeed2", "Lagger Carry", function() return LAGGER_CARRY_SPEED end, function(v)
        if v and v > 0 and v <= 500 then
            LAGGER_CARRY_SPEED = v
            if applySpeedNow then applySpeedNow() end
        end
        return LAGGER_CARRY_SPEED
    end)
    mkKeybind("Carry Speed Keybind", KB.CarryToggle)
    mkKeybind("Lagger Speed Keybind", KB.LaggerMode)

    mkSection("AUTO STEAL")
    setInstaGrab = mkToggle("autoSteal", "Enabled", function(on)
        CONFIG.AUTO_STEAL_ENABLED = on
        if on then pcall(startAutoSteal) else stopAutoSteal() end
        updateProgressBarVisibility()
    end)

    mkSection("KEYBINDS")
    mkKeybind("Toggle UI", KB.ToggleUI)
    mkKeybind("Bat Aimbot", KB.AutoBat)
    mkKeybind("Auto Left", KB.AutoLeft)
    mkKeybind("Auto Right", KB.AutoRight)
    mkKeybind("Drop Brainrot", KB.DropBrainrot)
    mkKeybind("TP Down", KB.TPFloor)
    mkKeybind("Insta Reset", KB.InstaReset)

    mkSection("VISUALS")
    setESPBoxVisual = mkToggle("espBox", "ESP Box", function(on)
        toggleESPBox(on)
    end)
    setESPLineVisual = mkToggle("espLine", "ESP Line", function(on)
        if on then startESPLine() else stopESPLine() end
    end)
    local fovSetVisual = mkToggle("fov", "Wide FOV", function(on)
        fovEnabled = on
        if on then enableFov() else disableFov() end
    end)
    fovToggleSetter = function(state)
        local on = state == true
        fovEnabled = on
        fovSetVisual(on)
        if on then enableFov() else disableFov() end
    end
    setPotatoVisual = mkToggle("potato", "Potato Graphics", function(on)
        potatoGraphicsEnabled = on
        if on then enablePotatoGraphics() else disablePotatoGraphics() end
    end)
    setAntiLagVisual = mkToggle("antiLag", "Anti Lag", function(on)
        if on then enableAntiLag() else disableAntiLag() end
    end)

    mkSection("COMBAT")
    autoBatSetVisual = mkToggle("autoBat", "Bat Aimbot", function(on)
        if on then enableAutoBat() else disableAutoBat() end
        if mobSetAutoBat then mobSetAutoBat(on) end
    end)
    autoSwingSetVisual = mkToggle("autoSwing", "Auto Swing", function(on)
        autoSwingEnabled = on
    end)
    autoLeftSetVisual = mkToggle(nil, "Auto Left", function(on)
        autoLeftEnabled = on
        if on then startAutoLeft() else stopAutoLeft() end
        if mobSetAutoLeft then mobSetAutoLeft(on) end
    end)
    autoRightSetVisual = mkToggle(nil, "Auto Right", function(on)
        autoRightEnabled = on
        if on then startAutoRight() else stopAutoRight() end
        if mobSetAutoRight then mobSetAutoRight(on) end
    end)
    bodyLockSetVisual = mkToggle("lockEnemy", "Lock Enemy", function(on)
        bodyLockEnabled = on
        if on then
            if _blSuppressCount == 0 then startBodyLock() end
        else
            stopBodyLock()
        end
    end)
    setBatCounterVisual = mkToggle("batCounter", "Bat Counter", function(on)
        batCounterEnabled = on
        if on then startBatCounter() else stopBatCounter() end
    end)
    setMedusaVisual = mkToggle("medusaCounter", "Medusa Counter", function(on)
        medusaCounterEnabled = on
        if on then
            if LP.Character then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
        else
            stopMedusaCounter()
        end
    end)

    mkSection("SPEED MODES")
    carrySetVisual = mkToggle(nil, "Carry Speed", function()
        toggleCarryMode()
    end)
    laggerNormalSetVisual = mkToggle(nil, "Lagger Normal", function(on)
        setLaggerNormalMode(on)
    end)
    laggerCarrySetVisual = mkToggle(nil, "Lagger Carry", function(on)
        setLaggerCarryMode(on)
    end)

    mkSection("SURVIVAL")
    setInfJumpVisual = mkToggle("infJump", "Infinite Jump", function(on)
        infJumpEnabled = on
        if on then InfiniteJump.start() else InfiniteJump.stop() end
    end)
    setAntiRagVisual = mkToggle("antiRagdoll", "Anti Ragdoll", function(on)
        if on then
            startAntiRagdoll()
            antiRagdollMode = "on"
        else
            stopAntiRagdoll()
            antiRagdollMode = "off"
        end
    end)
    setUnwalkVisual = mkToggle("unwalk", "Unwalk", function(on)
        unwalkEnabled = on
        if on then startUnwalk() else stopUnwalk() end
    end)

    mkSection("WINDOW")
    setLockUIVisual = mkToggle("lockUI", "Lock UI", function(on)
        toggleLockUI(on)
    end)
    setHideButtonsVisual = mkToggle("hideButtons", "Hide Buttons", function(on)
        toggleHideButtons(on)
    end)

    local buthonNoneBtn = nil
    local buthonFotoBtn1, buthonFotoBtn2, buthonFotoBtn3 = nil, nil, nil
    local function applyButtonFoto(id)
        local roots = {MobilePanel, instaResetFloatingButton}
        for _, root in ipairs(roots) do
            if root then
                for _, obj in ipairs(root:GetDescendants()) do
                    if obj:IsA("ImageLabel") and obj.Name == "FloatingSlice" then
                        obj.Image = id
                        obj.Visible = true
                    end
                end
            end
        end
        if buthonNoneBtn then
            buthonNoneBtn.BackgroundColor3 = DUELS.PANEL
            buthonNoneBtn.TextColor3 = DUELS.TEXT
        end
        for _, pair in ipairs({{buthonFotoBtn1, "rbxassetid://77154994727054"}, {buthonFotoBtn2, "rbxassetid://103567198829422"}, {buthonFotoBtn3, "rbxassetid://121433633140722"}}) do
            local btn, btnId = pair[1], pair[2]
            if btn then
                local edge = btn:FindFirstChildOfClass("UIStroke")
                if edge then
                    edge.Color = (btnId == id) and DUELS.ACCENT or DUELS.LINE
                    edge.Thickness = (btnId == id) and 2 or 1
                    edge.Transparency = (btnId == id) and 0 or 0.3
                end
            end
        end
    end
    local setButhonFotoVisual, buthonFotoCard = mkToggle("buthonFoto", "Buthon Foto", function(on)
        local roots = {gui, MobilePanel, instaResetFloatingButton}
        for _, root in ipairs(roots) do
            if root then
                for _, obj in ipairs(root:GetDescendants()) do
                    if obj:IsA("ImageLabel") and obj.Name == "FloatingSlice" then
                        obj.Image = "rbxassetid://77154994727054"
                        obj.Visible = on
                    end
                end
            end
        end
        if buthonNoneBtn then
            buthonNoneBtn.BackgroundColor3 = DUELS.PANEL
            buthonNoneBtn.TextColor3 = DUELS.TEXT
        end
        if on and buthonFotoBtn1 then applyButtonFoto("rbxassetid://77154994727054") end
    end)
    setButhonFotoVisual(true)
    if buthonFotoCard then
        buthonFotoCard.Size = UDim2.new(1, 0, 0, 74)
        local function mkFotoPreview(id, x)
            local preview = Instance.new("ImageButton", buthonFotoCard)
            preview.Name = "ButhonFotoPreview"
            preview.Size = UDim2.new(0, 56, 0, 40)
            preview.Position = UDim2.new(0, x, 0, 28)
            preview.BackgroundTransparency = 1
            preview.BorderSizePixel = 0
            preview.Image = id
            preview.ScaleType = Enum.ScaleType.Crop
            preview.AutoButtonColor = false
            preview.ZIndex = 15
            Instance.new("UICorner", preview).CornerRadius = UDim.new(0, 8)
            local edge = Instance.new("UIStroke", preview)
            edge.Color = DUELS.LINE
            edge.Thickness = 1
            edge.Transparency = 0.3
            tap(preview, function()
                setButhonFotoVisual(true)
                applyButtonFoto(id)
            end)
            return preview
        end
        buthonFotoBtn1 = mkFotoPreview("rbxassetid://77154994727054", 8)
        buthonFotoBtn2 = mkFotoPreview("rbxassetid://103567198829422", 68)
        buthonFotoBtn3 = mkFotoPreview("rbxassetid://121433633140722", 128)
        applyButtonFoto("rbxassetid://77154994727054")
        local fotoLabel = buthonFotoCard:FindFirstChild("Label")
        if fotoLabel then
            fotoLabel.Position = UDim2.new(0, 12, 0, 0)
            fotoLabel.Size = UDim2.new(1, -120, 0, 28)
        end

        buthonNoneBtn = Instance.new("TextButton", buthonFotoCard)
        buthonNoneBtn.Name = "None"
        buthonNoneBtn.Size = UDim2.new(0, 52, 0, 24)
        buthonNoneBtn.AnchorPoint = Vector2.new(1, 0.5)
        buthonNoneBtn.Position = UDim2.new(0, 188, 0, 36)
        buthonNoneBtn.AnchorPoint = Vector2.new(0, 0)
        buthonNoneBtn.BackgroundColor3 = DUELS.PANEL
        buthonNoneBtn.BorderSizePixel = 0
        buthonNoneBtn.Text = "None"
        buthonNoneBtn.TextColor3 = DUELS.TEXT
        buthonNoneBtn.Font = Enum.Font.GothamBold
        buthonNoneBtn.TextSize = 11
        buthonNoneBtn.AutoButtonColor = false
        buthonNoneBtn.ZIndex = 15
        Instance.new("UICorner", buthonNoneBtn).CornerRadius = UDim.new(0, 8)
        local noneEdge = Instance.new("UIStroke", buthonNoneBtn)
        noneEdge.Color = DUELS.LINE
        noneEdge.Thickness = 1
        noneEdge.Transparency = 0.2
        tap(buthonNoneBtn, function()
            local roots = {MobilePanel, instaResetFloatingButton}
            for _, root in ipairs(roots) do
                if root then
                    for _, obj in ipairs(root:GetDescendants()) do
                        if obj:IsA("ImageLabel") and obj.Name == "FloatingSlice" then
                            obj.Visible = false
                        end
                    end
                end
            end
            buthonNoneBtn.BackgroundColor3 = DUELS.ACCENT
            buthonNoneBtn.TextColor3 = DUELS.INK
        end)
    end


    -- Backgroun: fondo del menu, elegir entre 2 fotos o None
    do
        local card = mkCard(74)
        mkLabel(card, "Backgroun", 58)
        local fotoLabel = card:FindFirstChild("Label")
        if fotoLabel then
            fotoLabel.Position = UDim2.new(0, 12, 0, 0)
            fotoLabel.Size = UDim2.new(1, -24, 0, 28)
        end
        local bgBtn1, bgBtn2, bgBtn3, bgNoneBtn = nil, nil, nil, nil
        local function applyMenuBackground(id)
            if gui then
                for _, obj in ipairs(gui:GetDescendants()) do
                    if obj:IsA("ImageLabel") and obj.Name == "Background" then
                        if id then obj.Image = id end
                        obj.Visible = id ~= nil
                    end
                end
            end
            for _, pair in ipairs({{bgBtn1, "rbxassetid://103567198829422"}, {bgBtn2, "rbxassetid://77154994727054"}, {bgBtn3, "rbxassetid://121433633140722"}}) do
                local btn, btnId = pair[1], pair[2]
                if btn then
                    local edge = btn:FindFirstChildOfClass("UIStroke")
                    if edge then
                        edge.Color = (btnId == id) and DUELS.ACCENT or DUELS.LINE
                        edge.Thickness = (btnId == id) and 2 or 1
                        edge.Transparency = (btnId == id) and 0 or 0.3
                    end
                end
            end
            if bgNoneBtn then
                bgNoneBtn.BackgroundColor3 = (id == nil) and DUELS.ACCENT or DUELS.PANEL
                bgNoneBtn.TextColor3 = (id == nil) and DUELS.INK or DUELS.TEXT
            end
        end
        local function mkBgPreview(id, x)
            local preview = Instance.new("ImageButton", card)
            preview.Name = "BackgrounPreview"
            preview.Size = UDim2.new(0, 56, 0, 40)
            preview.Position = UDim2.new(0, x, 0, 28)
            preview.BackgroundTransparency = 1
            preview.BorderSizePixel = 0
            preview.Image = id
            preview.ScaleType = Enum.ScaleType.Crop
            preview.AutoButtonColor = false
            preview.ZIndex = 15
            Instance.new("UICorner", preview).CornerRadius = UDim.new(0, 8)
            local edge = Instance.new("UIStroke", preview)
            edge.Color = DUELS.LINE
            edge.Thickness = 1
            edge.Transparency = 0.3
            tap(preview, function() applyMenuBackground(id) end)
            return preview
        end
        bgBtn1 = mkBgPreview("rbxassetid://103567198829422", 8)
        bgBtn2 = mkBgPreview("rbxassetid://77154994727054", 68)
        bgBtn3 = mkBgPreview("rbxassetid://121433633140722", 128)
        bgNoneBtn = Instance.new("TextButton", card)
        bgNoneBtn.Name = "None"
        bgNoneBtn.Size = UDim2.new(0, 52, 0, 24)
        bgNoneBtn.Position = UDim2.new(0, 188, 0, 36)
        bgNoneBtn.BackgroundColor3 = DUELS.PANEL
        bgNoneBtn.BorderSizePixel = 0
        bgNoneBtn.Text = "None"
        bgNoneBtn.TextColor3 = DUELS.TEXT
        bgNoneBtn.Font = Enum.Font.GothamBold
        bgNoneBtn.TextSize = 11
        bgNoneBtn.AutoButtonColor = false
        bgNoneBtn.ZIndex = 15
        Instance.new("UICorner", bgNoneBtn).CornerRadius = UDim.new(0, 8)
        local noneEdge = Instance.new("UIStroke", bgNoneBtn)
        noneEdge.Color = DUELS.LINE
        noneEdge.Thickness = 1
        noneEdge.Transparency = 0.2
        tap(bgNoneBtn, function() applyMenuBackground(nil) end)
        applyMenuBackground("rbxassetid://77154994727054")
    end




    -- Color: tiñe todo el UI, el logo y los botones flotantes
    do
        local card = mkCard(104)
        mkLabel(card, "Color", 58)
        local colorLabel = card:FindFirstChild("Label")
        if colorLabel then
            colorLabel.Position = UDim2.new(0, 12, 0, 0)
            colorLabel.Size = UDim2.new(1, -24, 0, 28)
        end

        local origDuels = {}
        for k, v in pairs(DUELS) do origDuels[k] = v end

        local function lum(c) return math.max(c.R, c.G, c.B) end
        local function shade(c, orig)
            local f = 0.22 + lum(orig) * 0.95
            return Color3.new(math.min(c.R * f, 1), math.min(c.G * f, 1), math.min(c.B * f, 1))
        end
        local function textShade(c, orig)
            if lum(orig) < 0.2 then return orig end
            return c:Lerp(Color3.new(1, 1, 1), lum(orig) * 0.55)
        end
        local function remember(obj, attr, value)
            if obj:GetAttribute(attr) == nil then obj:SetAttribute(attr, value) end
            return obj:GetAttribute(attr)
        end

        local swatches = {}
        local function applyColor(c)
            -- paleta para lo que se cree o cambie despues (toggles, hovers)
            if c then
                DUELS.SHELL = shade(c, origDuels.SHELL)
                DUELS.PANEL = shade(c, origDuels.PANEL)
                DUELS.CARD = shade(c, origDuels.CARD)
                DUELS.CARD_HOVER = shade(c, origDuels.CARD_HOVER)
                DUELS.CARD_ON = shade(c, origDuels.CARD_ON)
                DUELS.LINE = shade(c, origDuels.LINE)
                DUELS.TEXT = textShade(c, origDuels.TEXT)
                DUELS.TEXT_DIM = textShade(c, origDuels.TEXT_DIM)
                DUELS.ACCENT = c
                DUELS.ACCENT_DEEP = shade(c, origDuels.ACCENT_DEEP)
                DUELS.ACCENT_SOFT = textShade(c, origDuels.ACCENT_SOFT)
            else
                for k, v in pairs(origDuels) do DUELS[k] = v end
            end

            local roots = {gui, MobilePanel, instaResetFloatingButton}
            for _, root in ipairs(roots) do
                if root then
                    for _, obj in ipairs(root:GetDescendants()) do
                        if obj.Name ~= "ColorSwatch" then
                            if obj:IsA("GuiObject") then
                                local orig = remember(obj, "OrigBg", obj.BackgroundColor3)
                                if obj.BackgroundTransparency < 1 then
                                    obj.BackgroundColor3 = c and shade(c, orig) or orig
                                end
                            end
                            if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                                local orig = remember(obj, "OrigText", obj.TextColor3)
                                obj.TextColor3 = c and textShade(c, orig) or orig
                                if obj:IsA("TextBox") then
                                    local origP = remember(obj, "OrigPlaceholder", obj.PlaceholderColor3)
                                    obj.PlaceholderColor3 = c and textShade(c, origP) or origP
                                end
                            end
                            if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
                                local orig = remember(obj, "OrigImage", obj.ImageColor3)
                                if c then
                                    local b = math.max(lum(orig), 1)
                                    obj.ImageColor3 = Color3.new(c.R * b, c.G * b, c.B * b)
                                else
                                    obj.ImageColor3 = orig
                                end
                            end
                            if obj:IsA("UIStroke") then
                                local orig = remember(obj, "OrigStroke", obj.Color)
                                obj.Color = c and shade(c, orig) or orig
                            end
                            if obj:IsA("UIGradient") then
                                if c then
                                    obj.Color = ColorSequence.new(textShade(c, Color3.new(1,1,1)), c)
                                else
                                    obj.Color = ColorSequence.new(Color3.fromRGB(250,250,250), Color3.fromRGB(200,200,200))
                                end
                            end
                            if obj:IsA("ScrollingFrame") then
                                local orig = remember(obj, "OrigScroll", obj.ScrollBarImageColor3)
                                obj.ScrollBarImageColor3 = c and c or orig
                            end
                        end
                    end
                end
            end
            for _, s in ipairs(swatches) do
                local edge = s.btn:FindFirstChildOfClass("UIStroke")
                if edge then
                    local sel = (s.color == c)
                    edge.Color = sel and Color3.new(1, 1, 1) or Color3.fromRGB(58, 58, 58)
                    edge.Thickness = sel and 3 or 1
                    edge.Transparency = sel and 0 or 0.3
                end
            end
        end

        local colors = {
            {"Blanco", nil},
            {"Azul", Color3.fromRGB(0, 120, 255)},
            {"Rojo", Color3.fromRGB(255, 40, 40)},
            {"Verde", Color3.fromRGB(0, 200, 80)},
            {"Morado", Color3.fromRGB(150, 60, 255)},
            {"Rosa", Color3.fromRGB(255, 80, 180)},
            {"Naranja", Color3.fromRGB(255, 130, 0)},
            {"Amarillo", Color3.fromRGB(255, 210, 0)},
            {"Cian", Color3.fromRGB(0, 220, 255)},
            {"Lima", Color3.fromRGB(140, 255, 0)},
            {"Celeste", Color3.fromRGB(90, 190, 255)},
            {"Fucsia", Color3.fromRGB(255, 0, 200)},
            {"Turquesa", Color3.fromRGB(0, 220, 190)},
            {"Violeta", Color3.fromRGB(110, 80, 255)},
        }
        for i, entry in ipairs(colors) do
            local name, c = entry[1], entry[2]
            local col = (i - 1) % 7
            local row = math.floor((i - 1) / 7)
            local btn = Instance.new("TextButton", card)
            btn.Name = "ColorSwatch"
            btn.Size = UDim2.new(0, 34, 0, 30)
            btn.Position = UDim2.new(0, 10 + col * 40, 0, 30 + row * 36)
            btn.BackgroundColor3 = c or Color3.fromRGB(245, 245, 245)
            btn.BorderSizePixel = 0
            btn.Text = ""
            btn.AutoButtonColor = false
            btn.ZIndex = 15
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
            local edge = Instance.new("UIStroke", btn)
            edge.Color = Color3.fromRGB(58, 58, 58)
            edge.Thickness = 1
            edge.Transparency = 0.3
            swatches[#swatches + 1] = {btn = btn, color = c}
            tap(btn, function() applyColor(c) end)
        end
        applyColor(nil)
    end


    -- Tamaño: menu y botones flotantes mas pequeños o grandes
    do
        local card = mkCard(104)
        mkLabel(card, "Tamaño", 58)
        local sizeLabel = card:FindFirstChild("Label")
        if sizeLabel then
            sizeLabel.Position = UDim2.new(0, 12, 0, 0)
            sizeLabel.Size = UDim2.new(1, -24, 0, 28)
        end

        local function mkSizeRow(txt, y, getVal, setVal)
            local lbl = Instance.new("TextLabel", card)
            lbl.Size = UDim2.new(0, 110, 0, 30)
            lbl.Position = UDim2.new(0, 12, 0, y)
            lbl.BackgroundTransparency = 1
            lbl.Text = txt
            lbl.TextColor3 = DUELS.TEXT
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 13
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.ZIndex = 15

            local val = Instance.new("TextLabel", card)
            val.Size = UDim2.new(0, 62, 0, 30)
            val.Position = UDim2.new(0, 168, 0, y)
            val.BackgroundTransparency = 1
            val.TextColor3 = DUELS.TEXT
            val.Font = Enum.Font.GothamBold
            val.TextSize = 13
            val.ZIndex = 15
            local function refresh() val.Text = tostring(math.floor(getVal() + 0.5)) .. "%" end

            local function mkBtn(symbol, x, delta)
                local btn = Instance.new("TextButton", card)
                btn.Size = UDim2.new(0, 40, 0, 30)
                btn.Position = UDim2.new(0, x, 0, y)
                btn.BackgroundColor3 = DUELS.PANEL
                btn.BorderSizePixel = 0
                btn.Text = symbol
                btn.TextColor3 = DUELS.TEXT
                btn.Font = Enum.Font.GothamBold
                btn.TextSize = 18
                btn.AutoButtonColor = false
                btn.ZIndex = 15
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
                local edge = Instance.new("UIStroke", btn)
                edge.Color = DUELS.LINE
                edge.Thickness = 1
                edge.Transparency = 0.25
                tap(btn, function()
                    setVal(getVal() + delta)
                    refresh()
                end)
            end
            mkBtn("-", 122, -10)
            mkBtn("+", 236, 10)
            refresh()
        end

        mkSizeRow("Menu", 30,
            function() return uiScaleValue end,
            function(v)
                uiScaleValue = math.clamp(v, 50, 160)
                if mainUIScale then mainUIScale.Scale = uiScaleValue / 100 end
                local mini = gui and gui:FindFirstChild("MinimizedFrame")
                if mini then
                    local f = uiScaleValue / 90
                    mini.Size = UDim2.new(0, 150 * f, 0, 52 * f)
                end
            end)
        mkSizeRow("Botones", 66,
            function() return floatingButtonScale * 100 end,
            function(v)
                floatingButtonScale = math.clamp(v, 50, 200) / 100
                applyFloatingButtonScale()
            end)
    end


    -- Music Player: logica del archivo que pasaste
    do
        local musicPlayerVolume, musicPlayerLoop, musicPlayerIndex = 0.75, false, 1
        local applyMusicPlayerConfig = nil
        local card = mkCard(44)
        mkLabel(card, "Music Player", 110)
        local openBtn = Instance.new("TextButton", card)
        openBtn.Name = "OpenMusicPlayer"
        openBtn.Size = UDim2.new(0, 104, 0, 30)
        openBtn.AnchorPoint = Vector2.new(1, 0.5)
        openBtn.Position = UDim2.new(1, -8, 0.5, 0)
        openBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        openBtn.BackgroundTransparency = 0.1
        openBtn.BorderSizePixel = 0
        openBtn.Text = "OPEN"
        openBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        openBtn.Font = Enum.Font.GothamBold
        openBtn.TextSize = 11
        openBtn.AutoButtonColor = false
        openBtn.ZIndex = 15
        Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 10)
        local openEdge = Instance.new("UIStroke", openBtn)
        openEdge.Color = Color3.fromRGB(115, 115, 122)
        openEdge.Thickness = 1
        openEdge.Transparency = 0.25

local function createRevHubMusicPlayer(hostGui)
-- ============================================================
--  🎵 SUREHUB VIDEOGRABADORA V6 🎵
--  Tema negro - Sin imagen de fondo
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local LP = Players.LocalPlayer

-- ============================================================
--  CANCIONES
-- ============================================================
local songs = {
    { title = "Doble presión Babyloc",            url = "https://files.catbox.moe/8pitzi.mp3", file = "surehub_doblepresion.mp3", soundName = "Surehub_DoblePresion" },
    { title = "Nadie Ta frío Laja",               url = "https://files.catbox.moe/ecc674.mp3", file = "surehub_nadietafrio.mp3", soundName = "Surehub_NadieTaFrio" },
    { title = "Otra amiga laja",                  url = "https://files.catbox.moe/l0qu4g.mp3",  file = "surehub_otraamiga.mp3",   soundName = "Surehub_OtraAmiga" },
    { title = "Cuántos Gramos Laja X Hades66",    url = "https://files.catbox.moe/uyapzl.mp3", file = "surehub_cuantosgramos.mp3", soundName = "Surehub_CuantosGramos" },
    { title = "Playa Babylocc",                   url = "https://files.catbox.moe/lb93h5.mp3", file = "surehub_playa.mp3",       soundName = "Surehub_Playa" },
    { title = "Moonlight XXXTENTACION",           url = "https://file.garden/amx-it5EVlEYRoDf/XXXTENTACION%20-%20MOONLIGHT%20(OFFICIAL%20MUSIC%20VIDEO).mp3", file = "surehub_moonlight.mp3", soundName = "Surehub_Moonlight" },
    { title = "Nevada YoungBoy",                  url = "https://files.catbox.moe/ysko1d.mp3", file = "surehub_nevada.mp3",      soundName = "Surehub_Nevada" },
    { title = "Make No Sense YoungBoy",           url = "https://file.garden/amx-it5EVlEYRoDf/YoungBoy%20Never%20Broke%20Again%20-%20Make%20No%20Sense%20%5BOfficial%20Music%20Video%5D.mp3", file = "surehub_makenosense.mp3", soundName = "Surehub_MakeNoSense" },
    { title = "Alaska Victor Mendivil y Hades66", url = "https://files.catbox.moe/1x4aqg.mp3", file = "surehub_alaska.mp3",      soundName = "Surehub_Alaska" },
    { title = "NIGHT AFTER NIGHT BABYLOCC",       url = "https://files.catbox.moe/wodxeu.mp3", file = "surehub_nightafternight.mp3", soundName = "Surehub_NightAfterNight" },
    { title = "LAGUNAS — Peso Pluma, Jasiel Nuñez", url = "https://file.garden/algLafWA1jk8WMfK/LAGUNAS_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_01_Lagunas.mp3", soundName = "RevHubBless01LAGUNAS" },
    { title = "Misery Slowed + Reverb — A7AX", url = "https://file.garden/algLafWA1jk8WMfK/Misery%20-%20Remix%20Slowed%2BReverb_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_02_Misery.mp3", soundName = "RevHubBless02MiserySlowedReverb" },
    { title = "Tusa — KAROL G, Nicki Minaj", url = "https://file.garden/algLafWA1jk8WMfK/Tusa_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_03_Tusa.mp3", soundName = "RevHubBless03Tusa" },
    { title = "Orula — Victor Mendivil", url = "https://files.catbox.moe/v20ko9.mp3", file = "revhub_bless_FearHubJukebox_04_Orula.mp3", soundName = "RevHubBless04Orula" },
    { title = "X.O.X.O — Pedro Calderón, D' La Crem", url = "https://files.catbox.moe/jghp0f.mp3", file = "revhub_bless_M4LWAREJukebox_05_XOXO.mp3", soundName = "RevHubBless05XOXO" },
    { title = "Beretta — El De Las R's", url = "https://file.garden/algLafWA1jk8WMfK/Beretta%20-%20video%20oficial(MP3_160K).mp3", file = "revhub_bless_FearHubJukebox_06_Beretta.mp3", soundName = "RevHubBless06Beretta", startAt = 11 },
    { title = "Took Her To The O — King Von", url = "https://file.garden/algLafWA1jk8WMfK/King%20Von%20-%20Took%20Her%20To%20The%20O%20(Lyrics)(MP3_160K).mp3", file = "revhub_bless_FearHubJukebox_07_TookHerToTheO.mp3", soundName = "RevHubBless07TookHerToTheO" },
    { title = "LAJA - NADIE TA FRIO — LAJA", url = "https://file.garden/algLafWA1jk8WMfK/LAJA%20-%20NADIE%20TA%20FRIO%20(Letra)(MP3_160K).mp3", file = "revhub_bless_FearHubJukebox_08_Laja.mp3", soundName = "RevHubBless08LAJANADIETAFRIO" },
    { title = "HORA CERO — Myke Towers", url = "https://file.garden/algLafWA1jk8WMfK/Myke%20Towers%20-%20HORA%20CERO%20(Lyrics)(MP3_160K).mp3", file = "revhub_bless_FearHubJukebox_09_HoraCero.mp3", soundName = "RevHubBless09HORACERO" },
    { title = "Bling Bling — Grupo Marca Registrada, Octavio Cuadras", url = "https://file.garden/algLafWA1jk8WMfK/Bling%20Bling_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_10_BlingBling.mp3", soundName = "RevHubBless10BlingBling" },
    { title = "Lucid Dreams (Clean) — Juice WRLD", url = "https://file.garden/algLafWA1jk8WMfK/Lucid%20Dreams%20-%20Clean%20-%20Juice%20WRLD(MP3_160K).mp3", file = "revhub_bless_FearHubJukebox_11_LucidDreams.mp3", soundName = "RevHubBless11LucidDreamsClean" },
    { title = "Un Pacto — Victor Mendivil, El Padrinito Toys", url = "https://file.garden/algLafWA1jk8WMfK/Un%20Pacto_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_12_UnPacto.mp3", soundName = "RevHubBless12UnPacto" },
    { title = "La diabla — Xavi", url = "https://file.garden/algLafWA1jk8WMfK/La%20Diabla_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_13_LaDiabla.mp3", soundName = "RevHubBless13Ladiabla" },
    { title = "Kamikaze — Natanael Cano, Uriel Gaxiola, Ganggy, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Kamikaze%20(feat.%20Victor%20Mendivil)_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_14_Kamikaze.mp3", soundName = "RevHubBless14Kamikaze" },
    { title = "Triple lavada — Esau Ortiz, Luis R Conriquez, Oscar Maydon, Alemán, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Triple%20Lavada%20%28feat.%20Victor%20Mendivil%29%20-%20Remix_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_15_TripleLavada_v3.mp3", soundName = "RevHubBless15Triplelavada" },
    { title = "Dopamina — Peso Pluma, Tito Double P", url = "https://file.garden/algLafWA1jk8WMfK/dopamina_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_16_Dopamina.mp3", soundName = "RevHubBless16Dopamina" },
    { title = "You — Tiagz, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/You_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_17_You.mp3", soundName = "RevHubBless17You" },
    { title = "PRESIDENTE — Gabito Ballesteros, Natanael Cano, Luis R Conriquez, Neton Vega", url = "https://file.garden/algLafWA1jk8WMfK/PRESIDENTE_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_18_Presidente.mp3", soundName = "RevHubBless18PRESIDENTE" },
    { title = "El Drip — Natanael Cano", url = "https://file.garden/algLafWA1jk8WMfK/El%20Drip_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_19_ElDrip.mp3", soundName = "RevHubBless19ElDrip" },
    { title = "Por Mi Zona — La Santa Grifa", url = "https://file.garden/algLafWA1jk8WMfK/Por%20Mi%20Zona_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_20_PorMiZona.mp3", soundName = "RevHubBless20PorMiZona" },
    { title = "Cachondos Session #1 — Kevin AMF, Victor Mendivil, Dani Flow, Sebastian Esquivel, Eugenio Esquivel, Tiagz, Los Esquivel", url = "https://file.garden/algLafWA1jk8WMfK/Cachondos%20Session%20%231%20(feat.%20Sebastian%20Esquivel%2C%20Eugenio%20Esquivel%2C%20Tiagz%20%26%20Los%20Esquivel)_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_21_CachondosSession1.mp3", soundName = "RevHubBless21CachondosSession1" },
    { title = "Jacobo Grinberg — Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Jacobo%20Grinberg_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_22_JacoboGrinberg.mp3", soundName = "RevHubBless22JacoboGrinberg" },
    { title = "Punta Cana — Victor Mendivil, Kevin AMF", url = "https://file.garden/algLafWA1jk8WMfK/Punta%20Cana_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_23_PuntaCana.mp3", soundName = "RevHubBless23PuntaCana" },
    { title = "King of Watches — Omar Camacho", url = "https://file.garden/algLafWA1jk8WMfK/King%20of%20Watches_spotdown.org%202.mp3", file = "revhub_bless_FearHubJukebox_24_KingOfWatchesOmar.mp3", soundName = "RevHubBless24KingofWatches" },
    { title = "King of Watches — Victor Mendivil, Neton Vega", url = "https://file.garden/algLafWA1jk8WMfK/King%20of%20Watches_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_31_KingOfWatchesVictor.mp3", soundName = "RevHubBless25KingofWatches" },
    { title = "Don Dimadon — Remp, Oscar Maydon, Victor Mendivil, Sintapia", url = "https://file.garden/algLafWA1jk8WMfK/Don%20Dimadon_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_25_DonDimadon.mp3", soundName = "RevHubBless26DonDimadon" },
    { title = "Singapur (Remix) — El Alfa, Chencho Corleone, Farruko, Justin Quiles, Myke Towers", url = "https://file.garden/algLafWA1jk8WMfK/Singapur%20(Remix)_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_26_SingapurRemix.mp3", soundName = "RevHubBless27SingapurRemix" },
    { title = "Without Me — Eminem", url = "https://file.garden/algLafWA1jk8WMfK/Without%20Me_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_27_WithoutMe.mp3", soundName = "RevHubBless28WithoutMe" },
    { title = "3 AM — Jimmy Guzman, Omar Camacho", url = "https://file.garden/algLafWA1jk8WMfK/3%20AM_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_28_3AM.mp3", soundName = "RevHubBless293AM" },
    { title = "STARGAZING — Travis Scott", url = "https://file.garden/algLafWA1jk8WMfK/STARGAZING_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_29_Stargazing.mp3", soundName = "RevHubBless30STARGAZING" },
    { title = "Gané — Victor Mendivil, Gabito Ballesteros", url = "https://file.garden/algLafWA1jk8WMfK/Gane%CC%81_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_30_Gane.mp3", soundName = "RevHubBless31Gan" },
    { title = "Te Lo Doy — Tiagz, El Malilla, El Bogueto", url = "https://file.garden/algLafWA1jk8WMfK/Te%20Lo%20Doy_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_32_TeLoDoy.mp3", soundName = "RevHubBless32TeLoDoy" },
    { title = "Gramos — Jimmy Guzman", url = "https://file.garden/algLafWA1jk8WMfK/Gramos_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_33_Gramos.mp3", soundName = "RevHubBless33Gramos" },
    { title = "GOET — Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/GOET_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_34_GOET.mp3", soundName = "RevHubBless34GOET" },
    { title = "Mercenarios — Capo, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Mercenarios_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_35_Mercenarios.mp3", soundName = "RevHubBless35Mercenarios" },
    { title = "Emparejé — Russo, Luis R Conriquez", url = "https://file.garden/algLafWA1jk8WMfK/Empareje%CC%81_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_36_Empareje.mp3", soundName = "RevHubBless36Emparej" },
    { title = "squabble up — Kendrick Lamar", url = "https://file.garden/algLafWA1jk8WMfK/squabble%20up_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_37_SquabbleUp.mp3", soundName = "RevHubBless37squabbleup" },
    { title = "ROSA PASTEL — Peso Pluma, Jasiel Nuñez", url = "https://file.garden/algLafWA1jk8WMfK/ROSA%20PASTEL_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_38_RosaPastel.mp3", soundName = "RevHubBless38ROSAPASTEL" },
    { title = "LUNA — Peso Pluma, Junior H", url = "https://file.garden/algLafWA1jk8WMfK/LUNA_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_39_Luna.mp3", soundName = "RevHubBless39LUNA" },
    { title = "NUEVA VIDA — Peso Pluma", url = "https://file.garden/algLafWA1jk8WMfK/NUEVA%20VIDA_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_40_NuevaVida.mp3", soundName = "RevHubBless40NUEVAVIDA" },
    { title = "Juan Martha — La Original Banda El Limón de Salvador Lizárraga, Julio Preciado", url = "https://file.garden/algLafWA1jk8WMfK/Juan%20Martha_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_41_JuanMartha.mp3", soundName = "RevHubBless41JuanMartha" },
    { title = "Rojo Vivo — Jesus Parra", url = "https://file.garden/algLafWA1jk8WMfK/Rojo%20Vivo_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_42_RojoVivo.mp3", soundName = "RevHubBless42RojoVivo" },
    { title = "Vuelvo Mejor - Remix — NTG, Arcángel", url = "https://file.garden/algLafWA1jk8WMfK/Vuelvo%20Mejor%20-%20Remix_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_43_VuelvoMejorRemix.mp3", soundName = "RevHubBless43VuelvoMejorRemix" },
    { title = "DEMBOW BÉLICO — Tito Double P, Joel De La P, Luis R Conriquez", url = "https://file.garden/algLafWA1jk8WMfK/DEMBOW%20BE%CC%81LICO_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_44_DembowBelico.mp3", soundName = "RevHubBless44DEMBOWBLICO" },
    { title = "No Nací Para Caerle Bien — La Santa Grifa", url = "https://file.garden/algLafWA1jk8WMfK/No%20Naci%CC%81%20Para%20Caerle%20Bien_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_45_NoNaciParaCaerleBien.mp3", soundName = "RevHubBless45NoNacParaCaerleBien" },
    { title = "Alaska — Victor Mendivil, Hades66", url = "https://file.garden/algLafWA1jk8WMfK/Alaska_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_46_Alaska.mp3", soundName = "RevHubBless46Alaska" },
    { title = "Tony Montana — Victor Mendivil, Yng Lvcas", url = "https://file.garden/algLafWA1jk8WMfK/Tony%20Montana_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_47_TonyMontana.mp3", soundName = "RevHubBless47TonyMontana" },
    { title = "Amnesia — La Santa Grifa", url = "https://file.garden/algLafWA1jk8WMfK/Amnesia_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_48_Amnesia.mp3", soundName = "RevHubBless48Amnesia" },
    { title = "Mal Ejemplo — La Santa Grifa", url = "https://file.garden/algLafWA1jk8WMfK/Mal%20Ejemplo_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_49_MalEjemplo.mp3", soundName = "RevHubBless49MalEjemplo" },
    { title = "Cholo 2 — Victor Mendivil, Eladio Carrion", url = "https://file.garden/algLafWA1jk8WMfK/Cholo%202_spotdown.org.mp3", file = "revhub_bless_FearHubJukebox_50_Cholo2.mp3", soundName = "RevHubBless50Cholo2" },
    { title = "OLIVIA LA FLAKA — Natanael Cano, Tito Double P, Victor Mendivil, Ovi", url = "https://file.garden/algLafWA1jk8WMfK/SpotiDownloader.com%20-%20OLIVIA%20LA%20FLAKA%20-%20Natanael%20Cano.mp3", file = "revhub_bless_FearHubJukebox_51_OliviaLaFlaka.mp3", soundName = "RevHubBless51OLIVIALAFLAKA" },
    { title = "redrum — 21 Savage", url = "https://file.garden/algLafWA1jk8WMfK/redrum_spotdown.org%202.mp3", file = "revhub_bless_Bless_Redrum.mp3", soundName = "RevHubBless52redrum" },
    { title = "Paris Hilton — $HUPE, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Paris%20Hilton_spotdown.org.mp3", file = "revhub_bless_Bless_ParisHilton.mp3", soundName = "RevHubBless53ParisHilton" },
    { title = "Dandy Hats — El Rabbanito", url = "https://file.garden/algLafWA1jk8WMfK/Dandy%20Hats_spotdown.org.mp3", file = "revhub_bless_Bless_DandyHats.mp3", soundName = "RevHubBless54DandyHats" },
    { title = "Mi Terre CLN — Fuerza Regida, Juanpa Salazar", url = "https://file.garden/algLafWA1jk8WMfK/Mi%20Terre%20CLN_spotdown.org.mp3", file = "revhub_bless_Bless_MiTerreCLN.mp3", soundName = "RevHubBless55MiTerreCLN" },
    { title = "Michael Myers Halloween Theme (Piano Version)", url = "https://file.garden/algLafWA1jk8WMfK/Michael%20Myers%20Halloween%20Theme%20Song%20(Piano%20Version)_spotdown.org.mp3", file = "revhub_bless_halloween_theme.mp3", soundName = "RevHubBlessHalloween1" },
    { title = "Tuff Song", url = "https://files.catbox.moe/rvf2vy.mp3", file = "revhub_mk_cle_duels_tuffsong.mp3", soundName = "RevHubMK01TuffSong" },
    { title = "orula", url = "https://files.catbox.moe/v20ko9.mp3", file = "revhub_mk_cle_duels_orula.mp3", soundName = "RevHubMK02orula" },
    { title = "X.O.X.O", url = "https://files.catbox.moe/jghp0f.mp3", file = "revhub_mk_cle_duels_xoxo.mp3", soundName = "RevHubMK03XOXO" },
    { title = "beretta", url = "https://file.garden/algLafWA1jk8WMfK/Beretta%20-%20video%20oficial(MP3_160K).mp3", file = "revhub_mk_cle_duels_beretta.mp3", soundName = "RevHubMK04beretta", startAt = 10 },
    { title = "to the O", url = "https://file.garden/algLafWA1jk8WMfK/King%20Von%20-%20Took%20Her%20To%20The%20O%20(Lyrics)(MP3_160K).mp3", file = "revhub_mk_cle_duels_to_the_o.mp3", soundName = "RevHubMK05totheO" },
    { title = "LAJA", url = "https://file.garden/algLafWA1jk8WMfK/LAJA%20-%20NADIE%20TA%20FRIO%20(Letra)(MP3_160K).mp3", file = "revhub_mk_cle_duels_laja.mp3", soundName = "RevHubMK06LAJA" },
    { title = "HORA 0", url = "https://file.garden/algLafWA1jk8WMfK/Myke%20Towers%20-%20HORA%20CERO%20(Lyrics)(MP3_160K).mp3", file = "revhub_mk_cle_duels_hora_0.mp3", soundName = "RevHubMK07HORA0" },
    { title = "Lucid Dreams", url = "https://file.garden/algLafWA1jk8WMfK/Lucid%20Dreams%20-%20Clean%20-%20Juice%20WRLD(MP3_160K).mp3", file = "revhub_mk_cle_duels_lucid_dreams.mp3", soundName = "RevHubMK08LucidDreams" },
    { title = "El corrido del 30", url = "https://files.catbox.moe/pf9kd9.mp3", file = "revhub_mk_blackstar_corrido_del_30.mp3", soundName = "RevHubMK09Elcorridodel30" },
    { title = "WARE", url = "https://files.catbox.moe/p2pp91.mp3", file = "revhub_mk_blackstar_ware.mp3", soundName = "RevHubMK10WARE" },
    { title = "El Hijo del 7", url = "https://files.catbox.moe/wpbab3.mp3", file = "revhub_mk_blackstar_el_hijo_del_7.mp3", soundName = "RevHubMK11ElHijodel7" },
    { title = "WOW", url = "https://files.catbox.moe/14rdtj.mp3", file = "revhub_mk_blackstar_wow.mp3", soundName = "RevHubMK12WOW" },
    { title = "el de la R", url = "https://files.catbox.moe/u67vx5.mp3", file = "revhub_mk_blackstar_el_de_la_r.mp3", soundName = "RevHubMK13eldelaR" },
    { title = "EL CHIRICUAZO", url = "https://files.catbox.moe/va3lhi.mp3", file = "revhub_mk_blackstar_el_chiricuazo.mp3", soundName = "RevHubMK14ELCHIRICUAZO" },
    { title = "El Maestro", url = "https://files.catbox.moe/bmjsah.mp3", file = "revhub_mk_blackstar_el_maestro.mp3", soundName = "RevHubMK15ElMaestro" },
    { title = "Seteadora", url = "https://files.catbox.moe/94olvv.mp3", file = "revhub_mk_blackstar_seteadora.mp3", soundName = "RevHubMK16Seteadora" },
    { title = "El Ondeado V2", url = "https://files.catbox.moe/4lqp91.mp3", file = "revhub_mk_blackstar_el_ondeado_v2.mp3", soundName = "RevHubMK17ElOndeadoV2" },
    { title = "Audio FC8602B80B", assetId = "rbxassetid://FC8602B80B", soundName = "RevHubMK18AudioFC8602B80B" },
    { title = "Audio 723CEF61B0", assetId = "rbxassetid://723CEF61B0", soundName = "RevHubMK19Audio723CEF61B0" },
    { title = "Intro MK — Jesse Pinkman", url = "https://file.garden/algLafWA1jk8WMfK/Jesse%20Pinkman_spotdown.org.mp3", file = "RevHubIntro_JessePinkman.mp3", soundName = "RevHubMKIntro1", startAt = 11 },
}

-- ============================================================
--  UTILIDADES
-- ============================================================
local assetFunction = getcustomasset or getsynasset
local songParent = CoreGui

local function fileExists(path)
    if type(isfile) ~= "function" then return false end
    local ok, e = pcall(isfile, path)
    return ok and e == true
end

local function validAudio(data)
    if type(data) ~= "string" or #data < 2048 then return false end
    local h = data:sub(1, 256):lower()
    return not (h:find("<html", 1, true) or h:find("<!doctype", 1, true)
        or h:find("access denied", 1, true) or h:find("not found", 1, true)
        or h:find("error", 1, true))
end

local function downloadAudio(url, path)
    if type(writefile) ~= "function" then return false, "writefile no disponible" end
    local data, lastErr
    local req = request or http_request or (syn and syn.request) or (fluxus and fluxus.request)
    if type(req) == "function" then
        local ok, resp = pcall(req, { Url = url, Method = "GET", Headers = { ["User-Agent"] = "Mozilla/5.0" } })
        if ok and type(resp) == "table" then
            local code = tonumber(resp.StatusCode or resp.Status or resp.status_code) or 0
            local body = resp.Body or resp.body
            if (code == 0 or (code >= 200 and code < 300)) and validAudio(body) then data = body
            else lastErr = "HTTP " .. tostring(code) end
        elseif not ok then lastErr = tostring(resp) end
    end
    if not data then
        local ok, res = pcall(function() return game:HttpGet(url, true) end)
        if ok and validAudio(res) then data = res
        elseif not ok then lastErr = tostring(res)
        elseif not lastErr then lastErr = "MP3 inválido" end
    end
    if not data then return false, lastErr or "descarga fallida" end
    local ok, err = pcall(writefile, path, data)
    if not ok then return false, tostring(err) end
    return true
end

-- ============================================================
--  ESTADO
-- ============================================================
local Player = { sounds = {}, endedConnections = {}, currentIndex = nil, isPlaying = false, isPaused = false, volume = musicPlayerVolume or 0.75, loop = musicPlayerLoop == true, playbackToken = 0, advancingToken = nil }

local function createSoundInstance(song)
    local assetId = type(song.assetId) == "string" and song.assetId or nil
    if not assetId then
        if type(assetFunction) ~= "function" or type(song.file) ~= "string" then return nil end
        local ok, resolvedAssetId = pcall(assetFunction, song.file)
        if not ok or type(resolvedAssetId) ~= "string" or resolvedAssetId == "" then return nil end
        assetId = resolvedAssetId
    end
    if Player.sounds[song.soundName] then
        pcall(function() Player.sounds[song.soundName]:Destroy() end)
    end
    local snd = Instance.new("Sound")
    snd.Name = song.soundName
    snd.SoundId = assetId
    snd.Volume = Player.volume
    snd.Looped = Player.loop
    snd.Parent = songParent
    Player.sounds[song.soundName] = snd
    return snd
end

local function prepareSong(song, cb)
    if Player.sounds[song.soundName] and Player.sounds[song.soundName].Parent then
        if cb then cb(true) end
        return
    end
    createSoundInstance(song)
    if not Player.sounds[song.soundName] then
        local ok = type(song.url) == "string" and type(song.file) == "string"
            and downloadAudio(song.url, song.file) or false
        if not ok then
            if cb then cb(false) end
            return
        end
        if not createSoundInstance(song) then
            if cb then cb(false) end
            return
        end
    end
    if cb then cb(true) end
end

local function stopAll()
    Player.playbackToken += 1
    Player.advancingToken = nil
    for sound, connection in pairs(Player.endedConnections) do
        pcall(function() connection:Disconnect() end)
        Player.endedConnections[sound] = nil
    end
    for _, s in pairs(Player.sounds) do
        pcall(function() s:Stop(); s.TimePosition = 0 end)
    end
    Player.isPlaying = false
    Player.isPaused = false
end

local UI = {}

local nextSong
local function advanceEndedSong(index, token)
    if Player.currentIndex ~= index or Player.playbackToken ~= token
        or Player.loop or Player.isPaused or not Player.isPlaying
        or Player.advancingToken == token then
        return
    end
    Player.advancingToken = token
    Player.isPlaying = false
    if UI.updatePlayIcon then UI.updatePlayIcon(false) end
    task.defer(function()
        if Player.currentIndex == index and Player.playbackToken == token
            and not Player.loop and not Player.isPaused and Player.advancingToken == token
            and nextSong then
            nextSong()
        end
    end)
end

local function playSong(index)
    if index < 1 or index > #songs then return end
    local song = songs[index]
    stopAll()
    Player.currentIndex = index
    local playToken = Player.playbackToken
    if UI.updateTitle then UI.updateTitle(index, song) end
    prepareSong(song, function(ok)
        if not ok or Player.playbackToken ~= playToken or Player.currentIndex ~= index then return end
        local snd = Player.sounds[song.soundName]
        if snd then
            snd.TimePosition = 0
            snd.Looped = Player.loop
            local endedConnection = Player.endedConnections[snd]
            if endedConnection then pcall(function() endedConnection:Disconnect() end) end
            Player.endedConnections[snd] = snd.Ended:Connect(function()
                advanceEndedSong(index, playToken)
            end)
            snd:Play()
            local startAt = math.max(0, tonumber(song.startAt) or 0)
            if startAt > 0 then
                task.spawn(function()
                    local deadline = os.clock() + 3
                    while snd.Parent and not snd.IsLoaded and os.clock() < deadline do task.wait(0.05) end
                    if snd.Parent and Player.currentIndex == index and Player.playbackToken == playToken then
                        pcall(function() snd.TimePosition = startAt end)
                    end
                end)
            end
            Player.isPlaying = true
            Player.isPaused = false
            Player.advancingToken = nil
            musicPlayerIndex = index
            if type(saveAllSettings) == "function" then pcall(saveAllSettings) end
            if UI.updatePlayIcon then UI.updatePlayIcon(true) end
        end
    end)
end

local function pauseSong()
    if not Player.currentIndex then return end
    local snd = Player.sounds[songs[Player.currentIndex].soundName]
    if snd and snd.IsPlaying then
        snd:Pause()
        Player.isPaused = true
        Player.isPlaying = false
        if UI.updatePlayIcon then UI.updatePlayIcon(false) end
    end
end

local function resumeSong()
    if not Player.currentIndex then return end
    local snd = Player.sounds[songs[Player.currentIndex].soundName]
    if snd and not snd.IsPlaying then
        snd:Resume()
        Player.isPaused = false
        Player.isPlaying = true
        if UI.updatePlayIcon then UI.updatePlayIcon(true) end
    end
end

local function togglePlayPause()
    if Player.isPlaying then pauseSong()
    elseif Player.isPaused then resumeSong()
    elseif Player.currentIndex then playSong(Player.currentIndex)
    else playSong(1) end
end

nextSong = function()
    if not Player.currentIndex then playSong(1); return end
    local n = Player.currentIndex + 1
    if n > #songs then n = 1 end
    playSong(n)
end

local function prevSong()
    if not Player.currentIndex then playSong(1); return end
    local p = Player.currentIndex - 1
    if p < 1 then p = #songs end
    playSong(p)
end

local function setVolume(v)
    Player.volume = math.clamp(v, 0, 1)
    musicPlayerVolume = Player.volume
    for _, s in pairs(Player.sounds) do
        pcall(function() s.Volume = Player.volume end)
    end
    if type(saveAllSettings) == "function" then pcall(saveAllSettings) end
end

local function setLoop(state)
    Player.loop = state == true
    musicPlayerLoop = Player.loop
    if Player.currentIndex then
        local snd = Player.sounds[songs[Player.currentIndex].soundName]
        if snd then snd.Looped = Player.loop end
    end
    if type(saveAllSettings) == "function" then pcall(saveAllSettings) end
end

-- ============================================================
--  UI  (TEMA NEGRO)
-- ============================================================
local gui = hostGui
local overlay, ctrlBar, listPanel
local openTrigger = nil
local outsideConnection = nil
local autoNextConnection = nil

-- Paleta negra
local BLACK       = Color3.fromRGB(0, 0, 0)
local BLACK_SOFT  = Color3.fromRGB(18, 18, 18)
local BLACK_MID   = Color3.fromRGB(30, 30, 30)
local BORDER      = Color3.fromRGB(60, 60, 60)
local WHITE       = Color3.fromRGB(255, 255, 255)
local GRAY        = Color3.fromRGB(200, 200, 200)

local function buildUI()
    -- OVERLAY (fondo negro, SIN imagen)
    overlay = Instance.new("Frame", gui)
    overlay.Name = "Overlay"
    overlay.Size = UDim2.new(0, 400, 0, 70)
    overlay.Position = UDim2.new(0.5, -200, 0.72, 0)
    overlay.BackgroundColor3 = BLACK_SOFT
    overlay.BackgroundTransparency = 0.1
    overlay.BorderSizePixel = 0
    overlay.Visible = false
    overlay.ZIndex = 50
    overlay.ClipsDescendants = true
    Instance.new("UICorner", overlay).CornerRadius = UDim.new(0, 35)

    local ovStroke = Instance.new("UIStroke", overlay)
    ovStroke.Color = BORDER
    ovStroke.Thickness = 1.8
    ovStroke.Transparency = 0.2
    ovStroke.ZIndex = 60

    -- FLECHA IZQUIERDA
    local leftArrow = Instance.new("TextButton", overlay)
    leftArrow.Size = UDim2.new(0, 52, 0, 52)
    leftArrow.Position = UDim2.new(0, 9, 0.5, -26)
    leftArrow.BackgroundColor3 = BLACK_MID
    leftArrow.BackgroundTransparency = 0.15
    leftArrow.BorderSizePixel = 0
    leftArrow.Text = "◀"
    leftArrow.TextColor3 = WHITE
    leftArrow.Font = Enum.Font.GothamBlack
    leftArrow.TextSize = 22
    leftArrow.AutoButtonColor = false
    leftArrow.Active = true
    leftArrow.ZIndex = 55
    Instance.new("UICorner", leftArrow).CornerRadius = UDim.new(1, 0)
    local laStroke = Instance.new("UIStroke", leftArrow)
    laStroke.Color = BORDER
    laStroke.Thickness = 1.5
    laStroke.Transparency = 0.3

    leftArrow.MouseEnter:Connect(function()
        TS:Create(leftArrow, TweenInfo.new(0.12), { BackgroundColor3 = BLACK, BackgroundTransparency = 0 }):Play()
    end)
    leftArrow.MouseLeave:Connect(function()
        TS:Create(leftArrow, TweenInfo.new(0.12), { BackgroundColor3 = BLACK_MID, BackgroundTransparency = 0.15 }):Play()
    end)
    leftArrow.MouseButton1Click:Connect(function() prevSong() end)

    -- FLECHA DERECHA
    local rightArrow = Instance.new("TextButton", overlay)
    rightArrow.Size = UDim2.new(0, 52, 0, 52)
    rightArrow.Position = UDim2.new(1, -61, 0.5, -26)
    rightArrow.BackgroundColor3 = BLACK_MID
    rightArrow.BackgroundTransparency = 0.15
    rightArrow.BorderSizePixel = 0
    rightArrow.Text = "▶"
    rightArrow.TextColor3 = WHITE
    rightArrow.Font = Enum.Font.GothamBlack
    rightArrow.TextSize = 22
    rightArrow.AutoButtonColor = false
    rightArrow.Active = true
    rightArrow.ZIndex = 55
    Instance.new("UICorner", rightArrow).CornerRadius = UDim.new(1, 0)
    local raStroke = Instance.new("UIStroke", rightArrow)
    raStroke.Color = BORDER
    raStroke.Thickness = 1.5
    raStroke.Transparency = 0.3

    rightArrow.MouseEnter:Connect(function()
        TS:Create(rightArrow, TweenInfo.new(0.12), { BackgroundColor3 = BLACK, BackgroundTransparency = 0 }):Play()
    end)
    rightArrow.MouseLeave:Connect(function()
        TS:Create(rightArrow, TweenInfo.new(0.12), { BackgroundColor3 = BLACK_MID, BackgroundTransparency = 0.15 }):Play()
    end)
    rightArrow.MouseButton1Click:Connect(function() nextSong() end)

    -- INFO CENTRAL
    local centerInfo = Instance.new("Frame", overlay)
    centerInfo.Size = UDim2.new(1, -130, 1, 0)
    centerInfo.Position = UDim2.new(0, 65, 0, 0)
    centerInfo.BackgroundTransparency = 1
    centerInfo.ZIndex = 56

    local titleLbl = Instance.new("TextLabel", centerInfo)
    titleLbl.Name = "Title"
    titleLbl.Size = UDim2.new(1, -6, 0, 28)
    titleLbl.Position = UDim2.new(0, 3, 0, 12)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = "Selecciona una canción"
    titleLbl.TextColor3 = WHITE
    titleLbl.Font = Enum.Font.GothamBlack
    titleLbl.TextSize = 15
    titleLbl.TextWrapped = true
    titleLbl.TextXAlignment = Enum.TextXAlignment.Center
    titleLbl.TextYAlignment = Enum.TextYAlignment.Center
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.TextStrokeTransparency = 0.4
    titleLbl.TextStrokeColor3 = BLACK
    titleLbl.ZIndex = 57

    local counterLbl = Instance.new("TextLabel", centerInfo)
    counterLbl.Name = "Counter"
    counterLbl.Size = UDim2.new(1, 0, 0, 14)
    counterLbl.Position = UDim2.new(0, 0, 1, -18)
    counterLbl.BackgroundTransparency = 1
    counterLbl.Text = "— / " .. #songs
    counterLbl.TextColor3 = GRAY
    counterLbl.Font = Enum.Font.GothamBold
    counterLbl.TextSize = 10
    counterLbl.TextStrokeTransparency = 0.5
    counterLbl.TextStrokeColor3 = BLACK
    counterLbl.ZIndex = 57

    -- BARRA DE CONTROLES
    ctrlBar = Instance.new("Frame", gui)
    ctrlBar.Name = "CtrlBar"
    ctrlBar.Size = UDim2.new(0, 400, 0, 34)
    ctrlBar.Position = UDim2.new(0.5, -200, 0.72, 78)
    ctrlBar.BackgroundColor3 = BLACK_SOFT
    ctrlBar.BackgroundTransparency = 0.1
    ctrlBar.BorderSizePixel = 0
    ctrlBar.Visible = false
    ctrlBar.ZIndex = 50
    Instance.new("UICorner", ctrlBar).CornerRadius = UDim.new(0, 12)
    local cbStroke = Instance.new("UIStroke", ctrlBar)
    cbStroke.Color = BORDER
    cbStroke.Thickness = 1.3
    cbStroke.Transparency = 0.3

    local cbLayout = Instance.new("UIListLayout", ctrlBar)
    cbLayout.FillDirection = Enum.FillDirection.Horizontal
    cbLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    cbLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    cbLayout.Padding = UDim.new(0, 4)

    local function mkCtrlBtn(txt, w, cb)
        local b = Instance.new("TextButton", ctrlBar)
        b.Size = UDim2.new(0, w, 0, 26)
        b.BackgroundColor3 = BLACK_MID
        b.BorderSizePixel = 0
        b.Text = txt
        b.TextColor3 = WHITE
        b.Font = Enum.Font.GothamBold
        b.TextSize = 11
        b.AutoButtonColor = false
        b.Active = true
        b.ZIndex = 55
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
        local s = Instance.new("UIStroke", b)
        s.Color = BORDER
        s.Thickness = 1
        s.Transparency = 0.4
        b.MouseEnter:Connect(function()
            TS:Create(b, TweenInfo.new(0.1), { BackgroundColor3 = BLACK }):Play()
        end)
        b.MouseLeave:Connect(function()
            TS:Create(b, TweenInfo.new(0.1), { BackgroundColor3 = BLACK_MID }):Play()
        end)
        b.MouseButton1Click:Connect(cb)
        return b
    end

    local playPauseBtn = mkCtrlBtn("▶", 34, function() togglePlayPause() end)
    local loopBtn
    local function updateLoopVisual(state)
        if not loopBtn then return end
        state = state == nil and Player.loop or state
        loopBtn.BackgroundColor3 = state and WHITE or BLACK_MID
        loopBtn.TextColor3 = state and BLACK or WHITE
    end
    UI.updateLoopVisual = updateLoopVisual
    loopBtn = mkCtrlBtn("🔁", 34, function()
        setLoop(not Player.loop)
        updateLoopVisual()
    end)
    updateLoopVisual()
    mkCtrlBtn("🔉", 34, function() setVolume(Player.volume - 0.1) end)
    mkCtrlBtn("🔊", 34, function() setVolume(Player.volume + 0.1) end)
    mkCtrlBtn("📋", 34, function()
        UI.listPanel.Visible = not UI.listPanel.Visible
    end)
    mkCtrlBtn("✖", 34, function()
        if UI.close then UI.close() end
    end)

    -- PANEL DE LISTA
    listPanel = Instance.new("Frame", gui)
    listPanel.Name = "ListPanel"
    listPanel.Size = UDim2.new(0, 400, 0, 280)
    listPanel.Position = UDim2.new(0.5, -200, 0.72, -290)
    listPanel.BackgroundColor3 = BLACK_SOFT
    listPanel.BackgroundTransparency = 0.05
    listPanel.BorderSizePixel = 0
    listPanel.Visible = false
    listPanel.ZIndex = 50
    Instance.new("UICorner", listPanel).CornerRadius = UDim.new(0, 14)
    local lpStroke = Instance.new("UIStroke", listPanel)
    lpStroke.Color = BORDER
    lpStroke.Thickness = 1.3
    lpStroke.Transparency = 0.2

    local listTitle = Instance.new("TextLabel", listPanel)
    listTitle.Size = UDim2.new(1, -20, 0, 26)
    listTitle.Position = UDim2.new(0, 10, 0, 5)
    listTitle.BackgroundTransparency = 1
    listTitle.Text = "📋 PLAYLIST"
    listTitle.TextColor3 = WHITE
    listTitle.Font = Enum.Font.GothamBlack
    listTitle.TextSize = 12
    listTitle.TextXAlignment = Enum.TextXAlignment.Left
    listTitle.ZIndex = 55

    local scroll = Instance.new("ScrollingFrame", listPanel)
    scroll.Size = UDim2.new(1, -20, 1, -42)
    scroll.Position = UDim2.new(0, 10, 0, 36)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 6
    scroll.ScrollBarImageColor3 = BORDER
    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.ZIndex = 55

    local sLay = Instance.new("UIListLayout", scroll)
    sLay.Padding = UDim.new(0, 4)
    sLay.SortOrder = Enum.SortOrder.LayoutOrder

    local songBtns = {}
    for i, song in ipairs(songs) do
        local item = Instance.new("TextButton", scroll)
        item.Size = UDim2.new(1, -6, 0, 26)
        item.BackgroundColor3 = BLACK_MID
        item.BorderSizePixel = 0
        item.Text = string.format("%02d.  %s", i, song.title)
        item.TextColor3 = GRAY
        item.Font = Enum.Font.GothamMedium
        item.TextSize = 11
        item.TextXAlignment = Enum.TextXAlignment.Left
        item.TextTruncate = Enum.TextTruncate.AtEnd
        item.LayoutOrder = i
        item.ZIndex = 56
        item.Active = true
        Instance.new("UICorner", item).CornerRadius = UDim.new(0, 6)
        item.MouseEnter:Connect(function()
            if Player.currentIndex ~= i then
                TS:Create(item, TweenInfo.new(0.1), { BackgroundColor3 = BLACK }):Play()
            end
        end)
        item.MouseLeave:Connect(function()
            if Player.currentIndex ~= i then
                TS:Create(item, TweenInfo.new(0.1), { BackgroundColor3 = BLACK_MID }):Play()
            end
        end)
        item.MouseButton1Click:Connect(function() playSong(i) end)
        songBtns[i] = item
    end

    -- REFS
    UI.overlay = overlay
    UI.ctrlBar = ctrlBar
    UI.listPanel = listPanel
    UI.titleLbl = titleLbl
    UI.counterLbl = counterLbl
    UI.songBtns = songBtns
    UI.playPauseBtn = playPauseBtn

    UI.updateTitle = function(index, song)
        titleLbl.Text = song.title
        counterLbl.Text = string.format("%d / %d", index, #songs)
        titleLbl.TextSize = 17
        TS:Create(titleLbl, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            { TextSize = 15 }):Play()
        for i, item in ipairs(songBtns) do
            if i == index then
                item.BackgroundColor3 = WHITE
                item.TextColor3 = BLACK
            else
                item.BackgroundColor3 = BLACK_MID
                item.TextColor3 = GRAY
            end
        end
    end

    UI.updatePlayIcon = function(playing)
        playPauseBtn.Text = playing and "⏸" or "▶"
    end

    -- API de apertura/cierre desde el botón Open de Calzosky Hub.
    local isOpen = false

    local function pointInside(guiObject, point)
        if not guiObject or not guiObject.Parent or not guiObject.Visible then return false end
        local ancestor = guiObject.Parent
        while ancestor and ancestor ~= gui do
            if ancestor:IsA("GuiObject") and not ancestor.Visible then return false end
            ancestor = ancestor.Parent
        end
        local pos = guiObject.AbsolutePosition
        local size = guiObject.AbsoluteSize
        return point.X >= pos.X and point.X <= pos.X + size.X
            and point.Y >= pos.Y and point.Y <= pos.Y + size.Y
    end

    local function openOverlay()
        isOpen = true
        overlay.Visible = true
        ctrlBar.Visible = true
        overlay.Size = UDim2.new(0, 120, 0, 30)
        TS:Create(overlay, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 400, 0, 70)
        }):Play()
    end

    local function closeOverlay()
        isOpen = false
        listPanel.Visible = false
        TS:Create(overlay, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 120, 0, 30)
        }):Play()
        task.delay(0.18, function()
            if not isOpen then
                overlay.Visible = false
                ctrlBar.Visible = false
            end
        end)
    end

    UI.open = openOverlay
    UI.close = closeOverlay
    UI.toggle = function(triggerButton)
        if triggerButton then openTrigger = triggerButton end
        if isOpen then closeOverlay() else openOverlay() end
    end
    UI.isOpen = function() return isOpen end

    outsideConnection = UIS.InputBegan:Connect(function(input)
        if not isOpen then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        local point = Vector2.new(input.Position.X, input.Position.Y)
        if pointInside(overlay, point) or pointInside(ctrlBar, point)
            or (listPanel.Visible and pointInside(listPanel, point))
            or pointInside(openTrigger, point) then
            return
        end
        closeOverlay()
    end)
end

-- ============================================================
--  LOOP AUTO-SIGUIENTE
-- ============================================================
autoNextConnection = RunService.RenderStepped:Connect(function()
    if not Player.currentIndex then return end
    local song = songs[Player.currentIndex]
    local snd = Player.sounds[song.soundName]
    if not snd or not snd.Parent then return end
    if not snd.IsPlaying and not Player.isPaused and not Player.loop and snd.TimeLength > 0
       and snd.TimePosition >= snd.TimeLength - 0.15 then
        advanceEndedSong(Player.currentIndex, Player.playbackToken)
    end
end)

-- ============================================================
--  INIT
-- ============================================================
buildUI()
applyMusicPlayerConfig = function()
    Player.volume = math.clamp(tonumber(musicPlayerVolume) or 0.75, 0, 1)
    Player.loop = musicPlayerLoop == true
    for _, sound in pairs(Player.sounds) do
        pcall(function()
            sound.Volume = Player.volume
            sound.Looped = Player.loop
        end)
    end
    local index = math.clamp(math.floor(tonumber(musicPlayerIndex) or 1), 1, #songs)
    musicPlayerIndex = index
    Player.currentIndex = index
    if UI.updateTitle then UI.updateTitle(index, songs[index]) end
    if UI.updateLoopVisual then UI.updateLoopVisual(Player.loop) end
    if UI.updatePlayIcon then UI.updatePlayIcon(false) end
end
for _, popupRoot in ipairs({overlay, ctrlBar, listPanel}) do
    popupRoot.Active = true
    popupRoot.ZIndex += 200
    for _, descendant in ipairs(popupRoot:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex += 200
        end
    end
end

task.spawn(function()
    for _, song in ipairs(songs) do
        if fileExists(song.file) then createSoundInstance(song) end
    end
end)

UI.destroy = function()
    if outsideConnection then
        pcall(function() outsideConnection:Disconnect() end)
        outsideConnection = nil
    end
    if autoNextConnection then
        pcall(function() autoNextConnection:Disconnect() end)
        autoNextConnection = nil
    end
    pcall(stopAll)
    for _, sound in pairs(Player.sounds) do
        pcall(function() sound:Destroy() end)
    end
    for _, object in ipairs({overlay, ctrlBar, listPanel}) do
        if object and object.Parent then pcall(function() object:Destroy() end) end
    end
end

print("Surehub music player integrado y listo.")
return UI
end

        if _G.RevHubMusicPlayer and _G.RevHubMusicPlayer.destroy then
            pcall(_G.RevHubMusicPlayer.destroy)
        end
        _G.RevHubMusicPlayer = createRevHubMusicPlayer(gui)
        tap(openBtn, function()
            local playerApi = _G.RevHubMusicPlayer
            if playerApi and playerApi.toggle then
                playerApi.toggle(openBtn)
            end
        end)
    end


    -- Reset Buthon: regresa todos los botones flotantes al medio
    do
        local setResetVisual
        setResetVisual = mkToggle(nil, "Reset Buthon", function(on)
            if not on then return end
            local info = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            if MobilePanel then
                for _, btn in ipairs(MobilePanel:GetChildren()) do
                    if btn:IsA("TextButton") then
                        local x, y = getDefaultButtonPosition(btn.Name)
                        TS:Create(btn, info, {Position = UDim2.new(0, x, 0, y)}):Play()
                    end
                end
            end
            if instaResetFloatingButton then
                local frame = instaResetFloatingButton:FindFirstChild("Frame")
                if frame then
                    local x, y = getDefaultButtonPosition("InstaReset")
                    TS:Create(frame, info, {Position = UDim2.new(0, x, 0, y)}):Play()
                end
            end
            task.delay(0.35, function()
                if setResetVisual then setResetVisual(false) end
                saveAllSettings()
            end)
        end)
    end


    -- Modo Crismas: nieve, lucecitas y bordes rojo/verde
    do
        local crismasOn = false
        local snowGui, lightsFrame, crismasLabel = nil, nil, nil
        local crismasSound, crismasMusicConn, crismasMusicToken = nil, nil, 0
        local crismasConns = {}
        local lightColors = {
            Color3.fromRGB(255, 45, 45), Color3.fromRGB(45, 220, 90),
            Color3.fromRGB(255, 210, 0), Color3.fromRGB(60, 160, 255),
            Color3.fromRGB(255, 90, 200),
        }

        local function stopCrismasMusic()
            crismasMusicToken = crismasMusicToken + 1
            if crismasMusicConn then pcall(function() crismasMusicConn:Disconnect() end); crismasMusicConn = nil end
            if crismasSound then pcall(function() crismasSound:Stop(); crismasSound:Destroy() end); crismasSound = nil end
            pcall(function()
                local old = game:GetService("SoundService"):FindFirstChild("CrismasMusic")
                if old then old:Stop(); old:Destroy() end
            end)
        end

        local function playCrismasMusic()
            if crismasSound and crismasSound.Parent then return end
            crismasMusicToken = crismasMusicToken + 1
            local token = crismasMusicToken
            task.spawn(function()
                local ok = pcall(function()
                    local env = type(getgenv) == "function" and getgenv() or _G
                    local assetFn = getcustomasset or getsynasset or (syn and (syn.getcustomasset or syn.getsynasset)) or env.getcustomasset or env.getsynasset
                    local write = writefile or env.writefile
                    local exists = isfile or env.isfile
                    if type(assetFn) ~= "function" or type(write) ~= "function" then return end
                    local file = "LuckDuels_Christmas_Music.mp3"
                    local cached = false
                    if type(exists) == "function" then
                        local readOK, value = pcall(exists, file)
                        cached = readOK and value == true
                    end
                    if not cached then
                        local url = "https://file.garden/algLafWA1jk8WMfK/All%20I%20Want%20for%20Christmas%20Is%20You_spotdown.org.mp3"
                        local body
                        local req = request or http_request or (syn and syn.request) or (fluxus and fluxus.request) or env.request
                        if type(req) == "function" then
                            pcall(function()
                                local response = req({Url = url, Method = "GET"})
                                local code = response and tonumber(response.StatusCode or response.status_code or response.Status)
                                if response and (not code or code >= 200 and code < 300) then body = response.Body or response.body end
                            end)
                        end
                        if type(body) ~= "string" or #body < 512 then body = game:HttpGet(url, true) end
                        local head = type(body) == "string" and body:sub(1, 256):lower() or ""
                        if type(body) ~= "string" or #body < 512 or head:find("<html", 1, true) then return end
                        if write(file, body) == false then return end
                    end
                    if token ~= crismasMusicToken or not crismasOn then return end
                    local asset = assetFn(file)
                    if type(asset) ~= "string" or asset == "" then return end
                    local sound = Instance.new("Sound")
                    sound.Name = "CrismasMusic"
                    sound.SoundId = asset
                    sound.Volume = 1
                    sound.Looped = false
                    sound.Parent = game:GetService("SoundService")
                    crismasSound = sound
                    local deadline = os.clock() + 15
                    while not sound.IsLoaded and os.clock() < deadline do task.wait(0.05) end
                    if token ~= crismasMusicToken or not crismasOn then
                        pcall(function() sound:Destroy() end)
                        if crismasSound == sound then crismasSound = nil end
                        return
                    end
                    sound.TimePosition = 8
                    sound:Play()
                    if crismasMusicConn then pcall(function() crismasMusicConn:Disconnect() end) end
                    crismasMusicConn = RunService.Heartbeat:Connect(function()
                        if not crismasOn or not sound.Parent then return end
                        if sound.TimePosition >= 60 then
                            sound.TimePosition = 8
                            if not sound.IsPlaying then sound:Play() end
                        elseif not sound.IsPlaying and sound.TimeLength > 0 and sound.TimePosition >= sound.TimeLength - 0.2 then
                            sound.TimePosition = 8
                            sound:Play()
                        end
                    end)
                end)
                if not ok then crismasSound = nil end
            end)
        end

        local function clearCrismas(keepMusic)
            if not keepMusic then stopCrismasMusic() end
            for _, c in ipairs(crismasConns) do pcall(function() c:Disconnect() end) end
            crismasConns = {}
            if snowGui then snowGui:Destroy(); snowGui = nil end
            if lightsFrame then lightsFrame:Destroy(); lightsFrame = nil end
            if crismasLabel then crismasLabel:Destroy(); crismasLabel = nil end
            local roots = {gui, MobilePanel, instaResetFloatingButton}
            for _, root in ipairs(roots) do
                if root then
                    for _, obj in ipairs(root:GetDescendants()) do
                        if obj.Name == "CrismasSnowCap" or obj.Name == "CrismasStealLights" or obj.Name == "CrismasBtnLights" then
                            obj:Destroy()
                        elseif obj:IsA("ImageLabel") and obj.Name == "Background" and obj:GetAttribute("OrigBgCrismas") ~= nil then
                            obj.Image = obj:GetAttribute("OrigBgCrismas")
                            obj.Visible = obj:GetAttribute("OrigBgVisibleCrismas") == true
                            obj:SetAttribute("OrigBgCrismas", nil)
                            obj:SetAttribute("OrigBgVisibleCrismas", nil)
                        elseif obj:IsA("UIStroke") and obj:GetAttribute("OrigStrokeCrismas") ~= nil then
                            obj.Color = obj:GetAttribute("OrigStrokeCrismas")
                            obj:SetAttribute("OrigStrokeCrismas", nil)
                        end
                    end
                end
            end
        end

        local function applyCrismas()
            clearCrismas(true)
            playCrismasMusic()
            -- nieve cayendo en toda la pantalla
            snowGui = Instance.new("Frame", gui)
            snowGui.Name = "CrismasSnow"
            snowGui.Size = UDim2.new(1, 0, 1, 0)
            snowGui.BackgroundTransparency = 1
            snowGui.BorderSizePixel = 0
            snowGui.Active = false
            snowGui.ZIndex = 60
            local flakes = {}
            local cam = Workspace.CurrentCamera
            local vp = (cam and cam.ViewportSize) or Vector2.new(800, 600)
            for i = 1, 70 do
                local size = math.random(3, 8)
                local flake = Instance.new("Frame", snowGui)
                flake.Size = UDim2.new(0, size, 0, size)
                flake.Position = UDim2.new(0, math.random(0, math.floor(vp.X)), 0, math.random(0, math.floor(vp.Y)))
                flake.BackgroundColor3 = Color3.new(1, 1, 1)
                flake.BackgroundTransparency = math.random(10, 55) / 100
                flake.BorderSizePixel = 0
                flake.ZIndex = 60
                Instance.new("UICorner", flake).CornerRadius = UDim.new(1, 0)
                flakes[#flakes + 1] = {obj = flake, speed = math.random(35, 95), sway = math.random(8, 30), phase = math.random() * 6.28}
            end
            local elapsed = 0
            crismasConns[#crismasConns + 1] = RunService.RenderStepped:Connect(function(dt)
                if not snowGui or not snowGui.Parent then return end
                elapsed = elapsed + dt
                local cam2 = Workspace.CurrentCamera
                local vp2 = (cam2 and cam2.ViewportSize) or vp
                for _, f in ipairs(flakes) do
                    local p = f.obj.Position
                    local y = p.Y.Offset + f.speed * dt
                    if y > vp2.Y + 10 then y = -10 end
                    local x = p.X.Offset + math.sin(elapsed * 1.6 + f.phase) * f.sway * dt
                    if x < -10 then x = vp2.X + 5 elseif x > vp2.X + 10 then x = -5 end
                    f.obj.Position = UDim2.new(0, x, 0, y)
                end
            end)

            -- lucecitas arriba del menu
            if main then
                lightsFrame = Instance.new("Frame", main)
                lightsFrame.Name = "CrismasLights"
                lightsFrame.Size = UDim2.new(1, -16, 0, 12)
                lightsFrame.Position = UDim2.new(0, 8, 0, 2)
                lightsFrame.BackgroundTransparency = 1
                lightsFrame.BorderSizePixel = 0
                lightsFrame.ZIndex = 35
                local dots = {}
                for i = 1, 16 do
                    local dot = Instance.new("Frame", lightsFrame)
                    dot.Size = UDim2.new(0, 8, 0, 8)
                    dot.AnchorPoint = Vector2.new(0.5, 0.5)
                    dot.Position = UDim2.new((i - 0.5) / 16, 0, 0.5, (i % 2 == 0) and 2 or -2)
                    dot.BackgroundColor3 = lightColors[((i - 1) % #lightColors) + 1]
                    dot.BorderSizePixel = 0
                    dot.ZIndex = 35
                    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
                    dots[#dots + 1] = dot
                end
                local blink = 0
                crismasConns[#crismasConns + 1] = RunService.Heartbeat:Connect(function(dt)
                    blink = blink + dt
                    if blink < 0.45 then return end
                    blink = 0
                    for i, dot in ipairs(dots) do
                        if dot.Parent then
                            dot.BackgroundTransparency = (math.floor(os.clock() * 2.2) + i) % 2 == 0 and 0 or 0.75
                        end
                    end
                end)

                crismasLabel = Instance.new("TextLabel", main)
                crismasLabel.Name = "CrismasLabel"
                crismasLabel.Size = UDim2.new(1, 0, 0, 18)
                crismasLabel.Position = UDim2.new(0, 0, 0, GRAB_H - 24)
                crismasLabel.BackgroundTransparency = 1
                crismasLabel.Text = "🎄 Modo Crismas 🎄"
                crismasLabel.TextColor3 = Color3.fromRGB(255, 70, 70)
                crismasLabel.Font = Enum.Font.GothamBold
                crismasLabel.TextSize = 13
                crismasLabel.ZIndex = 35
            end

            -- fondo del menu solo en Modo Crismas
            if gui then
                for _, obj in ipairs(gui:GetDescendants()) do
                    if obj:IsA("ImageLabel") and obj.Name == "Background" then
                        if obj:GetAttribute("OrigBgCrismas") == nil then
                            obj:SetAttribute("OrigBgCrismas", obj.Image)
                            obj:SetAttribute("OrigBgVisibleCrismas", obj.Visible)
                        end
                        obj.Image = "rbxassetid://135725038828397"
                        obj.Visible = true
                    end
                end
            end

            -- lucecitas de navidad alrededor de la barra de auto steal
            local stealBar = gui and gui:FindFirstChild("DuelsStealBar")
            if stealBar then
                local oldLights = stealBar:FindFirstChild("CrismasStealLights")
                if oldLights then oldLights:Destroy() end
                local frame = Instance.new("Frame", stealBar)
                frame.Name = "CrismasStealLights"
                frame.Size = UDim2.new(1, 0, 1, 0)
                frame.BackgroundTransparency = 1
                frame.BorderSizePixel = 0
                frame.ZIndex = 510
                local dots = {}
                local function addDot(xScale, yScale, index)
                    local dot = Instance.new("Frame", frame)
                    dot.Size = UDim2.new(0, 8, 0, 8)
                    dot.AnchorPoint = Vector2.new(0.5, 0.5)
                    dot.Position = UDim2.new(xScale, 0, yScale, 0)
                    dot.BackgroundColor3 = lightColors[((index - 1) % #lightColors) + 1]
                    dot.BorderSizePixel = 0
                    dot.ZIndex = 510
                    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
                    dots[#dots + 1] = dot
                end
                local idx = 0
                for i = 1, 14 do
                    idx = idx + 1; addDot((i - 0.5) / 14, 0, idx)
                    idx = idx + 1; addDot((i - 0.5) / 14, 1, idx)
                end
                for i = 1, 3 do
                    idx = idx + 1; addDot(0, i / 4, idx)
                    idx = idx + 1; addDot(1, i / 4, idx)
                end
                local blink2 = 0
                crismasConns[#crismasConns + 1] = RunService.Heartbeat:Connect(function(dt)
                    blink2 = blink2 + dt
                    if blink2 < 0.45 then return end
                    blink2 = 0
                    for i, dot in ipairs(dots) do
                        if dot.Parent then
                            dot.BackgroundTransparency = (math.floor(os.clock() * 2.2) + i) % 2 == 0 and 0 or 0.75
                        end
                    end
                end)
            end

            -- bordes rojo / verde y nieve encima de los botones flotantes
            local roots = {gui, MobilePanel, instaResetFloatingButton}
            local strokeIndex = 0
            for _, root in ipairs(roots) do
                if root then
                    for _, obj in ipairs(root:GetDescendants()) do
                        if obj:IsA("UIStroke") and obj.Parent and obj.Parent.Name ~= "ColorSwatch" then
                            if obj:GetAttribute("OrigStrokeCrismas") == nil then
                                obj:SetAttribute("OrigStrokeCrismas", obj.Color)
                            end
                            strokeIndex = strokeIndex + 1
                            obj.Color = (strokeIndex % 2 == 0)
                                and Color3.fromRGB(45, 220, 90) or Color3.fromRGB(255, 45, 45)
                        end
                    end
                end
            end
            local function snowCap(btn)
                if not btn or btn:FindFirstChild("CrismasSnowCap") then return end
                local cap = Instance.new("Frame", btn)
                cap.Name = "CrismasSnowCap"
                cap.Size = UDim2.new(1, -8, 0, 10)
                cap.AnchorPoint = Vector2.new(0.5, 0.5)
                cap.Position = UDim2.new(0.5, 0, 0, 2)
                cap.BackgroundColor3 = Color3.new(1, 1, 1)
                cap.BackgroundTransparency = 0.05
                cap.BorderSizePixel = 0
                cap.ZIndex = 30
                Instance.new("UICorner", cap).CornerRadius = UDim.new(1, 0)
            end
            if MobilePanel then
                for _, btn in ipairs(MobilePanel:GetChildren()) do
                    if btn:IsA("TextButton") then snowCap(btn) end
                end
            end
            if instaResetFloatingButton then
                snowCap(instaResetFloatingButton:FindFirstChild("Frame"))
            end

            -- lucecitas de navidad alrededor de los botones flotantes
            local btnDots = {}
            local function btnLights(btn)
                if not btn then return end
                local old = btn:FindFirstChild("CrismasBtnLights")
                if old then old:Destroy() end
                local frame = Instance.new("Frame", btn)
                frame.Name = "CrismasBtnLights"
                frame.Size = UDim2.new(1, 0, 1, 0)
                frame.BackgroundTransparency = 1
                frame.BorderSizePixel = 0
                frame.ZIndex = 31
                local idx = 0
                local function addDot(xScale, yScale)
                    idx = idx + 1
                    local dot = Instance.new("Frame", frame)
                    dot.Size = UDim2.new(0, 7, 0, 7)
                    dot.AnchorPoint = Vector2.new(0.5, 0.5)
                    dot.Position = UDim2.new(xScale, 0, yScale, 0)
                    dot.BackgroundColor3 = lightColors[((idx - 1) % #lightColors) + 1]
                    dot.BorderSizePixel = 0
                    dot.ZIndex = 31
                    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
                    btnDots[#btnDots + 1] = dot
                end
                for i = 1, 4 do
                    addDot((i - 0.5) / 4, 0)
                    addDot((i - 0.5) / 4, 1)
                end
                for i = 1, 2 do
                    addDot(0, i / 3)
                    addDot(1, i / 3)
                end
            end
            if MobilePanel then
                for _, btn in ipairs(MobilePanel:GetChildren()) do
                    if btn:IsA("TextButton") then btnLights(btn) end
                end
            end
            if instaResetFloatingButton then
                btnLights(instaResetFloatingButton:FindFirstChild("Frame"))
            end
            local blink3 = 0
            crismasConns[#crismasConns + 1] = RunService.Heartbeat:Connect(function(dt)
                blink3 = blink3 + dt
                if blink3 < 0.45 then return end
                blink3 = 0
                for i, dot in ipairs(btnDots) do
                    if dot.Parent then
                        dot.BackgroundTransparency = (math.floor(os.clock() * 2.2) + i) % 2 == 0 and 0 or 0.75
                    end
                end
            end)
        end

        mkToggle("modoCrismas", "Modo Crismas", function(on)
            crismasOn = on
            if on then
                applyCrismas()
                task.delay(1, function() if crismasOn then applyCrismas() end end)
            else
                clearCrismas()
            end
        end)
    end

    -- -------------------------------------------------------- steal progress
    pbFrame = Instance.new("Frame", gui)
    pbFrame.Name = "DuelsStealBar"
    pbFrame.Size = UDim2.new(0, 248, 0, 44)
    pbFrame.AnchorPoint = Vector2.new(0.5, 1)
    pbFrame.Position = UDim2.new(0.5, 0, 1, -24)
    pbFrame.BackgroundColor3 = DUELS.PANEL
    pbFrame.BorderSizePixel = 0
    pbFrame.Active = true
    pbFrame.Visible = CONFIG.AUTO_STEAL_ENABLED
    pbFrame.ZIndex = 500
    Instance.new("UICorner", pbFrame).CornerRadius = UDim.new(0, 14)
    local pbEdge = Instance.new("UIStroke", pbFrame)
    pbEdge.Color = DUELS.LINE
    pbEdge.Thickness = 1
    pbEdge.Transparency = 0.1

    progressPct = Instance.new("TextLabel", pbFrame)
    progressPct.Name = "StealPercent"
    progressPct.Size = UDim2.new(0, 70, 0, 14)
    progressPct.Position = UDim2.new(0, 14, 0, 8)
    progressPct.BackgroundTransparency = 1
    progressPct.Text = "0%"
    progressPct.TextColor3 = DUELS.TEXT
    progressPct.Font = Enum.Font.GothamBold
    progressPct.TextSize = 13
    progressPct.TextXAlignment = Enum.TextXAlignment.Left
    progressPct.ZIndex = 504

    progressRadiusLabel = Instance.new("TextLabel", pbFrame)
    progressRadiusLabel.Name = "StealModeInfo"
    progressRadiusLabel.Size = UDim2.new(0, 130, 0, 14)
    progressRadiusLabel.Position = UDim2.new(1, -144, 0, 8)
    progressRadiusLabel.BackgroundTransparency = 1
    progressRadiusLabel.Text = "AUTO STEAL  r" .. tostring(CONFIG.STEAL_RANGE)
    progressRadiusLabel.TextColor3 = DUELS.TEXT_DIM
    progressRadiusLabel.Font = Enum.Font.GothamBold
    progressRadiusLabel.TextSize = 10
    progressRadiusLabel.TextXAlignment = Enum.TextXAlignment.Right
    progressRadiusLabel.ZIndex = 504

    local pbTrack = Instance.new("Frame", pbFrame)
    pbTrack.Name = "StealBarTrack"
    pbTrack.Size = UDim2.new(1, -28, 0, 8)
    pbTrack.Position = UDim2.new(0, 14, 1, -14)
    pbTrack.BackgroundColor3 = DUELS.SHELL
    pbTrack.BorderSizePixel = 0
    pbTrack.ClipsDescendants = true
    pbTrack.ZIndex = 501
    Instance.new("UICorner", pbTrack).CornerRadius = UDim.new(1, 0)

    progressFill = Instance.new("Frame", pbTrack)
    progressFill.Name = "ProgressFill"
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressFill.BackgroundColor3 = DUELS.ACCENT
    progressFill.BorderSizePixel = 0
    progressFill.ZIndex = 502
    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)
    drag(pbFrame)

    -- ------------------------------------------------------------ ping hud
    pingFrame = Instance.new("Frame", gui)
    pingFrame.Name = "DuelsPingBar"
    pingFrame.Size = UDim2.new(0, 158, 0, 30)
    pingFrame.AnchorPoint = Vector2.new(1, 0)
    pingFrame.Position = UDim2.new(1, -24, 0, 24)
    pingFrame.BackgroundColor3 = DUELS.PANEL
    pingFrame.BorderSizePixel = 0
    pingFrame.Active = true
    pingFrame.Visible = false
    pingFrame.ZIndex = 500
    Instance.new("UICorner", pingFrame).CornerRadius = UDim.new(0, 10)
    local pingEdge = Instance.new("UIStroke", pingFrame)
    pingEdge.Color = DUELS.LINE
    pingEdge.Thickness = 1
    pingEdge.Transparency = 0.1

    local pingYou = Instance.new("TextLabel", pingFrame)
    pingYou.Name = "You"
    pingYou.Size = UDim2.new(0.5, -10, 1, 0)
    pingYou.Position = UDim2.new(0, 10, 0, 0)
    pingYou.BackgroundTransparency = 1
    pingYou.Text = "YOU -"
    pingYou.TextColor3 = DUELS.TEXT
    pingYou.Font = Enum.Font.GothamBold
    pingYou.TextSize = 12
    pingYou.TextXAlignment = Enum.TextXAlignment.Left
    pingYou.ZIndex = 502

    local pingServer = Instance.new("TextLabel", pingFrame)
    pingServer.Name = "Server"
    pingServer.Size = UDim2.new(0.5, -10, 1, 0)
    pingServer.Position = UDim2.new(0.5, 0, 0, 0)
    pingServer.BackgroundTransparency = 1
    pingServer.Text = "SRV -"
    pingServer.TextColor3 = DUELS.TEXT_DIM
    pingServer.Font = Enum.Font.GothamBold
    pingServer.TextSize = 12
    pingServer.TextXAlignment = Enum.TextXAlignment.Right
    pingServer.ZIndex = 502
    drag(pingFrame)

    applyPingOverlay = function(state)
        if pingFrame and pingFrame.Parent then pingFrame.Visible = state == true end
    end

    local function readPing(reader)
        local ok, value = pcall(reader)
        if not ok then return nil end
        value = tonumber(value)
        if not value or value ~= value or value < 0 then return nil end
        return value
    end

    local function fmtPing(ms)
        if not ms then return "n/a" end
        return string.format("%d ms", _floor(ms + 0.5))
    end

    hubSpawn(function()
        while true do
            if not (gui and gui.Parent) then return end
            local yours = readPing(function() return LP:GetNetworkPing() * 1000 end)
            local server = readPing(function()
                local stats = game:GetService("Stats")
                return stats.Network.ServerStatsItem["Data Ping"]:GetValue()
            end)
            local yoursText, serverText = fmtPing(yours), fmtPing(server)
            setYourPing(yoursText)
            setServerPing(serverText)
            if pingYou.Parent then pingYou.Text = "YOU " .. yoursText end
            if pingServer.Parent then pingServer.Text = "SRV " .. serverText end
            task.wait(0.5)
        end
    end)
end

-- =======================================================================
-- floating buttons
-- =======================================================================

-- imagen repartida parte por parte en los botones flotantes (3x3 = 9 botones)
local FLOAT_IMG_ID = "rbxassetid://77154994727054"
local FLOAT_IMG_W, FLOAT_IMG_H = 1080, 607
local _floatSliceIndex = 0
local function addFloatingSlice(parent)
    _floatSliceIndex = _floatSliceIndex + 1
    local idx = (_floatSliceIndex - 1) % 9
    local col = idx % 3
    local row = math.floor(idx / 3)
    local sliceW = FLOAT_IMG_W / 3
    local sliceH = FLOAT_IMG_H / 3
    parent.ClipsDescendants = true
    local img = Instance.new("ImageLabel", parent)
    img.Name = "FloatingSlice"
    img.Size = UDim2.new(1, 0, 1, 0)
    img.Position = UDim2.new(0, 0, 0, 0)
    img.BackgroundTransparency = 1
    img.BorderSizePixel = 0
    img.Image = FLOAT_IMG_ID
    img.ImageTransparency = 0
    img.ImageColor3 = Color3.new(1.35, 1.35, 1.35)
    img.ScaleType = Enum.ScaleType.Stretch
    img.ImageRectOffset = Vector2.new(col * sliceW, row * sliceH)
    img.ImageRectSize = Vector2.new(sliceW, sliceH)
    img.ZIndex = 10
    Instance.new("UICorner", img).CornerRadius = UDim.new(0, 18)
    return img
end

function createMobilePanel()
    local panel = Instance.new("ScreenGui")
    panel.Name = "DuelsMobilePanel"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.DisplayOrder = 1000
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local BTN_W, BTN_H = 60, 60
    local buttons = {}
    local buttonNames = {"DropBR", "AutoLeft", "AutoBat", "AutoRight", "TpDown", "Carry", "Lagger1", "Lagger2"}
    local buttonTexts = {"DROP\nBR", "AUTO\nLEFT", "BAT\nAIM", "AUTO\nRIGHT", "TP\nDOWN", "CARRY\nSPD", "LAGGER\nNORMAL", "LAGGER\nCARRY"}

    local function createButton(name, text, callback)
        local btn = Instance.new("TextButton", panel)
        btn.Name = name
        btn.Size = UDim2.new(0, BTN_W, 0, BTN_H)
        btn.BackgroundColor3 = DUELS.PANEL
        btn.BorderSizePixel = 0
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.Active = true
        btn.Selectable = true
        btn.ZIndex = 10

        local defX, defY = getDefaultButtonPosition(name)
        btn.Position = UDim2.new(0, defX, 0, defY)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 18)
        addFloatingSlice(btn)

        local stroke = Instance.new("UIStroke", btn)
        stroke.Name = "NormalStroke"
        stroke.Color = DUELS.LINE
        stroke.Thickness = 1
        stroke.Transparency = 0.25

        local label = Instance.new("TextLabel", btn)
        label.Name = "TextLabel"
        label.Size = UDim2.new(1, -6, 1, 0)
        label.Position = UDim2.new(0, 3, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(255,255,255)
        label.TextStrokeTransparency = 0.35
        label.Font = Enum.Font.GothamBold
        label.TextSize = 10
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

        hubConnect(btn.InputBegan, function(input)
            local inputType = input.UserInputType
            if inputType == Enum.UserInputType.MouseButton1 or inputType == Enum.UserInputType.Touch then
                dragging = true
                hasMoved = false
                movedDistance = 0
                activeInput = input
                dragStart = input.Position
                startPos = btn.Position
                _isDraggingButton = true
                TS:Create(uiScale, TweenInfo.new(0.09, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Scale = floatingButtonScale * 0.9,
                }):Play()
            end
        end)

        hubConnect(UIS.InputChanged, function(input)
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
        end)

        hubConnect(UIS.InputEnded, function(input)
            local inputType = input.UserInputType
            if inputType ~= Enum.UserInputType.MouseButton1 and inputType ~= Enum.UserInputType.Touch then return end
            TS:Create(uiScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = floatingButtonScale,
            }):Play()
            if not dragging or not activeInput then return end
            local isMouseEnd = activeInput.UserInputType == Enum.UserInputType.MouseButton1
                and inputType == Enum.UserInputType.MouseButton1
            local isTouchEnd = activeInput.UserInputType == Enum.UserInputType.Touch and input == activeInput
            if not isMouseEnd and not isTouchEnd then return end
            mover.stop()
            dragging = false
            hasMoved = false
            movedDistance = 0
            dragStart = nil
            startPos = nil
            activeInput = nil
            _isDraggingButton = false
            task.defer(saveAllSettings)
        end)

        hubConnect(btn.MouseEnter, function()
            if active then return end
            TS:Create(stroke, TweenInfo.new(0.14), {Transparency = 0.05, Color = DUELS.ACCENT}):Play()
        end)
        hubConnect(btn.MouseLeave, function()
            if active then return end
            TS:Create(stroke, TweenInfo.new(0.18), {Transparency = 0.25, Color = DUELS.LINE}):Play()
        end)
        hubConnect(btn.Activated, function()
            if os.clock() < suppressActivationUntil then return end
            if callback then callback(setActive) end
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
                if autoBatSetVisual then autoBatSetVisual(autoBatEnabled) end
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
        end
        local setActive = createButton(name, text, callback)
        if name == "AutoBat" then mobSetAutoBat = setActive end
        if name == "AutoLeft" then mobSetAutoLeft = setActive end
        if name == "AutoRight" then mobSetAutoRight = setActive end
        if name == "DropBR" then mobSetDropBR = setActive end
        if name == "TpDown" then mobSetTpDown = setActive end
        if name == "Carry" then mobSetCarry = setActive end
        if name == "Lagger1" then mobSetLagger1 = setActive end
        if name == "Lagger2" then mobSetLagger2 = setActive end
    end

    return panel
end

function createInstaResetFloatingButton()
    local panel = Instance.new("ScreenGui")
    panel.Name = "DuelsInstaResetButton"
    panel.ResetOnSpawn = false
    panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    panel.DisplayOrder = 23
    local okPanel = pcall(function() panel.Parent = game:GetService("CoreGui") end)
    if not okPanel then panel.Parent = LP:WaitForChild("PlayerGui") end

    local btnFrame = Instance.new("Frame", panel)
    btnFrame.Name = "Frame"
    btnFrame.Size = UDim2.new(0, 60, 0, 60)
    local defX, defY = getDefaultButtonPosition("InstaReset")
    btnFrame.Position = UDim2.new(0, defX, 0, defY)
    btnFrame.BackgroundColor3 = DUELS.PANEL
    btnFrame.BorderSizePixel = 0
    btnFrame.ZIndex = 20
    Instance.new("UICorner", btnFrame).CornerRadius = UDim.new(0, 18)
    addFloatingSlice(btnFrame)

    local irStroke = Instance.new("UIStroke", btnFrame)
    irStroke.Name = "NormalStroke"
    irStroke.Color = DUELS.LINE
    irStroke.Thickness = 1
    irStroke.Transparency = 0.25

    local label = Instance.new("TextLabel", btnFrame)
    label.Name = "TextLabel"
    label.Size = UDim2.new(1, -6, 1, 0)
    label.Position = UDim2.new(0, 3, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = "INSTA\nRESET"
    label.TextColor3 = Color3.fromRGB(255,255,255)
        label.TextStrokeTransparency = 0.35
    label.Font = Enum.Font.GothamBold
    label.TextSize = 10
    label.TextWrapped = true
    label.ZIndex = 21

    local uiScale = Instance.new("UIScale", btnFrame)
    uiScale.Scale = floatingButtonScale
    table.insert(_floatingUIScales, uiScale)

    local dragging, hasMoved, dragStart, startPos, activeInput
    local TAP_THRESHOLD = 12
    local mover = newSmoothMover(btnFrame)

    local function pointInside(pos)
        local ap = btnFrame.AbsolutePosition
        local as = btnFrame.AbsoluteSize
        return pos.X >= ap.X and pos.X <= ap.X + as.X and pos.Y >= ap.Y and pos.Y <= ap.Y + as.Y
    end

    local function setActive(state)
        paintFloatingBtn(btnFrame, state)
    end
    setActive(false)

    hubConnect(btnFrame.InputBegan, function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            if activeInput then return end
            activeInput = inp
            dragging = true
            hasMoved = false
            dragStart = inp.Position
            startPos = btnFrame.Position
            TS:Create(uiScale, TweenInfo.new(0.09, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Scale = floatingButtonScale * 0.9,
            }):Play()
        end
    end)

    hubConnect(UIS.InputChanged, function(inp)
        if not dragging or not activeInput then return end
        local isTouchMove = activeInput.UserInputType == Enum.UserInputType.Touch and inp == activeInput
        local isMouseMove = activeInput.UserInputType == Enum.UserInputType.MouseButton1
            and inp.UserInputType == Enum.UserInputType.MouseMovement
        if not isTouchMove and not isMouseMove then return end
        local delta = inp.Position - dragStart
        if delta.Magnitude > TAP_THRESHOLD then hasMoved = true end
        if hasMoved and not uiLocked then
            mover.move(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    hubConnect(UIS.InputEnded, function(inp)
        if inp ~= activeInput then return end
        if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
        TS:Create(uiScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = floatingButtonScale,
        }):Play()
        if dragging then
            mover.stop()
            local delta = inp.Position - dragStart
            local validTap = not hasMoved and delta.Magnitude <= TAP_THRESHOLD and pointInside(inp.Position)
            if validTap then
                setActive(true)
                if triggerInstaReset then triggerInstaReset() end
                task.delay(0.2, function() setActive(false) end)
            end
            dragging = false
            hasMoved = false
            activeInput = nil
            task.defer(saveAllSettings)
        end
    end)

    hubConnect(btnFrame.MouseEnter, function()
        TS:Create(irStroke, TweenInfo.new(0.14), {Transparency = 0.05, Color = DUELS.ACCENT}):Play()
    end)
    hubConnect(btnFrame.MouseLeave, function()
        TS:Create(irStroke, TweenInfo.new(0.18), {Transparency = 0.25, Color = DUELS.LINE}):Play()
    end)

    instaResetFloatingButton = panel
    return panel
end

-- =======================================================================
-- launch state: these come up on every execute
-- =======================================================================
function applyLaunchState()
    infJumpEnabled = true
    pcall(function() InfiniteJump.start() end)
    if setInfJumpVisual then setInfJumpVisual(true) end

    antiRagdollMode = "on"
    pcall(startAntiRagdoll)
    if setAntiRagVisual then setAntiRagVisual(true) end

    -- forced on: there is no row for this one
    antiDieEnabled = true
    pcall(function() AntiDieModule.start() end)

    batCounterEnabled = true
    pcall(startBatCounter)
    if setBatCounterVisual then setBatCounterVisual(true) end

    CONFIG.AUTO_STEAL_ENABLED = true
    pcall(startAutoSteal)
    if setInstaGrab then setInstaGrab(true) end

    updateProgressBarVisibility()
    pcall(startEnemySpeed)
    refreshSpeedModeLabel()
end

-- =======================================================================
-- boot
-- =======================================================================
local function initializeDuelsUI()
    local function section(fn)
        return (pcall(fn))
    end

    section(buildGui)
    if not (gui and main) then return end

    section(duelsApplyPCScale)
    section(function() MobilePanel = createMobilePanel() end)
    section(function() instaResetFloatingButton = createInstaResetFloatingButton() end)
    section(applyLaunchState)
    section(loadAllSettings)

    if LP.Character then
        hubSpawn(function()
            task.wait(0.1)
            if waitForCharReady(LP.Character, 5) then
                pcall(function() setupMovementAndIndicators(LP.Character) end)
            end
        end)
    end

    local respawnQueue = 0
    hubConnect(LP.CharacterAdded, function(char)
        respawnQueue = respawnQueue + 1
        local mine = respawnQueue

        if stealConnection then stealConnection:Disconnect(); stealConnection = nil end
        resetAutoStealState()
        updateProgressBarVisibility()
        stopAutoLeft()
        stopAutoRight()
        pauseBatCounter()
        stopMedusaCounter()
        stopUnwalk()
        stopDropBrainrot()
        if autoBatEnabled then disableAutoBat() end
        if bodyLockEnabled then stopBodyLock() end

        local deadline = _tick() + 5
        while (not char.Parent) or (not char:FindFirstChild("HumanoidRootPart"))
              or (not char:FindFirstChildOfClass("Humanoid")) do
            if _tick() > deadline then return end
            if mine ~= respawnQueue then return end
            task.wait(0.05)
        end

        setupMovementAndIndicators(char)
        if antiRagdollMode == "on" then startAntiRagdoll() end
        antiDieEnabled = true
        pcall(function() AntiDieModule.start() end)
        if CONFIG.AUTO_STEAL_ENABLED then pcall(startAutoSteal) end
        if bodyLockEnabled and _blSuppressCount == 0 then startBodyLock() end
        if medusaCounterEnabled then setupMedusaCounter(char) end
        if batCounterEnabled then startBatCounter() end
        if unwalkEnabled then startUnwalk() end

        updateProgressBarVisibility()
        refreshSpeedModeLabel()
    end)

    local lastLaggerToggle = 0
    hubConnect(UIS.InputBegan, function(input, gpe)
        if _anyKeyListening then return end
        local okFocus, focused = pcall(function() return UIS:GetFocusedTextBox() end)
        if okFocus and focused then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if gpe then return end
        elseif not isGamepadInput(input) then
            return
        end
        if not isBindableInput(input) then return end

        local kc = input.KeyCode
        if not kc then return end

        if kbMatch(KB.ToggleUI, kc) then
            if main and main.Visible then
                if hideGui then hideGui() end
            else
                if showGui then showGui() end
            end
            return
        end
        if kbMatch(KB.LaggerMode, kc) then
            if _tick() - lastLaggerToggle >= 0.3 then
                lastLaggerToggle = _tick()
                toggleLaggerCycle()
            end
            return
        end
        if kbMatch(KB.CarryToggle, kc) then toggleCarryMode(); return end
        if kbMatch(KB.DropBrainrot, kc) then
            if not dropActive then
                executeDropWithToggle(function(v)
                    if dropBrainrotSetVisual then dropBrainrotSetVisual(v) end
                    if mobSetDropBR then mobSetDropBR(v) end
                end)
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
            if not autoBatEnabled then enableAutoBat() else disableAutoBat() end
            if autoBatSetVisual then autoBatSetVisual(autoBatEnabled) end
            if mobSetAutoBat then mobSetAutoBat(autoBatEnabled) end
            return
        end
    end)
end

local _duelsStarted = false
local function startDuelsUI()
    if _duelsStarted then return end
    _duelsStarted = true
    if not pcall(initializeDuelsUI) then
        _duelsStarted = false
    end
end

task.defer(function()
    startDuelsUI()
end)